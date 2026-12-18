Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DFF606A32D
	for <kvm-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 15:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OG5bBiMC;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HIMOmNM1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jhmzMbc4xkPPhJyN3ymh1/9JbFWtVBfPWCCBmAS/FyA=; b=OG5bBiMCRoP+FleXr6waQA+jtF
	hpRGcTQ//eVIGU+Fysho8/Ndjl6EeDiaIq8xA5n1iLjgcvhSSVvg/6N1yy8jP8S3ln1AgcLs6QdD4
	fyH2DRWromYJon4uwT17do2pua+boiilqjZIuNij+xQgXKMYgiYEwmEDGgpLdUr06kaD+cgSinGEv
	OmJ9Yc2B4xI8s8FrQeFlYtXb4guCJ/Jsev1LNmoP/MMevYUlEOcFo2FA9eSAI2S/Q0iiBBJuJNYNp
	vvsHiLyYK3zwl+Ol0Go7TcbAUAvLnEvSUD+Wb72IQL3CrB4hAJua+ITxo+ubg7UXDmnO1jYTK10aI
	rM8bKRkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaJj-000000030uZ-3tH3;
	Fri, 18 Dec 2026 15:56:23 +0000
Received: from [117.135.210.4] (helo=m16.mail.163.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaJg-000000030sS-1N2K;
	Fri, 18 Dec 2026 15:56:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=DU
	RD3Fjh7IU+dT5oAvRnFJvTwAGCCxkpvgNyj3/mb+8=; b=HIMOmNM1kFCXz0hJL+
	nz5wmQBNaAtqEMpk3fEtAX7JFuBLF124PZnzMlBYaQViWg0rDROuBTu8H6PGdAdC
	KaWWWG6YA7WceZI9TKMf/bxG3bROHFWNA+Qo9vX8Ky5jA+mkzlw7DckIzG+UHfIw
	FUwKun9nHoCZy1pvXTlvX2qag=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHq3VgVyVrShd1Mg--.28873S2;
	Fri, 18 Dec 2026 23:55:13 +0800 (CST)
From: Jinyu Tang <tjytimi@163.com>
To: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Andrew Jones <andrew.jones@oss.qualcomm.com>,
	Yong-Xuan Wang <yongxuan.wang@sifive.com>,
	Nutty Liu <nutty.liu@hotmail.com>,
	Gong Shuai <gong.shuai@sanechips.com.cn>,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jinyu Tang <tjytimi@163.com>
Subject: [PATCH] KVM: riscv: Preserve lower-level G-stage tables on huge-page mappings
Date: Fri, 18 Dec 2026 23:55:07 +0800
Message-ID: <20261218155507.1136314-1-tjytimi@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PygvCgDHq3VgVyVrShd1Mg--.28873S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw4kCrW8Cw1xuF4fJrWxCrg_yoWrZr1xpF
	srGFy5Crs5tFnakr1aq39rurySkws5W34UAry7Ca45ZrsxKFyvvws5WasFyFy5GrykXay2
	vFZIqryDurWrtwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ziYFAPUUUUU=
X-CM-SenderInfo: xwm13xlpl6il2tof0z/xtbC8gESimslV2Gx5gAA3E
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_075620_808273_234A87F6 
X-CRM114-Status: GOOD (  15.52  )
X-Spam-Score: -1.3 (-)
X-BeenThere: kvm-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kvm-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kvm-riscv/>
List-Post: <mailto:kvm-riscv@lists.infradead.org>
List-Help: <mailto:kvm-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kvm-riscv>,
 <mailto:kvm-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "kvm-riscv" <kvm-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RISC-V KVM can overwrite an existing G-stage table entry when installing
a huge leaf mapping. If the target huge range already has lower-level
page tables, kvm_riscv_gstage_set_pte() can replace the non-leaf entry
with a leaf PTE, disconnecting and leaking the lower-level page tables.

For THP-backed memory, transparent_hugepage_adjust() also rewrites the
fault GPA to the PMD base. If a PMD mapping was split for dirty logging
and dirty logging is later disabled, a fault above the PMD base looks up
and updates the wrong 4K entry because aligning the GPA drops the 4K
offset before the G-stage lookup. As a result, the faulting 4K entry can
remain write-protected, causing the vCPU to repeatedly fault on the same
instruction. Aligning the GPA there is unnecessary because
kvm_riscv_gstage_map_page() already aligns out_map->addr to page_size.

Keep the original fault GPA in transparent_hugepage_adjust() and bound
kvm_riscv_gstage_map_page() to the level reached by
kvm_riscv_gstage_get_leaf(), advancing hpa to the sub-page offset. For a
1G range this tries 2M at an empty PMD entry before falling back to 4K
where a PTE table is already present.

Suggested-by: Sashiko <sashiko-bot@kernel.org>
Fixes: 9d05c1fee837 ("RISC-V: KVM: Implement stage2 page table programming")
Fixes: 6ad36f39a769 ("RISC-V: KVM: Split huge pages during fault handling for dirty logging")
Cc: stable@vger.kernel.org
Signed-off-by: Jinyu Tang <tjytimi@163.com>
---
This combines and reworks the remaining two G-stage huge-page fixes
(patches 1/5 and 2/5) from the earlier KVM_PRE_FAULT_MEMORY series [1],
whose patches 3/5 through 5/5 have already been merged:
  - Combine both fixes into one commit and bound the mapping level to
    ptep_level in kvm_riscv_gstage_map_page(), trying 2M before 4K for
    1G ranges instead of falling straight back to 4K on -EEXIST (Anup).

[1] https://lore.kernel.org/r/20260815102833.864330-1-jinyu.tang@linux.dev

 arch/riscv/kvm/gstage.c | 16 ++++++++++++++++
 arch/riscv/kvm/mmu.c    |  5 ++---
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index 8aba426a3290..728044177252 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -233,6 +233,7 @@ int kvm_riscv_gstage_map_page(struct kvm_gstage *gstage,
 			      struct kvm_gstage_mapping *out_map)
 {
 	bool found_leaf;
+	unsigned long leaf_size;
 	u32 ptep_level;
 	pgprot_t prot;
 	pte_t *ptep;
@@ -309,6 +310,21 @@ int kvm_riscv_gstage_map_page(struct kvm_gstage *gstage,
 		}
 	}
 
+	/*
+	 * If lower-level page tables already exist, map at ptep_level to avoid
+	 * overwriting them in kvm_riscv_gstage_set_pte(). For example, for a
+	 * 1G range, map 2M at an empty PMD entry or 4K at an empty PTE entry.
+	 */
+	if (unlikely(ptep_level < out_map->level)) {
+		ret = gstage_level_to_page_size(gstage, ptep_level, &leaf_size);
+		if (ret)
+			return ret;
+
+		out_map->level = ptep_level;
+		out_map->addr = ALIGN_DOWN(gpa, leaf_size);
+		hpa += out_map->addr - ALIGN_DOWN(gpa, page_size);
+	}
+
 	out_map->pte = pfn_pte(PFN_DOWN(hpa), prot);
 	out_map->pte = pte_mkdirty(out_map->pte);
 
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index c2a151974166..10b4229e6e06 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -485,7 +485,7 @@ static int get_hva_mapping_size(struct kvm *kvm,
 static unsigned long transparent_hugepage_adjust(struct kvm *kvm,
 						 struct kvm_memory_slot *memslot,
 						 unsigned long hva,
-						 kvm_pfn_t *hfnp, gpa_t *gpa)
+						 kvm_pfn_t *hfnp)
 {
 	kvm_pfn_t hfn = *hfnp;
 
@@ -501,7 +501,6 @@ static unsigned long transparent_hugepage_adjust(struct kvm *kvm,
 		if (sz < PMD_SIZE)
 			return sz;
 
-		*gpa &= PMD_MASK;
 		hfn &= ~(PTRS_PER_PMD - 1);
 		*hfnp = hfn;
 
@@ -727,7 +726,7 @@ int kvm_riscv_mmu_map(struct kvm_vcpu *vcpu, struct kvm_memory_slot *memslot,
 	 * so do not promote them through the THP helper.
 	 */
 	if (!logging && !is_hugetlb && vma_pagesize == PAGE_SIZE)
-		vma_pagesize = transparent_hugepage_adjust(kvm, memslot, hva, &hfn, &gpa);
+		vma_pagesize = transparent_hugepage_adjust(kvm, memslot, hva, &hfn);
 
 	if (writable) {
 		mark_page_dirty_in_slot(kvm, memslot, gfn);

base-commit: 8511a85fc7949d54d01f724982d7ff669499607b
-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

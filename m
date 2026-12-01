Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADADE606A332
	for <kvm-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 17:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kx56SzzM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ebYQ68xm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=enNFmfva
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Zpu2QqTQP3bG1UJikwquCGB2IzvnAgnuknMDgpezRk8=; b=kx56SzzML7mkxcS7BSVkR/rmh3
	3YgNJxK8bPIBN/wmLDn8XSwM9nmJoAITUC2cmGrCZCzoNDXTSWZH3qtcMRAEqCG2yaH/ROt1L5icX
	aAO71BKC3/o57TclhD1Uv3pkkKgViv7xpzFo1BuXghlt637C9wt4xSinolHTAlqHzdtH049iXr6mI
	ZZ60yih0vqbnzxHfu6AbSb70xspuX4jChxkmLRkQAWG/sZ6xTXOQlfnXMLF1sx34BqKqElOV8N8EK
	BXJbStX8fxkNS/gc0DuZjSkcwjP/CqIfy+TdvxeBypVW0st8IpaqjvOWD3w/zbbFj/c7TWUnmVzIG
	Wt5Ugd3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRLI-00000008rWL-1kj0;
	Tue, 01 Dec 2026 17:08:36 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRLG-00000008rTa-1Beo;
	Tue, 01 Dec 2026 17:08:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=WJKXydm3RcZqe2swptu8gjbuaO5y1v2wEvf20UDfTsg=; b=ebYQ68xm7tERREY7dozmWIgLvR
	Jj6xVKz0b1SRGkg9wLk3oZxE7Sf8ydwMn2t9OdswX++EBvvPjH8251njDX7gu1ASsfP1nIKg/686o
	Vq8iQvAogRs5P4cXSMtvXEGmsAmGeTJ56O3zTT360VoQn+37az4Hv26wE3qkFG1ItlbRrJm5copDL
	MuXHnuI37xoytr66ZUUioDeKVO3jsNyT/tQAQaZnmKAqfADcCszc0ZlC5H+0An9DD77w5qQw7lJJC
	t8DLctCXCoYnHXyxJoOEg7LvccSk2h/D8AF922OrqSKmkCu/ijYy1b5UPxdH3qiVwOqqTYHpEvCmb
	67D2OSRw==;
Received: from foss.arm.com ([217.140.110.172])
	by desiato.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRL8-0000000BI5H-1jk0;
	Tue, 01 Dec 2026 17:08:31 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 422D71BC0;
	Tue,  1 Dec 2026 09:08:20 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9E1F43F7D8;
	Tue,  1 Dec 2026 09:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144903; bh=lhgzLbwcXpI+isaWkTv9eT0oLI8tcMV5RkIve7EUEww=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=enNFmfvamhTUgzyEzVjW95bpGZb0WRX1PXP7JirWoYBCgoXLvzReXCakOZR3NT1mF
	 QmcStUyS4oJ6Ad9isJGw7glL0MmhPiXGePOqa9Lz9+/079Re9UPS9JOvyV4e2lIgkG
	 AMONtEwF0GCmCNHiiifBrh/xVcT1Ube0a1cQ1/Gw=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:11 +0000
Subject: [PATCH v4 09/20] RISC-V: KVM: Don't pass stack copies of pXd to
 pXd_offset()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
To: Russell King <linux@armlinux.org.uk>, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, 
 Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>, 
 Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jonas Bonn <jonas@southpole.se>, 
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, 
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
 linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>, 
 Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2213; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=lhgzLbwcXpI+isaWkTv9eT0oLI8tcMV5RkIve7EUEww=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv6+JytxXXV4wI3Q677tsXIQ+4QaG9+F7uLNj
 agc+CaiMHeJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vgAKCRBt1cPRWsUx
 M20LC/9oVNKlpANgy64GgKBjyZ5H/PXRiZYq88AS9xUbbcZkPSmxaR+Iz0bW8hT7iZHTHq4U+zQ
 baZ0Xuif22gcw9XA+RVQwtcSjW9s8CBe/qkRN7iNi1QEB9vpZWtNdez8kFQbCTDHYvcLzsmpk0a
 XuuDlyFO53cwoxeVyFPRQcoSusjcz6jCrNwFg/59y8gPSd8AA1jz1SgAD2f0dNBT5NDOxws+Abo
 bbpxDX4deYm1oHgJd4CtLOe4/iCS+UGVUZJ0dF2Osvg3KOqBhEXPQjL3Y27ohrwFxsiDUKC/o1w
 lWZhj1WZ5y4qECAUv++x7VGijXWPZHPKKoajEkki+7DO8zbUC6CgARNMWPyCX9/Shfv1gcA4BPH
 ttROsQyjjwUhPoSs6rWNMlhzlQsKyv84sPlw3VI1fP7M8jKbaHPRBRTw6/iazpoTTJ96SS6pOtB
 sXBqGt83Fvw2TrKqfrbGLmYeWCJuCkpN19P55mPySMKcxctD2M5f4tzQpkwQxOj65E4p8=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_170829_342260_E5A8F872 
X-CRM114-Status: GOOD (  12.13  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The behaviour of pXdp_get() will change with generic compile-time folded
page tables. To prepare for that, rework get_hva_mapping_size() to avoid
passing the address of a stack copy of a pXd to pXd_offset(), so that
the folded entries' value is ignored.

Replace these uses of stack-based pXd values with pXd_offset_lockless().
There should be no functional change.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 arch/riscv/kvm/mmu.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index 738d9ee1eac9d..5d5225f006ee5 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -450,10 +450,10 @@ static int get_hva_mapping_size(struct kvm *kvm,
 {
 	int size = PAGE_SIZE;
 	unsigned long flags;
-	pgd_t pgd;
-	p4d_t p4d;
-	pud_t pud;
-	pmd_t pmd;
+	pgd_t *pgdp, pgd;
+	p4d_t *p4dp, p4d;
+	pud_t *pudp, pud;
+	pmd_t *pmdp, pmd;
 
 	/*
 	 * Disable IRQs to prevent concurrent tear down of host page tables,
@@ -469,15 +469,18 @@ static int get_hva_mapping_size(struct kvm *kvm,
 	 * value) and then p*d_offset() walks into the target huge page instead
 	 * of the old page table (sees the new value).
 	 */
-	pgd = pgdp_get(pgd_offset(kvm->mm, hva));
+	pgdp = pgd_offset(kvm->mm, hva);
+	pgd = pgdp_get(pgdp);
 	if (pgd_none(pgd))
 		goto out;
 
-	p4d = p4dp_get(p4d_offset(&pgd, hva));
+	p4dp = p4d_offset_lockless(pgdp, pgd, hva);
+	p4d = p4dp_get(p4dp);
 	if (p4d_none(p4d) || !p4d_present(p4d))
 		goto out;
 
-	pud = pudp_get(pud_offset(&p4d, hva));
+	pudp = pud_offset_lockless(p4dp, p4d, hva);
+	pud = pudp_get(pudp);
 	if (pud_none(pud) || !pud_present(pud))
 		goto out;
 
@@ -486,7 +489,8 @@ static int get_hva_mapping_size(struct kvm *kvm,
 		goto out;
 	}
 
-	pmd = pmdp_get(pmd_offset(&pud, hva));
+	pmdp = pmd_offset_lockless(pudp, pud, hva);
+	pmd = pmdp_get(pmdp);
 	if (pmd_none(pmd) || !pmd_present(pmd))
 		goto out;
 

-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

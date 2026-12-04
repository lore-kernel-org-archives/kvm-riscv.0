Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A68606A33B
	for <kvm-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 13:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IdyMc1K3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXzQb45C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RmjsTxgkaRTnTBLf/GvSTSkh5XjrQfvJur0TinektvI=; b=IdyMc1K3PCQrtGl2fvBo2bUTWF
	euGnaKWHeRZkQHS644mmYH0sMYV77VVYI4GjzdK6TsY4nVjvp/A2YjH1iFf7uuL9mp2/dbDFKeZrc
	hM4fCwN2QDz9+W6rXBBkFv6TMThBR6WwH05T/xvVUFwEtzcUroKr7ApVthXM7Esj1GBnYBzQHcCJX
	Yx3Md32g+DpDW6NXQeyLsy2aKpQMoyTceYaCLlXSqODHp8Ne7eVVsJoanYEldhj0DdSxt61CP/ppL
	oQQjrltVwIpaO9CIR2122qMYTTkddBEsFVX1tzcFSBiH+k57+SkBGTuvti9KrWN3e5Fj6wpIx4P7S
	t9FjVRWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTK5-00000000ONF-08it;
	Fri, 04 Dec 2026 13:27:37 +0000
Received: from mail-pj2-x00.google.com ([2607:f8b0:4864:39::])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTK1-00000000OK1-1xb2
	for kvm-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 13:27:36 +0000
Received: by mail-pj2-x00.google.com with SMTP id 98e67ed59e1d1-3b41c8d9767so401508a91.1
        for <kvm-riscv@lists.infradead.org>; Fri, 04 Dec 2026 05:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390852; x=1796995652; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ThgcogoUie5TwNZa/dvXJP0+V2Z3PNHKmbdUKdg3Xxg=;
        b=MXzQb45CVOJs7exPwTYgfYhgQLKksYAW7Wlb1WhJBxIkthLEy30rIWN3GxvY2dzr56
         wZ5r+KCbKdoY8mwDwzGk788ajdJ++VP96vGIlr8QKuNGgVP+aTtx4tiF0HQPP8y9P1KF
         v1f5hqCw9CSjm/uZQe+5qNDaozjRFBWACL7DrAQjx8uGUWlVaqDJJ92sa0NizcHz1CWG
         +LZ/M07tL8lMm2i3r4vAdipmR7VOOAkdplEg9EOMO/0dCvdE7vpHAZ+sAabWx5jD1zgy
         ltnFNmtcSncVyFVqXuHh3DftBtq8ejSW0WuSXTdds/8eDk5rlemkqedzlC+fD+G1lXN1
         8Dug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390852; x=1796995652;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ThgcogoUie5TwNZa/dvXJP0+V2Z3PNHKmbdUKdg3Xxg=;
        b=umKnUxLD9kIJ0qKaYL6h5b9Yl4bFYukYXW1+n2ZXBQf1OCNXHJ38fHJ9tg6XHkfXAV
         +POrAqNu80jgbKOFtkhNVOS+V7EOvRBdbem66v7Ec7q564t+u75iA5jNffOV1LzNjXyy
         0JnGWRwgfvLJrPG7sacFPtnDXWL/IkqymkZfP5W5GTlzgBldo7RshQ33cOhUA+19AGoS
         zRwl4iOEnTNy/I46z41Nn+xIn/ef1rp8Pfnl6ryf2AIjEzEvW2O6xuuDcoKv8jciSsVF
         o3K7aX7ab8VQSL2CuX6YttG5wxlXYiBwvovQpWSRcaeMAcoh65D7XmQK0GVd0dR7/zXF
         0SFA==
X-Forwarded-Encrypted: i=1; AL+hErHJ6bAOxQike0zrtRflvO1kZvI62n8boP76icX4vnlncOkbhVPeatFTEfAepF/rW4N4hkiBFi4SevA=@lists.infradead.org
X-Gm-Message-State: AB4q+uEW3EExX1ztCaGbd9QGa+TO1CALhhdWx35fLd5N5Z1KtUPd1+VY
	f2Fp6FtPHBkFwa2RIDlK0+Q9s9uaF9jGr+WQ241bf/OF8Ksk+XmFajsS
X-Gm-Gg: AZFdTZdh5TchN6gJtXJzbZ5yKLGKMyrICV6p3eQ37j24re4Ni/i9dYfRdGAdXvh4Phh
	/EzDv/mlC9NActoPqVBASMq6W+hYduBAixfeOGPzjl4rC81cQCvnelVn7367TGgONPNQonzSAo1
	o6MDjKLhNxc8/V++a6habyBqeTajdYX1VB4hSjf9qsQQ6ZlyqgSQe/XgyZ+2IuxOVeJWQzuJ5mL
	I6WyiDE9Qy0kCHhykKtgBYqrZZ9rLdiHzxboI04lkc1nWa7TSxTM5TVjmdgne4Z58R+kPr5Umwl
	JTETBcM0jqtYPCf6vdpRwbbO/0cTkUviuFLGuuei7//obwIVe3PktrKI/Evjqqluw7Yr6EfM00S
	+Y1iFxrUoe9okPrOvhP6icxmrcySHcoOxPDDsG9L7PNvWxQdFWvo+LMmRsuo3cbKA7PQPm2IuzI
	wUHXXyoP9IsuXzdoLQk3KNEiZE7+9lVWH8Sha8c1RUfE8CJPcHHA9mZPoHENeoNyodsDYW/y4J5
	WdWuYx69mndKe4Ro/2YWUOyGWuElddcWUdqZzBz94+NnzyfVIViW4eHdSP1br53EtDRYkpaRh2q
	Ifmo/IhE3vBKmXNTgTUccu98In1PxZsS
X-Received: by 2002:a17:90b:4b8f:b0:3b4:1714:5bfc with SMTP id 98e67ed59e1d1-3b5e06aae54mr1786361a91.61.1796390852382;
        Fri, 04 Dec 2026 05:27:32 -0800 (PST)
Received: from [127.0.1.1] ([2401:c080:1400:1cd5:5400:7ff:fe1a:9a4c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm4016860a91.9.2026.12.04.05.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:27:32 -0800 (PST)
From: "Bingyu.Xian" <shanbeeyoo@gmail.com>
To: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>
Cc: Andrew Jones <andrew.jones@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Shuah Khan <shuah@kernel.org>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	"Bingyu . Xian" <shanbeeyoo@gmail.com>,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] RISC-V: KVM: Expose G-stage page table and mapping stats
Date: Fri,  4 Dec 2026 21:26:50 +0800
Message-Id: <20261204132651.413976-2-shanbeeyoo@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204132651.413976-1-shanbeeyoo@gmail.com>
References: <20261204132651.413976-1-shanbeeyoo@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_052733_558171_E91223DD 
X-CRM114-Status: GOOD (  17.37  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	HK_RANDOM_FROM,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RISC-V KVM currently exposes only KVM_GENERIC_VM_STATS() in
kvm_vm_stats_desc[], leaving userspace VMMs without per-VM visibility
into G-stage page table consumption or leaf mapping granularity.

Add per-VM instantaneous counters to struct kvm_vm_stat:
  - pgtable_pages: total 4K pages allocated for the root PGD and
    lower-level G-stage page tables of the VM.
  - pages_4k, pages_2m, pages_1g (RV64) / pages_4k, pages_4m (RV32):
    number of active G-stage leaf mappings at each supported page size.

All counter updates happen under write_lock(&kvm->mmu_lock) (or during
VM initialization) and are skipped for KVM_GSTAGE_FLAGS_LOCAL contexts.
Page table pages are accounted synchronously when linked or unlinked
rather than inside RCU free callbacks, avoiding lifetime issues while
complementing global/cgroup SecPageTables accounting in commit
a92e6041c5e5 ("RISC-V: KVM: Account G-stage page table memory").

Matching the x86 pages_4k/pages_2m/pages_1g stat names also prepares
RISC-V for KVM selftests such as dirty_log_page_splitting_test.

Assisted-by: YuanSheng: deepseek-v4-pro
Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Bingyu.Xian <shanbeeyoo@gmail.com>
---
 arch/riscv/include/asm/kvm_host.h |  8 +++++
 arch/riscv/kvm/gstage.c           | 60 ++++++++++++++++++++++++++++---
 arch/riscv/kvm/mmu.c              |  2 ++
 arch/riscv/kvm/vm.c               | 10 +++++-
 4 files changed, 75 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_host.h b/arch/riscv/include/asm/kvm_host.h
index bdce08ca4..fd159ba05 100644
--- a/arch/riscv/include/asm/kvm_host.h
+++ b/arch/riscv/include/asm/kvm_host.h
@@ -58,6 +58,14 @@
 
 struct kvm_vm_stat {
 	struct kvm_vm_stat_generic generic;
+	u64 pgtable_pages;
+	u64 pages_4k;
+#ifdef CONFIG_64BIT
+	u64 pages_2m;
+	u64 pages_1g;
+#else
+	u64 pages_4m;
+#endif
 };
 
 struct kvm_vcpu_stat {
diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index 241f4c19c..dc311b77a 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -39,6 +39,41 @@ static void gstage_free_page_table(pte_t *table)
 	call_rcu(&virt_to_page(table)->rcu_head, gstage_free_page_table_rcu);
 }
 
+static void gstage_update_pgtable_stats(struct kvm_gstage *gstage, s64 delta)
+{
+	if ((gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) || !gstage->kvm)
+		return;
+
+	gstage->kvm->stat.pgtable_pages += delta;
+}
+
+static void gstage_update_leaf_stats(struct kvm_gstage *gstage, u32 level, s64 delta)
+{
+	if ((gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) || !gstage->kvm)
+		return;
+
+	switch (level) {
+	case 0:
+		gstage->kvm->stat.pages_4k += delta;
+		break;
+#ifdef CONFIG_64BIT
+	case 1:
+		gstage->kvm->stat.pages_2m += delta;
+		break;
+	case 2:
+		gstage->kvm->stat.pages_1g += delta;
+		break;
+#else
+	case 1:
+		gstage->kvm->stat.pages_4m += delta;
+		break;
+#endif
+	default:
+		WARN_ON_ONCE(1);
+		break;
+	}
+}
+
 static inline unsigned long gstage_pte_index(struct kvm_gstage *gstage,
 					     gpa_t addr, u32 level)
 {
@@ -167,6 +202,7 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstage,
 	u32 current_level = gstage->pgd_levels - 1;
 	pte_t *next_ptep = (pte_t *)gstage->pgd;
 	pte_t *ptep = &next_ptep[gstage_pte_index(gstage, map->addr, current_level)];
+	pte_t old_pte;
 
 	if (current_level < map->level)
 		return -EINVAL;
@@ -186,6 +222,7 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstage,
 			set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
 					      __pgprot(_PAGE_TABLE)));
 			kvm_account_pgtable_pages(next_ptep, 1);
+			gstage_update_pgtable_stats(gstage, 1);
 		} else {
 			next_ptep = (pte_t *)gstage_pte_page_vaddr(pte);
 		}
@@ -194,10 +231,18 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstage,
 		ptep = &next_ptep[gstage_pte_index(gstage, map->addr, current_level)];
 	}
 
-	if (pte_val(*ptep) != pte_val(map->pte)) {
-		bool was_invalid = !pte_val(*ptep);
+	old_pte = ptep_get(ptep);
+	if (pte_val(old_pte) != pte_val(map->pte)) {
+		bool was_invalid = !pte_val(old_pte);
+		bool was_leaf = gstage_pte_leaf(old_pte);
+		bool is_leaf = gstage_pte_leaf(map->pte);
+
 		set_pte(ptep, map->pte);
-		if (gstage_pte_leaf(map->pte) &&
+		if (!was_leaf && is_leaf)
+			gstage_update_leaf_stats(gstage, current_level, 1);
+		else if (was_leaf && !is_leaf)
+			gstage_update_leaf_stats(gstage, current_level, -1);
+		if (is_leaf &&
 		    !(was_invalid && riscv_has_extension_unlikely(RISCV_ISA_EXT_SVVPTC)))
 			gstage_tlb_flush(gstage, current_level, map->addr);
 	}
@@ -384,6 +429,9 @@ bool kvm_riscv_gstage_split_huge(struct kvm_gstage *gstage,
 		set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
 				__pgprot(_PAGE_TABLE)));
 		kvm_account_pgtable_pages(next_ptep, 1);
+		gstage_update_pgtable_stats(gstage, 1);
+		gstage_update_leaf_stats(gstage, current_level, -1);
+		gstage_update_leaf_stats(gstage, current_level - 1, PTRS_PER_PTE);
 
 		if (flush)
 			gstage_tlb_flush(gstage, current_level, addr);
@@ -427,11 +475,15 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
 		for (i = 0; i < PTRS_PER_PTE; i++)
 			flush |= kvm_riscv_gstage_op_pte(gstage, addr + i * next_page_size,
 							 &next_ptep[i], next_ptep_level, op);
-		if (op == GSTAGE_OP_CLEAR)
+		if (op == GSTAGE_OP_CLEAR) {
+			gstage_update_pgtable_stats(gstage, -1);
 			gstage_free_page_table(next_ptep);
+		}
 	} else {
 		if (op == GSTAGE_OP_CLEAR) {
 			set_pte(ptep, __pte(0));
+			if (gstage_pte_leaf(pte))
+				gstage_update_leaf_stats(gstage, ptep_level, -1);
 			flush = true;
 		} else if (op == GSTAGE_OP_WP) {
 			/*
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index e92d564f9..7b2344f59 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -814,6 +814,7 @@ int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
 		return -ENOMEM;
 	kvm->arch.pgd = page_to_virt(pgd_page);
 	kvm_account_pgtable_pages(kvm->arch.pgd, 1 << order);
+	kvm->stat.pgtable_pages += 1 << order;
 	kvm->arch.pgd_phys = page_to_phys(pgd_page);
 	kvm->arch.pgd_levels = kvm_riscv_gstage_max_pgd_levels;
 	kvm->arch.pgd_split_page_cache.gfp_zero = __GFP_ZERO;
@@ -847,6 +848,7 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
 		 */
 		WRITE_ONCE(kvm->arch.pgd, NULL);
 		kvm->arch.pgd_phys = 0;
+		kvm->stat.pgtable_pages -= 1 << get_order(kvm_riscv_gstage_pgd_size);
 	}
 	write_unlock(&kvm->mmu_lock);
 
diff --git a/arch/riscv/kvm/vm.c b/arch/riscv/kvm/vm.c
index e52498354..1678fa391 100644
--- a/arch/riscv/kvm/vm.c
+++ b/arch/riscv/kvm/vm.c
@@ -14,7 +14,15 @@
 #include <asm/kvm_mmu.h>
 
 const struct kvm_stats_desc kvm_vm_stats_desc[] = {
-	KVM_GENERIC_VM_STATS()
+	KVM_GENERIC_VM_STATS(),
+	STATS_DESC_ICOUNTER(VM, pgtable_pages),
+	STATS_DESC_ICOUNTER(VM, pages_4k),
+#ifdef CONFIG_64BIT
+	STATS_DESC_ICOUNTER(VM, pages_2m),
+	STATS_DESC_ICOUNTER(VM, pages_1g),
+#else
+	STATS_DESC_ICOUNTER(VM, pages_4m),
+#endif
 };
 static_assert(ARRAY_SIZE(kvm_vm_stats_desc) ==
 		sizeof(struct kvm_vm_stat) / sizeof(u64));
-- 
2.34.1



-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

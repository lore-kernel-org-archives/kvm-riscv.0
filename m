Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D36A606A33D
	for <kvm-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 14:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IH5d/bzl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VtjBBwaES+8c75mv8T6gKFe00EDbNexomMye1XRThkI=; b=IH5d/bzllsQNrok4XfNY6BpZtF
	yQ9FH5OhgAsFh3qlaf4VQFQMEhGSLsQhtUzMZkrc/F4KC0sV1ldIhaO6E1bsHp+KxWucizA6F3PW+
	aVwg3Y/x05n/KIoP+hIzqgz18SHKK5nQMORfsiKcgWcM8uKHwhWzZDD7zrgL3GFdqsU8PLuYQ9/Sz
	q8myOs64E8s+zAA+8UIHN8pFZCL0eihz3fJbuDwk1fWGJoUE8mCqUKMNd+ZOVzZkPuN0nylbsqdnN
	rP6PXjhSFM/5OKHro84DNBdnUONkDEnz/X48DIwaiO7pKPKk2BMA93adcwELV3ONZsuVUae8TjEzA
	bnZWWqtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2V7-00000004uuC-2YOM;
	Mon, 30 Nov 2026 14:37:05 +0000
Received: from smtp21.cstnet.cn ([159.226.251.21] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2V2-00000004usO-13yI;
	Mon, 30 Nov 2026 14:37:03 +0000
Received: from k3-03 (unknown [159.226.43.8])
	by APP-01 (Coremail) with SMTP id qwCowACXvvjbiQ1rz6IGAg--.5055S2;
	Mon, 30 Nov 2026 22:36:12 +0800 (CST)
From: Tan Chi <tanchi25@mails.ucas.ac.cn>
To: anup@brainfault.org
Cc: atish.patra@linux.dev,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	yosry@kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	cgroups@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lkp@intel.com,
	tanchi25@mails.ucas.ac.cn
Subject: [PATCH v3] RISC-V: KVM: Account G-stage page table memory
Date: Mon, 30 Nov 2026 22:36:09 +0800
Message-ID: <20261130143609.269283-1-tanchi25@mails.ucas.ac.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: qwCowACXvvjbiQ1rz6IGAg--.5055S2
X-Coremail-Antispam: 1UD129KBjvJXoWxuFW5Xry7Kw13Cw4fJF4Utwb_yoW7uF15pF
	WkC34S9w4rJ34fCr13JwnF9r13GayrWrZ8Aryq9a45ZFnxJr9ayw1vqry2vFn8XrykAFWf
	XrZIgFyYvr40ywUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUP014x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4U
	JVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r4j6F
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I
	648v4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_GFv_Wrylc2xSY4AK67
	AK6ry5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAF
	wI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8ZVWrXwCIc4
	0Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AK
	xVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr
	1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7sRECD7DUU
	UUU==
X-CM-SenderInfo: pwdquxrlsvqzpdlo2hpxfd2hldfou0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_063700_726313_7C913F87 
X-CRM114-Status: GOOD (  14.46  )
X-Spam-Score: -4.2 (----)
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

RISC-V KVM currently does not account G-stage page table memory
in NR_SECONDARY_PAGETABLE.

Use kvm_account_pgtable_pages() to account for the allocation and
freeing of the root and lower-level page tables, including those
allocated when splitting huge page mappings.

This makes G-stage page table memory usage visible through
SecPageTables in /proc/meminfo and sec_pagetables in the cgroup
memory.stat interface.

Update the documentation accordingly.

Tested on a RISC-V KVM host running under QEMU TCG with Sv57x4.
The observed G-stage page table memory usage was:

  100 empty VMs:                         1600 KiB
  8 GiB sparsely mapped with 4 KiB pages: 16448 KiB
  256 MiB mapped with 2 MiB pages:          36 KiB
  After enabling dirty logging:           548 KiB

The accounting in /proc/meminfo, /proc/vmstat and cgroup
memory.stat matched the expected values and returned to zero
after destroying the VMs.

This reimplements the work originally proposed by Yosry Ahmed
in 2022, adapted to the current G-stage MMU code.

Link: https://lore.kernel.org/r/20220426053904.3684293-6-yosryahmed@google.com

Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
---
Changes in v3:
- Rebase on riscv_kvm_queue.
- Move page table unaccounting to the RCU callbacks to match
  the deferred freeing of G-stage page tables.

Changes in v2:
- Use the allocation order to calculate the number of root page
  table pages, fixing a Clang warning reported by the kernel test
  robot.
  https://lore.kernel.org/oe-kbuild-all/20261126015340.s7bzBtEB-lkp@intel.com/

 Documentation/admin-guide/cgroup-v2.rst | 4 ++--
 Documentation/filesystems/proc.rst      | 2 +-
 arch/riscv/kvm/gstage.c                 | 7 ++++++-
 arch/riscv/kvm/mmu.c                    | 9 ++++++---
 4 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 9e3c67b02ae2..c79d6432ecc3 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -1591,8 +1591,8 @@ The following nested keys are defined.
 
 	  sec_pagetables
 		Amount of memory allocated for secondary page tables,
-		this currently includes KVM mmu allocations on x86
-		and arm64 and IOMMU page tables.
+		this currently includes KVM mmu allocations on x86,
+		arm64 and riscv and IOMMU page tables.
 
 	  percpu (npn)
 		Amount of memory used for storing per-cpu kernel
diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..cd1a74da287c 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1208,7 +1208,7 @@ PageTables
               Memory consumed by userspace page tables
 SecPageTables
               Memory consumed by secondary page tables, this currently includes
-              KVM mmu and IOMMU allocations on x86 and arm64.
+              KVM mmu and IOMMU allocations on x86, arm64 and riscv.
 NFS_Unstable
               Always zero. Previously counted pages which had been written to
               the server, but has not been committed to stable storage.
diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index 66e25b6b4743..241f4c19ca18 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -24,7 +24,10 @@ unsigned long kvm_riscv_gstage_max_pgd_levels __ro_after_init = 2;
 
 static void gstage_free_page_table_rcu(struct rcu_head *head)
 {
-	put_page(container_of(head, struct page, rcu_head));
+	struct page *page = container_of(head, struct page, rcu_head);
+
+	kvm_account_pgtable_pages(page_to_virt(page), -1);
+	put_page(page);
 }
 
 /*
@@ -182,6 +185,7 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstage,
 				return -ENOMEM;
 			set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
 					      __pgprot(_PAGE_TABLE)));
+			kvm_account_pgtable_pages(next_ptep, 1);
 		} else {
 			next_ptep = (pte_t *)gstage_pte_page_vaddr(pte);
 		}
@@ -379,6 +383,7 @@ bool kvm_riscv_gstage_split_huge(struct kvm_gstage *gstage,
 
 		set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
 				__pgprot(_PAGE_TABLE)));
+		kvm_account_pgtable_pages(next_ptep, 1);
 
 		if (flush)
 			gstage_tlb_flush(gstage, current_level, addr);
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index dee36dc77c8b..e92d564f9c77 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -802,17 +802,18 @@ long kvm_arch_vcpu_pre_fault_memory(struct kvm_vcpu *vcpu,
 int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
 {
 	struct page *pgd_page;
+	int order = get_order(kvm_riscv_gstage_pgd_size);
 
 	if (kvm->arch.pgd != NULL) {
 		kvm_err("kvm_arch already initialized?\n");
 		return -EINVAL;
 	}
 
-	pgd_page = alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO,
-			       get_order(kvm_riscv_gstage_pgd_size));
+	pgd_page = alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO, order);
 	if (!pgd_page)
 		return -ENOMEM;
 	kvm->arch.pgd = page_to_virt(pgd_page);
+	kvm_account_pgtable_pages(kvm->arch.pgd, 1 << order);
 	kvm->arch.pgd_phys = page_to_phys(pgd_page);
 	kvm->arch.pgd_levels = kvm_riscv_gstage_max_pgd_levels;
 	kvm->arch.pgd_split_page_cache.gfp_zero = __GFP_ZERO;
@@ -823,8 +824,10 @@ int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
 static void kvm_riscv_mmu_free_pgd_rcu(struct rcu_head *head)
 {
 	struct page *page = container_of(head, struct page, rcu_head);
+	int order = get_order(kvm_riscv_gstage_pgd_size);
 
-	__free_pages(page, get_order(kvm_riscv_gstage_pgd_size));
+	kvm_account_pgtable_pages(page_to_virt(page), -(1 << order));
+	__free_pages(page, order);
 }
 
 void kvm_riscv_mmu_free_pgd(struct kvm *kvm)

base-commit: bd68956997dddcc3b1a7dd2fadadf584529027a1
-- 
2.53.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

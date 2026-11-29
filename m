Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30998606A325
	for <kvm-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 14:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EDASQnIw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8m3lgGAjUQDWGWa9MnUbeYt8Gwm9l5vZTpDhSSRgK4U=; b=EDASQnIwXwud4SAqQCs8WDeFEq
	sxVMK91mMB13v5ptRlqlItEq1+gG8CUQtgseePhMWGn4zTDahIitBkM4kewjlXepRdRCrxQn/7u8W
	ca/5gLaRD2HJY7tes2AkKek+vfj4f/EMQXh0LXeKoNDRlY9POi8XdigfItaSTR3MFYy2KQ+Pzrv9t
	2uVnBBNhAZhPZ5I9glLg+aQkxpKdo59aH2dVYmkD0zs9NgCwgVkrVzy55B+iS9v9Nq1djJKAoH0/i
	cGhOal3cGbccNp/hSSgRhPNG+yEKBIa9nAqKmIA+DaX2NC2m3uDa5nzF+MSP2Pu3xmMN3AxQZLY4g
	GdCoeiCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfoa-0000000277G-3cI4;
	Sun, 29 Nov 2026 14:23:40 +0000
Received: from smtp21.cstnet.cn ([159.226.251.21] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfoQ-0000000270S-2ZNq;
	Sun, 29 Nov 2026 14:23:35 +0000
Received: from k3-03 (unknown [159.226.43.8])
	by APP-01 (Coremail) with SMTP id qwCowACnzvhNNQxromD3AQ--.42652S4;
	Sun, 29 Nov 2026 22:23:14 +0800 (CST)
From: Tan Chi <tanchi25@mails.ucas.ac.cn>
To: anup@brainfault.org
Cc: atish.patra@linux.dev,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	Tan Chi <tanchi25@mails.ucas.ac.cn>
Subject: [RFC PATCH 2/3] KVM: riscv: Reclaim G-stage page tables on memslot removal
Date: Sun, 29 Nov 2026 22:22:51 +0800
Message-ID: <20261129142252.171879-3-tanchi25@mails.ucas.ac.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129142252.171879-1-tanchi25@mails.ucas.ac.cn>
References: <20261129142252.171879-1-tanchi25@mails.ucas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: qwCowACnzvhNNQxromD3AQ--.42652S4
X-Coremail-Antispam: 1UD129KBjvJXoWxtryxCr13Zw47XFy7Kr1rZwb_yoW3uw45pF
	WDGrnakr4rX393ZFnrtF4DZrnxuw4kGFn8GryrCrn8A3Z8tr4I9rn5ur9Fvr15JryrXFWa
	9F45G3W8Gr48twUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUHj14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jryl82xGYIkIc2
	x26xkF7I0E14v26r4j6ryUM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJw
	A2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAa
	c4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzV
	Aqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S
	6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxw
	ACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_Xryl
	42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJV
	WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAK
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F
	4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY
	6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfU1zuWDUUUU
X-CM-SenderInfo: pwdquxrlsvqzpdlo2hpxfd2hldfou0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_062331_095064_F851AC84 
X-CRM114-Status: GOOD (  16.33  )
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

G-stage unmapping clears leaf PTEs but retains the underlying page
tables until the VM is destroyed, leaving unused page tables allocated
even after memslot removal.

Extend the recursive unmap walker to detach fully covered page tables
that are empty after unmapping. Collect detached page tables in a list,
invalidate cached non-leaf PTEs and defer freeing the tables through RCU.

Introduce the NONE and ALL reclamation modes and enable reclamation
for memslot removal.

Keep reclamation disabled for I/O unmapping, which currently only
unmaps individual IMSIC pages and does not cover an entire page table.
Leave MMU notifier invalidation unchanged for now.

Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
---
 arch/riscv/include/asm/kvm_gstage.h | 12 ++++-
 arch/riscv/kvm/gstage.c             | 78 +++++++++++++++++++++++++----
 arch/riscv/kvm/mmu.c                |  8 +--
 3 files changed, 84 insertions(+), 14 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm/kvm_gstage.h
index 011525c83055..97fc376ecebe 100644
--- a/arch/riscv/include/asm/kvm_gstage.h
+++ b/arch/riscv/include/asm/kvm_gstage.h
@@ -9,6 +9,15 @@
 
 #include <linux/kvm_types.h>
 
+/*
+ * NONE: Do not reclaim page tables.
+ * ALL: Reclaim fully covered tables that become empty after unmapping.
+ */
+enum kvm_gstage_reclaim_mode {
+	KVM_GSTAGE_RECLAIM_NONE,
+	KVM_GSTAGE_RECLAIM_ALL,
+};
+
 struct kvm_gstage {
 	struct kvm *kvm;
 	unsigned long flags;
@@ -78,7 +87,8 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
 			     pte_t *ptep, u32 ptep_level, enum kvm_riscv_gstage_op op);
 
 bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
-				  gpa_t start, gpa_t size, bool may_block);
+				  gpa_t start, gpa_t size, bool may_block,
+				  enum kvm_gstage_reclaim_mode reclaim_mode);
 
 bool kvm_riscv_gstage_unmap_all(struct kvm_gstage *gstage);
 
diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index dca3cd1c35e4..c8b8297b6610 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -36,6 +36,28 @@ static void gstage_free_page_table(pte_t *table)
 	call_rcu(&virt_to_page(table)->rcu_head, gstage_free_page_table_rcu);
 }
 
+static void gstage_free_page_tables(struct list_head *free_list)
+{
+	struct page *page, *next;
+
+	list_for_each_entry_safe(page, next, free_list, lru) {
+		list_del(&page->lru);
+		gstage_free_page_table(page_address(page));
+	}
+}
+
+static void gstage_reclaim_tables(struct kvm_gstage *gstage,
+				struct list_head *free_list)
+{
+	/*
+	 * Invalidate cached non-leaf PTEs before freeing the
+	 * detached page tables.
+	 */
+	kvm_flush_remote_tlbs(gstage->kvm);
+
+	gstage_free_page_tables(free_list);
+}
+
 static inline unsigned long gstage_pte_index(struct kvm_gstage *gstage,
 					     gpa_t addr, u32 level)
 {
@@ -442,21 +464,29 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
  * Walk adjacent PTEs directly within each table to avoid repeated
  * lookups from the root page table.
  *
+ * Detached tables are added to @free_list for deferred freeing after
+ * TLB synchronization.
+ *
  * Return:
- * 0 - The walk completed.
+ * 1 - The caller may reclaim this table if fully covered.
+ * 0 - The caller must not reclaim this table.
  * -EAGAIN - Rescheduling is needed.
  * Other negative values indicate errors.
  */
 static int gstage_unmap_walk(struct kvm_gstage *gstage,
 			     pte_t *table, u32 level,
 			     gpa_t *addr, gpa_t end,
-			     bool may_block, bool *flush)
+			     bool may_block, bool *flush,
+				 enum kvm_gstage_reclaim_mode reclaim_mode,
+				 struct list_head *free_list)
 {
 	unsigned long page_size;
 	pte_t *ptep, *child;
 	gpa_t child_end;
 	pte_t pte;
 	int ret;
+	bool full;
+	bool reclaimable = true;
 
 	ret = gstage_level_to_page_size(gstage, level, &page_size);
 	if (ret)
@@ -474,6 +504,7 @@ static int gstage_unmap_walk(struct kvm_gstage *gstage,
 				*flush |= kvm_riscv_gstage_op_pte(gstage, *addr, ptep,
 								level, GSTAGE_OP_CLEAR);
 			} else {
+				reclaimable = false;
 				WARN_ONCE(1, "Skip unmap range addr: %#llx, end: %#llx, page_size: %#lx\n",
 					  *addr, end, page_size);
 			}
@@ -482,16 +513,32 @@ static int gstage_unmap_walk(struct kvm_gstage *gstage,
 		} else if (level) {
 			child = (pte_t *)gstage_pte_page_vaddr(pte);
 			child_end = min(end, ALIGN(*addr + 1, page_size));
+
+			full = IS_ALIGNED(*addr, page_size) && (end - *addr) >= page_size;
+
 			ret = gstage_unmap_walk(gstage, child, level - 1,
-						addr, child_end, may_block, flush);
+						addr, child_end, may_block,
+						flush, reclaim_mode, free_list);
 			if (ret < 0)
 				return ret;
+
+			if (reclaim_mode != KVM_GSTAGE_RECLAIM_NONE &&
+				full && ret == 1) {
+				set_pte(ptep, __pte(0));
+				list_add_tail(&virt_to_page(child)->lru, free_list);
+			} else {
+				reclaimable = false;
+			}
 		} else {
+			reclaimable = false;
 			*addr = ALIGN(*addr + 1, page_size);
 		}
 
 		/*
-		 * Unwind the walk before dropping mmu_lock, as the
+		 * Let completed walks return normally so that their callers can
+		 * reclaim fully covered tables before rescheduling.
+		 *
+		 * Otherwise, unwind the walk before dropping mmu_lock, as the
 		 * page table pointers may become invalid while the lock is released.
 		 */
 		if (*addr < end && may_block &&
@@ -500,23 +547,33 @@ static int gstage_unmap_walk(struct kvm_gstage *gstage,
 			return -EAGAIN;
 	}
 
-	return 0;
+	return reclaimable;
 }
 
 static noinline bool gstage_unmap_range_recursive(struct kvm_gstage *gstage,
-				  gpa_t start, gpa_t size, bool may_block)
+				  gpa_t start, gpa_t size, bool may_block,
+				  enum kvm_gstage_reclaim_mode reclaim_mode)
 {
 	int ret;
 	gpa_t addr = start, end = start + size;
 	bool flush = false;
+	LIST_HEAD(free_list);
 
-	if (gstage->flags & KVM_GSTAGE_FLAGS_LOCAL)
+	if (gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) {
 		may_block = false;
+		reclaim_mode = KVM_GSTAGE_RECLAIM_NONE;
+	}
 
 	while (addr < end) {
 		ret = gstage_unmap_walk(gstage, (pte_t *)gstage->pgd,
 					gstage->pgd_levels - 1,
-					&addr, end, may_block, &flush);
+					&addr, end, may_block, &flush,
+					reclaim_mode, &free_list);
+
+		if (!list_empty(&free_list)) {
+			gstage_reclaim_tables(gstage, &free_list);
+			flush = false;
+		}
 
 		if (ret != -EAGAIN || addr >= end)
 			break;
@@ -532,7 +589,8 @@ static noinline bool gstage_unmap_range_recursive(struct kvm_gstage *gstage,
 }
 
 bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
-				  gpa_t start, gpa_t size, bool may_block)
+				  gpa_t start, gpa_t size, bool may_block,
+				  enum kvm_gstage_reclaim_mode reclaim_mode)
 {
 	pte_t *ptep;
 	u32 level;
@@ -547,7 +605,7 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
 	}
 
 	return gstage_unmap_range_recursive(gstage, start, size,
-					    may_block);
+					    may_block, reclaim_mode);
 }
 
 /*
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index 7758e3f03bd7..9653a7c1e7cd 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -93,7 +93,8 @@ void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long size)
 	kvm_riscv_gstage_init(&gstage, kvm);
 
 	write_lock(&kvm->mmu_lock);
-	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
+	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false,
+							KVM_GSTAGE_RECLAIM_NONE);
 	write_unlock(&kvm->mmu_lock);
 
 	if (flush)
@@ -210,7 +211,8 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
 	kvm_riscv_gstage_init(&gstage, kvm);
 
 	write_lock(&kvm->mmu_lock);
-	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
+	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false,
+							KVM_GSTAGE_RECLAIM_ALL);
 	write_unlock(&kvm->mmu_lock);
 	if (flush)
 		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
@@ -342,7 +344,7 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 	kvm_riscv_gstage_init(&gstage, kvm);
 	flush = kvm_riscv_gstage_unmap_range(&gstage, range->start << PAGE_SHIFT,
 					     (range->end - range->start) << PAGE_SHIFT,
-					     range->may_block);
+					     range->may_block, KVM_GSTAGE_RECLAIM_NONE);
 	if (flush)
 		kvm_flush_remote_tlbs_range(kvm, range->start,
 					    range->end - range->start);
-- 
2.53.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

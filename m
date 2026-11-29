Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF40E606A31C
	for <kvm-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 14:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2I9b/VpW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PcgHOKmKJWCzGPEXi6jU0ega3XlptCkCthcoBgsqDzk=; b=2I9b/VpWEC7WuynpG87kQJt4NG
	ui3n7DqwPXuyO92/HP81X9URiAFCPoqiXzMw1hWsp56vIYCMqap3kjMuFz/RkHBhQW76/0BApgPjj
	DmY6OWW7I7FJzCFsybAHkhuP9P5jhTw6Z+hqPIiFyVTSFhXwiJ/XQ6p+EHr1m3D+YDQWvKBo5GbjN
	wIw/Su4NL4BTsmjvHyitVA457PphONCGSy1B3UmXkzFjvfLAoyksOPQaTUOootZAifPCZ//iU1ZwI
	Yxh0Av8YLen/42NYMEF7ZJMv9GC572x+ZPHWfrvgJt5q6I89y2gXXnBqnxLAJrYt/6jIpPYwflIOb
	8bk98TJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfoV-0000000273R-1HTs;
	Sun, 29 Nov 2026 14:23:35 +0000
Received: from smtp21.cstnet.cn ([159.226.251.21] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfoR-0000000270c-20Fo;
	Sun, 29 Nov 2026 14:23:34 +0000
Received: from k3-03 (unknown [159.226.43.8])
	by APP-01 (Coremail) with SMTP id qwCowACnzvhNNQxromD3AQ--.42652S3;
	Sun, 29 Nov 2026 22:23:13 +0800 (CST)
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
Subject: [RFC PATCH 1/3] KVM: riscv: Introduce a recursive G-stage unmap walker
Date: Sun, 29 Nov 2026 22:22:50 +0800
Message-ID: <20261129142252.171879-2-tanchi25@mails.ucas.ac.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129142252.171879-1-tanchi25@mails.ucas.ac.cn>
References: <20261129142252.171879-1-tanchi25@mails.ucas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: qwCowACnzvhNNQxromD3AQ--.42652S3
X-Coremail-Antispam: 1UD129KBjvJXoWxKryrXry7uw13CF1xCr4UArb_yoW7Wr1Upr
	Z8GrWfCrs5Xws3G3ZxtF4DZwnxKws3KF45JryrAr1kZF98Xr4agr1DWrZIvF45Jr93X3y3
	uFs8JF4rGr4xtr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUHj14x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr4l82xGYIkIc2
	x26xkF7I0E14v26r1I6r4UM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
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
	6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUe0eHDUUUU
X-CM-SenderInfo: pwdquxrlsvqzpdlo2hpxfd2hldfou0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_062331_954650_97787451 
X-CRM114-Status: GOOD (  15.94  )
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

To support subsequent page table reclamation, introduce a recursive
G-stage page table walker, similar to the arm64 stage-2 page table
walker. Walk adjacent PTEs directly within each page table instead
of repeatedly walking from the root.

Initial tests with memslot_perf_test under QEMU TCG showed a 6-10%
increase in single-page unmap time with the recursive walker.
Retaining the existing leaf lookup path in preliminary tests brought
the unmap time close to the baseline. Since single-page unmapping
does not benefit from walking adjacent PTEs, handle it separately
and move the recursive walk into a separate function.

Unwind the recursive walk before dropping mmu_lock for rescheduling,
as page table pointers may become invalid while the lock is released.
Resume the walk from the updated address after reacquiring the lock.

Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
---
 arch/riscv/kvm/gstage.c | 119 ++++++++++++++++++++++++++++++++--------
 1 file changed, 95 insertions(+), 24 deletions(-)

diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index f4ed659b11e9..dca3cd1c35e4 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -437,48 +437,119 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gstage, gpa_t addr,
 	return flush;
 }
 
-bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
-				  gpa_t start, gpa_t size, bool may_block)
+/*
+ * Walk the G-stage page tables recursively to unmap the given range.
+ * Walk adjacent PTEs directly within each table to avoid repeated
+ * lookups from the root page table.
+ *
+ * Return:
+ * 0 - The walk completed.
+ * -EAGAIN - Rescheduling is needed.
+ * Other negative values indicate errors.
+ */
+static int gstage_unmap_walk(struct kvm_gstage *gstage,
+			     pte_t *table, u32 level,
+			     gpa_t *addr, gpa_t end,
+			     bool may_block, bool *flush)
 {
-	int ret;
-	pte_t *ptep;
-	u32 ptep_level;
-	bool found_leaf;
 	unsigned long page_size;
-	gpa_t addr = start, end = start + size;
-	bool flush = false;
+	pte_t *ptep, *child;
+	gpa_t child_end;
+	pte_t pte;
+	int ret;
 
-	while (addr < end) {
-		found_leaf = kvm_riscv_gstage_get_leaf(gstage, addr, &ptep, &ptep_level);
-		ret = gstage_level_to_page_size(gstage, ptep_level, &page_size);
-		if (ret)
-			break;
+	ret = gstage_level_to_page_size(gstage, level, &page_size);
+	if (ret)
+		return ret;
 
-		if (!found_leaf) {
-			addr = ALIGN(addr + 1, page_size);
-		} else {
-			if (!(addr & (page_size - 1)) && ((end - addr) >= page_size))
-				flush |= kvm_riscv_gstage_op_pte(gstage, addr, ptep,
-								 ptep_level, GSTAGE_OP_CLEAR);
-			else {
+	ptep = &table[gstage_pte_index(gstage, *addr, level)];
+
+	for (; *addr < end; ptep++) {
+		pte = ptep_get(ptep);
+
+		if (!pte_val(pte)) {
+			*addr = ALIGN(*addr + 1, page_size);
+		} else if (gstage_pte_leaf(pte)) {
+			if (IS_ALIGNED(*addr, page_size) && end - *addr >= page_size) {
+				*flush |= kvm_riscv_gstage_op_pte(gstage, *addr, ptep,
+								level, GSTAGE_OP_CLEAR);
+			} else {
 				WARN_ONCE(1, "Skip unmap range addr: %#llx, end: %#llx, page_size: %#lx\n",
-						addr, end, page_size);
+					  *addr, end, page_size);
 			}
 
-			addr += page_size;
+			*addr = ALIGN(*addr + 1, page_size);
+		} else if (level) {
+			child = (pte_t *)gstage_pte_page_vaddr(pte);
+			child_end = min(end, ALIGN(*addr + 1, page_size));
+			ret = gstage_unmap_walk(gstage, child, level - 1,
+						addr, child_end, may_block, flush);
+			if (ret < 0)
+				return ret;
+		} else {
+			*addr = ALIGN(*addr + 1, page_size);
 		}
 
+		/*
+		 * Unwind the walk before dropping mmu_lock, as the
+		 * page table pointers may become invalid while the lock is released.
+		 */
+		if (*addr < end && may_block &&
+		    (need_resched() ||
+		     rwlock_needbreak(&gstage->kvm->mmu_lock)))
+			return -EAGAIN;
+	}
+
+	return 0;
+}
+
+static noinline bool gstage_unmap_range_recursive(struct kvm_gstage *gstage,
+				  gpa_t start, gpa_t size, bool may_block)
+{
+	int ret;
+	gpa_t addr = start, end = start + size;
+	bool flush = false;
+
+	if (gstage->flags & KVM_GSTAGE_FLAGS_LOCAL)
+		may_block = false;
+
+	while (addr < end) {
+		ret = gstage_unmap_walk(gstage, (pte_t *)gstage->pgd,
+					gstage->pgd_levels - 1,
+					&addr, end, may_block, &flush);
+
+		if (ret != -EAGAIN || addr >= end)
+			break;
+
 		/*
 		 * If the range is too large, release the kvm->mmu_lock
 		 * to prevent starvation and lockup detector warnings.
 		 */
-		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < end)
-			cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
+		cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
 	}
 
 	return flush;
 }
 
+bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
+				  gpa_t start, gpa_t size, bool may_block)
+{
+	pte_t *ptep;
+	u32 level;
+
+	if (size == PAGE_SIZE && IS_ALIGNED(start, PAGE_SIZE)) {
+		if (!kvm_riscv_gstage_get_leaf(gstage, start, &ptep, &level))
+			return false;
+
+		if (!level)
+			return kvm_riscv_gstage_op_pte(gstage, start, ptep,
+						      level, GSTAGE_OP_CLEAR);
+	}
+
+	return gstage_unmap_range_recursive(gstage, start, size,
+					    may_block);
+}
+
 /*
  * Clear every G-stage mapping and free all page tables below the PGD.
  * kvm_riscv_gstage_unmap_range() only clears leaf PTEs and leaves the
-- 
2.53.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

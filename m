Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C47606A32D
	for <kvm-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 14:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=omb3s3eD;
	dkim=temperror header.d=std.uestc.edu.cn header.i=@std.uestc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=d3e0IVw1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UIGu9VyK8CPqqzx81cJOxsK7DatMIyi3JhbS8035yXA=; b=omb3s3eDBTGNUgKR7l/elDn/R4
	7pn4mmB4k8Uryn1oL/cyT6+19WS8dfH4bU6pVSXF3dcl0VctiUW8T0CfFIdioW0mqF/1Jso1c4fov
	nkX13faVp93UqRN2L6AuID3Xudyd/2SQw/nvS4RSFn9rIPT4g0FzL9Z/EWmkHRfGVyQLTq1GFdRjD
	58qt4dhc2+Hw+P1aUQzzophXLpK/1Qxt7JxwHxPy0XSagz2MGr0wq8FaQAabQ10aCU9Kl+qoI7+zm
	1VFE29PBHEtfo3WCYT4ORlf9VOCSW1KsqhlC/jY04g4j26zs5aSYIeblqKULUjKu+504h5Vhl0Xl1
	K262pRmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2KJ-00000004sKD-3gOA;
	Mon, 30 Nov 2026 14:25:55 +0000
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2KC-00000004sI4-0Aaw;
	Mon, 30 Nov 2026 14:25:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=std.uestc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=SyDkFWhM//
	9Z1j7nmQozaV9tJxQbGXNE5AqxuvjFYLA=; b=d3e0IVw1P3+ZM3cbNxljdJBzN1
	rg9MkJYnGOgwm5zoTcFTV1EasKAslCaXVOUOznMr0Wnt8KpEPjLDgw0N3RnCNQms
	lPclrLofVGuP2dzuiGbIMWtDNAcmU895I58G2vyF67bXwMwp7web1z1GaRCNyJ04
	9syJCzOFzU0ZvX/oU=
Received: from DESKTOP-83GIB1G.localdomain (unknown [240c:c983:5:1c2:c9df:6f83:5d9:377d])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkCWmv22hg1raR9pAg--.24769S2;
	Mon, 30 Nov 2026 22:25:23 +0800 (CST)
From: Hongtan Zhang <zhanght@std.uestc.edu.cn>
To: kvm-riscv@lists.infradead.org
Cc: Hongtan Zhang <zhanght@std.uestc.edu.cn>,
	Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: [RFC PATCH] RISC-V: KVM: Reuse the leaf table in masked G-stage write protection
Date: Mon, 30 Nov 2026 22:22:42 +0800
Message-ID: <20261130142243.36831-1-zhanght@std.uestc.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: BbQMCkCWmv22hg1raR9pAg--.24769S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCFWDKw4ktrW3uw4UCF1Utrb_yoW5tFyDpr
	Wq9FyYkrZ3Xws5G3s7trW8Zr9I9rs3JanxJryDGF1Du3s8Xr9avFn7W3WjvFZ8JFn3Ja4j
	vr43Ar1UAr4jqaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9m14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628v
	n2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vEYxyl42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x0JUeKZXUUUUU=
X-CM-SenderInfo: asqsljqsrqijitv6233goxv2lwfovvfxof0/1tbiAQURAmr3J9ed6AABsO
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_062548_952699_2E4E5458 
X-CRM114-Status: GOOD (  11.85  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Masked write protection already skips clear bits in the dirty bitmap.
It still walks from the G-stage root for each selected base page,
even when several pages share a level-0 table.

Reuse the last level-0 PTE to find subsequent selected entries in the
same table. Check each selected entry for a leaf and restart the walk
when the GFN falls outside the cached table. The anchor is local to
one write-protection call under the MMU lock. For a single-bit mask,
do one lookup without entering the reuse loop. Preserve the existing
address alignment when write-protecting a huge leaf.

Tested with RISC-V QEMU TCG (virt, rv64 with H, 4 outer vCPUs, 2 GiB)
against Linux v7.4-rc5 (fe6ff8d5d675c). A one-vCPU KVM selftest used
64 pre-populated 2 MiB mappings with eager splitting enabled. It
cleared the initially set bitmap, let the guest dirty evenly spaced
pages in each word, then timed the next KVM_CLEAR_DIRTY_LOG. Each
value is the median of 10 samples per image and bitmap density.

  Bits per 64-bit word  Control (ms)  Patched (ms)  Time change
                    1        0.2647        0.2506        -5.3%
                    2        0.3266        0.2940       -10.0%
                    4        0.4398        0.3489       -20.7%
                    8        0.6762        0.4952       -26.8%
                   16        1.1766        0.6381       -45.8%
                   32        2.1394        1.0542       -50.7%
                   64        3.9704        1.7569       -55.7%

A separate run with boot order reversed reproduced the gains at 8
and 64 bits per word. The small single-bit difference changed sign
between runs. These measurements cover the clear ioctl under QEMU
TCG.

Both builds passed the exact bitmap checks after guest writes, after
clearing, and after rewriting the same pages. Both also passed a
test with an unaligned memslot whose bitmap word straddles two
level-0 tables. The final candidate passed the partial clear test
across a hugepage boundary.

Link: https://github.com/torvalds/linux/commit/1b5ea65ffde73fc74499ae22b3ea87d0dbf87fb6
Signed-off-by: Hongtan Zhang <zhanght@std.uestc.edu.cn>
---
diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -530,6 +530,8 @@
 bool kvm_riscv_gstage_wp_pt_masked(struct kvm_gstage *gstage, gfn_t base_gfn,
 				   unsigned long mask)
 {
+	gfn_t leaf_anchor_gfn = 0;
+	pte_t *leaf_anchor = NULL;
 	unsigned long page_size;
 	bool flush = false;
 	bool found_leaf;
@@ -538,10 +540,44 @@
 	gpa_t addr = 0;
 	int ret;
 
+	/* A one-bit mask has no subsequent lookup to reuse. */
+	if (mask && !(mask & (mask - 1))) {
+		gpa_t gpa = (base_gfn + __ffs(mask)) << PAGE_SHIFT;
+		unsigned long leaf_size;
+		pte_t *entry;
+		u32 level;
+
+		if (!kvm_riscv_gstage_get_leaf(gstage, gpa, &entry, &level))
+			return false;
+		if (level) {
+			if (gstage_level_to_page_size(gstage, level, &leaf_size))
+				return false;
+			gpa = ALIGN_DOWN(gpa, leaf_size);
+		}
+		return kvm_riscv_gstage_op_pte(gstage, gpa, entry, level,
+					     GSTAGE_OP_WP);
+	}
+
 	while (mask) {
 		addr = (base_gfn + __ffs(mask)) << PAGE_SHIFT;
 
-		found_leaf = kvm_riscv_gstage_get_leaf(gstage, addr, &ptep, &ptep_level);
+		{
+			gfn_t gfn = addr >> PAGE_SHIFT;
+
+			if (leaf_anchor && gfn / PTRS_PER_PTE ==
+					   leaf_anchor_gfn / PTRS_PER_PTE) {
+				ptep = leaf_anchor + (gfn - leaf_anchor_gfn);
+				ptep_level = 0;
+				found_leaf = gstage_pte_leaf(ptep);
+			} else {
+				found_leaf = kvm_riscv_gstage_get_leaf(gstage, addr,
+								      &ptep, &ptep_level);
+				if (found_leaf && !ptep_level) {
+					leaf_anchor = ptep;
+					leaf_anchor_gfn = gfn;
+				}
+			}
+		}
 		ret = gstage_level_to_page_size(gstage, ptep_level, &page_size);
 		if (ret)
 			break;


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

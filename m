Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A4E606A329
	for <kvm-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 14:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YM4t4fUE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ANXK0/Ge0qCY582gkx62hv40ulJsdIxznPAHbfIH8Os=; b=YM4t4fUEdE2dfnh98+w20Us/jd
	MALXVWv8fay6HEyybCpz3sdVxATmk4iq8oOPK+FE2RdpJoXGdTyFs3cRWj0S0qnv8s2l+5APr4CGs
	VF/WEVxc2kinbSY2psr2NhSU0cNfVy48Rv3K2gcv7CP2sCLq0wSNXR1AIVVD0anFl76/S3uak6+0j
	uPVq4zxMdEHab7ad76HXG1LESN6bkcdsnvm3PHd7RBh2f6TDTqrvh+8jKQtZrZ+ixPH9vhL3FRFqE
	M93qav+0IiSYzpSL+xGfvO9Vc2CKsZm8xDWB0X2Lzssj6Ts9AjYl0YDygjglD7jlaKoYcw+YRF8Gu
	cyp1ok4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfoY-0000000275y-2QAP;
	Sun, 29 Nov 2026 14:23:38 +0000
Received: from smtp21.cstnet.cn ([159.226.251.21] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfoQ-0000000270R-2ZnV;
	Sun, 29 Nov 2026 14:23:34 +0000
Received: from k3-03 (unknown [159.226.43.8])
	by APP-01 (Coremail) with SMTP id qwCowACnzvhNNQxromD3AQ--.42652S5;
	Sun, 29 Nov 2026 22:23:15 +0800 (CST)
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
Subject: [RFC PATCH 3/3] KVM: riscv: Selectively reclaim G-stage page tables on invalidation
Date: Sun, 29 Nov 2026 22:22:52 +0800
Message-ID: <20261129142252.171879-4-tanchi25@mails.ucas.ac.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129142252.171879-1-tanchi25@mails.ucas.ac.cn>
References: <20261129142252.171879-1-tanchi25@mails.ucas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: qwCowACnzvhNNQxromD3AQ--.42652S5
X-Coremail-Antispam: 1UD129KBjvJXoWxCFykAF1UZw43Xr13tF4xZwb_yoW5tr18pF
	Z3Crnakr1rXrn3XF9rtF4kuFy8Cws8Gws8JrW5CFn5Aan0kw18Aw1v93s2kry5JFZ5Xay5
	uF45ur18ur4jyaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUHj14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JrWl82xGYIkIc2
	x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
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
	6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUYPETDUUUU
X-CM-SenderInfo: pwdquxrlsvqzpdlo2hpxfd2hldfou0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_062331_109031_147B794E 
X-CRM114-Status: GOOD (  13.16  )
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

Unlike memslot removal, MMU notifier invalidation may be followed by
accesses to the same guest physical addresses. Reclaiming page tables
whenever they become empty may therefore lead to repeated allocation
and freeing of page tables.

However, retaining empty page tables also requires subsequent
invalidations to traverse them even when there are no mappings left
to remove.

Introduce the EMPTY reclamation mode to reclaim fully covered page
table subtrees that contain no leaf mappings before unmapping, while
retaining page tables whose leaf mappings are removed by the current
walk.

Determine whether a page table can be reclaimed during the existing
walk without an additional scan.

A similar approach has been proposed for the x86 TDP MMU [1].

To compare EMPTY and ALL, create a 1 GiB sparse mapping with one
4 KiB mapping per 2 MiB of GPA space. Repeatedly invalidate the
entire range and access only the hot region after each invalidation.

The number of L0 page table allocations across six hot-region
remappings was:

    Hot region       EMPTY       ALL
    --------------------------------
    10%                  0       306
    50%                  0      1530
    90%                  0      2760

Both policies achieved the same page table memory usage after
hot-region remapping in these tests, but EMPTY avoided repeated
allocation of hot page tables.

[1] https://lore.kernel.org/kvm/apVOV56MX4p4anIM@192.168.1.215/

Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
---
 arch/riscv/include/asm/kvm_gstage.h | 2 ++
 arch/riscv/kvm/gstage.c             | 3 +++
 arch/riscv/kvm/mmu.c                | 2 +-
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/include/asm/kvm_gstage.h b/arch/riscv/include/asm/kvm_gstage.h
index 97fc376ecebe..ffc14b2842b0 100644
--- a/arch/riscv/include/asm/kvm_gstage.h
+++ b/arch/riscv/include/asm/kvm_gstage.h
@@ -11,10 +11,12 @@
 
 /*
  * NONE: Do not reclaim page tables.
+ * EMPTY: Reclaim fully covered tables that were already empty.
  * ALL: Reclaim fully covered tables that become empty after unmapping.
  */
 enum kvm_gstage_reclaim_mode {
 	KVM_GSTAGE_RECLAIM_NONE,
+	KVM_GSTAGE_RECLAIM_EMPTY,
 	KVM_GSTAGE_RECLAIM_ALL,
 };
 
diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index c8b8297b6610..25f1bfae157f 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -500,6 +500,9 @@ static int gstage_unmap_walk(struct kvm_gstage *gstage,
 		if (!pte_val(pte)) {
 			*addr = ALIGN(*addr + 1, page_size);
 		} else if (gstage_pte_leaf(pte)) {
+			if (reclaim_mode == KVM_GSTAGE_RECLAIM_EMPTY)
+				reclaimable = false;
+
 			if (IS_ALIGNED(*addr, page_size) && end - *addr >= page_size) {
 				*flush |= kvm_riscv_gstage_op_pte(gstage, *addr, ptep,
 								level, GSTAGE_OP_CLEAR);
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index 9653a7c1e7cd..44ad0515e7b8 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -344,7 +344,7 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 	kvm_riscv_gstage_init(&gstage, kvm);
 	flush = kvm_riscv_gstage_unmap_range(&gstage, range->start << PAGE_SHIFT,
 					     (range->end - range->start) << PAGE_SHIFT,
-					     range->may_block, KVM_GSTAGE_RECLAIM_NONE);
+					     range->may_block, KVM_GSTAGE_RECLAIM_EMPTY);
 	if (flush)
 		kvm_flush_remote_tlbs_range(kvm, range->start,
 					    range->end - range->start);
-- 
2.53.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

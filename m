Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA2C606A323
	for <kvm-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 14:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MHhbUVz2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mtVcGyNvA2a73ukcuIuQrIziOLxaowm+xV8EoXTi/OA=; b=MHhbUVz2MPLTj4ntoVaC0nNB/i
	emz4tGs+hNqgQiG7vNPLXNM/JS0y0h9eD+XLg1rET3klqWVM60JRRfyB1bcnPSzhQ6pjV7eK7GM9R
	mKHZkU3pQ7gh2wYo2MR/UGtPrRarVSYCq9bJ9OBvitJlZvrV4Jx0jecJSAbu+4oqPTnNNYrDevUbE
	iJySK5Zi3P8wWvugKUdGUVnPLBLlElRlwMgFi2zaOSRquzhL9s6B2QnvNmeMZWE9XohTTtbDL3nTS
	r6TABdBuVgqs1z8TBwz6V6bSmTt8g+3hJMNdkZQP1iTQIwV7eLflX22OiDyhs704XRiRllInDaBSi
	ZWc7+n1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfoV-0000000273V-1QPc;
	Sun, 29 Nov 2026 14:23:35 +0000
Received: from smtp21.cstnet.cn ([159.226.251.21] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfoQ-0000000270T-2ZcE;
	Sun, 29 Nov 2026 14:23:34 +0000
Received: from k3-03 (unknown [159.226.43.8])
	by APP-01 (Coremail) with SMTP id qwCowACnzvhNNQxromD3AQ--.42652S2;
	Sun, 29 Nov 2026 22:23:10 +0800 (CST)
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
Subject: [RFC PATCH 0/3] KVM: riscv: Reclaim unused G-stage page tables
Date: Sun, 29 Nov 2026 22:22:49 +0800
Message-ID: <20261129142252.171879-1-tanchi25@mails.ucas.ac.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: qwCowACnzvhNNQxromD3AQ--.42652S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWFy8AFW3Zw45CryUCr17Wrg_yoW5KrWrpF
	WfGryaqws8tryfCrsrJw4qvr1rC3yrGrW5Jr13G3WkZ3ZxCw1jvryUKryxXFy5JrykJF1j
	qr4qqas8uw4kCwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPj14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4U
	JVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I
	648v4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67
	AK6ry5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAF
	wI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc4
	0Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AK
	xVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr
	1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjfUYXdjDUUU
	U
X-CM-SenderInfo: pwdquxrlsvqzpdlo2hpxfd2hldfou0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_062331_108301_F700F831 
X-CRM114-Status: UNSURE (   9.93  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The current G-stage unmap implementation retains unused page tables
until the VM is destroyed.

This series introduces a recursive page table walker, similar to the
arm64 stage-2 page table walker, as a basis for reclaiming unused
G-stage page tables.

Different reclamation policies are used depending on the unmap context:

- Memslot removal: reclaim fully covered page tables that are empty
  after unmapping.
- MMU notifier invalidation: reclaim fully covered page tables that
  were already empty before unmapping.
- I/O unmapping: keep the existing behavior, as the current use case
  only unmaps individual IMSIC pages.

A similar selective reclamation approach has been proposed for the
x86 TDP MMU [1].

Testing
=======

Tests were performed on a RISC-V KVM host running under QEMU TCG
with 2 vCPUs and 2 GiB of memory.

Performance
-----------

Each memslot_perf_test subtest was run in three interleaved
baseline/patched pairs with the slot limit set to 32.

The following table shows the mean time per iteration and the
range of individual paired percentage changes.

    Test                  Before       After    Change      Range
    ----------------------------------------------------------------------
    Map                 15.710 s    16.338 s    +4.00%   -2.32% to  +8.47%
    Single-page unmap   11.664 s    12.006 s    +2.93%   -4.16% to  +8.04%
    Chunked unmap       45.990 ms   45.299 ms   -1.50%   -2.37% to  -1.01%
    Move active         15.414 ms   15.186 ms   -1.48%   -6.86% to  +1.50%
    Move inactive       13.599 ms   12.688 ms   -6.70%  -12.57% to  -2.70%
    RW                 169.537 s   172.291 s    +1.62%   -3.76% to  +5.73%

Positive values indicate increased execution time. The RW subtest
completed one iteration per run.

Page table reclamation and the additional TLB synchronization
required before freeing detached page tables introduce overhead
that may affect performance in some workloads.

Memory reclamation
------------------

With one 4 KiB mapping per 2 MiB of GPA space, memslot removal reduced
G-stage page table memory usage from 2084 KiB to 32 KiB for a 1 GiB
memslot, and from 16448 KiB to 32 KiB for an 8 GiB memslot.

For a 1 GiB sparse mapping repeatedly invalidated and accessed again,
the remaining page table memory usage was:

    Hot region      Before       After    Reduction
    ------------------------------------------------
    10%            2084 KiB     240 KiB       88.5%
    50%            2084 KiB    1060 KiB       49.1%
    90%            2084 KiB    1876 KiB       10.0%

Memory usage was measured with additional G-stage page table accounting.

RFC notes
------------------

The mean single-page unmap time increased, although the results
varied across runs. Obtaining consistent performance results under
QEMU TCG has been difficult. I will try to address this issue in
the next revision.

To mitigate the single-page unmap overhead, the current implementation
retains a separate leaf lookup path in kvm_riscv_gstage_unmap_range().
Suggestions on reducing this overhead while sharing the recursive
walker would be appreciated.

Feedback on the reclamation policies and other aspects of the design
is also very welcome.

[1] https://lore.kernel.org/kvm/apVOV56MX4p4anIM@192.168.1.215/

Tan Chi (3):
  KVM: riscv: Introduce a recursive G-stage unmap walker
  KVM: riscv: Reclaim G-stage page tables on memslot removal
  KVM: riscv: Selectively reclaim G-stage page tables on invalidation

 arch/riscv/include/asm/kvm_gstage.h |  14 ++-
 arch/riscv/kvm/gstage.c             | 180 ++++++++++++++++++++++++----
 arch/riscv/kvm/mmu.c                |   8 +-
 3 files changed, 174 insertions(+), 28 deletions(-)


base-commit: bc069e58fa1c1da46f7601840f2079a381370893
-- 
2.53.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E14606A31A
	for <kvm-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 09:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vKH0QHoA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWY48pMI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GdHTwQoQeo05hK87/m3UI30YGWZNN1r4Y7BRWuw5KS8=; b=vKH0QHoAeeRyuaxBSVxcnybydU
	JiMsID3rPpUisYRgvxGXFO7yjyluQsGAuTfHWAOF1yL9VttUUE6L8zHIx95kcB6pp3iYr4/hYQdf7
	0bOOiYjNn7HxxCAxeIN6khSI4KKxsBQHNZxLop8atZ0hhLm+Nnei1D5cfoQV8oHib7FnGt6ALaP+1
	VO7bSItL5i/x0TPjDmJbisKTpTN1M3KYMN+yHle6bhN2yoJunvPXdPf/bc0WDkLHej0tdlPiFqQNp
	Zn1+46DkstQXuCgTcgFMLbNfFgiRxZ+vlP5Ol8oQh3LABlZYaVTmvoc9NbtU8ttRfGSfap/P04K6J
	LCsNx8ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf8t-0000000En7o-05xe;
	Thu, 24 Dec 2026 09:29:47 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf8s-0000000En7R-0Kld;
	Thu, 24 Dec 2026 09:29:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E19C61CCB;
	Thu, 24 Dec 2026 09:29:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC2A21F000D9;
	Thu, 24 Dec 2026 09:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104584;
	bh=06VDNf0MLV2ww37JFuyjoy8mLCS7DdtmPvJKpjxPshA=;
	h=From:Date:Subject:To:Cc;
	b=BWY48pMIME+3uxR/+ITwuAHCVt31VvKH16xvoUCxCTMocr7DLmV+f6JeJBZ0rv9ww
	 vZm6LOfeibmvQM4omgoqIjDOfF3RPguYQXgGYSHiVn3i58TQbrHXSMSJARLhhhdQ74
	 atJaeOfQeN21rwKtBvE9Wyxv00gCk++RAlYrD7OCfm/O816YnERoStUgl3DYrrpwk9
	 aFpQOlb0V+DwZVIL8hSe+2X6a8epPnQRM7al77/RhSKXZYIGjK0D4C40zpMs0xYYzZ
	 W5omABesumwg2peiIoGdxmqHhI0t2ij+d8NdoXsn6jQc2SIl3tO+ZDX9sydqBtxSHT
	 fX/XZNRr4QGug==
From: "GUO Ren (XuanTie)" <guoren@kernel.org>
Date: Thu, 24 Dec 2026 17:29:23 +0800
Subject: [PATCH] RISC-V: KVM: Fixup kvm_riscv_vcpu_aia_imsic_put set local
 IMSIC VS-file
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-aia_imsic_put_fixup-v1-1-c0c816310025@kernel.org>
X-B4-Tracking: v=1; b=H4sIAPLlLGsC/x2MQQqAIBAAvyJ7TnClOvSVCNHaag+ZaEYg/T3pO
 AwzBRJFpgSDKBDp5sSnr4CNgHm3fiPJS2XQSveodSstW8NH4tmEfJmVnxykQ+UQyanFdlDLEKm
 K/zpO7/sBr07Nw2UAAAA=
X-Change-ID: 20261224-aia_imsic_put_fixup-b10b11eb0da5
To: Anup Patel <anup@brainfault.org>, Atish Patra <atish.patra@linux.dev>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Nutty Liu <liujingqi@lanxincomputing.com>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Andrew Jones <andrew.jones@linux.dev>, 
 Fangyu Yu <fangyu.yu@linux.alibaba.com>
Cc: Anup Patel <apatel@ventanamicro.com>, kvm@vger.kernel.org, 
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
 "GUO Ren (XuanTie)" <guoren@kernel.org>
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A vCPU can resume on CPU B in kvm_vcpu_block() while its IMSIC
VS-file is still on CPU A. If it is preempted again before
finish_rcuwait(), kvm_vcpu_is_blocking() is still true. The IMSIC
put path then sets a bit in CPU B's HGEIE using CPU A's HGEI
number. That number may belong to another vCPU on CPU B, causing
an unnecessary SGEI and a kick to that vCPU.

  CPU A                           CPU B
  HGEI 3 belongs to vCPU X        HGEI 3 belongs to vCPU Y

  X traps on WFI
    kvm_vcpu_block(X)
      prepare_to_rcuwait()
  X is preempted
    put(X) sets HGEIE[3] for X
          |
          +---- X migrates -----> load(X)
                                  X's VS-file is still on A
                                  X is preempted again
                                    put(X) sets HGEIE[3] for Y  <-- bug

Commit 873f10cf8e4d ("RISC-V: KVM: Read HGEIP CSR on the correct cpu")
handled the read side by reporting a pending interrupt when the
VS-file is remote. This lets the vCPU leave the blocking loop and
update its VS-file before guest entry. However, the vCPU can be
scheduled out before the pending interrupt check runs.

Defer clearing vcpu->cpu until the end of kvm_arch_vcpu_put() so
the IMSIC put path can use the same CPU check as the HGEIP read
path. Only set HGEIE if the VS-file belongs to vcpu->cpu, keeping
the CPU check and HGEI lookup under vsfile_hgei_lock.

Fixes: 4cec89db80ba ("RISC-V: KVM: Move HGEI[E|P] CSR access to IMSIC virtualization")
Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
---
 arch/riscv/kvm/aia_imsic.c | 2 +-
 arch/riscv/kvm/vcpu.c      | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/kvm/aia_imsic.c b/arch/riscv/kvm/aia_imsic.c
index 302938972aa0..b66f3251c8fc 100644
--- a/arch/riscv/kvm/aia_imsic.c
+++ b/arch/riscv/kvm/aia_imsic.c
@@ -647,7 +647,7 @@ void kvm_riscv_vcpu_aia_imsic_put(struct kvm_vcpu *vcpu)
 		return;
 
 	raw_spin_lock_irqsave(&imsic->vsfile_hgei_lock, flags);
-	if (imsic->vsfile_cpu > -1)
+	if (imsic->vsfile_cpu == vcpu->cpu)
 		csr_set(CSR_HGEIE, BIT(imsic->vsfile_hgei));
 	raw_spin_unlock_irqrestore(&imsic->vsfile_hgei_lock, flags);
 }
diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
index 570b6864e94c..d81a4825f515 100644
--- a/arch/riscv/kvm/vcpu.c
+++ b/arch/riscv/kvm/vcpu.c
@@ -660,8 +660,6 @@ void kvm_arch_vcpu_put(struct kvm_vcpu *vcpu)
 	void *nsh;
 	struct kvm_vcpu_csr *csr = &vcpu->arch.guest_csr;
 
-	vcpu->cpu = -1;
-
 	kvm_riscv_vcpu_aia_put(vcpu);
 
 	kvm_riscv_vcpu_guest_fp_save(&vcpu->arch.guest_context,
@@ -697,6 +695,8 @@ void kvm_arch_vcpu_put(struct kvm_vcpu *vcpu)
 		csr->hvip = csr_read(CSR_HVIP);
 		csr->vsatp = csr_read(CSR_VSATP);
 	}
+
+	vcpu->cpu = -1;
 }
 
 /**

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261224-aia_imsic_put_fixup-b10b11eb0da5

Best regards,
-- 
GUO Ren (XuanTie) <guoren@kernel.org>


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

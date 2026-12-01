Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5129C606A31A
	for <kvm-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 03:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i1+d8A+Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a55At87i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MthIp78u9PZn/kduBZn3xP3GYzLNEU4FLvUEc/MSQrw=; b=i1+d8A+Q0DKLBjkicFXqyiGn0Q
	CqOahapEGCRsIv1JKusAsj95VApnjG7YNim/8zeevwZuqp+8UJPzXDk+YP2PcybGoaYixS3ktjDd7
	NPCedqSKFSaSYlm5GpnEMkOXBgLk8tTI9u6fyLdtGKyLIlYzz9UFY287gScp/tYqw2Uv2BYt7mJP7
	pC52DC3HQvSenRkkGtFWaj6Z/NAc0nAXdYuvFnCx1Q4HGSTVjeemvfSpCnMGkBgzbMHwfMnLkHkBB
	cJQmGLsomg4V4PbfSia8ZVhs+UkJG0iGqD/dKYBaKhVUrh6/qp0upHgVLuziAXqQ+J7yixXr/em1M
	TR8FoJng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYF21-00000006Up7-4BB7;
	Tue, 01 Dec 2026 03:59:53 +0000
Received: from mail-pj2-x06.google.com ([2607:f8b0:4864:39::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYF1y-00000006UoM-1Fjj
	for kvm-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 03:59:52 +0000
Received: by mail-pj2-x06.google.com with SMTP id 98e67ed59e1d1-3b497279bf2so893126a91.1
        for <kvm-riscv@lists.infradead.org>; Mon, 30 Nov 2026 19:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097589; x=1796702389; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xXreIexpxLl41tC32Yh4UKH8BI4r2PafZ3CmQY1owok=;
        b=a55At87iybCu2E6AxoVbrp7Ji85EoUQxFDdd3+TitO8uHNYe6cblntkJq5BDb9lDbv
         vZccA25B+r0SSwwrWVR8erasxfnrwBJt4IPMD77HCfggoQ37JvKFffRH9GPMVdwmyAcN
         S49V7htWnlcHmePMdSh7E3TZGTEWyVvRmwjreZPO1gSoSQioktgmnEAUEWhTsvS/NXke
         UAFPpJqiPjyhDcG3ZYwfp9anPGxSA/MSD3jlmXVvkORdgc+B2EWrcnwXQvCq0OG+yHJZ
         RFhf0t0qkkUwYJ47q1njaefbln1rPdV2FauUA4XJ52YJbxg4QSHd7ybKxOwI5WL7Jr7M
         8sbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097589; x=1796702389;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xXreIexpxLl41tC32Yh4UKH8BI4r2PafZ3CmQY1owok=;
        b=izyXYWm3fMgkyb4rl1JKrkruoSVy8EFUONIJZbPucUpHlXYGhNqFf3vog0eOGrYiTp
         tlFbrynhfmTRwRM2cU7Bd9JijyhtRCyi9il7e7t7mbhJeZwOROTLumM0tLXXfevwo94K
         2ze2xac/+IKgLNJArcXSm4UPP+OfSzPkz2oS7nzvRuVfNdyx48ZJfqStvmQQINY7aXcg
         ymrKNSiQ3jyLmHDHtpZsJw8Fthu0QcPYCEDHtzo5cF1H5Fe8JS8tUg0pWT04wWpmyFxg
         Use91xm+d/91V1JQfXJ9cNlHEgsOIn8bdu2nkeuh/db/58445H2kWV8DZClnGDfeucnH
         35Qw==
X-Forwarded-Encrypted: i=1; AL+hErH+OMEAWKP8O21kWh0o+Yn66d2gjbH5/uaNfWA0SESWoK9qkdriJuF2InOjE/iPbBikUKncd6TQvuc=@lists.infradead.org
X-Gm-Message-State: APuU4Z8qYd9iPvb2IX9beCh/5Qz0T+rPA75HqmXPN7THL1lnhuXcPpta
	6XSpwcSU2Jdjz7+TQ/l89w0EIzaGTcnQGiJXttr7vad09yFBhaWyjpKM
X-Gm-Gg: AZFdTZe36ejywddpfQhTAQxMjrJD5ohiQ1HFXVX5onVgHZC/1wzRnkeIwGwOGoWmEx6
	EZlNx6AGtezEAqAPA8xpGoDM1ZePm7FuqCTCh5tbBgbV+oqArZpN6FybBMsQhV59UdOTJzPyGIJ
	RVD8Lt1hZa41L3xLKvlKPKMstZ2YMcAmk1q69sNPkje3HTxiQ55yo9BBsW4ohCNX7jh8MneN2r7
	akj2fH0OAzHnyodelu+PV3oRHzeV/1F8O8S3yWfRl4tcKJAlQWGHCRWG9jb9B/UrwOc5Z0IhSaQ
	qlrByickHQoaQ/BAW3+coc4RgF+iK1P3paiULT6qEoCzCj528yL1hL3rlEB31mUp18Nwpg8V0m5
	lwDjrPvL19XVVcOtJi/Y7/S/N77EMSiM6Ar8KEuVd+1Nft8we6OA7eSvBxv9MWGd2D6TdfveQdm
	mmbvFk1x1/OkiaDes0YAWyyK3EV3WK7cWTWdgSekNOv67EfyIsk7DyqFfPd0pIv2nyXZGJoucTb
	oTafKQn2yIf2MNRCb+DQM7tEfpxOSK6xeF51Kxb+U7rnlk2Qt7F3mki+ilE8si6a/8+azoPQLdL
	cX73nMThOPvk6jgzZ9zmda8fJvttXSY9xmFAhxcKj2wUXrb3ZMXSCHFR1nt1OEu8LBUlydwSLDO
	f49PvcC7/yX8SbXa2Tu8QEIk7eRug
X-Received: by 2002:a05:6a21:2c15:b0:3fa:349a:f54c with SMTP id adf61e73a8af0-4014de5db82mr27983379637.30.1796097589072;
        Mon, 30 Nov 2026 19:59:49 -0800 (PST)
Received: from zihui.lxd ([137.132.218.138])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285ccf4sm18243323b3a.12.2026.11.30.19.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:59:48 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Anup Patel <anup@brainfault.org>
Cc: Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	Inochi Amaoto <inochiama@gmail.com>,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org
Subject: [PATCH] RISC-V: KVM: Redirect software-check exceptions without henvcfg.LPE/SSE
Date: Tue,  1 Dec 2026 03:59:43 +0000
Message-ID: <20261201035943.3737302-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_195950_341391_BFAF03AB 
X-CRM114-Status: GOOD (  13.53  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Landing pads for VU-mode are enabled by the guest's senvcfg.LPE.
henvcfg.LPE and henvcfg.SSE only cover VS-mode, yet KVM redirects
software-check exceptions to the guest only when one of them is set.
When a guest enables landing pads for its processes but not for its
kernel, which a Linux guest does on a vCPU with Zicfilp but without
Zicfiss, hedeleg does not delegate the exception, a landing-pad
violation in any guest process is taken in HS-mode, the
EXC_SOFTWARE_CHECK case leaves ret at -EFAULT, and KVM_RUN fails. An
unprivileged process in the guest can thus stop the whole VM.

kvm_riscv_vcpu_trap_redirect() has the same condition on forwarding
SPELP, so a trap redirected from VU-mode loses the ELP state of such a
guest.

Redirect software-check exceptions from the guest unconditionally and
always forward SPELP. Without Zicfilp, SPELP reads as zero.

Fixes: 864260d71d82 ("RISC-V: KVM: Handle software-check exits for VCPU")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
Tested in a nested setup: QEMU 11.1.91 (virt, aia=aplic-imsic, cpu max
with zicfilp=true, zicfiss=false) as the machine, this tree as the L1
host with KVM, kvmtool, and the same kernel as the guest. Without
Zicfiss the guest enables landing pads only for its processes. A guest
process enables them with prctl(PR_SET_CFI) and jumps through a6 to a
target that is not an lpad.

Before, KVM_RUN fails and kvmtool exits:

  kvm [66]: VCPU exit error -14
  kvm [66]: SEPC=0x1075c SSTATUS=0x8000000200806620 HSTATUS=0x200201080
  kvm [66]: SCAUSE=0x12 STVAL=0x2 HTVAL=0x0 HTINST=0x0

After, the guest kernel gets the exception, the process is killed with
SIGSEGV (si_code SEGV_CPERR), and the VM keeps running.

The SPELP part is not covered by this test. Not tested on hardware; the
test program is available on request.

Assisted-by: Claude:claude-opus-5-5

 arch/riscv/kvm/vcpu_exit.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/arch/riscv/kvm/vcpu_exit.c b/arch/riscv/kvm/vcpu_exit.c
index cab46eb32e9d..e1c440c7d441 100644
--- a/arch/riscv/kvm/vcpu_exit.c
+++ b/arch/riscv/kvm/vcpu_exit.c
@@ -175,12 +175,14 @@ void kvm_riscv_vcpu_trap_redirect(struct kvm_vcpu *vcpu,
 	/* Clear Guest SSTATUS.SIE bit */
 	vsstatus &= ~SR_SIE;
 
-	/* Change Guest SSTATUS.SPELP bit */
-	if (vcpu->arch.cfg.henvcfg & ENVCFG_LPE) {
-		vsstatus &= ~SR_SPELP;
-		vsstatus |= vcpu->arch.guest_context.sstatus & SR_SPELP;
-		vcpu->arch.guest_context.sstatus &= ~SR_SPELP;
-	}
+	/*
+	 * Change Guest SSTATUS.SPELP bit. Landing pads for VU-mode are
+	 * enabled by the guest's senvcfg.LPE, so this cannot depend on
+	 * henvcfg.LPE. Without Zicfilp, SPELP reads as zero.
+	 */
+	vsstatus &= ~SR_SPELP;
+	vsstatus |= vcpu->arch.guest_context.sstatus & SR_SPELP;
+	vcpu->arch.guest_context.sstatus &= ~SR_SPELP;
 
 	/* Update Guest SSTATUS */
 	ncsr_write(CSR_VSSTATUS, vsstatus);
@@ -275,8 +277,7 @@ int kvm_riscv_vcpu_exit(struct kvm_vcpu *vcpu, struct kvm_run *run,
 		ret = 0;
 		break;
 	case EXC_SOFTWARE_CHECK:
-		if (vcpu->arch.cfg.henvcfg & (ENVCFG_LPE | ENVCFG_SSE))
-			ret = vcpu_redirect(vcpu, trap);
+		ret = vcpu_redirect(vcpu, trap);
 		break;
 	default:
 		break;

base-commit: bd68956997dddcc3b1a7dd2fadadf584529027a1
-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

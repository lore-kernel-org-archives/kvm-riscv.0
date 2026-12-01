Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E768606A31A
	for <kvm-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 03:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E10kTHBw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfjYurWh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=N/Vzbwww+zh2Vgofek+kUniLgAWjNuNMxtnocm8Ftwg=; b=E10kTHBw+0+h5cR33HJaMpVieh
	yVHfeGeqEYjd9uvXi6c2XgUfkdAUDPLSUhR7UmkW5kqV4YiD0YjjqR64p9qfYVbe3uGw8pQVWX2sn
	bM6eDGuVNIwbgkLiasLT5mqL/1GySpWdwjp0YKlJ3XQXz8GLrJpUJ8oDo2TqQVgKU/ejUAg96FLpt
	kIbLPl7Il0Wkb8MiHcQcEEtFHFw2rPRTnHbQnH+u5ULAv1gvUH2Sb51fS1gWJUFsyYXr9p09vViKc
	Rb5s9QfNwVbT8qWFt9HmGn7qkc++t8u6RQRictk1v0GNg9wmR8CnZMHp5mfRcV80dj9qIRpdXovaa
	HV9AtZIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEwc-00000006UKr-39Jp;
	Tue, 01 Dec 2026 03:54:18 +0000
Received: from mail-pj2-x04.google.com ([2607:f8b0:4864:39::4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEwZ-00000006UJp-3ytD
	for kvm-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 03:54:17 +0000
Received: by mail-pj2-x04.google.com with SMTP id d9443c01a7336-2f138cc0a18so8091395ad.1
        for <kvm-riscv@lists.infradead.org>; Mon, 30 Nov 2026 19:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097254; x=1796702054; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2to2gzsgMp+5O+O/vMja/CzuCJh4wTuDlRkSGkeras=;
        b=JfjYurWhqgqN6r7KFUmO3Yel+ZT2mvH4U4h9Y7EXZ/5b85tihYVg/UDsfaJiTAiOF2
         Uq3KBz2ZNcgGKajcGh0pt2fCzH+kdRTJFJvjNDYMHZaU5vLj+CtzvdgAfGXc8vmATYAr
         IvcdXyZ8UxoWeEfSRs8EPrVpw41Kc5wssPimOAxD7RlCPIpYYhTjhB3Pbw46tm7h/nJu
         LS4y29PM/5OnTxPR5C84EesEqTS4qYjbZ6cCJMCclF8D3/E6VyXpw/ghZbFbbT+zGv+N
         iENTqkVMVMFbdQkNdMgvqhWO1rXBKzp+8umJqLEythADx40SykXlg6ozy5knhmzxdRwi
         GoRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097254; x=1796702054;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2to2gzsgMp+5O+O/vMja/CzuCJh4wTuDlRkSGkeras=;
        b=F04Ym5hL7ojnG5HEGP63b/aG4t1wr5OOeoVcaD3wE1Kk7ijddA6gOJzsPKUXEBLwiE
         4QhkHubdXuhehZ1ndP6a4Br9yWmRosoenDWOtCr9qGAq7a5UJb4Bnn0JOjvkR2fDMgJZ
         hSm/WpKX+3JYHncqaY94n0UqzrCYKYOjOf/SHCpLvuPsZOj0FZm8FE768Ec6EgqbT73n
         RPkqB4i2UGNV8ohcMqEpTJhZZKM4LvPeD0lGMTzuJYluebyLFGbhJpJM2YBkxVwabj9Z
         DCY1rmix7GcJERDmENwFCfah1b1Um2i1ShFuLrnO3iXXwZJDJV/lRlaMPdGhSqXKn//T
         zxPg==
X-Forwarded-Encrypted: i=1; AL+hErFF30Mo2+HG86yqO8alx7zxWTpZ9tbt/7C8ETc2AyuyriY5m/pp4WMG5PQEX61PBhc79TJlZXtZhBE=@lists.infradead.org
X-Gm-Message-State: APuU4Z9Rxpiusmrbic2XSBD2HyKLWa10DwdQyaOgmJXXTRoVC2h2uzBf
	Y+x876cJFvluZh2uC0CU2ilbz5MxrW4fFZlpXHwr4Bc/hL5fMv1T7HBs
X-Gm-Gg: AZFdTZd4ZwGO+E6N4zaZkiuA8/TQtdUCg0gxtJXyqeoQiLngM7Iv7rljThlB4F5lCCF
	0Hu3vhp+1Pl84NRwI7T9A3vBynmRxHmks2EPMl7PbvmJrVxBcYTrSpjQYTCL8hwvD1UR39W+g3Y
	2ngbemKKkdRhPNOhGvwkSg8IUuIF4AHNfhWnTPHu7G0udIQORo2gg3FejpOOJpwzIOr2WmliWjN
	jnPpuEpyYcFxrmA4I6rQx204AFTjJGJy+Heh6394M7rp0nVJ9yOOIrFqlv8y2sc02ULdtk4Htcz
	/aXc00V+TWftSoRfkJFq1yGMcDiYl67PIoamJaeZdw2whV+MuSNgb5+xcQ4SclKfZYTlWAjtKrc
	QsjklTYAjUMbc6fin/ymCoUj7ZlBNIPYpK6t6mlk7sS+W34YYHU4a7xnty+dgxO0CLs3OOtIxIW
	/YeSPkESzkrOZf7jXGwFrXbdGFdL351S2b1kdyZ8AvrhScIpGVr8gKXymT3Ut3CWHWDPZS98jHZ
	eBHnS5/LGs7EWru181xFxjkTN98mB5JuQXcTJ03zbBYVrqS27uXdm0grRa4snXSD+8V9MTWzdyw
	5JiAbuib6ATgWvoL0gdtjmjn4vwIzYQ3dZmmSpVZ3eVDR3y2nHtRTIW+4lPTzY05XLiXANeHvkh
	rSElztmU=
X-Received: by 2002:a17:902:ea01:b0:2ef:da23:7aa1 with SMTP id d9443c01a7336-2f03f1c02eamr353564565ad.40.1796097254294;
        Mon, 30 Nov 2026 19:54:14 -0800 (PST)
Received: from zihui.lxd ([137.132.218.138])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1207f1sm175203935ad.64.2026.11.30.19.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:54:13 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Anup Patel <anup@brainfault.org>
Cc: Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org
Subject: [PATCH] RISC-V: KVM: Do not emulate CSR accesses from VU-mode as VS-mode
Date: Tue,  1 Dec 2026 03:54:08 +0000
Message-ID: <20261201035408.3734383-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_195416_647927_6DA0963F 
X-CRM114-Status: GOOD (  15.63  )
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

A virtual-instruction trap taken from VU-mode is emulated as if it had
come from VS-mode. kvm_riscv_vcpu_exit() only checks hstatus.SPV, and
the CSR emulation never looks at hstatus.SPVP. Two groups of emulated
CSRs are reachable from a guest process this way:

 - sireg and stopei. "csrrw x0, stopei, x0" in guest user mode claims
   and drops the top pending guest external interrupt, and sireg reads
   or writes whichever IMSIC or iprio register the guest kernel last
   selected in siselect.

 - cycle, instret and hpmcounter*. hcounteren only has TM set, so these
   always trap, and a guest process gets a counter value even when the
   guest kernel has cleared the bit in scounteren.

Both accesses are illegal in U-mode, and the privileged spec says that
a hypervisor not emulating the trapping instruction should convert the
virtual-instruction trap into an illegal-instruction exception for the
guest. Do that for accesses from VU-mode to CSRs that are not
user-level, and to counters that the guest's scounteren does not
enable.

Fixes: a9ac6c37521f ("RISC-V: KVM: Implement trap & emulate for hpmcounters")
Fixes: 2f4d58f7635a ("RISC-V: KVM: Virtualize per-HART AIA CSRs")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
Tested in a nested setup: QEMU 11.1.91 (virt, aia=aplic-imsic, cpu max)
as the machine, this tree as the L1 host with KVM, kvmtool, and the same
kernel as the guest. A static program in the guest, run as a normal
process with kernel.perf_user_access=0:

                                       before          after
  csrr cycle   (cycles event open)     counter value   SIGILL
  csrr instret (instructions event)    counter value   SIGILL
  csrr sireg                           0x0, no trap    SIGILL
  csrr stopei                          0x0, no trap    SIGILL

Without an open perf event, cycle and instret already gave SIGILL before
the patch because KVM had no counter to read. stopei was only read, so no
interrupt was claimed by the test. Not tested on hardware; the test
program is available on request.

WFI and WRS from VU-mode have the same problem. "RISC-V: KVM: Redirect
nested WFI and WRS traps" in the nested series already handles them, so
they are left out here.

Assisted-by: Claude:claude-opus-5-5

 arch/riscv/kvm/vcpu_insn.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/riscv/kvm/vcpu_insn.c b/arch/riscv/kvm/vcpu_insn.c
index af752275c210..12c450143858 100644
--- a/arch/riscv/kvm/vcpu_insn.c
+++ b/arch/riscv/kvm/vcpu_insn.c
@@ -145,6 +145,24 @@ int kvm_riscv_vcpu_csr_return(struct kvm_vcpu *vcpu, struct kvm_run *run)
 	return 0;
 }
 
+/*
+ * A virtual-instruction trap from VU-mode must not be emulated with the
+ * privilege of VS-mode. VU-mode can only access user-level CSRs, and the
+ * counters only when the guest has enabled them in scounteren.
+ */
+static bool csr_allowed_from_vu(struct kvm_vcpu *vcpu, unsigned int csr_num)
+{
+	/* Bits [9:8] of the CSR number hold the lowest privilege level */
+	if (csr_num & 0x300)
+		return false;
+
+	if ((csr_num >= CSR_CYCLE && csr_num <= CSR_HPMCOUNTER31) ||
+	    (csr_num >= CSR_CYCLEH && csr_num <= CSR_HPMCOUNTER31H))
+		return vcpu->arch.guest_csr.scounteren & BIT(csr_num & 0x1f);
+
+	return true;
+}
+
 static int csr_insn(struct kvm_vcpu *vcpu, struct kvm_run *run, ulong insn)
 {
 	int i, rc = KVM_INSN_ILLEGAL_TRAP;
@@ -184,6 +202,11 @@ static int csr_insn(struct kvm_vcpu *vcpu, struct kvm_run *run, ulong insn)
 		return rc;
 	}
 
+	/* Accesses from VU-mode get the privilege of VU-mode */
+	if (!(vcpu->arch.guest_context.hstatus & HSTATUS_SPVP) &&
+	    !csr_allowed_from_vu(vcpu, csr_num))
+		return KVM_INSN_ILLEGAL_TRAP;
+
 	/* Save instruction decode info */
 	vcpu->arch.csr_decode.insn = insn;
 	vcpu->arch.csr_decode.return_handled = 0;

base-commit: bd68956997dddcc3b1a7dd2fadadf584529027a1
-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

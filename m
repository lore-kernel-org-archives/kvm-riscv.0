Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DE0606A688
	for <kvm-riscv@archiver.kernel.org>; Fri, 11 Dec 2026 09:52:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=icdofYxB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lo7OJQPZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FjDbCMKXpW1fEYBl3pkQOxLhoA1y1mVCNeyRE7bByL8=; b=icdofYxBu6iNDmrLdY5isaguSi
	PszIjXAjn3oYBCHCkpUukL2Bx6rC8ySOnaO2L+hu54TOpPpaY63SGTG/LTr3yhsAzT16+DwPhv0T6
	eTfonYHlEiBGbSwvmCoX+tk3gRC03NlEWqL84uGkKV6/OPaBmUgOpbSMfFOJh1ndUBSmY1zLwdUM0
	fakWq4TMQBn/5Uk4dvUz/HsKV/9rLVTgA+ijxQ9WwpREeomERXHpph5wF8QiYJ9EhOrF5hF6Hm2KK
	3H/6VIODL+edkqhsZhj5g3aDITGmF5hszJJaSa46MHdWfHATlLJh3ljzjGAYEAFAW5KhIc2wAGCJ/
	eUBLXybQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxIl-00000000Jr9-2COe;
	Fri, 11 Dec 2026 09:52:31 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxIi-00000000Jqf-3pPv
	for kvm-riscv@lists.infradead.org;
	Fri, 11 Dec 2026 09:52:30 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2efe591a1f6so2769475ad.2
        for <kvm-riscv@lists.infradead.org>; Fri, 11 Dec 2026 01:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982748; x=1797587548; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMe1qIxDVdee74dvDyHr/EuuZjMWx2ffqZEn6rrZtVo=;
        b=lo7OJQPZFbl49VE2lslUPMylJiYGV5dagh2Uo/BnAi+anI/uMkMJRAft0yPa01ON4v
         AC0vDsFcUEzqpTVnB9GUhS9rlReD0WpSA3MpoJp3e3KJcJKANVfKS/c9uHhD5Qt1W4LM
         rZLNa4xPKSqmKl9ewEo0Xdx4rGowALieJ+vCH/TU0+d0IFUtazueweMV2xRlb4W6o55q
         ucHFAX1vOYUr8Ccl8VFBLvdnS0EQRPm+sVXHYDMz3fPlYm0kliQ+m54VaAJmAZDkPxxK
         Kq1uKT9Ho6j3OdxmF3h4bYBTIQW/i/QmaODk9dMCuF5TjCbZ+Ye7n+yVFE6aeD3p9iK+
         MpSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982748; x=1797587548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pMe1qIxDVdee74dvDyHr/EuuZjMWx2ffqZEn6rrZtVo=;
        b=u14THkUQwcRartyKSpqTGSr5Jq4S9Ln1Lz6hJ2ZAxEpZLRzYjj2IxsXeOTSvMqBMXU
         5N8RsbBy1qbDW3D2rhruCj9+BrSmqmlLVL84IS/2lQYqHapLwPf74PgVIT87d8LsMaiX
         +rlRO9682tyh1wK+BbR7PDtDv2tiCT2jDb9Ic881korsUSw7XPEFy/+UROiJLPCKsoak
         6ft9SV/9OX7ZblOLPiGQU+DjXDowFww03pxC+Xf8ucwo+wx5Wg7QGQkuAN98LNWhRV04
         QIkaGKjSsNqQ0bkUUh0DCA58CF2xRHl2F3t2ADIznYMbCS0mzBJd0QUSu3n9vVxzszYz
         qB/w==
X-Forwarded-Encrypted: i=1; AL+hErGyXzkQF4Vq2csDmS02sbehNG8NQmSVDaxtxgXV6OL6T0+stST5pFnGnqscMF9dX4KWCuAqE+9hjn4=@lists.infradead.org
X-Gm-Message-State: AB4q+uED2hBX53uzRAd3oqJAzs/RcNiop/nYpBLnyM7v60mZFEZ89/ke
	nG1yyXrnRiNxttedHjJ/RiBl2TC8iUEGaiqZYFnJRTFK5vT+sEJUNb8f
X-Gm-Gg: AZFdTZePERKa8xbBZgYQx+dQ1f5bs/RovpEFYUwboDxz+oIJUJy3aIaTMieLiEU8YTk
	xsqKxkJWtWOcFAUDE38iDEyF3OVkx1jpuQvWJzbtLIOENh9l8/aPdHhLX6u+nCGOpj6yda9IvmB
	YjeXlCdnhPIeHWtrhVZKRl2qqq/0wg3MzUa6nlJx1OYz5mah63DTntJQ/+Uda8gschZPLfX652D
	/r/nZG4XzaPDTiXJ8VBVmKp3smszK3s23BkguEg3zvxsXtV4ka4VHuC2aZpLSUBM3qf9zg+XW0c
	yg/niNFcvH5CUUIJBZyBE9PLF90uHOMckZ6G4XUO3jsmsPo17aSsTmM5AQt0UTIdRp5Q95dx1Ym
	cUbgvH2OHexJBEbVgFBD8b4iyiM83unuquuvS7VzucLd7NewoisRGzI5yRfLqDMlMmPMjKUdQvD
	ujtrsxZN6G89kiPAzVu9EACSSUIBULRtmsEZhFI//RGxLu83zgq/VhTeKgPzzVb7F1AscZARv5+
	B+aVdoSNsmA1Nj+zH46sMx+Kfk+cxO+59K81n4JhqhnqgkgewOtii6mC2Vk2LgKUq7J4Ug4onlq
	67/W5pYk2ES/NNVq8XmSWw42FwDOlIanLT8v9MbGZS/aZ7lQxFEEacSkQcLObas=
X-Received: by 2002:a17:902:ef06:b0:2e9:3f41:4212 with SMTP id d9443c01a7336-2f47b7f0e56mr20920885ad.13.1796982747780;
        Fri, 11 Dec 2026 01:52:27 -0800 (PST)
Received: from a-virtual-machine.localdomain ([218.194.32.161])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976410sm13535465ad.17.2026.12.11.01.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:52:27 -0800 (PST)
From: "Yuhang.Chen" <yhchen312@gmail.com>
To: Anup Patel <anup@brainfault.org>
Cc: Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-doc@vger.kernel.org,
	"Yuhang.Chen" <yhchen312@gmail.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH v4] RISC-V: KVM: Add WFI trap policy control
Date: Fri, 11 Dec 2026 17:52:17 +0800
Message-Id: <20261211095217.604873-1-yhchen312@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CAAhSdy2v1zL2e3o4m5ofkvby1N6hWLLVUirmz1_kY5+uoj=oWw@mail.gmail.com>
References: <CAAhSdy2v1zL2e3o4m5ofkvby1N6hWLLVUirmz1_kY5+uoj=oWw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_015228_959167_6B556019 
X-CRM114-Status: GOOD (  21.79  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a WFI trap policy control for RISC-V KVM.

The default "trap" policy keeps HSTATUS.VTW set and preserves the
existing behavior.  The "auto" policy clears HSTATUS.VTW only when the
vCPU is the sole runnable task on the current CPU.  This can avoid a
WFI-related virtualization exit in that scheduling condition while
retaining trapping when another runnable task needs the CPU.

Re-evaluate the policy before each guest entry so that HSTATUS.VTW is
updated from the runnable-task state for that entry.

Register the policy with the standard module parameter mechanism using
module_param_cb().  Built-in KVM accepts kvm.wfi_trap_policy= on the
kernel command line, and a loadable KVM module accepts
wfi_trap_policy= through modprobe.

The callbacks validate the policy values and expose the current value
through sysfs.  They use kp->arg to access the registered policy state.

Assisted-by: YuanSheng:deepseek-v4-pro
Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Yuhang.Chen <yhchen312@gmail.com>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202608051354.KYOXP5po-lkp@intel.com/

---
Changes in v4:
- Replace early_param() with module_param_cb() so the policy works
  for built-in and modular KVM.
- Use kernel_param_ops callbacks with kp->arg to parse and report the
  policy value.
- Document kvm.wfi_trap_policy= for built-in KVM and
  wfi_trap_policy= for modprobe kvm.
- Retain the per-entry HSTATUS.VTW update from v3.

Changes in v3:
- Guard the early_param() parser for CONFIG_KVM=m builds.
- Re-evaluate the policy before every guest entry to avoid stale
  HSTATUS.VTW state after the runnable-task set changes.

Changes in v2:
- Drop the unconditional "notrap" mode.
- Add the "auto" mode, which only permits native WFI when the vCPU is
  the sole runnable task.

Validation:
- Build CONFIG_KVM=y as a complete RISC-V Image with W=1.
- Build CONFIG_KVM=m as a complete Image modules build with strict
  modpost and without KBUILD_MODPOST_WARN=1.  Module.symvers and
  kvm.ko were generated.
- Run the five built-in steady-state tests under QEMU 10.1.5 TCG.
- Load kvm.ko in the RISC-V Linux guest with finit_module(), verify the
  default, trap, and auto options against the sysfs value, and verify
  rejection of an invalid option with EINVAL.
- Run a three-stage competition test in one VM/vCPU.  The observed WFI
  exit behavior changes as the same-CPU competitor appears and exits.
- Run checkpatch.pl, git diff --check, and git apply --check.

The builds and experiments were run on commit
c43f2366632d52e8c2a0a0299cfd72edd7473a81.  This commit-message refresh
has the same source tree and was not rebuilt or rerun.

The module tests use finit_module() and do not execute the exact
guest-side modprobe command.  The validation does not include physical
RISC-V hardware.  The dynamic test observes the behavior of the
per-entry call site but does not isolate per-entry and per-load
implementations.  W=1 success does not establish that every kernel
file is warning-free.

v1: https://lore.kernel.org/all/20260709115610.287420-1-yhchen312@gmail.com/
v2: https://lore.kernel.org/all/20260804024707.2400404-1-yhchen312@gmail.com/
Link: https://lore.kernel.org/lkml/CAAhSdy2v1zL2e3o4m5ofkvby1N6hWLLVUirmz1_kY5+uoj=oWw@mail.gmail.com/

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3a..09cac6d51 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3319,6 +3319,23 @@ Kernel parameters
 
 			notrap: clear WFI instruction trap
 
+	kvm.wfi_trap_policy=
+			[KVM,RISCV] Control when to set the WFI instruction trap
+			for RISC-V KVM VMs. Traps are allowed but not
+			guaranteed by the CPU architecture.
+
+			trap: always set the WFI instruction trap.
+
+			auto: clear the WFI instruction trap only when the
+			current CPU has a single runnable task.
+			Otherwise, keep the trap enabled so KVM can halt
+			the vCPU.
+
+			The default is trap. For built-in KVM, use
+			kvm.wfi_trap_policy= on the kernel command line.
+			For a modular KVM, pass wfi_trap_policy= to
+			modprobe kvm.
+
 	kvm_cma_resv_ratio=n [PPC,EARLY]
 			Reserves given percentage from system memory area for
 			contiguous memory allocation for KVM hash pagetable
diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
index 570b6864e..4361216a8 100644
--- a/arch/riscv/kvm/vcpu.c
+++ b/arch/riscv/kvm/vcpu.c
@@ -12,8 +12,10 @@
 #include <linux/kdebug.h>
 #include <linux/module.h>
 #include <linux/percpu.h>
+#include <linux/string.h>
 #include <linux/vmalloc.h>
 #include <linux/sched/signal.h>
+#include <linux/sched/stat.h>
 #include <linux/fs.h>
 #include <linux/kvm_host.h>
 #include <asm/cacheflush.h>
@@ -26,6 +28,69 @@
 
 static DEFINE_PER_CPU(struct kvm_vcpu *, kvm_former_vcpu);
 
+enum kvm_riscv_wfi_trap_policy {
+	KVM_RISCV_WFI_TRAP,
+	KVM_RISCV_WFI_AUTO,
+};
+
+static enum kvm_riscv_wfi_trap_policy kvm_riscv_wfi_trap_policy __read_mostly =
+	KVM_RISCV_WFI_TRAP;
+
+static int kvm_riscv_wfi_trap_policy_set(const char *val,
+					 const struct kernel_param *kp)
+{
+	enum kvm_riscv_wfi_trap_policy *policy = kp->arg;
+
+	if (sysfs_streq(val, "trap"))
+		*policy = KVM_RISCV_WFI_TRAP;
+	else if (sysfs_streq(val, "auto"))
+		*policy = KVM_RISCV_WFI_AUTO;
+	else
+		return -EINVAL;
+
+	return 0;
+}
+
+static int kvm_riscv_wfi_trap_policy_get(char *buffer,
+					 const struct kernel_param *kp)
+{
+	enum kvm_riscv_wfi_trap_policy *policy = kp->arg;
+
+	if (*policy == KVM_RISCV_WFI_AUTO)
+		return sysfs_emit(buffer, "auto\n");
+
+	return sysfs_emit(buffer, "trap\n");
+}
+
+static const struct kernel_param_ops kvm_riscv_wfi_trap_policy_ops = {
+	.set = kvm_riscv_wfi_trap_policy_set,
+	.get = kvm_riscv_wfi_trap_policy_get,
+};
+module_param_cb(wfi_trap_policy, &kvm_riscv_wfi_trap_policy_ops,
+		&kvm_riscv_wfi_trap_policy, 0444);
+MODULE_PARM_DESC(wfi_trap_policy, "WFI trap policy (trap or auto)");
+
+static bool kvm_riscv_vcpu_wfi_should_trap(void)
+{
+	switch (kvm_riscv_wfi_trap_policy) {
+	case KVM_RISCV_WFI_AUTO:
+		return !single_task_running();
+	case KVM_RISCV_WFI_TRAP:
+	default:
+		return true;
+	}
+}
+
+static void kvm_riscv_vcpu_update_wfi_trap(struct kvm_vcpu *vcpu)
+{
+	struct kvm_cpu_context *cntx = &vcpu->arch.guest_context;
+
+	if (kvm_riscv_vcpu_wfi_should_trap())
+		cntx->hstatus |= HSTATUS_VTW;
+	else
+		cntx->hstatus &= ~HSTATUS_VTW;
+}
+
 void kvm_riscv_clear_former_vcpu(void)
 {
 	/*
@@ -86,6 +151,7 @@ static void kvm_riscv_vcpu_context_reset(struct kvm_vcpu *vcpu,
 	cntx->sstatus = SR_SPP | SR_SPIE;
 
 	cntx->hstatus |= HSTATUS_VTW;
+	/* Keep WFI trapping enabled until the next guest entry updates policy. */
 	cntx->hstatus |= HSTATUS_SPVP;
 	cntx->hstatus |= HSTATUS_SPV;
 }
@@ -997,6 +1063,9 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		 */
 		kvm_riscv_local_tlb_sanitize(vcpu);
 
+		/* Re-evaluate the policy to avoid stale HSTATUS.VTW on re-entry. */
+		kvm_riscv_vcpu_update_wfi_trap(vcpu);
+
 		trace_kvm_entry(vcpu);
 
 		guest_timing_enter_irqoff();

base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

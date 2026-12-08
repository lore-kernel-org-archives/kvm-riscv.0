Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE66E606A32D
	for <kvm-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 05:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PXT7qWKK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5SrzYL0WiaLAVqNpIAhG1DB4kvYUCFqCRgNOaYxNkys=; b=PXT7qWKK2P+xBttRXMuCqTjnev
	nm5CgfdWOz0fhqpGlT5cL/77J3XmcYaRWDLhB4/Wi3Ly1RWLExqGjhSPSFHV+EzwFZSIWavw7YalJ
	gGG6eTrFuGFUCxa4EeJ33Q6LV6Qk/HYoGzLIB+atPPssAf/xZZL+y6uD3aTV24xg/U3md0qryPg5U
	VFJOL0WhTsQGYjSpHfG//ZOmM46luolJQArZvNi0a1yWNGv0+9cTtsgv+TSjy9jMIrFeoWtlG9Q90
	avTIdFeCqXVZOnpd8DhiltiM4koJbc/2mXX1ajmYF9wP76OayxyGuz2mrQwit1hZ5Y67XlxYJMrLM
	5YEB5x2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xankN-00000008E8m-2J1t;
	Tue, 08 Dec 2026 05:28:15 +0000
Received: from smtp25.cstnet.cn ([159.226.251.25] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xankI-00000008E80-3JJZ;
	Tue, 08 Dec 2026 05:28:14 +0000
Received: from k3-03 (unknown [159.226.43.8])
	by APP-05 (Coremail) with SMTP id zQCowAA30rdalRdrvxXRAg--.28152S2;
	Tue, 08 Dec 2026 13:27:55 +0800 (CST)
From: Tan Chi <tanchi25@mails.ucas.ac.cn>
To: anup@brainfault.org
Cc: atish.patra@linux.dev,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	andrew.jones@linux.dev,
	radim.krcmar@oss.qualcomm.com,
	nutty.liu@hotmail.com,
	tjytimi@163.com,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	Tan Chi <tanchi25@mails.ucas.ac.cn>
Subject: [PATCH v2] RISC-V: KVM: Fix CSR restore after vCPU migration
Date: Tue,  8 Dec 2026 13:27:52 +0800
Message-ID: <20261208052752.615644-1-tanchi25@mails.ucas.ac.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: zQCowAA30rdalRdrvxXRAg--.28152S2
X-Coremail-Antispam: 1UD129KBjvJXoWxArW5CryUAw1fXry3XFWDArb_yoWrJFW8pF
	ZrCrn09r4rJFWfCa1xKr4v9r4YgrZYg3WaqryUX3yrtr4Yyry0yr4kKa4UAF98WF4kZFyI
	vFy0gF1FkFn8ZwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUP014x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xv
	F2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r4j6F
	4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I
	648v4I1lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67
	AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAF
	wI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc4
	0Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AK
	xVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr
	1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7VUjHUDPUU
	UUU==
X-CM-SenderInfo: pwdquxrlsvqzpdlo2hpxfd2hldfou0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_212811_286109_9682A574 
X-CRM114-Status: GOOD (  12.45  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CSR restore fast path uses last_exit_cpu, which tracks the
last guest exit rather than the last CSR restore.

Consider the following sequence:

1. A VCPU exits the guest on CPU0.
2. Userspace modifies a CSR via KVM_SET_ONE_REG.
3. The VCPU is loaded on CPU1, restoring CSRs and clearing
   csr_dirty, but returns before guest entry due to a pending signal.
4. The VCPU is reloaded on CPU0 with no other VCPU loaded on CPU0
   in between.

Since last_exit_cpu still points to CPU0 and csr_dirty is clear,
CSR restoration is incorrectly skipped. The stale CSR values
are then saved back to the VCPU context, losing the userspace
update.

Track the last CSR restore CPU separately using last_csr_cpu
and invalidate it on VCPU reset. Mark CSRs dirty when initializing
the VCPU configuration, since KVM_PRE_FAULT_MEMORY may load
the VCPU before its first KVM_RUN.

Tested on QEMU TCG with two harts. Without this fix, both the
guest and KVM_GET_ONE_REG observe the stale VSSCRATCH value
(0x100) instead of the value set by userspace (0x200).
With this fix, both observe the expected value (0x200).

Fixes: 1323a5cfe52c ("KVM: riscv: Skip CSR restore if VCPU is reloaded on the same core")
Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
---
Changes in v2:
- Mark CSRs dirty in kvm_riscv_vcpu_config_ran_once() to ensure
  config CSRs are restored when userspace calls KVM_PRE_FAULT_MEMORY
  before the first KVM_RUN (Sashiko).

 arch/riscv/include/asm/kvm_host.h | 3 +++
 arch/riscv/kvm/vcpu.c             | 6 +++++-
 arch/riscv/kvm/vcpu_config.c      | 2 ++
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/include/asm/kvm_host.h b/arch/riscv/include/asm/kvm_host.h
index bdce08ca4b1..521157a8eb5 100644
--- a/arch/riscv/include/asm/kvm_host.h
+++ b/arch/riscv/include/asm/kvm_host.h
@@ -184,6 +184,9 @@ struct kvm_vcpu_arch {
 	/* Last Host CPU on which Guest VCPU exited */
 	int last_exit_cpu;
 
+	/* Last Host CPU on which Guest CSRs were restored */
+	int last_csr_cpu;
+
 	/* ISA feature bits (similar to MISA) */
 	DECLARE_BITMAP(isa, RISCV_ISA_EXT_MAX);
 
diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
index 1fe48918f52..def627cfdf2 100644
--- a/arch/riscv/kvm/vcpu.c
+++ b/arch/riscv/kvm/vcpu.c
@@ -107,6 +107,8 @@ static void kvm_riscv_reset_vcpu(struct kvm_vcpu *vcpu, bool kvm_sbi_reset)
 
 	vcpu->arch.last_exit_cpu = -1;
 
+	vcpu->arch.last_csr_cpu = -1;
+
 	cpumask_clear(&vcpu->arch.tlb_sanitize_mask);
 
 	kvm_riscv_vcpu_context_reset(vcpu, kvm_sbi_reset);
@@ -601,7 +603,7 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
 	 */
 	if (vcpu != __this_cpu_read(kvm_former_vcpu))
 		__this_cpu_write(kvm_former_vcpu, vcpu);
-	else if (vcpu->arch.last_exit_cpu == cpu && !vcpu->arch.csr_dirty)
+	else if (vcpu->arch.last_csr_cpu == cpu && !vcpu->arch.csr_dirty)
 		goto csr_restore_done;
 
 	vcpu->arch.csr_dirty = false;
@@ -640,6 +642,8 @@ void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
 
 	kvm_riscv_vcpu_aia_load(vcpu, cpu);
 
+	vcpu->arch.last_csr_cpu = cpu;
+
 csr_restore_done:
 	kvm_riscv_vcpu_timer_restore(vcpu);
 
diff --git a/arch/riscv/kvm/vcpu_config.c b/arch/riscv/kvm/vcpu_config.c
index 9b8e4f1f12f..cad430da0de 100644
--- a/arch/riscv/kvm/vcpu_config.c
+++ b/arch/riscv/kvm/vcpu_config.c
@@ -71,6 +71,8 @@ void kvm_riscv_vcpu_config_ran_once(struct kvm_vcpu *vcpu)
 		cfg->hedeleg &= ~BIT(EXC_BREAKPOINT);
 
 	kvm_riscv_vcpu_sbi_validate(vcpu);
+
+	vcpu->arch.csr_dirty = true;
 }
 
 void kvm_riscv_vcpu_config_load(struct kvm_vcpu *vcpu)

base-commit: ffdc855900a894034a63a46d699e0326dea3c991
-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

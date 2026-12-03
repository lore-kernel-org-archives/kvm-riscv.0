Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7C03606A322
	for <kvm-riscv@archiver.kernel.org>; Thu,  3 Dec 2026 11:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oUfK++En
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Rc4uS6MpGC7z5Txt6TF2UkGDLx7FzRlZtwK64r8xQLg=; b=oUfK++EnxP61ll4PU3mvjtnKW2
	M6+h42MQIW+Lf6SEjalK8wxF0g7tSiKnXGMFZzuW98bCIexfFpHskOwK7i6zSoEPLvfd5E9l0cktt
	9dcej6e2SHylKIqEPxktooRrgsZ05Fpr0mX8B7NtIxelnlkHXLBnVkC03fZysZG1pJqS6vZoOcJ2p
	3Cp/joinoBU8A9YZdQlIvLMluWQlKARkGsgJNI3/bzBAlLavF5N1QO/E4o2mB3vPLPeovF9dKHopx
	KWJGzPCrXpuO3Eo0L353rZbFLcNlyzGEYT3zJP/tpaLYqwH4zJeKoesgmQfo+5pFV1wzGuJrlGzPb
	+z5noZNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5O3-0000000ETHA-0yA1;
	Thu, 03 Dec 2026 11:54:10 +0000
Received: from smtp25.cstnet.cn ([159.226.251.25] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5Nt-0000000ESpD-00K2;
	Thu, 03 Dec 2026 11:54:01 +0000
Received: from k3-03 (unknown [159.226.43.8])
	by APP-05 (Coremail) with SMTP id zQCowAAnxLk8WBFr8u1_Ag--.3702S2;
	Thu, 03 Dec 2026 19:53:37 +0800 (CST)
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
Subject: [PATCH] RISC-V: KVM: Avoid saving and restoring host argument registers
Date: Thu,  3 Dec 2026 19:53:29 +0800
Message-ID: <20261203115329.491536-1-tanchi25@mails.ucas.ac.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: zQCowAAnxLk8WBFr8u1_Ag--.3702S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Ary7Cr1UJry8CrWrKryrtFb_yoW8trykp3
	98WwnxuFy7GFykuF1vq3s8Cr1UJF48XrW8ur47Ga1Sy34jg3yrt3yY9Fn7tr1UXr18Z34D
	ZFy8ZayUJFsayrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBK14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s
	0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVW8JVWxJw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAG
	YxC7M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwV
	W8KwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v2
	6r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2
	Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_
	Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMI
	IF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7VUjtCztUUUUU=
	=
X-CM-SenderInfo: pwdquxrlsvqzpdlo2hpxfd2hldfou0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_035357_914213_7CA2D133 
X-CRM114-Status: UNSURE (   5.43  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Host registers a1-a7 are caller-saved according to the RISC-V
calling convention and need not be preserved across the world
switch, including the NACL path.

Remove their redundant save and restore operations, saving
14 load/store instructions per guest entry/exit pair.

Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
---
 arch/riscv/kvm/vcpu_switch.S | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/arch/riscv/kvm/vcpu_switch.S b/arch/riscv/kvm/vcpu_switch.S
index 47686bcb21e..6613451fee1 100644
--- a/arch/riscv/kvm/vcpu_switch.S
+++ b/arch/riscv/kvm/vcpu_switch.S
@@ -12,20 +12,13 @@
 #include <asm/csr.h>
 
 .macro SAVE_HOST_GPRS
-	/* Save Host GPRs (except A0 and T0-T6) */
+	/* Save Host GPRs (except A0-A7 and T0-T6) */
 	REG_S	ra, (KVM_ARCH_HOST_RA)(a0)
 	REG_S	sp, (KVM_ARCH_HOST_SP)(a0)
 	REG_S	gp, (KVM_ARCH_HOST_GP)(a0)
 	REG_S	tp, (KVM_ARCH_HOST_TP)(a0)
 	REG_S	s0, (KVM_ARCH_HOST_S0)(a0)
 	REG_S	s1, (KVM_ARCH_HOST_S1)(a0)
-	REG_S	a1, (KVM_ARCH_HOST_A1)(a0)
-	REG_S	a2, (KVM_ARCH_HOST_A2)(a0)
-	REG_S	a3, (KVM_ARCH_HOST_A3)(a0)
-	REG_S	a4, (KVM_ARCH_HOST_A4)(a0)
-	REG_S	a5, (KVM_ARCH_HOST_A5)(a0)
-	REG_S	a6, (KVM_ARCH_HOST_A6)(a0)
-	REG_S	a7, (KVM_ARCH_HOST_A7)(a0)
 	REG_S	s2, (KVM_ARCH_HOST_S2)(a0)
 	REG_S	s3, (KVM_ARCH_HOST_S3)(a0)
 	REG_S	s4, (KVM_ARCH_HOST_S4)(a0)
@@ -161,20 +154,13 @@
 .endm
 
 .macro RESTORE_HOST_GPRS
-	/* Restore Host GPRs (except A0 and T0-T6) */
+	/* Restore Host GPRs (except A0-A7 and T0-T6) */
 	REG_L	ra, (KVM_ARCH_HOST_RA)(a0)
 	REG_L	sp, (KVM_ARCH_HOST_SP)(a0)
 	REG_L	gp, (KVM_ARCH_HOST_GP)(a0)
 	REG_L	tp, (KVM_ARCH_HOST_TP)(a0)
 	REG_L	s0, (KVM_ARCH_HOST_S0)(a0)
 	REG_L	s1, (KVM_ARCH_HOST_S1)(a0)
-	REG_L	a1, (KVM_ARCH_HOST_A1)(a0)
-	REG_L	a2, (KVM_ARCH_HOST_A2)(a0)
-	REG_L	a3, (KVM_ARCH_HOST_A3)(a0)
-	REG_L	a4, (KVM_ARCH_HOST_A4)(a0)
-	REG_L	a5, (KVM_ARCH_HOST_A5)(a0)
-	REG_L	a6, (KVM_ARCH_HOST_A6)(a0)
-	REG_L	a7, (KVM_ARCH_HOST_A7)(a0)
 	REG_L	s2, (KVM_ARCH_HOST_S2)(a0)
 	REG_L	s3, (KVM_ARCH_HOST_S3)(a0)
 	REG_L	s4, (KVM_ARCH_HOST_S4)(a0)

base-commit: ffdc855900a894034a63a46d699e0326dea3c991
-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

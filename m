Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABBC606A31A
	for <kvm-riscv@archiver.kernel.org>; Sat, 26 Dec 2026 16:54:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fg4WumeK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iuhhe3UnUuel0bWQuQG8b8wy9mO33hh7UCpV7uD89dk=; b=fg4WumeKaBZOGUWc2vP7+AuxqK
	YUeLiX5qFsbtSf3rRZ/B2BcbLYZth2eE5OpjC+lYdQci7eW9+U1HHx64fr2RaizEzvznZsG803/Gl
	wXzq/siCp1br15vPYZIMmVZDyHcfE3xWuJhQe707DDUy/jlwxGKrXnhdgbrUtxglGGkXyLQXqmwls
	DYN6hJV0XzGVMD77t0hiLHNW0oXZPbErkXaMH46FEKx8YFraqHHFsJe7mh9FGRM+nk3P28kAb+SBZ
	J6X7E78Rt4UkMUNgpqZeqKBQxB7Wd80bpud+qM6iVFpfQhshhNY2F11wFMcifFQpQZRTB4OXuAqtO
	gA+Ymk8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV26-000000000Nn-0I21;
	Sat, 26 Dec 2026 16:54:14 +0000
Received: from smtp25.cstnet.cn ([159.226.251.25] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV1z-000000000NP-02Hm;
	Sat, 26 Dec 2026 16:54:13 +0000
Received: from k3-03 (unknown [159.226.43.8])
	by APP-05 (Coremail) with SMTP id zQCowAB32kMR8S9r1a3rAA--.12764S2;
	Sun, 27 Dec 2026 00:53:44 +0800 (CST)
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
Subject: [PATCH] RISC-V: KVM: Fix G-stage fault access type for implicit VS-stage accesses
Date: Sun, 27 Dec 2026 00:53:35 +0800
Message-ID: <20261226165336.944506-1-tanchi25@mails.ucas.ac.cn>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: zQCowAB32kMR8S9r1a3rAA--.12764S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWFyDtFyDCFy5KF43WF13twb_yoW5ZFy5pF
	4DCrna9rZ8CFnakFyaywn7CF43Wan5Gr13Gryjg3W5Za12yw1rXr4v9rWDtr15JFWkX3W2
	gr43C3W5ur4qvw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBK14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4j6r
	4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14
	v_JwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v2
	6r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2
	Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_
	Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMI
	IF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7VUUsXo7UUUUU=
	=
X-CM-SenderInfo: pwdquxrlsvqzpdlo2hpxfd2hldfou0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_085407_904859_E8723BC5 
X-CRM114-Status: GOOD (  10.92  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For guest-page faults caused by implicit VS-stage page table accesses,
scause reports the original access type rather than the type of the
implicit access that caused the fault.

When hardware A/D bit updates are enabled, an instruction fetch or load
may trigger an implicit write to a VS-stage PTE. KVM currently treats
such a fault as a read fault, leaving the G-stage mapping write-protected
when dirty logging is enabled. This may cause repeated guest-page faults
and prevent the guest from making forward progress.

Conversely, an implicit page table read during a guest store is
incorrectly treated as a write fault, potentially granting unnecessary
G-stage write permission and marking the page dirty.

Determine the access type from the pseudoinstruction in htinst for
implicit VS-stage accesses. Fall back to scause when no recognized
pseudoinstruction is available.

Fixes: 9f7013265112 ("RISC-V: KVM: Handle MMIO exits for VCPU")
Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
---
 arch/riscv/include/asm/insn.h |  5 +++++
 arch/riscv/kvm/vcpu_exit.c    | 22 +++++++++++++++++++++-
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/include/asm/insn.h b/arch/riscv/include/asm/insn.h
index ad348d8b885..68f196e3a3e 100644
--- a/arch/riscv/include/asm/insn.h
+++ b/arch/riscv/include/asm/insn.h
@@ -310,6 +310,11 @@ static __always_inline bool riscv_insn_is_c_jalr(u32 code)
 #define INSN_MATCH_SD		0x3023
 #define INSN_MASK_SD		0x707f
 
+#define INSN_PSEUDO_VS_LOAD32	0x2000
+#define INSN_PSEUDO_VS_STORE32	0x2020
+#define INSN_PSEUDO_VS_LOAD64	0x3000
+#define INSN_PSEUDO_VS_STORE64	0x3020
+
 #define INSN_MATCH_C_LD		0x6000
 #define INSN_MASK_C_LD		0xe003
 #define INSN_MATCH_C_SD		0xe000
diff --git a/arch/riscv/kvm/vcpu_exit.c b/arch/riscv/kvm/vcpu_exit.c
index cab46eb32e9..08bdbedabfb 100644
--- a/arch/riscv/kvm/vcpu_exit.c
+++ b/arch/riscv/kvm/vcpu_exit.c
@@ -9,10 +9,30 @@
 #include <linux/kvm_host.h>
 #include <asm/csr.h>
 #include <asm/insn-def.h>
+#include <asm/insn.h>
 #include <asm/kvm_mmu.h>
 #include <asm/kvm_nacl.h>
 #include "trace.h"
 
+static bool gstage_fault_is_write(const struct kvm_cpu_trap *trap)
+{
+	/*
+	 * For implicit VS-stage page table accesses, scause reports
+	 * the original access type, while htinst identifies the
+	 * actual access that caused the guest-page fault.
+	 */
+	switch (trap->htinst) {
+	case INSN_PSEUDO_VS_LOAD32:
+	case INSN_PSEUDO_VS_LOAD64:
+		return false;
+	case INSN_PSEUDO_VS_STORE32:
+	case INSN_PSEUDO_VS_STORE64:
+		return true;
+	default:
+		return trap->scause == EXC_STORE_GUEST_PAGE_FAULT;
+	}
+}
+
 static int gstage_page_fault(struct kvm_vcpu *vcpu, struct kvm_run *run,
 			     struct kvm_cpu_trap *trap)
 {
@@ -65,7 +85,7 @@ static int gstage_page_fault(struct kvm_vcpu *vcpu, struct kvm_run *run,
 	}
 
 	ret = kvm_riscv_mmu_map(vcpu, memslot, fault_addr, hva,
-				(trap->scause == EXC_STORE_GUEST_PAGE_FAULT) ? true : false,
+				gstage_fault_is_write(trap) ? true : false,
 				&host_map);
 	if (ret < 0)
 		return ret;

base-commit: 113be58dcf981c1f50232eb808b242d2bd96bc50
-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9464C606A6A5
	for <kvm-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 07:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=etehgq6b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+gAM8V9fZ7BkcDqOdh8o3r9O8vbrICMQfA1IWjRg6m4=; b=etehgq6beOEeMjzTLpSRHqUOEX
	LOMTziEbH7pr93h3Un9lPyIgiN8/MJuYJq8wfSQ0tINk0t1ZIr5H0TTtTcrCdJmd9CJwXC2AZLsm+
	T/sskjnOtiif4OwDRT2oKoRQWKwhqdMem69avn08JADrlUjAXcrUxVDK2SofrVGbcLkS4C77/buA1
	YlxAEQrxT0ggrcvTpKctz6P0KkqrpO2zr+nbGXmJ3PYlDYdhFVF4Wz7OK2Qn8nzLEetAi0g9FPQID
	/5vORvmCFS3buqoe7sLPxnHIoI/35snAbOgg4++TsTXxuSfnkZlwO+WgWtGnVSQkSnAslXLCGUkUA
	yG/7DNaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXxj-00000007Lwu-18pC;
	Mon, 21 Dec 2026 07:37:39 +0000
Received: from out28-218.mail.aliyun.com ([115.124.28.218])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXxc-00000007Lsr-2wlD;
	Mon, 21 Dec 2026 07:37:38 +0000
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.06905077|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00609704-0.00457738-0.989326;FP=7881128855456275472|4|2|7|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=ruoqing.he@lingcage.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kSknxLR_1797838649;
Received: from ubuntu..(mailfrom:ruoqing.he@lingcage.com fp:SMTPD_---.kSknxLR_1797838649 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 15:37:30 +0800
From: Ruoqing He <ruoqing.he@lingcage.com>
To: kvm-riscv@lists.infradead.org
Cc: kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	anup@brainfault.org,
	atish.patra@linux.dev,
	palmer@dabbelt.com,
	andrew.jones@linux.dev,
	Ruoqing He <ruoqing.he@lingcage.com>
Subject: [RFC PATCH 02/10] RISC-V: Add PVM UAPI definitions
Date: Mon, 21 Dec 2026 07:36:37 +0000
Message-ID: <20261221073645.3768556-3-ruoqing.he@lingcage.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
References: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_233732_901053_F8367D7B 
X-CRM114-Status: GOOD (  13.27  )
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
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add uapi/asm/pvm_para.h shared by the PVM host backend and guest. It
defines the PVCS layout, event flags, event origins, hypercall numbers,
boot-detection magic, and ABI version.

Signed-off-by: Ruoqing He <ruoqing.he@lingcage.com>
---
 MAINTAINERS                            |  1 +
 arch/riscv/include/uapi/asm/pvm_para.h | 87 ++++++++++++++++++++++++++
 2 files changed, 88 insertions(+)
 create mode 100644 arch/riscv/include/uapi/asm/pvm_para.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 108f16c465..630d052083 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14733,6 +14733,7 @@ S:	Maintained
 T:	git https://github.com/kvm-riscv/linux.git riscv_kvm_next
 F:	arch/riscv/include/asm/kvm*
 F:	arch/riscv/include/uapi/asm/kvm*
+F:	arch/riscv/include/uapi/asm/pvm*.h
 F:	arch/riscv/kvm/
 F:	tools/testing/selftests/kvm/*/riscv/
 F:	tools/testing/selftests/kvm/riscv/
diff --git a/arch/riscv/include/uapi/asm/pvm_para.h b/arch/riscv/include/uapi/asm/pvm_para.h
new file mode 100644
index 0000000000..c9d03cf63d
--- /dev/null
+++ b/arch/riscv/include/uapi/asm/pvm_para.h
@@ -0,0 +1,87 @@
+/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
+#ifndef _UAPI_ASM_RISCV_PVM_PARA_H
+#define _UAPI_ASM_RISCV_PVM_PARA_H
+
+#ifndef __ASSEMBLER__
+#include <linux/types.h>
+#endif
+
+#define PVM_RISCV_MAGIC                 0x50564d52ULL /* "PVMR" */
+#define PVM_RISCV_ABI_VERSION           1
+
+/* Match x86 PVM hypercall number base for cross-arch tooling consistency */
+#define PVM_HC_SPECIAL_MAX_NR           256
+#define PVM_HC_SPECIAL_BASE             0x17088200UL
+#define PVM_HC_SPECIAL_MAX              (PVM_HC_SPECIAL_BASE + PVM_HC_SPECIAL_MAX_NR)
+
+#define PVM_HC_LOAD_PGTBL               (PVM_HC_SPECIAL_BASE + 0)
+#define PVM_HC_IRQ_WIN                  (PVM_HC_SPECIAL_BASE + 1)
+#define PVM_HC_TLB_FLUSH                (PVM_HC_SPECIAL_BASE + 3)
+#define PVM_HC_TLB_INVLPG               (PVM_HC_SPECIAL_BASE + 5)
+
+/* RISC-V PVM specific hypercalls */
+#define PVM_HC_SET_PVCS                 (PVM_HC_SPECIAL_BASE + 16)
+#define PVM_HC_SET_EVENT_ENTRY          (PVM_HC_SPECIAL_BASE + 17)
+#define PVM_HC_SET_SYSCALL_ENTRY        (PVM_HC_SPECIAL_BASE + 18)
+#define PVM_HC_ERETU                    (PVM_HC_SPECIAL_BASE + 19)
+#define PVM_HC_SRET                     (PVM_HC_SPECIAL_BASE + 21)
+#define PVM_HC_FEATURES                 (PVM_HC_SPECIAL_BASE + 127)
+
+/* PVCS event_flags bits (aligned with x86 PVM ABI) */
+#define PVM_EVENT_FLAGS_IP_BIT          8
+#define PVM_EVENT_FLAGS_IP              (1UL << PVM_EVENT_FLAGS_IP_BIT)
+#define PVM_EVENT_FLAGS_IF_BIT          9
+#define PVM_EVENT_FLAGS_IF              (1UL << PVM_EVENT_FLAGS_IF_BIT)
+
+/* PVCS event_vector high bits (aligned with x86 PVM ABI) */
+#define PVM_PVCS_EVENT_VECTOR_STD_BIT   8
+#define PVM_PVCS_EVENT_VECTOR_STD       (1UL << PVM_PVCS_EVENT_VECTOR_STD_BIT)
+
+#define PVM_LOAD_PGTBL_FLAGS_TLB        (1UL << 0)
+
+/* Origin of the most recently delivered event */
+#define PVM_EVENT_ORIGIN_USER           0
+#define PVM_EVENT_ORIGIN_SUPERVISOR     1
+
+/*
+ * Offset between user-mode event entry and supervisor-mode event entry,
+ * mirroring x86 PVM's MSR_PVM_EVENT_ENTRY vs MSR_PVM_EVENT_ENTRY + 512.
+ */
+#define PVM_EVENT_ENTRY_SUP_OFFSET      512
+
+#ifndef __ASSEMBLER__
+/*
+ * PVM VCPU Struct (PVCS) for RISC-V.
+ * Mapped read/write in the PVM supervisor shadow page table, and unmapped
+ * in the PVM user shadow page table.
+ *
+ * User-return fields (sepc..s11) are modified by the hypervisor when
+ * delivering an event from PVM user mode, and by the guest before
+ * PVM_HC_ERETU. Supervisor-mode events use a pt_regs frame on the
+ * interrupted supervisor stack and leave the user-return state intact.
+ */
+struct pvm_riscv_vcpu_struct {
+	__u64 event_flags;   /* IF (bit 9), IP (bit 8) */
+	__u64 scause;        /* virtual scause of delivered event */
+	__u64 stval;         /* virtual stval (faulting addr / insn) */
+	__u64 event_vector;  /* PVM_PVCS_EVENT_VECTOR_* | cause */
+	__u64 event_origin;  /* PVM_EVENT_ORIGIN_* */
+
+	__u64 sepc;          /* user PC at trap / resume PC */
+	__u64 sstatus;       /* user virtual sstatus */
+	__u64 sp;            /* user stack pointer */
+	__u64 tp;            /* user thread pointer (TLS) */
+	__u64 ra, gp;        /* user return address / global pointer */
+	__u64 t0, t1, t2, t3, t4, t5, t6;
+	__u64 a0, a1, a2, a3, a4, a5, a6, a7;
+
+	__u64 s0, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11;
+
+	__u64 kernel_sp;     /* supervisor stack top for events from user mode */
+	__u64 kernel_tp;     /* supervisor per-hart pointer */
+	__u64 reserved[6];
+};
+
+#endif /* __ASSEMBLER__ */
+
+#endif /* _UAPI_ASM_RISCV_PVM_PARA_H */
-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

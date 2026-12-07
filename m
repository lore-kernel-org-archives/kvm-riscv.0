Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D268A606A689
	for <kvm-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 18:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wHNx6EFm;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P3dex7uE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a7Cr3mDIdCI2taVsi/2gQtX5IUFUMy5aA0XAm+Qv7ZE=; b=wHNx6EFm2YZQdurpbd+d+N0Txa
	mHsyJIN8Lvkdtiyoj/h8l+DBP1jyW7op+Rd4WpER3lPD3t/46l46nWzFPlVngxPNKAOa+NSx4dkMB
	86nZJQb2z+HpHtltRs83SFqi0zMA8HDR+D8aVR7RhrvlkoeB3DQkdf3vLDbODcbBHB1JBRpED/p/S
	ksMyQPc4pg4XbSgH/kGJ01un82QCFndG8MJ5R4a5l6GErMaA8eiAOQm5bt6w+N+wY+p864BJDWkPe
	sO76zFUS2FHFxiNPkW6KRjF+dH5KRhXpqlFU6/a4Xhz/BdtIcuFGWeBAlnrHS/AnY0iWQRApWf//X
	4S6InoVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad1n-00000006odm-2NtD;
	Mon, 07 Dec 2026 18:01:31 +0000
Received: from out-114.mta0.migadu.com ([2001:41d0:1004:224b::72] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad1j-00000006oZl-3GHv
	for kvm-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 18:01:29 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=rvH86K7u/G6zViaBSWRmGq/56oZ2QFng1Dm7BHYEeTM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666486; v=1; x=1797271286;
 b=P3dex7uEjO3xmgAjKM0j/eHT39ejcQlS/aeYwUwnGBnZ+vv1er+kWEAn9t9WVR7PxDPbCn80
 EmjoYYYnuahOpp3f7p5tmWKeQdRDg3FSL6J1gEChL0gh4/RcHbTYDzEGBNwPBommEoG8e6uzE91
 aTc16a+drXJHH4H0dM9sN6fc=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id b499ab9ea6ff7c00;
	Mon, 07 Dec 2026 18:01:26 +0000
X-Mizu-Trace-ID: b499ab9ea6ff7c00
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 10/11] riscv: Capture IMSIC addresses at boot time
Date: Mon,  7 Dec 2026 19:00:16 +0100
Message-ID: <20261207180017.421875-11-andrew.jones@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207180017.421875-1-andrew.jones@linux.dev>
References: <20261207180017.421875-1-andrew.jones@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_100127_966848_F2337747 
X-CRM114-Status: GOOD (  22.22  )
X-Spam-Score: -2.1 (--)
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

Tests may want to use the IMSICs for MSIs and the upcoming BRS tests
want to confirm IMSICs are present. Provide those tests the S-mode
interrupt file addresses at boot time. Parse DT IMSIC nodes from
cpu_set_fdt() via imsic_init(). On ACPI, copy imsic_addr from the
MADT RINTC entry only when an IMSIC structure is present; ACPI
requires OSPM to ignore RINTC.imsic_addr otherwise.

Co-authored-by: Xiang W <wangxiang@iscas.ac.cn>
Signed-off-by: Xiang W <wangxiang@iscas.ac.cn>
Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 lib/riscv/asm/imsic.h     |  8 ++++
 lib/riscv/asm/processor.h |  1 +
 lib/riscv/imsic.c         | 87 +++++++++++++++++++++++++++++++++++++++
 lib/riscv/setup.c         | 13 ++++++
 riscv/Makefile            |  1 +
 5 files changed, 110 insertions(+)
 create mode 100644 lib/riscv/asm/imsic.h
 create mode 100644 lib/riscv/imsic.c

diff --git a/lib/riscv/asm/imsic.h b/lib/riscv/asm/imsic.h
new file mode 100644
index 000000000000..c011b106da8c
--- /dev/null
+++ b/lib/riscv/asm/imsic.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _ASMRISCV_IMSIC_H_
+#define _ASMRISCV_IMSIC_H_
+#include <asm/processor.h>
+
+void imsic_init(struct thread_info *ti);
+
+#endif /* _ASMRISCV_IMSIC_H_ */
diff --git a/lib/riscv/asm/processor.h b/lib/riscv/asm/processor.h
index 5a1df3557964..fa0c73567dec 100644
--- a/lib/riscv/asm/processor.h
+++ b/lib/riscv/asm/processor.h
@@ -16,6 +16,7 @@ struct thread_info {
 	unsigned long hartid;
 	unsigned long uid;
 	unsigned long isa[1];
+	phys_addr_t imsic_pa;		/* S-level interrupt file, INVALID_PHYS_ADDR if none */
 	unsigned long sp;
 	exception_fn exception_handlers[EXCEPTION_CAUSE_MAX];
 	exception_fn interrupt_handlers[INTERRUPT_CAUSE_MAX];
diff --git a/lib/riscv/imsic.c b/lib/riscv/imsic.c
new file mode 100644
index 000000000000..392d9b280e5e
--- /dev/null
+++ b/lib/riscv/imsic.c
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * IMSIC support
+ */
+#include <libcflat.h>
+#include <acpi.h>
+#include <bitops.h>
+#include <devicetree.h>
+#include <asm/imsic.h>
+#include <asm/processor.h>
+
+struct imsic_info {
+	unsigned long hartid;
+	phys_addr_t imsic_pa;
+};
+
+static void imsic_parse_fdt(int cpu_node, u64 hartid, void *data)
+{
+	struct imsic_info *info = (struct imsic_info *)data;
+	const void *fdt = dt_fdt();
+	int intc, node = -1;
+	u32 phandle;
+
+	if (info->hartid != hartid)
+		return;
+
+	info->imsic_pa = INVALID_PHYS_ADDR;
+
+	intc = fdt_subnode_offset(fdt, cpu_node, "interrupt-controller");
+	if (intc < 0)
+		return;
+
+	phandle = fdt_get_phandle(fdt, intc);
+
+	while ((node = fdt_node_offset_by_compatible(fdt, node, "riscv,imsics")) >= 0) {
+		struct dt_pbus_reg reg;
+		const fdt32_t *prop;
+		u64 stride, off;
+		u32 guest_bits;
+		int len, i;
+
+		prop = fdt_getprop(fdt, node, "interrupts-extended", &len);
+		if (!prop)
+			continue;
+
+		/* <phandle irq> pairs, since cpu-intc has #interrupt-cells = 1 */
+		for (i = 0; i + 1 < len / (int)sizeof(fdt32_t); i += 2) {
+			if (fdt32_to_cpu(prop[i]) == phandle &&
+			    fdt32_to_cpu(prop[i + 1]) == IRQ_S_EXT)
+				break;
+		}
+		if (i + 1 >= len / (int)sizeof(fdt32_t))
+			continue;
+
+		prop = fdt_getprop(fdt, node, "riscv,guest-index-bits", &len);
+		guest_bits = prop && len == sizeof(fdt32_t) ? fdt32_to_cpu(*prop) : 0;
+		stride = BIT_ULL(guest_bits) * SZ_4K;
+		off = (i / 2) * stride;
+
+		for (i = 0; dt_pbus_translate_node(node, i, &reg) == 0; i++) {
+			if (off < reg.size) {
+				assert(reg.size - off >= SZ_4K);
+				info->imsic_pa = reg.addr + off;
+				return;
+			}
+			off -= ALIGN(reg.size, stride);
+		}
+		assert_msg(false, "IMSIC interrupt file beyond reg regions");
+	}
+}
+
+void imsic_init(struct thread_info *ti)
+{
+	struct imsic_info info = {
+		.hartid = ti->hartid,
+	};
+	int ret;
+
+	if (acpi_available()) {
+		return;
+	} else {
+		ret = dt_for_each_cpu_node(imsic_parse_fdt, &info);
+		assert(ret == 0);
+	}
+
+	ti->imsic_pa = info.imsic_pa;
+}
diff --git a/lib/riscv/setup.c b/lib/riscv/setup.c
index 40e481ee3edb..1be7d4bf366a 100644
--- a/lib/riscv/setup.c
+++ b/lib/riscv/setup.c
@@ -17,6 +17,7 @@
 #include <on-cpus.h>
 #include <vmalloc.h>
 #include <asm/csr.h>
+#include <asm/imsic.h>
 #include <asm/isa.h>
 #include <asm/mmu.h>
 #include <asm/page.h>
@@ -51,6 +52,14 @@ uint64_t timebase_frequency;
 static struct mem_region riscv_mem_regions[NR_MEM_REGIONS + 1];
 
 #ifdef CONFIG_EFI
+static bool has_imsic = false;
+
+static int acpi_find_imsic(struct acpi_subtable_header *header)
+{
+	has_imsic = true;
+	return 0;
+}
+
 static int cpu_set_acpi(struct acpi_subtable_header *header)
 {
 	int cpu = nr_cpus++;
@@ -65,6 +74,8 @@ static int cpu_set_acpi(struct acpi_subtable_header *header)
 	if (!(intc->flags & ACPI_MADT_ENABLED))
 		return 0;
 
+	/* RINTC.imsic_addr is ignored unless an IMSIC MADT structure is present. */
+	cpus[cpu].imsic_pa = has_imsic ? intc->imsic_addr : INVALID_PHYS_ADDR;
 	isa_init(&cpus[cpu]);
 
 	if (!sbi_hart_get_status(cpus[cpu].hartid).error)
@@ -82,6 +93,7 @@ static void cpu_set_fdt(int fdtnode __unused, u64 regval, void *info __unused)
 
 	cpus[cpu].cpu = cpu;
 	cpus[cpu].hartid = regval;
+	imsic_init(&cpus[cpu]);
 	isa_init(&cpus[cpu]);
 
 	if (!sbi_hart_get_status(cpus[cpu].hartid).error)
@@ -91,6 +103,7 @@ static void cpu_set_fdt(int fdtnode __unused, u64 regval, void *info __unused)
 static void cpu_init_acpi(void)
 {
 #ifdef CONFIG_EFI
+	acpi_table_parse_madt(ACPI_MADT_TYPE_IMSIC, acpi_find_imsic);
 	acpi_table_parse_madt(ACPI_MADT_TYPE_RINTC, cpu_set_acpi);
 #else
 	assert_msg(false, "ACPI not available");
diff --git a/riscv/Makefile b/riscv/Makefile
index 348a30a77df9..f90992ab0b71 100644
--- a/riscv/Makefile
+++ b/riscv/Makefile
@@ -39,6 +39,7 @@ cflatobjs += lib/on-cpus.o
 cflatobjs += lib/vmalloc.o
 cflatobjs += lib/riscv/bitops.o
 cflatobjs += lib/riscv/delay.o
+cflatobjs += lib/riscv/imsic.o
 cflatobjs += lib/riscv/io.o
 cflatobjs += lib/riscv/isa.o
 cflatobjs += lib/riscv/mmu.o
-- 
2.56.1


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

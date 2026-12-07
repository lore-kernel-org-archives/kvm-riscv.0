Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C88606A32D
	for <kvm-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 18:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GnwJxTMI;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QkbBdn2r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mva71XBWisDimRyoJcjOGR3yAcTI0P7I0uIdSpLgfWE=; b=GnwJxTMIrPb3VXUUojoMhBSgml
	pu5nrIze8NHJkTRKUJZg2hzhftAUEywm+0lLIRbxiNOXfm2P14Icuwpjx2ISfYa9iALRn+0QgF90u
	DFGl6F73q8OsQbPmlJcIxbZRaHc8waDnbtgRo4QAxVHQJN9Pkxz+12/yd5P3cAPggoez1jwZY9OxS
	kivi2fAEHUvVL5MeQEb4K7Q3lLBZ2tSZSwKvpeV2NUtvYgEMBRNDRUGdbJudPGtFBzSmS9qlr98mm
	Z+I8Ah5d94CzZqTyPXa1LApe3PWjg/QKzkbjs2pK+RA0D608hHXVZaN4/YNCs+kxVwdKT/GflSJMN
	xWzVE7gQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad1p-00000006ofB-2c3t;
	Mon, 07 Dec 2026 18:01:33 +0000
Received: from out-115.mta0.migadu.com ([2001:41d0:1004:224b::73] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad1m-00000006obb-1ZJe
	for kvm-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 18:01:31 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=n4M4pnVTUp8wGjXRyECXChZ+MvFpXUPXKsW5FLyEct4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666488; v=1; x=1797271288;
 b=QkbBdn2r6inezlxcRUMP8Pf5AVpiLAlyr2FLFQ8cDzv6WHz8fWSNbkwrG/47j3cH1KPH8rjr
 Aedv0ahrfCXlel/HUYsGp9RrqkAVbl8W+YbfyzJzb2mG9nzNJakFZ/pFifgEC4N5uA8rx9KmVsG
 V/eYURRSq3w0gmHWNuQJttZY=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id ebc2689831344090;
	Mon, 07 Dec 2026 18:01:28 +0000
X-Mizu-Trace-ID: ebc2689831344090
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 11/11] riscv: Add BRS SBI requirement tests
Date: Mon,  7 Dec 2026 19:00:17 +0100
Message-ID: <20261207180017.421875-12-andrew.jones@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207180017.421875-1-andrew.jones@linux.dev>
References: <20261207180017.421875-1-andrew.jones@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_100130_566346_D1CCEDC4 
X-CRM114-Status: GOOD (  19.15  )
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

From: Xiang W <wangxiang@iscas.ac.cn>

Add a riscv-brs unit test for the SBI rules in the RISC-V Boot and
Runtime Services specification:

  SBI_010  spec version must be v2.0 or later
  SBI_020  HSM must be implemented
  SBI_030  TIME is required unless Sstc is present
  SBI_040  IPI is required unless IMSIC is present
  SBI_050  RFENCE is required unless IMSIC is present
  SBI_060  PMU is required unless Sscsrind and Ssccfg are all present
  SBI_070  DBCN is required when ACPI SPCR Interface Type is 0x15

Parse the extra ISA names used as skip conditions, and add the RFNC
and PMU extension IDs needed to probe those extensions.

Signed-off-by: Xiang W <wangxiang@iscas.ac.cn>
Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 lib/riscv/asm/isa.h |   3 +
 lib/riscv/asm/sbi.h |   8 +-
 lib/riscv/isa.c     |  12 ++-
 riscv/Makefile      |   1 +
 riscv/riscv-brs.c   | 192 ++++++++++++++++++++++++++++++++++++++++++++
 riscv/unittests.cfg |   4 +
 6 files changed, 215 insertions(+), 5 deletions(-)
 create mode 100644 riscv/riscv-brs.c

diff --git a/lib/riscv/asm/isa.h b/lib/riscv/asm/isa.h
index fb3af67d3aea..6516c86937af 100644
--- a/lib/riscv/asm/isa.h
+++ b/lib/riscv/asm/isa.h
@@ -13,6 +13,9 @@
  * by name not tracked here with cpu_has_extension_name()
  */
 enum {
+	ISA_SSAIA,
+	ISA_SSCCFG,
+	ISA_SSCSRIND,
 	ISA_SSTC,
 	ISA_MAX,
 };
diff --git a/lib/riscv/asm/sbi.h b/lib/riscv/asm/sbi.h
index 289a6a248855..987ea1dec6ed 100644
--- a/lib/riscv/asm/sbi.h
+++ b/lib/riscv/asm/sbi.h
@@ -44,13 +44,15 @@
 enum sbi_ext_id {
 	SBI_EXT_BASE = 0x10,
 	SBI_EXT_TIME = 0x54494d45,
-	SBI_EXT_IPI = 0x735049,
-	SBI_EXT_HSM = 0x48534d,
+	SBI_EXT_IPI  = 0x735049,
+	SBI_EXT_RFNC = 0x52464E43,
+	SBI_EXT_HSM  = 0x48534d,
 	SBI_EXT_SRST = 0x53525354,
+	SBI_EXT_PMU  = 0x504D55,
 	SBI_EXT_DBCN = 0x4442434E,
 	SBI_EXT_SUSP = 0x53555350,
 	SBI_EXT_FWFT = 0x46574654,
-	SBI_EXT_SSE = 0x535345,
+	SBI_EXT_SSE  = 0x535345,
 	SBI_EXT_DBTR = 0x44425452,
 };
 
diff --git a/lib/riscv/isa.c b/lib/riscv/isa.c
index f620827c9e6b..da5c3c64b235 100644
--- a/lib/riscv/isa.c
+++ b/lib/riscv/isa.c
@@ -40,8 +40,16 @@ static void isa_bit(const char *name, int len, void *data)
 {
 	struct thread_info *info = (struct thread_info *)data;
 
-	if (isa_match("sstc", name, len))
-		set_bit(ISA_SSTC, info->isa);
+#define ISA_MATCH_AND_SET(ext) \
+	if (isa_match(#ext, name, len)) \
+		set_bit(ISA_##ext, info->isa)
+
+	ISA_MATCH_AND_SET(SSAIA);
+	ISA_MATCH_AND_SET(SSCCFG);
+	ISA_MATCH_AND_SET(SSCSRIND);
+	ISA_MATCH_AND_SET(SSTC);
+
+#undef ISA_MATCH_AND_SET
 }
 
 static void isa_parse(const char *isa_string, int len, struct isa_info *info)
diff --git a/riscv/Makefile b/riscv/Makefile
index f90992ab0b71..8b3bb99a2195 100644
--- a/riscv/Makefile
+++ b/riscv/Makefile
@@ -15,6 +15,7 @@ tests += $(TEST_DIR)/sbi.$(exe)
 tests += $(TEST_DIR)/selftest.$(exe)
 tests += $(TEST_DIR)/sieve.$(exe)
 tests += $(TEST_DIR)/isa-dbltrp.$(exe)
+tests += $(TEST_DIR)/riscv-brs.$(exe)
 
 all: $(tests)
 
diff --git a/riscv/riscv-brs.c b/riscv/riscv-brs.c
new file mode 100644
index 000000000000..8dd469d9d55b
--- /dev/null
+++ b/riscv/riscv-brs.c
@@ -0,0 +1,192 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * RISC-V BRS SBI requirement tests
+ *
+ * Copyright (C) 2026, Institute of Software, CAS., Xiang W <wangxiang@iscas.ac.cn>
+ */
+
+#include <libcflat.h>
+#include <devicetree.h>
+#include <asm/sbi.h>
+#include <asm/isa.h>
+#include <asm/smp.h>
+#include <acpi.h>
+
+static void check_sbi_010(void)
+{
+	struct sbiret ret;
+	unsigned long major, minor;
+
+	report_prefix_push("SBI_010");
+
+	ret = sbi_get_spec_version();
+	if (ret.error) {
+		report_fail("sbi_get_spec_version failed with %ld", ret.error);
+	} else {
+		major = ret.value >> SBI_SPEC_VERSION_MAJOR_SHIFT;
+		major = major & SBI_SPEC_VERSION_MAJOR_MASK;
+		minor = ret.value & SBI_SPEC_VERSION_MINOR_MASK;
+
+		report(sbi_mk_version(major, minor) >= sbi_mk_version(2, 0),
+			"SBI spec version is v2.0 or later (current %lu.%lu)", major, minor);
+	}
+
+	report_prefix_pop();
+}
+
+static void check_sbi_020(void)
+{
+	report_prefix_push("SBI_020");
+	report(sbi_probe(SBI_EXT_HSM), "HSM extension is implemented");
+	report_prefix_pop();
+}
+
+static void check_sbi_030(void)
+{
+	int cpu;
+	bool has = true;
+
+	report_prefix_push("SBI_030");
+
+	for_each_present_cpu(cpu) {
+		if (!cpu_has_extension(cpu, ISA_SSTC)) {
+			has = false;
+			break;
+		}
+	}
+
+	if (has)
+		report_skip("Sstc is present, TIME is not mandated");
+	else
+		report(sbi_probe(SBI_EXT_TIME), "TIME extension is implemented");
+
+	report_prefix_pop();
+}
+
+static void check_sbi_040(void)
+{
+	int cpu;
+	bool has = true;
+
+	report_prefix_push("SBI_040");
+
+	for_each_present_cpu(cpu) {
+		if (!cpu_has_extension(cpu, ISA_SSAIA)) {
+			has = false;
+			break;
+		}
+		if (cpus[cpu].imsic_pa == INVALID_PHYS_ADDR) {
+			has = false;
+			break;
+		}
+	}
+
+	if (has)
+		report_skip("IMSIC is present, IPI is not mandated");
+	else
+		report(sbi_probe(SBI_EXT_IPI), "IPI extension is implemented");
+
+	report_prefix_pop();
+}
+
+static void check_sbi_050(void)
+{
+	int cpu;
+	bool has = true;
+
+	report_prefix_push("SBI_050");
+
+	for_each_present_cpu(cpu) {
+		if (!cpu_has_extension(cpu, ISA_SSAIA)) {
+			has = false;
+			break;
+		}
+		if (cpus[cpu].imsic_pa == INVALID_PHYS_ADDR) {
+			has = false;
+			break;
+		}
+	}
+
+	if (has)
+		report_skip("IMSIC is present, RFENCE is not mandated");
+	else
+		report(sbi_probe(SBI_EXT_RFNC), "RFENCE extension is implemented");
+
+	report_prefix_pop();
+}
+
+static void check_sbi_060(void)
+{
+	int cpu;
+	bool has = true;
+
+	report_prefix_push("SBI_060");
+
+	for_each_present_cpu(cpu) {
+		if (!cpu_has_extension(cpu, ISA_SSCSRIND)) {
+			has = false;
+			break;
+		}
+		if (!cpu_has_extension(cpu, ISA_SSCCFG)) {
+			has = false;
+			break;
+		}
+	}
+
+	if (has) {
+		/*
+		 * TODO: OE_SBI_060_010 also requires Smcsrind and Smcdeleg,
+		 * but they are M-mode extensions and not present in the S-mode
+		 * ISA string (DT or RHCT). Revisit if BRS clarifies how to detect them.
+		 */
+		report_skip("Sscsrind and Ssccfg are present, PMU is not mandated");
+	} else {
+		report(sbi_probe(SBI_EXT_PMU), "PMU extension is implemented");
+	}
+
+	report_prefix_pop();
+}
+
+static void check_sbi_070(void)
+{
+	report_prefix_push("SBI_070");
+
+	if (acpi_available()) {
+#ifdef CONFIG_EFI
+		struct spcr_descriptor *spcr;
+
+		spcr = find_acpi_table_addr(SPCR_SIGNATURE);
+		if (spcr == NULL) {
+			report_skip("SPCR is not present, DBCN is not mandated");
+		} else {
+			if (spcr->interface_type == 0x15) {
+				report(sbi_probe(SBI_EXT_DBCN), "DBCN extension is implemented");
+			} else {
+				report_skip("SPCR interface type is %#x (not 0x15), DBCN is not mandated",
+					    spcr->interface_type);
+			}
+		}
+#else
+		report_skip("ACPI not available, DBCN is not mandated");
+#endif
+	} else {
+		report_skip("ACPI not available, DBCN is not mandated");
+	}
+
+	report_prefix_pop();
+}
+
+int main(int argc, char **argv)
+{
+	report_prefix_push("riscv-brs");
+
+	check_sbi_010();
+	check_sbi_020();
+	check_sbi_030();
+	check_sbi_040();
+	check_sbi_050();
+	check_sbi_060();
+	check_sbi_070();
+
+	return report_summary();
+}
diff --git a/riscv/unittests.cfg b/riscv/unittests.cfg
index 9e9f58d9c406..990f03db0385 100644
--- a/riscv/unittests.cfg
+++ b/riscv/unittests.cfg
@@ -22,3 +22,7 @@ groups = sbi
 [dbltrp]
 file = isa-dbltrp.flat
 groups = isa sbi
+
+[riscv-brs]
+file = riscv-brs.flat
+groups = riscv-brs nodefault
-- 
2.56.1


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

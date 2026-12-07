Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E238606A32D
	for <kvm-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 18:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FOrv8EYH;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p6M9uxNw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=scJHoFrhZR6i6l4JNO4jDnEyENSfenZ0nG+02nyeaXY=; b=FOrv8EYHsYdbAfPVSdmrQu+t7M
	Fj2TZS0/ft6w5V9bAbvZfYVio0hi1C2sxilIppVb2NeX4rnXmKGFJYZja9hf+Av36oqnu83rY4+DB
	S6bPIE47jRLmIUpvwD1hAfpEYk7gK6uat7umtaaHnGv9jxy1HHKyy83LJJ1KrKg77XaTkuaQA/1ge
	87C4RqQumPwE+zdY40KQ1MtWMFPMAMmec2qsFWGlzF9+M34mJX+03OVDMwySRAp5x1JEG8jR+4xIh
	nQMhemD5yxE9gtPoFcEEFNVFfGflMDMaETx6J5HVQ1NGwkduuqn/kbHz0chZnHc6whth0DOBlTxbq
	0HVc4XtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad1e-00000006oVg-2Dwt;
	Mon, 07 Dec 2026 18:01:22 +0000
Received: from out-216.mta1.migadu.com ([2001:41d0:203:375::d8] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad1Y-00000006oSJ-3D7M
	for kvm-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 18:01:18 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=maXMXik7879eq/pO4kCtvYgkFA7186HiC47Z/rxRs1c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666474; v=1; x=1797271274;
 b=p6M9uxNwAtQOPkLDoet9rftpFpsWbogznf/J13RqIK8UqhMY6s0uq+UyilPX7bjFg0n0Cvv2
 ohF5J/EBcZdqBL+iCjoY/TZZH14qxQaH63eYOkUAV81EVQl7hSuSozOghZdizAC6i3lHbX/v1rV
 y8t+pP5hxqLNVl+2EdRuZVLA=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 93cbfba3fc7ab4f6;
	Mon, 07 Dec 2026 18:01:14 +0000
X-Mizu-Trace-ID: 93cbfba3fc7ab4f6
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 02/11] riscv: Apply acpi_available
Date: Mon,  7 Dec 2026 19:00:08 +0100
Message-ID: <20261207180017.421875-3-andrew.jones@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207180017.421875-1-andrew.jones@linux.dev>
References: <20261207180017.421875-1-andrew.jones@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_100116_943791_F8A795FF 
X-CRM114-Status: UNSURE (   9.62  )
X-CRM114-Notice: Please train this message.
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

Convert !dt_available() to acpi_available() where appropriate.

Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 lib/riscv/io.c  |  9 +++++----
 lib/riscv/isa.c | 11 ++++++-----
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/lib/riscv/io.c b/lib/riscv/io.c
index b11634046b8f..966ed85fff9b 100644
--- a/lib/riscv/io.c
+++ b/lib/riscv/io.c
@@ -6,6 +6,7 @@
  * Copyright (C) 2023, Ventana Micro Systems Inc., Andrew Jones <ajones@ventanamicro.com>
  */
 #include <libcflat.h>
+#include <acpi.h>
 #include <bitops.h>
 #include <config.h>
 #include <devicetree.h>
@@ -102,15 +103,15 @@ static void uart0_init_fdt(void)
 
 static void uart0_init_acpi(void)
 {
-	assert_msg(false, "ACPI not available");
+	assert_msg(false, "ACPI not supported");
 }
 
 void io_init(void)
 {
-	if (dt_available())
-		uart0_init_fdt();
-	else
+	if (acpi_available())
 		uart0_init_acpi();
+	else
+		uart0_init_fdt();
 
 	if (uart0_base != UART_EARLY_BASE) {
 		printf("WARNING: early print support may not work. "
diff --git a/lib/riscv/isa.c b/lib/riscv/isa.c
index bc1c9c72045c..d55e69b05878 100644
--- a/lib/riscv/isa.c
+++ b/lib/riscv/isa.c
@@ -3,6 +3,7 @@
  * Copyright (C) 2023, Ventana Micro Systems Inc., Andrew Jones <ajones@ventanamicro.com>
  */
 #include <libcflat.h>
+#include <acpi.h>
 #include <bitops.h>
 #include <devicetree.h>
 #include <string.h>
@@ -85,7 +86,7 @@ static void isa_parse_fdt(int cpu_node, u64 hartid, void *data)
 
 static void isa_init_acpi(void)
 {
-	assert_msg(false, "ACPI not available");
+	assert_msg(false, "ACPI not supported");
 }
 
 void isa_init(struct thread_info *ti)
@@ -97,11 +98,11 @@ void isa_init(struct thread_info *ti)
 	};
 	int ret;
 
-	if (dt_available()) {
+	if (acpi_available()) {
+		isa_init_acpi();
+	} else {
 		ret = dt_for_each_cpu_node(isa_parse_fdt, &info);
 		assert(ret == 0);
-	} else {
-		isa_init_acpi();
 	}
 }
 
@@ -119,7 +120,7 @@ bool cpu_has_extension_name(int cpu, const char *ext)
 		ret = dt_for_each_cpu_node(isa_parse_fdt, &info);
 		assert(ret == 0);
 	} else {
-		assert_msg(false, "ACPI not available");
+		assert_msg(false, "ACPI not supported");
 	}
 
 	return check->found;
-- 
2.56.1


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

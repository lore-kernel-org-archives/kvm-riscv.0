Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD61E606A68F
	for <kvm-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 18:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zAHSZXBm;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=umKiIOJr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eGYG7CBJ10tORij3BLCosdmE4BiOuQ/rF8kvl6FnaGI=; b=zAHSZXBmlZ2JIEcEutZj0G5nnp
	r5z41ALVVCIHxeF3LuHWBUgUA21xN9XF2JxKaDREJkIYj0ETK+uGdb+OXTqCv8u3xAlqi/z0ZJ0gr
	TLWeXg/R67ir9rynt/E3+H5hK8PX8vMNH+P+B/kWorF4u0dtQCfI4Ag8GZzUIuqg3fhdWxLdwTl2q
	YVJY6E0jYs+EkRM+PsMWx6VMXjdqJ5sEIiTTMHtOD6g0Fjj9ngy0APel6f21iuRv20QJGdQkBfesu
	zZPjx3BwiohbsS8PtkFaYG7P1vVTWNsysh+hwCZb10NkVrdWWx9Aum2SmYWli3xMgK33dye9qg96h
	Sxg4GHBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad1a-00000006oTZ-1hca;
	Mon, 07 Dec 2026 18:01:18 +0000
Received: from out-106.mta0.migadu.com ([2001:41d0:1004:224b::6a] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad1Y-00000006oSI-0Wkb
	for kvm-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 18:01:17 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=KPakIVUUX1nFfkc8alAOkVWcor08mfUYznoZ7rK50es=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666473; v=1; x=1797271273;
 b=umKiIOJrOhw0LMm04QDGrsmVKYWGWsxums9Y8OUBsfYiSfLgSqhld39PRBp1NS8r/Q3UCXXP
 oYVHypgmH7P4EwN+ZORCl9K4KcnAc/yYAjEM5FiWVvb22LItT4Mf+54W7ZOfjz9+rz7oKZ44XP2
 8lj3GQlTU+FLp9BlQpNJoeU4=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id d19ecd398fc2e52f;
	Mon, 07 Dec 2026 18:01:13 +0000
X-Mizu-Trace-ID: d19ecd398fc2e52f
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 01/11] acpi: Provide acpi_available
Date: Mon,  7 Dec 2026 19:00:07 +0100
Message-ID: <20261207180017.421875-2-andrew.jones@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207180017.421875-1-andrew.jones@linux.dev>
References: <20261207180017.421875-1-andrew.jones@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_100116_303146_C6E7A142 
X-CRM114-Status: UNSURE (   8.50  )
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

Both ACPI and a DT may be present. For example, firmware may provide
ACPI tables for hardware discovery and a DT with initrd information in
/chosen. Provide acpi_available() to determine when to use ACPI.

Opportunistically make efi_rsdp static since it's not directly accessed
outside acpi.c and shouldn't be.

Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 lib/acpi.c | 18 ++++++++++++++----
 lib/acpi.h |  6 ++++++
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/lib/acpi.c b/lib/acpi.c
index 0440cddb9b54..168ec736845c 100644
--- a/lib/acpi.c
+++ b/lib/acpi.c
@@ -1,8 +1,8 @@
 #include "libcflat.h"
 #include "acpi.h"
 
-#ifdef CONFIG_EFI
-struct acpi_table_rsdp *efi_rsdp = NULL;
+#if defined(CONFIG_EFI)
+static struct acpi_table_rsdp *efi_rsdp;
 
 void set_efi_rsdp(struct acpi_table_rsdp *rsdp)
 {
@@ -16,7 +16,12 @@ static struct acpi_table_rsdp *get_rsdp(void)
 
 	return efi_rsdp;
 }
-#else
+
+bool acpi_available(void)
+{
+	return efi_rsdp != NULL;
+}
+#elif defined(__i386__) || defined(__x86_64__)
 static struct acpi_table_rsdp *get_rsdp(void)
 {
 	struct acpi_table_rsdp *rsdp;
@@ -33,7 +38,12 @@ static struct acpi_table_rsdp *get_rsdp(void)
 
 	return rsdp;
 }
-#endif /* CONFIG_EFI */
+
+bool acpi_available(void)
+{
+	return get_rsdp() != NULL;
+}
+#endif
 
 void *find_acpi_table_addr(u32 sig)
 {
diff --git a/lib/acpi.h b/lib/acpi.h
index a62cd3a96c53..f0f4dbd163af 100644
--- a/lib/acpi.h
+++ b/lib/acpi.h
@@ -307,4 +307,10 @@ void set_efi_rsdp(struct acpi_table_rsdp *rsdp);
 void *find_acpi_table_addr(u32 sig);
 int acpi_table_parse_madt(enum acpi_madt_type mtype, acpi_table_handler handler);
 
+#if defined(CONFIG_EFI) || defined(__i386__) || defined(__x86_64__)
+bool acpi_available(void);
+#else
+static inline bool acpi_available(void) { return false; }
+#endif
+
 #endif
-- 
2.56.1


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

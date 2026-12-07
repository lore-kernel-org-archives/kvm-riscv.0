Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF95606A339
	for <kvm-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 18:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IxN2WvBg;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ImL/MHum
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dR0XanRiQbjfMI965yUI9gVGukNQkNeEnQ69LXn9Drc=; b=IxN2WvBgd62vz0QEtMh13A8JMK
	LT2X+MosGK2mn6Ra/u+Xq8FRA74l4YzCftrfvtqUVbmWNX6Fzc5m9igxSDpu1r/i1PUX8iLi2rAmb
	zfIB5PJB5jDH77gU7OLSjpUtVkEH5sBRTdPf2IQ8gUfS1+GmyrC5D0YT/0Sl09VjQ2oVOLoFR7WUj
	FLEbeVvND1ipXORZqdmjvvgAU26fpysvx+ZtCURU8QWBRta7M9GqVVHJXRCb+Rd0CRl5FoNjJogJk
	/uJItkE81AA3sznJEIZovGU7E7uzDRzxUEo7oSIFeQ2HAwCmqcVKsS0uoamBRJagucxcF+l6RMnTZ
	brMJF1Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad1i-00000006oYy-0TZH;
	Mon, 07 Dec 2026 18:01:26 +0000
Received: from out-111.mta0.migadu.com ([2001:41d0:1004:224b::6f] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad1e-00000006oUi-129W
	for kvm-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 18:01:24 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=7jmAFAPJ8C0wsqhN1Nvhv+ewv7VYZWpWWLngwPwQNfQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666480; v=1; x=1797271280;
 b=ImL/MHumBzSQQk7EsIqK37R0cGOYhNBtEWAp36kLK6iLiuT6V9Xj87IyrRPt0/nmsIZFhtP+
 sLGyqCruwTou+F2BDBCbv2E8aPC7jctutBrsMpmz5Fdkjk/u+ZSAq881IblVJ5MKVxMtmAt7sUs
 TE66S+rhJsY7qGehQWx5Nc1c=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 808cd24cdb82107e;
	Mon, 07 Dec 2026 18:01:20 +0000
X-Mizu-Trace-ID: 808cd24cdb82107e
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 06/11] riscv: Add ACPI support for ISA string discovery
Date: Mon,  7 Dec 2026 19:00:12 +0100
Message-ID: <20261207180017.421875-7-andrew.jones@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207180017.421875-1-andrew.jones@linux.dev>
References: <20261207180017.421875-1-andrew.jones@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_100122_928227_D3EB265D 
X-CRM114-Status: GOOD (  17.16  )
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

When a DT is not provided, walk the RHCT Hart Info nodes and parse
the referenced ISA String node instead of aborting in isa_init()
and cpu_has_extension_name().

Match the current hart by ACPI UID (DT still matches by hartid)
and feed the ISA string into the existing isa_parse() helper so
extension detection is shared by both firmware descriptions.

Rename isa_info.hartid to isa_info.id so the same iterator state
can hold either identifier.

Signed-off-by: Xiang W <wangxiang@iscas.ac.cn>
Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 lib/acpi.h      |  28 +++++++++++++
 lib/riscv/isa.c | 109 ++++++++++++++++++++++++++++++++++++++----------
 2 files changed, 116 insertions(+), 21 deletions(-)

diff --git a/lib/acpi.h b/lib/acpi.h
index 4d3aa017c6f9..79fa2c8868bf 100644
--- a/lib/acpi.h
+++ b/lib/acpi.h
@@ -334,6 +334,34 @@ struct acpi_table_rhct {
 	u32 node_offset;
 };
 
+#define ACPI_RHCT_NODE_HEADER_DEF \
+	u16 type;	\
+	u16 length;	\
+	u16 revision;	\
+
+struct acpi_rhct_node {
+	ACPI_RHCT_NODE_HEADER_DEF
+	char data[];
+};
+
+enum acpi_rhct_node_type {
+	ACPI_RHCT_NODE_TYPE_ISA_STRING = 0x0,
+	ACPI_RHCT_NODE_TYPE_HART_INFO = 0xFFFF
+};
+
+struct acpi_rhct_node_isa_string {
+	ACPI_RHCT_NODE_HEADER_DEF
+	u16 isa_length;
+	char isa[];
+};
+
+struct acpi_rhct_node_hart_info {
+	ACPI_RHCT_NODE_HEADER_DEF
+	u16 num_offsets;
+	u32 uid;
+	u32 nodes[];
+};
+
 /* Reset to default packing */
 #pragma pack()
 
diff --git a/lib/riscv/isa.c b/lib/riscv/isa.c
index d55e69b05878..f620827c9e6b 100644
--- a/lib/riscv/isa.c
+++ b/lib/riscv/isa.c
@@ -13,7 +13,7 @@
 typedef void (*isa_func_t)(const char *, int, void *);
 
 struct isa_info {
-	unsigned long hartid;
+	unsigned long id;
 	isa_func_t func;
 	void *data;
 };
@@ -75,7 +75,7 @@ static void isa_parse_fdt(int cpu_node, u64 hartid, void *data)
 	const struct fdt_property *prop;
 	int len;
 
-	if (hartid != info->hartid)
+	if (hartid != info->id)
 		return;
 
 	prop = fdt_get_property(dt_fdt(), cpu_node, "riscv,isa", &len);
@@ -84,44 +84,111 @@ static void isa_parse_fdt(int cpu_node, u64 hartid, void *data)
 	isa_parse(prop->data, len, info);
 }
 
-static void isa_init_acpi(void)
+#ifdef CONFIG_EFI
+static void isa_parse_acpi(struct acpi_table_rhct *rhct,
+			   struct acpi_rhct_node_hart_info *hart_info, void *data)
 {
-	assert_msg(false, "ACPI not supported");
+	struct isa_info *info = (struct isa_info *)data;
+	struct acpi_rhct_node_isa_string *isa_string;
+	struct acpi_rhct_node *node;
+	u32 offset;
+
+	assert(hart_info->length >= sizeof(*hart_info));
+	if (hart_info->uid != info->id)
+		return;
+
+	assert(sizeof(*hart_info) + hart_info->num_offsets * sizeof(hart_info->nodes[0]) <=
+	       hart_info->length);
+	for (int i = 0; i < hart_info->num_offsets; i++) {
+		offset = hart_info->nodes[i];
+		assert(offset >= rhct->node_offset && offset <= rhct->length - sizeof(*node));
+		node = (void *)rhct + offset;
+		assert(node->length >= sizeof(*node) && node->length <= rhct->length - offset);
+		if (node->type == ACPI_RHCT_NODE_TYPE_ISA_STRING) {
+			isa_string = (void *)node;
+			assert(node->length >= sizeof(*isa_string));
+			assert(isa_string->isa_length >= sizeof("rv64"));
+			assert(sizeof(*isa_string) + isa_string->isa_length <= node->length);
+			assert(isa_string->isa[isa_string->isa_length - 1] == '\0');
+			isa_parse(isa_string->isa, isa_string->isa_length, info);
+		}
+	}
+}
+
+static int acpi_rhct_for_each_hart(void (*func)(struct acpi_table_rhct *,
+						struct acpi_rhct_node_hart_info *,
+						void *), void *data)
+{
+	struct acpi_rhct_node_hart_info *hart_info;
+	struct acpi_table_rhct *rhct;
+	struct acpi_rhct_node *node;
+	u32 offset;
+
+	rhct = find_acpi_table_addr(RHCT_SIGNATURE);
+	if (!rhct || rhct->length < sizeof(*rhct))
+		return -1;
+
+	offset = rhct->node_offset;
+	if (offset < sizeof(*rhct) || offset > rhct->length)
+		return -1;
+
+	for (int i = 0; i < rhct->node_count; i++) {
+		if (offset > rhct->length - sizeof(*node))
+			return -1;
+
+		node = (void *)rhct + offset;
+		if (node->length < sizeof(*node) || node->length > rhct->length - offset)
+			return -1;
+
+		if (node->type == ACPI_RHCT_NODE_TYPE_HART_INFO) {
+			hart_info = (void *)node;
+			func(rhct, hart_info, data);
+		}
+
+		offset += node->length;
+	}
+
+	return 0;
+}
+#endif
+
+static void isa_parse_info(int cpu, struct isa_info *info)
+{
+	int ret;
+
+	if (acpi_available()) {
+#ifdef CONFIG_EFI
+		info->id = cpus[cpu].uid;
+		ret = acpi_rhct_for_each_hart(isa_parse_acpi, info);
+		assert_msg(ret == 0, "ACPI: Failed to parse RHCT");
+#else
+		assert_msg(false, "ACPI not available");
+#endif
+	} else {
+		info->id = cpus[cpu].hartid;
+		ret = dt_for_each_cpu_node(isa_parse_fdt, info);
+		assert_msg(ret == 0, "DeviceTree: Failed to parse \"riscv,isa\"");
+	}
 }
 
 void isa_init(struct thread_info *ti)
 {
 	struct isa_info info = {
-		.hartid = ti->hartid,
 		.func = isa_bit,
 		.data = ti,
 	};
-	int ret;
 
-	if (acpi_available()) {
-		isa_init_acpi();
-	} else {
-		ret = dt_for_each_cpu_node(isa_parse_fdt, &info);
-		assert(ret == 0);
-	}
+	isa_parse_info(ti->cpu, &info);
 }
 
 bool cpu_has_extension_name(int cpu, const char *ext)
 {
 	struct isa_info info = {
-		.hartid = cpus[cpu].hartid,
 		.func = isa_name,
 		.data = &(struct isa_check){ .ext = ext, },
 	};
 	struct isa_check *check = info.data;
-	int ret;
-
-	if (dt_available()) {
-		ret = dt_for_each_cpu_node(isa_parse_fdt, &info);
-		assert(ret == 0);
-	} else {
-		assert_msg(false, "ACPI not supported");
-	}
 
+	isa_parse_info(cpu, &info);
 	return check->found;
 }
-- 
2.56.1


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

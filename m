Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A61A606A685
	for <kvm-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 18:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z8eQUqtZ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fid7QPMm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fBl6zv+USo8wkri+iTCwWWD+E8f7nFCA1vKDs/BZwwE=; b=z8eQUqtZs1tuXNM6i2GTeTqoNg
	F4+PxHLxz6crQHouOnSrSYp12P4mdNdK4F6Sw3Qx/xdV9cFT1xcCb0U6nWZDJk2c4U3v+cl/oQS2W
	5ivwANvRdHD6ERNCiXyMMMDyU3Y3enEQrKWiQq6UZZpBAgIE1KVDf+VAYoB1dMmJ/hvODqngdk2lJ
	OUKBpjvB79eO0VW96WQiB2EgKOyrZl1RVJJDKPpzIocFMh5QsbSskcNOjOBs8ylbl/rhpmaTd6Nc1
	ly5oz6VOO4YVeMukXvQHK2gyNzbMWnhNxaXsK+2HXBqxjbXVE4crdKWegtLXMvvsA/bWYOk9GUk09
	n8ZwgjJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad1m-00000006ocV-1Wys;
	Mon, 07 Dec 2026 18:01:30 +0000
Received: from out-114.mta0.migadu.com ([2001:41d0:1004:224b::72] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad1j-00000006oYa-1MBY
	for kvm-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 18:01:28 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Fhgui1dqYnlbKF/ecwjY0GBKPseX1W3H6Yx/P97D+hQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666485; v=1; x=1797271285;
 b=fid7QPMmsGEUSeoE0gSproc07rNsVCRAgv/XTeoCs4R/nDHwE7VGNOdTX08SL6tmkGZoK+Se
 eVnYiUOZHx9mdMHs8TomG0wdaHmC77eAPP3sQgPw4houE5iSwCdZDsaaU63bQYTLS08bYbD3bjc
 mV7vYz0R5LS40ChgKPjfysWo=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 1386796c16d93f66;
	Mon, 07 Dec 2026 18:01:25 +0000
X-Mizu-Trace-ID: 1386796c16d93f66
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 09/11] riscv: Initialize ISA extensions for all harts at CPU setup
Date: Mon,  7 Dec 2026 19:00:15 +0100
Message-ID: <20261207180017.421875-10-andrew.jones@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207180017.421875-1-andrew.jones@linux.dev>
References: <20261207180017.421875-1-andrew.jones@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_100127_514909_01753328 
X-CRM114-Status: GOOD (  11.61  )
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

Move isa_init() from thread_info_init() into cpu_set_fdt() and
cpu_set_acpi().

thread_info_init() only promotes sscratch to the current hart's
thread_info. cpu_has_extension() reads cpus[].isa from the boot
hart, including for secondaries that have not started yet, so ISA
parsing has to happen while enumerating CPUs.

Signed-off-by: Xiang W <wangxiang@iscas.ac.cn>
Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 lib/riscv/processor.c |  1 -
 lib/riscv/setup.c     | 13 +++++++++----
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/lib/riscv/processor.c b/lib/riscv/processor.c
index aa1ac417f1e9..4a520ef414ea 100644
--- a/lib/riscv/processor.c
+++ b/lib/riscv/processor.c
@@ -97,7 +97,6 @@ void thread_info_init(void)
 	unsigned long hartid = csr_read(CSR_SSCRATCH);
 	int cpu = hartid_to_cpu(hartid);
 
-	isa_init(&cpus[cpu]);
 	csr_write(CSR_SSCRATCH, &cpus[cpu]);
 }
 
diff --git a/lib/riscv/setup.c b/lib/riscv/setup.c
index 1dacdf519172..40e481ee3edb 100644
--- a/lib/riscv/setup.c
+++ b/lib/riscv/setup.c
@@ -17,6 +17,7 @@
 #include <on-cpus.h>
 #include <vmalloc.h>
 #include <asm/csr.h>
+#include <asm/isa.h>
 #include <asm/mmu.h>
 #include <asm/page.h>
 #include <asm/processor.h>
@@ -61,10 +62,13 @@ static int cpu_set_acpi(struct acpi_subtable_header *header)
 	cpus[cpu].hartid = intc->hart_id;
 	cpus[cpu].uid = intc->uid;
 
-	if (intc->flags & ACPI_MADT_ENABLED) {
-		if (!sbi_hart_get_status(cpus[cpu].hartid).error)
-			set_cpu_present(cpu, true);
-	}
+	if (!(intc->flags & ACPI_MADT_ENABLED))
+		return 0;
+
+	isa_init(&cpus[cpu]);
+
+	if (!sbi_hart_get_status(cpus[cpu].hartid).error)
+		set_cpu_present(cpu, true);
 
 	return 0;
 }
@@ -78,6 +82,7 @@ static void cpu_set_fdt(int fdtnode __unused, u64 regval, void *info __unused)
 
 	cpus[cpu].cpu = cpu;
 	cpus[cpu].hartid = regval;
+	isa_init(&cpus[cpu]);
 
 	if (!sbi_hart_get_status(cpus[cpu].hartid).error)
 		set_cpu_present(cpu, true);
-- 
2.56.1


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

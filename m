Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7269A606A32C
	for <kvm-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 13:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y84u60ml;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dfPXHKdR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDu/aOxq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=680qP2we0+iPa2Fcwqj1hb6zSFcil5bhN0cQUybewQ0=; b=Y84u60mlP42Fa9Q1P5xqsxrZGO
	gNrXpBDUAPr5CoVR4QizzbZ6/3q/Au08/z8YS42yzLChWDBU43d+30PdbEfMjFaaQHdQv6Rftlopz
	fbWBUqexnM/7lcF8zW7Dc1amD6kbGGy1HNl3dLlfrpGcDwhrLpVdL+W2oMDJXKxSWYqwGUEpGAfPe
	s4W1veYZ/KL/GwtsfpLHKnAPSrlI0Yd+SXNHvDami2X4HJCO/bHfdWaHRMwGgesQoB1nzEwguJQCP
	ZhhTYlWECIHogiD2gDe+jHgpYESX+yGHvsGvAnkYOdXvbVbb32OV33WqolyFIEWAxPWcEXe9wVm0c
	Wo73F9dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTKY-00000000Obr-4BUA;
	Fri, 04 Dec 2026 13:28:07 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTKQ-00000000OVf-036Q
	for kvm-riscv@bombadil.infradead.org;
	Fri, 04 Dec 2026 13:28:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=5YRcCiHcntJw2A59NVwOgM1R76sQcTBZ6b4BoWU+5RM=; b=dfPXHKdRlDliTyEF1Vpf/znd83
	/A7RolfB5qbZ7w0UtvI++0armBlGcXtnG5RV+sK8SkacFoWUTkxl1l96aB7bFJcYW5naLfcw0r0F9
	90HIp+d7zUNSCIEoIJ/c9dg5k4shTNcsRAOFn0DOjxli1jSYwWZNKVn39BA8igh/SzKU+/vP5zMsS
	Di8NDPV35jn/0Uqpb64fnAMxQJp0evwtzZki5y3+zA6S0WbEdOSknbhQbCInkGmH9tDHJumofC5mO
	hbpUaeXiSbQ5dYs041q1sbE6g7STSHUpD/NMPM1lhGZtGMWDucN78w4eZuc1f2IubN2dbo8+Aaa9I
	RyomZw1A==;
Received: from mail-pj2-x00.google.com ([2607:f8b0:4864:39::])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTKN-0000000ERIe-1SHt
	for kvm-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 13:27:56 +0000
Received: by mail-pj2-x00.google.com with SMTP id 98e67ed59e1d1-3b41c8d9767so401625a91.1
        for <kvm-riscv@lists.infradead.org>; Fri, 04 Dec 2026 05:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390873; x=1796995673; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5YRcCiHcntJw2A59NVwOgM1R76sQcTBZ6b4BoWU+5RM=;
        b=gDu/aOxqIkUvCB88CoMpAp6m+3xaFBOfnz6LaENnOfls2bAEej+EhjVILBwBBbO0kq
         2RIugVFrqIHNttEQrLPZTn0tu2tG/xWm0F53UeiGYRyp0C3YJAhNiemmSzhOCMI5s69/
         vFGUH4KCH8SZ6UhRnqMyB+nxRO/i0XNs+wYWM4jtp/oQPgA54LQZH73ZHF+1too35P8C
         VBbBpXpwPfQzvN4c9HlVAif67zadIXlNCkT7QK1mxnDoyYAF+WXdmXlENMQSW/z/mXcb
         2voJSjIL0/8M3q3LQE56T9Zs78gVKyXJ3XFCsMH58JJnGMTR6QVpSItnnrUAuK3INm/N
         Kz3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390873; x=1796995673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5YRcCiHcntJw2A59NVwOgM1R76sQcTBZ6b4BoWU+5RM=;
        b=ECQ9dBZFtpRfMr+rBMWtkNydEeapaLrR7wwtNKD975C0mJf+RzdRHH/WnaDlHnUosT
         1FVAL8l9C8T5vz4GtImMY7SNQI1A97rSs6Nb+tC36d6oFdv+O8Xpu1c5wMUh5wDFPgYE
         BN/Tv3bnpUNB56Iu4DcAnnem7reE3GgC4irufENVzA3yi9SaTAOZC2b+v/KyZyqWUC0c
         9vptUyrZVAoMsZNm66wbi+Day2hWbSb22fbOdJ7/i34z8xUTay5/TcJIGMKQC9PnNVc7
         or6rrCEMkzH3cd2lJI966hdGQyXlWxmg1k9X+tw4HJ+9nX1Vza1/zW5Eq02mAMu+MEJI
         jQrw==
X-Forwarded-Encrypted: i=1; AL+hErHUorIcIc2ldgI8uqrRPahQhearfp+dhVPW3RFZwH9WSO3Owsm9tQ0WUITvS6yUkv4Q/e8WxNSVWYk=@lists.infradead.org
X-Gm-Message-State: AB4q+uE3nkc+yHLv2sHpHL90BeqRiheHiqOy1oFgVxosRcrqSSY1XOcd
	w4SIUl1TXtiVkmzh76egwIY6IhpxSKhr3fyPQnVBC+zTPx1leVhU+GoQ
X-Gm-Gg: AZFdTZcqDHbUa6QtwMoq4iVe+LVOinYeusSK5QBAyML1NVPVT8WPE9sCrMl/ipNtUjV
	Ni76WmGCfkosdbtPYLHi5JxBJuikRSZMDc0+rSFrsUxw+/dFUs0Wz7Nhyee48fmwGpbWB8InC0O
	rVIWKZn4h1cHhBjvNqf8XvT3/QaJ+7lIw0WBGldElTgVVEogbN2TxzHol9hoA3l29jqqaEsPnLi
	v8Tw2m3usoh4hm489mpiMuPhuszxNrNHU/mFjOuonreKxPxiyfApqQ44eltebQHBCxPOZTul89O
	eQTKIq276iP21qN3t5jFx3jb2sNUUyYTvJBBraL7TNo1phI58wqFfhXlZ5VUodNLLFtHWJLWOb9
	KpDOskp0zHVNfWJSBbIrpnuJQMvnF//FSreO1CBbgq3P3UT0ZaO3SxlY7IPer4leyFwDNm9SASm
	SQ69Q6FryP3MqqlBh1Q12dnAD28NfFTWnIU++RHmRALggcshpzrci4Wjk37sruF+uO+dKgeU4Yp
	50pSwq8YQi5saJQ6WJGFbkBzNPirnK0rTNpBquguW4Yf9q0QNExuEELTMadTHuEbyU6jt0r69oS
	/LLE8CKvHldCtCkhA1GjzfewtuRVON7eYQ==
X-Received: by 2002:a17:90b:580b:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b5e0695f7emr1816217a91.44.1796390872969;
        Fri, 04 Dec 2026 05:27:52 -0800 (PST)
Received: from [127.0.1.1] ([2401:c080:1400:1cd5:5400:7ff:fe1a:9a4c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm3991646a91.11.2026.12.04.05.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:27:52 -0800 (PST)
From: "Bingyu.Xian" <shanbeeyoo@gmail.com>
To: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>
Cc: Andrew Jones <andrew.jones@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Shuah Khan <shuah@kernel.org>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	"Bingyu . Xian" <shanbeeyoo@gmail.com>,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] KVM: selftests: riscv: Add G-stage binary stats test
Date: Fri,  4 Dec 2026 21:26:51 +0800
Message-Id: <20261204132651.413976-3-shanbeeyoo@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204132651.413976-1-shanbeeyoo@gmail.com>
References: <20261204132651.413976-1-shanbeeyoo@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_132755_322931_B952FDC4 
X-CRM114-Status: GOOD (  14.23  )
X-Spam-Score: 0.8 (/)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	HK_RANDOM_FROM,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a RISC-V KVM selftest exercising the per-VM G-stage binary stats
counters (pgtable_pages, pages_4k, pages_2m, pages_1g) across initial
VM creation, 4K pre-faulting, dirty-log write-protection, 2M THP eager
splitting when enabled and backed by transparent huge pages, and
memslot removal.

Assisted-by: YuanSheng: deepseek-v4-pro
Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Bingyu.Xian <shanbeeyoo@gmail.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/riscv/gstage_stats_test.c   | 158 ++++++++++++++++++
 2 files changed, 159 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/riscv/gstage_stats_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d76..878384476 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -236,6 +236,7 @@ TEST_GEN_PROGS_s390 += s390/irq_injection
 TEST_GEN_PROGS_riscv = $(TEST_GEN_PROGS_COMMON)
 TEST_GEN_PROGS_riscv += riscv/sbi_pmu_test
 TEST_GEN_PROGS_riscv += riscv/ebreak_test
+TEST_GEN_PROGS_riscv += riscv/gstage_stats_test
 TEST_GEN_PROGS_riscv += access_tracking_perf_test
 TEST_GEN_PROGS_riscv += arch_timer
 TEST_GEN_PROGS_riscv += coalesced_io_test
diff --git a/tools/testing/selftests/kvm/riscv/gstage_stats_test.c b/tools/testing/selftests/kvm/riscv/gstage_stats_test.c
new file mode 100644
index 000000000..1b74edd50
--- /dev/null
+++ b/tools/testing/selftests/kvm/riscv/gstage_stats_test.c
@@ -0,0 +1,158 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * RISC-V KVM G-stage binary stats test.
+ *
+ * Verify that per-VM G-stage page table and leaf mapping statistics
+ * (pgtable_pages, pages_4k, pages_2m, pages_1g) stay accurate across
+ * 4K mapping, write-protection, huge-page splitting, and memslot removal.
+ */
+#include <stdint.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <unistd.h>
+
+#include "kvm_util.h"
+#include "kselftest.h"
+#include "test_util.h"
+
+#define TEST_SLOT		1
+#define TEST_GPA		0x10000000ULL
+#define TEST_NR_4K_PAGES	16
+
+#define TEST_HUGE_SLOT		2
+#define TEST_HUGE_GPA		0x20000000ULL
+#define SZ_2M			(2ULL * 1024 * 1024)
+#define TEST_NR_2M_PAGES	(SZ_2M / 4096)
+
+static void pre_fault_range(struct kvm_vcpu *vcpu, u64 gpa, u64 size)
+{
+	struct kvm_pre_fault_memory range = {
+		.gpa = gpa,
+		.size = size,
+		.flags = 0,
+	};
+
+	while (range.size) {
+		int ret = __vcpu_ioctl(vcpu, KVM_PRE_FAULT_MEMORY, &range);
+
+		TEST_ASSERT(!ret, "KVM_PRE_FAULT_MEMORY failed: %d (gpa=0x%llx, rem=0x%llx)",
+			    ret, (unsigned long long)range.gpa,
+			    (unsigned long long)range.size);
+	}
+}
+
+static void test_4k_lifecycle(void)
+{
+	struct kvm_vm *vm;
+	struct kvm_vcpu *vcpu;
+	u64 pgtable_init, pgtable_mapped;
+	u64 expected_root_pages = 16384 / getpagesize();
+	void *hva;
+
+	vm = vm_create_barebones();
+	vcpu = __vm_vcpu_add(vm, 0);
+
+	pgtable_init = vm_get_stat(vm, pgtable_pages);
+	TEST_ASSERT_EQ(pgtable_init, expected_root_pages);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), 0);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_2m), 0);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_1g), 0);
+
+	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, TEST_GPA,
+				    TEST_SLOT, TEST_NR_4K_PAGES, 0);
+	hva = addr_gpa2hva(vm, TEST_GPA);
+	memset(hva, 0x5a, TEST_NR_4K_PAGES * 4096);
+
+	pre_fault_range(vcpu, TEST_GPA, TEST_NR_4K_PAGES * 4096);
+
+	pgtable_mapped = vm_get_stat(vm, pgtable_pages);
+	TEST_ASSERT(pgtable_mapped > pgtable_init,
+		    "Expected pgtable_pages (%llu) > initial (%llu)",
+		    (unsigned long long)pgtable_mapped,
+		    (unsigned long long)pgtable_init);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), TEST_NR_4K_PAGES);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_2m), 0);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_1g), 0);
+
+	/* Re-faulting and write-protecting must not drift leaf counts. */
+	pre_fault_range(vcpu, TEST_GPA, TEST_NR_4K_PAGES * 4096);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), TEST_NR_4K_PAGES);
+
+	vm_mem_region_set_flags(vm, TEST_SLOT, KVM_MEM_LOG_DIRTY_PAGES);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), TEST_NR_4K_PAGES);
+
+	pre_fault_range(vcpu, TEST_GPA, TEST_NR_4K_PAGES * 4096);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), TEST_NR_4K_PAGES);
+
+	vm_mem_region_delete(vm, TEST_SLOT);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), 0);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_2m), 0);
+	TEST_ASSERT_EQ(vm_get_stat(vm, pages_1g), 0);
+
+	kvm_vm_free(vm);
+	ksft_test_result_pass("4k_mapping_and_unmap\n");
+}
+
+static void test_2m_split_lifecycle(void)
+{
+	struct kvm_vm *vm;
+	struct kvm_vcpu *vcpu;
+	u64 pgtable_before_split, pages_2m_mapped, pages_4k_mapped;
+	void *hva;
+
+	vm = vm_create_barebones();
+	vcpu = __vm_vcpu_add(vm, 0);
+
+	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS_THP, TEST_HUGE_GPA,
+				    TEST_HUGE_SLOT, TEST_NR_2M_PAGES, 0);
+	hva = addr_gpa2hva(vm, TEST_HUGE_GPA);
+	madvise(hva, SZ_2M, MADV_HUGEPAGE);
+	memset(hva, 0xa5, SZ_2M);
+
+	pre_fault_range(vcpu, TEST_HUGE_GPA, SZ_2M);
+
+	pages_2m_mapped = vm_get_stat(vm, pages_2m);
+	pages_4k_mapped = vm_get_stat(vm, pages_4k);
+	pgtable_before_split = vm_get_stat(vm, pgtable_pages);
+
+	if (pages_2m_mapped == 1) {
+		TEST_ASSERT_EQ(pages_4k_mapped, 0);
+
+		if (get_kvm_param_bool("eager_page_split")) {
+			/* Enabling dirty logging eagerly splits the 2M leaf into 512 4K leaves. */
+			vm_mem_region_set_flags(vm, TEST_HUGE_SLOT, KVM_MEM_LOG_DIRTY_PAGES);
+			TEST_ASSERT_EQ(vm_get_stat(vm, pages_2m), 0);
+			TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), TEST_NR_2M_PAGES);
+			TEST_ASSERT_EQ(vm_get_stat(vm, pgtable_pages), pgtable_before_split + 1);
+		}
+
+		vm_mem_region_delete(vm, TEST_HUGE_SLOT);
+		TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), 0);
+		TEST_ASSERT_EQ(vm_get_stat(vm, pages_2m), 0);
+		ksft_test_result_pass("2m_thp_and_dirty_log_split\n");
+	} else {
+		TEST_ASSERT_EQ(pages_2m_mapped, 0);
+		TEST_ASSERT_EQ(pages_4k_mapped, TEST_NR_2M_PAGES);
+
+		vm_mem_region_delete(vm, TEST_HUGE_SLOT);
+		TEST_ASSERT_EQ(vm_get_stat(vm, pages_4k), 0);
+		ksft_test_result_pass("2m_slot_4k_fallback_and_unmap\n");
+	}
+
+	kvm_vm_free(vm);
+}
+
+int main(void)
+{
+	ksft_print_header();
+
+	TEST_REQUIRE(kvm_has_cap(KVM_CAP_BINARY_STATS_FD));
+	TEST_REQUIRE(kvm_has_cap(KVM_CAP_PRE_FAULT_MEMORY));
+
+	ksft_set_plan(2);
+
+	test_4k_lifecycle();
+	test_2m_split_lifecycle();
+
+	ksft_finished();
+}
-- 
2.34.1



-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

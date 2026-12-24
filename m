Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF9A606A31F
	for <kvm-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 09:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WYxgFCOH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bpmf01bw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i1l59c+Dy35scl8UDs180r39glvbt49cZkb7JZTBOFY=; b=WYxgFCOHb43MQqSrjWFed+OC4e
	Lr7BmCebyEa88q/a+CM5l8vVKbOj+++h9iOjZxfI+3M8iz1WzbYPCghN24ids9LGjK/RTd6okHWsN
	+RN4L0KCr0QcKoO6PXxlxpZVjJF2ppLft3I5/nUXenlgLaTpBHqoaHVMwXibzaips3xkcxT2qbmmf
	8Okawl95XCwAmh2BPvFq9QN5Zv7J9ZdU1bP8SxQfSArXb49iimyr4ByoYVFbSg9DHaEraSCqkSNIf
	wRp8BK2xNbRQVZdba+f5v195CrWwXWAScwBSZBaaI9gFzuF2y84JDye43dDtDRxDaAzR0HMeDC7kA
	GxMaEfTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfMI-0000000Eocy-3IzK;
	Thu, 24 Dec 2026 09:43:38 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfME-0000000Eoao-1IUn
	for kvm-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 09:43:36 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f76f7542edso19241345ad.1
        for <kvm-riscv@lists.infradead.org>; Thu, 24 Dec 2026 01:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105413; x=1798710213; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rR1V7mP+Ew4RYcf6pU9S1rVDjwUInKqMRTXp38FoEJA=;
        b=Bpmf01bw5zAVjG87/P4qxly/udJ8nmalR/s80zzOyHH4OKOkUV9FwwwmnErby/XGAU
         81IYqsZfPKen9WIx6RhwtjyoLCTEB2bk4jC3t/PckE3xGZc20hE1F/TDwBzbKSGdwXZC
         e0B9IpLa5RG22yMJOjMxeYwpXBCH9nl1rB14f0X0JkeBj8tK3VLakSq8gMgcy6Y2PN/0
         nPJSwXsmYfW0htbLquzZ/dfc4CKjBefwOCLiN0fIrrfM4YRfl0T7kBC99M9ObXdI/mpg
         DFB699TcQJa4i0F4Un7MEUubBOpGV0CrJVOXI5KXNn77sRlxaSktl+4My/h/wcnYxL3i
         M5Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105413; x=1798710213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rR1V7mP+Ew4RYcf6pU9S1rVDjwUInKqMRTXp38FoEJA=;
        b=y+MXZDPDb72BkRi32eOpoFkTMgntfunQ2eCh8jxVplQ0zeXHc23dulghipVCrq6vp1
         JvsL7RAGqQLn03v63w6od7jCTFIatenNdBS7T/a29L8NqgZhXLD8JOdkwGXo4ait16Av
         fDcH2UunUawSBpomlRZUKdWBV6+v5fLCndXCy+8nL4vW33schav05r9C3zB3eByyRuH1
         XnRQQ98mJ9b4bHQn/fVQAYDIPWB9RXx22GUeDoMnYFIR+lgr0oYD7E9W8r9IHiklOtBX
         kGMUE5IVwTHeW7aEn+obHZGOs4Sb79Xurtly5Xd8t8m53I7sEKItX2UHr7uM8AAqF/8z
         9Jxg==
X-Forwarded-Encrypted: i=1; AL+hErELcoTuHwEgH9Nw5Fh1+7mlHArOEOzsZa8tC2SfWiWcqF2XfADQhkuJXLrb6f3Inz23uGzKs6zmkTY=@lists.infradead.org
X-Gm-Message-State: AB4q+uGRsQ6zzedhL3qgY+peZ/7TCynwWw+rwadBRZY7zMrbjSKrp6Fj
	p6G+s0thtYAL1y0Tw2+/yFa/3pphvJCiWxxwC7pqvf1Q/zeElgyZpEsu
X-Gm-Gg: AZFdTZf0eVSVFhv2K0MhG1oiZ2HbAB1B0ARWYKyKr/LLKOc/TvxZwc8PzVgGs6z0tLz
	tbGK56A3lW/G4K7OrcUJVLnR3v8UpCGvzFV0ck8ermVmVmghSmK7TtqZ3wpUW551ZknldjT1OPE
	p3hnS5P526JSBiE6f24Ko6oTm3F99pXmEz2fTn1Q1h924/7Hq5tTfxK7OMUAHQFw/n+gmSJBz2G
	45iVJC8SBmwwz3h0Q5nLLS+xz4sljSjWWVctQUytQyzmWJc7JaX3k7Z4cislGr7+7EBTji8WTLz
	cwSt6NXHySeC1FdkXzNCMkqQ7T9/59jhSXkKlnMMZ5wRFKGm+J5hTiLWelZituXglitNm6W5D39
	W7LDqjwEN4n+vqrh3TTqJgl5Hn+EBhL5/omawTaRz/ppaQLWDsIPq8d97EloebXEUhqqverTbIt
	BhbKxAPizL3k1uAVe2rRvNMsurPN80mfTAYbr5hOidJEN9UypeCyF65vU1tc/i/j2DQ1egFQPmH
	nYyitygk3qRqtI4h1qFpJxQ/IE+I4/c08c7hif9gMOAiK95X9Cd60eYRaFAR9VM9BbftFbvoPcH
	i33D7SetZxmpwxr6LllAGuqYBvuDuux8mA7xX+FLUdxH9fs1rsSWzZltyxTE7vCNrQUIS37zNYD
	gz4hbehxtBOTcKzHRpcoEIWgxIQAR2Q==
X-Received: by 2002:a17:902:f688:b0:2ef:f37c:723 with SMTP id d9443c01a7336-2f7722f8414mr78741425ad.9.1798105413340;
        Thu, 24 Dec 2026 01:43:33 -0800 (PST)
Received: from a-virtual-machine.localdomain ([218.194.32.161])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm78859135ad.34.2026.12.24.01.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:43:33 -0800 (PST)
From: "Yuhang.chen" <yhchen312@gmail.com>
To: anup@brainfault.org
Cc: atish.patra@linux.dev,
	palmer@dabbelt.com,
	pjw@kernel.org,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	pbonzini@redhat.com,
	shuah@kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhouquan@iscas.ac.cn,
	"Yuhang.chen" <yhchen312@gmail.com>
Subject: [PATCH v3 2/2] RISC-V: KVM: selftests: Add PMU event filter test
Date: Thu, 24 Dec 2026 17:43:11 +0800
Message-Id: <20261224094311.1032167-3-yhchen312@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224094311.1032167-1-yhchen312@gmail.com>
References: <20261224094311.1032167-1-yhchen312@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_014334_805203_359C0A94 
X-CRM114-Status: GOOD (  18.30  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test the RISC-V KVM PMU event filter for hardware, Instructions, RAW,
RAWv2, and firmware event encodings.

Synchronize each test stage into Guest memory. Instructions uses fixed
Counter 2, while RAW and RAWv2 discover a programmable counter through SBI
PMU counter queries. Successful configurations are explicitly started and
stopped with RESET, with each SBI result checked.

Cover equal RAW/RAWv2 indexes with different event_data, ALLOW/DENY
behavior, firmware code ranges, invalid Guest SBI requests and ioctl
arguments, and filter replacement state preservation. Unsupported events
skip only the corresponding runtime case.

Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Yuhang.chen <yhchen312@gmail.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/riscv/pmu_event_filter_test.c         | 588 ++++++++++++++++++
 2 files changed, 589 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/riscv/pmu_event_filter_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d76..84e167247 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -235,6 +235,7 @@ TEST_GEN_PROGS_s390 += s390/irq_injection
 
 TEST_GEN_PROGS_riscv = $(TEST_GEN_PROGS_COMMON)
 TEST_GEN_PROGS_riscv += riscv/sbi_pmu_test
+TEST_GEN_PROGS_riscv += riscv/pmu_event_filter_test
 TEST_GEN_PROGS_riscv += riscv/ebreak_test
 TEST_GEN_PROGS_riscv += access_tracking_perf_test
 TEST_GEN_PROGS_riscv += arch_timer
diff --git a/tools/testing/selftests/kvm/riscv/pmu_event_filter_test.c b/tools/testing/selftests/kvm/riscv/pmu_event_filter_test.c
new file mode 100644
index 000000000..c40dc4f56
--- /dev/null
+++ b/tools/testing/selftests/kvm/riscv/pmu_event_filter_test.c
@@ -0,0 +1,588 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test KVM_SET_PMU_EVENT_FILTER for SBI PMU events on RISC-V.
+ */
+#include <errno.h>
+#include <stdlib.h>
+#include <string.h>
+#include <linux/perf_event.h>
+
+#include "kvm_util.h"
+#include "test_util.h"
+#include "processor.h"
+#include "ucall_common.h"
+#include "sbi.h"
+
+#define EV_CYCLES SBI_PMU_HW_CPU_CYCLES
+#define EV_INSTR SBI_PMU_HW_INSTRUCTIONS
+#define EV_RAW 0x20000
+#define EV_RAWV2 0x30000
+#define MAX_EVENTS 256
+
+static_assert(sizeof(struct kvm_pmu_event) == 16);
+static_assert(offsetof(struct kvm_pmu_event_filter, events) == 16);
+
+enum test_stage {
+	STAGE_CYCLES,
+	STAGE_INSTRUCTIONS,
+	STAGE_RAW_A,
+	STAGE_RAW_B,
+	STAGE_RAWV2_A,
+	STAGE_RAWV2_B,
+	STAGE_BAD_ZERO,
+	STAGE_BAD_RAW_CODE,
+	STAGE_BAD_RAWV2_CODE,
+	STAGE_BAD_INDEX_HIGH,
+	STAGE_BAD_HW_DATA,
+	STAGE_BAD_CACHE_DATA,
+	STAGE_BAD_CACHE_ID,
+	STAGE_BAD_CACHE_OP,
+	STAGE_BAD_FW_DATA,
+	STAGE_BAD_FW_RESERVED,
+	STAGE_BAD_FW_RESERVED_LAST,
+	STAGE_FW_IMPL_UNSUPPORTED,
+	STAGE_FW_IMPL_LAST_UNSUPPORTED,
+	STAGE_FW_PLATFORM_UNSUPPORTED,
+	STAGE_FW_STANDARD,
+	STAGE_BAD_FW_IMPL_DATA,
+	STAGE_BAD_FW_IMPL_LAST_DATA,
+	STAGE_BAD_FW_PLATFORM_DATA,
+	STAGE_BAD_RAW_DATA,
+	STAGE_BAD_RAWV2_DATA,
+};
+
+static unsigned int guest_stage;
+
+static int guest_find_programmable_counter(void)
+{
+	struct sbiret ret;
+	union sbi_pmu_ctr_info info;
+	unsigned long count, i;
+
+	ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_NUM_COUNTERS,
+			0, 0, 0, 0, 0, 0);
+	GUEST_ASSERT_EQ(ret.error, SBI_SUCCESS);
+	count = ret.value;
+
+	for (i = 3; i < count; i++) {
+		ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_GET_INFO,
+				i, 0, 0, 0, 0, 0);
+		if (ret.error || ret.value == -1)
+			continue;
+		info.value = ret.value;
+		if (info.type == SBI_PMU_CTR_TYPE_HW)
+			return i;
+	}
+
+	return -1;
+}
+
+static int guest_find_firmware_counter(void)
+{
+	struct sbiret ret;
+	union sbi_pmu_ctr_info info;
+	unsigned long count, i;
+
+	ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_NUM_COUNTERS,
+			0, 0, 0, 0, 0, 0);
+	if (ret.error)
+		return -1;
+	count = ret.value;
+	for (i = 0; i < count; i++) {
+		ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_GET_INFO,
+				i, 0, 0, 0, 0, 0);
+		if (ret.error)
+			continue;
+		info.value = ret.value;
+		if (info.type == SBI_PMU_CTR_TYPE_FW)
+			return i;
+	}
+	return -1;
+}
+
+static void guest_code(void)
+{
+	for (;;) {
+		struct sbiret ret, start, stop;
+		unsigned long event_idx = EV_CYCLES;
+		unsigned long event_data = 0;
+		unsigned long ctr_base = 0, ctr_mask = 1, flags = 0;
+		int programmable_ctr;
+
+		switch (READ_ONCE(guest_stage)) {
+		case STAGE_INSTRUCTIONS:
+			event_idx = EV_INSTR;
+			ctr_base = 2;
+			ctr_mask = 1;
+			break;
+		case STAGE_FW_STANDARD:
+			event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) |
+				SBI_PMU_FW_MISALIGNED_LOAD;
+			programmable_ctr = guest_find_firmware_counter();
+			if (programmable_ctr < 0) {
+				GUEST_SYNC1(SBI_ERR_NOT_SUPPORTED);
+				continue;
+			}
+			ctr_base = programmable_ctr;
+			ctr_mask = 1;
+			break;
+		case STAGE_RAW_A:
+			event_idx = EV_RAW;
+			event_data = 1;
+			goto raw_event;
+		case STAGE_RAW_B:
+			event_idx = EV_RAW;
+			event_data = 2;
+			goto raw_event;
+		case STAGE_RAWV2_A:
+			event_idx = EV_RAWV2;
+			event_data = 1;
+			goto raw_event;
+		case STAGE_RAWV2_B:
+			event_idx = EV_RAWV2;
+			event_data = 2;
+raw_event:
+			programmable_ctr = guest_find_programmable_counter();
+			if (programmable_ctr < 0) {
+				GUEST_SYNC1(SBI_ERR_NOT_SUPPORTED);
+				continue;
+			}
+			ctr_base = programmable_ctr;
+			ctr_mask = 1;
+			break;
+		case STAGE_BAD_ZERO:
+			event_idx = 0;
+			break;
+		case STAGE_BAD_RAW_CODE:
+			event_idx = EV_RAW | 1;
+			event_data = 2;
+			break;
+		case STAGE_BAD_RAWV2_CODE:
+			event_idx = EV_RAWV2 | 1;
+			event_data = 2;
+			break;
+		case STAGE_BAD_INDEX_HIGH:
+			event_idx = EV_CYCLES | BIT(20);
+			break;
+		case STAGE_BAD_HW_DATA:
+			event_data = 1;
+			break;
+		case STAGE_BAD_CACHE_DATA:
+			event_idx = SBI_PMU_EVENT_TYPE_CACHE << 16;
+			event_data = 1;
+			break;
+		case STAGE_BAD_CACHE_ID:
+			event_idx = (SBI_PMU_EVENT_TYPE_CACHE << 16) |
+				(PERF_COUNT_HW_CACHE_MAX << 3);
+			break;
+		case STAGE_BAD_CACHE_OP:
+			event_idx = (SBI_PMU_EVENT_TYPE_CACHE << 16) |
+				(PERF_COUNT_HW_CACHE_OP_MAX << 1);
+			break;
+		case STAGE_BAD_FW_DATA:
+			event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) |
+				SBI_PMU_FW_MISALIGNED_LOAD;
+			event_data = 1;
+			break;
+		case STAGE_BAD_FW_RESERVED:
+			event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 22;
+			break;
+		case STAGE_BAD_FW_RESERVED_LAST:
+			event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 255;
+			break;
+		case STAGE_FW_IMPL_UNSUPPORTED:
+			event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 256;
+			break;
+		case STAGE_FW_IMPL_LAST_UNSUPPORTED:
+			event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 65534;
+			break;
+		case STAGE_FW_PLATFORM_UNSUPPORTED:
+			event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 65535;
+			event_data = 1;
+			break;
+		case STAGE_BAD_FW_IMPL_DATA:
+			event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 256;
+			event_data = 1;
+			break;
+		case STAGE_BAD_FW_IMPL_LAST_DATA:
+			event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 65534;
+			event_data = 1;
+			break;
+		case STAGE_BAD_FW_PLATFORM_DATA:
+			event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 65535;
+			event_data = 1ULL << 62;
+			break;
+		case STAGE_BAD_RAW_DATA:
+			event_idx = EV_RAW;
+			event_data = 1ULL << 48;
+			break;
+		case STAGE_BAD_RAWV2_DATA:
+			event_idx = EV_RAWV2;
+			event_data = 1ULL << 56;
+			break;
+		default:
+			break;
+		}
+
+		ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_CFG_MATCH,
+				ctr_base, ctr_mask, flags, event_idx,
+				event_data, 0);
+		if (ret.error) {
+			GUEST_SYNC1(ret.error);
+			continue;
+		}
+
+		start = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START,
+				  ret.value, 1, 0, 0, 0, 0);
+		GUEST_ASSERT_EQ(start.error, SBI_SUCCESS);
+		stop = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_STOP,
+				 ret.value, 1, SBI_PMU_STOP_FLAG_RESET,
+				 0, 0, 0);
+		GUEST_ASSERT_EQ(stop.error, SBI_SUCCESS);
+		GUEST_SYNC1(SBI_SUCCESS);
+	}
+}
+
+static struct kvm_pmu_event_filter *
+build_filter(__u32 action, const struct kvm_pmu_event *events, __u32 nevents)
+{
+	struct kvm_pmu_event_filter *filter;
+	size_t size = sizeof(*filter) + (size_t)nevents * sizeof(*events);
+
+	filter = calloc(1, size);
+	TEST_ASSERT(filter, "calloc(pmu_event_filter)");
+	filter->action = action;
+	filter->nevents = nevents;
+	if (nevents && events)
+		memcpy(filter->events, events, nevents * sizeof(*events));
+	return filter;
+}
+
+static int try_set_filter(struct kvm_vm *vm, __u32 action,
+			  const struct kvm_pmu_event *events, __u32 nevents)
+{
+	struct kvm_pmu_event_filter *filter = build_filter(action, events, nevents);
+	int ret;
+
+	errno = 0;
+	ret = __vm_ioctl(vm, KVM_SET_PMU_EVENT_FILTER, filter);
+
+	free(filter);
+	return ret;
+}
+
+static void set_filter(struct kvm_vm *vm, __u32 action,
+		       const struct kvm_pmu_event *events, __u32 nevents)
+{
+	int ret;
+
+	errno = 0;
+	ret = try_set_filter(vm, action, events, nevents);
+	TEST_ASSERT_EQ(ret, 0);
+}
+
+static long run_stage(struct kvm_vm *vm, struct kvm_vcpu *vcpu,
+		      enum test_stage stage)
+{
+	struct ucall uc;
+
+	write_guest_global(vm, guest_stage, stage);
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_SYNC);
+	return (long)uc.args[0];
+}
+
+static void test_filter_case(struct kvm_vm *vm, struct kvm_vcpu *vcpu,
+			     enum test_stage stage, __u32 action,
+			     const struct kvm_pmu_event *events, __u32 nevents,
+			     long expected, const char *name)
+{
+	long actual;
+
+	set_filter(vm, action, events, nevents);
+	actual = run_stage(vm, vcpu, stage);
+	TEST_ASSERT_EQ(actual, expected);
+	pr_info("%s: result=%ld\n", name, actual);
+}
+
+static void test_invalid_guest_events(struct kvm_vm *vm, struct kvm_vcpu *vcpu)
+{
+	static const enum test_stage invalid_stages[] = {
+		STAGE_BAD_ZERO,
+		STAGE_BAD_RAW_CODE,
+		STAGE_BAD_RAWV2_CODE,
+		STAGE_BAD_INDEX_HIGH,
+		STAGE_BAD_HW_DATA,
+		STAGE_BAD_CACHE_DATA,
+		STAGE_BAD_CACHE_ID,
+		STAGE_BAD_CACHE_OP,
+		STAGE_BAD_FW_DATA,
+		STAGE_BAD_FW_RESERVED,
+		STAGE_BAD_FW_RESERVED_LAST,
+		STAGE_BAD_FW_IMPL_DATA,
+		STAGE_BAD_FW_IMPL_LAST_DATA,
+		STAGE_BAD_FW_PLATFORM_DATA,
+		STAGE_BAD_RAW_DATA,
+		STAGE_BAD_RAWV2_DATA,
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(invalid_stages); i++)
+		TEST_ASSERT_EQ(run_stage(vm, vcpu, invalid_stages[i]),
+			       SBI_ERR_INVALID_PARAM);
+	pr_info("invalid guest event_idx/event_data requests rejected\n");
+}
+
+static void test_invalid_filters(struct kvm_vm *vm, struct kvm_vcpu *vcpu)
+{
+	const struct kvm_pmu_event cycles = { .event_idx = EV_CYCLES };
+	struct kvm_pmu_event invalid = { 0 };
+	struct kvm_pmu_event_filter *filter;
+	static const struct kvm_pmu_event invalid_events[] = {
+		{ .event_idx = 0 },
+		{ .event_idx = EV_RAW | 1 },
+		{ .event_idx = EV_RAWV2 | 1 },
+		{ .event_idx = EV_CYCLES | BIT(20) },
+		{ .event_idx = EV_RAW, .event_data = 1ULL << 48 },
+		{ .event_idx = EV_RAWV2, .event_data = 1ULL << 56 },
+		{ .event_idx = EV_CYCLES, .event_data = 1 },
+		{ .event_idx = (SBI_PMU_EVENT_TYPE_CACHE << 16), .event_data = 1 },
+		{ .event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) |
+			SBI_PMU_FW_MISALIGNED_LOAD, .event_data = 1 },
+		{ .event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 22 },
+		{ .event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 255 },
+		{ .event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 256,
+			.event_data = 1 },
+		{ .event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 65534,
+			.event_data = 1 },
+		{ .event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 65535,
+			.event_data = 1ULL << 62 },
+		{ .event_idx = (SBI_PMU_EVENT_TYPE_CACHE << 16) |
+			(PERF_COUNT_HW_CACHE_MAX << 3) },
+		{ .event_idx = (SBI_PMU_EVENT_TYPE_CACHE << 16) |
+			(PERF_COUNT_HW_CACHE_OP_MAX << 1) },
+	};
+	unsigned int i;
+	int ret;
+
+	set_filter(vm, KVM_PMU_EVENT_ACTION_DENY, &cycles, 1);
+
+	ret = try_set_filter(vm, 2, &cycles, 1);
+	TEST_ASSERT(ret < 0 && errno == EINVAL, "invalid action accepted");
+
+	filter = build_filter(KVM_PMU_EVENT_ACTION_ALLOW, &cycles, 1);
+	filter->pad[0] = 1;
+	errno = 0;
+	ret = __vm_ioctl(vm, KVM_SET_PMU_EVENT_FILTER, filter);
+	free(filter);
+	TEST_ASSERT(ret < 0 && errno == EINVAL, "filter padding accepted");
+	filter = build_filter(KVM_PMU_EVENT_ACTION_ALLOW, &cycles, 1);
+	filter->pad[1] = 1;
+	errno = 0;
+	ret = __vm_ioctl(vm, KVM_SET_PMU_EVENT_FILTER, filter);
+	free(filter);
+	TEST_ASSERT(ret < 0 && errno == EINVAL, "filter pad[1] accepted");
+
+	invalid = cycles;
+	invalid.pad = 1;
+	ret = try_set_filter(vm, KVM_PMU_EVENT_ACTION_ALLOW, &invalid, 1);
+	TEST_ASSERT(ret < 0 && errno == EINVAL, "event padding accepted");
+
+	for (i = 0; i < ARRAY_SIZE(invalid_events); i++) {
+		errno = 0;
+		ret = try_set_filter(vm, KVM_PMU_EVENT_ACTION_ALLOW,
+				     &invalid_events[i], 1);
+		TEST_ASSERT(ret < 0 && errno == EINVAL,
+			    "invalid event %u accepted, ret=%d errno=%d",
+			    i, ret, errno);
+		TEST_ASSERT_EQ(run_stage(vm, vcpu, STAGE_CYCLES),
+			       SBI_ERR_NOT_SUPPORTED);
+	}
+
+	errno = 0;
+	ret = __vm_ioctl(vm, KVM_SET_PMU_EVENT_FILTER,
+			 (struct kvm_pmu_event_filter *)-1UL);
+	TEST_ASSERT(ret < 0 && errno == EFAULT, "invalid user pointer accepted");
+
+	errno = 0;
+	ret = try_set_filter(vm, KVM_PMU_EVENT_ACTION_DENY, NULL, MAX_EVENTS + 1);
+	TEST_ASSERT(ret < 0 && errno == E2BIG, "oversized filter accepted");
+
+	/* Rejected replacements leave the previously installed DENY active. */
+	TEST_ASSERT_EQ(run_stage(vm, vcpu, STAGE_CYCLES), SBI_ERR_NOT_SUPPORTED);
+	pr_info("invalid ioctl filters rejected and previous filter retained\n");
+}
+
+static void test_instructions(struct kvm_vm *vm, struct kvm_vcpu *vcpu,
+			      const struct kvm_pmu_event *instructions)
+{
+	long probe;
+
+	set_filter(vm, KVM_PMU_EVENT_ACTION_DENY, NULL, 0);
+	probe = run_stage(vm, vcpu, STAGE_INSTRUCTIONS);
+	if (probe) {
+		pr_info("Instructions probe failed (%ld), SKIP positive case\n",
+			probe);
+		test_filter_case(vm, vcpu, STAGE_CYCLES,
+				 KVM_PMU_EVENT_ACTION_ALLOW, instructions, 1,
+				 SBI_ERR_NOT_SUPPORTED,
+				 "ALLOW instructions rejects cycles");
+		return;
+	}
+
+	test_filter_case(vm, vcpu, STAGE_INSTRUCTIONS,
+			 KVM_PMU_EVENT_ACTION_ALLOW, instructions, 1,
+			 SBI_SUCCESS, "ALLOW instructions");
+	test_filter_case(vm, vcpu, STAGE_CYCLES,
+			 KVM_PMU_EVENT_ACTION_ALLOW, instructions, 1,
+			 SBI_ERR_NOT_SUPPORTED, "ALLOW instructions rejects cycles");
+	test_filter_case(vm, vcpu, STAGE_INSTRUCTIONS,
+			 KVM_PMU_EVENT_ACTION_DENY, instructions, 1,
+			 SBI_ERR_NOT_SUPPORTED, "DENY instructions");
+	test_filter_case(vm, vcpu, STAGE_CYCLES,
+			 KVM_PMU_EVENT_ACTION_DENY, instructions, 1,
+			 SBI_SUCCESS, "DENY instructions permits cycles");
+}
+
+static void test_firmware_events(struct kvm_vm *vm, struct kvm_vcpu *vcpu)
+{
+	const struct kvm_pmu_event impl = {
+		.event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 256,
+	};
+	const struct kvm_pmu_event impl_last = {
+		.event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 65534,
+	};
+	const struct kvm_pmu_event platform = {
+		.event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 65535,
+		.event_data = 1,
+	};
+	const struct kvm_pmu_event standard = {
+		.event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) |
+			SBI_PMU_FW_MISALIGNED_LOAD,
+	};
+	const struct kvm_pmu_event valid_firmware[] = {
+		{ .event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 256 },
+		{ .event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 65534 },
+		{ .event_idx = (SBI_PMU_EVENT_TYPE_FW << 16) | 65535,
+		  .event_data = 1 },
+	};
+	long result;
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < ARRAY_SIZE(valid_firmware); i++) {
+		errno = 0;
+		ret = try_set_filter(vm, KVM_PMU_EVENT_ACTION_ALLOW,
+				     &valid_firmware[i], 1);
+		TEST_ASSERT_EQ(ret, 0);
+	}
+
+	set_filter(vm, KVM_PMU_EVENT_ACTION_DENY, NULL, 0);
+	TEST_ASSERT_EQ(run_stage(vm, vcpu, STAGE_BAD_FW_RESERVED),
+		       SBI_ERR_INVALID_PARAM);
+	TEST_ASSERT_EQ(run_stage(vm, vcpu, STAGE_BAD_FW_RESERVED_LAST),
+		       SBI_ERR_INVALID_PARAM);
+	TEST_ASSERT_EQ(run_stage(vm, vcpu, STAGE_BAD_FW_IMPL_DATA),
+		       SBI_ERR_INVALID_PARAM);
+	TEST_ASSERT_EQ(run_stage(vm, vcpu, STAGE_BAD_FW_IMPL_LAST_DATA),
+		       SBI_ERR_INVALID_PARAM);
+	TEST_ASSERT_EQ(run_stage(vm, vcpu, STAGE_BAD_FW_PLATFORM_DATA),
+		       SBI_ERR_INVALID_PARAM);
+
+	set_filter(vm, KVM_PMU_EVENT_ACTION_ALLOW, &impl, 1);
+	result = run_stage(vm, vcpu, STAGE_FW_IMPL_UNSUPPORTED);
+	TEST_ASSERT_EQ(result, SBI_ERR_NOT_SUPPORTED);
+	set_filter(vm, KVM_PMU_EVENT_ACTION_ALLOW, &impl_last, 1);
+	result = run_stage(vm, vcpu, STAGE_FW_IMPL_LAST_UNSUPPORTED);
+	TEST_ASSERT_EQ(result, SBI_ERR_NOT_SUPPORTED);
+	set_filter(vm, KVM_PMU_EVENT_ACTION_ALLOW, &platform, 1);
+	result = run_stage(vm, vcpu, STAGE_FW_PLATFORM_UNSUPPORTED);
+	TEST_ASSERT_EQ(result, SBI_ERR_NOT_SUPPORTED);
+
+	set_filter(vm, KVM_PMU_EVENT_ACTION_ALLOW, &standard, 1);
+	result = run_stage(vm, vcpu, STAGE_FW_STANDARD);
+	if (!result) {
+		test_filter_case(vm, vcpu, STAGE_FW_STANDARD,
+				 KVM_PMU_EVENT_ACTION_DENY, &standard, 1,
+				 SBI_ERR_NOT_SUPPORTED, "DENY standard firmware event");
+		pr_info("standard firmware event ALLOW/DENY executed\n");
+	} else {
+		pr_info("standard firmware runtime returned %ld, SKIP\n", result);
+	}
+	pr_info("Firmware encoding boundaries and unsupported Guest requests tested\n");
+}
+
+static void test_raw_events(struct kvm_vm *vm, struct kvm_vcpu *vcpu,
+			    bool rawv2)
+{
+	struct kvm_pmu_event event_a = {
+		.event_idx = rawv2 ? EV_RAWV2 : EV_RAW,
+		.event_data = 1,
+	};
+	struct kvm_pmu_event event_b = {
+		.event_idx = rawv2 ? EV_RAWV2 : EV_RAW,
+		.event_data = 2,
+	};
+	enum test_stage stage_b = rawv2 ? STAGE_RAWV2_B : STAGE_RAW_B;
+	const char *kind = rawv2 ? "RAWv2" : "RAW";
+	long probe;
+
+	set_filter(vm, KVM_PMU_EVENT_ACTION_DENY, NULL, 0);
+	probe = run_stage(vm, vcpu, stage_b);
+	if (probe) {
+		pr_info("%s event_data=2 probe returned SBI error %ld, SKIP\n",
+			kind, probe);
+		return;
+	}
+
+	test_filter_case(vm, vcpu, stage_b, KVM_PMU_EVENT_ACTION_ALLOW,
+			 &event_a, 1, SBI_ERR_NOT_SUPPORTED,
+			 rawv2 ? "RAWv2 ALLOW A denies B" : "RAW ALLOW A denies B");
+	test_filter_case(vm, vcpu, stage_b, KVM_PMU_EVENT_ACTION_DENY,
+			 &event_a, 1, SBI_SUCCESS,
+			 rawv2 ? "RAWv2 DENY A allows B" : "RAW DENY A allows B");
+	test_filter_case(vm, vcpu, stage_b, KVM_PMU_EVENT_ACTION_ALLOW,
+			 &event_b, 1, SBI_SUCCESS,
+			 rawv2 ? "RAWv2 ALLOW B" : "RAW ALLOW B");
+	test_filter_case(vm, vcpu, stage_b, KVM_PMU_EVENT_ACTION_DENY,
+			 &event_b, 1, SBI_ERR_NOT_SUPPORTED,
+			 rawv2 ? "RAWv2 DENY B" : "RAW DENY B");
+	pr_info("%s event_data distinction executed using event_data 1 and 2\n", kind);
+}
+
+int main(void)
+{
+	const struct kvm_pmu_event cycles = { .event_idx = EV_CYCLES };
+	const struct kvm_pmu_event instructions = { .event_idx = EV_INSTR };
+	struct kvm_vm *vm;
+	struct kvm_vcpu *vcpu;
+
+	TEST_REQUIRE(kvm_has_cap(KVM_CAP_PMU_EVENT_FILTER));
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+
+	if (run_stage(vm, vcpu, STAGE_CYCLES)) {
+		pr_info("baseline cycle event unavailable, SKIP PMU runtime cases\n");
+		test_invalid_filters(vm, vcpu);
+		kvm_vm_free(vm);
+		exit(KSFT_SKIP);
+	}
+
+	test_filter_case(vm, vcpu, STAGE_CYCLES, KVM_PMU_EVENT_ACTION_DENY,
+			 &cycles, 1, SBI_ERR_NOT_SUPPORTED, "DENY cycles");
+	test_filter_case(vm, vcpu, STAGE_CYCLES, KVM_PMU_EVENT_ACTION_ALLOW,
+			 &cycles, 1, SBI_SUCCESS, "ALLOW cycles");
+	test_instructions(vm, vcpu, &instructions);
+	test_firmware_events(vm, vcpu);
+	test_filter_case(vm, vcpu, STAGE_CYCLES, KVM_PMU_EVENT_ACTION_ALLOW,
+			 NULL, 0, SBI_ERR_NOT_SUPPORTED, "empty ALLOW");
+	test_filter_case(vm, vcpu, STAGE_CYCLES, KVM_PMU_EVENT_ACTION_DENY,
+			 NULL, 0, SBI_SUCCESS, "empty DENY clears restriction");
+
+	test_raw_events(vm, vcpu, false);
+	test_raw_events(vm, vcpu, true);
+	test_invalid_filters(vm, vcpu);
+	test_invalid_guest_events(vm, vcpu);
+
+	kvm_vm_free(vm);
+	return 0;
+}

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D62A606A6B7
	for <kvm-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 14:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zjRdBc7X;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rhIcJvLu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=miqyUkCGdOmgPoP0xjWo2YXdcZGeOhrGs5TxrT+gBvY=; b=zjRdBc7XZZjb81QKOkk81if/PZ
	7C0SpqogR9p5xrI7JvLbjik31HkQDa+gIrNVgPXvErPeDSrBNnNsTC96Y9GG4OSYosRu3stQ96Oc/
	f2rpUKnDxsJSa55O6HSZc/cqRQnhtgkq5Ry/aoks+hiyVJq4Tb7GeQquKWUIZtDIJmcgJJJgySsMq
	ry8bhK8nZqeaEjKI5iiHrHsVhnoW3zIRp7VeDgKPW1LWOodVoXZpcJg9bPsHsYjcnj6/QinmDUYaj
	+rF1yAiaCIRIR0fOL3r58CrkBgVmPHNJ/TRr/1LlVjOCa6UmTpMLQOpjpYjocNfjil3Ar6XFGQAt/
	85MmhlfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIBr-00000006Me8-0Ace;
	Sun, 20 Dec 2026 14:47:11 +0000
Received: from out30-101.freemail.mail.aliyun.com ([115.124.30.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIBm-00000006MaE-3GCC;
	Sun, 20 Dec 2026 14:47:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797778024; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=peALDDhIQ+YvZ2pcT1p14Sir/CvNJ4W60w6YFn0tZ4g=;
	b=rhIcJvLuWIh9WGanZM1H4fTMrY/t0C3icNkzOwxQ4JSEVihkitewk9G6XshVYHRXQ5BTuPJvM3f5A4EMXcpHldk+pcPuelFMhsTM0VSbnWDi/3gI6q8AmeSPyKDmBciZMz915RhcAKmf84+PT2IqV3kIGV++ab+17kQcio6OXZU=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R971e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XHiyi7z_1797778022;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XHiyi7z_1797778022 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 22:47:03 +0800
From: fangyu.yu@linux.alibaba.com
To: anup@brainfault.org,
	atish.patra@linux.dev,
	andrew.jones@linux.dev,
	pbonzini@redhat.com,
	seanjc@google.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 5/7] RISC-V: KVM: Support migration of raw SBI PMU events
Date: Sun, 20 Dec 2026 22:46:32 +0800
Message-Id: <20261220144634.46306-6-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
References: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_064707_020668_062B6549 
X-CRM114-Status: GOOD (  10.55  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fangyu Yu <fangyu.yu@linux.alibaba.com>

A guest can stop a raw counter and restart it after migration without
configuring the event again. Rejecting all raw bindings prevents this
even when the two hosts have compatible PMUs.

Use the existing counter record for both SBI raw event types. Export
the selector passed to perf and reject nonzero event codes, reserved
selector bits and fixed counter slots on import. Leave the decision
about raw event compatibility to userspace, since identical counter
layouts can have different event semantics.

Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
---
 Documentation/virt/kvm/api.rst | 17 ++++++++++++++---
 arch/riscv/kvm/vcpu_pmu.c      | 18 +++++++++++++++++-
 2 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
index 844757d761fb..e0efbb1a8e21 100644
--- a/Documentation/virt/kvm/api.rst
+++ b/Documentation/virt/kvm/api.rst
@@ -2964,9 +2964,20 @@ To save PMU state, keep the source vCPU stopped while reading GLOBAL and
 each COUNTER selected by ``counter_mask``. Save and restore the pending PMU
 interrupt through the ``sip`` CSR independently of ``counter_overflow``.
 
-Only standard hardware and cache events can be migrated. Reading GLOBAL
-fails with EOPNOTSUPP if a raw or firmware event remains bound, even
-when the counter is stopped. The guest must release the binding first.
+Standard hardware, cache and raw events can be migrated. Reading GLOBAL
+fails with EOPNOTSUPP if a firmware event remains bound, even when the
+counter is stopped. The guest must release the binding first.
+
+Raw events require a programmable counter and a zero event code.
+KVM_GET_ONE_REG returns the effective selector in bits 47:0 of
+``event_data`` for SBI event type 2 and bits 55:0 for type 3.
+KVM_SET_ONE_REG rejects selectors with bits set outside these ranges.
+
+Raw selectors are implementation-defined. For each raw binding, including
+stopped counters, userspace must ensure that all harts on which the vCPU
+may run interpret the selector and filters consistently and support the
+required counting and overflow behaviour. Matching counter layouts alone
+cannot guarantee compatibility.
 
 Restore PMU state before the destination vCPU first runs. Subsequent
 KVM_SET_ONE_REG writes to these registers fail with EBUSY. If the guest
diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index 7091493f8ba7..f0fe2c7cb85f 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -385,6 +385,18 @@ static long kvm_pmu_create_perf_event(struct kvm_pmc *pmc, unsigned long flags,
 	return 0;
 }
 
+/* Export only the selector bits passed to perf for raw events. */
+static u64 pmu_event_data(u64 event, u64 data)
+{
+	switch (get_event_type(event)) {
+	case SBI_PMU_EVENT_TYPE_RAW:
+	case SBI_PMU_EVENT_TYPE_RAW_V2:
+		return kvm_pmu_get_perf_event_config(event, data);
+	default:
+		return data;
+	}
+}
+
 static bool pmu_migratable_event(unsigned int idx, u64 event)
 {
 	int fixed;
@@ -402,6 +414,9 @@ static bool pmu_migratable_event(unsigned int idx, u64 event)
 		    kvm_pmu_get_perf_event_config(event, 0) == U64_MAX)
 			return false;
 		break;
+	case SBI_PMU_EVENT_TYPE_RAW:
+	case SBI_PMU_EVENT_TYPE_RAW_V2:
+		return idx >= 3 && !get_event_code(event);
 	default:
 		return false;
 	}
@@ -440,7 +455,7 @@ static int pmu_get_event(struct kvm_pmu *pmu, unsigned long idx,
 		return -EOPNOTSUPP;
 
 	event->event_idx = pmc->event_idx;
-	event->event_data = pmc->event_data;
+	event->event_data = pmu_event_data(pmc->event_idx, pmc->event_data);
 	event->flags = pmc->filters;
 	event->value += perf_event_read_value(pmc->perf_event, &enabled, &running);
 	return 0;
@@ -505,6 +520,7 @@ static int pmu_stage_event(struct kvm_pmu *pmu, unsigned long idx,
 		if (event->event_data || event->flags)
 			return -EINVAL;
 	} else if (!pmu_migratable_event(idx, event->event_idx) ||
+		   pmu_event_data(event->event_idx, event->event_data) != event->event_data ||
 		   (event->flags & ~PMU_FILTER_FLAGS)) {
 		return -EINVAL;
 	}
-- 
2.50.1


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

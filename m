Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887E1606A32F
	for <kvm-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 14:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JKMcg8yj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=o/uZsFLP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dHgI6GYnXiQ9kWXfFuIkUqs1QUVQhHfn58ulob0OJMs=; b=JKMcg8yjNUiswo2or9TrXT9Mud
	vHYS0XROpbxcObrO70mRmW451yqQGEqQAxS7mum2yokDJHaI8Dlgz38frvS6FlV2rQozu+NvsVkVK
	QN68q3TTiLygGm3pM8kiSzdzqItO6/zaPyL+pMte8+dmSTMlyanq6fTKDAp9XdGbQU/ovHKfIGpJD
	dZG9M9gdx9Hb9aQDXmQKWVVSZYEy1BCB/oy9kU8TU1hRODXz/K8rgOPnETIFVTAwJ1nML2fTHZn1/
	zUmXNZwz3kwpx5eHbfv6FZ1jdnGGG4mVWJQrd5o0L7KaLktpJnEUn+zL9Ru3LERuUfPxTYtYrkgsn
	n3OuevMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIBu-00000006MgL-0y3f;
	Sun, 20 Dec 2026 14:47:14 +0000
Received: from out30-113.freemail.mail.aliyun.com ([115.124.30.113])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIBn-00000006MZt-01lh;
	Sun, 20 Dec 2026 14:47:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797778020; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=ytvZ4FQ7lIZT4vuj7K2W2P5INxcIxwao/2qMpwSNKyM=;
	b=o/uZsFLP9rCC6xbU31EUxByFBoOfDSC4It2aB/zALSspRBl79iYUTfib67S+k7XhstYW26d2fErOsemo3khJJ6McmkfIwnGqkzTKfPMt/ErVG52vussCJsYFP59rEUJpBctGo9MucgDrlvMt/8vfsRxL5GUFAudgOt8ux7dIDxU=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XHiyi6r_1797778017;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XHiyi6r_1797778017 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 22:46:58 +0800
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
Subject: [RFC PATCH 2/7] RISC-V: KVM: Separate PMU event allocation from installation
Date: Sun, 20 Dec 2026 22:46:29 +0800
Message-Id: <20261220144634.46306-3-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
References: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_064707_245666_DAB06986 
X-CRM114-Status: GOOD (  14.33  )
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

The SBI configuration path releases the old perf event before
creating its replacement. Reusing that path during vCPU restore
would leave the PMU partially updated if an allocation failed.

Factor out allocation of a disabled perf event so KVM can create all
replacement events before changing any binding. Compute the sample
period from the supplied counter value and retain the SBI event data
and privilege filters needed to recreate each binding.

Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
---
 arch/riscv/include/asm/kvm_vcpu_pmu.h |  2 +
 arch/riscv/kvm/vcpu_pmu.c             | 70 +++++++++++++--------------
 2 files changed, 37 insertions(+), 35 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_vcpu_pmu.h b/arch/riscv/include/asm/kvm_vcpu_pmu.h
index 9a930afc8f57..cba02ced2e9f 100644
--- a/arch/riscv/include/asm/kvm_vcpu_pmu.h
+++ b/arch/riscv/include/asm/kvm_vcpu_pmu.h
@@ -37,6 +37,8 @@ struct kvm_pmc {
 	bool started;
 	/* Monitoring event ID */
 	unsigned long event_idx;
+	u64 event_data;
+	unsigned long filters;
 	struct kvm_vcpu *vcpu;
 };
 
diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index 704a67aa5875..174fd062c06b 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -38,15 +38,15 @@ static enum perf_hw_id hw_event_perf_map[SBI_PMU_HW_GENERAL_MAX] = {
 	[SBI_PMU_HW_REF_CPU_CYCLES] = PERF_COUNT_HW_REF_CPU_CYCLES,
 };
 
-static u64 kvm_pmu_get_sample_period(struct kvm_pmc *pmc)
+static u64 kvm_pmu_get_sample_period(struct kvm_pmc *pmc, u64 value)
 {
 	u64 counter_val_mask = GENMASK(pmc->cinfo.width, 0);
 	u64 sample_period;
 
-	if (!pmc->counter_val)
+	if (!value)
 		sample_period = counter_val_mask;
 	else
-		sample_period = (-pmc->counter_val) & counter_val_mask;
+		sample_period = (-value) & counter_val_mask;
 
 	return sample_period;
 }
@@ -334,33 +334,48 @@ static void kvm_riscv_pmu_overflow(struct perf_event *perf_event,
 	rpmu->pmu.start(perf_event, PERF_EF_RELOAD);
 }
 
-static long kvm_pmu_create_perf_event(struct kvm_pmc *pmc, struct perf_event_attr *attr,
-				      unsigned long flags, unsigned long eidx,
-				      unsigned long evtdata)
+#define PMU_FILTER_FLAGS (SBI_PMU_CFG_FLAG_SET_UINH | SBI_PMU_CFG_FLAG_SET_SINH)
+
+static struct perf_event *kvm_pmu_alloc_event(struct kvm_pmc *pmc, unsigned long flags,
+					      unsigned long eidx, u64 evtdata, u64 value)
+{
+	struct perf_event_attr attr = {
+		.type = kvm_pmu_get_perf_event_type(eidx),
+		.size = sizeof(attr),
+		.config = kvm_pmu_get_perf_event_config(eidx, evtdata),
+		.config1 = RISCV_PMU_CONFIG1_GUEST_EVENTS,
+		.pinned = true,
+		.disabled = true,
+		.exclude_host = true,
+		.exclude_hv = true,
+		.exclude_user = !!(flags & SBI_PMU_CFG_FLAG_SET_UINH),
+		.exclude_kernel = !!(flags & SBI_PMU_CFG_FLAG_SET_SINH),
+		.sample_period = kvm_pmu_get_sample_period(pmc, value),
+	};
+
+	return perf_event_create_kernel_counter(&attr, -1, current,
+						kvm_riscv_pmu_overflow, pmc);
+}
+
+static long kvm_pmu_create_perf_event(struct kvm_pmc *pmc, unsigned long flags,
+				      unsigned long eidx, unsigned long evtdata)
 {
 	struct perf_event *event;
 
 	kvm_pmu_release_perf_event(pmc);
 	pmc->started = false;
-	attr->config = kvm_pmu_get_perf_event_config(eidx, evtdata);
-	if (flags & SBI_PMU_CFG_FLAG_CLEAR_VALUE) {
-		//TODO: Do we really want to clear the value in hardware counter
+	if (flags & SBI_PMU_CFG_FLAG_CLEAR_VALUE)
 		pmc->counter_val = 0;
-	}
 
-	/*
-	 * Set the default sample_period for now. The guest specified value
-	 * will be updated in the start call.
-	 */
-	attr->sample_period = kvm_pmu_get_sample_period(pmc);
-
-	event = perf_event_create_kernel_counter(attr, -1, current, kvm_riscv_pmu_overflow, pmc);
+	event = kvm_pmu_alloc_event(pmc, flags, eidx, evtdata, pmc->counter_val);
 	if (IS_ERR(event)) {
 		pr_debug("kvm pmu event creation failed for eidx %lx: %ld\n", eidx, PTR_ERR(event));
 		return PTR_ERR(event);
 	}
 
 	pmc->perf_event = event;
+	pmc->event_data = evtdata;
+	pmc->filters = flags & PMU_FILTER_FLAGS;
 	if (flags & SBI_PMU_CFG_FLAG_AUTO_START) {
 		perf_event_enable(event);
 		pmc->started = true;
@@ -637,7 +652,8 @@ int kvm_riscv_vcpu_pmu_ctr_start(struct kvm_vcpu *vcpu, unsigned long ctr_base,
 				sbiret = SBI_ERR_ALREADY_STARTED;
 				continue;
 			}
-			perf_event_period(pmc->perf_event, kvm_pmu_get_sample_period(pmc));
+			perf_event_period(pmc->perf_event,
+					  kvm_pmu_get_sample_period(pmc, pmc->counter_val));
 			perf_event_enable(pmc->perf_event);
 			pmc->started = true;
 		} else {
@@ -758,24 +774,8 @@ int kvm_riscv_vcpu_pmu_ctr_cfg_match(struct kvm_vcpu *vcpu, unsigned long ctr_ba
 	long ret;
 	bool is_fevent;
 	unsigned long event_code;
-	u32 etype = kvm_pmu_get_perf_event_type(eidx);
 	struct kvm_pmu *kvpmu = vcpu_to_pmu(vcpu);
 	struct kvm_pmc *pmc = NULL;
-	struct perf_event_attr attr = {
-		.type = etype,
-		.size = sizeof(struct perf_event_attr),
-		.pinned = true,
-		.disabled = true,
-		/*
-		 * It should never reach here if the platform doesn't support the sscofpmf
-		 * extension as mode filtering won't work without it.
-		 */
-		.exclude_host = true,
-		.exclude_hv = true,
-		.exclude_user = !!(flags & SBI_PMU_CFG_FLAG_SET_UINH),
-		.exclude_kernel = !!(flags & SBI_PMU_CFG_FLAG_SET_SINH),
-		.config1 = RISCV_PMU_CONFIG1_GUEST_EVENTS,
-	};
 
 	if (kvm_pmu_validate_counter_mask(kvpmu, ctr_base, ctr_mask) < 0) {
 		sbiret = SBI_ERR_INVALID_PARAM;
@@ -815,7 +815,7 @@ int kvm_riscv_vcpu_pmu_ctr_cfg_match(struct kvm_vcpu *vcpu, unsigned long ctr_ba
 		if (flags & SBI_PMU_CFG_FLAG_AUTO_START)
 			kvpmu->fw_event[event_code].started = true;
 	} else {
-		ret = kvm_pmu_create_perf_event(pmc, &attr, flags, eidx, evtdata);
+		ret = kvm_pmu_create_perf_event(pmc, flags, eidx, evtdata);
 		if (ret) {
 			sbiret = SBI_ERR_NOT_SUPPORTED;
 			goto out;
-- 
2.50.1


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

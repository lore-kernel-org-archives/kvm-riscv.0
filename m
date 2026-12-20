Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6137F606A692
	for <kvm-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 14:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y8uD9sbM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Al9sJ8x4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZHlOBHMSlP8DqClyX28HFB7+GInbQd7sVxFtPO5KGZg=; b=Y8uD9sbMCC22vVXSdpm/4kUk9B
	vOxsXwYTEOCvAefMeooFDnOdzlB+Rsa1rk8JsHyR8KYgCaMQcf2kN1Uenwg0/IeksdSxUX7MjkPGf
	SNPBJngu3lwt114lpWpHppfYGyPGsn+2kR8B9+BjI1lAPt1nE+/j3AqaDRI8Dm4lbmPU0QSr7BEBV
	4vOKeDRhv2NJzXLAxj/NF4v19OV5NIpDyOwRSyzVWyyi/ZQdh9dTa6Tek92DrFphi0Tbi9GBMLms2
	5fb8mOMMuW8owMFSOPxADUQ9EjO6ljQALy9uJOn7Uh9fR2x179Hk2gZHW3WBN3P6jKvfea5wxl18G
	saZV7/SQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIBv-00000006MiZ-0CvH;
	Sun, 20 Dec 2026 14:47:15 +0000
Received: from out30-118.freemail.mail.aliyun.com ([115.124.30.118])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIBp-00000006MbS-3BOr;
	Sun, 20 Dec 2026 14:47:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797778027; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=PlRRr2vzGMkc4O/ieXfmmNxG68OeE0Rl/kP3vVYfdLQ=;
	b=Al9sJ8x47FueFtkUqciKuNjkcRcTCpg4BKKpGY8BXmiUSx4o4foiX82Bkf2ZkC/ZxH0ec6oQv32eFMoCdiG9hARy4xX62qXglp2WOEnovZmj7tFq5ugfvb15KNpkOQLc6ueAteUFggR6GkXfj6HdCagRTN3fKDBWUsZRFZiyj78=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R571e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XHiyi8W_1797778023;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XHiyi8W_1797778023 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 22:47:05 +0800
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
Subject: [RFC PATCH 6/7] KVM: riscv: selftests: Add SBI PMU state to get-reg-list test
Date: Sun, 20 Dec 2026 22:46:33 +0800
Message-Id: <20261220144634.46306-7-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
References: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_064710_359241_AC7FAE85 
X-CRM114-Status: GOOD (  10.52  )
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

The number of PMU hardware slots depends on the virtual PMU layout.
Read the global state after enabling the extension and build the
expected counter register list from the reported number of slots.
Exclude the time CSR and print symbolic names for the PMU registers.

Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
---
 .../selftests/kvm/riscv/get-reg-list.c        | 31 ++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/riscv/get-reg-list.c b/tools/testing/selftests/kvm/riscv/get-reg-list.c
index 71e5969142b3..8ff5e284134f 100644
--- a/tools/testing/selftests/kvm/riscv/get-reg-list.c
+++ b/tools/testing/selftests/kvm/riscv/get-reg-list.c
@@ -281,6 +281,19 @@ void finalize_vcpu(struct kvm_vcpu *vcpu, struct vcpu_reg_list *c)
 
 		/* Try to enable the desired extension */
 		__vcpu_set_reg(vcpu, feature, 1);
+		if (s->feature_type == VCPU_FEATURE_SBI_EXT &&
+		    s->feature == KVM_RISCV_SBI_EXT_PMU) {
+			struct kvm_riscv_sbi_pmu_state pmu;
+
+			rc = __vcpu_get_reg(vcpu, KVM_REG_RISCV_SBI_PMU_GLOBAL, &pmu);
+			__TEST_REQUIRE(!rc, "No SBI PMU migration state");
+			TEST_ASSERT(pmu.num_hw_ctrs <= KVM_RISCV_PMU_MAX_HW_CTRS,
+				    "Invalid PMU counter count");
+			s->regs_n = 2;
+			for (int j = 0; j < pmu.num_hw_ctrs; j++)
+				if (j != 1)
+					s->regs[s->regs_n++] = KVM_REG_RISCV_SBI_PMU_COUNTER(j);
+		}
 
 skip:
 		/* Double check whether the desired extension was enabled */
@@ -812,6 +825,16 @@ void print_reg(const char *prefix, __u64 id)
 	TEST_ASSERT((id & KVM_REG_ARCH_MASK) == KVM_REG_RISCV,
 		    "%s: KVM_REG_RISCV missing in reg id: 0x%llx", prefix, id);
 
+	if (id == KVM_REG_RISCV_SBI_PMU_GLOBAL) {
+		printf("\tKVM_REG_RISCV_SBI_PMU_GLOBAL,\n");
+		return;
+	}
+
+	if ((id & ~0xffffULL) == KVM_REG_RISCV_SBI_PMU_COUNTER(0)) {
+		printf("\tKVM_REG_RISCV_SBI_PMU_COUNTER(%llu),\n", id & 0xffffULL);
+		return;
+	}
+
 	switch (id & KVM_REG_SIZE_MASK) {
 	case KVM_REG_SIZE_U32:
 		reg_size = "KVM_REG_SIZE_U32";
@@ -961,6 +984,12 @@ static __u64 sbi_base_regs[] = {
 	KVM_REG_RISCV | KVM_REG_SIZE_ULONG | KVM_REG_RISCV_SBI_EXT | KVM_REG_RISCV_SBI_SINGLE | KVM_RISCV_SBI_EXT_VENDOR,
 };
 
+static __u64 sbi_pmu_regs[1 + KVM_RISCV_PMU_MAX_HW_CTRS] = {
+	KVM_REG_RISCV | KVM_REG_SIZE_ULONG | KVM_REG_RISCV_SBI_EXT |
+		KVM_REG_RISCV_SBI_SINGLE | KVM_RISCV_SBI_EXT_PMU,
+	KVM_REG_RISCV_SBI_PMU_GLOBAL,
+};
+
 static __u64 sbi_sta_regs[] = {
 	KVM_REG_RISCV | KVM_REG_SIZE_ULONG | KVM_REG_RISCV_SBI_EXT | KVM_REG_RISCV_SBI_SINGLE | KVM_RISCV_SBI_EXT_STA,
 	KVM_REG_RISCV | KVM_REG_SIZE_ULONG | KVM_REG_RISCV_SBI_STATE | KVM_REG_RISCV_SBI_STA | KVM_REG_RISCV_SBI_STA_REG(shmem_lo),
@@ -1225,7 +1254,7 @@ static struct vcpu_reg_list config_sbi_##ext = {		\
 
 KVM_SBI_EXT_SUBLIST_CONFIG(base, V01);
 KVM_SBI_EXT_SUBLIST_CONFIG(sta, STA);
-KVM_SBI_EXT_SIMPLE_CONFIG(pmu, PMU);
+KVM_SBI_EXT_SUBLIST_CONFIG(pmu, PMU);
 KVM_SBI_EXT_SIMPLE_CONFIG(dbcn, DBCN);
 KVM_SBI_EXT_SIMPLE_CONFIG(susp, SUSP);
 KVM_SBI_EXT_SIMPLE_CONFIG(mpxy, MPXY);
-- 
2.50.1


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

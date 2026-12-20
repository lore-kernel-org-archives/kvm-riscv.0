Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDEF9606A6A5
	for <kvm-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 14:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pDUIllzd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=eqNJMZYL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fiJWqyw6G8UxelzcyhYRP+9hV9bI9ee2BLJHYBsZ1vQ=; b=pDUIllzdJnNqi/Sd7JAmGwcF8a
	MP/hHhWMxSS2y3xDWQgeXuA1gq7Q6xKz9SjJLt3316hRAilqmQ9Pm6ZL+lnoV2YsBhivjMUEh23QD
	DEKWtGSD0LLMh3D0ezojLRsbqweLU+juBwA5XpxHfS1rVGrHBMpn/Iy8/9Sp+kx1k5FQg50wVctdT
	MmP+ezHxYadVlpOIu7L7IfFgpnT5UN7fUxcsnM8xq1J8nSZ42aL9SnxS/92KbnZvIAFvBWS/h1Cbz
	h0QinWyaPmrIwpnD/yJ54zP5/DgTPktY/4Xqc8tnrkop1nJB+4613ufjOftbZuzEfwIbc8T3nJ7k1
	dfj07RJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIBv-00000006MjQ-1h0C;
	Sun, 20 Dec 2026 14:47:15 +0000
Received: from out30-98.freemail.mail.aliyun.com ([115.124.30.98])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIBs-00000006McQ-2p6Q;
	Sun, 20 Dec 2026 14:47:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797778028; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=UKcJQlStpdOeKdhsC+3BkWnhu6tEH+WyN7zGf2W1Ohw=;
	b=eqNJMZYLEvk/eILrCUl7d8jfcMnZiPuM8Xe9tJdM3vHxrh2FOll6dce3oY6jiym7T8uuqJOgbbRGOvZ0JLbLoYcbCNtYV+HKhXcNvuB7Qybond0Z0q0TsdW5bJjPfTqM9Du8PH9j9aqQxMh0DgFiqrP/HIqOs9J+2GHVbX5xD7w=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R951e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XHiyi9U_1797778025;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XHiyi9U_1797778025 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 22:47:06 +0800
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
Subject: [RFC PATCH 7/7] KVM: riscv: selftests: Test SBI PMU state save and restore
Date: Sun, 20 Dec 2026 22:46:34 +0800
Message-Id: <20261220144634.46306-8-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
References: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_064712_983402_4E1B332B 
X-CRM114-Status: GOOD (  14.86  )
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

Extend sbi_pmu_test with a state subtest. Save the PMU registers of
a guest with cycle running and instret stopped, then restore them on
a fresh vCPU. Check that an incomplete set of counters is rejected
and that userspace can retry the restore.

Verify that cycle keeps counting and instret retains its value until
restarted. Take a snapshot without registering the shared page again
to check that KVM restored the snapshot GPA.

Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
---
 .../selftests/kvm/riscv/sbi_pmu_test.c        | 120 +++++++++++++++++-
 1 file changed, 117 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/kvm/riscv/sbi_pmu_test.c b/tools/testing/selftests/kvm/riscv/sbi_pmu_test.c
index 20388f0b959d..aa4ae32296b3 100644
--- a/tools/testing/selftests/kvm/riscv/sbi_pmu_test.c
+++ b/tools/testing/selftests/kvm/riscv/sbi_pmu_test.c
@@ -38,6 +38,9 @@ static bool illegal_handler_invoked;
 #define SBI_PMU_TEST_EVENTS	BIT(1)
 #define SBI_PMU_TEST_SNAPSHOT	BIT(2)
 #define SBI_PMU_TEST_OVERFLOW	BIT(3)
+#define SBI_PMU_TEST_STATE	BIT(4)
+#define SBI_PMU_TEST_ALL	(SBI_PMU_TEST_BASIC | SBI_PMU_TEST_EVENTS | \
+				 SBI_PMU_TEST_SNAPSHOT | SBI_PMU_TEST_OVERFLOW | SBI_PMU_TEST_STATE)
 
 #define SBI_PMU_OVERFLOW_IRQNUM_DEFAULT 5
 struct test_args {
@@ -661,11 +664,118 @@ static void test_vm_events_overflow(void *guest_code)
 	test_vm_destroy(vm);
 }
 
+static void guest_pmu_save(void)
+{
+	update_counter_info(get_num_counters());
+	snapshot_set_shmem(snapshot_gpa, 0);
+
+	/* Leave cycle running and instret stopped with a nonzero count. */
+	get_counter_index(0, BIT(0), SBI_PMU_CFG_FLAG_AUTO_START, SBI_PMU_HW_CPU_CYCLES);
+	get_counter_index(0, BIT(2), 0, SBI_PMU_HW_INSTRUCTIONS);
+	start_counter(2, SBI_PMU_START_FLAG_SET_INIT_VALUE, 100);
+	dummy_func_loop(10000);
+	stop_counter(2, 0);
+	GUEST_SYNC(0);
+}
+
+static void guest_pmu_restore(unsigned long cycles, unsigned long instret)
+{
+	struct riscv_pmu_snapshot_data *data = snapshot_gva;
+	unsigned long now = csr_read(CSR_CYCLE);
+
+	GUEST_ASSERT(now >= cycles);
+	dummy_func_loop(10000);
+	GUEST_ASSERT(csr_read(CSR_CYCLE) > now);
+	GUEST_ASSERT_EQ(csr_read(CSR_INSTRET), instret);
+
+	/* Use the restored binding and snapshot page without configuring either. */
+	start_counter(2, 0, 0);
+	dummy_func_loop(10000);
+	stop_counter(2, SBI_PMU_STOP_FLAG_TAKE_SNAPSHOT);
+	GUEST_ASSERT(READ_ONCE(data->ctr_values[0]) > instret);
+	GUEST_ASSERT_EQ(READ_ONCE(data->ctr_values[0]), csr_read(CSR_INSTRET));
+	GUEST_DONE();
+}
+
+static bool has_pmu_state(struct kvm_vcpu *vcpu)
+{
+	struct kvm_reg_list *list = vcpu_get_reg_list(vcpu);
+	bool found = false;
+	unsigned int i;
+
+	for (i = 0; i < list->n; i++) {
+		if (list->reg[i] == KVM_REG_RISCV_SBI_PMU_GLOBAL) {
+			found = true;
+			break;
+		}
+	}
+	free(list);
+	return found;
+}
+
+static void test_vm_pmu_state(void)
+{
+	struct kvm_riscv_sbi_pmu_state state;
+	struct kvm_riscv_pmu_event cycles, instret;
+	struct kvm_one_reg global = {
+		.id = KVM_REG_RISCV_SBI_PMU_GLOBAL, .addr = (u64)&state,
+	};
+	struct kvm_one_reg cycle_reg = {
+		.id = KVM_REG_RISCV_SBI_PMU_COUNTER(0), .addr = (u64)&cycles,
+	};
+	struct kvm_one_reg instret_reg = {
+		.id = KVM_REG_RISCV_SBI_PMU_COUNTER(2), .addr = (u64)&instret,
+	};
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	int ret;
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_pmu_save);
+	if (!has_pmu_state(vcpu)) {
+		test_vm_destroy(vm);
+		if ((SBI_PMU_TEST_ALL & ~targs.disabled_tests) == SBI_PMU_TEST_STATE)
+			ksft_exit_skip("SBI PMU state not available\n");
+		print_skip("SBI PMU state not available");
+		return;
+	}
+
+	test_vm_setup_snapshot_mem(vm, vcpu);
+	run_vcpu(vcpu);
+
+	vcpu_ioctl(vcpu, KVM_GET_ONE_REG, &global);
+	TEST_ASSERT_EQ(state.counter_mask, BIT(0) | BIT(2));
+	TEST_ASSERT_EQ(state.counter_started, BIT(0));
+	TEST_ASSERT_EQ(state.snapshot_addr, snapshot_gpa);
+	vcpu_ioctl(vcpu, KVM_GET_ONE_REG, &cycle_reg);
+	vcpu_ioctl(vcpu, KVM_GET_ONE_REG, &instret_reg);
+	TEST_ASSERT_EQ(cycles.event_idx, SBI_PMU_HW_CPU_CYCLES);
+	TEST_ASSERT_EQ(instret.event_idx, SBI_PMU_HW_INSTRUCTIONS);
+	TEST_ASSERT(cycles.value, "Auto-started counter did not advance");
+	TEST_ASSERT(instret.value >= 100, "Lost stopped counter value");
+	test_vm_destroy(vm);
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_pmu_restore);
+	test_vm_setup_snapshot_mem(vm, vcpu);
+	vcpu_args_set(vcpu, 2, cycles.value, instret.value);
+
+	/* GLOBAL must reject an incomplete restore and allow a full retry. */
+	vcpu_ioctl(vcpu, KVM_SET_ONE_REG, &cycle_reg);
+	ret = __vcpu_ioctl(vcpu, KVM_SET_ONE_REG, &global);
+	TEST_ASSERT(ret == -1 && errno == EINVAL, "Expected incomplete restore to fail");
+
+	vcpu_ioctl(vcpu, KVM_SET_ONE_REG, &cycle_reg);
+	vcpu_ioctl(vcpu, KVM_SET_ONE_REG, &instret_reg);
+	vcpu_ioctl(vcpu, KVM_SET_ONE_REG, &global);
+	run_vcpu(vcpu);
+	test_vm_destroy(vm);
+	pr_info("SBI PMU state restore test : PASS\n");
+}
+
 static void test_print_help(char *name)
 {
 	pr_info("Usage: %s [-h] [-t <test name>] [-n <number of LCOFI interrupt for overflow test>]\n",
 		name);
-	pr_info("\t-t: Test to run (default all). Available tests are 'basic', 'events', 'snapshot', 'overflow'\n");
+	pr_info("\t-t: Test to run (default all): basic, events, snapshot, overflow, state\n");
 	pr_info("\t-n: Number of LCOFI interrupt to trigger for each event in overflow test (default: %d)\n",
 		SBI_PMU_OVERFLOW_IRQNUM_DEFAULT);
 	pr_info("\t-h: print this help screen\n");
@@ -674,8 +784,7 @@ static void test_print_help(char *name)
 static bool parse_args(int argc, char *argv[])
 {
 	int opt;
-	int temp_disabled_tests = SBI_PMU_TEST_BASIC | SBI_PMU_TEST_EVENTS | SBI_PMU_TEST_SNAPSHOT |
-				  SBI_PMU_TEST_OVERFLOW;
+	int temp_disabled_tests = SBI_PMU_TEST_ALL;
 	int overflow_interrupts = 0;
 
 	while ((opt = getopt(argc, argv, "ht:n:")) != -1) {
@@ -689,6 +798,8 @@ static bool parse_args(int argc, char *argv[])
 				temp_disabled_tests &= ~SBI_PMU_TEST_SNAPSHOT;
 			else if (!strncmp("overflow", optarg, 8))
 				temp_disabled_tests &= ~SBI_PMU_TEST_OVERFLOW;
+			else if (!strcmp("state", optarg))
+				temp_disabled_tests &= ~SBI_PMU_TEST_STATE;
 			else
 				goto done;
 			targs.disabled_tests = temp_disabled_tests;
@@ -745,5 +856,8 @@ int main(int argc, char *argv[])
 		pr_info("SBI PMU event verification with overflow test : PASS\n");
 	}
 
+	if (!(targs.disabled_tests & SBI_PMU_TEST_STATE))
+		test_vm_pmu_state();
+
 	return 0;
 }
-- 
2.50.1


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE4E606A31F
	for <kvm-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 10:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yomg3vdT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LsZOcLxr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MB4XIEFsBGX4rkXxIkeSjd6tY887zaqesHz47g0EMks=; b=yomg3vdTiPET3O/LBCl7N9bMSR
	P4WEX1q8ccxI6FNu61qVLOvmlJUraJlQtW8VjLWmNA9za5R1C2fShLIGxPodSK2sKD008ehgwMw9f
	g+DgW9+cZ2Qnbg14m301HPbgxn1LBQwUtDQjOoJAPPZ9la/RfiShgjoQnalwrQPzRPRjTJhKBhfKD
	nDvKSmYkkc+5GQ6HZX2pPsOoys6owEebOGIB3o3w2OBOxPt0eCobEvJSPgss3U3mGyVDKgLlFy9BP
	oEPDmf0Ng5PJkU63IoUXMEIMuaPGHCp4hj2HlPtnIMBCJ31XFB8BxUIdsnX65k5rN//HOmD29tbcm
	SgLHBQhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfwY-0000000EsQ5-1ZE3;
	Thu, 24 Dec 2026 10:21:06 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfwV-0000000EsPP-0bHQ
	for kvm-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 10:21:04 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1738259c88.0
        for <kvm-riscv@lists.infradead.org>; Thu, 24 Dec 2026 02:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798107662; x=1798712462; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtVrqO7e1mqPuTvd4SPEcmucaBfr0iFRcAtMr5pXHBw=;
        b=LsZOcLxraYF9WQJ79ezgHhoAsd3/bO7JyZ6yWeRiwQNSMgrBg1gYu+jPHxVewy1O3n
         QynIjGVvseaoSKF6GL3Ws8+0U2G0/gMZmPkGHFxA2ZdeJ3f+PcbcmlTqmXT0SvfnmJu2
         lGBhZz90HrK/4rzZsRhiVe15GcHI4BZ31u0lEtRcNp+9klkPNX62DuLKFDn0AAdqbDOo
         x5JY3pH+BLy7cVheUso6ypI+kBKso6/r53LkZJgZ8iW2MfiHHvWrLkJ0ZIrctxPW28tS
         yXzagVD6PksiF9/epqlvArPP8eKpUxXV1UrvX+VpqcN4/YGnnjgbNF80FYB8fVcVXOwO
         mhvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107662; x=1798712462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtVrqO7e1mqPuTvd4SPEcmucaBfr0iFRcAtMr5pXHBw=;
        b=qcn5sPzQP51Zn8yrwE4ro6ei7T3MZJE4li3igo3N+jSaZoVkjhbbiVvySZZYtOx4XO
         BZkunh/L2i3/0vki440THfcjAjFTzitzdAfwozaMsRCm4PWEj0Cn1zrAmQBb3nyIdhYo
         frBD7HundCgG5h+B6Mx1pdqkLqTmJ/5aJNJjDOaW1DB/z47Jixffv+6OI6T+KUh4E8M/
         QzVrjd2J6h3b3uuQx2u1S4nQCqenc1enBwjwkj2xdx/MF39bJ7Rj2YkS0Tc6SSFhb0LP
         pqeODNtpqluLJvMAa+BPtFhiomemi7VR6yrbQRYAGbRVgFpGBfI+C4KB7tFPIloKpTPT
         fdCA==
X-Forwarded-Encrypted: i=1; AL+hErF8tFWVwvoSkj7EvrMBJRm5cMhzeXU/gTusxcsXcygRAk13rnY3HXldcSIOwjQt+X+ETsCssSPQhF0=@lists.infradead.org
X-Gm-Message-State: AB4q+uEIcxtKgzJe0RG+/+r/0ewND0t2duPkOu08c+Pe0WsDgFMP+DYl
	FzKheLht1Clc7EcCuiqrthslxp+vo8SgPvTsyQFQiPxpVuHqtvpufqch
X-Gm-Gg: AZFdTZckC3lnRaXgNitFoi4LYZuUjMX77nQPTYMA4ortG7CnxzWYC8vPpJ3hSenIVVQ
	lLeRk/L9CqlnmJZ6yqNUdMokRchwq0OU2pCijIoZMyFsh2gSyXApeL9AjpUwsJJV2fsQPWE6+8N
	RNNgFPWT+vAq0Z644KAHNzrDWASrL6YQ0bmdQGomLicrP9UcIQ7H1qhP81eoaDy8YmRmjVMBeVY
	VqtS1mZERMn8OydKy9cT0ukwE3AAouiTEMa5/HkUD8Ym4ht8xOZBmEO9ePpFFmNa/EkBYxpYcEn
	2rmQykYnEN3Pim+9Tw2kjC3nMjGNAWI9ur2evgZoAIZj8bGTN3mbFVVNvCgEDatn2/28dkh13cY
	aOpXO4TvEhZ1Geiab6HPpcWQJdOlQ3F3klNlx8mzzwZYf8qFtTfIgpbBxqoQTWHk+sN6P4FJqRh
	WeVtodqXcaefwDlucBuxaCzF3WEcJ4x13wBP+jAMIZsBPdQ/0Ac1GmzVHej0w65T/19mZDFMIDp
	WPpHcp0vJnHmq+S6+d4LV7lty6URwgiCUUuo/SzjXf5mbMddkAi1z0kKzgaiINr63vJ0RHozJQy
	NijFJrr3h2EuMWzjtfP0FZrkjjKllsYRM9Sw5YHHIG5hB+cS5v9BF62ar8Hz6+x5uzJE84BXMk9
	XOHBTJ3IYCOt6NAA8pNHJcpdLzVatln86YWW3zGD5
X-Received: by 2002:a05:7022:b1a2:20b0:1b7:5df6:a606 with SMTP id a92af1059eb24-1c9b80913b4mr7613546c88.13.1798107661640;
        Thu, 24 Dec 2026 02:21:01 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm56681980c88.11.2026.12.24.02.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:21:01 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: anup@brainfault.org,
	atish.patra@linux.dev
Cc: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] RISC-V: KVM: Don't count hardware events on firmware counters
Date: Thu, 24 Dec 2026 19:20:49 +0900
Message-ID: <20261224102049.2663606-1-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_022103_180909_2F20717B 
X-CRM114-Status: GOOD (  13.22  )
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

With SBI_PMU_CFG_FLAG_SKIP_MATCH, the guest names a counter that is already
in use and KVM skips the search for a suitable one.  KVM doesn't check that
the counter can count the new event, so the guest can configure a hardware
event on a firmware counter.

The rest of the code relies on the type of the counter:

 - A stop with SBI_PMU_STOP_FLAG_RESET marks the counter as unused without
   releasing the perf event.  kvm_riscv_vcpu_pmu_deinit() then skips the
   counter, and the event outlives the vCPU.  Since commit 16b0bde9a37c
   ("RISC-V: KVM: Add perf sampling support for guests") the event has an
   overflow handler, which uses the freed vCPU.

 - A read uses the event code as index into fw_event[].  Only the codes of
   firmware events are checked when the counter is configured.  Since
   commit 99594f75b49e ("RISC-V: KVM: Fix array out-of-bounds in
   pmu_ctr_read() and pmu_fw_ctr_read_hi()") the read fails with a WARN
   instead.

Return SBI_ERR_NOT_SUPPORTED if the types of the counter and the event
don't match.  Without SKIP_MATCH they always match.

An AI assistant was used to find the bug and to write the fix.

Fixes: badc386869e2 ("RISC-V: KVM: Support firmware events")
Cc: stable@vger.kernel.org
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested under QEMU: KVM now refuses the configuration, and the sbi_pmu_test and
get-reg-list selftests pass.  6.6.y and 6.12.y need a small backport.

I'll send the reproducers to the maintainers privately.

 arch/riscv/kvm/vcpu_pmu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index ea78861909..7c81d2b0aa 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -806,6 +806,13 @@ int kvm_riscv_vcpu_pmu_ctr_cfg_match(struct kvm_vcpu *vcpu, unsigned long ctr_ba
 
 	ctr_idx = array_index_nospec(ctr_idx, RISCV_KVM_MAX_COUNTERS);
 	pmc = &kvpmu->pmc[ctr_idx];
+
+	/* Firmware counters can only count firmware events */
+	if (is_fevent != (pmc->cinfo.type == SBI_PMU_CTR_TYPE_FW)) {
+		sbiret = SBI_ERR_NOT_SUPPORTED;
+		goto out;
+	}
+
 	pmc->idx = ctr_idx;
 
 	if (is_fevent) {

base-commit: 113be58dcf981c1f50232eb808b242d2bd96bc50
-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

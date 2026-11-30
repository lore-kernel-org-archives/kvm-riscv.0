Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71D7606A31C
	for <kvm-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 08:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=esV6EoC5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BT6psVRk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9g+fmZ6AQoX9ujGnnD5+Y/c17/Vr+zPmYFt3wvStflg=; b=esV6EoC5OkExiE2/RKxrwEr2nL
	bRgplvBfxKiPg6tlLABDupIxl2uBhwy8B5M3SudBolauipz56yY4acPyuen7QrTlNqTSff06tyttY
	Kzr4fhJmrHluWT4dORBnPNira9tFIRNjbux2qInrEGK3OvCnj5u+IfuVKVZxEEYCgWGaYurAi9+vo
	0ax5ONsVrDVSsRtG6AZ4fp/jPDZBKR2ws5p+kkVM5lJhn8q2GNrynMN4sg1zsxFMfU4NPDbZF+HXj
	Q1+DCkjellLVo0c1sXAdRCkWtg0aVERUqQ6fSr0HA2IolGCZCR/vmPE0/PlTbVrlmz/zNFM4rgSZB
	mIz6yUmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwfV-00000003jQe-1Pb2;
	Mon, 30 Nov 2026 08:23:25 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwfR-00000003jP3-1p6c;
	Mon, 30 Nov 2026 08:23:23 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GM7e2449013;
	Mon, 30 Nov 2026 08:23:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=/Ro1G0wl+WXJpJusqowtAhFNit7JX3gCQSw
	Ud8AzLtU=; b=BT6psVRkkBCL3uGGHyjM7kBNUnCC42aE+Ms6XtuBeLiURGNaLl8
	SweLWisj2pcpEjReWLLqVkjYW1dpORuKJkGVO56sLmv4zKelpTViNl9oOB4/DsYN
	/+M8CspQvv8puqR30HZ7rrPtQUDptAHJG5DBT2QCFPORhsIlolqLZWRl0I+0Dgdh
	klC1mvTbb2MgJx0vE2sicjw/PLe+HDOk0j76NejpH2S1cU1cxv1BzZwCmyacTELf
	TGuUd/fljCDJG1Iz0TnTOVj5PDynDq5OfrRem85t9c4V8mjBi6T2Sa2DnVK/FoQS
	Qmhwhbjatnr1LPVnIv00Ck7p7FGmDbr+Cxg==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpgnd9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 08:23:04 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU8N16U1910327;
	Mon, 30 Nov 2026 08:23:01 GMT
Received: from hu-devc-blr-u24-a.qualcomm.com (hu-anuppate-blr.qualcomm.com [10.131.36.165])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6AU8N1XB1910318
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 08:23:01 +0000 (GMT)
Received: by hu-devc-blr-u24-a.qualcomm.com (Postfix, from userid 486687)
	id 72F5D22594; Mon, 30 Nov 2026 13:53:00 +0530 (+0530)
From: Anup Patel <anup.patel@oss.qualcomm.com>
To: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Atish Patra <atish.patra@linux.dev>,
        Andrew Jones <andrew.jones@linux.dev>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Anup Patel <anup@brainfault.org>,
        kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Anup Patel <anup.patel@oss.qualcomm.com>,
        Yaxing Guo <guoyaxing@bosc.ac.cn>
Subject: [PATCH] RISC-V: KVM: Sanitize TLB on both previous and next host CPU
Date: Mon, 30 Nov 2026 13:52:59 +0530
Message-ID: <20261130082259.2524917-1-anup.patel@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: qpS5n5qk609x19aYHiwpR9croE2-J_om
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d3268 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=uippKW7piH6fLzinhWwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX17Rn7AD+Vh7M
 GdthRbP46U3Das5q6eDRQVrz0ptmn1JI3WpqOfdqzfTH/qm3whvSQArdRiJQSsMqBeFqvLFFvJk
 pkLtGXx6hE6rUl0wLz3YlS2A262/8o8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX+vemKg7kG3dU
 es9bLVzfZGpfVPoRaLPS08jeyEblBnwSJysXl19Z6TMleMdoofcxxn3vVblXW9o35zm1wQvQ+g1
 B8/ApDZJB974Rq20jdHL6ttFZezFseNt2cByf+hXkNwR35PR0PXfR0hns5qaWEckEXXvrFuWezY
 1ZTiir9aIjR6pEtijSu3CV0O7GjE8vkjFtmxrE4do22/MBLnmFeGhogLheR61WDAGbKdHqaVyrZ
 dWPtHRD1SVeTrP+wZV4enjm8GloYQGts/Wokh4ZnrnYB9rsVASC6/rT4jqWtdjuXxw+VsRIgkfa
 vyM7byOy9VKGcnJ0wkXDE3HmnqAJk0XjCLdA5xUqXMplPXKN2avGNRccHQFoS95PwsbD/x4vE6B
 tLHR2ULxuDMTtrml5hUKfpBnFyiwP2uuj2dMsoP8ji2KCty75TNiRPPJqMujPJc/csR3smdAACF
 1qJYg3beG1b83D4AljA==
X-Proofpoint-GUID: qpS5n5qk609x19aYHiwpR9croE2-J_om
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1011 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_002321_595092_096B44AC 
X-CRM114-Status: GOOD (  18.47  )
X-Spam-Score: -2.7 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, KVM RISC-V only sanitize TLB on the next host CPU after
VCPU migration but the VCPU might have left stale TLBs on the previous
host CPU which may affect other VCPUs of the same Guest.

To address the above issue, sanitize TLB on previous host CPU before
the VCPU runs on the next host CPU. This can be achieved by introducing
per-VCPU sanitize TLB mask where each VCPU sanitizes TLB before running
if current host CPU is set in it's sanitize TLB mask. The VCPU must also
kick other VCPU of same Guest after setting previous host CPU in their
sanitize TLB mask.

Co-developed-by: Yaxing Guo <guoyaxing@bosc.ac.cn>
Signed-off-by: Yaxing Guo <guoyaxing@bosc.ac.cn>
Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>
---
 arch/riscv/include/asm/kvm_host.h |  4 ++++
 arch/riscv/kvm/tlb.c              | 29 +++++++++++++++++++++++++----
 arch/riscv/kvm/vcpu.c             |  2 ++
 3 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_host.h b/arch/riscv/include/asm/kvm_host.h
index d705b538875d..bdce08ca4b10 100644
--- a/arch/riscv/include/asm/kvm_host.h
+++ b/arch/riscv/include/asm/kvm_host.h
@@ -9,6 +9,7 @@
 #ifndef __RISCV_KVM_HOST_H__
 #define __RISCV_KVM_HOST_H__
 
+#include <linux/cpumask.h>
 #include <linux/types.h>
 #include <linux/kvm.h>
 #include <linux/kvm_types.h>
@@ -186,6 +187,9 @@ struct kvm_vcpu_arch {
 	/* ISA feature bits (similar to MISA) */
 	DECLARE_BITMAP(isa, RISCV_ISA_EXT_MAX);
 
+	/* Sanitize TLB host CPU mask */
+	cpumask_t tlb_sanitize_mask;
+
 	/* Vendor, Arch, and Implementation details */
 	unsigned long mvendorid;
 	unsigned long marchid;
diff --git a/arch/riscv/kvm/tlb.c b/arch/riscv/kvm/tlb.c
index 2ae34632cdcb..cfff35d0173e 100644
--- a/arch/riscv/kvm/tlb.c
+++ b/arch/riscv/kvm/tlb.c
@@ -207,11 +207,32 @@ void kvm_riscv_local_hfence_vvma_all(unsigned long vmid)
 
 void kvm_riscv_local_tlb_sanitize(struct kvm_vcpu *vcpu)
 {
-	unsigned long vmid;
+	struct kvm_vcpu *tvcpu;
+	unsigned long i, vmid;
 
-	if (!kvm_riscv_gstage_vmid_bits() ||
-	    vcpu->arch.last_exit_cpu == vcpu->cpu)
-		return;
+	if (!cpumask_test_cpu(vcpu->cpu, &vcpu->arch.tlb_sanitize_mask)) {
+		if (!kvm_riscv_gstage_vmid_bits() ||
+		    vcpu->arch.last_exit_cpu == vcpu->cpu)
+			return;
+	}
+
+	/*
+	 * The VCPU might have left stale TLBs on the previous host CPU so
+	 * mark previous host CPU in the tlb_sanitize_mask of other VCPUs
+	 * and force VM-exit for other VCPUs using kvm_vcpu_kick().
+	 */
+	if (vcpu->arch.last_exit_cpu > -1 && vcpu->arch.last_exit_cpu != vcpu->cpu) {
+		kvm_for_each_vcpu(i, tvcpu, vcpu->kvm) {
+			if (tvcpu == vcpu)
+				continue;
+			cpumask_set_cpu(vcpu->arch.last_exit_cpu,
+					&tvcpu->arch.tlb_sanitize_mask);
+			kvm_vcpu_kick(tvcpu);
+		}
+	}
+
+	/* Clear current host CPU from the tlb_sanitize_mask */
+	cpumask_clear_cpu(vcpu->cpu, &vcpu->arch.tlb_sanitize_mask);
 
 	/*
 	 * On RISC-V platforms with hardware VMID support, we share same
diff --git a/arch/riscv/kvm/vcpu.c b/arch/riscv/kvm/vcpu.c
index 570b6864e94c..1fe48918f524 100644
--- a/arch/riscv/kvm/vcpu.c
+++ b/arch/riscv/kvm/vcpu.c
@@ -107,6 +107,8 @@ static void kvm_riscv_reset_vcpu(struct kvm_vcpu *vcpu, bool kvm_sbi_reset)
 
 	vcpu->arch.last_exit_cpu = -1;
 
+	cpumask_clear(&vcpu->arch.tlb_sanitize_mask);
+
 	kvm_riscv_vcpu_context_reset(vcpu, kvm_sbi_reset);
 
 	kvm_riscv_vcpu_fp_reset(vcpu);
-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

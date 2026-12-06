Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EC7606A324
	for <kvm-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 13:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iAc+cPtX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MzNrlcdq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LGvD8KuJ16JeXnmvStygmee//w/4yWvdVd1fQ3JFvG4=; b=iAc+cPtXTfXtNRuTisiFa3KksB
	AH68zm0/GrgT6aHqOznC1Ya7MJ3EKytYiy3AHhdGzC7AnQFJftpmfjEP6fPFxlxVCK8O3faWAnj01
	Mlx5j3lhqOnGID5POqJmx/AWkq/bZAqRd0IiB2S381rm/urRPxaqT3TXBBAGB6Vy53eKKALEBpLzq
	ku0z12E7I4ggrfAxyglDfuqhgmhpjC74ypkd5B4FbE71NATIz3k7JrLu6/It9DQepnDCZQNMT3P/f
	WJp4xnks3idZNHYprnbcuNOGQjOkea8Tjgbe54TZOSceHbDbG0a+JXc7iFcakdX3jpBMIxyVH8MdF
	WWrTjCWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCGd-00000003bH3-2Ozs;
	Sun, 06 Dec 2026 13:27:03 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCGa-00000003bGY-18rt;
	Sun, 06 Dec 2026 13:27:01 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALTir347196;
	Sun, 6 Dec 2026 13:26:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=xJBZTqoOjG4OKzJXZafBpP+qHVmPr/d8hfj
	NXGREn9E=; b=MzNrlcdqLIkfjQYir2rTVTixOnj32PedcQhHZXssNpar0CgsYLD
	iCVHYqMJv9/kAhd7IsclKFzCK6IA7SlEx4r4hvbRxgdFNqXtqTwNtAEUvZA1+609
	cCIBfYwuzA8CgrMaZFV3M0UC6xFdx2+lLN+AdourTQc14NHPq4RxhQBRAa8kuu58
	qTqgP4bCBeiLtzV6MxEi6FvQ4kvVFqBqeDdRPmXzWnaK+saZG1KsYGTNTFXhXh2R
	W/+hn+r0nmlPGrHwNgstl9rkQ0zkcUx5ZPzbS0bBmejzpTRyEnvFyYTXpLnJzj5b
	AxXkIzcxaMYdDhiBsPgdLHvQ2jVJ8ENThow==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc3mj6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 13:26:48 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6DQjHs1703824;
	Sun, 6 Dec 2026 13:26:45 GMT
Received: from hu-devc-blr-u24-a.qualcomm.com (hu-anuppate-blr.qualcomm.com [10.131.36.165])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B6DQjIt1703818
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 13:26:45 +0000 (GMT)
Received: by hu-devc-blr-u24-a.qualcomm.com (Postfix, from userid 486687)
	id 1041D248CE; Sun,  6 Dec 2026 18:56:45 +0530 (+0530)
From: Anup Patel <anup.patel@oss.qualcomm.com>
To: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Atish Patra <atish.patra@linux.dev>,
        Andrew Jones <andrew.jones@linux.dev>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Anup Patel <anup@brainfault.org>,
        kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        Kyle Zeng <kylebot@openai.com>, stable@vger.kernel.org,
        Sean Christopherson <seanjc@google.com>,
        Anup Patel <anup.patel@oss.qualcomm.com>
Subject: [PATCH 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock when yielding
Date: Sun,  6 Dec 2026 18:56:16 +0530
Message-ID: <20261206132617.1644596-1-anup.patel@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA0MSBTYWx0ZWRfXwNf9idwY/5i1
 EBDRs3RC1KTBiixSRdZ9dcuU8RmbEKPaTBQtfRwi5MEre4AZCBymthWUq0piA3JH8Ry+ASoPR2U
 /Zz/JZUMeLBw8d+bnw7cWbWy7cepsO4=
X-Proofpoint-ORIG-GUID: vKOzmjdpidibEnnqh2TBQevUjVx0zCBi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA0MSBTYWx0ZWRfX7QPgH4K2eC28
 dcx03wOYBEyRpZCchbuptkrSwKXu5uI+LYij5pLHQGSD4Xj4k93qiQoO8xvJPJozNiJx1kg8T24
 U3C7UMbcKdw7XtH3vTVZGt909kGxb8WRl+Ns9AXcsnurdBhkCOyQRL+bJH+Q3Vj16B00Fd+AcJD
 rCifmdkmTC/EL2L0ptQWnPX2gnkXXrTtA9kLrS6DKBGOtrh0vE6yc/YlEjru0YTa43ssFeqKkv4
 Gli2wecKmeYFVHiB9igu7XOvVUByl6PVxPksElvH53uOWR9LYC7Ugui15bTwIKTgq1prTdJj8lT
 ZRjwpptyL1hUHDACK6WC5gALttttQihTWAmSmfuzInvMUgIi0fpCfCrJ+5Mqa+a3qmmVjkKZkdo
 HTEuX4Q+y9lPHiG89sGVWvny7hH+/9dzJhrxxkcG1FCRC4fyad9fzhQjZjsGQE2QGW8OmsTAkRN
 6srHuQmOPpKoBGBDcSQ==
X-Proofpoint-GUID: vKOzmjdpidibEnnqh2TBQevUjVx0zCBi
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b156298 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=LG5T7v2SAAAA:8 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8
 a=EUspDBNiAAAA:8 a=rQTk-zmjUJhGw42WgNsA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1011 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_052700_488833_F96C8023 
X-CRM114-Status: GOOD (  11.85  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kyle Zeng <kylebot@openai.com>

When unmapping a GPA range, flush TLBs for the processed GPA range *before*
dropping mmu_lock. The ENTIRE point of holding mmu_lock is to ensure other
MMU operations will either see the present stage-2 PTEs, or can rely on any
references to the old PTEs being fully zapped.

E.g. if a MMU notifier invalidation event runs while the zapping task
has dropped mmu_lock and yielded, then the MMU notifier task observe
the missing PTE and return without issuing its own TLB flush, resulting
in a use-after-free (if the to-be-invalidated page was freed or moved).

Fixes: 60aa6734f542 ("RISC-V: KVM: Batch stage-2 TLB flushes")
Cc: stable@vger.kernel.org
Signed-off-by: Kyle Zeng <kylebot@openai.com>
[sean: rewrite changelog and drop the comment]
Signed-off-by: Sean Christopherson <seanjc@google.com>
[anup: updated kvm_riscv_mmu_iounmap()]
Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>
---
 arch/riscv/kvm/gstage.c | 9 ++++++++-
 arch/riscv/kvm/mmu.c    | 5 ++---
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
index 241f4c19ca18..8e011fe74977 100644
--- a/arch/riscv/kvm/gstage.c
+++ b/arch/riscv/kvm/gstage.c
@@ -480,8 +480,15 @@ bool kvm_riscv_gstage_unmap_range(struct kvm_gstage *gstage,
 		 * If the range is too large, release the kvm->mmu_lock
 		 * to prevent starvation and lockup detector warnings.
 		 */
-		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < end)
+		if (!(gstage->flags & KVM_GSTAGE_FLAGS_LOCAL) && may_block && addr < end &&
+		    (need_resched() || rwlock_needbreak(&gstage->kvm->mmu_lock))) {
+			if (flush) {
+				kvm_flush_remote_tlbs_range(gstage->kvm, start >> PAGE_SHIFT,
+							    (addr - start) >> PAGE_SHIFT);
+				flush = false;
+			}
 			cond_resched_rwlock_write(&gstage->kvm->mmu_lock);
+		}
 	}
 
 	return flush;
diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index e92d564f9c77..aa42876ce487 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -94,11 +94,10 @@ void kvm_riscv_mmu_iounmap(struct kvm *kvm, gpa_t gpa, unsigned long size)
 
 	write_lock(&kvm->mmu_lock);
 	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
-	write_unlock(&kvm->mmu_lock);
-
 	if (flush)
 		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
 					    size >> PAGE_SHIFT);
+	write_unlock(&kvm->mmu_lock);
 }
 
 static bool need_topup_split_caches_or_resched(struct kvm *kvm, int count)
@@ -211,10 +210,10 @@ void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
 
 	write_lock(&kvm->mmu_lock);
 	flush = kvm_riscv_gstage_unmap_range(&gstage, gpa, size, false);
-	write_unlock(&kvm->mmu_lock);
 	if (flush)
 		kvm_flush_remote_tlbs_range(kvm, gpa >> PAGE_SHIFT,
 					    size >> PAGE_SHIFT);
+	write_unlock(&kvm->mmu_lock);
 }
 
 static void mmu_split_memory_region(struct kvm *kvm, int slot)
-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

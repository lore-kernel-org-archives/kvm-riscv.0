Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F9F606A692
	for <kvm-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 14:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=At9ch4D7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=QgW4+5NQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hrVj4LUHruOB+Xiv9wHqNoAaQF4cKXNIMadI2b2I4Mc=; b=At9ch4D7bFo6LLFJ61cFr0ikiM
	F5TzBcrgAwGolrFnXnLOEpFgMv/Nr9w1fGrxGwZoKNp4o84HkW14CBDlB7gaf3lXC9zzSCMHOqBBm
	lVRspIj2islz8nd8YPkbbrOKbCWnE58664Ay01RqLkSSJqrzu3LtqxomGUJRSO4wFv9HraGt47bjM
	tgDBMpxwTtBJ9GGiVhqIPmrE/gsxyP8zD+5mEhdQGQ8GiuFuxmqIOW/G6slzLjf+dX8KfY2JnXM2f
	4Isad698IJdv87mHXIi80smXmzRatvQwaMVcoZxesB3h5RL3mmW5wFf6kKZpzhO8+E4OUhWAUjdnW
	bn+XpsIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIBu-00000006Mgl-1XH0;
	Sun, 20 Dec 2026 14:47:14 +0000
Received: from out30-112.freemail.mail.aliyun.com ([115.124.30.112])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIBn-00000006MZx-1l7z;
	Sun, 20 Dec 2026 14:47:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797778022; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=8GW1jBfNuzaeDfYeiRLveSJqeA1Tn3fkcb4GLihF1qM=;
	b=QgW4+5NQDfrK309AMRnbBHqIaNP12sUNlgg4+aK7OJo+fBFXo4lrGPf/rbR8pJMRkoxMExeXkFygyxIuW6X9WWLSJhtl1eHTgyGfzulj720kBP1GLSe+DeeYjAmxS1v9w/mtmpyhPOCJLuILdUtFRetaVlnUBa8V6ytkANWtMB0=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XHiyi7F_1797778019;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XHiyi7F_1797778019 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 22:47:00 +0800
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
Subject: [RFC PATCH 3/7] RISC-V: KVM: Support larger SBI state registers in ONE_REG
Date: Sun, 20 Dec 2026 22:46:30 +0800
Message-Id: <20261220144634.46306-4-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
References: <20261220144634.46306-1-fangyu.yu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_064707_921561_8703DF41 
X-CRM114-Status: GOOD (  10.89  )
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

The SBI ONE_REG helpers use temporary scalars of up to eight bytes,
although the extension callbacks already accept a buffer and its
length. SBI PMU migration needs 32 bytes per counter and 64 bytes
for the global state of each vCPU.

Let extensions opt in to larger registers with max_state_reg_size.
Keep the eight-byte default and check both the extension limit and
the 64-byte buffer size before accessing user memory. Each extension
still checks the exact size of its registers.

Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
---
 arch/riscv/include/asm/kvm_vcpu_sbi.h |  2 +
 arch/riscv/kvm/vcpu_sbi.c             | 73 ++++++++-------------------
 2 files changed, 24 insertions(+), 51 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_vcpu_sbi.h b/arch/riscv/include/asm/kvm_vcpu_sbi.h
index f01a2860c751..bbbf420b3025 100644
--- a/arch/riscv/include/asm/kvm_vcpu_sbi.h
+++ b/arch/riscv/include/asm/kvm_vcpu_sbi.h
@@ -64,6 +64,8 @@ struct kvm_vcpu_sbi_extension {
 	void (*validate)(struct kvm_vcpu *vcpu);
 
 	unsigned long state_reg_subtype;
+	/* Maximum state register size in bytes. Zero retains the u64 limit. */
+	unsigned long max_state_reg_size;
 	unsigned long (*get_state_reg_count)(struct kvm_vcpu *vcpu);
 	int (*get_state_reg_id)(struct kvm_vcpu *vcpu, int index, u64 *reg_id);
 	int (*get_state_reg)(struct kvm_vcpu *vcpu, unsigned long reg_num,
diff --git a/arch/riscv/kvm/vcpu_sbi.c b/arch/riscv/kvm/vcpu_sbi.c
index 1c4f874368fb..bd2e3d6a6d08 100644
--- a/arch/riscv/kvm/vcpu_sbi.c
+++ b/arch/riscv/kvm/vcpu_sbi.c
@@ -450,8 +450,9 @@ int kvm_riscv_vcpu_reg_indices_sbi(struct kvm_vcpu *vcpu, u64 __user *uindices)
 	return count;
 }
 
-static const struct kvm_vcpu_sbi_extension *kvm_vcpu_sbi_find_ext_withstate(struct kvm_vcpu *vcpu,
-									    unsigned long subtype)
+static const struct kvm_vcpu_sbi_extension *
+kvm_vcpu_sbi_find_ext_withstate(struct kvm_vcpu *vcpu, unsigned long subtype,
+				unsigned long size)
 {
 	struct kvm_vcpu_sbi_context *scontext = &vcpu->arch.sbi_context;
 	const struct kvm_riscv_sbi_extension_entry *entry;
@@ -464,6 +465,7 @@ static const struct kvm_vcpu_sbi_extension *kvm_vcpu_sbi_find_ext_withstate(stru
 
 		if (ext->get_state_reg_count &&
 		    ext->state_reg_subtype == subtype &&
+		    size <= (ext->max_state_reg_size ?: sizeof(u64)) &&
 		    scontext->ext_status[entry->ext_idx] == KVM_RISCV_SBI_EXT_STATUS_ENABLED)
 			return ext;
 	}
@@ -471,6 +473,9 @@ static const struct kvm_vcpu_sbi_extension *kvm_vcpu_sbi_find_ext_withstate(stru
 	return NULL;
 }
 
+/* SBI state callbacks can access scalars or larger, naturally aligned records. */
+#define SBI_STATE_REG_MAX_SIZE	KVM_REG_SIZE(KVM_REG_SIZE_U512)
+
 int kvm_riscv_vcpu_set_reg_sbi(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg)
 {
 	unsigned long __user *uaddr =
@@ -480,40 +485,23 @@ int kvm_riscv_vcpu_set_reg_sbi(struct kvm_vcpu *vcpu, const struct kvm_one_reg *
 					    KVM_REG_RISCV_SBI_STATE);
 	const struct kvm_vcpu_sbi_extension *ext;
 	unsigned long reg_subtype;
-	void *reg_val;
-	u64 data64;
-	u32 data32;
-	u16 data16;
-	u8 data8;
-
-	switch (KVM_REG_SIZE(reg->id)) {
-	case 1:
-		reg_val = &data8;
-		break;
-	case 2:
-		reg_val = &data16;
-		break;
-	case 4:
-		reg_val = &data32;
-		break;
-	case 8:
-		reg_val = &data64;
-		break;
-	default:
-		return -EINVAL;
-	}
+	unsigned long size = KVM_REG_SIZE(reg->id);
+	u64 reg_val[SBI_STATE_REG_MAX_SIZE / sizeof(u64)];
 
-	if (copy_from_user(reg_val, uaddr, KVM_REG_SIZE(reg->id)))
-		return -EFAULT;
+	if (size > sizeof(reg_val))
+		return -EINVAL;
 
 	reg_subtype = reg_num & KVM_REG_RISCV_SUBTYPE_MASK;
 	reg_num &= ~KVM_REG_RISCV_SUBTYPE_MASK;
 
-	ext = kvm_vcpu_sbi_find_ext_withstate(vcpu, reg_subtype);
+	ext = kvm_vcpu_sbi_find_ext_withstate(vcpu, reg_subtype, size);
 	if (!ext || !ext->set_state_reg)
 		return -EINVAL;
 
-	return ext->set_state_reg(vcpu, reg_num, KVM_REG_SIZE(reg->id), reg_val);
+	if (copy_from_user(reg_val, uaddr, size))
+		return -EFAULT;
+
+	return ext->set_state_reg(vcpu, reg_num, size, reg_val);
 }
 
 int kvm_riscv_vcpu_get_reg_sbi(struct kvm_vcpu *vcpu, const struct kvm_one_reg *reg)
@@ -525,42 +513,25 @@ int kvm_riscv_vcpu_get_reg_sbi(struct kvm_vcpu *vcpu, const struct kvm_one_reg *
 					    KVM_REG_RISCV_SBI_STATE);
 	const struct kvm_vcpu_sbi_extension *ext;
 	unsigned long reg_subtype;
-	void *reg_val;
-	u64 data64;
-	u32 data32;
-	u16 data16;
-	u8 data8;
+	unsigned long size = KVM_REG_SIZE(reg->id);
+	u64 reg_val[SBI_STATE_REG_MAX_SIZE / sizeof(u64)] = {};
 	int ret;
 
-	switch (KVM_REG_SIZE(reg->id)) {
-	case 1:
-		reg_val = &data8;
-		break;
-	case 2:
-		reg_val = &data16;
-		break;
-	case 4:
-		reg_val = &data32;
-		break;
-	case 8:
-		reg_val = &data64;
-		break;
-	default:
+	if (size > sizeof(reg_val))
 		return -EINVAL;
-	}
 
 	reg_subtype = reg_num & KVM_REG_RISCV_SUBTYPE_MASK;
 	reg_num &= ~KVM_REG_RISCV_SUBTYPE_MASK;
 
-	ext = kvm_vcpu_sbi_find_ext_withstate(vcpu, reg_subtype);
+	ext = kvm_vcpu_sbi_find_ext_withstate(vcpu, reg_subtype, size);
 	if (!ext || !ext->get_state_reg)
 		return -EINVAL;
 
-	ret = ext->get_state_reg(vcpu, reg_num, KVM_REG_SIZE(reg->id), reg_val);
+	ret = ext->get_state_reg(vcpu, reg_num, size, reg_val);
 	if (ret)
 		return ret;
 
-	if (copy_to_user(uaddr, reg_val, KVM_REG_SIZE(reg->id)))
+	if (copy_to_user(uaddr, reg_val, size))
 		return -EFAULT;
 
 	return 0;
-- 
2.50.1


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

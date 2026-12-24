Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0C7606A338
	for <kvm-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 10:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uygmkEz1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxPZriui
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mkafXOAUVOlB8X5zt6Yh32P/Tq+GxZK/tNouVeIZf1k=; b=uygmkEz1ymYDjxDQ/XKfoDVpQ7
	dbea8WHhlWqR7I2dt9lg4o7FG8YpuQ9DmZ5L88qVJVzrIUzP3jF+aIWmrDLnR/oqL2Oj1I0E2PPzq
	oC7p87zdyk5AZm0Vypu6KpEHDfWpwrlwSqUuPCIC5Z/YolpJYOxjNf1W39EQ1F3GaxUQLrZw8L+t7
	7SnjcuwywNzDDlNfqQKzlsrnkHvVZ37LsxakpsdQAPHHwklIf1IKacXVzDo3Ro2o8+wRoAcqIMlRM
	X2E0I04L8iWrlNSELpuDIOj9v4qnmtOJTAqfVLu2O3UMMM2e+1tD05IcywKy3vYIcoyIZcvbmQ7Lx
	t9Y5tZ2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgg3s-0000000EtZp-2tdR;
	Thu, 24 Dec 2026 10:28:40 +0000
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgg3p-0000000EtZ5-2Kax
	for kvm-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 10:28:38 +0000
Received: by mail-dy1-x132e.google.com with SMTP id 5a478bee46e88-38a3a7cb097so5282584eec.0
        for <kvm-riscv@lists.infradead.org>; Thu, 24 Dec 2026 02:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108117; x=1798712917; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hUQnbGLOJ+/vX96+0CaXPq6qw7vqVe0c5BK8FHyKWto=;
        b=lxPZriuirqI/zVJoHbaGGOz6to1fev42ECDc4hauCkPb5hAqLRj5nukOGGooABVPmT
         jWEzVDAlv90ilsfgIUHyoqbWrDC27ApR5B99htNqLzWvkq/NGnnYbfwXDkRYm6Ujl6s7
         +ltPJmKOGblm8cLXZBCpAPctWc3+KL+9I+QyKN0vMJNo3XFROjHtpU1LUWDK0tsvglPQ
         bIWDodcQdx7mXGxjxl2sgqS0f0kSxiamhYIllWiEmoFrxqVr9CYu9jooUV65zADCRP21
         Qt94x6+PlsmAw4HGLI9ddIKiJPmm9iEBhZbye6eqCyLMs2BnWtkXp20T7sDL7jpU4hbl
         keQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108117; x=1798712917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hUQnbGLOJ+/vX96+0CaXPq6qw7vqVe0c5BK8FHyKWto=;
        b=s2fqv/4vpk56OYXOsDr7stJ9XMCG7U83G/AV70XvM235okjkvo99ruQPX/+hxQAFn/
         lKmpSzRbe08nLAz9wCh9N73zDqvV4LiX3HgA1ya/BiMHmH5UKM3Bt3R4x6iUwFex4mMZ
         +qEdMsVkud4Lw1vusQUPUs0xX4opTZSuNIMGv0cofeXiSTUzdlDKEdba7OKD1yZgZ/c7
         clI22xm4bJoiov0mwpZrn8qpDy5SC+la+1u9TZZ/IxKtmi4asfH8Ob9XaXtPNaB42/0R
         kPYB26Ujk3lTcXGU7DXCz7Pwxwkjegd38E6FpT905Zc8DwouT6kBD/UrCIDrOWX5SqdN
         6AAg==
X-Forwarded-Encrypted: i=1; AL+hErEwa36EXE2HYQcZJ7wnbZG41a3otHcA3sHx4qdiDhHhxQuATQyP7NIkLoEHKID4hnosOK4An8Q9agM=@lists.infradead.org
X-Gm-Message-State: AB4q+uFPSgMmUEfIuf+Oyre5G7fCYGe2zsNonvabli6pe8Y9KYiwLu/S
	SUFYlZj0vN2WRK8Bi0rX/MhJks0Rkd/MpigG132mowWBIvFzm4Ug3Et3
X-Gm-Gg: AZFdTZcvOKDkGhAMXz3u2MybADOTKWmAiAH25lrt8DWOxicpiqTiWJYkIoknad15ccn
	YfSXyYzkEDW5FOzgcz1MjhdVjGnWWb9htWJDXzhw6e9uVB9yQYCbK4W67UeoYoRKVPhhOiZBTcY
	Akti5ijrDfe9YNv9rz6sJf6URc/ZkpI2qMBWkOoj/XXRyvVj0lRixk1I6t6EltM6n5q6rV/5wMR
	jIgKt0PHQ/+mDVtmw6RBdCjXnL4YH+sq+LUAXPNANDK5jVQkIUyOUbjih88ZKcP4bSzUE5BGicV
	AkvQoZXSvMMKmmc1oDleziOykoJu2mao2VvuwJVU2SAi+hJElsRA4YLJ1iEKOpUAlsI2jaAQ67e
	LOZx67BZ5xDOfeJkIX/Cugly7AimitF9NoUUSanTGBz2ORHbcp+HCHvf5hPBMqm5bKg+BOtifV7
	85gbh+QstzUtSvidvILShtrUboTPzS4lhsjpr79HsLD/g2bYUvU4reZoifuxYAOA+4ZjrlSvdV7
	XhV7lte5vh+DWXOTqvMc1kERxmGemj2LLfcG60mnxln7JTju8LDOxD4b6nIzuODCGev5ewnvzt9
	s/vPRfl9mdNq2L4bR985+PS/cw1rNKLagMHrQgcnJcOIBljoq14XUg3ywvzgVxRIYTDDZPHaSu1
	sbcs4D18noesf2BfPHeFzMl5MlzSiENlPVrHRC9zpsoS4bfDMHSmFPckWSxulnQ==
X-Received: by 2002:a05:7300:1158:10b0:38d:2282:5d9b with SMTP id 5a478bee46e88-38d22825e5bmr1047344eec.20.1798108116673;
        Thu, 24 Dec 2026 02:28:36 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm16305497eec.16.2026.12.24.02.28.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:28:36 -0800 (PST)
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
Subject: [PATCH] RISC-V: KVM: Disable vector instructions when userspace disables V
Date: Thu, 24 Dec 2026 19:28:19 +0900
Message-ID: <20261224102819.4149585-1-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_022837_598664_94760A40 
X-CRM114-Status: GOOD (  13.27  )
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

KVM resets the FP state of the vCPU when userspace changes its ISA, but
not the vector state.  If userspace disables V, sstatus.VS stays enabled
and the guest can still use vector instructions.  But KVM doesn't load the
vector registers of a vCPU without V, so the guest sees what the host left
in them.

Set sstatus.VS according to the new ISA too.  Do it in a new function that
kvm_riscv_vcpu_vector_reset() also uses, because the vector registers must
keep the values that userspace may have set before.

An AI assistant was used to find the bug and to write the fix.

Fixes: 0f4b82579716 ("riscv: KVM: Add vector lazy save/restore support")
Cc: stable@vger.kernel.org
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested under QEMU: vector instructions now trap in a guest without V, and
vector registers set by userspace survive the change of another extension.
The get-reg-list selftest passes.  Stable kernels need a small backport.

I'll send a reproducer to the maintainers privately.

 arch/riscv/include/asm/kvm_vcpu_vector.h |  5 +++++
 arch/riscv/kvm/vcpu_onereg.c             |  2 ++
 arch/riscv/kvm/vcpu_vector.c             | 19 ++++++++++++++-----
 3 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/include/asm/kvm_vcpu_vector.h b/arch/riscv/include/asm/kvm_vcpu_vector.h
index 50d4789b9c..ca165a9c3d 100644
--- a/arch/riscv/include/asm/kvm_vcpu_vector.h
+++ b/arch/riscv/include/asm/kvm_vcpu_vector.h
@@ -26,6 +26,7 @@ static __always_inline void __kvm_riscv_vector_restore(struct kvm_cpu_context *c
 	__riscv_v_vstate_restore(&context->vector, context->vector.datap);
 }
 
+void kvm_riscv_vcpu_vector_update_vs(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_vector_reset(struct kvm_vcpu *vcpu);
 void kvm_riscv_vcpu_guest_vector_save(struct kvm_cpu_context *cntx,
 				      unsigned long *isa);
@@ -59,6 +60,10 @@ static __always_inline void __kvm_riscv_vector_restore(struct kvm_cpu_context *c
 {
 }
 
+static inline void kvm_riscv_vcpu_vector_update_vs(struct kvm_vcpu *vcpu)
+{
+}
+
 static inline void kvm_riscv_vcpu_vector_reset(struct kvm_vcpu *vcpu)
 {
 }
diff --git a/arch/riscv/kvm/vcpu_onereg.c b/arch/riscv/kvm/vcpu_onereg.c
index f16e25098a..d159d17dcd 100644
--- a/arch/riscv/kvm/vcpu_onereg.c
+++ b/arch/riscv/kvm/vcpu_onereg.c
@@ -133,6 +133,7 @@ static int kvm_riscv_vcpu_set_reg_config(struct kvm_vcpu *vcpu,
 				  (reg_val & KVM_RISCV_BASE_ISA_MASK);
 			vcpu->arch.isa[0] = reg_val;
 			kvm_riscv_vcpu_fp_reset(vcpu);
+			kvm_riscv_vcpu_vector_update_vs(vcpu);
 		} else {
 			return -EBUSY;
 		}
@@ -515,6 +516,7 @@ static int riscv_vcpu_set_isa_ext_single(struct kvm_vcpu *vcpu,
 		else
 			return -EINVAL;
 		kvm_riscv_vcpu_fp_reset(vcpu);
+		kvm_riscv_vcpu_vector_update_vs(vcpu);
 	} else {
 		return -EBUSY;
 	}
diff --git a/arch/riscv/kvm/vcpu_vector.c b/arch/riscv/kvm/vcpu_vector.c
index fefc2857f7..dba19c94df 100644
--- a/arch/riscv/kvm/vcpu_vector.c
+++ b/arch/riscv/kvm/vcpu_vector.c
@@ -18,22 +18,31 @@
 #include <asm/vector.h>
 
 #ifdef CONFIG_RISCV_ISA_V
-void kvm_riscv_vcpu_vector_reset(struct kvm_vcpu *vcpu)
+/* Enable or disable the vector unit of the guest according to its ISA */
+void kvm_riscv_vcpu_vector_update_vs(struct kvm_vcpu *vcpu)
 {
-	unsigned long *isa = vcpu->arch.isa;
 	struct kvm_cpu_context *cntx = &vcpu->arch.guest_context;
 
 	cntx->sstatus &= ~SR_VS;
+	if (riscv_isa_extension_available(vcpu->arch.isa, V))
+		cntx->sstatus |= SR_VS_INITIAL;
+	else
+		cntx->sstatus |= SR_VS_OFF;
+}
+
+void kvm_riscv_vcpu_vector_reset(struct kvm_vcpu *vcpu)
+{
+	unsigned long *isa = vcpu->arch.isa;
+	struct kvm_cpu_context *cntx = &vcpu->arch.guest_context;
 
 	cntx->vector.vlenb = riscv_v_vsize / 32;
 
 	if (riscv_isa_extension_available(isa, V)) {
-		cntx->sstatus |= SR_VS_INITIAL;
 		WARN_ON(!cntx->vector.datap);
 		memset(cntx->vector.datap, 0, riscv_v_vsize);
-	} else {
-		cntx->sstatus |= SR_VS_OFF;
 	}
+
+	kvm_riscv_vcpu_vector_update_vs(vcpu);
 }
 
 static void kvm_riscv_vcpu_vector_clean(struct kvm_cpu_context *cntx)

base-commit: 113be58dcf981c1f50232eb808b242d2bd96bc50
-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C52606A338
	for <kvm-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 22:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nQmUTl3d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VsxOCizs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=dZkENJAQBWh8LYoEtnCf5f8KAWBY2NAIyXW/j+Smfqo=; b=nQmUTl3dSVlg9iC+VOs70WQ46G
	v/ERpxv0thKR0UkXGwAh0WBn1sqvGih/dwSLKbdJ093Ch6FztZ8lo4ltFNvp2MT8ad9bFIJMQd7z8
	j407eGBXvABthczLbe26CqxcWljP1noARqogv2FRUcLTnuy0pgqQTMy8e+bbc14+K2npz8TWQ289a
	bYnzG+XtDp7Wf/di1CQppBqpfWkVBCNx5sVv8l+rRpVwbH9yzaPL/1Qmlf/Y50l/PMuJQjlGjeTT9
	40klzI7ow6vewF9lex4Y7aFbr4G6wo2srn+naNq9PrQrJIA7X+3rZoWJcRxGDKyd1PyTGlcabwuxb
	lZgffwGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagx7-00000007c1Y-0OFA;
	Mon, 07 Dec 2026 22:12:57 +0000
Received: from mail-pl1-x645.google.com ([2607:f8b0:4864:20::645])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagx4-00000007c0g-1btS
	for kvm-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 22:12:55 +0000
Received: by mail-pl1-x645.google.com with SMTP id d9443c01a7336-2f040056fd0so1631035ad.1
        for <kvm-riscv@lists.infradead.org>; Mon, 07 Dec 2026 14:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681573; x=1797286373; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LVx9vxDlm1ckzX0g0jbZio4x3VbgP0rZelTz+C9l3HY=;
        b=VsxOCizsFqf4HqIg5vZ4UP2kEKtLX4jjmoNRqeuv/BhC824sklIRfNUmqw7TCL3sa1
         mN/q3wa3Ggg6aMYL4OlXs6E0DtZK2NwGKc1GbUS4F9i2d8EWlw+d7hkZrQ/WmfVaKSr7
         0PeKhvYNc3xT3iocTJHj3B+5hMklhL+rPFnozglLLOrtW6bGl+Pf3mkqDzxoiMb4ilfQ
         1rjY4TE5Bcb4sUTjDQF1lcq1zN6werr3GVQy1/K1es95R+kBW4g7f0iGUADFFmPvG3/y
         safpFrnqZljeqnrlVEaDNV83CsP2syZm0rgews2c6xXGadMl/CSLROcYlqOAgqTIwFW4
         9r2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681573; x=1797286373;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVx9vxDlm1ckzX0g0jbZio4x3VbgP0rZelTz+C9l3HY=;
        b=wLZ4/nJD6U83FtYJ698p3QI8Bf7395jgpX65CAdgfwdS1XzeqShIZTM56Fhc7pEt8H
         Yz94TUnioyMEelPcXrEd5R4uD1XyfB6iyui0pg6XQOXB66+Fo5GHHIEEw9beY0pOC56j
         zAZzgvNvxzDHKLD+uN6VafnYnZTXttu0tFmfmPzgtspFQ+cPYyoFACfox2ptnxK/nUpk
         r4fg1AXKnqpbafcphfM6cAojwwnQ6sWTvR9MO3yRV36ggjcrWl80yDnxlSI0g+fJp3OG
         2cCpTkLjtvWsu2Hq7x7O9IBYGBnu895jvCnNixMDwcl5jY9/pH+I9W7FXyRsTbNm//7L
         ZUcg==
X-Forwarded-Encrypted: i=1; AL+hErEvWIGp4dGS6bH5lS5vpfewAg5n1eM/j9eC92S8kf14l+Yb9uVESWwZr1XncCHUU4Xe1Te7tbi1+pw=@lists.infradead.org
X-Gm-Message-State: AB4q+uHMElHT5TG6Zzm+KJEem88qFXVZynSyWFtSF149d7bsBQSe8rIW
	yBQ7Ai0PJMRRnYkYXDzpHwbybsVYOa1FC5UQX9aXDBN0UPR/Bf49BqUIcOAH8jNingfkHVnc08C
	aBLBpOw==
X-Received: from plbll6.prod.google.com ([2002:a17:903:906:b0:2f3:bd0a:f7e3])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3901:b0:3b0:9409:6969
 with SMTP id 98e67ed59e1d1-3b84bd4c8a6mr468375a91.19.1796681572529; Mon, 07
 Dec 2026 14:12:52 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:01 -0800
In-Reply-To: <20261123113435.1170711-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261123113435.1170711-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668116742.58383.3478586518842826851.b4-ty@b4>
Subject: Re: [PATCH v3 0/3] KVM: Bound KVM_PRE_FAULT_MEMORY by the vCPU's
 dirty ring
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Isaku Yamahata <isaku.yamahata@intel.com>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Alexandru Elisei <alexandru.elisei@arm.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	Wei-Lin Chang <weilin.chang@arm.com>, Anup Patel <anup@brainfault.org>, 
	Atish Patra <atish.patra@linux.dev>, kvm-riscv@lists.infradead.org, 
	Will Deacon <will@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_141254_425815_36DD7DD6 
X-CRM114-Status: UNSURE (   7.83  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 11:34:32 +0000, Fuad Tabba wrote:
> Changes since v2 [1]:
>   - Added patch 2, which warns in api.rst against calling ioctls other
>     than KVM_RUN while an exit is pending. (Sean)
>   - Mentioned riscv as well as arm64 in patch 1's exit_reason
>     paragraph. (Lorenzo)
>   - Collected Lorenzo's Acked-by on patch 3. (thanks!)
> 
> [...]

Applied to kvm-x86 generic, thanks!

[1/3] KVM: Stop KVM_PRE_FAULT_MEMORY when the vCPU's dirty ring is full
      https://github.com/kvm-x86/linux/commit/7c3f1b0b771c
[2/3] KVM: Warn userspace against ioctls while an exit is pending
      https://github.com/kvm-x86/linux/commit/fc065602da61
[3/3] KVM: selftests: Test KVM_PRE_FAULT_MEMORY against a full dirty ring
      https://github.com/kvm-x86/linux/commit/0a4c6ef2d632

--
https://github.com/kvm-x86/linux/tree/next

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

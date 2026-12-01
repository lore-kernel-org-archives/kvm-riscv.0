Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D33606A329
	for <kvm-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 23:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HQa4L47r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sv3KaGYm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mDtfxd/gBz7gyaqIBW9fgKcSdQNnvoGTubObUpgUKdc=; b=HQa4L47rBG7zRWckmGuDuH7I1p
	edx6pB2fUPVKPbs4PRWhrWfQA9JGLzouNEbBtSCAab7m4M7iWgZoMYkABn2vrj5Bhc8vdDiq2C6BD
	4bQePxmXs74/KEnBq5IsLiiUw+TpKGivECyqW9aSE28Gha4ApqKjFx2ZDQk1JRfuJq/QoDc2c/7lU
	qq5jEef2AmABbYZG0USHU0dKc3zpnmsKfeUIrAEHK3o7z80aJ56BplV6LaWySt8bRmpFsNMYbKVMN
	nlIVT8DKfdO5cAZJ3W2SIA9JDaMtyUaNxh7KpETcFxjH4xQ0pJZAcbZPB05OmHUT7yQWuQzQojLOk
	5E8erhlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXKw-00000009fGF-28pq;
	Tue, 01 Dec 2026 23:32:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXKv-00000009fG0-0SOD;
	Tue, 01 Dec 2026 23:32:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9E2C2411B8;
	Tue,  1 Dec 2026 23:32:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECDC81F00897;
	Tue,  1 Dec 2026 23:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167956;
	bh=zDZmNGILwgpHCEXCQ75RmBAPtCeC1RIV6vUE+YvmTkQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Sv3KaGYmj3RHjKN73K8XksNX2ifNGI65EEbJhnMo+RAti1x7dW6ZhXOb6QLNQzyi/
	 Wd5buywkftnvSqK+BKo5NKdZ33uayrkxzxNznnbHriD79MuxFStMK2d9GptzR/e+GI
	 FfL5pQWS57rvpUjPaOZv0SWz6Xnkxr0K1Y9P8mXzeWApMpZvON+jE8pO3ePhYzJnIp
	 bkjdNnve+VIC2bY7K8QQVctoHixQU2dZMHxcCLzVk+13ZJCh8LoJmvKW7ab0ARwavP
	 B/69lUEAEq6atKvNx61DpdS5gxPbzkwEDwAOZ/ZaSXj1Z6cVzTexgeJ4lp+G+XO+do
	 +Ha1ADeQOoTLQ==
Date: Tue, 1 Dec 2026 16:32:35 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Samuel Holland <samuel.holland@sifive.com>
cc: Paul Walmsley <pjw@kernel.org>, Anup Patel <anup@brainfault.org>, 
    Atish Patra <atish.patra@linux.dev>, Palmer Dabbelt <palmer@dabbelt.com>, 
    linux-kernel@vger.kernel.org, kvm-riscv@lists.infradead.org, 
    linux-riscv@lists.infradead.org, Andy Chiu <tchiu@tenstorrent.com>
Subject: Re: [PATCH 1/3] riscv: Drop CONFIG_RISCV_ISA_V_DEFAULT_ENABLE
In-Reply-To: <20261007085126.222688-2-samuel.holland@sifive.com>
Message-ID: <44e09309-b110-9f03-778a-67ee6e41e5ba@kernel.org>
References: <20261007085126.222688-1-samuel.holland@sifive.com> <20261007085126.222688-2-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 7 Oct 2026, Samuel Holland wrote:

> The ability to prevent userspace from executing vector instructions was
> provided as a escape hatch for software that was broken by adding vector
> state to the signal context. This appears to be unused in practice, and
> creates confusion in the extension support returned by hwprobe(), as in
> this one special case an extension reported as present by hwprobe() is
> unusable.
> 
> Since we believe it is safe to always allow vector usage, start removing
> this functionality by dropping the Kconfig option. It is possible to get
> equivalent behavior by setting the sysctl at boot via the kernel command
> line, but that method will also soon be deprecated.
> 
> Signed-off-by: Samuel Holland <samuel.holland@sifive.com>

Thanks, queued for v7.5.


- Paul

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468E4606A33C
	for <kvm-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 00:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A1sEVTsn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmUqcMyV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dKRhQKdSFle2Yf00OU3hVlvkaQEDuW28Wq4k1QEJERk=; b=A1sEVTsnqrcYeyicLGO1jnw44q
	WQijfRZ70yewGIUuY3KnlQlGSze/tdHiJ7+RTn8jxfAnUFAlSsKxvGKRijpXLS3ec3b9qqrqQzxa6
	sAdfZlAyVaAbmcyxWzclwZ5Ufi1h8osWMk4W17X5elcMoDII0fxOBmPe2233IZR1B9nIpPN5lWARu
	K5cfO2Xzt0rtseTbG7FZWZXlq9uzXWe6YgDzayAiULodYw5dhyQMa7pksZ1xBJD0mfL6pAbX0csW2
	3C5w+JrxkRzdoAlALkSPAZM66E9ZlkMrm4NPvde4jTJtuXdSR54YJWwaT3DtLBY81EyG1ELGpVfZI
	vmKiea9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYUz-00000009p0q-4920;
	Wed, 02 Dec 2026 00:47:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYUy-00000009ozU-1CVt;
	Wed, 02 Dec 2026 00:47:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE2A3439CB;
	Wed,  2 Dec 2026 00:47:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB6BF1F00893;
	Wed,  2 Dec 2026 00:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796172423;
	bh=T2/mHTc74h39VwiyJ0Wz+sFhUcgTOoFsh6sQI3PIPm0=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=AmUqcMyVOvuukl1+9SBs7VpqDZll+r6jCCg6ddFXnOe/gLkKP7793TCtESgnRSTM6
	 wfYDFVWT7gqufgK709VfXhX2kBDxuEJoU+zeQHL/OAVK3ml8BSvHQojsneTMtzZ/1S
	 nJZiueCM2/dxZcTEbssPtO4kBqFiV0igneYoATMDbswwL39Wr4PgEMBP+Q8l84YwXI
	 Du6unWQSYBGM3RwGU3IQDSXEpULVdYVKRXwDvG17LbCeS46XirK02nJBb1kkExWo0I
	 JwTjFMnvtqss2/PYZzkQ17XceWOD7LhowNnn7leLtDzdNIefXpuTllI5dVuKGmtyx/
	 e94J2HF0qZBZw==
Date: Tue, 1 Dec 2026 17:47:02 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Paul Walmsley <pjw@kernel.org>
cc: Anup Patel <anup@brainfault.org>, 
    Samuel Holland <samuel.holland@sifive.com>, 
    Atish Patra <atish.patra@linux.dev>, Palmer Dabbelt <palmer@dabbelt.com>, 
    linux-kernel@vger.kernel.org, kvm-riscv@lists.infradead.org, 
    linux-riscv@lists.infradead.org, Andy Chiu <tchiu@tenstorrent.com>
Subject: Re: [PATCH 3/3] RISC-V: KVM: Decouple vector prctl state from VM
 ISA
In-Reply-To: <339ed7fc-99e0-3c1e-516a-12037dc04ffd@kernel.org>
Message-ID: <9620b652-aea2-9e07-878b-b47fcc746380@kernel.org>
References: <20261007085126.222688-1-samuel.holland@sifive.com> <20261007085126.222688-4-samuel.holland@sifive.com> <339ed7fc-99e0-3c1e-516a-12037dc04ffd@kernel.org>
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

On Tue, 1 Dec 2026, Paul Walmsley wrote:

> On Wed, 7 Oct 2026, Samuel Holland wrote:
> 
> > The ability to prevent userspace from executing vector instructions was
> > provided as a escape hatch for software that was broken by adding vector
> > state to the signal context. This was hooked up to KVM so a process that
> > could not use V in userspace also could not create a KVM VM with V in
> > the ISA.
> > 
> > Remove this connection as it does not really help with any compatibility
> > concerns. A VMM that does not understand V will not include it in the
> > virtual machine's ISA.
> > 
> > Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
> 
> I'd like to queue this one up for v7.5 along with the rest of the series.  
> Please let me know if you have any objections -

For the reasons described by Radim, I'm going to drop this one until 
Samuel or someone else has the chance to update the series.


- Paul

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

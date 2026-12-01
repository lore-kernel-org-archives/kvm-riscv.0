Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A91606A32A
	for <kvm-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 23:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SMowPIo0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rv0x9fOf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:Message-ID:
	In-Reply-To:Subject:cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hnwMbQd3sohhQnJ1547nK1LylSUrlsJxRhyv0t6Vuk0=; b=SMowPIo0eUs62hvTXX9DfVuWg/
	2h04+EU3a98vDHsqKsODcPEuNSc8MyZgR4/dRqLtUTg6yHnD0kP9KRLotqXGLHtjCbPoiGWTTShdt
	j8B0ObUTDYfF3uuq5YZihjABmGV06rIXAWLL3FfI2eTU5nKwymfJqxVhlnswA8S0p4PZ/8b+nx4mU
	dKz0xl0Fag8rlyWGm68PJU7BrhVLFt8yLp7FwKdIbWzDKlN6/qsIxMUJ1KYkte/WziKxEBpO273fU
	/02HtoAKwxR8RZprno2cG9rUw9r68iYG+l9VlV5ArC0hyGavPCuRwCV9ZO8YWaH7Nelnwt0XbavjL
	XlaxEwyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXMY-00000009fqO-1NnP;
	Tue, 01 Dec 2026 23:34:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXMX-00000009fq0-0a4p;
	Tue, 01 Dec 2026 23:34:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 92C9C60F5F;
	Tue,  1 Dec 2026 23:34:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A67851F00926;
	Tue,  1 Dec 2026 23:34:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796168056;
	bh=iSeFX/GG4jR2J9HSbtZcJE7aGhpHBluT0QMRk4o3i8w=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Rv0x9fOfqtG4VTCzWXZO8b26pkaI6GnVcZqUs/0C260wBWusPMApwRsQ0PubWjU3/
	 cjLu6RxgrWDhL8Yo1MheqXOPu1+6Z/i0WueKbp1sA/mZOV3rAT11Db7jeFrGHzgWId
	 X1kdEfL8WoNBO+YR7q+TRJhu4GffIpchtO+stzQRBHJp1PBixFmkiWCk/zvWU61gwG
	 aveG2/VfG15uWK/Hoxy342qdABBluOJ7lOV4fBKrBF/ghsh4VBVozsVdYqXFwp2C16
	 XkAYbR1j5nTfG0BlJ7r/fgNW11ybLT6hvJhQUnU6IBryEMN7d2OlWZ/VG74pCZowkf
	 5qFV0EpbWWPBw==
Date: Tue, 1 Dec 2026 16:34:15 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Anup Patel <anup@brainfault.org>
cc: Paul Walmsley <pjw@kernel.org>, Samuel Holland <samuel.holland@sifive.com>, 
    Atish Patra <atish.patra@linux.dev>, Palmer Dabbelt <palmer@dabbelt.com>, 
    linux-kernel@vger.kernel.org, kvm-riscv@lists.infradead.org, 
    linux-riscv@lists.infradead.org, Andy Chiu <tchiu@tenstorrent.com>
Subject: Re: [PATCH 3/3] RISC-V: KVM: Decouple vector prctl state from VM
 ISA
In-Reply-To: <20261007085126.222688-4-samuel.holland@sifive.com>
Message-ID: <339ed7fc-99e0-3c1e-516a-12037dc04ffd@kernel.org>
References: <20261007085126.222688-1-samuel.holland@sifive.com> <20261007085126.222688-4-samuel.holland@sifive.com>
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

Hi Anup,

On Wed, 7 Oct 2026, Samuel Holland wrote:

> The ability to prevent userspace from executing vector instructions was
> provided as a escape hatch for software that was broken by adding vector
> state to the signal context. This was hooked up to KVM so a process that
> could not use V in userspace also could not create a KVM VM with V in
> the ISA.
> 
> Remove this connection as it does not really help with any compatibility
> concerns. A VMM that does not understand V will not include it in the
> virtual machine's ISA.
> 
> Signed-off-by: Samuel Holland <samuel.holland@sifive.com>

I'd like to queue this one up for v7.5 along with the rest of the series.  
Please let me know if you have any objections -


- Paul

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

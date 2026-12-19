Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB51606A32F
	for <kvm-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 21:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cwh/Wfcv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bohe/zG0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CT/lcZeH91VrWF0Ek+fybNtZPX7R0rhx49mQVSzuBik=; b=Cwh/WfcvycVpu9AzQyGYNeC+gD
	iRn/I3oaf684RsvGPLST5tAlw6NL6K8Z5/QoDhTyDLZ6xm5kdFLghYbw/FrhioHOm2j02SAJNtbPe
	f/J/ZAqfeVHtrS4/AtX64mGwPQdn2Ofkc6Dc+/qOJhzhxLyHfui7tGnvHdWS7opTx15k8x597uOnN
	87umcgCc1c9nZZ4V4Z0n8/OjltJyoIZ4ejZslAnfBfRmX3gZsrt5zUa9vuGNG9n/a/Iwg8k+y8ugv
	TlEIu1lWOGgd872L1lOnH3XYP08KudyLFazBGIFusN3in120WJhQsSFiMEZwXe5Qip7OoE83daNDI
	1LyUSXUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf1vd-00000005LHI-430I;
	Sat, 19 Dec 2026 21:25:21 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf1va-00000005LGP-1tMO
	for kvm-riscv@lists.infradead.org;
	Sat, 19 Dec 2026 21:25:21 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso26383415e9.0
        for <kvm-riscv@lists.infradead.org>; Sat, 19 Dec 2026 13:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797715516; x=1798320316; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1pdrj2d+Vag4aV7KPCn3y79gZ4HCbfNvg2vP9FcnMeI=;
        b=bohe/zG02H1QWM+Ac96VGn8/FrFzhRhpFtNKzcmnwYnv4413UzWg19J06BxknmEcN3
         gle2ySqIPxt/IvZGXHYG6wDwZJ5rvFpugwnzL8PxqpKxPe7h76lFgaU3BYPRdS8sCSK8
         1tv1fdQaKuCb0bECqDDBjOyHkumvOXKurcZ+ru9byFfkQxXY2FGTxjVGwMrVRH8ev7VB
         50XKQIiQyW1IUkRlpha9ARXEBUugP9T/lGxFXpwXQmDV8ZS6nFJIhHdvd5WtNnDZV5EK
         Ns2MJ1qBqeALR9TwW8PGzipweoW2foWeVlNMjDBOCmeOOoOsaQ2I95P5VKxDLgIJ67zc
         WXVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715516; x=1798320316;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1pdrj2d+Vag4aV7KPCn3y79gZ4HCbfNvg2vP9FcnMeI=;
        b=HlC5zTsl2BpsAkfVdPSSKm3QL25b/gL37x4Enzb5sQffCD1wMXHqBiXAcu8Oq95Cpd
         0BqI94i9MbOrI6v1A6dfd4kJCK43oxRJjLbHAP0m7cBVfOX/0eFHQc6bSRxRS4Xd065L
         C7gTUQActDJfPl9+f6FpnCOWFc3xlhDr+Nk/23fKexw20piFJKkaUwH69963wPZIR5NJ
         5BhnQ/VYtGFkTX33ueci/BownbCn9pXCqxfurWpM9wGRZ9gk5Loi9Q+hFxFOJQL0aWkq
         umFnnE8IUhx8mXgI8z3WQc63lK4zB6JjEqb0pIxC4I1J3GwWqdUGWe8pcJWAEjbQjFdv
         VSfA==
X-Forwarded-Encrypted: i=1; AL+hErGnvOtCkTUpeXqA0IHrD7/1qf8Do/gK0QNovJF+7xahneUqi6eioHNr8i+bRRkJ7/4el00Sf1tbkwY=@lists.infradead.org
X-Gm-Message-State: AB4q+uHxfz85aYHPiuA5e7e9MQmZJ45ilD+NOLBnKvekuAHs9bnkwW3q
	Y544NkXASI7a9Z4lniolvh497uquPdq5lQPi5gx4S9TxQn+LSpKQCH/6tCTALC1qQmw=
X-Gm-Gg: AZFdTZfXnEpqZXl7GFeYJjprhNWCM1yTvnALA81u5vjBvnKLhnPn7mSEdL5ZRyklat7
	6QsUOHBvIgbh9m3PXT6HaVujhokhbxOI70PcOrh4iq1dg8x7u9ztXDpuNxl6OOnKZNwq37WkIBC
	ek/0tdmV/Tsk48mw8E/UaurNs/mFWQVNnSzZ99sMnt68PUcUJyDFuoZTgqqRxJaUgTt/EdSDVqG
	m0NxYSr/ZSdeF6BA2zX/haH0OLWOjojMM/HcYtwR7DLR2A6/w+J7l6L6v8kFgsKnKnqMFzdLzwB
	Voze3z1z2qF00rWUV5cBk95o1irSkQH58h9vvPxVaZ4ybUMzkjFHyMcD0StizqPgOu/3dBg0Vpi
	7ECvOhnuXxbWpBdac1MZ+bFkdQKZ9+fSZ0HA4ghLps7hCT8AcU78iaeDLaICHSHI9eZcihY91UM
	WfhMNvy6gg+aWlACpeJHZTU94029lPVsijs7hAyuWX2uUCbtLeA8MB8iC/r4C/+75zZmghkbckz
	V/ZkSTAlI2DvBvBAZ6gCip6dnwIot+RQ1JxAwtUzLzeNAU/gXc6ngWP344IHUd2p81EB21Aizzu
	MWTzb4Ci8Ix0pJ0raAbf8iW7mFYbj1FvrzSTcnprt6Ff3WyFEOT2CEo=
X-Received: by 2002:a05:600c:3e0f:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bdb256ee77mr45135735e9.27.1797715516216;
        Sat, 19 Dec 2026 13:25:16 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09e25sm5892317f8f.7.2026.12.19.13.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:25:14 -0800 (PST)
Date: Sat, 19 Dec 2026 22:25:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>, 
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Anup Patel <anup@brainfault.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Atish Patra <atish.patra@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-next@vger.kernel.org, Nathan Chancellor <nathan@kernel.org>
Subject: Re: [REGRESSION, next] build failure in commit 664c6a508d93
Message-ID: <aybyQT_cgnMCVjXZ@monoceros>
References: <ayaW_d8BYlI9X970@monoceros>
 <cdad483b-fbde-48ea-8550-bae5194543a1@leemhuis.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <cdad483b-fbde-48ea-8550-bae5194543a1@leemhuis.info>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_132518_859932_B6C2E661 
X-CRM114-Status: GOOD (  19.14  )
X-Spam-Score: -2.1 (--)
X-BeenThere: kvm-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kvm-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kvm-riscv/>
List-Post: <mailto:kvm-riscv@lists.infradead.org>
List-Help: <mailto:kvm-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kvm-riscv>,
 <mailto:kvm-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============4407324732977023646=="
Sender: "kvm-riscv" <kvm-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============4407324732977023646==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="6ymlnkw57dkllogx"
Content-Disposition: inline


--6ymlnkw57dkllogx
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [REGRESSION, next] build failure in commit 664c6a508d93
MIME-Version: 1.0

Hi Thorsten,

On Sat, Dec 19, 2026 at 07:26:20PM +0100, Thorsten Leemhuis wrote:
> On 19.12.26 15:49, Uwe Kleine-K=C3=B6nig wrote:
> > starting with commit next-20261218~57^2~1 =3D 664c6a508d93 ("RISC-V: KV=
M:
> > Introduce gstage TLB flush and yield callbacks") (which is also in
> > next-20261217) a build failure is introduced for an ARCH=3Driscv allmod=
config build:
> >=20
> >   CC [M]  arch/riscv/kvm/mmu.o
> > arch/riscv/kvm/mmu.c: In function =E2=80=98kvm_arch_flush_shadow_memslo=
t=E2=80=99:
> > arch/riscv/kvm/mmu.c:210:14: error: unused variable =E2=80=98flush=E2=
=80=99 [-Werror=3Dunused-variable]
> >   210 |         bool flush;
> >       |              ^~~~~
> >=20
> > #regzbot introduced: 664c6a508d930cafd9d3c7d7d63d693eed30a180
>=20
> FWIW, there was an earlier report:
> https://lore.kernel.org/all/20261217183907.GA599975@ax162/

Ah, Nathan was more successfull in identifying the thread. (But that's a
bit strange though, the offending commit has "Author: Anup Patel" while
the patch in that thread is "From: Kyle Zeng" and has a Fixes line and
more people involved in the S-o-b chain. =F0=9F=A4=B7)

Thanks for identifying the duplicate.

It would be great if the commit log referenced the mail thread where it
originated.

> And Anup Patel afaics provided a rough patch for it here:
> https://lore.kernel.org/all/20261217183907.GA599975@ax162/
>=20
> Ciao, Thorsten
>=20
> #regzbot dup: https://lore.kernel.org/all/20261217183907.GA599975@ax162/
> #regzbot monitor: https://lore.kernel.org/all/20261217183907.GA599975@ax1=
62/
>=20
> > The commit originates from
> >=20
> > 	https://github.com/kvm-riscv/linux.git riscv_kvm_next
> >=20
> > and as of now is still in that branch.

And additionally that commit is part of
https://lore.kernel.org/all/CAAhSdy2LKvkjQ1ZjpsYQvNLbFZriboQfG5VwbOLGJZLBQ0=
eMyQ@mail.gmail.com/,
i.e. the KVM/riscv pull request by Anup to Paolo.

I'm surprised that a patch that makes a riscv allmodconfig build fail
makes it that far.

Best regards
Uwe

--6ymlnkw57dkllogx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsm9jYACgkQj4D7WH0S
/k6AzAf9FPxTHiVOwM3ErhEfp0M+G3sjuRkUehn+OgdVLfE+1HCkZwphpENeulq3
ZZqg5pDpfytI8/6M0kloAxcWEqD5tLTcmJ24gAJoqgnrhjvN7BDofHOW4OuMSifl
v6MfwswqwUIop8ozsGjZ7bQ1n497nN97BI1dlJ/Bn/dqRrjDgalVN9ojlrO38C1e
cn18GTY/Gr0tjdbUeKRCkGScVljLqsNTbw6xME8krmF0sY/knQMUbZ5BBQXPdz9u
5joaapm7DSxDNep7RvQ84/Zn7+7rTE7XAFJ3slkSyQcCL8QrArT4KMX4iCKAdNR1
FNJ0LKo9zyx5gWaDKPRB6VlyQrs+LQ==
=17zh
-----END PGP SIGNATURE-----

--6ymlnkw57dkllogx--


--===============4407324732977023646==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

--===============4407324732977023646==--


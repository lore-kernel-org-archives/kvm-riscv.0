Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23FD606A31F
	for <kvm-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 06:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zxMxd40U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vorjNaWh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hKJiHuyt038a+U1/0zqLo8bgwTEe/gFugcPM3qvVSwM=; b=zxMxd40UYeDBLcSgmfp5cxAMt5
	QdoHODxNfawOwsGb62GoREe2KNzGGALAWPnl1230zN71ZKIL8rvucvEle3hCw+uSx8wARAsrM3LMJ
	Dy1XvOJVgzphQpIQgIO5za6Qm92yl05c9ENapX208eYHCUiG8+rG/Z6D6OAbthJGQnICY55AqiGL3
	msaug0Y7BL+81cN6EDWnJ6JEa9dj8LKgyiUa9xkz35KbnuVh8Jpfv2C86/gxNUUK0KKRBwZgwFxCY
	Pt+aGDjOlz1SA2UrFNk9GIxEdcubzmWCqcr+/d+BYL1llyYDJhdKXxu9jHFra8QOHV29HzwYxJO8p
	UtpYs4Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSHT-00000004iLO-2AiW;
	Mon, 07 Dec 2026 06:32:59 +0000
Received: from mail-dy2-x09.google.com ([2607:f8b0:4864:36::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSHR-00000004iKs-1e88
	for kvm-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 06:32:58 +0000
Received: by mail-dy2-x09.google.com with SMTP id 5a478bee46e88-38741546de9so1297657eec.0
        for <kvm-riscv@lists.infradead.org>; Sun, 06 Dec 2026 22:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625177; x=1797229977; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JPGEdE81ZCBDL0zL3+IIo/7LniyxjL57oEZMoKUNtAw=;
        b=vorjNaWhTYCDyGi8QXRsTzE+p9/Lofo5L/87bcpc+al/fOU/ZUoSd8lASjpTBVOKvM
         pj/6pXm2fo+hoYmnBXpVBmfKHTbb1H67g3hSAfKKwW9149CWph5Cg9C4vWYJNfjzJRRB
         R9BnWpIT2YPDl+dUNk7ZpHjWcejuOAgRTAfT0nOlChe4t/JyWWI8rh3D9v06lhH0SYZk
         dFQ9ABvy9JJvP6x5awWbT1fqsQ/r0Q5uriKssTCqCmi7NJ/Ys3Jw8S5peRQBEDQwUIXk
         VTmNWXO45Oq98+iV7oALIetlpwk1HxJWbEMp/OgaihfpyKVGOXjONfUg81fZU6PIaJ1U
         I6dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625177; x=1797229977;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JPGEdE81ZCBDL0zL3+IIo/7LniyxjL57oEZMoKUNtAw=;
        b=aTqTIawwY0MFF8o5pXeHbIpy/cXYmDsnFeZ+6KELoLtygB7pvlkyFoWOs/HrIiWTFc
         a6/uL9VOZJrdSVDcJIy0OIrQBa2RRy8BPROz9SChJjO9mpNyKPuzxuIETgxmdWqJ9Apr
         Fms5uI+MZprBUa3S78WqRq58owufYi0T3clwHfURjAU/CTlOFXmv6O3q2yHyNZUu54QF
         lZ/7lc+HOhpmi9WZyGy2a3rRBLRT2Dd4Uo0+4dyI5hVtZI6UgMxSojYAcjkLyPcfkFqJ
         s+R9ZWO9NwgJxRf2ZpALG2ogzRR6+FQP3diujMKhg+E6eAlfQs98kE1kvKbk/AxfOA3K
         HGlw==
X-Forwarded-Encrypted: i=1; AL+hErECo0SSZZLwo0IwJo7ygpabNMor+axi1gAln7N4Jv1f+SJfOCYZsBjyXukjDb8eSXgJaYLn7cg4RGE=@lists.infradead.org
X-Gm-Message-State: AB4q+uFDR1z7lYQ3P+/sYdvF0FyNPAYXORyvtE5HzcakV0xKR2AifBDD
	wniRv/RheifzQFkSuJFUeovZ0sS2UYbUWqqM75kdsz1qpGCTuIr2Y547
X-Gm-Gg: AZFdTZc7qS1ic266MVfcD2y1RDuEBg+PqvhIgYrWWjcwoxcPolNr4kA5CCeofJ7GcEN
	X6iuEs67XwnUuebxVhxSKaEcaizXhom/v4PYq550wMqohSRXgqJdyxc9KSMaVy8sqoiPjAe5DdC
	W+s189AmFNT/uEegkLgHMST7D6ojmUcv4MIjXMKkMdybxXpbWZU5U9Bqw8aOKwhlQnJ/rw2B+qC
	UaAMOoat+NDueBKhK9aj+TxLERPDRYzppF/ze9uXWRKpBJJISyl9i1HEM1irGkSqJOHSSMy5bWz
	5v5PelC1WtIPLL3x762GmAvQzymV8KMRdG9W5SQVCUnu8wBNjdkEa4kM3kr01cES5ZmJwqN2iah
	iqTNpPbzVSwKffdqa25zpHE1ELv2uclKFJVo49AQSGGYa+2r1eKUQk5Kl5OPNuaD3uh3auPh3Nw
	R4AXdA3N3RwuFtssr97ZIC4rkkasnq3xwn2ZnDQzxvLzJCwIUziPujZtTFA98kfsNjqcohMYQfx
	/v/i5IQ6soLUXKPWZOU0irHBJI32mgWuEP29sFCoqkT8p0G9DYq4zjeSnYNGwviPfmKSsdCe608
	d9JtMR8hnhFgnFO6Mlud5GjU2oVLs1XOBu4anw6wz+0SUpvLg5p1tO4d0LB8ej/R5OmKyjRA367
	o/xjCBlI=
X-Received: by 2002:a05:693c:20c9:10b0:386:b26b:d67a with SMTP id 5a478bee46e88-38756aa4c35mr7803622eec.12.1796625176557;
        Sun, 06 Dec 2026 22:32:56 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm44114411eec.0.2026.12.06.22.32.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:32:56 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Anup Patel <anup@brainfault.org>
Cc: Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH] RISC-V: KVM: Do not emulate CSR accesses from VU-mode as VS-mode
Date: Mon,  7 Dec 2026 06:32:51 +0000
Message-ID: <20261207063252.3600695-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201035408.3734383-1-youzih27@gmail.com>
References: <20261201035408.3734383-1-youzih27@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_223257_453418_F55C8943 
X-CRM114-Status: UNSURE (   5.20  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

One correction to the changelog. KVM emulates these accesses on the
software IMSIC file, so the effect described in the first bullet
depends on how the guest's IMSIC is backed. It should read:

 - sireg and stopei. sireg reads or writes whichever register the guest
   kernel last selected in siselect: an iprio register in every
   configuration, an IMSIC register when the guest's IMSIC is emulated
   in software. In the latter case, "csrrw x0, stopei, x0" in guest user
   mode also claims and drops the top pending guest external interrupt.

The code change stays the same. I can send a v2 with this wording if
that is easier for you.

Thanks,
Zihui

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

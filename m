Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E173B606A332
	for <kvm-riscv@archiver.kernel.org>; Sat,  5 Dec 2026 12:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uZDJ9zKz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bBAXyQDG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gu3oogeK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:From:Message-ID:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lC8mMeVVomqdOAIaEM71xy3g1uGzfCciCVOxiv8FUeI=; b=uZDJ9zKzL5oIx0UXx9zB9o2nS8
	8tidtPVq1ob77nZkJQEUXCiZ2HVnAwVn52whuP9arKeFzvUlB+nlY9FhXNVuUXuu/HZE2uvXr0JRR
	VUwxsybboLmRK575eS78IOFr8MbHO6gd1H7vVBRmwWZXEoxwEydPpYfVvLJwT+NXyYvxgU+riimDr
	8ZiajUp62GTntuX6mYRsjFQgkhUv/W92VKISUCOVa4M3ea0rDZoKXd4HyZnGovBj4Qvfocs7jVPIJ
	lUHupkVTcaxrRFECeQ0N7HHr9TTyOUfYbNViW1ffWeF0r7d0QCiKQ0d9M7CPuZRxfmoECB18qP5Ym
	hYRwcfgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoYE-00000002Nup-2ec9;
	Sat, 05 Dec 2026 12:07:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZoYC-00000002Nu7-2G3h
	for kvm-riscv@lists.infradead.org;
	Sat, 05 Dec 2026 12:07:37 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B596HvL1422966
	for <kvm-riscv@lists.infradead.org>; Sat, 5 Dec 2026 12:07:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n2m2Nr9jMY6zt3x6eXP+wm5KgTAI5sBuPH9tPJ4+ITE=; b=bBAXyQDGt/L532zt
	yoiKusAJrycJUDMEDvWBclHDXXmXC7WqZ3NloQTxf3LRh3OvrTdBu+DE73RfozXu
	sDMU7g1iszJoz5Oocd1qFfwi1W0XOhHkJ6ggE6OoWZo1gVmHrDaNCi2FfqxmxL8c
	KkPt+T/JQX9FmsfcE5LP38KGHJubr8m3bmUa9a09/3MVuCqkgq28h6TRLFkcxtCI
	ip0Sz0miKrsQ3dhInVnokjIeH3H1cp9SY8JriA0qoKT04Ti0F945iXVopVUSEpTJ
	cVqkelf92/h/iJ+aMSxFXv85BdjJzH2tWo8tk75UwEQQhrzaBJBRXx2pWKt36XX+
	ry9nwA==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc0uw8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm-riscv@lists.infradead.org>; Sat, 05 Dec 2026 12:07:34 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67be4f2f42eso2783692d50.0
        for <kvm-riscv@lists.infradead.org>; Sat, 05 Dec 2026 04:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796472454; x=1797077254; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n2m2Nr9jMY6zt3x6eXP+wm5KgTAI5sBuPH9tPJ4+ITE=;
        b=gu3oogeKK6AYLWqvIj1jv1Z8+dPqyXH9ZZHckT5tr0XorzmGF14eLX1eb5OszNp3xE
         /p20CEboKt01c1+s85UfnUfcvWK1jwCsg5hsjT0D3HdhnL0OF6EvRpnhKal/yWMCzifB
         UhETdLu+xbjDNIPXjEhhEyOFjfq1YNNXoutU7Wh+G2xsOj1smAWtmPe431pBtbshLx2F
         9yXvz10QeT4GhKNDurbetI6UtAqP8KB/6NqJs4tEevBbBtCqCIqhIMqHECVdJcKu+zhp
         8f+W5hu075hMA82RAsmvnNHJlMQGgfy+b7t+/Dao8yc10v03Qraj+3dwJvMs7V694iHF
         +mSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472454; x=1797077254;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n2m2Nr9jMY6zt3x6eXP+wm5KgTAI5sBuPH9tPJ4+ITE=;
        b=nn48ALdUpV/iEErb+UoSucRNfs2eWuIhu1TUU5+K4YzobGLZ4KpKiMDF7P06MWrhr3
         Nj9o4NfEP4W1/+/+rnQ7cjlswfsAl8Vu41hKfAHkYAfJO8fEqCa3swZUIsLoYC/P2ESW
         Rc+U3vvhs3tm4O08yvt1ss3LNcOXXNC46sOGfIyusC5vK17QSu41qNqos1N5ZaKCU3bV
         sqZ3HCbgDFWSRtrUeEZpxS6G5WWpxZtM7lyRs7OlwXqKJRMiBqmresKf/J9XEELeNUff
         ikD0E86kYfUFyBZZDha4IEwHQ1wvFfpcAHk6YaKJ+fwu3Z/jDEmJ7r3U8GvyYNmTW5T4
         DANw==
X-Forwarded-Encrypted: i=1; AL+hErGKtgRjXUxxM7PGlaHgvaQ2hoDwFSYa3gk3FCWybRF9F8TXJEQ9dcFE7ZeFvXvC4r62Ivbv39yzL/M=@lists.infradead.org
X-Gm-Message-State: AB4q+uG76yvhwPWy1ZWQ2z65XFZSgpMeBMl9r3cpqAUJg43+h8yYFToL
	yKSbQEby3qrx8/zvAsWOKNZvcLIlT0skz7eWnsoHW/4wvbOUXVHMGW5fbp/Ft/nakrwUb5wMa++
	0mLe3BH+ooc3P8F3xIiTKylEvUjxUDXXF7tcvqAu6EcTgoUAY+9UyBirVM3Xt3a6AkyAW
X-Gm-Gg: AZFdTZfieP5wdrYJCi0pRAR3GOCKjt5nwl/oasfUcO7awpIPqPvydvvxZ+5SVPjGEFg
	L+UJAMx3VeyjjHSPoaiNxW7EN33xUU9mp1P5APIMFXVRgZkQUh3VDdOJk1gpTpAu0iNGJp2W6BG
	QRWanQ0azHiYxToJPrfz8rZIEYIzaMdMDpGJWpu8W8fKt0A9vrlcxzq34yv0w34xPzUGISIdyM1
	aYghL1CGNWSYSu/IpGLksRdMwR3d1cUiFqjeykBHgI2IZ7stQ3pEF8AmgHbEQwjUPqi61mRzNP8
	Te+NwPlCNyPNS+VQbcmgiS3UwT1MGBNeYlbRf2A/gqNZ5ISaqBJqvnBsCIeYJIM7I8xu4w/nI7/
	MsrWbN5H/4yo9ci77GZFczww8c8y4LFbEF26GvOkXXxhgTXRJa/LtqpdFNcGWXsA7EyW4tuPtF6
	pTlgBIU05lYA==
X-Received: by 2002:a05:690e:128c:b0:67d:b117:d20b with SMTP id 956f58d0204a3-67f6a4088c3mr2063878d50.16.1796472453902;
        Sat, 05 Dec 2026 04:07:33 -0800 (PST)
X-Received: by 2002:a05:690e:128c:b0:67d:b117:d20b with SMTP id 956f58d0204a3-67f6a4088c3mr2063859d50.16.1796472453345;
        Sat, 05 Dec 2026 04:07:33 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1ba08sm2165593d50.14.2026.12.05.04.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:07:32 -0800 (PST)
Date: Sat, 05 Dec 2026 07:07:24 -0500
Message-ID: <b7d84209803965f9c300ac14f501da48.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Radim =?utf-8?b?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
        Anup Patel <anup@brainfault.org>, Paul Walmsley <pjw@kernel.org>,
        Deepak Gupta <debug@rivosinc.com>,
        Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
        Conor Dooley <conor@kernel.org>,
        Charlie Jenkins <thecharlesjenkins@gmail.com>,
        Andy Chiu <tchiu@tenstorrent.com>, kvm-riscv@lists.infradead.org,
        kernel@oss.qualcomm.com
Subject: Re: [PATCH] riscv: cfi: parse riscv_nousercfi before riscv_fill_hwcap()
In-Reply-To: <DMYLY5JOE18Z.2CQQGB4INJ4RH@oss.qualcomm.com>
References: <20261108-nousercfi-early-param-v1-1-ea22d3a60683@oss.qualcomm.com>
 <DMYLY5JOE18Z.2CQQGB4INJ4RH@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0OCBTYWx0ZWRfXx0qH53oUFqmE
 0PWqqY1Onn6N9aa8C1ltG/+CBmrME2u6nARy+30JdApK3pez9+gylWXLabYr+RGlvvyXnjLKv/f
 s5eV7EIXPVLFoO9mZenZN1RzUi4Tu3U=
X-Proofpoint-ORIG-GUID: aWlrXSXd7gUdkohlZBtzz0HYhw0NzPyF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0OCBTYWx0ZWRfXzI6fbE9+NpMR
 KGg2hgX4eo2XT1AFROAUzLawmQZ38lqDRh/eMbx2953VYEUqLwN0rKwrFyGgQso8jzaMsAeoFdb
 bhaANX3FZOMOCvyv7H+HPfq1JX1fpWr1r8eZaFhfcMoG9Fec0h6dXgs7KqFrbmyMhHEJbaJKLD3
 QSkBrY9xoo3xNIANCH7xL90ktzLub35ogRJJcOUvFZB//7MI96i18/AIz0NXpjTTaHXm1gbgLiX
 zf0yc9Mls4BKbFb+/coV3cbiLnYA9CT8UQiBfs6xnXgex5bOe1L903P+Io0/+X7zmla6/8ByLEL
 nts5f9PLzV9v9lhGCeCtMWVo3goZjLORNboPOd8uUAgiSZvO/etOUNX4Ao9gboCBWG/qbB/cRxK
 woFKD7A7e59rQ+gWXC+s8uMcZllLvu00B29HjZdzzicwTUv1RJYm4oCJ+0csuCXmfcSwKogeUvs
 dsT14AQwM/crAnC/xAQ==
X-Proofpoint-GUID: aWlrXSXd7gUdkohlZBtzz0HYhw0NzPyF
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b13fe86 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=LDcyo4_c80dZv4EJVywA:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050048
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_040736_724210_EE7EB2CA 
X-CRM114-Status: GOOD (  32.09  )
X-Spam-Score: -1.5 (-)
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
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 18 Nov 2026 21:09:53 +0100, Radim Krcmar wrote:
> 2026-11-08T04:42:01-05:00, Guodong Xu <guodong.xu@oss.qualcomm.com>:
> > ISA bitmaps don't honour riscv_nousercfi because the ISA bitmaps are
> > composed during setup_arch(), while riscv_nousercfi is a __setup()
> > parameter, and those are parsed from start_kernel() after setup_arch()
> > has returned.
> >
> > As a consequence, the riscv_nousercfi test in riscv_cfilp_validate() and
> > riscv_cfiss_validate() always sees zero, and Zicfilp and Zicfiss stay in
> > the ISA bitmaps even when user CFI is disabled on the kernel command
> > line.
>
> (I thought that was the intention.)
>
> riscv_nousercfi definintely should disable the hwprobe reporting of
> those features (my series did that), and prevent their enablement in
> user-mode.

Thanks for the review, Radim. Yes, that's what I expect too. And it
is also what kernel-parameters.txt says the option does ("Disable
user CFI ABI to userspace even if cpu extension are available"), I
mean the user-mode part.

> Why disable Zicfilp and Zicfiss in the ISA bitmaps by setting nousercfi,
> though?  Aren't the validate functions just misusing riscv_nousercfi
> instead of defining a clear detection mechanism?

Then the kernel part, as you pointed out, the real issue seems to be the
misuse of a user-mode facing variable in the kernel facing ISA bitmaps.
So my next question is whether a new variable is needed (I tend to say
yes) to record what hardware and SBI firmware support.

In the current code riscv_nousercfi has "firmware refused shadow stack"
(in head.S) merged with "kernel cmdline asked for user CFI off". I think
this is a confusing design.

It also leads to a bug actually. When the FWFT SHADOW_STACK call fails on
a secondary hart, head.S stores the bcfi value to riscv_nousercfi (by
then, the kernel cmdline parsing is already finished) and overwrites
whatever the command line had set:

	beqz a0, 1f
	la a1, riscv_nousercfi
	li a0, CMDLINE_DISABLE_RISCV_USERCFI_BCFI
	REG_S a0, (a1)		/* a plain store, not an OR */

With riscv_nousercfi=all or riscv_nousercfi=fcfi the fcfi bit is
lost, so landing pads stay available to user space although the
user asked to disable them. I see this under QEMU with 4 harts and
an OpenSBI that refuses FWFT SHADOW_STACK: the boot log says
"landing pad status : disabled", but prctl(PR_GET_CFI) and
prctl(PR_SET_CFI) with PR_CFI_ENABLE both succeed.

Two more things about the current code.

1) head.S, on the boot hart and on secondary harts, only asks for and
checks bcfi (SBI_FWFT_SHADOW_STACK). It does not do the same for
fcfi (SBI_FWFT_LANDING_PAD). I can't tell if that is by design or an
omission, so I only point it out and would like to hear opinions.

2) The riscv_nousercfi test in riscv_cfilp_validate():

	if (!IS_ENABLED(CONFIG_RISCV_USER_CFI) ||
	    (riscv_nousercfi & CMDLINE_DISABLE_RISCV_USERCFI_FCFI))
		return -EINVAL;

is dead code, based on the reason I mentioned in my v1 commit
message: the command line is parsed after the validation has run,
and nothing else sets the fcfi bit.

> I think the ISA bitmaps should consider whether Linux has the
> extensions, which with standard SBI means a successfuly executed FWFT
> set/get.
>
> Linux can then use the ISA bitmap to decide whether to use CFI for
> kernel code, allow it in KVM guests, report it as available hardware
> feature, or allow it in user mode.
>
> nousercfi seems like it should only restrict use of CFI in user mode.
>
> Thanks.

In v2 I plan to add a separate flag for the result of the FWFT call in
head.S (such as 'riscv_fwft_shstk_failed', the name is open), checked in
riscv_cfiss_validate(), and to keep riscv_nousercfi for user mode
only. It also fixes the secondary hart overwrite bug above.

With that, the ISA bitmap validation does not read riscv_nousercfi
any more, so KVM does not depend on riscv_nousercfi in any way.

Radim, Anup, Paul, Deepak, what do you think?

NOTE: today all the code discussed above is wrapped by
CONFIG_RISCV_USER_CFI. With that set to n, the ISA bitmap never has
Zicfilp or Zicfiss, so KVM guests cannot use them either.

Guodong

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

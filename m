Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0CAE606A31C
	for <kvm-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 14:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mTfGCxyD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=ENUlMYyP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B1BKf7P1ICic4PVdLWmQ9nPCRfHuWnlisZhe6yTzJLY=; b=mTfGCxyD3hQq8/oTf8PYrZBJqE
	eK9sivkD+NuPcQetE36sJsyTQFjjZ+jyBNNF2n/En7s0UbjVfgb0URkj2sqQH/kRe7wEn6uT6kWRJ
	NmnW3pekkMXpVZFTPpej8PAKhxUa3IDRnIHZVTqmWVA5EjeDe3De9mOKoj9xyFW6V3mYbKcxF1EmN
	nQhyGGBQaLcbs/Qzmsbr85dEpTjmQRbOoiBArTDmJn53uji5m6YocaQs0w7yqTf5ncDk1D/tmNdsr
	5hMGQg5LvL1oieUSNMdt7EYdIRBtlh2OtxljI0ISVxXyG7zTsuLk7htwNnGvG9tIiYDMmcFmARAL6
	1iET2WcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfxD-000000028By-0Pcn;
	Sun, 29 Nov 2026 14:32:35 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfxA-000000028Az-12Au
	for kvm-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 14:32:33 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso88562575e9.0
        for <kvm-riscv@lists.infradead.org>; Sun, 29 Nov 2026 06:32:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795962750; cv=none;
        d=google.com; s=arc-20260327;
        b=Vq+iGyNLn0GOjIZFrtqX/+Ih5Bhu5pltzMX2TYzBiQRS37a7uB7XyDFNrPAys+UmF8
         gZjuf30VsNuw2AP+q3uqPrxw5p8doGjifa0yFGaEprIL3y3rauuM3b0MxG6FHuD9JxPs
         kas31Czx9wsVwQ8D0QIHs3LlcgMewlL09fNHBpqtDDBYvhiWeim4wlBVcPglC2iOCr/+
         5iCCyAxeiIMZe+XZObd7+MKdbZqbRIZRKWDFw+IfsWAArrOjxr4a/sm6Nw+JIVzlGlyH
         mLqgmNfaplDBCI7HKJzdsh1PCwPhdKaDYF7/Cvsszex7luSnjFrXpA3Iwf3D+icPCqGY
         U9Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hdYbqKHZX2Zj0+d1wYusAp/0+YQkqQFznmEdtrm45io=;
        fh=28tz46tSFKNwzKesq7U5hNCUbwBeE5hZKazIjq7L0LE=;
        b=Ve8FWZMg8eA9zPALTln51lmTdpOwssEkk7vJ7bJWzoXtkfYsJnCFd+rFF1PYkGFw2O
         B+nHu4B3Wn9I4o1Jq4R9R1/hU6S1dFIIDmLjYK4QqrjNvU5VsohI9dT+mrNWuqPRx7dk
         O0bdRol86rpo2kg4O0sOCq6XZis2lEXqE/eePGWnLn3av0Lw728aao9IQSy8xVv9WgvL
         mNxxVgI5ISiyaybBkPUxLSkA+ltupr8+zGuSzu0XjHeDKlWVNhWGc3zanbYiDAybsjkN
         v/iTvkHI3QcIxRH9H2RnDmXhA42FKF379ELuHM6UcELNfWMoUp6psA6XruFrZV7ZoyxU
         oz2A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795962750; x=1796567550; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hdYbqKHZX2Zj0+d1wYusAp/0+YQkqQFznmEdtrm45io=;
        b=ENUlMYyPzMWsaUmZ4th2kxHu06MzyAX+SiJkVjsQjT2VnNrf4Fczq4Fsfou29TqgO2
         Pbc3Yht/1GFrKcGxQhJu6Fvx8JGQzpO4ud7UKuPyItEyqeoNfnw/qRGjlZlBeigZNDkE
         82163Md6YTAcRQgmz9Y/Tmcf0vYIn1bB40VnDml3KTM3WEbgjP3i4gWoDo1/gL1zbHEU
         Cxsh6RbIh0ybmnBzlcgIbrXHnrV2ud9YkeSDEZcWUHAJWkRS0692TIL9uhYSWsbswU9d
         glszNBULFLv7fELlAl9pviusmtDScZqhe93KDLYMOJJvrf4p0qpSaQ/oWYewqS3kwxqB
         NZpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795962750; x=1796567550;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hdYbqKHZX2Zj0+d1wYusAp/0+YQkqQFznmEdtrm45io=;
        b=SHRBcp5WQ0cjO9vo0i1Mzx5zEyXyiEGBHfLrguD0FMR0GN5sOGOcJP7Q6V+ExxuZmg
         4MrPbYfb5QDabKtowXMjQ29tDclBAXVn0un/MaKff5C3wessS7tIyCdSUo9SsnU38Jb0
         d/oRoPCfvkceik5ANiolmOWUMN4Y2Pk9jZyQu0dC3GjZUH8cu+3JUtBisOLkXmBpTPpW
         rsl9O3NYw8qCc3S38tVicdu201Wc36ix060c+xYHG5UNIbz6F3eG0x2JYA9S/UQRDRyQ
         eqfwsst2CGi0P92EMIa5oAyG4SIA4ehCsBfQTXA4r3w+gm2LDg7UoaZyfvDi2+gEJEdY
         CXuA==
X-Forwarded-Encrypted: i=1; AL+hErGCzwwUpvKi2CGFd5m9oyiWvIa1nszEIqk6dWPxLd2YFlfqUiHtSDNIIdM35DygUTxcxB/Z4Su173I=@lists.infradead.org
X-Gm-Message-State: APuU4Z/ohOZXLYupZw4pgzRrzC5gihJRLaCnNsxoX1fq+hCjVccoLmKb
	5KYVZ4qiDIMAl6S3gltN+/lMSfXeicCfMO/xq2EZ+6BHqWt96csV6rGNaNnImBx4VOG7PwtGUVF
	OPy2OVvxLgFTugCCFUm1aIRL7DH6Fuu6wSpXWATaHOA==
X-Gm-Gg: AZFdTZcfaY2smeImX8wrXnX1UAU4hX6VVCvlC7qsk/T7859dz7+2DwFCd71VksoogKa
	DVSvmoZUOiESG25tMoTa+t/A729wCYxC5O3ZYBzqFzYNWeYZB2fuuJYuQRKmjtDvAL+kFpMjP3+
	NO7VRSnKNzHTQv6EXODPlBqwp7szbaBVtvco1YIgazEv8vC7fdoV2k5ZPpbnFWA6A/v4TkvcAAJ
	DaBe5wYgdTVxjgz46s98iGTd9xiPATx3SucTpFnWIhEop1tqP0bPrHruz4D0gGXTq0xlJ9ajScd
	+d6CKt7wFtr7JBgAAY8MCakwazC6SjSk58F7pZKHhQFJOetrp7B0nlb+bGEopqdAXfL4loxekOl
	H90mklXqg9c3bF/RoZp2qa5Fs3LPq4Z4nLQp3yewJmXH8Y04NrUBFU4NipPFuNxaGoXwVkYi/XC
	xwf4H7SSxhN23olUk7STJX1m1C5HM6nk+cNLNFWCWPSd/+nNEqTe64kpOTvSsUERdwUZer/5bxG
	rsWzQ==
X-Received: by 2002:a05:600c:8210:b0:4bb:6a2d:b438 with SMTP id
 5b1f17b1804b1-4bb88786c81mr606994015e9.0.1795962749832; Sun, 29 Nov 2026
 06:32:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124084823.1189514-1-jinyue.li@linux.alibaba.com>
In-Reply-To: <20261124084823.1189514-1-jinyue.li@linux.alibaba.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 20:02:18 +0530
X-Gm-Features: Aa3M54roeZAgFI2iriPDtJXYAg9h9bygsTn45lusMD6ym_5or-CMdGKy15iLFeo
Message-ID: <CAAhSdy24om_MoUnUWX_xed1ce3sP3HV0kRsTrvDW535-xCjHDg@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: KVM: Age the whole range in kvm_age_gfn() and kvm_test_age_gfn()
To: Li Jinyue <jinyue.li@linux.alibaba.com>
Cc: Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, kvm@vger.kernel.org, stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_063232_329463_BA92E4F3 
X-CRM114-Status: GOOD (  27.86  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "kvm-riscv" <kvm-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBOb3YgMjQsIDIwMjYgYXQgMjoxOOKAr1BNIExpIEppbnl1ZSA8amlueXVlLmxpQGxp
bnV4LmFsaWJhYmEuY29tPiB3cm90ZToKPgo+IGt2bV9hZ2VfZ2ZuKCkgYW5kIGt2bV90ZXN0X2Fn
ZV9nZm4oKSBleHBlY3QgdGhlIE1NVSBub3RpZmllciByYW5nZSB0bwo+IGNvdmVyIGV4YWN0bHkg
b25lIEctc3RhZ2UgbGVhZi4gVGhleSB3YXJuIHdoZW4gdGhlIHNpemUgaXMgbm90Cj4gUEFHRV9T
SVpFLCBQTURfU0laRSBvciBQVURfU0laRSwgYW5kIHRoZW4gb25seSBsb29rIGF0IHRoZSBsZWFm
IHRoYXQKPiBtYXBzIHJhbmdlLT5zdGFydC4KPgo+IFRoZSByYW5nZSBpcyB0aGUgaG9zdCBtYXBw
aW5nIGJlaW5nIGFnZWQsIGNsaXBwZWQgdG8gdGhlIG1lbXNsb3QsIHNvCj4gdGhlcmUgaXMgbm8g
c3VjaCBndWFyYW50ZWUuIGZvbGlvX3JlZmVyZW5jZWRfb25lKCkgYWdlcyBhbGwgUFRFcyBvZiBh
Cj4gUFRFLW1hcHBlZCBsYXJnZSBmb2xpbyBpbiBvbmUgY2FsbCwgYW5kIGEgUE1ELW1hcHBlZCBU
SFAgYmFja2luZyBhCj4gbWVtc2xvdCBzbWFsbGVyIHRoYW4gUE1EX1NJWkUgaXMgY2xpcHBlZCB0
byB0aGUgbWVtc2xvdCBzaXplLiBJbiBib3RoCj4gY2FzZXMgdGhlIHJhbmdlIHNwYW5zIHNldmVy
YWwgRy1zdGFnZSBsZWF2ZXMuIHN5emthbGxlciBoaXQgdGhlIHNlY29uZAo+IGNhc2Ugb24gYSA2
LjYtYmFzZWQga2VybmVsIHdpdGggVEhQLWJhY2tlZCBndWVzdCBtZW1vcnkgc3BsaXQgaW50bwo+
IG1lbXNsb3RzIG9mIGEgZmV3IHBhZ2VzLCBmb2xsb3dlZCBieSBNQURWX1BBR0VPVVQuIFRoZSBs
aW5lIG51bWJlcgo+IGJlbG93IGlzIGZyb20gdGhhdCBrZXJuZWw7IHRoZSBzYW1lIGNvZGUgaW4g
bWFpbmxpbmUgaXMgYXQKPiBhcmNoL3Jpc2N2L2t2bS9tbXUuYzozNjIgYW5kIDozODI6Cj4KPiAg
IFdBUk5JTkc6IENQVTogMSBQSUQ6IDc5NDMgYXQgYXJjaC9yaXNjdi9rdm0vbW11LmM6NTg2IGt2
bV9hZ2VfZ2ZuKzB4MTRjLzB4MjBhCj4gICAuLi4KPiAgICBrdm1fYWdlX2dmbisweDE0Yy8weDIw
YQo+ICAgIGt2bV9tbXVfbm90aWZpZXJfY2xlYXJfZmx1c2hfeW91bmcrMHgxODYvMHg0NWMKPiAg
ICBfX21tdV9ub3RpZmllcl9jbGVhcl9mbHVzaF95b3VuZysweGMwLzB4MTdhCj4gICAgZm9saW9f
cmVmZXJlbmNlZF9vbmUrMHg0YjgvMHg4MWUKPiAgICBybWFwX3dhbGtfYW5vbisweDQwMC8weDlk
MAo+ICAgIGZvbGlvX3JlZmVyZW5jZWQrMHgyMTYvMHgzYWUKPiAgICBzaHJpbmtfZm9saW9fbGlz
dCsweDE0OGEvMHgzMWM0Cj4gICAgcmVjbGFpbV9mb2xpb19saXN0LmNvbnN0cHJvcC4wKzB4MTFj
LzB4M2EwCj4gICAgcmVjbGFpbV9wYWdlcysweDJjNi8weDQyMAo+ICAgIG1hZHZpc2VfY29sZF9v
cl9wYWdlb3V0X3B0ZV9yYW5nZSsweGZmNi8weDE2ZTAKPgo+IEJlc2lkZXMgdGhlIHdhcm5pbmcs
IGd1ZXN0IGFjY2Vzc2VzIHRvIGFueSBwYWdlIGluIHRoZSByYW5nZSBvdGhlciB0aGFuCj4gdGhl
IGZpcnN0IG9uZSBhcmUgbWlzc2VkLCBzbyByZWNsYWltIG1heSB0cmVhdCByZWNlbnRseSB1c2Vk
IGd1ZXN0Cj4gbWVtb3J5IGFzIG9sZC4KPgo+IEFkZCBrdm1fcmlzY3ZfZ3N0YWdlX3Rlc3RfY2xl
YXJfeW91bmcoKSwgd2hpY2ggd2Fsa3MgdGhlIHJhbmdlIHRoZSBzYW1lCj4gd2F5IGt2bV9yaXNj
dl9nc3RhZ2Vfd3BfcmFuZ2UoKSBkb2VzIGFuZCB0ZXN0cyBvciBjbGVhcnMgdGhlIGFjY2Vzc2Vk
Cj4gYml0IG9mIGV2ZXJ5IGxlYWYgaXQgZmluZHMsIGFuZCB1c2UgaXQgaW4gYm90aCBoYW5kbGVy
cy4gYXJtNjQgaGFkIHRoZQo+IHNhbWUgcHJvYmxlbSBhbmQgZml4ZWQgaXQgaW4gY29tbWl0IGRm
NjU1NmFkZjI3YiAoIktWTTogYXJtNjQ6IENvcnJlY3RseQo+IGhhbmRsZSBwYWdlIGFnaW5nIG5v
dGlmaWVycyBmb3IgdW5hbGlnbmVkIG1lbXNsb3QiKS4KPgo+IEZvdW5kIGJ5IHN5emthbGxlci4K
Pgo+IEZpeGVzOiA5OTU1MzcxY2MwMTQgKCJSSVNDLVY6IEtWTTogSW1wbGVtZW50IE1NVSBub3Rp
ZmllcnMiKQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4gU2lnbmVkLW9mZi1ieTogTGkg
SmlueXVlIDxqaW55dWUubGlAbGludXguYWxpYmFiYS5jb20+CgpUaGlzIGlzIGFscmVhZHkgY292
ZXJkIGJ5IHRoZSBmb2xsb3dpbmcgc2VyaWVzIHdoaWNoIHF1ZXVlZCBmb3IgTGludXgtNy41Ogoi
W1BBVENIIHYxIDAvNV0gS1ZNOiByaXNjdjogQWdlIEctc3RhZ2UgUFRFcyBsb2NrbGVzc2x5IgoK
UmVnYXJkcywKQW51cAoKPiAtLS0KPiAgYXJjaC9yaXNjdi9pbmNsdWRlL2FzbS9rdm1fZ3N0YWdl
LmggfCAgMyArKysKPiAgYXJjaC9yaXNjdi9rdm0vZ3N0YWdlLmMgICAgICAgICAgICAgfCAzMCAr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICBhcmNoL3Jpc2N2L2t2bS9tbXUuYyAgICAg
ICAgICAgICAgICB8IDI2ICsrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0KPiAgMyBmaWxlcyBjaGFu
Z2VkLCAzOSBpbnNlcnRpb25zKCspLCAyMCBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9h
cmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2t2bV9nc3RhZ2UuaCBiL2FyY2gvcmlzY3YvaW5jbHVkZS9h
c20va3ZtX2dzdGFnZS5oCj4gaW5kZXggYWFmMDgwYmExYjc3Li4wNGU2MTMzNjY1YzIgMTAwNjQ0
Cj4gLS0tIGEvYXJjaC9yaXNjdi9pbmNsdWRlL2FzbS9rdm1fZ3N0YWdlLmgKPiArKysgYi9hcmNo
L3Jpc2N2L2luY2x1ZGUvYXNtL2t2bV9nc3RhZ2UuaAo+IEBAIC04Miw2ICs4Miw5IEBAIGJvb2wg
a3ZtX3Jpc2N2X2dzdGFnZV91bm1hcF9yYW5nZShzdHJ1Y3Qga3ZtX2dzdGFnZSAqZ3N0YWdlLAo+
Cj4gIGJvb2wga3ZtX3Jpc2N2X2dzdGFnZV93cF9yYW5nZShzdHJ1Y3Qga3ZtX2dzdGFnZSAqZ3N0
YWdlLCBncGFfdCBzdGFydCwgZ3BhX3QgZW5kKTsKPgo+ICtib29sIGt2bV9yaXNjdl9nc3RhZ2Vf
dGVzdF9jbGVhcl95b3VuZyhzdHJ1Y3Qga3ZtX2dzdGFnZSAqZ3N0YWdlLCBncGFfdCBzdGFydCwK
PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBncGFfdCBlbmQsIGJvb2wg
bWtvbGQpOwo+ICsKPiAgYm9vbCBrdm1fcmlzY3ZfZ3N0YWdlX3dwX3B0X21hc2tlZChzdHJ1Y3Qg
a3ZtX2dzdGFnZSAqZ3N0YWdlLCBnZm5fdCBiYXNlX2dmbiwKPiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIHVuc2lnbmVkIGxvbmcgbWFzayk7Cj4KPiBkaWZmIC0tZ2l0IGEvYXJj
aC9yaXNjdi9rdm0vZ3N0YWdlLmMgYi9hcmNoL3Jpc2N2L2t2bS9nc3RhZ2UuYwo+IGluZGV4IGJl
NzA2MDdhMzNlYS4uN2NjNjY4ODBhY2RlIDEwMDY0NAo+IC0tLSBhL2FyY2gvcmlzY3Yva3ZtL2dz
dGFnZS5jCj4gKysrIGIvYXJjaC9yaXNjdi9rdm0vZ3N0YWdlLmMKPiBAQCAtNDg1LDYgKzQ4NSwz
NiBAQCBib29sIGt2bV9yaXNjdl9nc3RhZ2Vfd3BfcmFuZ2Uoc3RydWN0IGt2bV9nc3RhZ2UgKmdz
dGFnZSwgZ3BhX3Qgc3RhcnQsIGdwYV90IGVuZAo+ICAgICAgICAgcmV0dXJuIGZsdXNoOwo+ICB9
Cj4KPiArYm9vbCBrdm1fcmlzY3ZfZ3N0YWdlX3Rlc3RfY2xlYXJfeW91bmcoc3RydWN0IGt2bV9n
c3RhZ2UgKmdzdGFnZSwgZ3BhX3Qgc3RhcnQsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgZ3BhX3QgZW5kLCBib29sIG1rb2xkKQo+ICt7Cj4gKyAgICAgICBpbnQgcmV0
Owo+ICsgICAgICAgcHRlX3QgKnB0ZXA7Cj4gKyAgICAgICB1MzIgcHRlcF9sZXZlbDsKPiArICAg
ICAgIGJvb2wgZm91bmRfbGVhZjsKPiArICAgICAgIGdwYV90IGFkZHIgPSBzdGFydDsKPiArICAg
ICAgIHVuc2lnbmVkIGxvbmcgcGFnZV9zaXplOwo+ICsgICAgICAgYm9vbCB5b3VuZyA9IGZhbHNl
Owo+ICsKPiArICAgICAgIHdoaWxlIChhZGRyIDwgZW5kKSB7Cj4gKyAgICAgICAgICAgICAgIGZv
dW5kX2xlYWYgPSBrdm1fcmlzY3ZfZ3N0YWdlX2dldF9sZWFmKGdzdGFnZSwgYWRkciwgJnB0ZXAs
ICZwdGVwX2xldmVsKTsKPiArICAgICAgICAgICAgICAgcmV0ID0gZ3N0YWdlX2xldmVsX3RvX3Bh
Z2Vfc2l6ZShnc3RhZ2UsIHB0ZXBfbGV2ZWwsICZwYWdlX3NpemUpOwo+ICsgICAgICAgICAgICAg
ICBpZiAocmV0KQo+ICsgICAgICAgICAgICAgICAgICAgICAgIGJyZWFrOwo+ICsKPiArICAgICAg
ICAgICAgICAgaWYgKGZvdW5kX2xlYWYpIHsKPiArICAgICAgICAgICAgICAgICAgICAgICBpZiAo
bWtvbGQpCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB5b3VuZyB8PSBwdGVwX3Rl
c3RfYW5kX2NsZWFyX3lvdW5nKE5VTEwsIDAsIHB0ZXApOwo+ICsgICAgICAgICAgICAgICAgICAg
ICAgIGVsc2UKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHlvdW5nIHw9IHB0ZV95
b3VuZyhwdGVwX2dldChwdGVwKSk7Cj4gKyAgICAgICAgICAgICAgIH0KPiArCj4gKyAgICAgICAg
ICAgICAgIGFkZHIgPSBBTElHTihhZGRyICsgMSwgcGFnZV9zaXplKTsKPiArICAgICAgIH0KPiAr
Cj4gKyAgICAgICByZXR1cm4geW91bmc7Cj4gK30KPiArCj4gIHN0YXRpYyBpbmxpbmUgdm9pZCBj
bGVhcl9odWdlX21hc2sodW5zaWduZWQgbG9uZyAqbWFzaywgdW5zaWduZWQgbG9uZyBwYWdlX3Np
emUsCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBnZm5fdCBiYXNlX2dmbiwg
Z3BhX3QgYWRkcikKPiAgewo+IGRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2t2bS9tbXUuYyBiL2Fy
Y2gvcmlzY3Yva3ZtL21tdS5jCj4gaW5kZXggNmI3Nzg5MWQ0NTgyLi4yNmI4NWEwZGNkYjcgMTAw
NjQ0Cj4gLS0tIGEvYXJjaC9yaXNjdi9rdm0vbW11LmMKPiArKysgYi9hcmNoL3Jpc2N2L2t2bS9t
bXUuYwo+IEBAIC0zNTEsNDIgKzM1MSwyOCBAQCBib29sIGt2bV91bm1hcF9nZm5fcmFuZ2Uoc3Ry
dWN0IGt2bSAqa3ZtLCBzdHJ1Y3Qga3ZtX2dmbl9yYW5nZSAqcmFuZ2UpCj4KPiAgYm9vbCBrdm1f
YWdlX2dmbihzdHJ1Y3Qga3ZtICprdm0sIHN0cnVjdCBrdm1fZ2ZuX3JhbmdlICpyYW5nZSkKPiAg
ewo+IC0gICAgICAgcHRlX3QgKnB0ZXA7Cj4gLSAgICAgICB1MzIgcHRlcF9sZXZlbCA9IDA7Cj4g
LSAgICAgICB1NjQgc2l6ZSA9IChyYW5nZS0+ZW5kIC0gcmFuZ2UtPnN0YXJ0KSA8PCBQQUdFX1NI
SUZUOwo+ICAgICAgICAgc3RydWN0IGt2bV9nc3RhZ2UgZ3N0YWdlOwo+Cj4gICAgICAgICBpZiAo
IWt2bS0+YXJjaC5wZ2QpCj4gICAgICAgICAgICAgICAgIHJldHVybiBmYWxzZTsKPgo+IC0gICAg
ICAgV0FSTl9PTihzaXplICE9IFBBR0VfU0laRSAmJiBzaXplICE9IFBNRF9TSVpFICYmIHNpemUg
IT0gUFVEX1NJWkUpOwo+IC0KPiAgICAgICAgIGt2bV9yaXNjdl9nc3RhZ2VfaW5pdCgmZ3N0YWdl
LCBrdm0pOwo+IC0gICAgICAgaWYgKCFrdm1fcmlzY3ZfZ3N0YWdlX2dldF9sZWFmKCZnc3RhZ2Us
IHJhbmdlLT5zdGFydCA8PCBQQUdFX1NISUZULAo+IC0gICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICZwdGVwLCAmcHRlcF9sZXZlbCkpCj4gLSAgICAgICAgICAgICAgIHJldHVy
biBmYWxzZTsKPiAtCj4gLSAgICAgICByZXR1cm4gcHRlcF90ZXN0X2FuZF9jbGVhcl95b3VuZyhO
VUxMLCAwLCBwdGVwKTsKPiArICAgICAgIHJldHVybiBrdm1fcmlzY3ZfZ3N0YWdlX3Rlc3RfY2xl
YXJfeW91bmcoJmdzdGFnZSwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgcmFuZ2UtPnN0YXJ0IDw8IFBBR0VfU0hJRlQsCj4gKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHJhbmdlLT5lbmQgPDwgUEFHRV9TSElG
VCwgdHJ1ZSk7Cj4gIH0KPgo+ICBib29sIGt2bV90ZXN0X2FnZV9nZm4oc3RydWN0IGt2bSAqa3Zt
LCBzdHJ1Y3Qga3ZtX2dmbl9yYW5nZSAqcmFuZ2UpCj4gIHsKPiAtICAgICAgIHB0ZV90ICpwdGVw
Owo+IC0gICAgICAgdTMyIHB0ZXBfbGV2ZWwgPSAwOwo+IC0gICAgICAgdTY0IHNpemUgPSAocmFu
Z2UtPmVuZCAtIHJhbmdlLT5zdGFydCkgPDwgUEFHRV9TSElGVDsKPiAgICAgICAgIHN0cnVjdCBr
dm1fZ3N0YWdlIGdzdGFnZTsKPgo+ICAgICAgICAgaWYgKCFrdm0tPmFyY2gucGdkKQo+ICAgICAg
ICAgICAgICAgICByZXR1cm4gZmFsc2U7Cj4KPiAtICAgICAgIFdBUk5fT04oc2l6ZSAhPSBQQUdF
X1NJWkUgJiYgc2l6ZSAhPSBQTURfU0laRSAmJiBzaXplICE9IFBVRF9TSVpFKTsKPiAtCj4gICAg
ICAgICBrdm1fcmlzY3ZfZ3N0YWdlX2luaXQoJmdzdGFnZSwga3ZtKTsKPiAtICAgICAgIGlmICgh
a3ZtX3Jpc2N2X2dzdGFnZV9nZXRfbGVhZigmZ3N0YWdlLCByYW5nZS0+c3RhcnQgPDwgUEFHRV9T
SElGVCwKPiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAmcHRlcCwgJnB0
ZXBfbGV2ZWwpKQo+IC0gICAgICAgICAgICAgICByZXR1cm4gZmFsc2U7Cj4gLQo+IC0gICAgICAg
cmV0dXJuIHB0ZV95b3VuZyhwdGVwX2dldChwdGVwKSk7Cj4gKyAgICAgICByZXR1cm4ga3ZtX3Jp
c2N2X2dzdGFnZV90ZXN0X2NsZWFyX3lvdW5nKCZnc3RhZ2UsCj4gKyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHJhbmdlLT5zdGFydCA8PCBQQUdFX1NISUZU
LAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICByYW5n
ZS0+ZW5kIDw8IFBBR0VfU0hJRlQsIGZhbHNlKTsKPiAgfQo+Cj4gIHN0YXRpYyBib29sIGZhdWx0
X3N1cHBvcnRzX2dzdGFnZV9odWdlX21hcHBpbmcoc3RydWN0IGt2bV9tZW1vcnlfc2xvdCAqbWVt
c2xvdCwKPiAtLQo+IDIuMjUuMQo+CgotLSAKa3ZtLXJpc2N2IG1haWxpbmcgbGlzdAprdm0tcmlz
Y3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2t2bS1yaXNjdgo=

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745C9606A32F
	for <kvm-riscv@archiver.kernel.org>; Sat, 19 Dec 2026 18:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nRh+3ixd;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=IB0XfsGG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YtgwJ6gXwQaqik96S/scWK8qtUKjszFzTwusooeHtQE=; b=nRh+3ixdSEVWbAzRJUMStTftFt
	WNPOW+4JCpTho5NI7XbaAMFhzYFNiRMphwwcNrFehKLD+aJ/VgIrtLJZvTOSqzDvfM9xjAv25PAv3
	hh25xShrDyIlLUz3sDkKPaUMNZkfa1pmap9FlgXno7nbtozh9P2bgQvSVPoH/NdkHLabsoldhiVLX
	DfA9XkEkp9RKy6q4OiunO07CS1BV5LzT2msbvwmIqpGmK+li8ppkHKTg7isplQSMCzgKtSDCs8uCX
	clpF1i8OgYywZWI+5kzxXWPd7KYxswxAXEFzWPGMrZCIptnsjT69CNdU5ga23iPbS59V1hNntfdcT
	/V6+1wbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xez8j-00000005EPx-35fe;
	Sat, 19 Dec 2026 18:26:41 +0000
Received: from relay.yourmailgateway.de ([46.38.247.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xez8f-00000005EPW-1JFl;
	Sat, 19 Dec 2026 18:26:39 +0000
Received: from mors-relay-8404.netcup.net (localhost [127.0.0.1])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jsCdy2tjrz8L62;
	Sat, 19 Dec 2026 19:26:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1797704790;
	bh=wiJx8qPahGDaee7vk/WuiepMvRFlmiNTeKnDLtW5Z88=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=IB0XfsGGlqmrAejSAAgrQRN9cE8MU+XhKS/QjnfWIGh7o+HNGkTbkt6ZLEY3chY0C
	 UX4J/19+SylrhT+Xw97hhNeleLj0grbQR+i2qpE6SwWUOLWGBZU+e/gk7BQ+r2rC72
	 Ye3ZtAnxsolo4f/YAhhegM/zPlQbnskxVZ0KwXEv8qegalEtTvy4X/d/Kk8iQ20s6P
	 aV8qtxJRDrlThdOVl5FpbrxEC5JaVey8lPRvWSvvgpOkXNSzcPpbDgPWNDSTl3YWUA
	 +ivswKAEWsFb0z46s31bci6WvYFBLWASJu1hUfxbKcQQlt+F+MNwCAlmdYA0zXFhcZ
	 V4ipenJS2lI3A==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8404.netcup.net (Postfix) with ESMTPS id 4jsCdy28NVz4xvk;
	Sat, 19 Dec 2026 19:26:30 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Score: -2.898
X-Spam-Level: 
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jsCdq02kvz8vK8;
	Sat, 19 Dec 2026 19:26:22 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 88CDE5F77A;
	Sat, 19 Dec 2026 19:26:21 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <cdad483b-fbde-48ea-8550-bae5194543a1@leemhuis.info>
Date: Sat, 19 Dec 2026 19:26:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION, next] build failure in commit 664c6a508d93
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Anup Patel <anup@brainfault.org>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>
Cc: Atish Patra <atish.patra@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>,
 kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
 linux-riscv@lists.infradead.org, regressions@lists.linux.dev,
 linux-next@vger.kernel.org
References: <ayaW_d8BYlI9X970@monoceros>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <ayaW_d8BYlI9X970@monoceros>
X-PPP-Message-ID: <179770478215.3689737.15139654071368902172@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Queue-Id: 88CDE5F77A
X-Rspamd-Action: no action
X-NC-CID: xRws7y5Qp2l7+2kObIph0kyn5DGHNuo1iuDNR0QFgk9qPZqY+sg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_102637_932715_DB8EB5EC 
X-CRM114-Status: GOOD (  14.03  )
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
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTkuMTIuMjYgMTU6NDksIFV3ZSBLbGVpbmUtS8O2bmlnIHdyb3RlOgo+IHN0YXJ0aW5nIHdp
dGggY29tbWl0IG5leHQtMjAyNjEyMTh+NTdeMn4xID0gNjY0YzZhNTA4ZDkzICgiUklTQy1WOiBL
Vk06Cj4gSW50cm9kdWNlIGdzdGFnZSBUTEIgZmx1c2ggYW5kIHlpZWxkIGNhbGxiYWNrcyIpICh3
aGljaCBpcyBhbHNvIGluCj4gbmV4dC0yMDI2MTIxNykgYSBidWlsZCBmYWlsdXJlIGlzIGludHJv
ZHVjZWQgZm9yIGFuIEFSQ0g9cmlzY3YgYWxsbW9kY29uZmlnIGJ1aWxkOgo+IAo+ICAgQ0MgW01d
ICBhcmNoL3Jpc2N2L2t2bS9tbXUubwo+IGFyY2gvcmlzY3Yva3ZtL21tdS5jOiBJbiBmdW5jdGlv
biDigJhrdm1fYXJjaF9mbHVzaF9zaGFkb3dfbWVtc2xvdOKAmToKPiBhcmNoL3Jpc2N2L2t2bS9t
bXUuYzoyMTA6MTQ6IGVycm9yOiB1bnVzZWQgdmFyaWFibGUg4oCYZmx1c2jigJkgWy1XZXJyb3I9
dW51c2VkLXZhcmlhYmxlXQo+ICAgMjEwIHwgICAgICAgICBib29sIGZsdXNoOwo+ICAgICAgIHwg
ICAgICAgICAgICAgIF5+fn5+Cj4gCj4gI3JlZ3pib3QgaW50cm9kdWNlZDogNjY0YzZhNTA4ZDkz
MGNhZmQ5ZDNjN2Q3ZDYzZDY5M2VlZDMwYTE4MAoKRldJVywgdGhlcmUgd2FzIGFuIGVhcmxpZXIg
cmVwb3J0OgpodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjEyMTcxODM5MDcuR0E1OTk5
NzVAYXgxNjIvCgpBbmQgQW51cCBQYXRlbCBhZmFpY3MgcHJvdmlkZWQgYSByb3VnaCBwYXRjaCBm
b3IgaXQgaGVyZToKaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYxMjE3MTgzOTA3LkdB
NTk5OTc1QGF4MTYyLwoKQ2lhbywgVGhvcnN0ZW4KCiNyZWd6Ym90IGR1cDogaHR0cHM6Ly9sb3Jl
Lmtlcm5lbC5vcmcvYWxsLzIwMjYxMjE3MTgzOTA3LkdBNTk5OTc1QGF4MTYyLwojcmVnemJvdCBt
b25pdG9yOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMjAyNjEyMTcxODM5MDcuR0E1OTk5
NzVAYXgxNjIvCgo+IFRoZSBjb21taXQgb3JpZ2luYXRlcyBmcm9tCj4gCj4gCWh0dHBzOi8vZ2l0
aHViLmNvbS9rdm0tcmlzY3YvbGludXguZ2l0IHJpc2N2X2t2bV9uZXh0Cj4gCj4gYW5kIGFzIG9m
IG5vdyBpcyBzdGlsbCBpbiB0aGF0IGJyYW5jaC4KPiAKPiBUaGUgZml4IGlzIHRvIGp1c3QgcmVt
b3ZlIHRoYXQgbGluZS4KPiAKPiBJIGRpZG4ndCBmaW5kIHRoZSBtYWlsIHRocmVhZCB3aGVyZSB0
aGlzIGNvbW1pdCBvcmlnaW5hdGVzLCBzbyB0aGlzCj4gcmVwb3J0IGlzIHNlbnQgaW4gYSBuZXcg
dGhyZWFkLgo+IAo+IEJlc3QgcmVnYXJkcwo+IFV3ZQo+IAo+IAo+IF9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gbGludXgtcmlzY3YgbWFpbGluZyBsaXN0
Cj4gbGludXgtcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwo+IGh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcmlzY3YKCgotLSAKa3ZtLXJpc2N2IG1haWxp
bmcgbGlzdAprdm0tcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2t2bS1yaXNjdgo=

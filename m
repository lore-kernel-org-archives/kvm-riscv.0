Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3128606A32F
	for <kvm-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 19:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4mWbu2IX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dsrX2+b9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uw4dfHegVdZyD2NMLxP6f0OrRXTZsYURmxbEUzBqfec=; b=4mWbu2IXJvprRfrNBbdzXsuRLE
	W60qPckKFxmdSK+9JqPw8yiwdyOmu3600GgSuX61c3AdNB97Zg7LR86aPkuExHgGtRLxufrRmXjGQ
	YbHQ/HZQcGjRV7IIStnXGiE4BRTnGlC+0X0ShzxlRviBFKj5StEYd7911JGBaVGNbFMb0VOpHhi9/
	N69UkbQqBbpcNr1hp1nFajoz5AU/ZeLugWXgHZ4k6pkSJcUl15EIazOtaw9Poz8GuQU8uMYw0SwK2
	Y9gO4Uu4plkBayhxad61MJZP+dpxi3AD1Us5ViFMOj85a1cATk+8hSA6ARKJmi3BAg/j2A4jF5IBP
	qMtJt36Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI8j-0000000419W-1gq0;
	Sun, 06 Dec 2026 19:43:17 +0000
Received: from out-152.mta0.migadu.com ([2001:41d0:1004:224b::98] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI8f-0000000418l-2DXb
	for kvm-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 19:43:15 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=hoa31iTimBgSuDb0VHnPwxH4MQ+hyFHTuWV7yvPE7qo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796586190; v=1; x=1797190990;
 b=dsrX2+b9voHN2XcPzSe0F1PLpitSAKmrddRYgkNoOQLaJW8EsbK+3aMAaUj64rkHLNOPFAOR
 A+c7cr/bcHfAIqiHe0Pd9J2H4UIahu50OfF5yaJ6xl0eu8+ZdBzxdbLACpWP7KlcJj/+etUg2KL
 Jq6dU/WEmxdGHE+KJE5I2tyE=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 513319e8ed59d540;
	Sun, 06 Dec 2026 19:43:10 +0000
X-Mizu-Trace-ID: 513319e8ed59d540
X-Migadu-Flow: FLOW_OUT
Message-ID: <c4ed0d78-a2f3-44fe-a509-ff405950621e@linux.dev>
Date: Sun, 6 Dec 2026 20:43:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] RISC-V: KVM: Use cond_resched_rwlock_write() in
 kvm_riscv_gstage_unmap_all()
To: Anup Patel <anup.patel@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
 Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Anup Patel <anup@brainfault.org>,
 kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 Can Qi <qican5708@163.com>
References: <20261206132617.1644596-1-anup.patel@oss.qualcomm.com>
 <20261206132617.1644596-2-anup.patel@oss.qualcomm.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <20261206132617.1644596-2-anup.patel@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_114314_055252_CB2C51E5 
X-CRM114-Status: GOOD (  15.44  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "kvm-riscv" <kvm-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAxMi82LzI2IDE0OjI2LCBBbnVwIFBhdGVsIHdyb3RlOgo+IFRoZSBrdm1fcmlzY3ZfZ3N0
YWdlX3VubWFwX2FsbCgpIG1heSB0YWtlIGxvbmdlciB0aW1lIHdoZW4gY2xlYXJpbmcgYQo+IGxh
cmdlIEctc3RhZ2UgcGFnZSB0YWJsZSBzbyBhbGxvdyBrdm1fcmlzY3ZfZ3N0YWdlX3VubWFwX2Fs
bCgpIHRvIGRyb3AKPiBtbXVfbG9jayBhbmQgeWllbGQgKGp1c3QgbGlrZSBrdm1fcmlzY3ZfZ3N0
YWdlX3VubWFwX3JhbmdlKCkpLgo+IAo+IEZpeGVzOiBlOWJmNDliYmM0MjIgKCJSSVNDLVY6IEtW
TTogRml4IEctc3RhZ2UgcGFnZSB0YWJsZSBtZW1vcnkgbGVhayBvbiBWTSBkZXN0cm95IikKPiBD
by1kZXZlbG9wZWQtYnk6IENhbiBRaSA8cWljYW41NzA4QDE2My5jb20+Cj4gU2lnbmVkLW9mZi1i
eTogQ2FuIFFpIDxxaWNhbjU3MDhAMTYzLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBBbnVwIFBhdGVs
IDxhbnVwLnBhdGVsQG9zcy5xdWFsY29tbS5jb20+Cj4gLS0tCj4gICBhcmNoL3Jpc2N2L2luY2x1
ZGUvYXNtL2t2bV9nc3RhZ2UuaCB8ICAyICstCj4gICBhcmNoL3Jpc2N2L2t2bS9nc3RhZ2UuYyAg
ICAgICAgICAgICB8IDEzICsrKysrKysrKysrLS0KPiAgIGFyY2gvcmlzY3Yva3ZtL21tdS5jICAg
ICAgICAgICAgICAgIHwgIDUgKystLS0KPiAgIDMgZmlsZXMgY2hhbmdlZCwgMTQgaW5zZXJ0aW9u
cygrKSwgNiBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9pbmNsdWRl
L2FzbS9rdm1fZ3N0YWdlLmggYi9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2t2bV9nc3RhZ2UuaAo+
IGluZGV4IGJmZjFjMzgxMjE4OC4uYmJhYzI2Mjg5OTNkIDEwMDY0NAo+IC0tLSBhL2FyY2gvcmlz
Y3YvaW5jbHVkZS9hc20va3ZtX2dzdGFnZS5oCj4gKysrIGIvYXJjaC9yaXNjdi9pbmNsdWRlL2Fz
bS9rdm1fZ3N0YWdlLmgKPiBAQCAtODMsNyArODMsNyBAQCBib29sIGt2bV9yaXNjdl9nc3RhZ2Vf
b3BfcHRlKHN0cnVjdCBrdm1fZ3N0YWdlICpnc3RhZ2UsIGdwYV90IGFkZHIsCj4gICBib29sIGt2
bV9yaXNjdl9nc3RhZ2VfdW5tYXBfcmFuZ2Uoc3RydWN0IGt2bV9nc3RhZ2UgKmdzdGFnZSwKPiAg
IAkJCQkgIGdwYV90IHN0YXJ0LCBncGFfdCBzaXplLCBib29sIG1heV9ibG9jayk7Cj4gICAKPiAt
Ym9vbCBrdm1fcmlzY3ZfZ3N0YWdlX3VubWFwX2FsbChzdHJ1Y3Qga3ZtX2dzdGFnZSAqZ3N0YWdl
KTsKPiArYm9vbCBrdm1fcmlzY3ZfZ3N0YWdlX3VubWFwX2FsbChzdHJ1Y3Qga3ZtX2dzdGFnZSAq
Z3N0YWdlLCBib29sIG1heV9ibG9jayk7Cj4gICAKPiAgIGJvb2wga3ZtX3Jpc2N2X2dzdGFnZV93
cF9yYW5nZShzdHJ1Y3Qga3ZtX2dzdGFnZSAqZ3N0YWdlLCBncGFfdCBzdGFydCwgZ3BhX3QgZW5k
KTsKPiAgIGJvb2wga3ZtX3Jpc2N2X2dzdGFnZV9hZ2VfcmFuZ2Uoc3RydWN0IGt2bV9nc3RhZ2Ug
KmdzdGFnZSwgZ3BhX3Qgc3RhcnQsCj4gZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3Yva3ZtL2dzdGFn
ZS5jIGIvYXJjaC9yaXNjdi9rdm0vZ3N0YWdlLmMKPiBpbmRleCA4ZTAxMWZlNzQ5NzcuLmJkYmE1
ZTYwNmVjYSAxMDA2NDQKPiAtLS0gYS9hcmNoL3Jpc2N2L2t2bS9nc3RhZ2UuYwo+ICsrKyBiL2Fy
Y2gvcmlzY3Yva3ZtL2dzdGFnZS5jCj4gQEAgLTQ5OSw3ICs0OTksNyBAQCBib29sIGt2bV9yaXNj
dl9nc3RhZ2VfdW5tYXBfcmFuZ2Uoc3RydWN0IGt2bV9nc3RhZ2UgKmdzdGFnZSwKPiAgICAqIGt2
bV9yaXNjdl9nc3RhZ2VfdW5tYXBfcmFuZ2UoKSBvbmx5IGNsZWFycyBsZWFmIFBURXMgYW5kIGxl
YXZlcyB0aGUKPiAgICAqIHBhZ2UgdGFibGVzIGluIHBsYWNlLCBzbyBpdCBjYW5ub3QgYmUgdXNl
ZCB0byB0ZWFyIGRvd24gYSBHLXN0YWdlLgo+ICAgICovCj4gLWJvb2wga3ZtX3Jpc2N2X2dzdGFn
ZV91bm1hcF9hbGwoc3RydWN0IGt2bV9nc3RhZ2UgKmdzdGFnZSkKPiArYm9vbCBrdm1fcmlzY3Zf
Z3N0YWdlX3VubWFwX2FsbChzdHJ1Y3Qga3ZtX2dzdGFnZSAqZ3N0YWdlLCBib29sIG1heV9ibG9j
aykKPiAgIHsKPiAgIAl1MzIgbGV2ZWwgPSBnc3RhZ2UtPnBnZF9sZXZlbHMgLSAxOwo+ICAgCXB0
ZV90ICpwZ2QgPSAocHRlX3QgKilnc3RhZ2UtPnBnZDsKPiBAQCAtNTA5LDkgKzUwOSwxOCBAQCBi
b29sIGt2bV9yaXNjdl9nc3RhZ2VfdW5tYXBfYWxsKHN0cnVjdCBrdm1fZ3N0YWdlICpnc3RhZ2Up
Cj4gICAJaWYgKGdzdGFnZV9sZXZlbF90b19wYWdlX3NpemUoZ3N0YWdlLCBsZXZlbCwgJnBhZ2Vf
c2l6ZSkpCj4gICAJCXJldHVybiBmYWxzZTsKPiAgIAo+IC0JZm9yIChpID0gMDsgaSA8IGt2bV9y
aXNjdl9nc3RhZ2VfcGdkX3NpemUgLyBzaXplb2YocHRlX3QpOyBpKyspCj4gKwlmb3IgKGkgPSAw
OyBpIDwga3ZtX3Jpc2N2X2dzdGFnZV9wZ2Rfc2l6ZSAvIHNpemVvZihwdGVfdCk7IGkrKykgewo+
ICAgCQlmbHVzaCB8PSBrdm1fcmlzY3ZfZ3N0YWdlX29wX3B0ZShnc3RhZ2UsIGkgKiBwYWdlX3Np
emUsICZwZ2RbaV0sCj4gICAJCQkJCQkgbGV2ZWwsIEdTVEFHRV9PUF9DTEVBUik7Cj4gKwkJaWYg
KCEoZ3N0YWdlLT5mbGFncyAmIEtWTV9HU1RBR0VfRkxBR1NfTE9DQUwpICYmIG1heV9ibG9jayAm
Jgo+ICsJCSAgICAobmVlZF9yZXNjaGVkKCkgfHwgcndsb2NrX25lZWRicmVhaygmZ3N0YWdlLT5r
dm0tPm1tdV9sb2NrKSkpIHsKPiArCQkJaWYgKGZsdXNoKSB7Cj4gKwkJCQlrdm1fZmx1c2hfcmVt
b3RlX3RsYnMoZ3N0YWdlLT5rdm0pOwo+ICsJCQkJZmx1c2ggPSBmYWxzZTsKPiArCQkJfQo+ICsJ
CQljb25kX3Jlc2NoZWRfcndsb2NrX3dyaXRlKCZnc3RhZ2UtPmt2bS0+bW11X2xvY2spOwo+ICsJ
CX0KPiArCX0KPiAgIAo+ICAgCXJldHVybiBmbHVzaDsKPiAgIH0KPiBkaWZmIC0tZ2l0IGEvYXJj
aC9yaXNjdi9rdm0vbW11LmMgYi9hcmNoL3Jpc2N2L2t2bS9tbXUuYwo+IGluZGV4IGFhNDI4NzZj
ZTQ4Ny4uODk5Y2UzMzU0MWI4IDEwMDY0NAo+IC0tLSBhL2FyY2gvcmlzY3Yva3ZtL21tdS5jCj4g
KysrIGIvYXJjaC9yaXNjdi9rdm0vbW11LmMKPiBAQCAtODM4LDcgKzgzOCw3IEBAIHZvaWQga3Zt
X3Jpc2N2X21tdV9mcmVlX3BnZChzdHJ1Y3Qga3ZtICprdm0pCj4gICAJd3JpdGVfbG9jaygma3Zt
LT5tbXVfbG9jayk7Cj4gICAJaWYgKGt2bS0+YXJjaC5wZ2QpIHsKPiAgIAkJa3ZtX3Jpc2N2X2dz
dGFnZV9pbml0KCZnc3RhZ2UsIGt2bSk7Cj4gLQkJZmx1c2ggPSBrdm1fcmlzY3ZfZ3N0YWdlX3Vu
bWFwX2FsbCgmZ3N0YWdlKTsKPiArCQlmbHVzaCA9IGt2bV9yaXNjdl9nc3RhZ2VfdW5tYXBfYWxs
KCZnc3RhZ2UsIHRydWUpOwo+ICAgCQlwZ2QgPSBSRUFEX09OQ0Uoa3ZtLT5hcmNoLnBnZCk7Cj4g
ICAJCS8qCj4gICAJCSAqIEtlZXAgcGdkX2xldmVscyB1bmNoYW5nZWQgZm9yIGxvY2tsZXNzIHdh
bGtlcnMgdGhhdCBhbHJlYWR5Cj4gQEAgLTg0NywxMCArODQ3LDkgQEAgdm9pZCBrdm1fcmlzY3Zf
bW11X2ZyZWVfcGdkKHN0cnVjdCBrdm0gKmt2bSkKPiAgIAkJV1JJVEVfT05DRShrdm0tPmFyY2gu
cGdkLCBOVUxMKTsKPiAgIAkJa3ZtLT5hcmNoLnBnZF9waHlzID0gMDsKPiAgIAl9Cj4gLQl3cml0
ZV91bmxvY2soJmt2bS0+bW11X2xvY2spOwo+IC0KPiAgIAlpZiAoZmx1c2gpCj4gICAJCWt2bV9m
bHVzaF9yZW1vdGVfdGxicyhrdm0pOwo+ICsJd3JpdGVfdW5sb2NrKCZrdm0tPm1tdV9sb2NrKTsK
PiAgIAo+ICAgCWlmIChwZ2QpCj4gICAJCWNhbGxfcmN1KCZ2aXJ0X3RvX3BhZ2UocGdkKS0+cmN1
X2hlYWQsIGt2bV9yaXNjdl9tbXVfZnJlZV9wZ2RfcmN1KTsKCkhpIEFudXAsCgpMR1RNLAoKUmV2
aWV3ZWQtYnk6IENsw6ltZW50IEzDqWdlciA8Y2xlbWVudC5sZWdlckBsaW51eC5kZXY+CgpUaGFu
a3MsCgpDbMOpbWVudAoKLS0gCmt2bS1yaXNjdiBtYWlsaW5nIGxpc3QKa3ZtLXJpc2N2QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9rdm0tcmlzY3YK

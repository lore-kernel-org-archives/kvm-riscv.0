Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FBD606A334
	for <kvm-riscv@archiver.kernel.org>; Tue,  8 Dec 2026 15:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yuJgK/qf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=DI9YbvVC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YPFc3qeCbIBlQVMHxU2yXxxfJNzGrCQy4YKIMwKuCLE=; b=yuJgK/qfOHzNKmklPlWtRJybF3
	ISFu9xjJwbJLZ3V2kWr6Yw/+xeuX1mE8YpeLWTGcy2F0Ho1WpdSI5n+2RZiMFK3TDkRu+YN14YD2z
	hiDIeDg5thgrrM7vhCda3HAaaGlmSrMQgymVqvLxpFsSlZsFpHE55Q2YYMmGeMOd4QqRi3FLIqGJz
	DkVozjuFDvIxE/DtTpvOCuiORzn//uKL/9wjjgtWVRT/nwUlSxdgDEvJHcfYhjojACW+T+GDwo5b9
	FhXQLq1sxBY1hqWirTg1NggK8E1QpL+TLjHbsiRBpPF3YUXw0e7Vc5UQE4zg07pWe2WkjLz3ulkTW
	+XEi5aNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawkU-00000009L6G-2dXl;
	Tue, 08 Dec 2026 15:04:58 +0000
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawkO-00000009L4i-1Rp4
	for kvm-riscv@lists.infradead.org;
	Tue, 08 Dec 2026 15:04:56 +0000
Received: by mail-lf1-x12d.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so1527913e87.1
        for <kvm-riscv@lists.infradead.org>; Tue, 08 Dec 2026 07:04:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796742290; cv=none;
        d=google.com; s=arc-20260327;
        b=peRjWIdwjVX40LB3JPL85pGQId0opV/C9trL77cjOkT2Drpj1jCG3KXLcM+Bb8qRtK
         UQIMmXpVpI/7/r/bDThA+Vap+rm1ZBuUH7ZguRJSYrmO/00c2mD7wUy2JbvNx7dh+ifj
         EvDmF79/9BIMEQAIqKHI912CPlVWaR3AUcnZpTNI2RNp22oe3FhKHp4PiuXlVyQzVn+W
         niJIilch737XnKm7/YvT3PIiiXt8UjTGoEPkLGVVOYVleG8WHtXxtMNdDi9NUsHggfJt
         g5CMqxkeEC47YoXBvi63p2qc0eyLuxOfwka59kCBCCcnsws/thrg9JNI1kAdgtxwH0UI
         2lqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HgK0jiQ4oNdlwzaSYEUjzrFod2YP+CDwVxUUKRVUr9Y=;
        fh=QKmC6OHcfLCEfN0FNm3PYjClselBfEBXRpC7u1hPIWU=;
        b=fi5IWbjBlNvbYeSFKvAn2+8K+Z75NL8zKsOkHcMGGK5b2oCh+yAHCzhTCqctW8IcHH
         rxCx01OrKszf9nn5o0wP8+getTHGbMfwbZvs2tDyuP9kaDrjYg+XzZ39ldS/YFQM10jV
         FOL9wjVo/aQZ2SBNkGdC/Rbn9Xh+5Fj0WJEZvqd4Xj7Rdoo8cBECYx9k83UmnIQLpI2H
         Q76D14xuwb3uQoiHJu3Yk0mEkpVKsie+Bn9lSqbfxUlZdxS7+dcbXb/UPk0IO9lkWhPU
         06vKzaBY8iRK5sx1MQVhZEWc07gIhl1GiTAsb4QV6s5W17+r6XM0JNGD9L62F8Chjs4q
         CCbQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796742290; x=1797347090; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HgK0jiQ4oNdlwzaSYEUjzrFod2YP+CDwVxUUKRVUr9Y=;
        b=DI9YbvVCtTNa0g/Nwg8iPptpDZAivw8dCgfo6j0SkaXMKEuANghIvAAGACvPXS/izA
         YNY4FKO5cvlsyY12dudTMEIVzkN6vNHbc0QjQiBfFlCIAib2/j2DJ11NcFYSZ15OZI0J
         C9e3mwLPaUnwLl/N+HUZS7+77FjydaA7TZ2FuUBBotcjgy94jebvnMJTjtMom7zXaGYK
         KFc86CQt93hO4eQRM9oiClDaqBTD7szsRmlKPPr3Nf5TfbwszyaJvsDKcGSJ3ucGYCSa
         HoN02jcmOYDKsa9m8B63P9pr02TWxIlXdjI1PRWQo4XeTwbVDcFUEXorCF8CJJOTU8pQ
         LtvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742290; x=1797347090;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HgK0jiQ4oNdlwzaSYEUjzrFod2YP+CDwVxUUKRVUr9Y=;
        b=o84f1cPK8EWIkupJBSHqCYrnE9HhdfYsDDHKq8hLTe1QNknxx2tFN1fgZV7g6Tmfwg
         j0UDo3WjtbuObCyPEP4LNgBQxvREzmW9/BX7+n7mro0l2ciTtzjMSCcsONrlGcyDdDQh
         D56RYirKykSb5LU2TosE1GmFTcyYq5DZAevTHdo10oXUYUUE1WWml2pZSkd6nRT61CL0
         fz/PRyb7MI7/njZvWX3UeT5MVSwxsTwa1AiMNnoBd0rBMtieqJGZOnvfLAyghgLYr2kO
         RD6G5Lo7XTA3sNuMu3VwZPS/eRHL+26+iSQYz+b25gUUvgp3/NJnS9kUWlQb8RN0Jvx8
         Sqcw==
X-Forwarded-Encrypted: i=1; AL+hErGC52BABrOl7/m11mWRCPBBylKG1KXNSiLg8TTJd7uoZCJKCUgorlrT+eyMovxJzxfxpBLrtd67MuE=@lists.infradead.org
X-Gm-Message-State: AB4q+uEV/0whcOUIWMBqpgFlc7vj2RK2U/qEtJ99aOS0NjrJ/Hjm0YzY
	F651aO8WT2D/q5C3rC7p3Foafp8n3UGlDCQ/uoa+VUbO1T5+0QsyFoGjEyzfZ3oU2hf+DBF5RUO
	DjJPN7DqoMUKaWSHkZl76JxJxZUCfR9tJooNg5IYxRw==
X-Gm-Gg: AZFdTZevc58cpsuIGXf0cFGZXacclnMJdnmRuNPD4E0KPN7joouvFkALYYfKcB3WzjQ
	ex71bLESIWxK6EvHFTkK/EKOB00B7JMkX8/IjkfgL6Kr/wHrsNavV9WXpHdkfF1MccaH0PO+D0P
	Ce/8sJBl3iMBUNsY6la0VR8YO5N1OxRDUZIViE1ac34QO0IMPWJcqjRjVLPpNv9RvFpHSQl442z
	ChfpLUfHrA6DcpfuXfWro5SxtRRt8+rcU1gv2vuJ29VoseCgqN56REcNO3Yo6LNtVYk/glQzBnP
	0pvTq2NMmAx1RZ7QUoHYK5s8lQzWRMV+RFF1fBTZfN5o4PIdOSoi4LQcI8nkV3knHnCQDkDZQya
	XUoMKOuIqIbCOK6g/e0rKarUPh2RHM8YDAZ9MJMVpIUZf+loXHNoaLw6Pxzwulo1l8jTkHo7566
	dcHSTP8YbcA8nVTZ+zCKg5w/S+7JRKc8dNHvpegfeXt2Ioy32axlCQ4Gt8
X-Received: by 2002:ac2:4e07:0:b0:5c3:a467:93b8 with SMTP id
 2adb3069b0e04-5c3a46794f6mr1408508e87.45.1796742289838; Tue, 08 Dec 2026
 07:04:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com> <20261207121017.2781650-2-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261207121017.2781650-2-anup.patel@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 8 Dec 2026 20:34:37 +0530
X-Gm-Features: Aa3M54r3J4axYTi4J2IwV0Ao8I9-tR9AbGrm51wQlP7k1OP3xFPig8_ALvPfoIU
Message-ID: <CAAhSdy0Lgk-f7t5vrJdKA3Z-Kn-RX5VtVZTpuu=zRTNjK4bjWA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] RISC-V: KVM: Use cond_resched_rwlock_write() in kvm_riscv_gstage_unmap_all()
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>, 
	Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Clement Leger <clement.leger@linux.dev>, Can Qi <qican5708@163.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_070452_422775_EC6CAA0A 
X-CRM114-Status: GOOD (  22.34  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgNywgMjAyNiBhdCA1OjQw4oCvUE0gQW51cCBQYXRlbCA8YW51cC5wYXRlbEBv
c3MucXVhbGNvbW0uY29tPiB3cm90ZToKPgo+IFRoZSBrdm1fcmlzY3ZfZ3N0YWdlX3VubWFwX2Fs
bCgpIG1heSB0YWtlIGxvbmdlciB0aW1lIHdoZW4gY2xlYXJpbmcgYQo+IGxhcmdlIEctc3RhZ2Ug
cGFnZSB0YWJsZSBzbyBhbGxvdyBrdm1fcmlzY3ZfZ3N0YWdlX3VubWFwX2FsbCgpIHRvIGRyb3AK
PiBtbXVfbG9jayBhbmQgeWllbGQgKGp1c3QgbGlrZSBrdm1fcmlzY3ZfZ3N0YWdlX3VubWFwX3Jh
bmdlKCkpLgo+Cj4gQWxzbywgZGV0YWNoIGt2bS0+YXJjaC5wZ2QgYW5kIGt2bS0+YXJjaC5wZ2Rf
cGh5cyB1bmRlciBtbXVfbG9jayBiZWZvcmUKPiB1bm1hcHBpbmcgYW5kIHlpZWxkaW5nIHRvIGF2
b2lkIGEgdXNlLWFmdGVyLWZyZWUgb24gcGdkLgo+Cj4gRml4ZXM6IGU5YmY0OWJiYzQyMiAoIlJJ
U0MtVjogS1ZNOiBGaXggRy1zdGFnZSBwYWdlIHRhYmxlIG1lbW9yeSBsZWFrIG9uIFZNIGRlc3Ry
b3kiKQo+IFJldmlld2VkLWJ5OiBDbGVtZW50IExlZ2VyIDxjbGVtZW50LmxlZ2VyQGxpbnV4LmRl
dj4KPiBDby1kZXZlbG9wZWQtYnk6IENhbiBRaSA8cWljYW41NzA4QDE2My5jb20+Cj4gU2lnbmVk
LW9mZi1ieTogQ2FuIFFpIDxxaWNhbjU3MDhAMTYzLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBBbnVw
IFBhdGVsIDxhbnVwLnBhdGVsQG9zcy5xdWFsY29tbS5jb20+CgpRdWV1ZWQgdGhpcyBwYXRjaCBm
b3IgTGludXgtNy41CgpSZWdhcmRzLApBbnVwCgo+IC0tLQo+IENoYW5nZXMgc2luY2UgdjI6Cj4g
IC0gTm8gbmVlZCB0byBkbyBjYWxsX3JjdSgpIGluIGt2bV9yaXNjdl9tbXVfZnJlZV9wZ2QoKQo+
ICAgIHdpdGggTU1VIHdyaXRlIGxvY2sgaGVsZC4KPiAgLSBBdm9pZCB1c2UtYWZ0ZXItZnJlZSBv
biBwZ2QgaW4ga3ZtX3Jpc2N2X21tdV9mcmVlX3BnZCgpLgo+IENoYW5nZXMgc2luY2UgdjE6Cj4g
IC0gQWRkcmVzcyBzYXNoaWtvJ3MgY29tbWVudCBieSBkb2luZyBjYWxsX3JjdSgpIGluCj4gICAg
a3ZtX3Jpc2N2X21tdV9mcmVlX3BnZCgpIHdpdGggTU1VIHdyaXRlIGxvY2sgaGVsZC4KPiAgLSBB
ZGRyZXNzIHNhY2hpa28ncyBjb21tZW50IGJ5IGFkZGluZyB5aWVsZCB0bwo+ICAgIGt2bV9yaXNj
dl9nc3RhZ2VfdW5tYXBfYWxsKCkuCj4gLS0tCj4gIGFyY2gvcmlzY3YvaW5jbHVkZS9hc20va3Zt
X2dzdGFnZS5oIHwgIDQgKysrLQo+ICBhcmNoL3Jpc2N2L2t2bS9nc3RhZ2UuYyAgICAgICAgICAg
ICB8IDE4ICsrKysrKysrKysrKysrKystLQo+ICBhcmNoL3Jpc2N2L2t2bS9tbXUuYyAgICAgICAg
ICAgICAgICB8ICA4ICsrKy0tLS0tCj4gIDMgZmlsZXMgY2hhbmdlZCwgMjIgaW5zZXJ0aW9ucygr
KSwgOCBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNt
L2t2bV9nc3RhZ2UuaCBiL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20va3ZtX2dzdGFnZS5oCj4gaW5k
ZXggOWEyMGJkNzk1MTU5Li5hYTIxYzFmOWVmOWMgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9yaXNjdi9p
bmNsdWRlL2FzbS9rdm1fZ3N0YWdlLmgKPiArKysgYi9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2t2
bV9nc3RhZ2UuaAo+IEBAIC0xNiw2ICsxNiw3IEBAIHN0cnVjdCBrdm1fZ3N0YWdlIHsKPiAgICAg
ICAgIHVuc2lnbmVkIGxvbmcgdm1pZDsKPiAgICAgICAgIHBnZF90ICpwZ2Q7Cj4gICAgICAgICB1
bnNpZ25lZCBsb25nIHBnZF9sZXZlbHM7Cj4gKyAgICAgICB2b2lkICgqZmx1c2hfdGxicykoc3Ry
dWN0IGt2bSAqa3ZtKTsKPiAgICAgICAgIHZvaWQgKCpmbHVzaF90bGJzX3JhbmdlKShzdHJ1Y3Qg
a3ZtICprdm0sIGdmbl90IGdmbiwgdTY0IG5yX3BhZ2VzKTsKPiAgICAgICAgIHZvaWQgKCp5aWVs
ZCkoc3RydWN0IGt2bSAqa3ZtKTsKPiAgfTsKPiBAQCAtODUsNyArODYsNyBAQCBib29sIGt2bV9y
aXNjdl9nc3RhZ2Vfb3BfcHRlKHN0cnVjdCBrdm1fZ3N0YWdlICpnc3RhZ2UsIGdwYV90IGFkZHIs
Cj4gIGJvb2wga3ZtX3Jpc2N2X2dzdGFnZV91bm1hcF9yYW5nZShzdHJ1Y3Qga3ZtX2dzdGFnZSAq
Z3N0YWdlLAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBncGFfdCBzdGFydCwg
Z3BhX3Qgc2l6ZSwgYm9vbCBtYXlfYmxvY2spOwo+Cj4gLWJvb2wga3ZtX3Jpc2N2X2dzdGFnZV91
bm1hcF9hbGwoc3RydWN0IGt2bV9nc3RhZ2UgKmdzdGFnZSk7Cj4gK2Jvb2wga3ZtX3Jpc2N2X2dz
dGFnZV91bm1hcF9hbGwoc3RydWN0IGt2bV9nc3RhZ2UgKmdzdGFnZSwgYm9vbCBtYXlfYmxvY2sp
Owo+Cj4gIGJvb2wga3ZtX3Jpc2N2X2dzdGFnZV93cF9yYW5nZShzdHJ1Y3Qga3ZtX2dzdGFnZSAq
Z3N0YWdlLCBncGFfdCBzdGFydCwgZ3BhX3QgZW5kKTsKPiAgYm9vbCBrdm1fcmlzY3ZfZ3N0YWdl
X2FnZV9yYW5nZShzdHJ1Y3Qga3ZtX2dzdGFnZSAqZ3N0YWdlLCBncGFfdCBzdGFydCwKPiBAQCAt
MTIwLDYgKzEyMSw3IEBAIHN0YXRpYyBpbmxpbmUgdm9pZCBrdm1fcmlzY3ZfZ3N0YWdlX2luaXQo
c3RydWN0IGt2bV9nc3RhZ2UgKmdzdGFnZSwgc3RydWN0IGt2bSAqCj4gICAgICAgICBnc3RhZ2Ut
PnZtaWQgPSBSRUFEX09OQ0Uoa3ZtLT5hcmNoLnZtaWQudm1pZCk7Cj4gICAgICAgICBnc3RhZ2Ut
PnBnZCA9IFJFQURfT05DRShrdm0tPmFyY2gucGdkKTsKPiAgICAgICAgIGdzdGFnZS0+cGdkX2xl
dmVscyA9IGt2bS0+YXJjaC5wZ2RfbGV2ZWxzOwo+ICsgICAgICAgZ3N0YWdlLT5mbHVzaF90bGJz
ID0gTlVMTDsKPiAgICAgICAgIGdzdGFnZS0+Zmx1c2hfdGxic19yYW5nZSA9IE5VTEw7Cj4gICAg
ICAgICBnc3RhZ2UtPnlpZWxkID0gTlVMTDsKPiAgfQo+IGRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2
L2t2bS9nc3RhZ2UuYyBiL2FyY2gvcmlzY3Yva3ZtL2dzdGFnZS5jCj4gaW5kZXggYzk2NDFjZjVk
NjJlLi44YWJhNDI2YTMyOTAgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9yaXNjdi9rdm0vZ3N0YWdlLmMK
PiArKysgYi9hcmNoL3Jpc2N2L2t2bS9nc3RhZ2UuYwo+IEBAIC01MDcsNyArNTA3LDcgQEAgYm9v
bCBrdm1fcmlzY3ZfZ3N0YWdlX3VubWFwX3JhbmdlKHN0cnVjdCBrdm1fZ3N0YWdlICpnc3RhZ2Us
Cj4gICAqIGt2bV9yaXNjdl9nc3RhZ2VfdW5tYXBfcmFuZ2UoKSBvbmx5IGNsZWFycyBsZWFmIFBU
RXMgYW5kIGxlYXZlcyB0aGUKPiAgICogcGFnZSB0YWJsZXMgaW4gcGxhY2UsIHNvIGl0IGNhbm5v
dCBiZSB1c2VkIHRvIHRlYXIgZG93biBhIEctc3RhZ2UuCj4gICAqLwo+IC1ib29sIGt2bV9yaXNj
dl9nc3RhZ2VfdW5tYXBfYWxsKHN0cnVjdCBrdm1fZ3N0YWdlICpnc3RhZ2UpCj4gK2Jvb2wga3Zt
X3Jpc2N2X2dzdGFnZV91bm1hcF9hbGwoc3RydWN0IGt2bV9nc3RhZ2UgKmdzdGFnZSwgYm9vbCBt
YXlfYmxvY2spCj4gIHsKPiAgICAgICAgIHUzMiBsZXZlbCA9IGdzdGFnZS0+cGdkX2xldmVscyAt
IDE7Cj4gICAgICAgICBwdGVfdCAqcGdkID0gKHB0ZV90ICopZ3N0YWdlLT5wZ2Q7Cj4gQEAgLTUx
Nyw5ICs1MTcsMjMgQEAgYm9vbCBrdm1fcmlzY3ZfZ3N0YWdlX3VubWFwX2FsbChzdHJ1Y3Qga3Zt
X2dzdGFnZSAqZ3N0YWdlKQo+ICAgICAgICAgaWYgKGdzdGFnZV9sZXZlbF90b19wYWdlX3NpemUo
Z3N0YWdlLCBsZXZlbCwgJnBhZ2Vfc2l6ZSkpCj4gICAgICAgICAgICAgICAgIHJldHVybiBmYWxz
ZTsKPgo+IC0gICAgICAgZm9yIChpID0gMDsgaSA8IGt2bV9yaXNjdl9nc3RhZ2VfcGdkX3NpemUg
LyBzaXplb2YocHRlX3QpOyBpKyspCj4gKyAgICAgICBmb3IgKGkgPSAwOyBpIDwga3ZtX3Jpc2N2
X2dzdGFnZV9wZ2Rfc2l6ZSAvIHNpemVvZihwdGVfdCk7IGkrKykgewo+ICAgICAgICAgICAgICAg
ICBmbHVzaCB8PSBrdm1fcmlzY3ZfZ3N0YWdlX29wX3B0ZShnc3RhZ2UsIGkgKiBwYWdlX3NpemUs
ICZwZ2RbaV0sCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIGxldmVsLCBHU1RBR0VfT1BfQ0xFQVIpOwo+ICsgICAgICAgICAgICAgICBpZiAoZ3N0YWdl
LT5mbHVzaF90bGJzICYmIGdzdGFnZS0+eWllbGQgJiYgbWF5X2Jsb2NrICYmCj4gKyAgICAgICAg
ICAgICAgICAgICAobmVlZF9yZXNjaGVkKCkgfHwgcndsb2NrX25lZWRicmVhaygmZ3N0YWdlLT5r
dm0tPm1tdV9sb2NrKSkpIHsKPiArICAgICAgICAgICAgICAgICAgICAgICBpZiAoZmx1c2gpIHsK
PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdzdGFnZS0+Zmx1c2hfdGxicyhnc3Rh
Z2UtPmt2bSk7Cj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBmbHVzaCA9IGZhbHNl
Owo+ICsgICAgICAgICAgICAgICAgICAgICAgIH0KPiArICAgICAgICAgICAgICAgICAgICAgICBn
c3RhZ2UtPnlpZWxkKGdzdGFnZS0+a3ZtKTsKPiArICAgICAgICAgICAgICAgfQo+ICsgICAgICAg
fQo+ICsKPiArICAgICAgIGlmIChmbHVzaCAmJiBnc3RhZ2UtPmZsdXNoX3RsYnMpIHsKPiArICAg
ICAgICAgICAgICAgZ3N0YWdlLT5mbHVzaF90bGJzKGdzdGFnZS0+a3ZtKTsKPiArICAgICAgICAg
ICAgICAgZmx1c2ggPSBmYWxzZTsKPiArICAgICAgIH0KPgo+ICAgICAgICAgcmV0dXJuIGZsdXNo
Owo+ICB9Cj4gZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3Yva3ZtL21tdS5jIGIvYXJjaC9yaXNjdi9r
dm0vbW11LmMKPiBpbmRleCAxZjg2ZjgwZGFjOWIuLmMyYTE1MTk3NDE2NiAxMDA2NDQKPiAtLS0g
YS9hcmNoL3Jpc2N2L2t2bS9tbXUuYwo+ICsrKyBiL2FyY2gvcmlzY3Yva3ZtL21tdS5jCj4gQEAg
LTgzMiwxMiArODMyLDEyIEBAIHZvaWQga3ZtX3Jpc2N2X21tdV9mcmVlX3BnZChzdHJ1Y3Qga3Zt
ICprdm0pCj4gIHsKPiAgICAgICAgIHN0cnVjdCBrdm1fZ3N0YWdlIGdzdGFnZTsKPiAgICAgICAg
IHZvaWQgKnBnZCA9IE5VTEw7Cj4gLSAgICAgICBib29sIGZsdXNoID0gZmFsc2U7Cj4KPiAgICAg
ICAgIHdyaXRlX2xvY2soJmt2bS0+bW11X2xvY2spOwo+ICAgICAgICAgaWYgKGt2bS0+YXJjaC5w
Z2QpIHsKPiAgICAgICAgICAgICAgICAga3ZtX3Jpc2N2X2dzdGFnZV9pbml0KCZnc3RhZ2UsIGt2
bSk7Cj4gLSAgICAgICAgICAgICAgIGZsdXNoID0ga3ZtX3Jpc2N2X2dzdGFnZV91bm1hcF9hbGwo
JmdzdGFnZSk7Cj4gKyAgICAgICAgICAgICAgIGdzdGFnZS5mbHVzaF90bGJzID0ga3ZtX2ZsdXNo
X3JlbW90ZV90bGJzOwo+ICsgICAgICAgICAgICAgICBnc3RhZ2UueWllbGQgPSByaXNjdl9tbXVf
cmVzY2hlZF9yd2xvY2tfd3JpdGU7Cj4gICAgICAgICAgICAgICAgIHBnZCA9IFJFQURfT05DRShr
dm0tPmFyY2gucGdkKTsKPiAgICAgICAgICAgICAgICAgLyoKPiAgICAgICAgICAgICAgICAgICog
S2VlcCBwZ2RfbGV2ZWxzIHVuY2hhbmdlZCBmb3IgbG9ja2xlc3Mgd2Fsa2VycyB0aGF0IGFscmVh
ZHkKPiBAQCAtODQ1LDEyICs4NDUsMTAgQEAgdm9pZCBrdm1fcmlzY3ZfbW11X2ZyZWVfcGdkKHN0
cnVjdCBrdm0gKmt2bSkKPiAgICAgICAgICAgICAgICAgICovCj4gICAgICAgICAgICAgICAgIFdS
SVRFX09OQ0Uoa3ZtLT5hcmNoLnBnZCwgTlVMTCk7Cj4gICAgICAgICAgICAgICAgIGt2bS0+YXJj
aC5wZ2RfcGh5cyA9IDA7Cj4gKyAgICAgICAgICAgICAgIGt2bV9yaXNjdl9nc3RhZ2VfdW5tYXBf
YWxsKCZnc3RhZ2UsIHRydWUpOwo+ICAgICAgICAgfQo+ICAgICAgICAgd3JpdGVfdW5sb2NrKCZr
dm0tPm1tdV9sb2NrKTsKPgo+IC0gICAgICAgaWYgKGZsdXNoKQo+IC0gICAgICAgICAgICAgICBr
dm1fZmx1c2hfcmVtb3RlX3RsYnMoa3ZtKTsKPiAtCj4gICAgICAgICBpZiAocGdkKQo+ICAgICAg
ICAgICAgICAgICBjYWxsX3JjdSgmdmlydF90b19wYWdlKHBnZCktPnJjdV9oZWFkLCBrdm1fcmlz
Y3ZfbW11X2ZyZWVfcGdkX3JjdSk7Cj4gIH0KPiAtLQo+IDIuNDMuMAo+CgotLSAKa3ZtLXJpc2N2
IG1haWxpbmcgbGlzdAprdm0tcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2t2bS1yaXNjdgo=

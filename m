Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD00606A32C
	for <kvm-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 04:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iL/1Gy19;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=aoLddrQN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9Xshd/n13omPfj8C3L3MiLK309aEjenXl+C+2M5KtZc=; b=iL/1Gy19H1T1pEQ+gWrTBqRggI
	pw1/Qnzg8ZpqC0O1iyEx1bQEO5+woiSmHwYUy6zMXfwjMOyZVRIfRua6R78izMDSwJlHL7BuNq2xD
	1I6OvjfmpH3gbDsdR3emXE8+4Y7jYpwfeVM4ujhhEf00SxB7d8cNGnUGjyCv1dXOnCW0eYDJc6Ayy
	j5AjRkdWdAhkPd11mTrnoktaLg3qH7j5dUcRdLveA8CtE33SJVwwc6GXF8oTfdlZ5GzqLwjOe61Qv
	WXLusa5p8nK6fIPxDFIBCoihR+2ZSJrOobARH7EzZs6Rsd42s/aUHcwqbDipcCJrwnvHApc0fAflG
	M3q0f3cQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePDE-000000019RI-43P8;
	Fri, 18 Dec 2026 04:04:57 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePDB-000000019QC-2j1F
	for kvm-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 04:04:55 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so10297265e9.0
        for <kvm-riscv@lists.infradead.org>; Thu, 17 Dec 2026 20:04:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797566691; cv=none;
        d=google.com; s=arc-20260327;
        b=D/VxrrueXMsV8Bw7CwZ2TBT2r9aXbN+Bv33kDLvF7XifrBivAmfBR7leLvlkRTUsJJ
         7Vg/IECI7dlp1d4cg012mH3BlwUU8SaJibfVfvoMEGaFECMYeCtTQn1wo6/XDUwfzsmE
         fHBTQZb/JFtTgKeMsyjRW40Sidlo4/sr8NjBin2nvTKGIaTqg0iQqCu0sk+wnWB2TFbm
         zPkKQsW1P579o0TtryYe2uHYl953I6ZGdRQbsZeEO8UPO+tuYRkwv3sTy8jChNr7st1x
         EDkdGRpSXBOwXF7kQHszaJogObVz3nDGi3SkEFmAaGLxhSpG/POnQyAw4i49iMgrNgqk
         984Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wk3KW6/GhpfhY9VWo+j3qZwJL6Qd7MO/Ju/qKFcUtsY=;
        fh=dtW5rWU3HDmb2bvMXad1+xtjlF/d0gu1sRM401Yx6Dk=;
        b=kH5YoNBjnz26pL5+UDUAu1Hcv6hPkSV1ryHnIzCZwDmhWhoalO9YfveSCfQwkwuhDK
         Zk484a82XvHZGShN5MroVZ8PViCtzM7UcNx8X/C0/KRHseA5pXWDmMNAIE9/YjNYKb5u
         EANrJV+IOYdvZ8SYYXlnmQBBNFDQYTAESUbkAQo2UKxRVKxUH+/CyJVCA14NprBBBO4V
         0qIaGkK04bxvwxbehxOHNd1KhLg9k4siKmc+h+U9SxcW0KCWcLZBQAWpAa8iEtXFEuHw
         r6UNP2fn+qLmKLAPL8iTHv+1JcaZKC/t08Q25EsXv3V1KYcDqpmsqhWIj2AXo43ZbAmd
         m0AA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797566691; x=1798171491; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wk3KW6/GhpfhY9VWo+j3qZwJL6Qd7MO/Ju/qKFcUtsY=;
        b=aoLddrQN54+SGlyiTOPKdb2ZfbRSy9jMQzP4reStc8ZCkrser9SXdFtBe6hp3wfk8X
         ardLEMa1I7+mZs9JFktDOf3XLrXjVoMCXAJkWy+ezVfdxa28UdesmW6e8NMuABfJDSE8
         MHhkMMhXbOCx267Zu6ExI13s9AfS5epJlT7JGmgY+TdNZT40xURXS5sg/En8RaVy4F4S
         T7iw8ghFTYwcMB93QYH5Ymg3NdbGG5UszeK/Ssu3IovM6kckFmapgG6/TCJu/2Bb/F5Q
         U33yir2U21kkQIrYRCTFJmJp7WWlZbXEpiNxFjkQxvS/HWDJ0NPh+uS4EozqLaonq6a4
         hvFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566691; x=1798171491;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wk3KW6/GhpfhY9VWo+j3qZwJL6Qd7MO/Ju/qKFcUtsY=;
        b=xPe521SSpyrs1a69kJuZ5WBfo8Te00+QbNleG/EvUg6C1ZgvfTfcJf3NrwMLKEm1ZS
         iBevpMefi6XbdqlS96TzPHsAEUyqyaenB9DdwPTqi7FE+RhGzqYDXentrRkRNpzptdwf
         KB/zqt4iQLTrv32k71RtguQOEDwENgflZ07wkGLVrw6LgSoGA4sGql6RGrgAeNyaN0Oe
         oK14TLmoi667pG3e+zp1RfH/+0ywOXHNzY3bCa82NgPI1xzr4DL1rui1wysujQjYhlZt
         aUuiVP7+byBC2UjISL7Wp00Ayh67iY2BYZAdjqN6KzvhBc8D+B9NBqclWhuw27xwHa3f
         BjVw==
X-Forwarded-Encrypted: i=1; AL+hErGJovIPpHVDw80OCwNgDmniyqJFXA42jcaFtD8v1UixHWly7I1J83Mz4AfecROq8ZuRVbvZyyJ6Moo=@lists.infradead.org
X-Gm-Message-State: AB4q+uGcKBJPI+MvK8siJ/m3yPdZZdEYk//Gp+dzvLlV5/+YuraZSQPf
	cHatAc2pC1GfBETif2EF+SsVFKRgibflA6OzSMSC0o6TGg8Mea5XEdP5BTCEz6XHZhtW8tNnYgJ
	Isk7e6IW98MZZP7qUIa03x49J8E3BRc7DK8J3ZWRPAg==
X-Gm-Gg: AZFdTZeuK88jF5+btOP3O/uuv1YNxuq6YB0w9CoW4k/i42g2jASdV9X7ydV0jJoth+s
	SJJMA0XhXTQCG/AV9CgavBaQ04oKIvs+adlGdA9v8UBt7+7pEuDunKjRezWGxQVQ3TB22NZX2UX
	svJgCqkaqxbL4rBq58gDa8Ebl0nLGqeEHXMFNapgRKsJFTh5pshDpZ3uw5Lsmu54nnM1R/jAiM/
	Zuqgu1Ca4mx58iII4LkCReqTMDBBvWuH145fC138KVt6LyADUQsvvFNwN9iBP9A9220AEyNO52m
	sXxl1Qoz3wY0avs06NPdx8dKxf19uSSJVa1idaqbVT1z3R8kdNhWRKS4A7UcS3jydGZXztGzIdT
	HXr8vnwoAYSJ3QmtZEJgOGdKSkohEKhLTkGhk2f6J5TUWxizKNJEFN3Y27G21bUp+vcp5/TOiMB
	VIS42WOWrzaoGq9GNb9hLSJFBTjFZSl0GV84nrjv1IJJ+WWEUboFHMqytznvnvEI87bFIx0K2SZ
	EOG
X-Received: by 2002:a05:600c:1394:b0:4bd:9564:39bd with SMTP id
 5b1f17b1804b1-4bd9e0dbd56mr68378385e9.29.1797566691092; Thu, 17 Dec 2026
 20:04:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207121017.2781650-1-anup.patel@oss.qualcomm.com>
 <CAAhSdy20uA7f6RB1sNfNZrWRw+OGLo7p=7hapJN=81mmzR=mkA@mail.gmail.com> <20261217183907.GA599975@ax162>
In-Reply-To: <20261217183907.GA599975@ax162>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 18 Dec 2026 09:34:39 +0530
X-Gm-Features: Aa3M54oWLLGpDIr8d1zaKhtUIaPwA8LqLVHzjIk1BoqwqEDS8rjInjGTZqSjL9k
Message-ID: <CAAhSdy0aMdhv2E6acD-EN6R=nxmmdDLXdBLyhGXBbjVGvP2GSg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock
 when yielding
To: Nathan Chancellor <nathan@kernel.org>
Cc: Anup Patel <anup.patel@oss.qualcomm.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Paul Walmsley <pjw@kernel.org>, Atish Patra <atish.patra@linux.dev>, 
	Andrew Jones <andrew.jones@linux.dev>, Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Kyle Zeng <kylebot@openai.com>, stable@vger.kernel.org, 
	Clement Leger <clement.leger@linux.dev>, Sean Christopherson <seanjc@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_200453_730475_B7533F95 
X-CRM114-Status: GOOD (  19.74  )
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMTgsIDIwMjYgYXQgMTI6MDnigK9BTSBOYXRoYW4gQ2hhbmNlbGxvciA8bmF0
aGFuQGtlcm5lbC5vcmc+IHdyb3RlOgo+Cj4gSGkgQW51cCwKPgo+IE9uIFR1ZSwgRGVjIDA4LCAy
MDI2IGF0IDA4OjM0OjA1UE0gKzA1MzAsIEFudXAgUGF0ZWwgd3JvdGU6Cj4gPiBPbiBNb24sIERl
YyA3LCAyMDI2IGF0IDU6NDPigK9QTSBBbnVwIFBhdGVsIDxhbnVwLnBhdGVsQG9zcy5xdWFsY29t
bS5jb20+IHdyb3RlOgo+ID4gPgo+ID4gPiBGcm9tOiBLeWxlIFplbmcgPGt5bGVib3RAb3BlbmFp
LmNvbT4KPiA+ID4KPiA+ID4gV2hlbiB1bm1hcHBpbmcgYSBHUEEgcmFuZ2UsIGZsdXNoIFRMQnMg
Zm9yIHRoZSBwcm9jZXNzZWQgR1BBIHJhbmdlICpiZWZvcmUqCj4gPiA+IGRyb3BwaW5nIG1tdV9s
b2NrLiBUaGUgRU5USVJFIHBvaW50IG9mIGhvbGRpbmcgbW11X2xvY2sgaXMgdG8gZW5zdXJlIG90
aGVyCj4gPiA+IE1NVSBvcGVyYXRpb25zIHdpbGwgZWl0aGVyIHNlZSB0aGUgcHJlc2VudCBzdGFn
ZS0yIFBURXMsIG9yIGNhbiByZWx5IG9uIGFueQo+ID4gPiByZWZlcmVuY2VzIHRvIHRoZSBvbGQg
UFRFcyBiZWluZyBmdWxseSB6YXBwZWQuCj4gLi4uCj4gPiBRdWV1ZWQgdGhpcyBwYXRjaCBmb3Ig
TGludXgtNy41Cj4gLi4uCj4gPiA+IGRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2t2bS9tbXUuYyBi
L2FyY2gvcmlzY3Yva3ZtL21tdS5jCj4gPiA+IGluZGV4IGU5MmQ1NjRmOWM3Ny4uMWY4NmY4MGRh
YzliIDEwMDY0NAo+ID4gPiAtLS0gYS9hcmNoL3Jpc2N2L2t2bS9tbXUuYwo+ID4gPiArKysgYi9h
cmNoL3Jpc2N2L2t2bS9tbXUuYwo+ID4gPiBAQCAtMjA1LDE2ICsyMDcsMTQgQEAgdm9pZCBrdm1f
YXJjaF9mbHVzaF9zaGFkb3dfbWVtc2xvdChzdHJ1Y3Qga3ZtICprdm0sCj4gPiA+ICAgICAgICAg
Z3BhX3QgZ3BhID0gc2xvdC0+YmFzZV9nZm4gPDwgUEFHRV9TSElGVDsKPiA+ID4gICAgICAgICBw
aHlzX2FkZHJfdCBzaXplID0gc2xvdC0+bnBhZ2VzIDw8IFBBR0VfU0hJRlQ7Cj4gPiA+ICAgICAg
ICAgc3RydWN0IGt2bV9nc3RhZ2UgZ3N0YWdlOwo+ID4gPiAtICAgICAgIGJvb2wgZmx1c2g7Cj4g
PiA+Cj4gPiA+ICAgICAgICAga3ZtX3Jpc2N2X2dzdGFnZV9pbml0KCZnc3RhZ2UsIGt2bSk7Cj4g
PiA+ICsgICAgICAgZ3N0YWdlLmZsdXNoX3RsYnNfcmFuZ2UgPSBrdm1fZmx1c2hfcmVtb3RlX3Rs
YnNfcmFuZ2U7Cj4gPiA+ICsgICAgICAgZ3N0YWdlLnlpZWxkID0gcmlzY3ZfbW11X3Jlc2NoZWRf
cndsb2NrX3dyaXRlOwo+ID4gPgo+ID4gPiAgICAgICAgIHdyaXRlX2xvY2soJmt2bS0+bW11X2xv
Y2spOwo+ID4gPiAtICAgICAgIGZsdXNoID0ga3ZtX3Jpc2N2X2dzdGFnZV91bm1hcF9yYW5nZSgm
Z3N0YWdlLCBncGEsIHNpemUsIGZhbHNlKTsKPiA+ID4gKyAgICAgICBrdm1fcmlzY3ZfZ3N0YWdl
X3VubWFwX3JhbmdlKCZnc3RhZ2UsIGdwYSwgc2l6ZSwgZmFsc2UpOwo+ID4gPiAgICAgICAgIHdy
aXRlX3VubG9jaygma3ZtLT5tbXVfbG9jayk7Cj4gPiA+IC0gICAgICAgaWYgKGZsdXNoKQo+ID4g
PiAtICAgICAgICAgICAgICAga3ZtX2ZsdXNoX3JlbW90ZV90bGJzX3JhbmdlKGt2bSwgZ3BhID4+
IFBBR0VfU0hJRlQsCj4gPiA+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgc2l6ZSA+PiBQQUdFX1NISUZUKTsKPiA+ID4gIH0KPiA+ID4KPiA+ID4gIHN0YXRpYyB2
b2lkIG1tdV9zcGxpdF9tZW1vcnlfcmVnaW9uKHN0cnVjdCBrdm0gKmt2bSwgaW50IHNsb3QpCj4K
PiBUaGUgdmVyc2lvbiBvZiB0aGlzIHBhdGNoIGFwcGxpZWQgdG8geW91ciBLVk0gdHJlZSB0aGF0
IGlzIG5vdyBmbG93aW5nCj4gaW50byAtbmV4dCAoNjY0YzZhNTA4ZDkzMGNhZmQ5ZDNjN2Q3ZDYz
ZDY5M2VlZDMwYTE4MCkgaXMgbWlzc2luZyB0aGUKPiBmaXJzdCBkZWxldGlvbiBsaW5lIG9mIHRo
aXMgaHVuaywgcmVzdWx0aW5nIGluIHRoZSBmb2xsb3dpbmcgYnVpbGQKPiB3YXJuaW5nIGluIG5l
eHQtMjAyNjEyMTc6Cj4KPiAgIGFyY2gvcmlzY3Yva3ZtL21tdS5jOiBJbiBmdW5jdGlvbiAna3Zt
X2FyY2hfZmx1c2hfc2hhZG93X21lbXNsb3QnOgo+ICAgYXJjaC9yaXNjdi9rdm0vbW11LmM6MjEw
OjE0OiB3YXJuaW5nOiB1bnVzZWQgdmFyaWFibGUgJ2ZsdXNoJyBbLVd1bnVzZWQtdmFyaWFibGVd
Cj4gICAgIDIxMCB8ICAgICAgICAgYm9vbCBmbHVzaDsKPiAgICAgICAgIHwgICAgICAgICAgICAg
IF5+fn5+CgpUaGFua3MgZm9yIHJlcG9ydGluZy4gVGhlcmUgd2FzIGEgbGFzdCBtaW51dGUgcmVi
YXNlIG9mIHJpc2N2X2t2bV9uZXh0CnVwb24gNy40LXJjNiB0byBhdm9pZCBhIGNvbmZsaWN0LiBV
bmZvcnR1bmF0ZWx5LCBJIG1pc3NlZCBkcm9wcGluZyB0aGUKImJvb2wgZmx1c2giIGxpbmUgaW4g
cmViYXNlLiBJIHdpbGwgaW5mb3JtIFBhb2xvIGFib3V0IHRoaXMuCgpSZWdhcmRzLApBbnVwCgot
LSAKa3ZtLXJpc2N2IG1haWxpbmcgbGlzdAprdm0tcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2t2bS1yaXNjdgo=

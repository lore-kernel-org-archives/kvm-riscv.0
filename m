Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBCA606A325
	for <kvm-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 04:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ACM+jxmJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=rYtAoLJM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LLteUdmVCU7r1jUHWGCJd/nP+vsO91zH61tVD0iW4aQ=; b=ACM+jxmJzI6f7hQwD7lpF3FA57
	0sLqAmmJ0fRmY2iRvLsEztpfjc8AJTsxOeiTenJnfE9MasB/pc0RTDCAWVq8f2z8j8nsqSLgtaZ5X
	wRP2a/+FLyKaz0dj5yIBaWxZh1iqhj1GzcZYT9I42iB6m96YumCofcJi6E1TZUbacbLLR84i76dpJ
	PhKbXftMZm711URU+nWE40hUN7tuxIjMbomGFKl4iMvFH1w8crN9zMKeHiOj0BArY2eqj12E/Y2nq
	+zB36s+oYDMBScxKfpAi/XHJxvi2BdN5FsFjjMFjkvsKajmp/AzOiGkHsmba4Un45NCpryItqFjHI
	Lo1TBMOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXt0B-00000003CUC-3l5l;
	Mon, 30 Nov 2026 04:28:31 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXt08-00000003CT5-3vZJ
	for kvm-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 04:28:30 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so81600905e9.3
        for <kvm-riscv@lists.infradead.org>; Sun, 29 Nov 2026 20:28:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796012906; cv=none;
        d=google.com; s=arc-20260327;
        b=roX6AR/7ZGP54jgt9jdjyHL6FfqMtXQGfIjTYA7yYB0rZRd2q1/pS0KNRJfMCNCFwO
         uWTHfImQkO9MrvbwCkOtqgTnGzgEleiFfcRlwyEdSX80OXPtGXBgT1D+IYKbPDf4IGGZ
         YXUpkWCzduENndifra5tJU+58i1YkBlwi7oUv1wXGjAFAt6D0TsINNMYZdrJXVE94WHw
         4WJZd4WO042BLBgYb6I9lRh753U8QVZuhpBDfLA1SjlFR37rrOaS3o9328UqcETToX88
         ksdNEQ9X9b1k5kHsT4ysV1OlDxJVyIy/wC371yoqO0oYIp5WRzEKGJOnspMHism9vvhn
         4Z0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
        fh=klLaSQByMKpbfQIoCOBQDEEQcGQy824QSYlOZtMESE4=;
        b=JYSQ2IkkyFdbempLy+2LYAXftc9FjE6WpRf+dUs2/+JdyAn7OA1KvxupxCN+03Kjwi
         kckHIZGxoIpg3W3BUQ9vcvXMOKojh5AAW7ATIHaGaDtFzjybDBfOX4TcxJfeRYU5E4B6
         vFqdrItRYim6koFsYkVnj0ScOrt19nEOXEjuC4b/bKloZTmlV+ikGZRq2db+GEl7tyMS
         KC2nu0wvafO5k59r3uWUII3T+9IUpwDSAfMp1JSaM8/i+b8Uc6F3cZXhZfgo8ImZTg4S
         WmpRUKPToqKfkAMPXQgfDUgTdwdDZzXKwuDJuTB7D0U4Y/6xr1tK3yLvVbBV22ugfklN
         YU5w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796012906; x=1796617706; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
        b=rYtAoLJMYjsy0dcN4o/IhVi2I9UrM7wGvoLn55wTUQaoms9bAIxRxHdaGAQEMn+D/5
         J0IFlkE4tyJZtyNx7H0XJO9700JVfzmIZLdiM77B5pvoyxp0NOKyfXPBy9MyPJrcr4+x
         zVgXZdjf3X6HGmFUZuPWM5MkGiE75tGOFZDh1QBxnTXSbqzNhX6O5Q1l23YPOhMn5ejO
         7nmBLac3UXsopzfvu8yr225+6uG27YN72ohZE4U+n5kMInUnwi79tbnEGRykHo8QSjQR
         qkWGvbj5sAlnpblS6lv0HuPsujva5zDLd8GvUfX2H1zic5YBbLHlBRHDmDuRAeTXoKck
         UYlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012906; x=1796617706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+373NbJTG3iu55N6zF5eE9VxgGEZ0RQsPZ7KjIzSaA=;
        b=SoZLr6j1GaA/ofRIpoI4TAu1ru8ZL2mzLl/uKhAySjPAxC72gbsmVOc0AxZgTyE382
         f1DZwwV3ocYpFSPWqhcecQiX0CIXWMZRWJVKewSJHM5p/4sIt5T4nS8AY1bzgBwK1Tn/
         2E9M+cDzeVti1J2jAmSq7BAKNWqGWSuvLlQev6iDW4V8EZD2U/z2W8EpDvsn1NeMBC9w
         7My0ueNVL7dOEJH6kcguoVtkWrPzQdx73QCdlqUCiY94GLvzJtiz7/cCkk5Dan/MVRq5
         T1+kCafJb+0qZaKL6Jn78TlzaX7d02Rrf3wnEWbKFyJ02bmWVE1+mb1ZvxgOb6ahestA
         pHBQ==
X-Forwarded-Encrypted: i=1; AL+hErEmo5qqar3epj8QEUONhykQyme1VIbyO5B38RAmXpdTnH/wvjFcx6fo6CoEtXvNK5At0lAcdEA24eo=@lists.infradead.org
X-Gm-Message-State: APuU4Z/vOYjGaZ/b+COAk3V9s/3KjaGtTFX5JASTSsu1hNaQIVKOufYS
	3j64WbBFZixg3abDYBi7H3815M3TuT1oksHVT190kQFyx40FTXFtBNZymj6mnSnxVmNWGeDTpor
	7vEAKQHqO9oaB93wLmL4aypt/igueduMuVNY3X0avTQ==
X-Gm-Gg: AZFdTZfjdXfUcKPNSgOYtyBBQjPrp4oNCPz4M0vPva9ZBEtvi1WfshSWU9ejTGfAd79
	gTdG4hDSnm2Ktje96OOYAd77UJr2lKP2wj62SjxeW+r2fIH813H80gOzVI2UbV+Kg1+yJvtueY3
	VVgAtR6zkMy6FVjJ72BbtsTpRzQDglGrONCYYO7ZdgY2sO4inejEqHD8am5GZ4FYAyxO9yRbxUh
	RGZOIbLBsoMCgA7yMjeUmv+B1G9VWyYDIC3NsyzWkiEE8fnj19YG/gRk3OlDxK/7y/Ytc2Y+sQ+
	pd938E8LGnlL/tjZv5dl5Xep0GiiPU5cTF13InfkqBrcm4OFOu3YbAIowReBpB5VDDQTIxan15t
	jxJ+bB+K0KPuXBasFnDzRPwc3Kk9zmZbChsAbCGi2xl6nSG9mAz89mAcYXh0A8AnqM2Dmh/2Rlj
	1gUf1xMABJwSzytgw2NTU+Bj1g3t8pEFyLGan7EZiDJk0y9JAklboO/CjM
X-Received: by 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id
 5b1f17b1804b1-4bb887e220emr640715255e9.2.1796012906566; Sun, 29 Nov 2026
 20:28:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118062104.2912910-1-den@valinux.co.jp>
In-Reply-To: <20261118062104.2912910-1-den@valinux.co.jp>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 30 Nov 2026 09:58:15 +0530
X-Gm-Features: Aa3M54qqFvFmFNjmocDsPDAQ3XqFDdKuyQLTXkZzJ2f9pyxQ5TyaI17e1QF_Kfw
Message-ID: <CAAhSdy1RgEj1MwuiCz1e+-i5-ssT4hJQuWWgiOkvU9W33a4Zcg@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: KVM: Run vCPU timer callbacks in hardirq context
 on RT
To: Koichiro Den <den@valinux.co.jp>
Cc: Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_202829_001569_46574B91 
X-CRM114-Status: GOOD (  20.12  )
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

T24gV2VkLCBOb3YgMTgsIDIwMjYgYXQgMTE6NTHigK9BTSBLb2ljaGlybyBEZW4gPGRlbkB2YWxp
bnV4LmNvLmpwPiB3cm90ZToKPgo+IE9uIGhvc3RzIHdpdGggU3N0Yywga3ZtX2FyY2hfdmNwdV9s
b2FkKCkgY2FuY2VscyB0aGUgdkNQVSB3YWtldXAgaHJ0aW1lcgo+IHdpdGggcHJlZW1wdGlvbiBk
aXNhYmxlZCwgaW5jbHVkaW5nIHdoZW4gY2FsbGVkIGZyb20gc2NoZWQtaW4gcHJlZW1wdGlvbgo+
IG5vdGlmaWVyLiBUaGUgdkNQVSByZXNldCBwYXRoIGFsc28gY2FuY2VscyB0aGUgdGltZXIgdW5k
ZXIgZ2V0X2NwdSgpLAo+IHdpdGggb3Igd2l0aG91dCBTc3RjLgo+Cj4gT24gUFJFRU1QVF9SVCwg
dGhlc2UgY2FsbGJhY2tzIHJ1biBpbiBzb2Z0aXJxIHRocmVhZCBjb250ZXh0LCBzbwo+IGhydGlt
ZXJfY2FuY2VsKCkgbWF5IHNsZWVwIHdhaXRpbmcgZm9yIGEgcnVubmluZyBjYWxsYmFjaywgd2hp
Y2ggaXMKPiBpbnZhbGlkIHdpdGggcHJlZW1wdGlvbiBkaXNhYmxlZC4KPgo+IExldCB0aGUgY2Fs
bGJhY2tzIHJ1biBpbiBoYXJkaXJxIGNvbnRleHQgb24gLVJULiBUaGV5IG9ubHkgcmVhcm0gdGhl
Cj4gdGltZXIsIHVwZGF0ZSBpbnRlcnJ1cHQgc3RhdGUgdW5kZXIgYSByYXcgc3BpbmxvY2ssIGFu
ZCBraWNrIHRoZSB2Q1BVLgo+IFNpbWlsYXIgdG8gY29tbWl0IDkwOTA4MjVmYTk5NyAoIktWTTog
YXJtL2FybTY0OiBMZXQgdGhlIHRpbWVyIGV4cGlyZSBpbgo+IGhhcmRpcnEgY29udGV4dCBvbiBS
VCIpLgo+Cj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBGaXhlczogM2UxZDg2NTY5YzIx
ICgiUklTQy1WOiBLVk06IEFkZCBTQkkgSFNNIGV4dGVuc2lvbiBpbiBLVk0iKQo+IEZpeGVzOiA4
ZjVjYjQ0YjFiYWUgKCJSSVNDLVY6IEtWTTogU3VwcG9ydCBzc3RjIGV4dGVuc2lvbiIpCj4gU2ln
bmVkLW9mZi1ieTogS29pY2hpcm8gRGVuIDxkZW5AdmFsaW51eC5jby5qcD4KCkxHVE0uCgpSZXZp
ZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KClF1ZXVlZCB0aGlzIHBh
dGNoIGZvciBMaW51eC03LjUKClRoYW5rcywKQW51cAoKPiAtLS0KPiBUZXN0ZWQgb24gU3BhY2Vt
aVQgSzMgKHdoaWNoIGhhcyBTc3RjKSB3aXRoIGFuIC1SVCBob3N0IGtlcm5lbC4KPiAtIFdpdGhv
dXQgdGhpcyBwYXRjaCwgd2l0aCB0aGUgdkNQVSB0aHJlYWQgcnVubmluZyBhdCBzYXkgU0NIRURf
RklGTy81MCwKPiAgIGp1c3QgYm9vdGluZyBhIExpbnV4IGd1ZXN0IHRyaWdnZXJlZCAic2NoZWR1
bGluZyB3aGlsZSBhdG9taWMiIHNwbGF0cy4KPiAtIFdpdGggdGhpcyBwYXRjaCwgdGhlIGlzc3Vl
IGRpc2FwcGVhcmVkLgo+IC0tLQo+ICBhcmNoL3Jpc2N2L2t2bS92Y3B1X3RpbWVyLmMgfCA4ICsr
KystLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0p
Cj4KPiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9rdm0vdmNwdV90aW1lci5jIGIvYXJjaC9yaXNj
di9rdm0vdmNwdV90aW1lci5jCj4gaW5kZXggYWRiZDE2MTdiNzhhLi43OTUwMGFhNjExMzAgMTAw
NjQ0Cj4gLS0tIGEvYXJjaC9yaXNjdi9rdm0vdmNwdV90aW1lci5jCj4gKysrIGIvYXJjaC9yaXNj
di9rdm0vdmNwdV90aW1lci5jCj4gQEAgLTk4LDcgKzk4LDcgQEAgc3RhdGljIGludCBrdm1fcmlz
Y3ZfdmNwdV91cGRhdGVfaHJ0aW1lcihzdHJ1Y3Qga3ZtX3ZjcHUgKnZjcHUsIHU2NCBuY3ljbGVz
KQo+Cj4gICAgICAgICBkZWx0YV9ucyA9IGt2bV9yaXNjdl9kZWx0YV9jeWNsZXMybnMobmN5Y2xl
cywgZ3QsIHQpOwo+ICAgICAgICAgdC0+bmV4dF9jeWNsZXMgPSBuY3ljbGVzOwo+IC0gICAgICAg
aHJ0aW1lcl9zdGFydCgmdC0+aHJ0LCBrdGltZV9zZXQoMCwgZGVsdGFfbnMpLCBIUlRJTUVSX01P
REVfUkVMKTsKPiArICAgICAgIGhydGltZXJfc3RhcnQoJnQtPmhydCwga3RpbWVfc2V0KDAsIGRl
bHRhX25zKSwgSFJUSU1FUl9NT0RFX1JFTF9IQVJEKTsKPiAgICAgICAgIHQtPm5leHRfc2V0ID0g
dHJ1ZTsKPgo+ICAgICAgICAgcmV0dXJuIDA7Cj4gQEAgLTE0OCw3ICsxNDgsNyBAQCBzdGF0aWMg
dm9pZCBrdm1fcmlzY3ZfdmNwdV90aW1lcl9ibG9ja2luZyhzdHJ1Y3Qga3ZtX3ZjcHUgKnZjcHUp
Cj4gICAgICAgICAgICAgICAgIHJldHVybjsKPgo+ICAgICAgICAgZGVsdGFfbnMgPSBrdm1fcmlz
Y3ZfZGVsdGFfY3ljbGVzMm5zKHQtPm5leHRfY3ljbGVzLCBndCwgdCk7Cj4gLSAgICAgICBocnRp
bWVyX3N0YXJ0KCZ0LT5ocnQsIGt0aW1lX3NldCgwLCBkZWx0YV9ucyksIEhSVElNRVJfTU9ERV9S
RUwpOwo+ICsgICAgICAgaHJ0aW1lcl9zdGFydCgmdC0+aHJ0LCBrdGltZV9zZXQoMCwgZGVsdGFf
bnMpLCBIUlRJTUVSX01PREVfUkVMX0hBUkQpOwo+ICAgICAgICAgdC0+bmV4dF9zZXQgPSB0cnVl
Owo+ICB9Cj4KPiBAQCAtMjU2LDEyICsyNTYsMTIgQEAgaW50IGt2bV9yaXNjdl92Y3B1X3RpbWVy
X2luaXQoc3RydWN0IGt2bV92Y3B1ICp2Y3B1KQo+ICAgICAgICAgaWYgKCFrdm1fcmlzY3ZfaXNh
X2NoZWNrX2hvc3QoU1NUQykpIHsKPiAgICAgICAgICAgICAgICAgdC0+c3N0Y19lbmFibGVkID0g
dHJ1ZTsKPiAgICAgICAgICAgICAgICAgaHJ0aW1lcl9zZXR1cCgmdC0+aHJ0LCBrdm1fcmlzY3Zf
dmNwdV92c3RpbWVyX2V4cGlyZWQsIENMT0NLX01PTk9UT05JQywKPiAtICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBIUlRJTUVSX01PREVfUkVMKTsKPiArICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBIUlRJTUVSX01PREVfUkVMX0hBUkQpOwo+ICAgICAgICAgICAgICAgICB0LT50aW1l
cl9uZXh0X2V2ZW50ID0ga3ZtX3Jpc2N2X3ZjcHVfdXBkYXRlX3ZzdGltZWNtcDsKPiAgICAgICAg
IH0gZWxzZSB7Cj4gICAgICAgICAgICAgICAgIHQtPnNzdGNfZW5hYmxlZCA9IGZhbHNlOwo+ICAg
ICAgICAgICAgICAgICBocnRpbWVyX3NldHVwKCZ0LT5ocnQsIGt2bV9yaXNjdl92Y3B1X2hydGlt
ZXJfZXhwaXJlZCwgQ0xPQ0tfTU9OT1RPTklDLAo+IC0gICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIEhSVElNRVJfTU9ERV9SRUwpOwo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEhS
VElNRVJfTU9ERV9SRUxfSEFSRCk7Cj4gICAgICAgICAgICAgICAgIHQtPnRpbWVyX25leHRfZXZl
bnQgPSBrdm1fcmlzY3ZfdmNwdV91cGRhdGVfaHJ0aW1lcjsKPiAgICAgICAgIH0KPgo+Cj4gYmFz
ZS1jb21taXQ6IGU5YmY0OWJiYzQyMjcwNDg2ODVjNzhmOTdlMTQ0Njg0NTc2MGRmNGYKPiAtLQo+
IDIuNTQuMAo+CgotLSAKa3ZtLXJpc2N2IG1haWxpbmcgbGlzdAprdm0tcmlzY3ZAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2t2
bS1yaXNjdgo=

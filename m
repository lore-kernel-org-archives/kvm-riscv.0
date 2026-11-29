Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C780606A31C
	for <kvm-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 12:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ve1q3a2C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Y2TxFbIY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KEYUq6pnBArd1uXSV+9xyprHC5S7tqGru5+eSpTNBFA=; b=Ve1q3a2CQGf6Zl/YCC6nPMFDKX
	xBgTH0yq2H4cZM3yXWdtgjwR/pWaIFUZJjV5cE1BIw8vrqkqb2/A3xXtPrxXzNz5KtPsqnj2L9aYd
	p+dDWWjmtHGQLzgPRqyTY3lhMUsloVTy1GOASzy2v+FxLjF+nmUxabGj8ZDnkpiRUHRqUI2lJGjt0
	1G87LMbCe5rPpa7KnKUrZdZoqOIH8g+jG47h+BrB5oYue7DUPeugX1s8u4256jtqx8y8vfMDR9XVr
	91HPXTmTMJ1LOmE/wNsxbqDHhYLDZftCDYd4lcNZkQk8RZ/wFFLpwyTlCtURLCcCz+S01HVpEbZm1
	z1BfSLug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXe3a-00000001x8K-0mdB;
	Sun, 29 Nov 2026 12:31:02 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXe3U-00000001x7M-3KW7
	for kvm-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 12:31:00 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-48dee593f18so9082473f8f.3
        for <kvm-riscv@lists.infradead.org>; Sun, 29 Nov 2026 04:30:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795955455; cv=none;
        d=google.com; s=arc-20260327;
        b=JEmgUJ7xYs9eMu/d4uULZugTNcVFaSLgVt5e3SZGFh72h94zYTRIjiwl7h6zwgaB2U
         PcQqMcpXFkbm+qQ5G/6omRyWoQGs1JcU2nhWzs0rvOGSqIouI9UeUFwj8q4s+CfcwX9w
         QhULIcVkkWnKdijZzpTo8ownRTrAsSy66P+RvAtmSfcCTeeek4Te5G373cbkURlRSvHA
         Z6mObfBBubI/wFYpp2pJXjW7GHcbRPMt/AVnQAPCuroXhzqceO6zpoSGfCGQ+HnoEdZV
         voBa6Fiq9J0I3DuC3v5MlfCUGzaOTeq1jIXHYHZGGP3PSyyAg7pZV/5Kd6GSe4OvY0A0
         220A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XBdW3/PRNJ79Z5MtY9JXekhT/hV8wcJjrYBoLagyy24=;
        fh=ZgPUV8NmH0ZoBrVXsloDCZpszJQHy0F5+1fKV3QUP9U=;
        b=aj2KXJcYljORCtcWzy564gbOVzdm0LZImnQB/tupwgHMeisIbziSTYeZcsuwg7aSzg
         toYFj09moAUnR5sHwagbmadCYh94qcvhnXwcSqUpjqr/cMWAWPn7sfnTglT2deoaqzXg
         uH3kMtJMxPGtELTegLctbJ01838Bp/klTks7Lgnd5ibth95fzHUMOOMxOdtILth8NUC8
         NdlnfIBbFEe/E3Pt/+U3Iq6ejMmHPiE29chVp9Cw+AfmTdVPDFIhOguqwKv/y+MfsU0v
         5E0AhweSbqEqD8yV41/KFj5az+vKC2fwrVYduEE1ONqHSkssfxIbR1/GuNQYz9oT3YZB
         bRnA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795955455; x=1796560255; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XBdW3/PRNJ79Z5MtY9JXekhT/hV8wcJjrYBoLagyy24=;
        b=Y2TxFbIYwWw4O4yuFej2FEorbMJQNFo/kASs/S5B77Ayr9DGSI8RtYRd3ve14eXJOi
         ThNsH+33WSYr1K2PHXxK2p6vceQBg4ooYYmBha9J/cjNsLoz51wEH/H15O5ZwdE899a1
         /qfX7OSOMKYZGLvvdsIkMuIGwRNeO9iyexRMdj4w7bl7oomlrzqrDfUMxmqgs8Mp/Vz5
         oKQRjpQ4IyusTf6Yc0773HIuzOPhmdVBcV+AHy9C01dd40UvFbKH7ZtKZaImk2tpx5mq
         qYR3rDPTAD6WZpC+8+Mh5g9cMrO6VoRI+b4EhRhb9A901HQerEqo+yomPgsEjN/FXdow
         73uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795955455; x=1796560255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XBdW3/PRNJ79Z5MtY9JXekhT/hV8wcJjrYBoLagyy24=;
        b=OTtaggm7y1vU1k0zIfQK7r/VZVh4QOIYpaqqhaIfQMoS49zVIv0nNbqPDRqWJ8eLTn
         2BTIq+oKByyTVhTNa0QMsNWQyVqqpaRQaz0Uo3ZQrqjrErcuHdIMgaMpWgvv45D3KOdL
         Izf4/Pqn0fApacdLY7b3rQBC6uZuJQ/udulr0+mLPdcNhHQw3t7SNmcsbn4SEhndV2y2
         F/ftT6EFakJ3moPqT2toQotn2PJcnhQ7WMKiVrc7CNFUhBXv+CcsXREkGGO3IUjzZnfo
         v0hGYIKzZs0JAfUf5DxOSVPi+IsPvUX0lkJWEFyg5i3tbN/x7MK/MtC6MBJAbseNvOkB
         HIYQ==
X-Forwarded-Encrypted: i=1; AL+hErGPD/2kAUP5660d8ZGPhw9cAe8R3tbCVVMy7iKkrERYqSJrCbMah6Z+H3QumvDhsuXVJzdNDzjBjhU=@lists.infradead.org
X-Gm-Message-State: APuU4Z/rrGA+r5NxEysTx8togwHj8XRDMH8Ymq+WLtTMNW4ew/NEI4hi
	jvMzpZPkfdEuqSr69+iTrmA14vPpPg+CcTO9Y2bu12dNWZUYx8xzjjFng2OL88hCawZCbmiLw+s
	Cll5+HN6zDpoOjttheud7vtw5mfHFfiLJtVmuC5E9IQ==
X-Gm-Gg: AZFdTZdd/2QlBJABRasJg9RqrhmZOFAeXIormkT0QjgZxxUOQQQOatOYUq9eAm49p+k
	ozCRg4I6bH0QJmviVlK6S8P8pTRc1z/30Xx0pSvtjv5nbHYL2FvZ1wHxpNHjSamwUg9WXurmGpG
	W9oF1z4Wlulf3k8hP7gN0oHTC2KehP1C2uG7PMqHJKrt3aEgrTfFoQ5B7wV/FaUVwdV7zLHn4c7
	iAwP0d4ykmxrpmhjNOG4rPhpC3GniaDuT/LrEEieH7ghBsYXoO/f06dD0F1rUy3zV0608+XQfFS
	IknPi6Hms0BHwuxvly2QYSXRBoVOj/tou46gROAoI2ZFGzNPJ72SoAg2Ks4SNeLABPhzjwnbaDj
	9tD5YScks/z2mOxlZHqdXGgSWz7bdl6kEJ/DkKSTX9o+SAWReB8lFKTtuXPlQqKB2XUsR/F84Mt
	q6mjTL+2QQnYGH3YW6BhIB9U80wYJUlYWaKjCVyQIotCeL1SYp5s8THA==
X-Received: by 2002:a05:6000:1847:b0:4ad:d65:ab13 with SMTP id
 ffacd0b85a97d-4ad0d65aed2mr56907660f8f.51.1795955454750; Sun, 29 Nov 2026
 04:30:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121173526.892344-1-den@valinux.co.jp>
In-Reply-To: <20261121173526.892344-1-den@valinux.co.jp>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 18:00:43 +0530
X-Gm-Features: Aa3M54pJgJKRDM9QPYfjpCs-TbMMafWoGr_zMDxDfkslpjtv-ui2bnVyZOVpMlo
Message-ID: <CAAhSdy3kp3x7qcXkF48DXT7s8EKrEybEEcSpGqvqDjoTrbMuxg@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] RISC-V: KVM: Lessen steal time update overhead
To: Koichiro Den <den@valinux.co.jp>
Cc: Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Bingyu Xian <shanbeeyoo@gmail.com>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_043056_848120_F93575DA 
X-CRM114-Status: GOOD (  17.90  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBOb3YgMjEsIDIwMjYgYXQgMTE6MDXigK9QTSBLb2ljaGlybyBEZW4gPGRlbkB2YWxp
bnV4LmNvLmpwPiB3cm90ZToKPgo+IEhpLAo+Cj4gRm9yIGd1ZXN0cyB0aGF0IHJlZ2lzdGVyIGFu
IFNCSSBTVEEgc2hhcmVkLW1lbW9yeSBhcmVhLCB0aGlzIHNtYWxsIHBhdGNoCj4gc2V0IHJlZHVj
ZXMgdXBkYXRlIG92ZXJoZWFkIGJ5IGJhdGNoaW5nIHVzZXIgYWNjZXNzZXMgYW5kIGFsc28gc2tp
cHBpbmcKPiB1cGRhdGVzIHdoZW4gcnVuX2RlbGF5IGlzIHVuY2hhbmdlZC4KPgo+IFRlc3RlZCBv
biBTcGFjZW1pVCBLMzoKPiBUaGUgYmVuY2htYXJrIHVzZXMgS1ZNIHNlbGZ0ZXN0IGhlbHBlcnMu
IFRoZSBndWVzdCByZWdpc3RlcnMgaXRzIFNUQQo+IHNoYXJlZCBtZW1vcnkgYW5kIGNhbGxzIEdV
RVNUX1VDQUxMX05PTkUoKSBpbiBhIGxvb3AuIFRoZSB2Q1BVIHRocmVhZCBpcwo+IHBpbm5lZCB0
byBvbmUgaG9zdCBDUFUgYW5kIHJlLWVudGVycyBLVk1fUlVOIGFmdGVyIGVhY2ggZXhpdC4KPgo+
IFRoZSB0YWJsZSBzaG93cyB0aGUgbWVkaWFuIHZDUFUgdGhyZWFkIENQVSB0aW1lIHBlciByb3Vu
ZCB0cmlwIChmcm9tCj4gaG9zdCB1c2Vyc3BhY2UgdG8gdGhlIGd1ZXN0IGFuZCBiYWNrKSwgbWVh
c3VyZWQgd2l0aAo+IENMT0NLX1RIUkVBRF9DUFVUSU1FX0lELiBFYWNoIGNhc2UgaGFzIGZpdmUg
cnVucyBvZiAxLDAwMCwwMDAKPiBpdGVyYXRpb25zLCBwcmVjZWRlZCBieSAxMCwwMDAgd2FybS11
cCBpdGVyYXRpb25zIHBlciBydW4uCj4gQmVsb3csICJjb250ZW5kZWQiIGFkZHMgYSBidXN5IGxv
b3Agb24gdGhhdCBDUFUuCj4KPiAgICAgICAgICAgICAgICAgQmVmb3JlICAgICAgQWZ0ZXIKPiAg
IC0tLS0tLS0tLS0tLSAgLS0tLS0tLS0tLSAgLS0tLS0tLS0tLS0tLS0tLS0tLQo+ICAgdW5jb250
ZW5kZWQgICAyOTAwLjAxIG5zICAyNjY5LjU5IG5zICgtNy45NSUpCj4gICBjb250ZW5kZWQgICAg
IDI4NzYuNDIgbnMgIDI2NzAuMDEgbnMgKC03LjE4JSkKPgo+IEJhc2VkIG9mZiBvZiByaXNjdl9r
dm1fbmV4dCwgY29tbWl0IGU5YmY0OWJiYzQyMiAoIlJJU0MtVjogS1ZNOiBGaXgKPiBHLXN0YWdl
IHBhZ2UgdGFibGUgbWVtb3J5IGxlYWsgb24gVk0gZGVzdHJveSIpCj4KPiBCZXN0IHJlZ2FyZHMs
Cj4gS29pY2hpcm8gRGVuCj4gLS0tCj4gdjEtPnYyIGNoYW5nZXM6Cj4gICAtIEFkZHJlc3MgQW5k
cmV3J3MgZmVlZGJhY2suIFNlZSB0aGUgaW5kaXZpZHVhbCBwYXRjaGVzIGZvciBkZXRhaWxzLgo+
ICAgLSBSZXJ1biB0aGUgYmVuY2htYXJrIG9uIFNwYWNlbWlUIEszIGFuZCB1cGRhdGUgdGhlIHJl
c3VsdHMuCj4gICAtIEFkZCBBbmRyZXcncyBSZXZpZXdlZC1ieSB0byBwYXRjaCAzLgo+Cj4gdjE6
IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMjAyNjExMTgwNjIyNDIuMjkxNDM4NS0xLWRlbkB2
YWxpbnV4LmNvLmpwLwo+Cj4KPiBLb2ljaGlybyBEZW4gKDMpOgo+ICAgUklTQy1WOiBLVk06IE9y
ZGVyIHdyaXRlcyB0byB0aGUgU0JJIFNUQSBzaGFyZWQgc3RydWN0dXJlCj4gICBSSVNDLVY6IEtW
TTogQmF0Y2ggdXNlciBhY2Nlc3NlcyB3aGVuIHVwZGF0aW5nIHN0ZWFsIHRpbWUKPiAgIFJJU0Mt
VjogS1ZNOiBTa2lwIHN0ZWFsLXRpbWUgdXBkYXRlcyB3aGVuIHJ1bl9kZWxheSBpcyB1bmNoYW5n
ZWQKPgo+ICBhcmNoL3Jpc2N2L2t2bS92Y3B1X3NiaV9zdGEuYyB8IDY4ICsrKysrKysrKysrKysr
KysrKysrLS0tLS0tLS0tLS0tLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAzOSBpbnNlcnRpb25zKCsp
LCAyOSBkZWxldGlvbnMoLSkKPgo+Cj4gYmFzZS1jb21taXQ6IGU5YmY0OWJiYzQyMjcwNDg2ODVj
NzhmOTdlMTQ0Njg0NTc2MGRmNGYKPiAtLQo+IDIuNTQuMAo+CgpRdWV1ZWQgdGhpcyBzZXJpZXMg
Zm9yIExpbnV4LTcuNQoKVGhhbmtzLApBbnVwCgotLSAKa3ZtLXJpc2N2IG1haWxpbmcgbGlzdApr
dm0tcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2t2bS1yaXNjdgo=

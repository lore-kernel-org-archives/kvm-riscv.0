Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C1FC606A32C
	for <kvm-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 05:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nFvmRmcd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=iscO0ySO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ha526xcLHiZK6ixbrB9k8OlChlZyiNb1ZB/hitczho8=; b=nFvmRmcd8Mdpy81+FzCBmM5Bm9
	J92zqOOvVIXxqSby3gCeXN8WzhfN/5w7Ps+aisYnxkScmEQU7PduxRNnJ/QGJ7vlUDo7CEaqSalP6
	2bHAgwQO56fDQ3FHGHh8/3KiNHGOlm6+/kFa9byVPMzP9iH6znEY3hECY6vVvVbZZBK+zCVnminnr
	pgsU/3ibnB//JOF/DobA+7cHI7WnTMYmA4Zg/zDtuSyuD9ubZpzXDeSB8Qv8CVBPxwM2gGEJkfmFh
	vs17HrPcbYVEqLb7IHnzE7MCXDPLbV9lEf7UiAcdzcQ4qfKB4Yg0rejLHopWBevgq3EAbdTpT5rHi
	ABnfZ+nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXXO1-00000001b6D-0QDS;
	Sun, 29 Nov 2026 05:23:41 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXXNz-00000001b5S-0cRp
	for kvm-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 05:23:40 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-48e47347279so5678118f8f.1
        for <kvm-riscv@lists.infradead.org>; Sat, 28 Nov 2026 21:23:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795929817; cv=none;
        d=google.com; s=arc-20260327;
        b=ELS3NZpkS127NKIxWM36132MweJtD38zY03rFZWKVR0V2i1AY9OGirQ8jm8G7DgZ6q
         5FAL1f0qDpZTtAel+4akN6g1/lSooG1ucZpfZlWaCnNPuckQoUBQ4Ux6tojJ2bpi143n
         dBZBvXMNATjP9BCVvyT8OYz6WXRxMI6ImdVHs2ThHVwhMjI7IzhRtNQPbFS6E/dZdUhE
         wCOwFY2W/Y0LQ2tbtJ/OyacMmbnMmhhBvANhdKjL/uwvb9lS9gkBmv3Yu0G3ZLeg/0XD
         YMITvAydDH5IMKF36zv312HD9ZtdAJtnOL2yg5kL6HU7vMvctR+QhQqgkrLA3fSJdjW9
         RBsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pxGkwPDib5f2N61K/CHYfLXNepzo8wtIqBgxwP1oMnY=;
        fh=svtbQT8OPHk2PoR6hpYI4E1KYTTPDteGcwh5+GZDnVA=;
        b=KZh0G1Ho1IeABQyYVBgK5XsbVkT72D815RVxfJCuW4Gbalv2ukxtzdbYhVUwJrxBgZ
         r8LsvfytSXmFmEPNJU7TfBnNJHea/gJ5SNzuLd4oZvJp6yr2+z66InsPAQtUiR3I/pm6
         giNR9OmW1SmWPVv5KiEZnUCjETPUrF9uhzTJTknx1ByOxK2ui4yJEIQNyhiMNM7Ud9Jb
         M4hatkiGi9GVSryeQnI+TRZa40vxoBS2Z8T/U8r0rpEsDJ+/GQyEfbLzpJPbdQtUNTpu
         QdaqPebs+8opYVmGOYSRlfLpkXPnjkue94BN6QGeGykXDFbZuikE/T12TiQnTM0a452i
         ijbQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795929817; x=1796534617; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pxGkwPDib5f2N61K/CHYfLXNepzo8wtIqBgxwP1oMnY=;
        b=iscO0ySO/x/UgdAfBmO368/UmDNfXOkLGjA9bn7rcXBLKzZuvgNpGjhoqZPqwHa5hD
         RnCLYUypfP29Ng37o8bGO9kYtJpIkiXCeMQcRvSGHgjNHN0x2P035E5JEipxESywnx/A
         usW1rI9vTstrJj9YiWu+mr4srSWmFZEti3DewO/DtBlhBGPiOrtZFIE7LJ/bEpI2tj0C
         lEQgvgIOd+qQPDjWl8Qtg9seUEU9owcUTZhxUEwlDqq68ZfoZkE8YE6DgSpxADVDwFel
         H4oma4RTsGXv+573Ek64wgDlufGaF6XEveiIgjxHpWOiTszdgZ8oLLItJUwgBzbo6j4M
         CMqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929817; x=1796534617;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pxGkwPDib5f2N61K/CHYfLXNepzo8wtIqBgxwP1oMnY=;
        b=sqUyL2E6Yh211JzaQlX0ZiGWhSxIN7LzUaBbQVIlOnxzV06WLVaUZguLXHwyf13Y8p
         /Rx8dkADQ+glJgDO+qZ4retT6IzIqt1dknOEmgqZJ/iKvRonHATLhSV0Dkd4L1ikwHu4
         KkCvtzMv4jCLMfNsdmYuS7qoIGdhQX3DJMtyukpKovrSixWdO7VQo9ygIAf2hKRiwIiZ
         hIodIgP/gf4cupf790sjEN5mmdONf1xEa7xJdhT7sGoGiaeIMSI5yFPXN8p7vFzmHSw6
         t8QxpJKp6teEcOUKE9qQNHSVAKZZBHt3ugKSSd47RiZ71wBHdLGFyKz6GLRyNldgaFM4
         jmtw==
X-Forwarded-Encrypted: i=1; AL+hErFhBz29bLEGiV5/Y2gDi9SZMy2jP6wjuxpXCaG/TIKZwTifLqZjI0IhZk9JUND4TfNhoZ5LXEl0Wlw=@lists.infradead.org
X-Gm-Message-State: APuU4Z+SWZT5Ioz7lp2HTKQ3Zzo2opERzP6HjaW3bBrkzudDiUFb/Pk5
	jYFm5iV5KqFfxTMA5xhanqecXohg+C5G5JSztUCb/Z6NHp5K7tZxP2jsxsO1wYJ0E0Av+12QuC3
	O7sQBsBPjBUwkvBpLTv5Skv8rsy5qf4nKVN5aTc8zZw==
X-Gm-Gg: AZFdTZdJVIL/wh7NyXcwrn065VjXvK1pHAWfx+C20Suz5p7yobIdGzdel5Ay1IvmhRJ
	FM+MUDiZLVZ7OZ2+cJ2TyryNfwVdv6Kf0oZ3xHVYTEqLqypE3XTdjRD0KLP5gZMUYeccHBwrmz3
	c6USPMiBFEHziHSM6p+OktiGTQFCfBaX91fXCgxiIMunabbfPjEgDrjhu9OwoqOjimUnIW+CaiB
	er9N8nXhUC1awZ2pw9C97hCaDyalgAwtXMPtIkgBQCkla9q0cBasbcKz8IhI0+cbWX3ofjiyepA
	5zu2/hNLW9vIhCD4jKu3ceSaC1U85KeoewyRgTeoMjuc5pLAOTlMWyHzl4obVHJsNdlByDkPiRU
	1er9irlkAp4nN1KOK4SJY1tWw2HUJ/VDStb8xeX4Kqh/+8pPej6t7cbDLLl4y4ZIsLOePSJgas7
	xuWypj3EsakbNxfGXmcQ4GKkCji90Fw5FBVrvtF4VnbCCJ7S4Chz4qZlu6
X-Received: by 2002:a5d:5d08:0:b0:4a6:4f91:284c with SMTP id
 ffacd0b85a97d-4abb83116bdmr65815745f8f.51.1795929817264; Sat, 28 Nov 2026
 21:23:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1793223506.git.paul.white.kernel@gmail.com> <CAAhSdy2Kk_Wn6gYU+rzYkS-XzZPbFU7PTP1QyC9S-g4yH4kOgw@mail.gmail.com>
In-Reply-To: <CAAhSdy2Kk_Wn6gYU+rzYkS-XzZPbFU7PTP1QyC9S-g4yH4kOgw@mail.gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 10:53:25 +0530
X-Gm-Features: Aa3M54p7Kchy2w0uyIAgx39jMCaEUyW7KiDvivsFQdzz5LJvWCEJJ_3uDfVXdUc
Message-ID: <CAAhSdy2FcT_gVM7EdTvgNsEQArOzdL0kffcJB0i48tpmrRDePQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] KVM: riscv: Unify and optimize FP register loops
To: Paul White <paul.white.kernel@gmail.com>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_212339_213485_5E361306 
X-CRM114-Status: GOOD (  31.90  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBOb3YgMjksIDIwMjYgYXQgMTA6NTHigK9BTSBBbnVwIFBhdGVsIDxhbnVwQGJyYWlu
ZmF1bHQub3JnPiB3cm90ZToKPgo+IE9uIFRodSwgT2N0IDI5LCAyMDI2IGF0IDQ6MTPigK9BTSBQ
YXVsIFdoaXRlIDxwYXVsLndoaXRlLmtlcm5lbEBnbWFpbC5jb20+IHdyb3RlOgo+ID4KPiA+IFRo
ZSBjaGFuZ2UgdG8gYm90aCBwYXRjaGVzIGluIHRoaXMgc2VyaWVzIGlzIGEKPiA+IHN0cnVjdHVy
YWwvYXJjaGl0ZWN0dXJhbCBvbmUuIEJvdGggZnVuY3Rpb25zIHNldF9yZWcgYW5kIGdldF9yZWcg
dXNlCj4gPiBpZGVudGljYWwgY29kZSB0byBsb2NhdGUgdGhlIHJlZ2lzdGVyIHRoZSBhcHBsaWNh
dGlvbiBzcGVjaWZpZWQgaW4gdGhlCj4gPiB0b2tlbiBldmVuIHRob3VnaCB0aGV5IGRvIGRpZmZl
cmVudCB0aGluZ3Mgd2l0aCB0aGF0IGxvY2F0aW9uCj4gPiBpbmZvcm1hdGlvbjogdGhlIHNldF9y
ZWcgZnVuY3Rpb24gYWRkcyBkYXRhIHRoZSBhcHBsaWNhdGlvbiByZXF1ZXN0ZWQKPiA+IHRvIHNl
bmQgdG8gdGhhdCBpZGVudGlmaWVkIGxvY2F0aW9uICAoaW4gdGhlIGNvcHlfZnJvbV91c2VyIGZ1
bmN0aW9uKQo+ID4gd2hpbGUgdGhlIGdldF9yZWcgZnVuY3Rpb24gcmV0cmlldmVzIHdoYXQgZGF0
YSBpcyBhdCB0aGF0IGlkZW50aWZpZWQKPiA+IGxvY2F0aW9uIGFuZCBzZW5kcyBpdCB0byB0aGUg
YXBwbGljYXRpb24gKHVzaW5nIHRoZSBjb3B5X3RvX3VzZXIKPiA+IGZ1bmN0aW9uKS4gRXZlcnl0
aGluZyBlbHNlIGlzIHRoZSBzYW1lLiBUaGF0IGlzIHRoZSBvbmx5IGRpZmZlcmVuY2UKPiA+IGJl
dHdlZW4gdGhlIGNvZGUuCj4gPgo+ID4gVGhlcmVmb3JlIEkgd2FzIGFibGUgdG8gYXBwbHkgdGhl
IHNhbWUgc29sdXRpb24gdG8gYm90aCBvZiB0aGUKPiA+IGZ1bmN0aW9uJ3MgZmluZGluZy10aGUt
cmVxdWVzdGVkLXJlZ2lzdGVyIHBhcnRzICh3aGljaCBpcyBldmVyeXRoaW5nCj4gPiB1cCB1bnRp
bCB0aGUgZmluYWwgaWYgc3RhdGVtZW50KSB3aGljaCB3ZXJlIGZpbGxlZCB3aXRoIHJlZHVuZGFu
Y3kuCj4gPiBUaGUgc29sdXRpb24gSSBjYW1lIHVwIHdpdGggaXMgdG8gY3JlYXRlIGxvY2FsIHZh
cmlhYmxlcyBmb3IgdGhlCj4gPiBlbnRpcmUgZnVuY3Rpb24gZm9yIGFsbCB0aGUgdmFyaWFibGVz
IG9mIHRoZSBvcmlnaW5hbCBjb2RlIHRoYXQgd291bGQKPiA+IGJlIGRpZmZlcmVudCwgZGVwZW5k
aW5nIG9uIHRoZSBmbG9hdGluZyBwb2ludCB0eXBlLiBUaGVuIG9uY2UgSSBhc2sKPiA+IHdoZXRo
ZXIgaXQgaXMgYSBkb3VibGUgZmxvYXRpbmcgcG9pbnQgb3Igc2luZ2xlIGZsb2F0aW5nIHBvaW50
IG1vZGUsIEkKPiA+IGFzc2lnbiB0aGUgYWZvcmVtZW50aW9uZWQgdmFyaWFibGVzIHRvIHRoZSB2
YWx1ZXMgdGhleSBzaG91bGQgaGF2ZSBmb3IKPiA+IHRoYXQgbW9kZSBzbyB0aGF0IHdoZW4gSSBn
byB0aHJvdWdoIHRoZSBpZiBzdGF0ZW1lbnRzIHRoYXQgYXNrIHdoZXRoZXIKPiA+IHRoZSByZXF1
ZXN0ZWQgcmVnaXN0ZXIgbnVtYmVyIGlzIGEgc3RhdHVzIGNvbnRyb2wgcmVnaXN0ZXIgb3IgZGF0
YQo+ID4gcmVnaXN0ZXIsIEkgb25seSBoYXZlIHRvIGdvIHRocm91Z2ggaXQgb25jZSBiZWNhdXNl
IHRoZSByZXNwZWN0aXZlCj4gPiBmbG9hdGluZyBwb2ludCB2YWx1ZXMvYWRkcmVzc2VzIHdvdWxk
IGhhdmUgYmVlbiBhc3NpZ25lZCB0byB0aGUKPiA+IGFmb3JlbWVudGlvbmVkIGxvY2FsIHZhcmlh
Ymxlcywgc28gdGhlIHdob2xlIGNvZGUga2luZCBvZiBjaGFuZ2VzIG9yCj4gPiBpcyB0YWlsb3Jl
ZCB0byB0aGUgZmxvYXRpbmcgcG9pbnQgdHlwZS4KPiA+Cj4gPiBUaGlzIGFyY2hpdGVjdHVyYWwg
Y2hhbmdlL3NvbHV0aW9uIHdpbGwgbWFrZSB0aGUgY3B1IGV4ZWN1dGUgdGhlIGNvZGUKPiA+IGZh
c3RlciAoYXMgdGhlIGNwdSB3aWxsIGhhdmUgbGVzcyBkZWNpc2lvbnMgdG8gbWFrZSBhbmQgdGhl
IGJhcmUtbWV0YWwKPiA+IG1hdGggdXNlZCB0byBmaWd1cmUgb3V0IHRoZSBhZGRyZXNzIG9mIHRo
ZSByZWdpc3RlciBpcyBleGVjdXRlZCBmYXN0ZXIKPiA+IGJ5IHRoZSBjcHUgdGhhbiBsb29raW5n
IHVwIG9iamVjdCBwcm9wZXJ0aWVzIGFuZCBhcnJheSBpbmRleGVzKSwgaXMKPiA+IG1vcmUgbWFp
bnRhaW5hYmxlLCBhbmQgaXMgbW9yZSByZWFkYWJsZS4KPiA+Cj4gPiAtLS0KPiA+IHYyOgo+ID4g
ICAtIEJvdGggcGF0Y2hlcyBoYWQgdGhlIHNhbWUgZmxhd2VkIGxpbmUgb2YgY29kZS4gVGhlIGNo
ZWNraW5nIGlmIHRoZQo+ID4gICAgIHRva2VuJ3Mgc2l6ZSB3YXMgMzIgb3IgNjQgYml0cyBsaW5l
IGFsbG93ZWQgdG9rZW4ncyB3aXRoIG1pc21hdGNoZWQKPiA+ICAgICBzaXplcyAmIHR5cGVzIHRv
IHBhc3MuIEkgZml4ZWQgdGhpcyBieSBjaGVja2luZyBpdCBoYWQgdGhlIHJpZ2h0Cj4gPiAgICAg
c2l6ZSBmb3IgaXRzIHR5cGUgYnkgcmVwbGFjaW5nIHRoZSB1MzIvdTY0IHBhcnRzIHdpdGggYQo+
ID4gICAgIG1vZGUtZGVwZW5kZW50IGxvY2FsIHZhcmlhYmxlLCBieXRlX29mZnNldC4KPiA+Cj4g
PiBQYXVsIFdoaXRlICgyKToKPiA+ICAgS1ZNOiByaXNjdjogRWxpbWluYXRlIHJlZHVuZGFuY3kg
aW4gZ2V0X3JlZyBmdW5jdGlvbiB2aWEgcG9pbnRlcnMKPiA+ICAgS1ZNOiByaXNjdjogRWxpbWlu
YXRlIHJlZHVuZGFuY3kgaW4gc2V0X3JlZyBmdW5jdGlvbiB2aWEgcG9pbnRlcnMKPgo+IE5vIG5l
ZWQgdG8gaGF2ZSBzZXBhcmF0ZSBwYXRjaCBmb3IgZ2V0X3JlZyBhbmQgc2V0X3JlZyBmdW5jdGlv
bgo+IGJlY2F1c2UgdGhlIG92ZXJhbGwgaWRlYSBhbmQgYXBwcm9hY2ggaXMgc2FtZSB3aGljaCBp
cyBhbHNvIHJlZmxlY3RlZAo+IGluIHRoZSBjb21taXQgZGVzY3JpcHRpb24uCj4KPiBDcmVhdGUg
YSBzaW5nbGUgcGF0Y2ggd2l0aCB0aGUgZm9sbG93aW5nIHN1YmplY3Q6Cj4gIktWTTogcmlzY3Y6
IEVsaW1pbmF0ZSByZWR1bmRhbmN5IGluIGdldC9zZXRfcmVnX2ZwIGZ1bmN0aW9ucyIKPgo+IFBs
ZWFzZSBhbHNvIGFkZHJlc3MgaXNzdWUgcG9pbnRlZCBieSBzYXNoaWtvLWJvdCBpbiBQQVRDSDIK
ClRoZXJlIGlzIG5vIGlzc3VlIGluIHlvdXIgdjIgb2YgUEFUQ0gyIHNvIGlnbm9yZSB0aGlzIGxh
c3QgY29tbWVudC4KClJlZ2FyZHMsCkFudXAKCi0tIAprdm0tcmlzY3YgbWFpbGluZyBsaXN0Cmt2
bS1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8va3ZtLXJpc2N2Cg==

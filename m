Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4CE9606A336
	for <kvm-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 04:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NTpBA8ee;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Sd0AWBJV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KtUiYpN8wQxrIgjsnNocPBHzVRilo0wQKVFDAv26TmM=; b=NTpBA8eexMgi/+g7Iy3OBVfKD3
	ANyYks9VKQwL2aHUcHVTOeF/cANzRAtp9tJHh0Lh13VhXM4a23E1j5Zsp1grPrUYVorbDJ+wKPo4j
	UWU9IkQMWNdjAYGy2NxI+CKt1zK3i5aU4aQ4qGy1b8/A36pmrN1GSknTP8xuHb5AqR187U5PuG7wa
	LuyFScoXYYw1HjB6e2ftG5CbMqiIyH/jXRK+U04h7TRQF9Vtvzxc2bPNxstKWXVNjTU3gzwUcbInC
	Fq2Av0WwsiHH0vSuf/UQLmT3HFwhZh/yQ8cZu82sqMMkKSVhQyDIhraTeK0a0y9k4PpYunjF85XJy
	ZKFImdyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtSL-00000003Egh-1ScZ;
	Mon, 30 Nov 2026 04:57:37 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtSI-00000003Efw-1kfu
	for kvm-riscv@lists.infradead.org;
	Mon, 30 Nov 2026 04:57:37 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6168271f8f.0
        for <kvm-riscv@lists.infradead.org>; Sun, 29 Nov 2026 20:57:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796014652; cv=none;
        d=google.com; s=arc-20260327;
        b=QlOOiKXuVudD9CQRDrPkDOJz5Dn6bFxLVRVfpqGUIWJXfsxdygvlmeHbPLmMANqgTs
         5tjmEqD1YdC4pSnqJE42gknfIeLpIZdv3eGdSDo0B3odoSwe/QHKYVNYa7xiDDHiCtNK
         DApa89EQNMswhQCMNipSOUKnqbz9gr5kQUkLfNA6bcrJgPX7iF+qsUqguN/ghVhquSes
         xenwPQfw251L9ssoBboOzQk79u51whQaL40KmoC/yEgJiQeH62w4dG9o2DdA4GMiqaru
         cu+iysounVr0PbCjIFq2b02WqBaYN+7GW5dGgvRQpWFDPpZ8Yd4fKHly5ISRv2u+gohN
         SpHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        fh=ZnEhtqQjpFb8si6Gtpcvz9oU0aXEnOruoisBwaQ3BH4=;
        b=AWdb1j2xGzvKYAcrAQKBYHS3zS5oF/U7ostVWGkPMVqQgJJHtYKTlcBJjU2izGrT8o
         kqDdF33gDk13H31Y7rD1NM3miGMozjJ4vb1xHhmD/HHrjsib39YPW69hS5G2QR1Qd16i
         h3OnLW5Oe0sVj74VsBXohw9oJDONrYCA+tqRuD46fiNgmOp1zeyUWBQCMtFPXjDbb9mh
         o2J1C8HA4XOR+EMu2eUzOuNEbO4vgQzWJ2wZXJPKro4K7Ts/bO3h37U41e4eOFPYSs+M
         kGVDtnYyFTpyejJCpC3qQxCjN/oEYasIDYCvausSnOsldrEw78Ft0s3pZ93a8w46/d2O
         LNvw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796014652; x=1796619452; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        b=Sd0AWBJVpGgG05B7mRhOhPR9/mFbLZvwOd77WkEmdM9ZiYsSd129VmIITVb2/osV6m
         t2n3F6YzADGYvfB0E+KmObIxYDp+vLL2TGdjF3jhleRJ/ujwh93dqGqqhKUrxlQVbpzw
         4KWt0UP8FkpuWzQvNB7mJR9g6rIDCCVQRrEj1AbDwiUwuX+x1ZHNWsraQXqtfV+GJDfe
         4HKhe7CfnYhbBNtKJkEb74RXI+imXoEZ9LxstZhXqViBdQqOe8NOyXWmqsH2/HFDGWzl
         Ff+DN+IuavgBjc+G9pCe5FOp48tHVmrWFydafXofPtx4eSEJVg8gzkmHrbQB529eMxFO
         Cgdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014652; x=1796619452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        b=VS1PaEecPxBt/5ZaFReoqNHTSG0ZteieYc9GQN6NkiTZxlzciCNAjUol3q+hQBwW9O
         ElnoMNDx1FTlhlAaFKWwrkQZMeDFC+74XBX5rtpxOVfwX04ypHYuuB6GW2WtQ+bHiPgr
         NRbmRNdtFQCeThQv9jlh6Rg+JtZpKv8CWudrEd9siY5nkeGWHN6Xk8W+5jp1D4gXrb9I
         lxOttXPpH6baIvCjHF+AiWYfFBGgNq/mMSDMBwJnTfgPWj697JD5hSNvtqsc1X2FAoHH
         Xn5fFoJUj53lMK49yE9aBHCny5K9qfDYeL3BLHUJ5W8pDoOuG6wpBXGHQu2J8+oXoNcI
         jvJA==
X-Forwarded-Encrypted: i=1; AL+hErFa8jnZQr0V1hKWJXBzbsSnPdMy7dCLZgvrsfesXo/UQgDiPD714hwoytBS/YPrgfZvIOiPTNSAk+I=@lists.infradead.org
X-Gm-Message-State: APuU4Z+7QLx5kaeE8mKSLYHYMm2XBl5eEVWnCro+3bBsFO6K3lmxoeej
	3kMbV+7nOR6QGpzCXom5xOiOujruTCenHPadRxbLVcZcmko/CKycfWuukHOf2bJnknvcHYe4SxT
	EFwSmGRlqkk1puH3g0P9YtlJJiBd3JQbtmwkz3t+JnA==
X-Gm-Gg: AZFdTZewBkQqlCgop986tIAF0/mkeRWpPdKHmgtfLR1KMCdZpJBW9tDdctQ83FoheGR
	KXlqv9+NDQYtt+7vzHCtLe9i6SZ6j6DNt8H7Xkqud5EOW0xA8B2cDvWvTvE1qQJ3KJ3IkMlj9dz
	3rkkGeNd3a+y+N25E1XNhOABAXe6ygVhg+1EAbFb5Fufc/TAh5owQLGD3bx+SuQ4bSr0WtdnCev
	1miShYf7qsvLdsT9lsB8VFRk+01gMbv1y024uUgo9bPEYjVew7i5Ft6alKABpokpI8enymTYE6q
	4Cec2qzaaj5YsXnZLbRq0ElQplHCLOTyguObSDyNAgWfsUuY1QN38GapUqDJ6fWVMo2FAiM5YtL
	xRCnK253KP2ExeSMcRtQno1waOyQuqbJMUFl4+zXirTtdMlSu9ABkep81g+Bnl5nnMhjZVKzK55
	gbcpy1zhjwn4btCxykgrnlatROjzMS5hWz5UXFfqY6bLjmq5Rn2lcCwpT6
X-Received: by 2002:a05:6000:2383:b0:492:aff5:da4d with SMTP id
 ffacd0b85a97d-4aa545e244fmr86326747f8f.7.1796014652567; Sun, 29 Nov 2026
 20:57:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126013724.2533363-1-tanchi25@mails.ucas.ac.cn>
In-Reply-To: <20261126013724.2533363-1-tanchi25@mails.ucas.ac.cn>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 30 Nov 2026 10:27:21 +0530
X-Gm-Features: Aa3M54oIrBjCoEOJ-cFo7n5d8rciUVe-wcl8LjcBX5Byr3CKBw90d_8bUGeIIyo
Message-ID: <CAAhSdy2L+ZSV8n77J7-XNbKSFbqbqbuh8f-cT=DWEe-K6P-21g@mail.gmail.com>
Subject: Re: [PATCH v2] RISC-V: KVM: Account G-stage page table memory
To: Tan Chi <tanchi25@mails.ucas.ac.cn>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, tj@kernel.org, hannes@cmpxchg.org, 
	mkoutny@suse.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, yosry@kernel.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	cgroups@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, lkp@intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_205734_512043_EE3117FC 
X-CRM114-Status: GOOD (  26.33  )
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

T24gVGh1LCBOb3YgMjYsIDIwMjYgYXQgNzowN+KAr0FNIFRhbiBDaGkgPHRhbmNoaTI1QG1haWxz
LnVjYXMuYWMuY24+IHdyb3RlOgo+Cj4gUklTQy1WIEtWTSBjdXJyZW50bHkgZG9lcyBub3QgYWNj
b3VudCBHLXN0YWdlIHBhZ2UgdGFibGUgbWVtb3J5Cj4gaW4gTlJfU0VDT05EQVJZX1BBR0VUQUJM
RS4KPgo+IFVzZSBrdm1fYWNjb3VudF9wZ3RhYmxlX3BhZ2VzKCkgdG8gYWNjb3VudCBmb3IgdGhl
IGFsbG9jYXRpb24gYW5kCj4gZnJlZWluZyBvZiB0aGUgcm9vdCBhbmQgbG93ZXItbGV2ZWwgcGFn
ZSB0YWJsZXMsIGluY2x1ZGluZyB0aG9zZQo+IGFsbG9jYXRlZCB3aGVuIHNwbGl0dGluZyBodWdl
IHBhZ2UgbWFwcGluZ3MuCj4KPiBUaGlzIG1ha2VzIEctc3RhZ2UgcGFnZSB0YWJsZSBtZW1vcnkg
dXNhZ2UgdmlzaWJsZSB0aHJvdWdoCj4gU2VjUGFnZVRhYmxlcyBpbiAvcHJvYy9tZW1pbmZvIGFu
ZCBzZWNfcGFnZXRhYmxlcyBpbiB0aGUgY2dyb3VwCj4gbWVtb3J5LnN0YXQgaW50ZXJmYWNlLgo+
Cj4gVXBkYXRlIHRoZSBkb2N1bWVudGF0aW9uIGFjY29yZGluZ2x5Lgo+Cj4gVGVzdGVkIG9uIGEg
UklTQy1WIEtWTSBob3N0IHJ1bm5pbmcgdW5kZXIgUUVNVSBUQ0cgd2l0aCBTdjU3eDQuCj4gVGhl
IG9ic2VydmVkIEctc3RhZ2UgcGFnZSB0YWJsZSBtZW1vcnkgdXNhZ2Ugd2FzOgo+Cj4gICAxMDAg
ZW1wdHkgVk1zOiAgICAgICAgICAgICAgICAgICAgICAgICAxNjAwIEtpQgo+ICAgOCBHaUIgc3Bh
cnNlbHkgbWFwcGVkIHdpdGggNCBLaUIgcGFnZXM6IDE2NDQ4IEtpQgo+ICAgMjU2IE1pQiBtYXBw
ZWQgd2l0aCAyIE1pQiBwYWdlczogICAgICAgICAgMzYgS2lCCj4gICBBZnRlciBlbmFibGluZyBk
aXJ0eSBsb2dnaW5nOiAgICAgICAgICAgNTQ4IEtpQgo+Cj4gVGhlIGFjY291bnRpbmcgaW4gL3By
b2MvbWVtaW5mbywgL3Byb2Mvdm1zdGF0IGFuZCBjZ3JvdXAKPiBtZW1vcnkuc3RhdCBtYXRjaGVk
IHRoZSBleHBlY3RlZCB2YWx1ZXMgYW5kIHJldHVybmVkIHRvIHplcm8KPiBhZnRlciBkZXN0cm95
aW5nIHRoZSBWTXMuCj4KPiBUaGlzIHJlaW1wbGVtZW50cyB0aGUgd29yayBvcmlnaW5hbGx5IHBy
b3Bvc2VkIGJ5IFlvc3J5IEFobWVkCj4gaW4gMjAyMiwgYWRhcHRlZCB0byB0aGUgY3VycmVudCBH
LXN0YWdlIE1NVSBjb2RlLgo+Cj4gTGluazogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDIy
MDQyNjA1MzkwNC4zNjg0MjkzLTYteW9zcnlhaG1lZEBnb29nbGUuY29tCj4KPiBTaWduZWQtb2Zm
LWJ5OiBUYW4gQ2hpIDx0YW5jaGkyNUBtYWlscy51Y2FzLmFjLmNuPgoKUGxlYXNlIHJlYmFzZSB0
aGlzIG9uIGxhdGVzdCByaXNjdl9rdm1fcXVldWUgYW5kIHNlbmQgdjMKClJlZ2FyZHMsCkFudXAK
Cj4gLS0tCj4gQ2hhbmdlcyBpbiB2MjoKPiAtIFVzZSB0aGUgYWxsb2NhdGlvbiBvcmRlciB0byBj
YWxjdWxhdGUgdGhlIG51bWJlciBvZiByb290IHBhZ2UKPiAgIHRhYmxlIHBhZ2VzLCBmaXhpbmcg
YSBDbGFuZyB3YXJuaW5nIHJlcG9ydGVkIGJ5IHRoZSBrZXJuZWwgdGVzdAo+ICAgcm9ib3QuCj4g
ICBodHRwczovL2xvcmUua2VybmVsLm9yZy9vZS1rYnVpbGQtYWxsLzIwMjYxMTI2MDE1MzQwLnM3
YnpCdEVCLWxrcEBpbnRlbC5jb20vCj4KPiAgRG9jdW1lbnRhdGlvbi9hZG1pbi1ndWlkZS9jZ3Jv
dXAtdjIucnN0IHwgIDQgKystLQo+ICBEb2N1bWVudGF0aW9uL2ZpbGVzeXN0ZW1zL3Byb2MucnN0
ICAgICAgfCAgMiArLQo+ICBhcmNoL3Jpc2N2L2t2bS9nc3RhZ2UuYyAgICAgICAgICAgICAgICAg
fCAgNiArKysrKy0KPiAgYXJjaC9yaXNjdi9rdm0vbW11LmMgICAgICAgICAgICAgICAgICAgIHwg
MTIgKysrKysrKystLS0tCj4gIDQgZmlsZXMgY2hhbmdlZCwgMTYgaW5zZXJ0aW9ucygrKSwgOCBk
ZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2FkbWluLWd1aWRlL2Nn
cm91cC12Mi5yc3QgYi9Eb2N1bWVudGF0aW9uL2FkbWluLWd1aWRlL2Nncm91cC12Mi5yc3QKPiBp
bmRleCA5ZTNjNjdiMDJhZTIuLmM3OWQ2NDMyZWNjMyAxMDA2NDQKPiAtLS0gYS9Eb2N1bWVudGF0
aW9uL2FkbWluLWd1aWRlL2Nncm91cC12Mi5yc3QKPiArKysgYi9Eb2N1bWVudGF0aW9uL2FkbWlu
LWd1aWRlL2Nncm91cC12Mi5yc3QKPiBAQCAtMTU5MSw4ICsxNTkxLDggQEAgVGhlIGZvbGxvd2lu
ZyBuZXN0ZWQga2V5cyBhcmUgZGVmaW5lZC4KPgo+ICAgICAgICAgICBzZWNfcGFnZXRhYmxlcwo+
ICAgICAgICAgICAgICAgICBBbW91bnQgb2YgbWVtb3J5IGFsbG9jYXRlZCBmb3Igc2Vjb25kYXJ5
IHBhZ2UgdGFibGVzLAo+IC0gICAgICAgICAgICAgICB0aGlzIGN1cnJlbnRseSBpbmNsdWRlcyBL
Vk0gbW11IGFsbG9jYXRpb25zIG9uIHg4Ngo+IC0gICAgICAgICAgICAgICBhbmQgYXJtNjQgYW5k
IElPTU1VIHBhZ2UgdGFibGVzLgo+ICsgICAgICAgICAgICAgICB0aGlzIGN1cnJlbnRseSBpbmNs
dWRlcyBLVk0gbW11IGFsbG9jYXRpb25zIG9uIHg4NiwKPiArICAgICAgICAgICAgICAgYXJtNjQg
YW5kIHJpc2N2IGFuZCBJT01NVSBwYWdlIHRhYmxlcy4KPgo+ICAgICAgICAgICBwZXJjcHUgKG5w
bikKPiAgICAgICAgICAgICAgICAgQW1vdW50IG9mIG1lbW9yeSB1c2VkIGZvciBzdG9yaW5nIHBl
ci1jcHUga2VybmVsCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZmlsZXN5c3RlbXMvcHJv
Yy5yc3QgYi9Eb2N1bWVudGF0aW9uL2ZpbGVzeXN0ZW1zL3Byb2MucnN0Cj4gaW5kZXggZmE3YTQ2
OGU4ZWRmLi5jZDFhNzRkYTI4N2MgMTAwNjQ0Cj4gLS0tIGEvRG9jdW1lbnRhdGlvbi9maWxlc3lz
dGVtcy9wcm9jLnJzdAo+ICsrKyBiL0RvY3VtZW50YXRpb24vZmlsZXN5c3RlbXMvcHJvYy5yc3QK
PiBAQCAtMTIwOCw3ICsxMjA4LDcgQEAgUGFnZVRhYmxlcwo+ICAgICAgICAgICAgICAgIE1lbW9y
eSBjb25zdW1lZCBieSB1c2Vyc3BhY2UgcGFnZSB0YWJsZXMKPiAgU2VjUGFnZVRhYmxlcwo+ICAg
ICAgICAgICAgICAgIE1lbW9yeSBjb25zdW1lZCBieSBzZWNvbmRhcnkgcGFnZSB0YWJsZXMsIHRo
aXMgY3VycmVudGx5IGluY2x1ZGVzCj4gLSAgICAgICAgICAgICAgS1ZNIG1tdSBhbmQgSU9NTVUg
YWxsb2NhdGlvbnMgb24geDg2IGFuZCBhcm02NC4KPiArICAgICAgICAgICAgICBLVk0gbW11IGFu
ZCBJT01NVSBhbGxvY2F0aW9ucyBvbiB4ODYsIGFybTY0IGFuZCByaXNjdi4KPiAgTkZTX1Vuc3Rh
YmxlCj4gICAgICAgICAgICAgICAgQWx3YXlzIHplcm8uIFByZXZpb3VzbHkgY291bnRlZCBwYWdl
cyB3aGljaCBoYWQgYmVlbiB3cml0dGVuIHRvCj4gICAgICAgICAgICAgICAgdGhlIHNlcnZlciwg
YnV0IGhhcyBub3QgYmVlbiBjb21taXR0ZWQgdG8gc3RhYmxlIHN0b3JhZ2UuCj4gZGlmZiAtLWdp
dCBhL2FyY2gvcmlzY3Yva3ZtL2dzdGFnZS5jIGIvYXJjaC9yaXNjdi9rdm0vZ3N0YWdlLmMKPiBp
bmRleCAwYWFjZTMyMTVkM2UuLmY4ODQxMTM2ZDg1MiAxMDA2NDQKPiAtLS0gYS9hcmNoL3Jpc2N2
L2t2bS9nc3RhZ2UuYwo+ICsrKyBiL2FyY2gvcmlzY3Yva3ZtL2dzdGFnZS5jCj4gQEAgLTE2Miw2
ICsxNjIsNyBAQCBpbnQga3ZtX3Jpc2N2X2dzdGFnZV9zZXRfcHRlKHN0cnVjdCBrdm1fZ3N0YWdl
ICpnc3RhZ2UsCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4gLUVOT01F
TTsKPiAgICAgICAgICAgICAgICAgICAgICAgICBzZXRfcHRlKHB0ZXAsIHBmbl9wdGUoUEZOX0RP
V04oX19wYShuZXh0X3B0ZXApKSwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgX19wZ3Byb3QoX1BBR0VfVEFCTEUpKSk7Cj4gKyAgICAgICAgICAgICAgICAg
ICAgICAga3ZtX2FjY291bnRfcGd0YWJsZV9wYWdlcyhuZXh0X3B0ZXAsIDEpOwo+ICAgICAgICAg
ICAgICAgICB9IGVsc2Ugewo+ICAgICAgICAgICAgICAgICAgICAgICAgIGlmIChnc3RhZ2VfcHRl
X2xlYWYocHRlcCkpCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4gLUVF
WElTVDsKPiBAQCAtMzU3LDYgKzM1OCw3IEBAIGJvb2wga3ZtX3Jpc2N2X2dzdGFnZV9zcGxpdF9o
dWdlKHN0cnVjdCBrdm1fZ3N0YWdlICpnc3RhZ2UsCj4KPiAgICAgICAgICAgICAgICAgc2V0X3B0
ZShwdGVwLCBwZm5fcHRlKFBGTl9ET1dOKF9fcGEobmV4dF9wdGVwKSksCj4gICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBfX3BncHJvdChfUEFHRV9UQUJMRSkpKTsKPiArICAgICAgICAg
ICAgICAga3ZtX2FjY291bnRfcGd0YWJsZV9wYWdlcyhuZXh0X3B0ZXAsIDEpOwo+Cj4gICAgICAg
ICAgICAgICAgIGlmIChmbHVzaCkKPiAgICAgICAgICAgICAgICAgICAgICAgICBnc3RhZ2VfdGxi
X2ZsdXNoKGdzdGFnZSwgY3VycmVudF9sZXZlbCwgYWRkcik7Cj4gQEAgLTM5OSw4ICs0MDEsMTAg
QEAgYm9vbCBrdm1fcmlzY3ZfZ3N0YWdlX29wX3B0ZShzdHJ1Y3Qga3ZtX2dzdGFnZSAqZ3N0YWdl
LCBncGFfdCBhZGRyLAo+ICAgICAgICAgICAgICAgICBmb3IgKGkgPSAwOyBpIDwgUFRSU19QRVJf
UFRFOyBpKyspCj4gICAgICAgICAgICAgICAgICAgICAgICAgZmx1c2ggfD0ga3ZtX3Jpc2N2X2dz
dGFnZV9vcF9wdGUoZ3N0YWdlLCBhZGRyICsgaSAqIG5leHRfcGFnZV9zaXplLAo+ICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICZuZXh0X3B0
ZXBbaV0sIG5leHRfcHRlcF9sZXZlbCwgb3ApOwo+IC0gICAgICAgICAgICAgICBpZiAob3AgPT0g
R1NUQUdFX09QX0NMRUFSKQo+ICsgICAgICAgICAgICAgICBpZiAob3AgPT0gR1NUQUdFX09QX0NM
RUFSKSB7Cj4gKyAgICAgICAgICAgICAgICAgICAgICAga3ZtX2FjY291bnRfcGd0YWJsZV9wYWdl
cyhuZXh0X3B0ZXAsIC0xKTsKPiAgICAgICAgICAgICAgICAgICAgICAgICBwdXRfcGFnZSh2aXJ0
X3RvX3BhZ2UobmV4dF9wdGVwKSk7Cj4gKyAgICAgICAgICAgICAgIH0KPiAgICAgICAgIH0gZWxz
ZSB7Cj4gICAgICAgICAgICAgICAgIG9sZF9wdGUgPSAqcHRlcDsKPiAgICAgICAgICAgICAgICAg
aWYgKG9wID09IEdTVEFHRV9PUF9DTEVBUikKPiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9rdm0v
bW11LmMgYi9hcmNoL3Jpc2N2L2t2bS9tbXUuYwo+IGluZGV4IDY4NjFjMGUyNzI4ZC4uYWI4ZDhj
OTRhODY2IDEwMDY0NAo+IC0tLSBhL2FyY2gvcmlzY3Yva3ZtL21tdS5jCj4gKysrIGIvYXJjaC9y
aXNjdi9rdm0vbW11LmMKPiBAQCAtODA1LDE3ICs4MDUsMTggQEAgbG9uZyBrdm1fYXJjaF92Y3B1
X3ByZV9mYXVsdF9tZW1vcnkoc3RydWN0IGt2bV92Y3B1ICp2Y3B1LAo+ICBpbnQga3ZtX3Jpc2N2
X21tdV9hbGxvY19wZ2Qoc3RydWN0IGt2bSAqa3ZtKQo+ICB7Cj4gICAgICAgICBzdHJ1Y3QgcGFn
ZSAqcGdkX3BhZ2U7Cj4gKyAgICAgICBpbnQgb3JkZXIgPSBnZXRfb3JkZXIoa3ZtX3Jpc2N2X2dz
dGFnZV9wZ2Rfc2l6ZSk7Cj4KPiAgICAgICAgIGlmIChrdm0tPmFyY2gucGdkICE9IE5VTEwpIHsK
PiAgICAgICAgICAgICAgICAga3ZtX2Vycigia3ZtX2FyY2ggYWxyZWFkeSBpbml0aWFsaXplZD9c
biIpOwo+ICAgICAgICAgICAgICAgICByZXR1cm4gLUVJTlZBTDsKPiAgICAgICAgIH0KPgo+IC0g
ICAgICAgcGdkX3BhZ2UgPSBhbGxvY19wYWdlcyhHRlBfS0VSTkVMX0FDQ09VTlQgfCBfX0dGUF9a
RVJPLAo+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICBnZXRfb3JkZXIoa3ZtX3Jpc2N2
X2dzdGFnZV9wZ2Rfc2l6ZSkpOwo+ICsgICAgICAgcGdkX3BhZ2UgPSBhbGxvY19wYWdlcyhHRlBf
S0VSTkVMX0FDQ09VTlQgfCBfX0dGUF9aRVJPLCBvcmRlcik7Cj4gICAgICAgICBpZiAoIXBnZF9w
YWdlKQo+ICAgICAgICAgICAgICAgICByZXR1cm4gLUVOT01FTTsKPiAgICAgICAgIGt2bS0+YXJj
aC5wZ2QgPSBwYWdlX3RvX3ZpcnQocGdkX3BhZ2UpOwo+ICsgICAgICAga3ZtX2FjY291bnRfcGd0
YWJsZV9wYWdlcyhrdm0tPmFyY2gucGdkLCAxIDw8IG9yZGVyKTsKPiAgICAgICAgIGt2bS0+YXJj
aC5wZ2RfcGh5cyA9IHBhZ2VfdG9fcGh5cyhwZ2RfcGFnZSk7Cj4gICAgICAgICBrdm0tPmFyY2gu
cGdkX2xldmVscyA9IGt2bV9yaXNjdl9nc3RhZ2VfbWF4X3BnZF9sZXZlbHM7Cj4gICAgICAgICBr
dm0tPmFyY2gucGdkX3NwbGl0X3BhZ2VfY2FjaGUuZ2ZwX3plcm8gPSBfX0dGUF9aRVJPOwo+IEBA
IC04MjgsNiArODI5LDcgQEAgdm9pZCBrdm1fcmlzY3ZfbW11X2ZyZWVfcGdkKHN0cnVjdCBrdm0g
Kmt2bSkKPiAgICAgICAgIHN0cnVjdCBrdm1fZ3N0YWdlIGdzdGFnZTsKPiAgICAgICAgIHZvaWQg
KnBnZCA9IE5VTEw7Cj4gICAgICAgICBib29sIGZsdXNoID0gZmFsc2U7Cj4gKyAgICAgICBpbnQg
b3JkZXIgPSBnZXRfb3JkZXIoa3ZtX3Jpc2N2X2dzdGFnZV9wZ2Rfc2l6ZSk7Cj4KPiAgICAgICAg
IHdyaXRlX2xvY2soJmt2bS0+bW11X2xvY2spOwo+ICAgICAgICAgaWYgKGt2bS0+YXJjaC5wZ2Qp
IHsKPiBAQCAtODQzLDggKzg0NSwxMCBAQCB2b2lkIGt2bV9yaXNjdl9tbXVfZnJlZV9wZ2Qoc3Ry
dWN0IGt2bSAqa3ZtKQo+ICAgICAgICAgaWYgKGZsdXNoKQo+ICAgICAgICAgICAgICAgICBrdm1f
Zmx1c2hfcmVtb3RlX3RsYnMoa3ZtKTsKPgo+IC0gICAgICAgaWYgKHBnZCkKPiAtICAgICAgICAg
ICAgICAgZnJlZV9wYWdlcygodW5zaWduZWQgbG9uZylwZ2QsIGdldF9vcmRlcihrdm1fcmlzY3Zf
Z3N0YWdlX3BnZF9zaXplKSk7Cj4gKyAgICAgICBpZiAocGdkKSB7Cj4gKyAgICAgICAgICAgICAg
IGt2bV9hY2NvdW50X3BndGFibGVfcGFnZXMocGdkLCAtKDEgPDwgb3JkZXIpKTsKPiArICAgICAg
ICAgICAgICAgZnJlZV9wYWdlcygodW5zaWduZWQgbG9uZylwZ2QsIG9yZGVyKTsKPiArICAgICAg
IH0KPiAgfQo+Cj4gIHZvaWQga3ZtX3Jpc2N2X21tdV91cGRhdGVfaGdhdHAoc3RydWN0IGt2bV92
Y3B1ICp2Y3B1KQo+Cj4gYmFzZS1jb21taXQ6IDRkY2U5N2M2YzI2NTU0NDM0MmU3MTZlNjJmZDI0
YmJiMjMyNTkwYzUKPiAtLQo+IDIuNTMuMAo+CgotLSAKa3ZtLXJpc2N2IG1haWxpbmcgbGlzdApr
dm0tcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2t2bS1yaXNjdgo=

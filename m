Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F8B606A322
	for <kvm-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 15:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dZN5d/6F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Ahcm8zb6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XbwFF09ydG1fSVI2tMx3/w9WwSVZQh/gRqB7A40ZoLU=; b=dZN5d/6FTclMhk9X7EtRPDaUJ8
	6RwW5q9EXRdz5WhzyTXRJjJUedl3s4RCroIZUvnzvqfVCWAuCrNSEAh6mL4tAE7B54JNl3/EVrGNi
	O9umcdXl2vA25EQCWPMMAbE269VxamO7vw4A2wW+YrXUwycBzgofbuYG7On6IYVT9kRrDipSdU8bY
	8QUEmVMCXDFEaYioI7yxBvrwGztrIc9mFqrGdoXeLazHSXOiCxK8gaJ5XAqwmyTFRjBUad59VcuIR
	pK+R9kcUHMLQSaGTfugpIHHGHvP5FjU4oE+59qOJSzPqcGbVZYflb/5OZ5D2d2YWjLgF6VvhHA0Md
	R0Iz8QPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlr1-0000000BqJq-1dwj;
	Wed, 02 Dec 2026 15:02:43 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlqw-0000000BqIn-0Eu1
	for kvm-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 15:02:41 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2727440f8f.3
        for <kvm-riscv@lists.infradead.org>; Wed, 02 Dec 2026 07:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796223756; cv=none;
        d=google.com; s=arc-20260327;
        b=IZeCB19G/fUFDxsVX9NPdmodoxBZBe91PKIRi7XKrfs3K2Ig6dQRnQ7g/06cSh8Rk1
         liFrfAGZxfWBSJgMv/+jofykjX/hKf2RlkftTytEa8bTIWDQ0zqOtTsTU5AKMiSNpNS0
         5IMfMNSA/7w9ctMbXWmsg9Rwd645VIAdpUHD9tZSuCrLDG8cILrniqsJzx+wIP3RG1bj
         g+08Zb+07Uex/jInHRbCkUdPwIYmWDEkYCs/7oiRoQEjFvrZ2Nhv99IzLdZSOMiGXKdK
         yizDihGk/2N27ecsHL3fn3GdelTXIpVzkYO/eL2uWvXh4nfH7nU0Om5ah1MkV2RKW6Dp
         jmDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NxJN9Gcpo0ClbrtcaIJ5jJzWASj4BbTKDJZFm99t9js=;
        fh=wmxjdH6bzW1aFWEoOLRx1ru5WfHmWLsxFXL5XEIHK7Y=;
        b=NC7YB/gpIbLMXnNksXn0DvO7a6NQvg/FGk6pYzHCWw2gqiiWaHoUX7mF2KSj4yMcac
         1bo7l8ynTZdrETiXNWd6P1xkqLuXzc2+olVApJb0GbiSqM0ucgXJ6ZI1d0zoHAEEfbW0
         DB8bqe7Rn/X62Nd+2oJMXqB1E0GQvWRAx4esRz0iDpdt2kcL/6y8I38ufGQyQM6Sc2OL
         2dDhBMUK3bQdnXOpL71hyDUry8AqU7TqmRoOgK3869GvY2lr4SdBd+rPcu2rzLoz798Y
         3I+VuwHQu+y41hiZas4h7O94KoEt7TTEsKD6F+sNSFWv2MOZQOSBabckF+3xqGEn1eXi
         31QA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796223756; x=1796828556; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NxJN9Gcpo0ClbrtcaIJ5jJzWASj4BbTKDJZFm99t9js=;
        b=Ahcm8zb6mQ+9Dzxe1I678QGr2rY7nkPiL7N49tYGEhDmkLuZH23RccISNfutvH/Aq1
         rs7TLu576xPvm1FIPiChBcUSdYmenPi+TLUznV3xNkVc/IrS1bTe10B5+SODY+0XdGSb
         UY72J+8dcvoQ+06qiEP1wltjn8oVS1oRjlnJilrBkA9TXnspeoPGkTDnxfcRC3RMI1a2
         XuRIUSe4pbk2XAjm2UMQ8jOHITVtV9n+jhwOrcp5GBHN5sEt0ImDAlSNKs/HAwacedqN
         L8zXqfNM+08Ufd5OBFZcMb3qAOps4bQofaVwL3i2lI0SHRUIGxWwr4c8alqY6XT8bogU
         E23w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223756; x=1796828556;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NxJN9Gcpo0ClbrtcaIJ5jJzWASj4BbTKDJZFm99t9js=;
        b=hW9x0pm+89PpjUQlnkkA9TzTaaXGYN4Ra1GqgQM0VkUUiwwP3u0MITYIDj0ixhU35x
         UVGGgqVBYYeNqSDJ9cILVXZ0zbq+sTK41UIDs1arpNwnWnVjCYdEScoEfRoGH493zFno
         C6D9LUd4Kj0Uy3hPi2k4zV4OgM/pjegsL6QtnMKi8e6QMIrzgR7EfmvUpJSTz6gt+C46
         whe4AulIB4i6xyj/ypABDrdBnfcd30Mz2ULuRRKtllKAjXGtq2V4H2V69qdveN2FQgtl
         GstwzEE1g3D1gH++6j4JnqrkyiMi5Y41IgqApgs+U9E3nJjtKSSDs6BNC7/U6ewafGEb
         cZcg==
X-Forwarded-Encrypted: i=1; AL+hErGhz1EQeyJFZ9QEW75+6UEBEjpfju/1t37EA96HF+mAxWO+r8oxgOWQiy+ATbfC0QagYSOEX5un5No=@lists.infradead.org
X-Gm-Message-State: APuU4Z9TlMbcdMtXZblxydgiK1p/W1b+HsQcOnDNxRHEiuRtrw/6yaM7
	DsJ59Y8EZ0K+jjxnI0p07V5F+79SevqWB/RCEZGn/aVFOyqZhK+ApDEyQInN+60WFK7e/YnSgQ8
	PtPpnXOg5XTVNgRLoTsPFjrqM4HPZ+3jWSbU9878ZCw==
X-Gm-Gg: AZFdTZdYs1ffAx4wmRxrVcSMzC+q4avB/ohXFUIa3paL2lMGvHWZV0dH7H3WEwi3wvG
	VN6kQpFWsOB+EQpfj50kznnxc9XhjkryIm5ADizRlN3JRoRbHGuv7zlacvVZPFxNVjiHz8BGdDF
	EO7hJGiyGlvqLi4OXJUX5AC3sZYU+3sR4QtG1vg6j6JDe3QymnpRdCeU4a3EL3Pusbzq3o107gH
	YTIb482rE/yzvwkW8lNWlzLIEx2q2rEL3BeY1DAVidoodm2t+zeE2QAq+fyifwLdIzk+3zmSL4d
	tSyfG7t8oKMwbqbZca7suqmNy901mzL0dfZfGMTamoSJMBP7wxsX1poqMyM0dJmOCVl9fe5B4Tp
	nZTwoyZHhfvcRceUX13UCZQQHDtqbilZ8Vkfr2c0APvJHb3NxcTEe8MPoHxzg6Wf1xsgHypDSFG
	68Ez2Gpuyy3Dct3uYaLpN5016w049VAIb4q0xY527ltnOpqmsuzpjW
X-Received: by 2002:a05:600c:8906:b0:4bb:a60e:a316 with SMTP id
 5b1f17b1804b1-4bba60ea355mr400135305e9.12.1796223755158; Wed, 02 Dec 2026
 07:02:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130082259.2524917-1-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261130082259.2524917-1-anup.patel@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:32:23 +0530
X-Gm-Features: Aa3M54ohKKMbiLYjtcBM-4WKM6wEW-f9LV2taddxhhc6t-FmvqV5pK4-tAw3JtE
Message-ID: <CAAhSdy2HJwvuGQ61juYE1ni=vgXVXApTuHJNwTi0DAqtqNEGuw@mail.gmail.com>
Subject: Re: [PATCH] RISC-V: KVM: Sanitize TLB on both previous and next host CPU
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>, 
	Paolo Bonzini <pbonzini@redhat.com>, kvm@vger.kernel.org, kvm-riscv@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Yaxing Guo <guoyaxing@bosc.ac.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_070239_632834_EC2AC2CE 
X-CRM114-Status: GOOD (  24.55  )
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

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMTo1M+KAr1BNIEFudXAgUGF0ZWwgPGFudXAucGF0ZWxA
b3NzLnF1YWxjb21tLmNvbT4gd3JvdGU6Cj4KPiBDdXJyZW50bHksIEtWTSBSSVNDLVYgb25seSBz
YW5pdGl6ZSBUTEIgb24gdGhlIG5leHQgaG9zdCBDUFUgYWZ0ZXIKPiBWQ1BVIG1pZ3JhdGlvbiBi
dXQgdGhlIFZDUFUgbWlnaHQgaGF2ZSBsZWZ0IHN0YWxlIFRMQnMgb24gdGhlIHByZXZpb3VzCj4g
aG9zdCBDUFUgd2hpY2ggbWF5IGFmZmVjdCBvdGhlciBWQ1BVcyBvZiB0aGUgc2FtZSBHdWVzdC4K
Pgo+IFRvIGFkZHJlc3MgdGhlIGFib3ZlIGlzc3VlLCBzYW5pdGl6ZSBUTEIgb24gcHJldmlvdXMg
aG9zdCBDUFUgYmVmb3JlCj4gdGhlIFZDUFUgcnVucyBvbiB0aGUgbmV4dCBob3N0IENQVS4gVGhp
cyBjYW4gYmUgYWNoaWV2ZWQgYnkgaW50cm9kdWNpbmcKPiBwZXItVkNQVSBzYW5pdGl6ZSBUTEIg
bWFzayB3aGVyZSBlYWNoIFZDUFUgc2FuaXRpemVzIFRMQiBiZWZvcmUgcnVubmluZwo+IGlmIGN1
cnJlbnQgaG9zdCBDUFUgaXMgc2V0IGluIGl0J3Mgc2FuaXRpemUgVExCIG1hc2suIFRoZSBWQ1BV
IG11c3QgYWxzbwo+IGtpY2sgb3RoZXIgVkNQVSBvZiBzYW1lIEd1ZXN0IGFmdGVyIHNldHRpbmcg
cHJldmlvdXMgaG9zdCBDUFUgaW4gdGhlaXIKPiBzYW5pdGl6ZSBUTEIgbWFzay4KPgo+IENvLWRl
dmVsb3BlZC1ieTogWWF4aW5nIEd1byA8Z3VveWF4aW5nQGJvc2MuYWMuY24+Cj4gU2lnbmVkLW9m
Zi1ieTogWWF4aW5nIEd1byA8Z3VveWF4aW5nQGJvc2MuYWMuY24+Cj4gU2lnbmVkLW9mZi1ieTog
QW51cCBQYXRlbCA8YW51cC5wYXRlbEBvc3MucXVhbGNvbW0uY29tPgoKUXVldWVkIHRoaXMgcGF0
Y2ggZm9yIExpbnV4LTcuNQoKVGhhbmtzLApBbnVwCgo+IC0tLQo+ICBhcmNoL3Jpc2N2L2luY2x1
ZGUvYXNtL2t2bV9ob3N0LmggfCAgNCArKysrCj4gIGFyY2gvcmlzY3Yva3ZtL3RsYi5jICAgICAg
ICAgICAgICB8IDI5ICsrKysrKysrKysrKysrKysrKysrKysrKystLS0tCj4gIGFyY2gvcmlzY3Yv
a3ZtL3ZjcHUuYyAgICAgICAgICAgICB8ICAyICsrCj4gIDMgZmlsZXMgY2hhbmdlZCwgMzEgaW5z
ZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2lu
Y2x1ZGUvYXNtL2t2bV9ob3N0LmggYi9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNtL2t2bV9ob3N0LmgK
PiBpbmRleCBkNzA1YjUzODg3NWQuLmJkY2UwOGNhNGIxMCAxMDA2NDQKPiAtLS0gYS9hcmNoL3Jp
c2N2L2luY2x1ZGUvYXNtL2t2bV9ob3N0LmgKPiArKysgYi9hcmNoL3Jpc2N2L2luY2x1ZGUvYXNt
L2t2bV9ob3N0LmgKPiBAQCAtOSw2ICs5LDcgQEAKPiAgI2lmbmRlZiBfX1JJU0NWX0tWTV9IT1NU
X0hfXwo+ICAjZGVmaW5lIF9fUklTQ1ZfS1ZNX0hPU1RfSF9fCj4KPiArI2luY2x1ZGUgPGxpbnV4
L2NwdW1hc2suaD4KPiAgI2luY2x1ZGUgPGxpbnV4L3R5cGVzLmg+Cj4gICNpbmNsdWRlIDxsaW51
eC9rdm0uaD4KPiAgI2luY2x1ZGUgPGxpbnV4L2t2bV90eXBlcy5oPgo+IEBAIC0xODYsNiArMTg3
LDkgQEAgc3RydWN0IGt2bV92Y3B1X2FyY2ggewo+ICAgICAgICAgLyogSVNBIGZlYXR1cmUgYml0
cyAoc2ltaWxhciB0byBNSVNBKSAqLwo+ICAgICAgICAgREVDTEFSRV9CSVRNQVAoaXNhLCBSSVND
Vl9JU0FfRVhUX01BWCk7Cj4KPiArICAgICAgIC8qIFNhbml0aXplIFRMQiBob3N0IENQVSBtYXNr
ICovCj4gKyAgICAgICBjcHVtYXNrX3QgdGxiX3Nhbml0aXplX21hc2s7Cj4gKwo+ICAgICAgICAg
LyogVmVuZG9yLCBBcmNoLCBhbmQgSW1wbGVtZW50YXRpb24gZGV0YWlscyAqLwo+ICAgICAgICAg
dW5zaWduZWQgbG9uZyBtdmVuZG9yaWQ7Cj4gICAgICAgICB1bnNpZ25lZCBsb25nIG1hcmNoaWQ7
Cj4gZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3Yva3ZtL3RsYi5jIGIvYXJjaC9yaXNjdi9rdm0vdGxi
LmMKPiBpbmRleCAyYWUzNDYzMmNkY2IuLmNmZmYzNWQwMTczZSAxMDA2NDQKPiAtLS0gYS9hcmNo
L3Jpc2N2L2t2bS90bGIuYwo+ICsrKyBiL2FyY2gvcmlzY3Yva3ZtL3RsYi5jCj4gQEAgLTIwNywx
MSArMjA3LDMyIEBAIHZvaWQga3ZtX3Jpc2N2X2xvY2FsX2hmZW5jZV92dm1hX2FsbCh1bnNpZ25l
ZCBsb25nIHZtaWQpCj4KPiAgdm9pZCBrdm1fcmlzY3ZfbG9jYWxfdGxiX3Nhbml0aXplKHN0cnVj
dCBrdm1fdmNwdSAqdmNwdSkKPiAgewo+IC0gICAgICAgdW5zaWduZWQgbG9uZyB2bWlkOwo+ICsg
ICAgICAgc3RydWN0IGt2bV92Y3B1ICp0dmNwdTsKPiArICAgICAgIHVuc2lnbmVkIGxvbmcgaSwg
dm1pZDsKPgo+IC0gICAgICAgaWYgKCFrdm1fcmlzY3ZfZ3N0YWdlX3ZtaWRfYml0cygpIHx8Cj4g
LSAgICAgICAgICAgdmNwdS0+YXJjaC5sYXN0X2V4aXRfY3B1ID09IHZjcHUtPmNwdSkKPiAtICAg
ICAgICAgICAgICAgcmV0dXJuOwo+ICsgICAgICAgaWYgKCFjcHVtYXNrX3Rlc3RfY3B1KHZjcHUt
PmNwdSwgJnZjcHUtPmFyY2gudGxiX3Nhbml0aXplX21hc2spKSB7Cj4gKyAgICAgICAgICAgICAg
IGlmICgha3ZtX3Jpc2N2X2dzdGFnZV92bWlkX2JpdHMoKSB8fAo+ICsgICAgICAgICAgICAgICAg
ICAgdmNwdS0+YXJjaC5sYXN0X2V4aXRfY3B1ID09IHZjcHUtPmNwdSkKPiArICAgICAgICAgICAg
ICAgICAgICAgICByZXR1cm47Cj4gKyAgICAgICB9Cj4gKwo+ICsgICAgICAgLyoKPiArICAgICAg
ICAqIFRoZSBWQ1BVIG1pZ2h0IGhhdmUgbGVmdCBzdGFsZSBUTEJzIG9uIHRoZSBwcmV2aW91cyBo
b3N0IENQVSBzbwo+ICsgICAgICAgICogbWFyayBwcmV2aW91cyBob3N0IENQVSBpbiB0aGUgdGxi
X3Nhbml0aXplX21hc2sgb2Ygb3RoZXIgVkNQVXMKPiArICAgICAgICAqIGFuZCBmb3JjZSBWTS1l
eGl0IGZvciBvdGhlciBWQ1BVcyB1c2luZyBrdm1fdmNwdV9raWNrKCkuCj4gKyAgICAgICAgKi8K
PiArICAgICAgIGlmICh2Y3B1LT5hcmNoLmxhc3RfZXhpdF9jcHUgPiAtMSAmJiB2Y3B1LT5hcmNo
Lmxhc3RfZXhpdF9jcHUgIT0gdmNwdS0+Y3B1KSB7Cj4gKyAgICAgICAgICAgICAgIGt2bV9mb3Jf
ZWFjaF92Y3B1KGksIHR2Y3B1LCB2Y3B1LT5rdm0pIHsKPiArICAgICAgICAgICAgICAgICAgICAg
ICBpZiAodHZjcHUgPT0gdmNwdSkKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGNv
bnRpbnVlOwo+ICsgICAgICAgICAgICAgICAgICAgICAgIGNwdW1hc2tfc2V0X2NwdSh2Y3B1LT5h
cmNoLmxhc3RfZXhpdF9jcHUsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICZ0dmNwdS0+YXJjaC50bGJfc2FuaXRpemVfbWFzayk7Cj4gKyAgICAgICAgICAgICAgICAg
ICAgICAga3ZtX3ZjcHVfa2ljayh0dmNwdSk7Cj4gKyAgICAgICAgICAgICAgIH0KPiArICAgICAg
IH0KPiArCj4gKyAgICAgICAvKiBDbGVhciBjdXJyZW50IGhvc3QgQ1BVIGZyb20gdGhlIHRsYl9z
YW5pdGl6ZV9tYXNrICovCj4gKyAgICAgICBjcHVtYXNrX2NsZWFyX2NwdSh2Y3B1LT5jcHUsICZ2
Y3B1LT5hcmNoLnRsYl9zYW5pdGl6ZV9tYXNrKTsKPgo+ICAgICAgICAgLyoKPiAgICAgICAgICAq
IE9uIFJJU0MtViBwbGF0Zm9ybXMgd2l0aCBoYXJkd2FyZSBWTUlEIHN1cHBvcnQsIHdlIHNoYXJl
IHNhbWUKPiBkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9rdm0vdmNwdS5jIGIvYXJjaC9yaXNjdi9r
dm0vdmNwdS5jCj4gaW5kZXggNTcwYjY4NjRlOTRjLi4xZmU0ODkxOGY1MjQgMTAwNjQ0Cj4gLS0t
IGEvYXJjaC9yaXNjdi9rdm0vdmNwdS5jCj4gKysrIGIvYXJjaC9yaXNjdi9rdm0vdmNwdS5jCj4g
QEAgLTEwNyw2ICsxMDcsOCBAQCBzdGF0aWMgdm9pZCBrdm1fcmlzY3ZfcmVzZXRfdmNwdShzdHJ1
Y3Qga3ZtX3ZjcHUgKnZjcHUsIGJvb2wga3ZtX3NiaV9yZXNldCkKPgo+ICAgICAgICAgdmNwdS0+
YXJjaC5sYXN0X2V4aXRfY3B1ID0gLTE7Cj4KPiArICAgICAgIGNwdW1hc2tfY2xlYXIoJnZjcHUt
PmFyY2gudGxiX3Nhbml0aXplX21hc2spOwo+ICsKPiAgICAgICAgIGt2bV9yaXNjdl92Y3B1X2Nv
bnRleHRfcmVzZXQodmNwdSwga3ZtX3NiaV9yZXNldCk7Cj4KPiAgICAgICAgIGt2bV9yaXNjdl92
Y3B1X2ZwX3Jlc2V0KHZjcHUpOwo+IC0tCj4gMi40My4wCj4KCi0tIAprdm0tcmlzY3YgbWFpbGlu
ZyBsaXN0Cmt2bS1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8va3ZtLXJpc2N2Cg==

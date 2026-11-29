Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12392606A329
	for <kvm-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 05:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YfbTZhQN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gJgVFS5D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UyNAx60lka5Ea0p65jkMjRKHfgt2gIwY40z275UsuoI=; b=YfbTZhQNwgX6fA9xF6a/5gjsdY
	vDHHkrgj6EmtO/CDBL+W2T65/jl+l5FxTphiosKNe3VN5NQuExfVXgglCXZ9qsaOKR82/YsxQDIBc
	WRTUYDe7t3kplF0jYPKD7+arrVd8OYMIi6DieUzjgwFsXSE00fQTtETUYEFZfFk4M784PxX97cxSF
	jBv8a1UBH29VvgysUtJwlf98S+L2eRNfo9Y5F9rp8hSSdBIq44T1tH5uBk/TfxTJla9xB+NnTUHB5
	6sbcqSHmwYaL9fa+0yPxap8wk0MWZPm+iIyK1OuoaE9NFYaLgu9anRDHhL9djDaE000ZuYHbcqbI+
	zrPKPuqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXXSL-00000001bKm-39kj;
	Sun, 29 Nov 2026 05:28:09 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXXSJ-00000001bJy-2BRu
	for kvm-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 05:28:08 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-49412eb1474so6171340f8f.3
        for <kvm-riscv@lists.infradead.org>; Sat, 28 Nov 2026 21:28:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795930085; cv=none;
        d=google.com; s=arc-20260327;
        b=YQYwvvRJt0+pUHViIwz9d1ukixLMpuNzbb/lkU6Bz39Fb4t5WYaVuJIC6xn0W9MqBN
         CT/+rBZn9e3XCxbidzYjxvwL4RJkUwIhTYEsjSBk3TGswOGMETj6DfT1sYd5irjBkMcD
         ccEaAOuNlRAS7v7kRzzvI27mEKYA+TJNvzEgyxf/KiyDi51VyjU/rL1mRt3eU+v63hTP
         JekwAwTMdq1Cw9FPPkNRMD5xCRNSQqQ/OWhDWEA8jSPq/EbmwwtO/8J2gn+G9HmkhdJP
         HqT0wglekBXT+FK5/i/UmpIZuB0DxzgWfkTuRQX1Rn8vC1o4mr8fn55mkGP9eaaxjRlT
         CtHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
        fh=GSlOhJ4D6bpa6TCptOjhUh9Qb2qiL8EZyyPlaTSHo+I=;
        b=XSjtfHYPPtbZatOhweDIcEomN2bOy6Ogir8ilnv17zq+T+4OMRQ99jkoVgIcjruvMf
         2teY9+JN2HDhbk68TAhJLxUkeoGRaKnZLj+r2Ya4z2r6AauioEVegZGG3H9i8g23iZON
         zNleABzlWpiiaxVL1RMUUxu325K6hsg5AaPQTEO15nRMVLUJfcBTH7EpJYLbt7oukyG7
         B4gGp5EN0GdComdI8B1bpbYWh8kyKpDmeS8mINuHX9d9wI3TIp2fsPJD1Usc/gbZrcr7
         FM92T2bsciYnyz7ehP5/m10zVFKrk4sdSHmkEaHa73aQMmUbaB6DOicV6uIzf1iDrT96
         0Zcw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795930085; x=1796534885; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
        b=gJgVFS5DKS81bDlQNBtwvbT7xCnyd2BsbZ7v5nqqKcmz2wlRMJgcejXffXI/FkCQzR
         u6aRxKGI9qbhYscP01vi70TesYcj4DLibP0aRTFept9QfXaNmSIC3ahBPbVNOOGea+8H
         YugdGtOc3QwvoJT/hhu1C0cc84AqCixQMRI9mk3gI8Wa9+wbaC/r9yVu63at4vZwRKWm
         YGRQz+xgvKclgjHrzJf+j4qZKxL/hHWulagRDEL9Wr8YNMsu2fgaRte3kyajnv4a3kAR
         XdEl2SfPGxlmqcvRZPlstO6GWWbIwSwGTMzc6iKQFILy0ZN9xXM1S9IVhk1DY0m5WSsV
         VrBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930085; x=1796534885;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2CE+Szs28RApEkk9/gwwaft2pFwROYv6bYW6bx/52A=;
        b=1A8MZkU/qqFLEDr5T1JXKlwl8SR10z3xUelnASKblApdoGm4i8ZKMur3u7BvBq/PuX
         /4grO1ibl54FDck5NZqsakoVaHHuUkA5jO+tWso+720ua1mkCEXCs+60Vipe2YWP94mC
         LuImjhxwyyipHmffs71L3yazPYGZ59q+Zg8FKD5/gcYkP5JXKJaAdJVYykIA5SR9u3yv
         Siux4FZCpQLBrxgT+3G/sPueqShlUvifr4PFjJCVbzLWCYtzbSxLbSQ6SFDrwCVQDelS
         FCQ7CQ4H4MB9YsPQdWhYxENMmHyLi7i5PxZxwCenuCyA61OfEl9ZjBCTjTtW5nKtZIO4
         YMvw==
X-Forwarded-Encrypted: i=1; AL+hErFHnAUnyNCn6DU0C5xiYffA+xD/94dZzKS7hnsMgIaJdtMA1e7iDw6fH8vgJi8eKMDHFGX4ZJ6PaNM=@lists.infradead.org
X-Gm-Message-State: APuU4Z+jouZEFj5+XMlI+rGlG/Qr1SoPdMsSk1yxU4FzvKBO9oTm/VnC
	2+cHa+OqXxxWBFTnCJ6mF19pJ9uD9KM193zvDJIps7Z9pB9klSrIJS/31KecGyovp1XTNn8nv+W
	2UEWEUrCtcBldufabGOWGsosoScLY216YP/8z1Q8F9Q==
X-Gm-Gg: AZFdTZf9l5OKnGJkUq1oLZuYeqS8R3L9doLxSK3S/Zp0YXfNlQBRKC/tkkgFv+6rqjj
	Olcx+Fuz1/gYSKVMoiaYdsQwHAyeer+4VbLJGrP49dSQtTilwLoxyttJFmhKp9fyi3wRC618YkB
	/ux9Z24ikPa2uHbMLxTOYlb9eGeulmCPaB8odvPpRm/QuzjRlgnYiecJ8IwRdvCO+cpw/YGThFr
	/69tQYQHdgOVoRambl9VT8ikPRUaQkECF+81imLQK1IGkLKKF12q8AgIT5IBxcG159iQJQxeUU0
	E/p4D86stUgyxcIDPLoXeIybct0aNH+kXiCjj/QX9snvy9ocQUz9hJx03rPEtJv3R6RoazgtSAu
	YIccJ09r4dGz1f6PG+cNb/CJR6P1XrFAsOZDRCoTs5LrjZuQe7hG43Kc6ELpr+X1ldiZsJvwsVN
	7OxOW2b+TRyKuBWSVMn+tXN6/j2JUCoMu9yX1fBp0x/FF3RoVVsQ01dpJ7
X-Received: by 2002:a05:6000:2906:b0:4a3:777a:a964 with SMTP id
 ffacd0b85a97d-4aba58de987mr58927214f8f.0.1795930085440; Sat, 28 Nov 2026
 21:28:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <OSQPR01MB63265385597FE472C4209353C2602@OSQPR01MB6326.apcprd01.prod.exchangelabs.com>
In-Reply-To: <OSQPR01MB63265385597FE472C4209353C2602@OSQPR01MB6326.apcprd01.prod.exchangelabs.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 10:57:53 +0530
X-Gm-Features: Aa3M54rW7Q9V6BD_mvxCU9PzCBB7X6o8Y197f4Rn4h1YUuvvQsbebK3q5w-UfD4
Message-ID: <CAAhSdy1XFMQDja52KKYA9VOfQ313PdMSYFBPaxjXwL_rXBT-fA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] RISC-V: KVM: Preserve resident guest Vector state
To: Andy Chiu <tchiu@tenstorrent.com>
Cc: Atish Patra <atish.patra@linux.dev>, Palmer Dabbelt <palmer@dabbelt.com>, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	Paul Walmsley <pjw@kernel.org>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Xiaochun Yu <yxcnew@outlook.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_212807_623537_609C0313 
X-CRM114-Status: GOOD (  23.96  )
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

SGkgQW5keSwKCk9uIFR1ZSwgT2N0IDI3LCAyMDI2IGF0IDY6NTLigK9QTSBzbGFjayB1cCA8eXhj
bmV3QG91dGxvb2suY29tPiB3cm90ZToKPgo+IEZyb206IFhpYW9jaHVuIFl1IDx5eGNuZXdAb3V0
bG9vay5jb20+Cj4KPiBrdm1fYXJjaF92Y3B1X3B1dCgpIHNhdmVzIHRoZSBndWVzdCBWZWN0b3Ig
c3RhdGUgYW5kIHJlc3RvcmVzIHRoZSBob3N0Cj4gcmVnaXN0ZXIgZmlsZS4gQSBsYXRlciB2Q1BV
IGxvYWQgb24gdGhlIHNhbWUgaGFydCBzYXZlcyB0aGUgaG9zdCBhZ2FpbiBhbmQKPiByZXF1ZXN0
cyBhIGZ1bGwgZ3Vlc3QgcmVzdG9yZSwgZXZlbiB3aGVuIG5vIGhvc3QgdXNlciB0b3VjaGVkIHRo
ZSBWZWN0b3IKPiBkYXRhIHJlZ2lzdGVycyBpbiBiZXR3ZWVuLgo+Cj4gVGhpcyBSRkMga2VlcHMg
dGhlIGd1ZXN0IFZlY3RvciByZWdpc3RlciBmaWxlIHJlc2lkZW50IGFjcm9zcyBhIHZDUFUKPiBw
dXQvbG9hZCBwYWlyIHdoZW4gaXQgaXMgc2FmZSB0byBkbyBzby4gQSBtYXRjaGluZyBsb2FkIHJl
c3RvcmVzIG9ubHkgdGhlCj4gY29udHJvbCBDU1JzOyBhbGwgdW5jZXJ0YWluIGNhc2VzIHJldGFp
biB0aGUgZXhpc3RpbmcgZnVsbC1yZXN0b3JlIHBhdGguCj4KPiBUaGUgc2VyaWVzIGlzIGludGVu
dGlvbmFsbHkgY29uc2VydmF0aXZlOgo+Cj4gLSBldmVyeSBkaXJ0eSB2Q1BVIHB1dCBzdGlsbCBz
YXZlcyB0aGUgZ3Vlc3Qgc3RhdGUsIHNvIGd1ZXN0IG1lbW9yeSByZW1haW5zCj4gICBhdXRob3Jp
dGF0aXZlIGZvciBtaWdyYXRpb24gYW5kIHVzZXJzcGFjZSBhY2Nlc3M7Cj4gLSBhIHBlci1oYXJ0
IG93bmVyIHJlY29yZHMgYW4gb3BhcXVlIHZDUFUgaWRlbnRpdHksIGFuIGFsbG9jYXRpb24gY29v
a2llIGFuZCBhCj4gICBzdGF0ZSBnZW5lcmF0aW9uLCB3aXRob3V0IHJldGFpbmluZyBhIGRlcmVm
ZXJlbmNlYWJsZSB2Q1BVIHBvaW50ZXI7Cj4gLSB0YXNrIFZlY3RvciBzYXZlL3Jlc3RvcmUvZGlz
Y2FyZCwga2VybmVsLW1vZGUgVmVjdG9yIHVzZSwgcHJlZW1wdGlibGUga2VybmVsCj4gICBWZWN0
b3IgdGFzayByZXN1bWUgYW5kIENQVSBzdGF0ZSBjaGFuZ2VzIGludmFsaWRhdGUgYSByZXNpZGVu
dCBndWVzdCBiZWZvcmUKPiAgIHRoZSByZWdpc3RlcnMgY2FuIGJlIHJldXNlZDsKPiAtIHJlc2V0
LCBkaXJ0eSBzYXZlcyBhbmQgS1ZNX1NFVF9PTkVfUkVHIGFkdmFuY2UgdGhlIGdlbmVyYXRpb247
Cj4gLSBLVk1fU0VUX09ORV9SRUcgYWR2YW5jZXMgdGhlIGdlbmVyYXRpb24gYmVmb3JlIGNvcHlf
ZnJvbV91c2VyKCksIGJlY2F1c2UgYQo+ICAgcGFydGlhbCBjb3B5IGNhbiBtb2RpZnkgdGhlIGRl
c3RpbmF0aW9uIGFuZCBzdGlsbCByZXR1cm4gRUZBVUxUOwo+IC0gdGhlIG9wdGltaXphdGlvbiBp
cyBndWFyZGVkIGJ5IGEgcmVhZC1vbmx5IG1vZHVsZSBwYXJhbWV0ZXIgYW5kIGRlZmF1bHRzIHRv
Cj4gICBkaXNhYmxlZC4gVGhlIGdlbmVyaWMgaW52YWxpZGF0aW9uIHNpdGVzIGFyZSBndWFyZGVk
IGJ5IGEgc3RhdGljIGtleS4KPgo+IFBhdGNoIDEgZXN0YWJsaXNoZXMgdGhlIGdlbmVyaWMgaW52
YWxpZGF0aW9uIGJvdW5kYXJ5IHdpdGhvdXQgY2hhbmdpbmcgS1ZNCj4gYmVoYXZpb3IuIFBhdGNo
IDIgYWRkcyB0aGUgb3duZXIgdHJhY2tpbmcsIENTUi1vbmx5IHJlc3RvcmUgYW5kIHRyYWNlcG9p
bnRzLgo+IFBhdGNoIDMgYWRkcyBmb2N1c2VkIGxpZmV0aW1lLCBPTkVfUkVHIGFuZCBwYXJ0aWFs
LWZhdWx0IHJlZ3Jlc3Npb24gdGVzdHMuCj4KPiBUaGlzIHNlcmllcyBjdXJyZW50bHkgZGVwZW5k
cyBvbiB0aGUgc2VwYXJhdGVseSBwb3N0ZWQgYnVpbGQgZml4Ogo+Cj4gICBNZXNzYWdlLUlEOiA8
T1NRUFIwMU1CNjMyNkRERTlDMkYzOTBFQTNGMEY0NDRFQzI2NjJAT1NRUFIwMU1CNjMyNi5hcGNw
cmQwMS5wcm9kLmV4Y2hhbmdlbGFicy5jb20+Cj4gICBMaW5rOiBodHRwczovL2xvcmUua2VybmVs
Lm9yZy9hbGwvT1NRUFIwMU1CNjMyNkRERTlDMkYzOTBFQTNGMEY0NDRFQzI2NjJAT1NRUFIwMU1C
NjMyNi5hcGNwcmQwMS5wcm9kLmV4Y2hhbmdlbGFicy5jb20vCj4KPiBaZSBIdWFuZyA8emUuaHVh
bmdAb3NzLnF1YWxjb21tLmNvbT4gaW5kZXBlbmRlbnRseSB0ZXN0ZWQgdGhhdCBwcmVyZXF1aXNp
dGUKPiB3aXRoIEdDQyAxNi4yLjEgYW5kIENsYW5nIDIzLjEuMyBhbmQgc3VwcGxpZWQgYSBUZXN0
ZWQtYnkgdGFnIGluIHRoaXMgcmVwbHk6Cj4KPiAgIExpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwu
b3JnL2FsbC9ETUNCUVNKMEIyMkEuMlREWEFYUEpOUFpMMkBvc3MucXVhbGNvbW0uY29tLwo+Cj4g
VmFsaWRhdGlvbiBvbiBUb3J2YWxkcyBtYXN0ZXIgMjFhN2Y0NGZkMDc2Ogo+Cj4gLSBDT05GSUdf
UklTQ1ZfSVNBX1Y9eSwgQ09ORklHX0tWTT1tOiBmdWxsIEltYWdlICsgbW9kdWxlcyBidWlsZDsK
PiAtIENPTkZJR19SSVNDVl9JU0FfVj1uLCBDT05GSUdfS1ZNPW06IGZ1bGwgSW1hZ2UgKyBtb2R1
bGVzIGJ1aWxkOwo+IC0gbGlmZXRpbWUsIE9ORV9SRUcgYW5kIHBhcnRpYWwtZmF1bHQgdGVzdHMg
cGFzcyB3aXRoIHRoZSBmYXN0IHBhdGggZGlzYWJsZWQKPiAgIGFuZCBlbmFibGVkOwo+IC0gbmVz
dGVkIEtWTS9SVlYgc21va2UgcGFzc2VzIDMvMyB3aXRoIHRoZSBmYXN0IHBhdGggZW5hYmxlZDsK
PiAtIHRoZSBzbW9rZSB0cmFjZSByZWNvcmRlZCA3ODUgb3duZXIgaGl0cywgNzg0IENTUi1vbmx5
IHJlc3RvcmVzIGFuZCBlaWdodAo+ICAgY29uc2VydmF0aXZlIGZ1bGwgZmFsbGJhY2tzLCB3aXRo
IG5vIHRyYWNlLWJ1ZmZlciBvdmVyd3JpdGU7Cj4gLSBubyBlbWVyZ2VuY3ksIGFsZXJ0LCBjcml0
aWNhbCBvciBlcnJvciBtZXNzYWdlcyB3ZXJlIHByZXNlbnQgaW4gZG1lc2cuCj4KPiBEZXZlbG9w
bWVudCBub3RlOiBPcGVuQUkgQ29kZXggd2FzIHVzZWQgaW4gYW4gZXh0ZW5kZWQgaW50ZXJhY3Rp
dmUgc2Vzc2lvbiB0bwo+IGFzc2lzdCB3aXRoIHNvdXJjZSBhbmFseXNpcywgaW1wbGVtZW50YXRp
b24gYW5kIHNlbGZ0ZXN0IGRyYWZ0aW5nLCBleHBlcmltZW50Cj4gb3JjaGVzdHJhdGlvbiwgcGF0
Y2ggcmV2aWV3IGFuZCBjaGFuZ2Vsb2cgcHJlcGFyYXRpb24uIFRoZSBwcm9tcHRzIGZvY3VzZWQg
b24KPiBtb2RlbGluZyBwZXItaGFydCBvd25lcnNoaXAgYXMgYSBjYWNoZS12YWxpZGl0eSBwcm9i
bGVtLCBlbnVtZXJhdGluZyBWZWN0b3IKPiByZWdpc3RlciBpbnZhbGlkYXRpb24gYm91bmRhcmll
cywgcmVwcm9kdWNpbmcgcGFydGlhbCBLVk1fU0VUX09ORV9SRUcgd3JpdGVzCj4gYW5kIHJldmll
d2luZyB0aGUgcmVzdWx0aW5nIHBhdGNoZXMuIFRoZSBidWlsZCBhbmQgcnVudGltZSByZXN1bHRz
IGFib3ZlIHdlcmUKPiBjb2xsZWN0ZWQgZnJvbSB0aGUgc3RhdGVkIHRlc3QgZW52aXJvbm1lbnQg
cmF0aGVyIHRoYW4gaW5mZXJyZWQgYnkgdGhlIG1vZGVsLgo+Cj4gVGhlIG5lc3RlZCBRRU1VIHJl
c3VsdCBkZW1vbnN0cmF0ZXMgZnVuY3Rpb25hbCBiZWhhdmlvciBhbmQgZXZlbnQgY291bnRzIG9u
bHk7Cj4gaXQgaXMgbm90IHByZXNlbnRlZCBhcyBhIHBlcmZvcm1hbmNlIHJlc3VsdC4gSGFyZHdh
cmUgcGVyZm9ybWFuY2UgbWVhc3VyZW1lbnQKPiByZW1haW5zIGZ1dHVyZSB3b3JrLgo+Cj4gRmVl
ZGJhY2sgaXMgZXNwZWNpYWxseSB3ZWxjb21lIG9uIHdoZXRoZXIgdGhlIGdlbmVyaWMgaW52YWxp
ZGF0aW9uIGNhbGxiYWNrIGlzCj4gYW4gYWNjZXB0YWJsZSBSSVNDLVYgVmVjdG9yL0tWTSBib3Vu
ZGFyeSwgd2hldGhlciB0aGUgZGVmYXVsdC1vZmYgbW9kdWxlCj4gcGFyYW1ldGVyIGlzIHVzZWZ1
bCBmb3IgdGhlIGZpcnN0IHZlcnNpb24sIGFuZCB3aGV0aGVyIHRoZSBiZWhhdmlvciBwYXRjaAo+
IHNob3VsZCBiZSBzcGxpdCBmdXJ0aGVyIGFmdGVyIHRoZSBpbnRlcmZhY2UgZGlyZWN0aW9uIGlz
IGFncmVlZC4KPgo+IFhpYW9jaHVuIFl1ICgzKToKPiAgIHJpc2N2OiB2ZWN0b3I6IEFkZCBhIGd1
ZXN0IG93bmVyIGludmFsaWRhdGlvbiBob29rCj4gICBSSVNDLVY6IEtWTTogUHJlc2VydmUgZ3Vl
c3QgVmVjdG9yIHN0YXRlIGFjcm9zcyB2Q1BVIHB1dC9sb2FkCj4gICBLVk06IHJpc2N2OiBzZWxm
dGVzdHM6IEFkZCBWZWN0b3Igb3duZXIgcmVncmVzc2lvbiB0ZXN0cwo+Cj4gIGFyY2gvcmlzY3Yv
aW5jbHVkZS9hc20va3ZtX2hvc3QuaCAgICAgICAgICAgICB8ICAgNCArCj4gIGFyY2gvcmlzY3Yv
aW5jbHVkZS9hc20va3ZtX3ZjcHVfdmVjdG9yLmggICAgICB8ICA1NCArKystCj4gIGFyY2gvcmlz
Y3YvaW5jbHVkZS9hc20vcHJvY2Vzc29yLmggICAgICAgICAgICB8ICAgMSArCj4gIGFyY2gvcmlz
Y3YvaW5jbHVkZS9hc20vdmVjdG9yLmggICAgICAgICAgICAgICB8ICAzMSArKysKPiAgYXJjaC9y
aXNjdi9rZXJuZWwva2VybmVsX21vZGVfdmVjdG9yLmMgICAgICAgIHwgIDM4ICsrKwo+ICBhcmNo
L3Jpc2N2L2t2bS90cmFjZS5oICAgICAgICAgICAgICAgICAgICAgICAgfCAgOTggKysrKysrKwo+
ICBhcmNoL3Jpc2N2L2t2bS92Y3B1LmMgICAgICAgICAgICAgICAgICAgICAgICAgfCAgNTQgKysr
LQo+ICBhcmNoL3Jpc2N2L2t2bS92Y3B1X3ZlY3Rvci5jICAgICAgICAgICAgICAgICAgfCAyNTIg
KysrKysrKysrKysrKysrKystCj4gIHRvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL2t2bS9NYWtlZmls
ZS5rdm0gICAgICB8ICAgMyArCj4gIC4uLi9rdm0vcmlzY3YvdmVjdG9yX293bmVyX2ZhdWx0X3Rl
c3QuYyAgICAgICB8IDE0NyArKysrKysrKysrCj4gIC4uLi9rdm0vcmlzY3YvdmVjdG9yX293bmVy
X2xpZmV0aW1lX3Rlc3QuYyAgICB8IDEyNyArKysrKysrKysKPiAgLi4uL2t2bS9yaXNjdi92ZWN0
b3Jfb3duZXJfb25lcmVnX3Rlc3QuYyAgICAgIHwgMTkxICsrKysrKysrKysrKysKPiAgMTIgZmls
ZXMgY2hhbmdlZCwgOTc2IGluc2VydGlvbnMoKyksIDI0IGRlbGV0aW9ucygtKQo+ICBjcmVhdGUg
bW9kZSAxMDA2NDQgdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMva3ZtL3Jpc2N2L3ZlY3Rvcl9vd25l
cl9mYXVsdF90ZXN0LmMKPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IHRvb2xzL3Rlc3Rpbmcvc2VsZnRl
c3RzL2t2bS9yaXNjdi92ZWN0b3Jfb3duZXJfbGlmZXRpbWVfdGVzdC5jCj4gIGNyZWF0ZSBtb2Rl
IDEwMDY0NCB0b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9rdm0vcmlzY3YvdmVjdG9yX293bmVyX29u
ZXJlZ190ZXN0LmMKPgo+Cj4gYmFzZS1jb21taXQ6IDIxYTdmNDRmZDA3NjVmY2M1MTk0MTMwYjI4
NzY3Nzg2ZWJhMWQxZTcKPiBwcmVyZXF1aXNpdGUtcGF0Y2gtaWQ6IDM3MGYwNDY4ZWNkNDM1NDk1
MGFiMDc1MTYyMDU4ZTRiN2MzMTc2OGIKPiAtLQo+IDIuNDMuMAoKV2UgbmVlZCBtb3JlIHJldmll
d3Mgb24gdGhpcyBvbmUuIENhbiB5b3UgcGxlYXNlIGhhdmUgYSBsb29rIGF0IHRoaXMgc2VyaWVz
ID8KClJlZ2FyZHMsCkFudXAKCi0tIAprdm0tcmlzY3YgbWFpbGluZyBsaXN0Cmt2bS1yaXNjdkBs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8va3ZtLXJpc2N2Cg==

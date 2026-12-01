Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7015A606A681
	for <kvm-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 15:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jady4D3n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Ta3E0tM5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sQczgxNY/rQ4prVl/6Y9pPOaJB+rgaRm3D67YxzAg9c=; b=Jady4D3nAqaliw8d2NHqgqLtBj
	F4LZdAVR4CBpTBS+x+Qnpv7Iv9NpZ96n9J2EUOJsnAKMcG5/mqW2UlRAjXC59xu4z5/WAdsW+4btE
	/QsvYImB5OW4XcolJlrffA7Dlz0UR2SH3QfsYAeoOjyp0fqUdKG1kwBwtmw/s5CaxBWIKJFUer8Xw
	xGm9aXaR1ZSBkwDRTrgNcgi+pApCEaipV4n5XJInQ3xk3iwQ/EEu+sLGRIHEHGe71d5uW3qVTZJvI
	e3n+hO72Cv1f46t+2i/wVA8jaxfIC69mYjpRbxypUdxTB+poEkOGbYuEKr68nD3VCQMAbBA9PQt4s
	g2tDMw+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPmu-00000008YHw-0FFn;
	Tue, 01 Dec 2026 15:29:00 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPmq-00000008YGW-2o9r
	for kvm-riscv@lists.infradead.org;
	Tue, 01 Dec 2026 15:28:58 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-491971ac844so10375420f8f.2
        for <kvm-riscv@lists.infradead.org>; Tue, 01 Dec 2026 07:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138934; cv=none;
        d=google.com; s=arc-20260327;
        b=j4LP9tkPM5IWT9ldX7j5pxA+XyAVWkhKj3Yg6HW2/VJ1JkzCP8oTZbmfpATy8SNELI
         bKdiFGAxgeB3im2C8hHWAu7JIs1WgzrorTP7V51VlpAGFGoqQw1xyy88NI1dj5StdGrh
         CppulKnVSdE3EoW6EYmZeSdiy4gpd/c9Vz9PoUsgoE/FJkMhhVvFG6tmimszxqGZpyLX
         0HMy5M/wIMagnd+9Asa2haiCzHJGq4hfj7jbAOtbmwvW70pAGwkl4NKkkCtjyPltm5iY
         RkxGtduhKBaSaUz77QDJuCEI3KRGVL6F2A/CEZUIZ879xW4VnVdGKOck7Qg05tvw0h7N
         Ic+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
        fh=B0HTqCACkgTgCBi/LG8TFZWOZN00CMpNSRiWPQTaC/I=;
        b=WCaHJL29rIflaVppcZZFjfGEeTau7DM9A3Umv8wn4q3pqcVSP6oBUboYmB5xUUbtZw
         RaIGNSGdDn+G2qBWrCECHIu26nBaS9OdZd+t0QrW86rcldbwUSvEfKHz9CWsXS54pVNI
         Hqv1fhMWcenCn8IIBJEvnHBbvKfbkvWYTgWlTJRy4xTHHIpCNOsb7I2ODuQv43U6YHBn
         0XTJWRnt8xK8lssMwPNmdcbKJJssjAPf6guWz8/XP3BqgkWQU9z3s0s+aWtkD5sDwB21
         s6BnGJUc/cYmj+C62/eprf31MukBi4IDI3pc6LLNY6lqC13KmdnuAvzTOMm4r/AvyHCY
         HkOA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796138934; x=1796743734; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
        b=Ta3E0tM5/L+w4s+QScFzxBVYDFLTLQS1TvJVpMapsxyLaB0oQjEqExYgQZzk9T5kPX
         9nqETMqErwlqaSjXDJ/oHsArhG92eNmWAz4vWaqTCmkvmopMJkVbAo8UDIRt+zwPxCCp
         xbyOybbdegqVG9t6cLV+TqZQ+p0SwQS+uz/x2DmKQw878shWfkHFahFQydhaxYNJ+7sG
         9tJywwN7tqDy85ZQAMsh0JJOSJ2DQOZnChk1UdwEUPPkUH9JLS2r9ELgarN2JI/BEk+Q
         /KdgGa4Wrj8GRDn/SNvAzaCBNrd2QljifOtiOXeWjfmRaR6+cyW3fxuW4ngp2oG9r5z0
         /B+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138934; x=1796743734;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
        b=BBiEg3qc/pkFwmuFRM7gjiTNBZEv2VAZuVRkcjQFU0rnBbvorVFUYmzaQ1uqTfBRxT
         9ZMBUyc3VVM1uSyqGqbJkCHptkkvuL96426fGtxO3tDNsWqLfh2BQkrZZ72ei5FR2dRf
         8GT4gZmhz5zSHjdQVTaj61YtVjGieOLETjxX64iDWJgkQRZxp0tRJMIcQ2I/DXXe6t3T
         znrcyKjlFoyOQG5RFp+Zb9UP9l9+K7JAiOUrdzkFFeh6hj9MD8MpochZlDZVF/q7iCrh
         59x0yo+9/jIvVy8pEFlgzS6gqBTBeOToZP937OAUs1N7vdbEjQR5mtvn2QvPODK2j3lW
         Byzw==
X-Forwarded-Encrypted: i=1; AL+hErGpNAl5fKQ/FNha6/XFnP1hKfw5ieiwSq0O3bGV6+UOC9rwQVsUZXfqI9r18S83ewefyzuft1GRBGg=@lists.infradead.org
X-Gm-Message-State: APuU4Z8brppH6li9DXr1QqBpeYeMT95EF95WwF09f8Nl2iSjv5ttnL+2
	eRAf0Z89zzzQSzxRKwRUkBpFA7MFT/jZ3w+pPUYuCQ/qULN/86fgIOYnrdT5t0FufrCVz22hdi2
	gmPst6IJ0Z4Q0KSowu+ep02l7XSPgHEroBQ1l9zb7mA==
X-Gm-Gg: AZFdTZfuPo1OVj+ZcDhK0MAKnHb/9UyU3QOSqvUfekxiL3DEOUq6battvYrf6C/xDkQ
	UGAyoS9N7zCqVQUVQcsQgngv4/eM+YH1MKEptE5clJe98kIuEJf2yNevjV7YJmLIDs9hew0lTC7
	jBM0iFzHGcnn6WnsQLF4fP5zRg72LOvUlrTS6KZWr76AeS+b7+c/5JjFRygrOt0LD2O8dsU75he
	6ewWNzKeD/h+Ipc8t0RXw4yymA8TlRd8IwQVy6frFyjZXClA9zLb54P6yNyzz2L/CQd6RQQuaeH
	t6WC1CVNy2hKIEiSpxhy+O24L3m1UeXaqOViPPQsuxzAH7EBycTEsyWvMKYkwKa30yJEjXMHj5t
	wUXL/UokRMBxDHVuRReEPRpZ6W266mFo3YkfBza13zxTkpyL9s9e62SNLZGpAEby5phkl1ljbZE
	smYt2/JmylVDeoZvOegnm88dzyg7KTmzPFLgQzITabF6ovxvI0FpVtjyc=
X-Received: by 2002:a05:6000:4b15:b0:4bc:ae6f:3b64 with SMTP id
 ffacd0b85a97d-4bcae6f3c91mr30948534f8f.13.1796138934058; Tue, 01 Dec 2026
 07:28:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130143609.269283-1-tanchi25@mails.ucas.ac.cn>
In-Reply-To: <20261130143609.269283-1-tanchi25@mails.ucas.ac.cn>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 1 Dec 2026 20:58:42 +0530
X-Gm-Features: Aa3M54oRqz7lTT9KTIjfc3-ifEG_InMJwvnD6k34IeNWLAYRof6KJXaEONdaBbg
Message-ID: <CAAhSdy1kUxK2_LQYN1pDj6QnnsnL=2BKGRuzroMCKOBp=MG2pQ@mail.gmail.com>
Subject: Re: [PATCH v3] RISC-V: KVM: Account G-stage page table memory
To: Tan Chi <tanchi25@mails.ucas.ac.cn>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, tj@kernel.org, hannes@cmpxchg.org, 
	mkoutny@suse.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, yosry@kernel.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	cgroups@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, lkp@intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_072856_739121_BE072AFB 
X-CRM114-Status: GOOD (  26.09  )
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

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgODowNuKAr1BNIFRhbiBDaGkgPHRhbmNoaTI1QG1haWxz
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
LWJ5OiBUYW4gQ2hpIDx0YW5jaGkyNUBtYWlscy51Y2FzLmFjLmNuPgoKTEdUTS4KClJldmlld2Vk
LWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKUXVldWVkIHRoaXMgcGF0Y2gg
Zm9yIExpbnV4LTcuNQoKVGhhbmtzLApBbnVwCgo+IC0tLQo+IENoYW5nZXMgaW4gdjM6Cj4gLSBS
ZWJhc2Ugb24gcmlzY3Zfa3ZtX3F1ZXVlLgo+IC0gTW92ZSBwYWdlIHRhYmxlIHVuYWNjb3VudGlu
ZyB0byB0aGUgUkNVIGNhbGxiYWNrcyB0byBtYXRjaAo+ICAgdGhlIGRlZmVycmVkIGZyZWVpbmcg
b2YgRy1zdGFnZSBwYWdlIHRhYmxlcy4KPgo+IENoYW5nZXMgaW4gdjI6Cj4gLSBVc2UgdGhlIGFs
bG9jYXRpb24gb3JkZXIgdG8gY2FsY3VsYXRlIHRoZSBudW1iZXIgb2Ygcm9vdCBwYWdlCj4gICB0
YWJsZSBwYWdlcywgZml4aW5nIGEgQ2xhbmcgd2FybmluZyByZXBvcnRlZCBieSB0aGUga2VybmVs
IHRlc3QKPiAgIHJvYm90Lgo+ICAgaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvb2Uta2J1aWxkLWFs
bC8yMDI2MTEyNjAxNTM0MC5zN2J6QnRFQi1sa3BAaW50ZWwuY29tLwo+Cj4gIERvY3VtZW50YXRp
b24vYWRtaW4tZ3VpZGUvY2dyb3VwLXYyLnJzdCB8IDQgKystLQo+ICBEb2N1bWVudGF0aW9uL2Zp
bGVzeXN0ZW1zL3Byb2MucnN0ICAgICAgfCAyICstCj4gIGFyY2gvcmlzY3Yva3ZtL2dzdGFnZS5j
ICAgICAgICAgICAgICAgICB8IDcgKysrKysrLQo+ICBhcmNoL3Jpc2N2L2t2bS9tbXUuYyAgICAg
ICAgICAgICAgICAgICAgfCA5ICsrKysrKy0tLQo+ICA0IGZpbGVzIGNoYW5nZWQsIDE1IGluc2Vy
dGlvbnMoKyksIDcgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9h
ZG1pbi1ndWlkZS9jZ3JvdXAtdjIucnN0IGIvRG9jdW1lbnRhdGlvbi9hZG1pbi1ndWlkZS9jZ3Jv
dXAtdjIucnN0Cj4gaW5kZXggOWUzYzY3YjAyYWUyLi5jNzlkNjQzMmVjYzMgMTAwNjQ0Cj4gLS0t
IGEvRG9jdW1lbnRhdGlvbi9hZG1pbi1ndWlkZS9jZ3JvdXAtdjIucnN0Cj4gKysrIGIvRG9jdW1l
bnRhdGlvbi9hZG1pbi1ndWlkZS9jZ3JvdXAtdjIucnN0Cj4gQEAgLTE1OTEsOCArMTU5MSw4IEBA
IFRoZSBmb2xsb3dpbmcgbmVzdGVkIGtleXMgYXJlIGRlZmluZWQuCj4KPiAgICAgICAgICAgc2Vj
X3BhZ2V0YWJsZXMKPiAgICAgICAgICAgICAgICAgQW1vdW50IG9mIG1lbW9yeSBhbGxvY2F0ZWQg
Zm9yIHNlY29uZGFyeSBwYWdlIHRhYmxlcywKPiAtICAgICAgICAgICAgICAgdGhpcyBjdXJyZW50
bHkgaW5jbHVkZXMgS1ZNIG1tdSBhbGxvY2F0aW9ucyBvbiB4ODYKPiAtICAgICAgICAgICAgICAg
YW5kIGFybTY0IGFuZCBJT01NVSBwYWdlIHRhYmxlcy4KPiArICAgICAgICAgICAgICAgdGhpcyBj
dXJyZW50bHkgaW5jbHVkZXMgS1ZNIG1tdSBhbGxvY2F0aW9ucyBvbiB4ODYsCj4gKyAgICAgICAg
ICAgICAgIGFybTY0IGFuZCByaXNjdiBhbmQgSU9NTVUgcGFnZSB0YWJsZXMuCj4KPiAgICAgICAg
ICAgcGVyY3B1IChucG4pCj4gICAgICAgICAgICAgICAgIEFtb3VudCBvZiBtZW1vcnkgdXNlZCBm
b3Igc3RvcmluZyBwZXItY3B1IGtlcm5lbAo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2Zp
bGVzeXN0ZW1zL3Byb2MucnN0IGIvRG9jdW1lbnRhdGlvbi9maWxlc3lzdGVtcy9wcm9jLnJzdAo+
IGluZGV4IGZhN2E0NjhlOGVkZi4uY2QxYTc0ZGEyODdjIDEwMDY0NAo+IC0tLSBhL0RvY3VtZW50
YXRpb24vZmlsZXN5c3RlbXMvcHJvYy5yc3QKPiArKysgYi9Eb2N1bWVudGF0aW9uL2ZpbGVzeXN0
ZW1zL3Byb2MucnN0Cj4gQEAgLTEyMDgsNyArMTIwOCw3IEBAIFBhZ2VUYWJsZXMKPiAgICAgICAg
ICAgICAgICBNZW1vcnkgY29uc3VtZWQgYnkgdXNlcnNwYWNlIHBhZ2UgdGFibGVzCj4gIFNlY1Bh
Z2VUYWJsZXMKPiAgICAgICAgICAgICAgICBNZW1vcnkgY29uc3VtZWQgYnkgc2Vjb25kYXJ5IHBh
Z2UgdGFibGVzLCB0aGlzIGN1cnJlbnRseSBpbmNsdWRlcwo+IC0gICAgICAgICAgICAgIEtWTSBt
bXUgYW5kIElPTU1VIGFsbG9jYXRpb25zIG9uIHg4NiBhbmQgYXJtNjQuCj4gKyAgICAgICAgICAg
ICAgS1ZNIG1tdSBhbmQgSU9NTVUgYWxsb2NhdGlvbnMgb24geDg2LCBhcm02NCBhbmQgcmlzY3Yu
Cj4gIE5GU19VbnN0YWJsZQo+ICAgICAgICAgICAgICAgIEFsd2F5cyB6ZXJvLiBQcmV2aW91c2x5
IGNvdW50ZWQgcGFnZXMgd2hpY2ggaGFkIGJlZW4gd3JpdHRlbiB0bwo+ICAgICAgICAgICAgICAg
IHRoZSBzZXJ2ZXIsIGJ1dCBoYXMgbm90IGJlZW4gY29tbWl0dGVkIHRvIHN0YWJsZSBzdG9yYWdl
Lgo+IGRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2t2bS9nc3RhZ2UuYyBiL2FyY2gvcmlzY3Yva3Zt
L2dzdGFnZS5jCj4gaW5kZXggNjZlMjViNmI0NzQzLi4yNDFmNGMxOWNhMTggMTAwNjQ0Cj4gLS0t
IGEvYXJjaC9yaXNjdi9rdm0vZ3N0YWdlLmMKPiArKysgYi9hcmNoL3Jpc2N2L2t2bS9nc3RhZ2Uu
Ywo+IEBAIC0yNCw3ICsyNCwxMCBAQCB1bnNpZ25lZCBsb25nIGt2bV9yaXNjdl9nc3RhZ2VfbWF4
X3BnZF9sZXZlbHMgX19yb19hZnRlcl9pbml0ID0gMjsKPgo+ICBzdGF0aWMgdm9pZCBnc3RhZ2Vf
ZnJlZV9wYWdlX3RhYmxlX3JjdShzdHJ1Y3QgcmN1X2hlYWQgKmhlYWQpCj4gIHsKPiAtICAgICAg
IHB1dF9wYWdlKGNvbnRhaW5lcl9vZihoZWFkLCBzdHJ1Y3QgcGFnZSwgcmN1X2hlYWQpKTsKPiAr
ICAgICAgIHN0cnVjdCBwYWdlICpwYWdlID0gY29udGFpbmVyX29mKGhlYWQsIHN0cnVjdCBwYWdl
LCByY3VfaGVhZCk7Cj4gKwo+ICsgICAgICAga3ZtX2FjY291bnRfcGd0YWJsZV9wYWdlcyhwYWdl
X3RvX3ZpcnQocGFnZSksIC0xKTsKPiArICAgICAgIHB1dF9wYWdlKHBhZ2UpOwo+ICB9Cj4KPiAg
LyoKPiBAQCAtMTgyLDYgKzE4NSw3IEBAIGludCBrdm1fcmlzY3ZfZ3N0YWdlX3NldF9wdGUoc3Ry
dWN0IGt2bV9nc3RhZ2UgKmdzdGFnZSwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IHJldHVybiAtRU5PTUVNOwo+ICAgICAgICAgICAgICAgICAgICAgICAgIHNldF9wdGUocHRlcCwg
cGZuX3B0ZShQRk5fRE9XTihfX3BhKG5leHRfcHRlcCkpLAo+ICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBfX3BncHJvdChfUEFHRV9UQUJMRSkpKTsKPiArICAg
ICAgICAgICAgICAgICAgICAgICBrdm1fYWNjb3VudF9wZ3RhYmxlX3BhZ2VzKG5leHRfcHRlcCwg
MSk7Cj4gICAgICAgICAgICAgICAgIH0gZWxzZSB7Cj4gICAgICAgICAgICAgICAgICAgICAgICAg
bmV4dF9wdGVwID0gKHB0ZV90ICopZ3N0YWdlX3B0ZV9wYWdlX3ZhZGRyKHB0ZSk7Cj4gICAgICAg
ICAgICAgICAgIH0KPiBAQCAtMzc5LDYgKzM4Myw3IEBAIGJvb2wga3ZtX3Jpc2N2X2dzdGFnZV9z
cGxpdF9odWdlKHN0cnVjdCBrdm1fZ3N0YWdlICpnc3RhZ2UsCj4KPiAgICAgICAgICAgICAgICAg
c2V0X3B0ZShwdGVwLCBwZm5fcHRlKFBGTl9ET1dOKF9fcGEobmV4dF9wdGVwKSksCj4gICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBfX3BncHJvdChfUEFHRV9UQUJMRSkpKTsKPiArICAg
ICAgICAgICAgICAga3ZtX2FjY291bnRfcGd0YWJsZV9wYWdlcyhuZXh0X3B0ZXAsIDEpOwo+Cj4g
ICAgICAgICAgICAgICAgIGlmIChmbHVzaCkKPiAgICAgICAgICAgICAgICAgICAgICAgICBnc3Rh
Z2VfdGxiX2ZsdXNoKGdzdGFnZSwgY3VycmVudF9sZXZlbCwgYWRkcik7Cj4gZGlmZiAtLWdpdCBh
L2FyY2gvcmlzY3Yva3ZtL21tdS5jIGIvYXJjaC9yaXNjdi9rdm0vbW11LmMKPiBpbmRleCBkZWUz
NmRjNzdjOGIuLmU5MmQ1NjRmOWM3NyAxMDA2NDQKPiAtLS0gYS9hcmNoL3Jpc2N2L2t2bS9tbXUu
Ywo+ICsrKyBiL2FyY2gvcmlzY3Yva3ZtL21tdS5jCj4gQEAgLTgwMiwxNyArODAyLDE4IEBAIGxv
bmcga3ZtX2FyY2hfdmNwdV9wcmVfZmF1bHRfbWVtb3J5KHN0cnVjdCBrdm1fdmNwdSAqdmNwdSwK
PiAgaW50IGt2bV9yaXNjdl9tbXVfYWxsb2NfcGdkKHN0cnVjdCBrdm0gKmt2bSkKPiAgewo+ICAg
ICAgICAgc3RydWN0IHBhZ2UgKnBnZF9wYWdlOwo+ICsgICAgICAgaW50IG9yZGVyID0gZ2V0X29y
ZGVyKGt2bV9yaXNjdl9nc3RhZ2VfcGdkX3NpemUpOwo+Cj4gICAgICAgICBpZiAoa3ZtLT5hcmNo
LnBnZCAhPSBOVUxMKSB7Cj4gICAgICAgICAgICAgICAgIGt2bV9lcnIoImt2bV9hcmNoIGFscmVh
ZHkgaW5pdGlhbGl6ZWQ/XG4iKTsKPiAgICAgICAgICAgICAgICAgcmV0dXJuIC1FSU5WQUw7Cj4g
ICAgICAgICB9Cj4KPiAtICAgICAgIHBnZF9wYWdlID0gYWxsb2NfcGFnZXMoR0ZQX0tFUk5FTF9B
Q0NPVU5UIHwgX19HRlBfWkVSTywKPiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZ2V0
X29yZGVyKGt2bV9yaXNjdl9nc3RhZ2VfcGdkX3NpemUpKTsKPiArICAgICAgIHBnZF9wYWdlID0g
YWxsb2NfcGFnZXMoR0ZQX0tFUk5FTF9BQ0NPVU5UIHwgX19HRlBfWkVSTywgb3JkZXIpOwo+ICAg
ICAgICAgaWYgKCFwZ2RfcGFnZSkKPiAgICAgICAgICAgICAgICAgcmV0dXJuIC1FTk9NRU07Cj4g
ICAgICAgICBrdm0tPmFyY2gucGdkID0gcGFnZV90b192aXJ0KHBnZF9wYWdlKTsKPiArICAgICAg
IGt2bV9hY2NvdW50X3BndGFibGVfcGFnZXMoa3ZtLT5hcmNoLnBnZCwgMSA8PCBvcmRlcik7Cj4g
ICAgICAgICBrdm0tPmFyY2gucGdkX3BoeXMgPSBwYWdlX3RvX3BoeXMocGdkX3BhZ2UpOwo+ICAg
ICAgICAga3ZtLT5hcmNoLnBnZF9sZXZlbHMgPSBrdm1fcmlzY3ZfZ3N0YWdlX21heF9wZ2RfbGV2
ZWxzOwo+ICAgICAgICAga3ZtLT5hcmNoLnBnZF9zcGxpdF9wYWdlX2NhY2hlLmdmcF96ZXJvID0g
X19HRlBfWkVSTzsKPiBAQCAtODIzLDggKzgyNCwxMCBAQCBpbnQga3ZtX3Jpc2N2X21tdV9hbGxv
Y19wZ2Qoc3RydWN0IGt2bSAqa3ZtKQo+ICBzdGF0aWMgdm9pZCBrdm1fcmlzY3ZfbW11X2ZyZWVf
cGdkX3JjdShzdHJ1Y3QgcmN1X2hlYWQgKmhlYWQpCj4gIHsKPiAgICAgICAgIHN0cnVjdCBwYWdl
ICpwYWdlID0gY29udGFpbmVyX29mKGhlYWQsIHN0cnVjdCBwYWdlLCByY3VfaGVhZCk7Cj4gKyAg
ICAgICBpbnQgb3JkZXIgPSBnZXRfb3JkZXIoa3ZtX3Jpc2N2X2dzdGFnZV9wZ2Rfc2l6ZSk7Cj4K
PiAtICAgICAgIF9fZnJlZV9wYWdlcyhwYWdlLCBnZXRfb3JkZXIoa3ZtX3Jpc2N2X2dzdGFnZV9w
Z2Rfc2l6ZSkpOwo+ICsgICAgICAga3ZtX2FjY291bnRfcGd0YWJsZV9wYWdlcyhwYWdlX3RvX3Zp
cnQocGFnZSksIC0oMSA8PCBvcmRlcikpOwo+ICsgICAgICAgX19mcmVlX3BhZ2VzKHBhZ2UsIG9y
ZGVyKTsKPiAgfQo+Cj4gIHZvaWQga3ZtX3Jpc2N2X21tdV9mcmVlX3BnZChzdHJ1Y3Qga3ZtICpr
dm0pCj4KPiBiYXNlLWNvbW1pdDogYmQ2ODk1Njk5N2RkZGNjM2IxYTdkZDJmYWRhZGY1ODQ1Mjkw
MjdhMQo+IC0tCj4gMi41My4wCj4KCi0tIAprdm0tcmlzY3YgbWFpbGluZyBsaXN0Cmt2bS1yaXNj
dkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8va3ZtLXJpc2N2Cg==

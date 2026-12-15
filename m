Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372BC606A33C
	for <kvm-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 16:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eqPWwQ0j;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q5Wky8nf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=elNCkhP9wI+mLdLuCwLGDt/PzNFopB8O628Aw/wXVmY=; b=eqPWwQ0jeYQeA4ptHz/0F3fVpO
	ay5gZiysyGa7PTKvRuAyXjYbsXeHOgMLke88msgFQNkTw/5LV7cZDIFhze85q5TWe8SU4dH8K+GHB
	/bLDORqhmn6jcC6MgAoySxlTU9sviEqGR1LAQqasOHWsDRjg1fLWHtaYID4MdJDuLRL36UUdyz1yA
	pzw03pK+1ElbC+7k6Q9385B3fCN5CRksyCQFOzrAg9c5djBaNzcg2Ly7KqbKJmpJHwYbLIzbD+wOP
	SPXnWApfEQ7q8lFNYkYhUaeem03XBMJRA+RRdQ6iTzYRRjvSdNxMN2Vbe4Xi9ys+ornTKEUIBZXVR
	b3llfBcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUyD-0000000B716-3wEI;
	Tue, 15 Dec 2026 16:01:41 +0000
Received: from out-243.mta1.migadu.com ([2001:41d0:203:375::f3] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUy5-0000000B6tn-1wrW
	for kvm-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 16:01:39 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=taQltksK3d+jieFedKKkmpLm9V8ee/gMnbFcEL83BeM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797350490; v=1; x=1797955290;
 b=q5Wky8nfAOofi1C99AJvCeNTZAqZ4UAseFkNQmmnBptSBX8mR6Xu4oQ52J/j9E4TNKQSMhlu
 ng4HJIoaCF1nulms4WzSxALtUr2filEsnFYkPYTmOVid7MARTVz/8W+Fu92TEe5uK9YhSGO5/Z1
 NM30pWQmDiPkGBweC+AsIq/k=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id e65bee16e50d16e7;
	Tue, 15 Dec 2026 16:01:30 +0000
X-Mizu-Trace-ID: e65bee16e50d16e7
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH 3/9] riscv: sbi-sse: Test multi-attribute write error ordering and atomicity
Date: Tue, 15 Dec 2026 17:01:09 +0100
Message-ID: <20261215160117.254207-4-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215160117.254207-1-clement.leger@linux.dev>
References: <20261215160117.254207-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080133_734795_A13D3A44 
X-CRM114-Status: UNSURE (   9.17  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QSBzaW5nbGUgc2JpX3NzZV93cml0ZV9hdHRycygpIGNhbGwgY292ZXJpbmcgc2V2ZXJhbCBhdHRy
aWJ1dGVzIG11c3QKcmV0dXJuIHRoZSBlcnJvciBvZiB0aGUgZmlyc3QgZmFpbGluZyBhdHRyaWJ1
dGUgaW4gYXR0cmlidXRlIElEIG9yZGVyLAphbmQgbm8gYXR0cmlidXRlIG11c3QgYmUgYXBwbGll
ZCB3aGVuIGFueSBvZiB0aGVtIGZhaWxzLgoKV3JpdGUgUFJJT1JJVFkgKGludmFsaWQgdmFsdWUg
b24gUlY2NCksIENPTkZJRyAodmFsaWQpIGFuZApQUkVGRVJSRURfSEFSVCAocmVhZC1vbmx5IGZv
ciBsb2NhbCBldmVudHMpIGluIG9uZSBjYWxsIGZvciBhIGxvY2FsCmV2ZW50IGFuZCB2ZXJpZnkg
dGhhdCBTQklfRVJSX0lOVkFMSURfUEFSQU0gaXMgcmV0dXJuZWQgYW5kIHRoYXQgdGhlCnByaW9y
aXR5IGF0dHJpYnV0ZSB3YXMgbGVmdCB1bmNoYW5nZWQuCgpTaWduZWQtb2ZmLWJ5OiBDbMOpbWVu
dCBMw6lnZXIgPGNsZW1lbnQubGVnZXJAbGludXguZGV2PgotLS0KIHJpc2N2L3NiaS1zc2UuYyB8
IDE5ICsrKysrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxOSBpbnNlcnRpb25zKCsp
CgpkaWZmIC0tZ2l0IGEvcmlzY3Yvc2JpLXNzZS5jIGIvcmlzY3Yvc2JpLXNzZS5jCmluZGV4IDcw
NzJlNjZlLi5iOGVjMTAzOCAxMDA2NDQKLS0tIGEvcmlzY3Yvc2JpLXNzZS5jCisrKyBiL3Jpc2N2
L3NiaS1zc2UuYwpAQCAtMjY2LDYgKzI2NiwyNSBAQCBzdGF0aWMgdm9pZCBzc2VfdGVzdF9hdHRy
cyh1aW50MzJfdCBldmVudF9pZCkKIAl2YWx1ZSA9IEJJVCgzMik7CiAJcmV0ID0gc2JpX3NzZV93
cml0ZV9hdHRycyhldmVudF9pZCwgU0JJX1NTRV9BVFRSX1BSSU9SSVRZLCAxLCAmdmFsdWUpOwog
CXNiaXJldF9yZXBvcnRfZXJyb3IoJnJldCwgU0JJX0VSUl9JTlZBTElEX1BBUkFNLCAiV3JpdGUg
aW52YWxpZCBwcmlvID4gMHhGRkZGRkZGRiBlcnJvciIpOworCisJaWYgKCFzYmlfc3NlX2V2ZW50
X2lzX2dsb2JhbChldmVudF9pZCkpIHsKKwkJLyogTXVsdGktYXR0ciB3cml0ZSBvZiBQUklPUklU
WSAoaW52YWxpZCksIENPTkZJRyBhbmQgUFJFRkVSUkVEX0hBUlQgKHZhbGlkKSAqLworCQl1bnNp
Z25lZCBsb25nIHdyaXRlX3ZhbHVlc1szXSA9IHsgQklUKDMyKSwgMCwgMCB9OworCQl1bnNpZ25l
ZCBsb25nIHNhdmVkX3ZhbHVlc1szXTsKKworCQlyZXQgPSBzYmlfc3NlX3JlYWRfYXR0cnMoZXZl
bnRfaWQsIFNCSV9TU0VfQVRUUl9QUklPUklUWSwgMywgc2F2ZWRfdmFsdWVzKTsKKwkJaWYgKHNi
aXJldF9yZXBvcnRfZXJyb3IoJnJldCwgU0JJX1NVQ0NFU1MsICJyZWFkIGF0dHJzIGJlZm9yZSBt
dWx0aS1hdHRyIHdyaXRlIikpIHsKKwkJCXJldCA9IHNiaV9zc2Vfd3JpdGVfYXR0cnMoZXZlbnRf
aWQsIFNCSV9TU0VfQVRUUl9QUklPUklUWSwgMywgd3JpdGVfdmFsdWVzKTsKKwkJCXNiaXJldF9y
ZXBvcnRfZXJyb3IoJnJldCwgU0JJX0VSUl9JTlZBTElEX1BBUkFNLAorCQkJCQkgICAgIm11bHRp
LWF0dHIgd3JpdGUgcmV0dXJucyBmaXJzdCBlcnJvciBieSBhdHRyIGlkIG9yZGVyIik7CisKKwkJ
CXJldCA9IHNiaV9zc2VfcmVhZF9hdHRycyhldmVudF9pZCwgU0JJX1NTRV9BVFRSX1BSSU9SSVRZ
LCAzLCB2YWx1ZXMpOworCQkJaWYgKHNiaXJldF9yZXBvcnRfZXJyb3IoJnJldCwgU0JJX1NVQ0NF
U1MsCisJCQkJCQkicmVhZCBhdHRycyBhZnRlciBmYWlsZWQgbXVsdGktYXR0ciB3cml0ZSIpKQor
CQkJCXJlcG9ydChtZW1jbXAodmFsdWVzLCBzYXZlZF92YWx1ZXMsIHNpemVvZihzYXZlZF92YWx1
ZXMpKSA9PSAwLAorCQkJCSAgICAgICAiZmFpbGVkIG11bHRpLWF0dHIgd3JpdGUgZGlkIG5vdCBh
cHBseSBhbnkgYXR0cmlidXRlIik7CisJCX0KKwl9CiAjZW5kaWYKIAogCXZhbHVlID0gflNCSV9T
U0VfQVRUUl9DT05GSUdfT05FU0hPVDsKLS0gCjIuNTUuMAoKCi0tIAprdm0tcmlzY3YgbWFpbGlu
ZyBsaXN0Cmt2bS1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8va3ZtLXJpc2N2Cg==

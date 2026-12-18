Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA32606A689
	for <kvm-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 15:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DUUz4MLM;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BVY4K4iZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hrfsZlfxG+YdtH17BpEhSnd8yOzxsOeHbhuYkxYP3Yw=; b=DUUz4MLMKWeA23nDDNdpRzCfIh
	mfYHhF6WIDcslwrpk6rSYdU4n1y0a1Ua0P+DhN20rMC/FQnu/UV/55wCoTOrzaSTsAsKGM+IZ5Tr9
	To5IEHqrTKSxYamDSptme/71WpegxdTkSu21iz0egNdvc/PUlrtr8MSOmFJ4kOyrfMm1dH0MYH9Qn
	q0rl7gWDOcSv5i5jvxqIBxN86CPnvWXZmmxn4YfxwImFrKZ/1SROeEyaJANoaHCdOIfoMWhK/CItJ
	LxXVl4Kq7HF1IRdEBPgdlM65Okb7m7pGp38AZflWRMKAiQlpSdOLtGNlgHoH163i+Qhb60defW4gl
	4F4C8jmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpX-00000002tyg-1Vnm;
	Fri, 18 Dec 2026 15:25:11 +0000
Received: from out-66.mta0.migadu.com ([2001:41d0:1004:224b::42] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpU-00000002tvz-49Xb
	for kvm-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 15:25:10 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=D3ct34B/N7v8dy2XmvAvbW/NG3wNBdvWBAtrzFFg09A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607507; v=1; x=1798212307;
 b=BVY4K4iZVE2V1Bi14pGUbez0Yb8DPyl6kAXUWkUzefGEc8G/1ozL6PxgP9mNVBQwy2HbZbZe
 OAEwHuV0xkaDwS1XACz96PVuGz3gO8I7hb13e2CyZ6bOJTiW1+ggyh9LakZV/E1Xo9VaxxsdhMZ
 XqGCsSxCCKcalx3Z3RkuF5S8=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 37bac459368fe629;
	Fri, 18 Dec 2026 15:25:06 +0000
X-Mizu-Trace-ID: 37bac459368fe629
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 5/9] riscv: sbi-sse: Test complete no-op when event is enabled but not running
Date: Fri, 18 Dec 2026 16:24:41 +0100
Message-ID: <20261218152445.465486-6-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218152445.465486-1-clement.leger@linux.dev>
References: <20261218152445.465486-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_072509_170860_8950DE2A 
X-CRM114-Status: UNSURE (   9.35  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QWRkIHRoZSBtaXNzaW5nIHNiaV9zc2VfY29tcGxldGUoKSBlY2FsbCB3cmFwcGVyIGFuZCB2ZXJp
ZnkgaW4Kc3NlX3Rlc3RfaW5qZWN0X3NpbXBsZSgpLCB3aGVyZSB0aGUgZXZlbnQgaXMgYWxyZWFk
eSBlbmFibGVkLCB0aGF0CnNiaV9zc2VfY29tcGxldGUoKSBzdWNjZWVkcyBhcyBhIG5vLW9wIGFu
ZCBsZWF2ZXMgdGhlIGV2ZW50IGluCkVOQUJMRUQgc3RhdGUuCgpTaWduZWQtb2ZmLWJ5OiBDbMOp
bWVudCBMw6lnZXIgPGNsZW1lbnQubGVnZXJAbGludXguZGV2PgotLS0KIGxpYi9yaXNjdi9hc20v
c2JpLmggfCAxICsKIGxpYi9yaXNjdi9zYmkuYyAgICAgfCA1ICsrKysrCiByaXNjdi9zYmktc3Nl
LmMgICAgIHwgNiArKysrKysKIDMgZmlsZXMgY2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygrKQoKZGlm
ZiAtLWdpdCBhL2xpYi9yaXNjdi9hc20vc2JpLmggYi9saWIvcmlzY3YvYXNtL3NiaS5oCmluZGV4
IDI4OWE2YTI0Li5iNDFjMGNhYiAxMDA2NDQKLS0tIGEvbGliL3Jpc2N2L2FzbS9zYmkuaAorKysg
Yi9saWIvcmlzY3YvYXNtL3NiaS5oCkBAIC0yOTksNiArMjk5LDcgQEAgc3RydWN0IHNiaXJldCBz
Ymlfc3NlX3JlZ2lzdGVyKHVuc2lnbmVkIGxvbmcgZXZlbnRfaWQsIHN0cnVjdCBzYmlfc3NlX2hh
bmRsZXJfYXIKIHN0cnVjdCBzYmlyZXQgc2JpX3NzZV91bnJlZ2lzdGVyKHVuc2lnbmVkIGxvbmcg
ZXZlbnRfaWQpOwogc3RydWN0IHNiaXJldCBzYmlfc3NlX2VuYWJsZSh1bnNpZ25lZCBsb25nIGV2
ZW50X2lkKTsKIHN0cnVjdCBzYmlyZXQgc2JpX3NzZV9kaXNhYmxlKHVuc2lnbmVkIGxvbmcgZXZl
bnRfaWQpOworc3RydWN0IHNiaXJldCBzYmlfc3NlX2NvbXBsZXRlKHZvaWQpOwogc3RydWN0IHNi
aXJldCBzYmlfc3NlX2hhcnRfbWFzayh2b2lkKTsKIHN0cnVjdCBzYmlyZXQgc2JpX3NzZV9oYXJ0
X3VubWFzayh2b2lkKTsKIHN0cnVjdCBzYmlyZXQgc2JpX3NzZV9pbmplY3QodW5zaWduZWQgbG9u
ZyBldmVudF9pZCwgdW5zaWduZWQgbG9uZyBoYXJ0X2lkKTsKZGlmZiAtLWdpdCBhL2xpYi9yaXNj
di9zYmkuYyBiL2xpYi9yaXNjdi9zYmkuYwppbmRleCAzOWY2MTM4Zi4uZmQwNTZmY2EgMTAwNjQ0
Ci0tLSBhL2xpYi9yaXNjdi9zYmkuYworKysgYi9saWIvcmlzY3Yvc2JpLmMKQEAgLTkyLDYgKzky
LDExIEBAIHN0cnVjdCBzYmlyZXQgc2JpX3NzZV9kaXNhYmxlKHVuc2lnbmVkIGxvbmcgZXZlbnRf
aWQpCiAJcmV0dXJuIHNiaV9lY2FsbChTQklfRVhUX1NTRSwgU0JJX0VYVF9TU0VfRElTQUJMRSwg
ZXZlbnRfaWQsIDAsIDAsIDAsIDAsIDApOwogfQogCitzdHJ1Y3Qgc2JpcmV0IHNiaV9zc2VfY29t
cGxldGUodm9pZCkKK3sKKwlyZXR1cm4gc2JpX2VjYWxsKFNCSV9FWFRfU1NFLCBTQklfRVhUX1NT
RV9DT01QTEVURSwgMCwgMCwgMCwgMCwgMCwgMCk7Cit9CisKIHN0cnVjdCBzYmlyZXQgc2JpX3Nz
ZV9oYXJ0X21hc2sodm9pZCkKIHsKIAlyZXR1cm4gc2JpX2VjYWxsKFNCSV9FWFRfU1NFLCBTQklf
RVhUX1NTRV9IQVJUX01BU0ssIDAsIDAsIDAsIDAsIDAsIDApOwpkaWZmIC0tZ2l0IGEvcmlzY3Yv
c2JpLXNzZS5jIGIvcmlzY3Yvc2JpLXNzZS5jCmluZGV4IGY2YzkyNzQwLi44NDRkNTkyOSAxMDA2
NDQKLS0tIGEvcmlzY3Yvc2JpLXNzZS5jCisrKyBiL3Jpc2N2L3NiaS1zc2UuYwpAQCAtNjI1LDYg
KzYyNSwxMiBAQCBzdGF0aWMgdm9pZCBzc2VfdGVzdF9pbmplY3Rfc2ltcGxlKHVpbnQzMl90IGV2
ZW50X2lkKQogCWlmICghc3NlX2NoZWNrX3N0YXRlKGV2ZW50X2lkLCBTQklfU1NFX1NUQVRFX0VO
QUJMRUQpKQogCQlnb3RvIGNsZWFudXA7CiAKKwkvKiBFbmFibGVkIGJ1dCBub3QgcnVubmluZzog
Y29tcGxldGUgbXVzdCBiZSBhIG5vLW9wIGFuZCBrZWVwIHRoZSBldmVudCBFTkFCTEVEICovCisJ
cmV0ID0gc2JpX3NzZV9jb21wbGV0ZSgpOworCXNiaXJldF9yZXBvcnRfZXJyb3IoJnJldCwgU0JJ
X1NVQ0NFU1MsICJjb21wbGV0ZSB3aXRoIGVuYWJsZWQgYnV0IG5vdCBydW5uaW5nIGV2ZW50Iik7
CisJaWYgKCFzc2VfY2hlY2tfc3RhdGUoZXZlbnRfaWQsIFNCSV9TU0VfU1RBVEVfRU5BQkxFRCkp
CisJCWdvdG8gY2xlYW51cDsKKwogCXJldCA9IHNiaV9zc2VfaGFydF9tYXNrKCk7CiAJaWYgKCFz
YmlyZXRfcmVwb3J0X2Vycm9yKCZyZXQsIFNCSV9TVUNDRVNTLCAiaGFydCBtYXNrIikpCiAJCWdv
dG8gY2xlYW51cDsKLS0gCjIuNTUuMAoKCi0tIAprdm0tcmlzY3YgbWFpbGluZyBsaXN0Cmt2bS1y
aXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8va3ZtLXJpc2N2Cg==

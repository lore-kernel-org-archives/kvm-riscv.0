Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECBF606A687
	for <kvm-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 15:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OiGH+LtT;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kIM25OVY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E0e2g+28h0xe//59e8omUABrYxLrHVO2Hddq807hXmM=; b=OiGH+LtTAz1SbEKYw6rxGNzJLM
	EAIB3apGYfnn91eKmo9f5d0xCol3y5EJPrmk2xIlovTOHw1xHPxTOAm4HnFhvXOHEN9inAYlimmuv
	AFBHgvacwPf+kCThNh5Yj5qAB+VJNMuc+k4nTpgWxW7XtXjJZn4ZWbq41AxVVBAIMtSRpt2nSnpGI
	O0SHkiUR+HCb5FlMCAqzVURXzuvxxz3NacrmMaRQxGRsrRbS5TEOTy9QTXzzpFNN23CaQQhO/tHeR
	5xULyR2e5n1BM7T8KQbFumqzlXS16R02Fj4TLyNN7fQfPT96jhetq8xWuf3YmiYpKGeT8rjg/LlBH
	yz5q+tVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpW-00000002txd-163y;
	Fri, 18 Dec 2026 15:25:10 +0000
Received: from out-61.mta0.migadu.com ([2001:41d0:1004:224b::3d] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpT-00000002tvO-12I3
	for kvm-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 15:25:08 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=3ejYbwiVoiSs/m8mqg6k/0LfgsUocCkCEXT/27fHbCA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607505; v=1; x=1798212305;
 b=kIM25OVY9U3sSCFH0oPFIS80FaStLdHtrb1m1+bZx08QAW0WhCQQzyB8N521PGM66cSpspnO
 4e2Tp1eNlDBtmLGITQhpQ2e6ySNl3CtBfHWai8DqT9x04Rce4njwnETfAPdsu98/bUSPkYPA9kA
 C15p835RGlnw/PA/b0aWl1aA=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 35c4421db5a4fe69;
	Fri, 18 Dec 2026 15:25:04 +0000
X-Mizu-Trace-ID: 35c4421db5a4fe69
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 3/9] riscv: sbi-sse: Test multi-attribute write error ordering and atomicity
Date: Fri, 18 Dec 2026 16:24:39 +0100
Message-ID: <20261218152445.465486-4-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218152445.465486-1-clement.leger@linux.dev>
References: <20261218152445.465486-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_072507_428438_5A6783C3 
X-CRM114-Status: UNSURE (   9.33  )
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

QSBzaW5nbGUgc2JpX3NzZV93cml0ZV9hdHRycygpIGNhbGwgY292ZXJpbmcgc2V2ZXJhbCBhdHRy
aWJ1dGVzIG11c3QKcmV0dXJuIHRoZSBlcnJvciBvZiB0aGUgZmlyc3QgZmFpbGluZyBhdHRyaWJ1
dGUgaW4gYXR0cmlidXRlIElEIG9yZGVyLAphbmQgbm8gYXR0cmlidXRlIG11c3QgYmUgYXBwbGll
ZCB3aGVuIGFueSBvZiB0aGVtIGZhaWxzLgoKV3JpdGUgUFJJT1JJVFkgKGludmFsaWQgdmFsdWUg
b24gUlY2NCksIENPTkZJRyAodmFsaWQpIGFuZApQUkVGRVJSRURfSEFSVCAocmVhZC1vbmx5IGZv
ciBsb2NhbCBldmVudHMpIGluIG9uZSBjYWxsIGZvciBhIGxvY2FsCmV2ZW50IGFuZCB2ZXJpZnkg
dGhhdCBTQklfRVJSX0lOVkFMSURfUEFSQU0gaXMgcmV0dXJuZWQgYW5kIHRoYXQgdGhlCnByaW9y
aXR5IGF0dHJpYnV0ZSB3YXMgbGVmdCB1bmNoYW5nZWQuCgpTaWduZWQtb2ZmLWJ5OiBDbMOpbWVu
dCBMw6lnZXIgPGNsZW1lbnQubGVnZXJAbGludXguZGV2PgotLS0KIHJpc2N2L3NiaS1zc2UuYyB8
IDIxICsrKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDIxIGluc2VydGlvbnMo
KykKCmRpZmYgLS1naXQgYS9yaXNjdi9zYmktc3NlLmMgYi9yaXNjdi9zYmktc3NlLmMKaW5kZXgg
ZjI3ZjJlN2YuLjM1NjcxNDQwIDEwMDY0NAotLS0gYS9yaXNjdi9zYmktc3NlLmMKKysrIGIvcmlz
Y3Yvc2JpLXNzZS5jCkBAIC0yNjYsNiArMjY2LDI3IEBAIHN0YXRpYyB2b2lkIHNzZV90ZXN0X2F0
dHJzKHVpbnQzMl90IGV2ZW50X2lkKQogCXZhbHVlID0gQklUKDMyKTsKIAlyZXQgPSBzYmlfc3Nl
X3dyaXRlX2F0dHJzKGV2ZW50X2lkLCBTQklfU1NFX0FUVFJfUFJJT1JJVFksIDEsICZ2YWx1ZSk7
CiAJc2JpcmV0X3JlcG9ydF9lcnJvcigmcmV0LCBTQklfRVJSX0lOVkFMSURfUEFSQU0sICJXcml0
ZSBpbnZhbGlkIHByaW8gPiAweEZGRkZGRkZGIGVycm9yIik7CisKKwlpZiAoIXNiaV9zc2VfZXZl
bnRfaXNfZ2xvYmFsKGV2ZW50X2lkKSkgeworCQkvKiBNdWx0aS1hdHRyIHdyaXRlIG9mIFBSSU9S
SVRZIChpbnZhbGlkIHZhbHVlKSwgQ09ORklHICh2YWxpZCkKKwkJICogYW5kIFBSRUZFUlJFRF9I
QVJUIChyZWFkLW9ubHkgZm9yIGxvY2FsIGV2ZW50cykKKwkJICovCisJCXVuc2lnbmVkIGxvbmcg
d3JpdGVfdmFsdWVzWzNdID0geyBCSVQoMzIpLCBTQklfU1NFX0FUVFJfQ09ORklHX09ORVNIT1Qs
IDAgfTsKKwkJdW5zaWduZWQgbG9uZyBzYXZlZF92YWx1ZXNbM107CisKKwkJcmV0ID0gc2JpX3Nz
ZV9yZWFkX2F0dHJzKGV2ZW50X2lkLCBTQklfU1NFX0FUVFJfUFJJT1JJVFksIDMsIHNhdmVkX3Zh
bHVlcyk7CisJCWlmIChzYmlyZXRfcmVwb3J0X2Vycm9yKCZyZXQsIFNCSV9TVUNDRVNTLCAicmVh
ZCBhdHRycyBiZWZvcmUgbXVsdGktYXR0ciB3cml0ZSIpKSB7CisJCQlyZXQgPSBzYmlfc3NlX3dy
aXRlX2F0dHJzKGV2ZW50X2lkLCBTQklfU1NFX0FUVFJfUFJJT1JJVFksIDMsIHdyaXRlX3ZhbHVl
cyk7CisJCQlzYmlyZXRfcmVwb3J0X2Vycm9yKCZyZXQsIFNCSV9FUlJfSU5WQUxJRF9QQVJBTSwK
KwkJCQkJICAgICJtdWx0aS1hdHRyIHdyaXRlIHJldHVybnMgZmlyc3QgZXJyb3IgYnkgYXR0ciBp
ZCBvcmRlciIpOworCisJCQlyZXQgPSBzYmlfc3NlX3JlYWRfYXR0cnMoZXZlbnRfaWQsIFNCSV9T
U0VfQVRUUl9QUklPUklUWSwgMywgdmFsdWVzKTsKKwkJCWlmIChzYmlyZXRfcmVwb3J0X2Vycm9y
KCZyZXQsIFNCSV9TVUNDRVNTLAorCQkJCQkJInJlYWQgYXR0cnMgYWZ0ZXIgZmFpbGVkIG11bHRp
LWF0dHIgd3JpdGUiKSkKKwkJCQlyZXBvcnQobWVtY21wKHZhbHVlcywgc2F2ZWRfdmFsdWVzLCBz
aXplb2Yoc2F2ZWRfdmFsdWVzKSkgPT0gMCwKKwkJCQkgICAgICAgImZhaWxlZCBtdWx0aS1hdHRy
IHdyaXRlIGRpZCBub3QgYXBwbHkgYW55IGF0dHJpYnV0ZSIpOworCQl9CisJfQogI2VuZGlmCiAK
IAl2YWx1ZSA9IH5TQklfU1NFX0FUVFJfQ09ORklHX09ORVNIT1Q7Ci0tIAoyLjU1LjAKCgotLSAK
a3ZtLXJpc2N2IG1haWxpbmcgbGlzdAprdm0tcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2t2bS1yaXNjdgo=

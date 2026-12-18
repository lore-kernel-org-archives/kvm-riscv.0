Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D376606A688
	for <kvm-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 15:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0FCe3z9I;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X6A6jKYM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/hmXhhlGQneIXh4aVFjQqcFic1ypI3eYM299/Mekfwg=; b=0FCe3z9IZPlem7Kh7E8bcK6OdV
	W3mCmpmtdO9g5jWchrGEH4q7BIJZyxzJbTd3P62mrVvrjFsnvgLYpCyIcLmaUhSyVu2noTa692irA
	3OsONfKgn6igWpMCmdDeG9k+BAHUD+y6qoXkrXwHtF4bKJ9JFqiY4R7RcsmTty8fALo7AjYmTo8DT
	1hPAFM4wBLoN5XFIh70LYEzfHXcFUHJQJtlUnnY22QElrUUasrox+hDgMz64zNG5qOyNSAQIVI1kr
	qF5mzKFUd4JLGiZY57l3qhwk1X2U8QVyMBBGWy8SzRdpsiyuv/VTJiLNJAgZjoytkNo2nkZsJoz+U
	BWpatmNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpX-00000002tyY-1IQ7;
	Fri, 18 Dec 2026 15:25:11 +0000
Received: from out-65.mta0.migadu.com ([2001:41d0:1004:224b::41] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpU-00000002tvu-03iG
	for kvm-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 15:25:09 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=evX6bUZVqGy9AcTe2mMOfLat68lgrU9TsVthiMI0vZU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607506; v=1; x=1798212306;
 b=X6A6jKYM3sfpronLL8+bic3A2k89uki4tTy7cPBgk18Zd5qP4z40V5L3JkATciW6Ai/NONTi
 YjFbT4lX47aVYTo5Q6MOychlnqNVHidWIHIG+vLNHkQBkf0FedV4n4gUV8mPUgZDFF8/9nfpTx7
 IkEo4zhDOYUg3D3WPJoiIleg=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 2ee6f5440d2e228a;
	Fri, 18 Dec 2026 15:25:05 +0000
X-Mizu-Trace-ID: 2ee6f5440d2e228a
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 4/9] riscv: sbi-sse: Test enable/disable state machine error cases
Date: Fri, 18 Dec 2026 16:24:40 +0100
Message-ID: <20261218152445.465486-5-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218152445.465486-1-clement.leger@linux.dev>
References: <20261218152445.465486-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_072508_516953_1A1499BC 
X-CRM114-Status: UNSURE (   9.24  )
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

UmVuYW1lIHNzZV90ZXN0X3JlZ2lzdGVyX2Vycm9yKCkgdG8gc3NlX3Rlc3RfYmFzaWNfZXJyb3Io
KSBhbmQgZXh0ZW5kCml0IHRvIGNvdmVyIHRoZSBlbmFibGUvZGlzYWJsZSBzdGF0ZSB0cmFuc2l0
aW9ucyBvZiBhbiBldmVudDoKCi0gZGlzYWJsZS9lbmFibGUgb24gYW4gdW51c2VkIGV2ZW50IG11
c3QgZmFpbCB3aXRoIFNCSV9FUlJfSU5WQUxJRF9TVEFURQotIGRpc2FibGUgb24gYSByZWdpc3Rl
cmVkIGJ1dCBub3QgZW5hYmxlZCBldmVudCBtdXN0IGZhaWwgd2l0aAogIFNCSV9FUlJfSU5WQUxJ
RF9TVEFURQotIGVuYWJsZSBvbiBhIHJlZ2lzdGVyZWQgZXZlbnQgbXVzdCBzdWNjZWVkCi0gZW5h
YmxlIG9uIGFuIGFscmVhZHkgZW5hYmxlZCBldmVudCBtdXN0IGZhaWwgd2l0aCBTQklfRVJSX0lO
VkFMSURfU1RBVEUKLSB1bnJlZ2lzdGVyIG9uIGFuIGVuYWJsZWQgZXZlbnQgbXVzdCBmYWlsIHdp
dGggU0JJX0VSUl9JTlZBTElEX1NUQVRFCi0gZGlzYWJsZSBvbiBhbiBlbmFibGVkIGV2ZW50IG11
c3Qgc3VjY2VlZAoKU2lnbmVkLW9mZi1ieTogQ2zDqW1lbnQgTMOpZ2VyIDxjbGVtZW50LmxlZ2Vy
QGxpbnV4LmRldj4KLS0tCiByaXNjdi9zYmktc3NlLmMgfCAyNiArKysrKysrKysrKysrKysrKysr
KysrKystLQogMSBmaWxlIGNoYW5nZWQsIDI0IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvcmlzY3Yvc2JpLXNzZS5jIGIvcmlzY3Yvc2JpLXNzZS5jCmluZGV4IDM1
NjcxNDQwLi5mNmM5Mjc0MCAxMDA2NDQKLS0tIGEvcmlzY3Yvc2JpLXNzZS5jCisrKyBiL3Jpc2N2
L3NiaS1zc2UuYwpAQCAtMzM2LDcgKzMzNiw3IEBAIHN0YXRpYyB2b2lkIHNzZV90ZXN0X2F0dHJz
KHVpbnQzMl90IGV2ZW50X2lkKQogCXJlcG9ydF9wcmVmaXhfcG9wKCk7CiB9CiAKLXN0YXRpYyB2
b2lkIHNzZV90ZXN0X3JlZ2lzdGVyX2Vycm9yKHVpbnQzMl90IGV2ZW50X2lkKQorc3RhdGljIHZv
aWQgc3NlX3Rlc3RfYmFzaWNfZXJyb3IodWludDMyX3QgZXZlbnRfaWQpCiB7CiAJc3RydWN0IHNi
aXJldCByZXQ7CiAKQEAgLTM0NSw2ICszNDUsMTIgQEAgc3RhdGljIHZvaWQgc3NlX3Rlc3RfcmVn
aXN0ZXJfZXJyb3IodWludDMyX3QgZXZlbnRfaWQpCiAJcmV0ID0gc2JpX3NzZV91bnJlZ2lzdGVy
KGV2ZW50X2lkKTsKIAlzYmlyZXRfcmVwb3J0X2Vycm9yKCZyZXQsIFNCSV9FUlJfSU5WQUxJRF9T
VEFURSwgInVucmVnaXN0ZXIgbm9uLXJlZ2lzdGVyZWQgZXZlbnQiKTsKIAorCXJldCA9IHNiaV9z
c2VfZGlzYWJsZShldmVudF9pZCk7CisJc2JpcmV0X3JlcG9ydF9lcnJvcigmcmV0LCBTQklfRVJS
X0lOVkFMSURfU1RBVEUsICJkaXNhYmxlIHVudXNlZCBldmVudCIpOworCisJcmV0ID0gc2JpX3Nz
ZV9lbmFibGUoZXZlbnRfaWQpOworCXNiaXJldF9yZXBvcnRfZXJyb3IoJnJldCwgU0JJX0VSUl9J
TlZBTElEX1NUQVRFLCAiZW5hYmxlIHVudXNlZCBldmVudCIpOworCiAJcmV0ID0gc2JpX3NzZV9y
ZWdpc3Rlcl9yYXcoZXZlbnRfaWQsIDB4MSwgMCk7CiAJc2JpcmV0X3JlcG9ydF9lcnJvcigmcmV0
LCBTQklfRVJSX0lOVkFMSURfUEFSQU0sICJyZWdpc3RlciBtaXNhbGlnbmVkIGVudHJ5Iik7CiAK
QEAgLTM1Myw2ICszNTksMjIgQEAgc3RhdGljIHZvaWQgc3NlX3Rlc3RfcmVnaXN0ZXJfZXJyb3Io
dWludDMyX3QgZXZlbnRfaWQpCiAJaWYgKHJldC5lcnJvcikKIAkJZ290byBkb25lOwogCisJcmV0
ID0gc2JpX3NzZV9kaXNhYmxlKGV2ZW50X2lkKTsKKwlzYmlyZXRfcmVwb3J0X2Vycm9yKCZyZXQs
IFNCSV9FUlJfSU5WQUxJRF9TVEFURSwgImRpc2FibGUgcmVnaXN0ZXJlZCBidXQgbm90IGVuYWJs
ZWQgZXZlbnQiKTsKKworCXJldCA9IHNiaV9zc2VfZW5hYmxlKGV2ZW50X2lkKTsKKwlpZiAoIXNi
aXJldF9yZXBvcnRfZXJyb3IoJnJldCwgU0JJX1NVQ0NFU1MsICJlbmFibGUgcmVnaXN0ZXJlZCBl
dmVudCIpKQorCQlnb3RvIGRvbmU7CisKKwlyZXQgPSBzYmlfc3NlX2VuYWJsZShldmVudF9pZCk7
CisJc2JpcmV0X3JlcG9ydF9lcnJvcigmcmV0LCBTQklfRVJSX0lOVkFMSURfU1RBVEUsICJlbmFi
bGUgYWxyZWFkeSBlbmFibGVkIGV2ZW50Iik7CisKKwlyZXQgPSBzYmlfc3NlX3VucmVnaXN0ZXIo
ZXZlbnRfaWQpOworCXNiaXJldF9yZXBvcnRfZXJyb3IoJnJldCwgU0JJX0VSUl9JTlZBTElEX1NU
QVRFLCAidW5yZWdpc3RlciBlbmFibGVkIGV2ZW50Iik7CisKKwlyZXQgPSBzYmlfc3NlX2Rpc2Fi
bGUoZXZlbnRfaWQpOworCXNiaXJldF9yZXBvcnRfZXJyb3IoJnJldCwgU0JJX1NVQ0NFU1MsICJk
aXNhYmxlIGVuYWJsZWQgZXZlbnQiKTsKKwogCXJldCA9IHNiaV9zc2VfcmVnaXN0ZXIoZXZlbnRf
aWQsIE5VTEwpOwogCXNiaXJldF9yZXBvcnRfZXJyb3IoJnJldCwgU0JJX0VSUl9JTlZBTElEX1NU
QVRFLCAicmVnaXN0ZXIgdXNlZCBldmVudCBmYWlsdXJlIik7CiAKQEAgLTEzMDksNyArMTMzMSw3
IEBAIHZvaWQgY2hlY2tfc3NlKHZvaWQpCiAJCX0KIAogCQlzc2VfdGVzdF9hdHRycyhldmVudF9p
ZCk7Ci0JCXNzZV90ZXN0X3JlZ2lzdGVyX2Vycm9yKGV2ZW50X2lkKTsKKwkJc3NlX3Rlc3RfYmFz
aWNfZXJyb3IoZXZlbnRfaWQpOwogCiAJCXJ1bl9pbmplY3RfdGVzdChpbmZvKTsKIAotLSAKMi41
NS4wCgoKLS0gCmt2bS1yaXNjdiBtYWlsaW5nIGxpc3QKa3ZtLXJpc2N2QGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9rdm0tcmlz
Y3YK

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7B5606A6AA
	for <kvm-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 16:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NZ/hoFzK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=OrxsGYWl;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NjMsLIIv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7ACKzPL5GsG0Kp/S+e4CbkoCj4v72dY0Xs9jy26VC9M=; b=NZ/hoFzKEPRB1HKDcCzDnZenUD
	mL0L1dOk55eaXbVGwXmH0ap9Qo2vYiGYgoPyxtsQo4ZOr64BmrcvgE/iOxzluHIV80XwZRLPLeeYl
	4bPfWwXHPjeYzgaxUwBSM1xwL2xwpC+8x8gSahiCfV+P3q87S3zABCbqA6dskfWpc7QyF7T5dRU1c
	ZYQraVclPNGeGWqyvCv3Pa87K+ez1g9cA/gSKAH4WEID8Ydi3l8OU/pva4spY3pzsUBWIoWiRAr/C
	JReWZuqYGX6Pm05Cj16LySYGaeKxe219I0nze86RZJzjV5oRiWD8xVbtcvQtHoNf/iWoXOG3yb4KT
	LZCD7ZTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUyK-0000000B7Aw-2FTs;
	Tue, 15 Dec 2026 16:01:48 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUyJ-0000000B77f-02UQ
	for kvm-riscv@bombadil.infradead.org;
	Tue, 15 Dec 2026 16:01:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=AKFTBJGh7bxVoQ05L2G99CtL6r+CddB3hncRQA1XfSQ=; b=OrxsGYWlh7UnUkzWJT7ggoSa9N
	JdZvTsv5+j+aEMAxfwpizVTNXTOySW1fo1ZPzh51b1Eg1Tp8qBL3t9JeMMb/B/9ZVTCb/NA2ofx3X
	X9dswKNYQ9+VPhJXipk8zkUYn6yCgMvmFE2EGRjPZeJSnfcbTVKG42RjP2dk5jA41h+xy66e9rSfp
	rP16/GmSQKBUZQsyiVkBL2B7UP0M8jW4lwhgRnmRJyvmDz2Ljfr2ou0zYhlpsx1doQvHlqS2cECMa
	MZFAnNG5XXgKAMYGWWP0Vu7KghrhCVIOiKny8/XQC2+1mVZCplJSf77lfW/pNmQ8ZTKcCBGcjyAzE
	tGvb1wWg==;
Received: from out-223.mta0.migadu.com ([2001:41d0:1004:224b::df] helo=mta0.migadu.com)
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUy7-00000006UTM-0GSU
	for kvm-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 16:01:45 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=q1G3KbKxotHGVLDCscwEm+2CRSo0ehrU/bC6a8ytRFQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797350491; v=1; x=1797955291;
 b=NjMsLIIv/fmrEjJar7QamWuV3KmZNryWEpTIIv85xj6ijLvswj8NP5NdoyI6qz85uUuk4Oe+
 82hPKRBJ22sm76wWWNSNP74ffxvBrvpjEuDmQBmvbzN70aVKmP0ZgrLT3RT9mnqVpM+3525kqW2
 foDxXNCYeMQGrSHgA/Obqo7c=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id e1f9901a1df35d44;
	Tue, 15 Dec 2026 16:01:31 +0000
X-Mizu-Trace-ID: e1f9901a1df35d44
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH 4/9] riscv: sbi-sse: Test enable/disable state machine error cases
Date: Tue, 15 Dec 2026 17:01:10 +0100
Message-ID: <20261215160117.254207-5-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215160117.254207-1-clement.leger@linux.dev>
References: <20261215160117.254207-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_160135_212872_8F8DA7A0 
X-CRM114-Status: UNSURE (   8.80  )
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
CgpkaWZmIC0tZ2l0IGEvcmlzY3Yvc2JpLXNzZS5jIGIvcmlzY3Yvc2JpLXNzZS5jCmluZGV4IGI4
ZWMxMDM4Li5hZGExNTYzYyAxMDA2NDQKLS0tIGEvcmlzY3Yvc2JpLXNzZS5jCisrKyBiL3Jpc2N2
L3NiaS1zc2UuYwpAQCAtMzM0LDcgKzMzNCw3IEBAIHN0YXRpYyB2b2lkIHNzZV90ZXN0X2F0dHJz
KHVpbnQzMl90IGV2ZW50X2lkKQogCXJlcG9ydF9wcmVmaXhfcG9wKCk7CiB9CiAKLXN0YXRpYyB2
b2lkIHNzZV90ZXN0X3JlZ2lzdGVyX2Vycm9yKHVpbnQzMl90IGV2ZW50X2lkKQorc3RhdGljIHZv
aWQgc3NlX3Rlc3RfYmFzaWNfZXJyb3IodWludDMyX3QgZXZlbnRfaWQpCiB7CiAJc3RydWN0IHNi
aXJldCByZXQ7CiAKQEAgLTM0Myw2ICszNDMsMTIgQEAgc3RhdGljIHZvaWQgc3NlX3Rlc3RfcmVn
aXN0ZXJfZXJyb3IodWludDMyX3QgZXZlbnRfaWQpCiAJcmV0ID0gc2JpX3NzZV91bnJlZ2lzdGVy
KGV2ZW50X2lkKTsKIAlzYmlyZXRfcmVwb3J0X2Vycm9yKCZyZXQsIFNCSV9FUlJfSU5WQUxJRF9T
VEFURSwgInVucmVnaXN0ZXIgbm9uLXJlZ2lzdGVyZWQgZXZlbnQiKTsKIAorCXJldCA9IHNiaV9z
c2VfZGlzYWJsZShldmVudF9pZCk7CisJc2JpcmV0X3JlcG9ydF9lcnJvcigmcmV0LCBTQklfRVJS
X0lOVkFMSURfU1RBVEUsICJkaXNhYmxlIHVudXNlZCBldmVudCIpOworCisJcmV0ID0gc2JpX3Nz
ZV9lbmFibGUoZXZlbnRfaWQpOworCXNiaXJldF9yZXBvcnRfZXJyb3IoJnJldCwgU0JJX0VSUl9J
TlZBTElEX1NUQVRFLCAiZW5hYmxlIHVudXNlZCBldmVudCIpOworCiAJcmV0ID0gc2JpX3NzZV9y
ZWdpc3Rlcl9yYXcoZXZlbnRfaWQsIDB4MSwgMCk7CiAJc2JpcmV0X3JlcG9ydF9lcnJvcigmcmV0
LCBTQklfRVJSX0lOVkFMSURfUEFSQU0sICJyZWdpc3RlciBtaXNhbGlnbmVkIGVudHJ5Iik7CiAK
QEAgLTM1MSw2ICszNTcsMjIgQEAgc3RhdGljIHZvaWQgc3NlX3Rlc3RfcmVnaXN0ZXJfZXJyb3Io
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
QVRFLCAicmVnaXN0ZXIgdXNlZCBldmVudCBmYWlsdXJlIik7CiAKQEAgLTEzMDYsNyArMTMyOCw3
IEBAIHZvaWQgY2hlY2tfc3NlKHZvaWQpCiAJCX0KIAogCQlzc2VfdGVzdF9hdHRycyhldmVudF9p
ZCk7Ci0JCXNzZV90ZXN0X3JlZ2lzdGVyX2Vycm9yKGV2ZW50X2lkKTsKKwkJc3NlX3Rlc3RfYmFz
aWNfZXJyb3IoZXZlbnRfaWQpOwogCiAJCXJ1bl9pbmplY3RfdGVzdChpbmZvKTsKIAotLSAKMi41
NS4wCgoKLS0gCmt2bS1yaXNjdiBtYWlsaW5nIGxpc3QKa3ZtLXJpc2N2QGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9rdm0tcmlz
Y3YK

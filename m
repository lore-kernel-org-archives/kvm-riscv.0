Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28E1606A681
	for <kvm-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 16:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UdMsP2zX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PPiuCDED
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l9AZ2vWPIXE+v/XoWxrAF45VSKkIfS77L1LP5Y2ko8M=; b=UdMsP2zXDnP8YTq6o1BUopflGi
	iWEImP1wfEhQzzwT6RX5HrSKG7zHdUDi1pvFm/1XfCCmUhgB7vfgMIWLP988VPjlgTffkbFyQq+zY
	yDMq/567rz33/A5u5R7Dz8UrHxDnEIBsc4mB8R6rbajDoMalRNJ0zJAzFCDHCRDwJ0Mus960/lwHX
	pq4HMhhi6KaAXCearOIz28mwwFp+teRXCVAJJEc+K7/LqgSj10IMlalRBz9KY11JT6pe9ZpBrkOqx
	4PcFlW4dGeV4aExx1zagX+2RFVMdm8HsFMqC5+WgbWVjTpeQFQDm2GubH7b6NYPkkBHtGmDMFHSIn
	FMt8+2Tw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUyG-0000000B75X-1arM;
	Tue, 15 Dec 2026 16:01:44 +0000
Received: from out-249.mta1.migadu.com ([2001:41d0:203:375::f9] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUyA-0000000B6wR-37hS
	for kvm-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 16:01:42 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=BZSe8n8fp5SUuh6n84hEKbXg18/YvAn0KRWNlGYEzJc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797350495; v=1; x=1797955295;
 b=PPiuCDEDnkOU2QulEYLqshplONV4vVNTGK9Oq+xtyEv0wmV0PPbfH0SWk9Sc9448R58P/06x
 CD3KOt70bCLaS6QznZ3eZS1efO6qE5o3m2upezbRxH5PKTni/WdbVpjE5GJlZA2gZlWYK1m23Wd
 pCAi3yuINjG0+vky+sS7EQP0=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id f8799cfd1d0cfef4;
	Tue, 15 Dec 2026 16:01:35 +0000
X-Mizu-Trace-ID: f8799cfd1d0cfef4
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH 6/9] riscv: sbi-sse: Test all reserved and platform event ID ranges
Date: Tue, 15 Dec 2026 17:01:12 +0100
Message-ID: <20261215160117.254207-7-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215160117.254207-1-clement.leger@linux.dev>
References: <20261215160117.254207-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080139_331730_B03B9084 
X-CRM114-Status: UNSURE (   5.94  )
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

RXh0ZW5kIHNzZV90ZXN0X2ludmFsaWRfZXZlbnRfaWQoKSB0byBjb3ZlciB0aGUgcmVtYWluaW5n
IGludmFsaWQgZXZlbnQKSUQgcmFuZ2VzOiBnbG9iYWwgcmVzZXJ2ZWQgMCwgbG9jYWwgYW5kIGds
b2JhbCBwbGF0Zm9ybSAwLCBsb2NhbApyZXNlcnZlZCAzIGFuZCBnbG9iYWwgcGxhdGZvcm0gMyBl
bmQuIEFsbCByZWdpc3Rlci91bnJlZ2lzdGVyL2VuYWJsZS8KZGlzYWJsZS9pbmplY3QvcmVhZC93
cml0ZSBvcGVyYXRpb25zIG9uIHRoZXNlIElEcyBtdXN0IGZhaWwgd2l0aApTQklfRVJSX0lOVkFM
SURfUEFSQU0uCgpTaWduZWQtb2ZmLWJ5OiBDbMOpbWVudCBMw6lnZXIgPGNsZW1lbnQubGVnZXJA
bGludXguZGV2PgotLS0KIHJpc2N2L3NiaS1zc2UuYyB8IDUgKysrKysKIDEgZmlsZSBjaGFuZ2Vk
LCA1IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9yaXNjdi9zYmktc3NlLmMgYi9yaXNjdi9z
Ymktc3NlLmMKaW5kZXggYTkwYmI3YTMuLmE1ZTgyZTI2IDEwMDY0NAotLS0gYS9yaXNjdi9zYmkt
c3NlLmMKKysrIGIvcmlzY3Yvc2JpLXNzZS5jCkBAIC0xMjI0LDYgKzEyMjQsMTEgQEAgc3RhdGlj
IHZvaWQgc3NlX3Rlc3RfaW52YWxpZF9ldmVudF9pZCh2b2lkKQogCXJlcG9ydF9wcmVmaXhfcHVz
aCgiZXZlbnRfaWQiKTsKIAogCXRlc3RfaW52YWxpZF9ldmVudF9pZChTQklfU1NFX0VWRU5UX0xP
Q0FMX1JFU0VSVkVEXzBfU1RBUlQpOworCXRlc3RfaW52YWxpZF9ldmVudF9pZChTQklfU1NFX0VW
RU5UX0dMT0JBTF9SRVNFUlZFRF8wX1NUQVJUKTsKKwl0ZXN0X2ludmFsaWRfZXZlbnRfaWQoU0JJ
X1NTRV9FVkVOVF9MT0NBTF9QTEFUXzBfU1RBUlQpOworCXRlc3RfaW52YWxpZF9ldmVudF9pZChT
QklfU1NFX0VWRU5UX0dMT0JBTF9QTEFUXzBfU1RBUlQpOworCXRlc3RfaW52YWxpZF9ldmVudF9p
ZChTQklfU1NFX0VWRU5UX0xPQ0FMX1JFU0VSVkVEXzNfU1RBUlQpOworCXRlc3RfaW52YWxpZF9l
dmVudF9pZChTQklfU1NFX0VWRU5UX0dMT0JBTF9QTEFUXzNfRU5EKTsKIAogCXJlcG9ydF9wcmVm
aXhfcG9wKCk7CiB9Ci0tIAoyLjU1LjAKCgotLSAKa3ZtLXJpc2N2IG1haWxpbmcgbGlzdAprdm0t
cmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2t2bS1yaXNjdgo=

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89869606A69C
	for <kvm-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 15:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pskzcpq/;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J280mq/r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IdMfdV82g+R4kSMTA+j+CiFagXS1nzEIHtx/OvoKeIo=; b=Pskzcpq/h8OCqDUfGtSeEta9p4
	7fruSKf52uwDVKjzXRr6pWY4MMWlXZiF7d/vyaJGKspwePNtUxDzT+xV/KwQFG7+PNzRP1S3ULRJ6
	jWaEUc1GPU4Efbbcpm2ghe1SrcmchBhY2VbN9Fak5DoP1yqo7GRX31zDyv4ccG2mltxLsGlPNGURF
	V8CL5YJRrp+IoVDpKFQO8ztX8SLe1IH2hI+i0bVY/A+Co8HxDG/vte0zx9MS9ogDB0yvJqeqUcJzT
	9IUiOoyAEcsm1JFRdkjHEyavFOst6ufcwALsiuHiOjwBKGv7f8W65p5jN5HLSbdWVMhDaloa+teZW
	m/r8Nasw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpP-00000002tub-0XDa;
	Fri, 18 Dec 2026 15:25:03 +0000
Received: from out-44.mta1.migadu.com ([2001:41d0:203:375::2c] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpL-00000002ttZ-2qBv
	for kvm-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 15:25:01 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=CdvkXPKkzWFwitZVgid1M0qrc83woTv6W1XipzAnWe4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607497; v=1; x=1798212297;
 b=J280mq/rMe8fkNCk5quHpvhwT2bL2g5fK9+SIfoZzmCIAE7yXI/s8iAqHgvXKA8G+Qg4yIDL
 FhpV3TjZXnnImL2/QNDf8QMS5G5+WG1X1T65e98E7CKQaNfaiMoWt1zxFmZgcMlQ4E2itMeIiLN
 R+FgUISdXjpHc2MZgADz+3kw=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 04a4440591d64a55;
	Fri, 18 Dec 2026 15:24:57 +0000
X-Mizu-Trace-ID: 04a4440591d64a55
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 1/9] riscv: sbi-sse: Check ENTRY_PC and ENTRY_ARG attributes after registration
Date: Fri, 18 Dec 2026 16:24:37 +0100
Message-ID: <20261218152445.465486-2-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218152445.465486-1-clement.leger@linux.dev>
References: <20261218152445.465486-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_072500_035785_A5571FD6 
X-CRM114-Status: UNSURE (   7.71  )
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

T25jZSBhbiBldmVudCBpcyByZWdpc3RlcmVkIHdpdGggc2JpX3NzZV9yZWdpc3RlcigpLCByZWFk
aW5nIGJhY2sgdGhlCkVOVFJZX1BDIGFuZCBFTlRSWV9BUkcgYXR0cmlidXRlcyBtdXN0IHJldHVy
biB0aGUgaGFuZGxlciBlbnRyeSBwb2ludAphbmQgaGFuZGxlciBhcmd1bWVudCB0aGF0IHdlcmUg
cHJvdmlkZWQgYXQgcmVnaXN0cmF0aW9uIHRpbWUuCgpWZXJpZnkgdGhpcyBpbiB0aGUgc2ltcGxl
IGluamVjdGlvbiB0ZXN0IHJpZ2h0IGFmdGVyIHJlZ2lzdGVyaW5nIHRoZQpldmVudCBoYW5kbGVy
LgoKU2lnbmVkLW9mZi1ieTogQ2zDqW1lbnQgTMOpZ2VyIDxjbGVtZW50LmxlZ2VyQGxpbnV4LmRl
dj4KLS0tCiByaXNjdi9zYmktc3NlLmMgfCA4ICsrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgOCBp
bnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvcmlzY3Yvc2JpLXNzZS5jIGIvcmlzY3Yvc2JpLXNz
ZS5jCmluZGV4IDBkZmFiYWNiLi5mZjA4ZjhmYiAxMDA2NDQKLS0tIGEvcmlzY3Yvc2JpLXNzZS5j
CisrKyBiL3Jpc2N2L3NiaS1zc2UuYwpAQCAtNTMwLDYgKzUzMCw3IEBAIHN0YXRpYyB2b2lkIHNz
ZV9zaW1wbGVfaGFuZGxlcih2b2lkICpkYXRhLCBzdHJ1Y3QgcHRfcmVncyAqcmVncywgdW5zaWdu
ZWQgaW50IGhhCiBzdGF0aWMgdm9pZCBzc2VfdGVzdF9pbmplY3Rfc2ltcGxlKHVpbnQzMl90IGV2
ZW50X2lkKQogewogCXVuc2lnbmVkIGxvbmcgdmFsdWUsIGVycm9yOworCXVuc2lnbmVkIGxvbmcg
ZW50cnlfdmFsdWVzWzJdOwogCXN0cnVjdCBzYmlyZXQgcmV0OwogCWVudW0gc2JpX3NzZV9zdGF0
ZSBzdGF0ZSA9IFNCSV9TU0VfU1RBVEVfVU5VU0VEOwogCXN0cnVjdCBzc2Vfc2ltcGxlX3Rlc3Rf
YXJnIHRlc3RfYXJnID0gey5ldmVudF9pZCA9IGV2ZW50X2lkfTsKQEAgLTU1MCw2ICs1NTEsMTMg
QEAgc3RhdGljIHZvaWQgc3NlX3Rlc3RfaW5qZWN0X3NpbXBsZSh1aW50MzJfdCBldmVudF9pZCkK
IAogCXN0YXRlID0gU0JJX1NTRV9TVEFURV9SRUdJU1RFUkVEOwogCisJcmV0ID0gc2JpX3NzZV9y
ZWFkX2F0dHJzKGV2ZW50X2lkLCBTQklfU1NFX0FUVFJfRU5UUllfUEMsIDIsIGVudHJ5X3ZhbHVl
cyk7CisJc2JpcmV0X3JlcG9ydF9lcnJvcigmcmV0LCBTQklfU1VDQ0VTUywgInJlYWQgRU5UUllf
UEMvRU5UUllfQVJHIik7CisJcmVwb3J0KGVudHJ5X3ZhbHVlc1swXSA9PSAodW5zaWduZWQgbG9u
ZylzYmlfc3NlX2VudHJ5LAorCSAgICAgICAiRU5UUllfUEMgbWF0Y2hlcyByZWdpc3RlcmVkIGVu
dHJ5IHBjIik7CisJcmVwb3J0KGVudHJ5X3ZhbHVlc1sxXSA9PSAodW5zaWduZWQgbG9uZykmYXJn
cywKKwkgICAgICAgIkVOVFJZX0FSRyBtYXRjaGVzIHJlZ2lzdGVyZWQgZW50cnkgYXJnIik7CisK
IAlpZiAoIXNzZV9jaGVja19zdGF0ZShldmVudF9pZCwgU0JJX1NTRV9TVEFURV9SRUdJU1RFUkVE
KSkKIAkJZ290byBjbGVhbnVwOwogCi0tIAoyLjU1LjAKCgotLSAKa3ZtLXJpc2N2IG1haWxpbmcg
bGlzdAprdm0tcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2t2bS1yaXNjdgo=

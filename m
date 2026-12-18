Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32C8606A69B
	for <kvm-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 15:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X6aV1CPH;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Rr7kXkvV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Swps1YyqutZvbNGUk0W/1I9JhKZCe4iAwCfAaatG1Kk=; b=X6aV1CPHU9RBkG0+48oJ4q4u/F
	dQKvI77P/1v3EoqA2bV57D1oVuPqcFj1Bunu6GfLn2Co989N5B2nzyaIPq+lURs6jAKVS0c0JE9AQ
	dOBCVETCIR6tf7YAHzBX1vD3aeoMNR5Ar2gW0wiH7tD6CbPLRmTryR36dsJEwPBmVsnfgX2C1RM20
	XWDtyzYTd6MA5JvQS2muQwqRzxNxw5fGMa8I0wN99MO6n1XbxAfin91CDLLDw9Gvj8RvQuRmt9uMY
	H8PV6lwC51ZrxFWz0zqbp8v8px6v7cJGfcJm9rg98CSVc50VPIWL07fEWJatkDJV1hszEj+R6T7yz
	ie3fnJfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpZ-00000002u0F-1iOr;
	Fri, 18 Dec 2026 15:25:13 +0000
Received: from out-57.mta1.migadu.com ([2001:41d0:203:375::39] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpW-00000002txG-42mF
	for kvm-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 15:25:12 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=2VWVuwtwWn3haOG/PHKMFnQAGen7KAPimOFrlHS8D0k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607509; v=1; x=1798212309;
 b=Rr7kXkvVn1rMWAK1L5kYF3fuhT7jSyy2eYUNdiNAzzUi6jcJUZ8gbDReUEriSVVVIez+tiV8
 QwA+81Da9xE8lJQ9F54l1ha9f8gC7zem0ZiTnSeiFRm3rOwHglX87TeEXO3Kho5sW4Xs+yYxufh
 sjeGNxGrFUuWbvDSwvWoxwjM=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id f1aff9358ed5e5e1;
	Fri, 18 Dec 2026 15:25:08 +0000
X-Mizu-Trace-ID: f1aff9358ed5e5e1
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 6/9] riscv: sbi-sse: Test all reserved event ID ranges
Date: Fri, 18 Dec 2026 16:24:42 +0100
Message-ID: <20261218152445.465486-7-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218152445.465486-1-clement.leger@linux.dev>
References: <20261218152445.465486-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_072511_145503_25CD5F3F 
X-CRM114-Status: UNSURE (   5.59  )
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

RXh0ZW5kIHNzZV90ZXN0X2ludmFsaWRfZXZlbnRfaWQoKSB0byBjb3ZlciBhbGwgcmVzZXJ2ZWQg
ZXZlbnQgSUQKYm91bmRhcmllczogbG9jYWwgYW5kIGdsb2JhbCwgcmFuZ2VzIDAgdG8gMywgc3Rh
cnQgYW5kIGVuZC4gQWxsCnJlZ2lzdGVyL3VucmVnaXN0ZXIvZW5hYmxlL2Rpc2FibGUvaW5qZWN0
L3JlYWQvd3JpdGUgb3BlcmF0aW9ucyBvbgp0aGVzZSBJRHMgbXVzdCBmYWlsIHdpdGggU0JJX0VS
Ul9JTlZBTElEX1BBUkFNLgoKUGxhdGZvcm0gc3BlY2lmaWMgZXZlbnQgSURzIGFyZSBub3QgcmVz
ZXJ2ZWQgKHRoZSBwbGF0Zm9ybSBtYXkgdXNlCnRoZW0pLCBzbyB0aGV5IGFyZSBub3QgcGFydCBv
ZiB0aGlzIHRlc3QuCgpTaWduZWQtb2ZmLWJ5OiBDbMOpbWVudCBMw6lnZXIgPGNsZW1lbnQubGVn
ZXJAbGludXguZGV2PgotLS0KIHJpc2N2L3NiaS1zc2UuYyB8IDE1ICsrKysrKysrKysrKysrKwog
MSBmaWxlIGNoYW5nZWQsIDE1IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9yaXNjdi9zYmkt
c3NlLmMgYi9yaXNjdi9zYmktc3NlLmMKaW5kZXggODQ0ZDU5MjkuLjQ4YjdlODI0IDEwMDY0NAot
LS0gYS9yaXNjdi9zYmktc3NlLmMKKysrIGIvcmlzY3Yvc2JpLXNzZS5jCkBAIC0xMjI3LDYgKzEy
MjcsMjEgQEAgc3RhdGljIHZvaWQgc3NlX3Rlc3RfaW52YWxpZF9ldmVudF9pZCh2b2lkKQogCXJl
cG9ydF9wcmVmaXhfcHVzaCgiZXZlbnRfaWQiKTsKIAogCXRlc3RfaW52YWxpZF9ldmVudF9pZChT
QklfU1NFX0VWRU5UX0xPQ0FMX1JFU0VSVkVEXzBfU1RBUlQpOworCXRlc3RfaW52YWxpZF9ldmVu
dF9pZChTQklfU1NFX0VWRU5UX0xPQ0FMX1JFU0VSVkVEXzBfRU5EKTsKKwl0ZXN0X2ludmFsaWRf
ZXZlbnRfaWQoU0JJX1NTRV9FVkVOVF9HTE9CQUxfUkVTRVJWRURfMF9TVEFSVCk7CisJdGVzdF9p
bnZhbGlkX2V2ZW50X2lkKFNCSV9TU0VfRVZFTlRfR0xPQkFMX1JFU0VSVkVEXzBfRU5EKTsKKwl0
ZXN0X2ludmFsaWRfZXZlbnRfaWQoU0JJX1NTRV9FVkVOVF9MT0NBTF9SRVNFUlZFRF8xX1NUQVJU
KTsKKwl0ZXN0X2ludmFsaWRfZXZlbnRfaWQoU0JJX1NTRV9FVkVOVF9MT0NBTF9SRVNFUlZFRF8x
X0VORCk7CisJdGVzdF9pbnZhbGlkX2V2ZW50X2lkKFNCSV9TU0VfRVZFTlRfR0xPQkFMX1JFU0VS
VkVEXzFfU1RBUlQpOworCXRlc3RfaW52YWxpZF9ldmVudF9pZChTQklfU1NFX0VWRU5UX0dMT0JB
TF9SRVNFUlZFRF8xX0VORCk7CisJdGVzdF9pbnZhbGlkX2V2ZW50X2lkKFNCSV9TU0VfRVZFTlRf
TE9DQUxfUkVTRVJWRURfMl9TVEFSVCk7CisJdGVzdF9pbnZhbGlkX2V2ZW50X2lkKFNCSV9TU0Vf
RVZFTlRfTE9DQUxfUkVTRVJWRURfMl9FTkQpOworCXRlc3RfaW52YWxpZF9ldmVudF9pZChTQklf
U1NFX0VWRU5UX0dMT0JBTF9SRVNFUlZFRF8yX1NUQVJUKTsKKwl0ZXN0X2ludmFsaWRfZXZlbnRf
aWQoU0JJX1NTRV9FVkVOVF9HTE9CQUxfUkVTRVJWRURfMl9FTkQpOworCXRlc3RfaW52YWxpZF9l
dmVudF9pZChTQklfU1NFX0VWRU5UX0xPQ0FMX1JFU0VSVkVEXzNfU1RBUlQpOworCXRlc3RfaW52
YWxpZF9ldmVudF9pZChTQklfU1NFX0VWRU5UX0xPQ0FMX1JFU0VSVkVEXzNfRU5EKTsKKwl0ZXN0
X2ludmFsaWRfZXZlbnRfaWQoU0JJX1NTRV9FVkVOVF9HTE9CQUxfUkVTRVJWRURfM19TVEFSVCk7
CisJdGVzdF9pbnZhbGlkX2V2ZW50X2lkKFNCSV9TU0VfRVZFTlRfR0xPQkFMX1JFU0VSVkVEXzNf
RU5EKTsKIAogCXJlcG9ydF9wcmVmaXhfcG9wKCk7CiB9Ci0tIAoyLjU1LjAKCgotLSAKa3ZtLXJp
c2N2IG1haWxpbmcgbGlzdAprdm0tcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2t2bS1yaXNjdgo=

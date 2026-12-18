Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBDA606A6A0
	for <kvm-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 15:25:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W00d4D4O;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nmbx8+Z3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/+XBmnk0t0r+KETQzlbJV/X7vPtulUh+dnU6+lk9wNA=; b=W00d4D4OZadjooEgSfXd/WGw1/
	JVz9gE8sn9ZuLGrPnZOjZIU7sK2DvG2Ur9t8z7rejHCCMTvzetjM85LwcIV9GyaDqMlimwb+1GILN
	W3gtEfi8sgar4Mrk6GM66dWCJdykApl3NWvTcf/TIgAou8PrlB5w5hfYcEyWuICu3qhwg3uXr/Hdx
	4GD2HLBl/sfDxr79oGxlfD/EKQ9p0J5+7T+hmKdZlW/ClOfBhtvaquvQBYKn45OgnFQzCb/ao/D7N
	Cn0p/XizaMpWI5lohPiUDS/BcOAkdA44r2IMMVV2yMXdzcnkI1nj56qJDGrLV1mLgqjOPmElFefXh
	9KpIZUPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpO-00000002tuU-3nY8;
	Fri, 18 Dec 2026 15:25:03 +0000
Received: from out-43.mta1.migadu.com ([2001:41d0:203:375::2b] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpL-00000002ttY-27OE
	for kvm-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 15:25:01 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=V+9ecfcFzXxdiHVDHFuQGwF18J7GWrUErfavClKOAv4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607497; v=1; x=1798212297;
 b=Nmbx8+Z3qBTq1aqLh/Sm9n7QBWJxFkhrtdZ7KqHKNpHwmxLecCo7EaDSFqtYTDwH2IdI4gYN
 ITod1hwg2GNWgaxN7BynZYHLXeL8qAQab9IUce1hkq/2WcyA2CvNoSCWJ5JKYjMVyxx4WdkMZ5e
 /2kKzLekV/L4YGu4tBX6o2LA=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id ca88f77eb7efb790;
	Fri, 18 Dec 2026 15:24:57 +0000
X-Mizu-Trace-ID: ca88f77eb7efb790
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 0/9] riscv: sbi-sse: extend SSE testsuite coverage
Date: Fri, 18 Dec 2026 16:24:36 +0100
Message-ID: <20261218152445.465486-1-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_072500_036358_FE188EFE 
X-CRM114-Status: UNSURE (   8.78  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

V2hpbGUgdGVzdGluZyB0aGUgU0JJIFNTRSBLVk0gaW1wbGVtZW50YXRpb24sIHNvbWUgZ2FwcyBp
biB0aGUgU1NFCnRlc3RzdWl0ZSB3ZXJlIGZvdW5kLiBUaGlzIHNlcmllcyB0cmllcyB0byBhZGRy
ZXNzIHRoZW0gYnkgYWRkaW5nCm5ldyB0ZXN0czoKLSBFTlRSWV9QQy9FTlRSWV9BUkcgcmVhZGJh
Y2sgYWZ0ZXIgcmVnaXN0cmF0aW9uCi0gc3N0YXR1cyBTSUUvU1BJRSBzYXZlIGFuZCByZXN0b3Jl
IGFjcm9zcyBldmVudCBoYW5kbGluZwotIG11bHRpLWF0dHJpYnV0ZSB3cml0ZSBlcnJvciBvcmRl
cmluZyBhbmQgYXRvbWljaXR5Ci0gZW5hYmxlL2Rpc2FibGUvdW5yZWdpc3RlciBzdGF0ZSBtYWNo
aW5lIGVycm9yIGNhc2VzCi0gY29tcGxldGUoKSBuby1vcCBiZWhhdmlvdXIsIHJ1biBmb3IgZWFj
aCBldmVudCBpbiB0aGUgbG9vcAotIGFsbCByZXNlcnZlZC9wbGF0Zm9ybSBldmVudCBJRCByYW5n
ZXMgcmVqZWN0ZWQgd2l0aCBJTlZBTElEX1BBUkFNCi0gU1NFIGV2ZW50cyBtYXNrZWQgYXQgYm9v
dCBvbiBhbGwgaGFydHMKLSBsb3dlci1wcmlvcml0eSBoYW5kbGVyIHJlc3VtZSBhZnRlciBoaWdo
ZXItcHJpb3JpdHkgcHJlZW1wdGlvbgotIHJlc3VtZSBhdCBoYW5kbGVyLW1vZGlmaWVkIFNFUEMg
KGRpdmVydCB0ZXN0IHVzaW5nIGEgc21hbGwgYXNzZW1ibHkKICBzdHViIGluIHJpc2N2L3NiaS1h
c20uUykKClZlcmlmaWVkIHdpdGggUUVNVSBhbmQgdW5kZXIgbmVzdGVkIEtWTSB3aXRoIHRoZSBS
SVNDLVYgU0JJIFNTRQppbXBsZW1lbnRhdGlvbi4KCi0tLQp2MjoKIC0gVXNlIHJlZ3MtPnNlcGMg
aW4gZGl2ZXJ0IHRlc3QgaW5zdGVhZCBvZiBtb2RpZnlpbmcgSU5URVJSVVBURURfU0VQQwogLSBS
ZW5hbWUgc3NlX2FyZ19oYXNfaGlnaGVyX3ByaW9yaXR5IHRvIHNzZV9hcmdfaGFzX2xvd2VyX3By
aW9yaXR5KCkKIC0gRml4IFNJRSBiZWluZyByZXN0b3JlZCB3cm9uZ2x5IGV2ZW4gaWYgYSBmYWls
dXJlIGhhcHBlbmVkIGJlZm9yZQogICBzZXR0aW5nIFNJRQogLSBVc2UgYSBjdXN0b20gZWNhbGwg
d3JhcHBlciBmb3IgZGl2ZXJ0IHRlc3QgdGhhdCBzZXQgdDAvdDEgYXMgY2xvYmJlcnMKIC0gVGVz
dHMgYWxsIHJlc2VydmVkIGV2ZW50IGlkIHJhbmdlcyBidXQgbm90IHRoZSBwbGF0IG9uZXMKCkNs
w6ltZW50IEzDqWdlciAoOSk6CiAgcmlzY3Y6IHNiaS1zc2U6IENoZWNrIEVOVFJZX1BDIGFuZCBF
TlRSWV9BUkcgYXR0cmlidXRlcyBhZnRlcgogICAgcmVnaXN0cmF0aW9uCiAgcmlzY3Y6IHNiaS1z
c2U6IFRlc3Qgc3N0YXR1cyBTSUUvU1BJRSBzYXZlIGFuZCByZXN0b3JlIGFjcm9zcyBTU0UKICAg
IGV2ZW50cwogIHJpc2N2OiBzYmktc3NlOiBUZXN0IG11bHRpLWF0dHJpYnV0ZSB3cml0ZSBlcnJv
ciBvcmRlcmluZyBhbmQKICAgIGF0b21pY2l0eQogIHJpc2N2OiBzYmktc3NlOiBUZXN0IGVuYWJs
ZS9kaXNhYmxlIHN0YXRlIG1hY2hpbmUgZXJyb3IgY2FzZXMKICByaXNjdjogc2JpLXNzZTogVGVz
dCBjb21wbGV0ZSBuby1vcCB3aGVuIGV2ZW50IGlzIGVuYWJsZWQgYnV0IG5vdAogICAgcnVubmlu
ZwogIHJpc2N2OiBzYmktc3NlOiBUZXN0IGFsbCByZXNlcnZlZCBldmVudCBJRCByYW5nZXMKICBy
aXNjdjogc2JpLXNzZTogQ2hlY2sgdGhhdCBzb2Z0d2FyZSBldmVudHMgYXJlIG1hc2tlZCBhdCBi
b290IG9uIGFsbAogICAgaGFydHMKICByaXNjdjogc2JpLXNzZTogQ2hlY2sgbG93ZXIgcHJpb3Jp
dHkgaGFuZGxlciByZXN1bWUgYWZ0ZXIgcHJlZW1wdGlvbgogIHJpc2N2OiBzYmktc3NlOiBUZXN0
IHJlc3VtZSBhdCBhIG1vZGlmaWVkIHNlcGMgdmFsdWUKCiBsaWIvcmlzY3YvYXNtL2Nzci5oIHwg
ICAxICsKIGxpYi9yaXNjdi9hc20vc2JpLmggfCAgIDEgKwogbGliL3Jpc2N2L3NiaS5jICAgICB8
ICAgNSArKwogcmlzY3Yvc2JpLWFzbS5TICAgICB8ICAyNyArKysrKysKIHJpc2N2L3NiaS1zc2Uu
YyAgICAgfCAyMTIgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0K
IDUgZmlsZXMgY2hhbmdlZCwgMjQzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgotLSAK
Q2zDqW1lbnQgTMOpZ2VyCgotLSAKa3ZtLXJpc2N2IG1haWxpbmcgbGlzdAprdm0tcmlzY3ZAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2t2bS1yaXNjdgo=

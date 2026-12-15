Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2976A606A33B
	for <kvm-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 16:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ewBps6T3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OtFH0J5Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YTQVxvauExwJYYpcYQxATOANTFKZ5v8rUB3GgL7Ldw4=; b=ewBps6T3oAkzumInteZ8iqxiLB
	JloZMs6Itfpve9J1jLKBcFE8OT0PRrlVWdwyhF9rn29lG9BOgkf3Z6AWl4qtJceldxkhBVQXUXczh
	LCFd3Zf6OLmp4emcl85+PCIyL+utvAjDBtnFKemYtodOCOf1IMsYgkSU1DZ5nEGMYtsHqoIM2PJFQ
	Y6uBO5YZ/cNSHCZM5gipaspHlnjYEqtTeAov3ceYOp+PmkZUDpUemVX471TAswlMsi6NrqyqnspO3
	ZDHF5pfYZ8rkqoaiCA/HGhnDjEkwZD/hck0ygVc5/EM62rRzvnc/oZ39NsPdylfZO0fzYhx2DDTvN
	cMfZO/3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUyD-0000000B70u-3UlL;
	Tue, 15 Dec 2026 16:01:41 +0000
Received: from out-241.mta1.migadu.com ([2001:41d0:203:375::f1] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUy1-0000000B6pm-0FLw
	for kvm-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 16:01:38 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=i6GmONF+INNM2M8MGVSJCaMzTcTx1rnnlSNI/snS4gE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797350486; v=1; x=1797955286;
 b=OtFH0J5Y2wYVbfvhLvkmU5BCzFcwZuTprDP4Hk/Wt6QM1I4zKl6FoxdZwoXr4qG7Y6ICDKFH
 4RcmfJjpwIZT7zxWAkDsReKiHPJGb6JotMuVAUUyg6kE7G3ZwdyTNhgE+2BXahY6PBb57hvb51Y
 2fvZVdqwIN0SSGE6WBcNllWQ=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 809ee4b1f988114f;
	Tue, 15 Dec 2026 16:01:25 +0000
X-Mizu-Trace-ID: 809ee4b1f988114f
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH 0/9] riscv: sbi-sse: extend SSE testsuite coverage
Date: Tue, 15 Dec 2026 17:01:06 +0100
Message-ID: <20261215160117.254207-1-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080131_070508_B262CB62 
X-CRM114-Status: UNSURE (   7.75  )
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
ZXItcHJpb3JpdHkgcHJlZW1wdGlvbgotIHJlc3VtZSBhdCBoYW5kbGVyLW1vZGlmaWVkIElOVEVS
UlVQVEVEX1NFUEMgKGRpdmVydCB0ZXN0IHVzaW5nIGEKICBzbWFsbCBhc3NlbWJseSBzdHViIGlu
IHJpc2N2L3NiaS1hc20uUykKClZlcmlmaWVkIHdpdGggUUVNVSBhbmQgdW5kZXIgbmVzdGVkIEtW
TSB3aXRoIHRoZSBSSVNDLVYgU0JJIFNTRQppbXBsZW1lbnRhdGlvbi4KCkNsw6ltZW50IEzDqWdl
ciAoOSk6CiAgcmlzY3Y6IHNiaS1zc2U6IENoZWNrIEVOVFJZX1BDIGFuZCBFTlRSWV9BUkcgYXR0
cmlidXRlcyBhZnRlcgogICAgcmVnaXN0cmF0aW9uCiAgcmlzY3Y6IHNiaS1zc2U6IFRlc3Qgc3N0
YXR1cyBTSUUvU1BJRSBzYXZlIGFuZCByZXN0b3JlIGFjcm9zcyBTU0UKICAgIGV2ZW50cwogIHJp
c2N2OiBzYmktc3NlOiBUZXN0IG11bHRpLWF0dHJpYnV0ZSB3cml0ZSBlcnJvciBvcmRlcmluZyBh
bmQKICAgIGF0b21pY2l0eQogIHJpc2N2OiBzYmktc3NlOiBUZXN0IGVuYWJsZS9kaXNhYmxlIHN0
YXRlIG1hY2hpbmUgZXJyb3IgY2FzZXMKICByaXNjdjogc2JpLXNzZTogVGVzdCBjb21wbGV0ZSBu
by1vcCB3aGVuIGV2ZW50IGlzIGVuYWJsZWQgYnV0IG5vdAogICAgcnVubmluZwogIHJpc2N2OiBz
Ymktc3NlOiBUZXN0IGFsbCByZXNlcnZlZCBhbmQgcGxhdGZvcm0gZXZlbnQgSUQgcmFuZ2VzCiAg
cmlzY3Y6IHNiaS1zc2U6IENoZWNrIHRoYXQgc29mdHdhcmUgZXZlbnRzIGFyZSBtYXNrZWQgYXQg
Ym9vdCBvbiBhbGwKICAgIGhhcnRzCiAgcmlzY3Y6IHNiaS1zc2U6IENoZWNrIGxvd2VyIHByaW9y
aXR5IGhhbmRsZXIgcmVzdW1lIGFmdGVyIHByZWVtcHRpb24KICByaXNjdjogc2JpLXNzZTogVGVz
dCByZXN1bWUgYXQgaGFuZGxlci1tb2RpZmllZCBJTlRFUlJVUFRFRF9TRVBDCgogbGliL3Jpc2N2
L2FzbS9jc3IuaCB8ICAgMSArCiBsaWIvcmlzY3YvYXNtL3NiaS5oIHwgICAxICsKIGxpYi9yaXNj
di9zYmkuYyAgICAgfCAgIDUgKysKIHJpc2N2L3NiaS1hc20uUyAgICAgfCAgMjggKysrKysrKwog
cmlzY3Yvc2JpLXNzZS5jICAgICB8IDE3NCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrLQogNSBmaWxlcyBjaGFuZ2VkLCAyMDYgaW5zZXJ0aW9ucygrKSwgMyBkZWxl
dGlvbnMoLSkKCi0tIApDbMOpbWVudCBMw6lnZXIKCi0tIAprdm0tcmlzY3YgbWFpbGluZyBsaXN0
Cmt2bS1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8va3ZtLXJpc2N2Cg==

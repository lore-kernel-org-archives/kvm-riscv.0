Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D06606A33E
	for <kvm-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 15:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wLG7MrHt;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RYkepJ4o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b7BV/2vYA9/2wXWS+eP8BATH/JFKJXfHjKxgNPzt0UQ=; b=wLG7MrHt8zli6oqWyilOrry8jo
	P6Oz8EhVvzKbsNMCpXsSUody51iAB7tbgsVoWabcjwzmLy/ua5WqT29rUbfmJeb9540qiieHc18mf
	jmRGO1oHky9Gc1H20buD1s56wToek/nOiNtrKRW+0iUVAAluSspqv8FNb3VG+14joTJL779O9ZAiV
	UV0q8xTDDtAs+A+D6WjFluL7u9JL/sMZhAJ5yrNG09hD89+YLoqD+HEDCiObHMWmpy6MYIPYw3VQX
	uvzi0shJc5IIJ/yz3wmNkbl3r4A2c4z2iZ7blMTG5oc79aQp2DRn7oDt9hOcjWS2CeJuA4O8uoQrk
	y9pt/x/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpb-00000002u1r-2B5g;
	Fri, 18 Dec 2026 15:25:15 +0000
Received: from out-70.mta0.migadu.com ([2001:41d0:1004:224b::46] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpY-00000002txz-1WbF
	for kvm-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 15:25:13 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=ZqzOOEaxjOJddyTdI+cCQ54mZK2t/E+7iBPOE1t4syA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607510; v=1; x=1798212310;
 b=RYkepJ4oGCqpuEKKtrz95/K/FPq21/2TeiiiO4EpX2J4MDjkPnvEyT5Wdn8E4n/PVnvm6vDn
 XNjH5rkHpr7F1OWzlLiZnZzP4W/BwiMpMbfBWFZxYrW8PFCB6CWDBGbT6Bb37ZKrYJJN4Molykc
 zS68WPYWlQqzN7noVDTgEDcA=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 8285f7ac7c1f0b9b;
	Fri, 18 Dec 2026 15:25:09 +0000
X-Mizu-Trace-ID: 8285f7ac7c1f0b9b
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 7/9] riscv: sbi-sse: Check that software events are masked at boot on all harts
Date: Fri, 18 Dec 2026 16:24:43 +0100
Message-ID: <20261218152445.465486-8-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218152445.465486-1-clement.leger@linux.dev>
References: <20261218152445.465486-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_072512_541781_5D9B3D77 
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIFNCSSBzcGVjaWZpY2F0aW9uIHN0YXRlcyB0aGF0IHNvZnR3YXJlIGV2ZW50cyBhcmUgbWFz
a2VkIGluaXRpYWxseQpvbiBhbGwgaGFydHMuIFZlcmlmeSB0aGlzIG9uIGV2ZXJ5IGhhcnQgYnkg
Y2FsbGluZyBzYmlfc3NlX2hhcnRfbWFzaygpCmZyb20gc3NlX3NlY29uZGFyeV9ib290X2FuZF91
bm1hc2soKSAod2hpY2ggcnVucyBvbiBhbGwgaGFydHMgdmlhCm9uX2NwdXMoKSkgYW5kIGV4cGVj
dGluZyBTQklfRVJSX0FMUkVBRFlfU1RPUFBFRCBiZWZvcmUgdW5tYXNraW5nLgoKU2lnbmVkLW9m
Zi1ieTogQ2zDqW1lbnQgTMOpZ2VyIDxjbGVtZW50LmxlZ2VyQGxpbnV4LmRldj4KLS0tCiByaXNj
di9zYmktc3NlLmMgfCA1ICsrKysrCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspCgpk
aWZmIC0tZ2l0IGEvcmlzY3Yvc2JpLXNzZS5jIGIvcmlzY3Yvc2JpLXNzZS5jCmluZGV4IDQ4Yjdl
ODI0Li40NjYxZmRlYyAxMDA2NDQKLS0tIGEvcmlzY3Yvc2JpLXNzZS5jCisrKyBiL3Jpc2N2L3Ni
aS1zc2UuYwpAQCAtMTI2OSw2ICsxMjY5LDExIEBAIHN0YXRpYyB2b2lkIHNzZV9jaGVja19ldmVu
dF9hdmFpbGFiaWxpdHkodWludDMyX3QgZXZlbnRfaWQsIGJvb2wgKmNhbl9pbmplY3QsIGJvCiAK
IHN0YXRpYyB2b2lkIHNzZV9zZWNvbmRhcnlfYm9vdF9hbmRfdW5tYXNrKHZvaWQgKmRhdGEpCiB7
CisJc3RydWN0IHNiaXJldCByZXQ7CisKKwlyZXQgPSBzYmlfc3NlX2hhcnRfbWFzaygpOworCXNi
aXJldF9yZXBvcnRfZXJyb3IoJnJldCwgU0JJX0VSUl9BTFJFQURZX1NUT1BQRUQsICJoYXJ0IG1h
c2tlZCBhdCBib290Iik7CisKIAlzYmlfc3NlX2hhcnRfdW5tYXNrKCk7CiB9CiAKLS0gCjIuNTUu
MAoKCi0tIAprdm0tcmlzY3YgbWFpbGluZyBsaXN0Cmt2bS1yaXNjdkBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8va3ZtLXJpc2N2
Cg==

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D7560A3803
	for <kvm-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 14:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ajE0i1WF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PVmiGJTM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vP4vMQ0UnANlcbWI9Sp0a9qWAsUkbWLzUxhBQa8Molo=; b=ajE0i1WFfbd6EKjeRakgpcbqBV
	qiMaDCIERBu7YGGVVvOPlDP6bJWMCup+JKpLNVq7PjOkKjqj4TlJt7akHjLq3rpETBNXpO1nTi1x0
	Ts/7OtRbMv+uBvE4TErHeN+CvfWIFYRkpVZ5DKFz2Uv5SpAs06l9QlpTVWBcuYySr/U8CzvIsYFfb
	Z0vnQv4XscM3SAgbNcHigYc05ToIJWJYY9Q8l1nmFQhWDZzEbQ6BCkUDx6WKnkTdrFh0sl+HiWCpT
	1w8jRsG38rx7QKSoUKi2MM1XlBGXasp+cYhRppMTrBAco6esA5m0wV08U93N6XxCoMyyRz27d7EWQ
	WsoJFI2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHZd-00000006I7t-2JXf;
	Sun, 20 Dec 2026 14:07:41 +0000
Received: from out-240.mta1.migadu.com ([2001:41d0:203:375::f0] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHZZ-00000006I3U-0tLu
	for kvm-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 14:07:40 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=ZmyzGvAJfUw1FyM6/AMk3n76FZ45j/PjDz5B9UphMcA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775655; v=1; x=1798380455;
 b=PVmiGJTMyf6TKHKd5zwTcG2wLlxVrH3/pSWAWvB0KVe11hV8rmLKhyeRafVvtRbAk7iJ2LOu
 4yWqvtIEUnrS2sP712pmcOkyc/jSnFlhh2TSTdfSjM6vHyYvacJ7cFf5DxpB+HmosRQYgO0n7HP
 VBFa0SL5vg3LiJ+RxkLhbcWc=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 744ee17a3459a294;
	Sun, 20 Dec 2026 14:07:35 +0000
X-Mizu-Trace-ID: 744ee17a3459a294
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: linux-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Anup Patel <anup@brainfault.org>
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Atish Patra <atish.patra@linux.dev>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [PATCH 3/7] RISCV: KVM: add vcpu_post_init hook for SBI extensions
Date: Sun, 20 Dec 2026 15:07:21 +0100
Message-ID: <20261220140727.1258131-4-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220140727.1258131-1-clement.leger@linux.dev>
References: <20261220140727.1258131-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_060737_613836_667AB16C 
X-CRM114-Status: GOOD (  12.63  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIFNCSSBleHRlbnNpb24gZnJhbWV3b3JrIHdhbGtzIHRoZSBzYmlfZXh0W10gdGFibGUgdG8g
Y2FsbCB0aGUKcGVyLXZDUFUgaG9va3MsIGJ1dCBpdCBoYXMgbm8gaG9vayBmb3IgdGhlIHBvaW50
IHdoZXJlIHRoZSB2Q1BVCmNvbmZpZ3VyYXRpb24gaXMgZnJvemVuIGF0IHRoZSBmaXJzdCBydW4u
CgpBZGQgYW4gb3B0aW9uYWwgdmNwdV9wb3N0X2luaXQgaG9vaywgY2FsbGVkIGZyb20Ka3ZtX3Jp
c2N2X3ZjcHVfY29uZmlnX3Jhbl9vbmNlKCkgYWZ0ZXIga3ZtX3Jpc2N2X3ZjcHVfc2JpX3ZhbGlk
YXRlKCksCndoZW4gdGhlIElTQSBhbmQgdGhlIFNCSSBleHRlbnNpb24gc3RhdGUgY2FuIG5vIGxv
bmdlciBjaGFuZ2UuCgpTaWduZWQtb2ZmLWJ5OiBDbMOpbWVudCBMw6lnZXIgPGNsZW1lbnQubGVn
ZXJAbGludXguZGV2PgotLS0KIGFyY2gvcmlzY3YvaW5jbHVkZS9hc20va3ZtX3ZjcHVfc2JpLmgg
fCAgNyArKysrKysrCiBhcmNoL3Jpc2N2L2t2bS92Y3B1X2NvbmZpZy5jICAgICAgICAgIHwgIDEg
KwogYXJjaC9yaXNjdi9rdm0vdmNwdV9zYmkuYyAgICAgICAgICAgICB8IDEyICsrKysrKysrKysr
KwogMyBmaWxlcyBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvYXJjaC9y
aXNjdi9pbmNsdWRlL2FzbS9rdm1fdmNwdV9zYmkuaCBiL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20v
a3ZtX3ZjcHVfc2JpLmgKaW5kZXggZjhlZjUyNTg5YjM0Li43NGVhNGIwZDhlOTIgMTAwNjQ0Ci0t
LSBhL2FyY2gvcmlzY3YvaW5jbHVkZS9hc20va3ZtX3ZjcHVfc2JpLmgKKysrIGIvYXJjaC9yaXNj
di9pbmNsdWRlL2FzbS9rdm1fdmNwdV9zYmkuaApAQCAtNjUsNiArNjUsMTIgQEAgc3RydWN0IGt2
bV92Y3B1X3NiaV9leHRlbnNpb24gewogCS8qIEFsbG93IHRoZSBleHRlbnNpb24gdG8gY29ycmVj
dCBpdHMgcGFyYW1ldGVycyBiZWZvcmUgdGhlIGZpcnN0IHJ1biAqLwogCXZvaWQgKCp2YWxpZGF0
ZSkoc3RydWN0IGt2bV92Y3B1ICp2Y3B1KTsKIAorCS8qCisJICogQ2FsbGVkIG9uY2UgYXQgdGhl
IGZpcnN0IHJ1biwgd2hlbiB0aGUgdmNwdSBjb25maWd1cmF0aW9uIChJU0EsCisJICogU0JJIGV4
dGVuc2lvbiBzdGF0ZSkgaXMgZnJvemVuIGFuZCBjYW5ub3QgY2hhbmdlIGFueW1vcmUuCisJICov
CisJdm9pZCAoKnZjcHVfcG9zdF9pbml0KShzdHJ1Y3Qga3ZtX3ZjcHUgKnZjcHUpOworCiAJLyoK
IAkgKiBHbG9iYWwgaW5pdC9leGl0IGZ1bmN0aW9ucyBjYWxsZWQgb25jZSBkdXJpbmcgS1ZNIGlu
aXQvdGVhcmRvd24uCiAJICogVGhlc2UgbWlnaHQgYmUgdXNlZCBpZiB0aGUgU0JJIGV4dGVuc2lv
bnMgbmVlZCB0byBhbGxvY2F0ZSBvcgpAQCAtMTE1LDYgKzEyMSw3IEBAIHZvaWQga3ZtX3Jpc2N2
X3ZjcHVfc2JpX2luaXQoc3RydWN0IGt2bV92Y3B1ICp2Y3B1KTsKIHZvaWQga3ZtX3Jpc2N2X3Zj
cHVfc2JpX2RlaW5pdChzdHJ1Y3Qga3ZtX3ZjcHUgKnZjcHUpOwogdm9pZCBrdm1fcmlzY3ZfdmNw
dV9zYmlfcmVzZXQoc3RydWN0IGt2bV92Y3B1ICp2Y3B1KTsKIHZvaWQga3ZtX3Jpc2N2X3ZjcHVf
c2JpX3ZhbGlkYXRlKHN0cnVjdCBrdm1fdmNwdSAqdmNwdSk7Cit2b2lkIGt2bV9yaXNjdl92Y3B1
X3NiaV9wb3N0X2luaXQoc3RydWN0IGt2bV92Y3B1ICp2Y3B1KTsKIGludCBrdm1fcmlzY3Zfc2Jp
X2V4dF9pbml0KHZvaWQpOwogdm9pZCBrdm1fcmlzY3Zfc2JpX2V4dF9leGl0KHZvaWQpOwogaW50
IGt2bV9yaXNjdl9zYmlfZXh0X2luaXRfdm0oc3RydWN0IGt2bSAqa3ZtKTsKZGlmZiAtLWdpdCBh
L2FyY2gvcmlzY3Yva3ZtL3ZjcHVfY29uZmlnLmMgYi9hcmNoL3Jpc2N2L2t2bS92Y3B1X2NvbmZp
Zy5jCmluZGV4IDliOGU0ZjFmMTJmNC4uMWI4NmE3ZDkzMThhIDEwMDY0NAotLS0gYS9hcmNoL3Jp
c2N2L2t2bS92Y3B1X2NvbmZpZy5jCisrKyBiL2FyY2gvcmlzY3Yva3ZtL3ZjcHVfY29uZmlnLmMK
QEAgLTcxLDYgKzcxLDcgQEAgdm9pZCBrdm1fcmlzY3ZfdmNwdV9jb25maWdfcmFuX29uY2Uoc3Ry
dWN0IGt2bV92Y3B1ICp2Y3B1KQogCQljZmctPmhlZGVsZWcgJj0gfkJJVChFWENfQlJFQUtQT0lO
VCk7CiAKIAlrdm1fcmlzY3ZfdmNwdV9zYmlfdmFsaWRhdGUodmNwdSk7CisJa3ZtX3Jpc2N2X3Zj
cHVfc2JpX3Bvc3RfaW5pdCh2Y3B1KTsKIH0KIAogdm9pZCBrdm1fcmlzY3ZfdmNwdV9jb25maWdf
bG9hZChzdHJ1Y3Qga3ZtX3ZjcHUgKnZjcHUpCmRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2t2bS92
Y3B1X3NiaS5jIGIvYXJjaC9yaXNjdi9rdm0vdmNwdV9zYmkuYwppbmRleCA2ZGUyNDZkMjIzOTgu
LjVjMDY1ZmE3MDFlMiAxMDA2NDQKLS0tIGEvYXJjaC9yaXNjdi9rdm0vdmNwdV9zYmkuYworKysg
Yi9hcmNoL3Jpc2N2L2t2bS92Y3B1X3NiaS5jCkBAIC03NTQsNiArNzU0LDE4IEBAIHZvaWQga3Zt
X3Jpc2N2X3ZjcHVfc2JpX3ZhbGlkYXRlKHN0cnVjdCBrdm1fdmNwdSAqdmNwdSkKIAl9CiB9CiAK
K3ZvaWQga3ZtX3Jpc2N2X3ZjcHVfc2JpX3Bvc3RfaW5pdChzdHJ1Y3Qga3ZtX3ZjcHUgKnZjcHUp
Cit7CisJaW50IGk7CisKKwlmb3IgKGkgPSAwOyBpIDwgQVJSQVlfU0laRShzYmlfZXh0KTsgaSsr
KSB7CisJCWNvbnN0IHN0cnVjdCBrdm1fdmNwdV9zYmlfZXh0ZW5zaW9uICpleHQgPSBzYmlfZXh0
W2ldLmV4dF9wdHI7CisKKwkJaWYgKGV4dC0+dmNwdV9wb3N0X2luaXQpCisJCQlleHQtPnZjcHVf
cG9zdF9pbml0KHZjcHUpOworCX0KK30KKwogaW50IGt2bV9yaXNjdl9zYmlfZXh0X2luaXQodm9p
ZCkKIHsKIAlpbnQgaSwgcmV0OwotLSAKMi41NS4wCgoKLS0gCmt2bS1yaXNjdiBtYWlsaW5nIGxp
c3QKa3ZtLXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9rdm0tcmlzY3YK

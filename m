Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747AA606A325
	for <kvm-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 14:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1NGS4bWR;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ki0M0lrp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NuCfQoz0lGIgWTXc/BggoDseOBqweW05mBNtNTiH5aU=; b=1NGS4bWRpRMbwTqZGYGPZEvWzw
	w1rh1Yzs7qvGej863T1jbgGGo06iarDFBXtFv6Rf9bTvSkgIG+LwLkOGzzuIZs+ODuz3MvaAKPBzq
	3TNXl+Ed0Z80im+1Cs2is257xjhp5YyLsRxYsdHt4JvBQbulolE2KNLjpbP8ZoRes4sWV4Ay4PUev
	YIbYi8A2qzx8KDJRSk375jp0VWkaSGDQzjUgAIfyqdL3qfYC+hx5/McAMqgQJtrpFmWcGVDYEQmOH
	lrHfbOWfZi9UxiHXcA5tb4fi4wZMwWYR6oe+St0CQyjSOA6mG2m/eZq0iT+uviOfHOvwyaB+aBDdW
	7hpl5cZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHZg-00000006I9P-0UeA;
	Sun, 20 Dec 2026 14:07:44 +0000
Received: from out-232.mta1.migadu.com ([2001:41d0:203:375::e8] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHZZ-00000006I3E-3cLK
	for kvm-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 14:07:40 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=b2/CopvDwT4AvbRhgzy+N5RR3gpFFV55oS5OKxDDkWE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775653; v=1; x=1798380453;
 b=Ki0M0lrpJwzVmQI7qaxocW74vowBLQNJIzwBLtbCUnerBQA4hwUGej7vD1SNJfm+qUXpl+O8
 A4SzxDF1j3Z6xnWRPpKNrYtQHoPS/JrJgOjAC1km+LjkfAzBzZ/5qEyjGAJm4uWUnI0qW46o9Tv
 r7agIuixZNEei8EoBIgD6u9U=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 9fb25240eee3fefc;
	Sun, 20 Dec 2026 14:07:33 +0000
X-Mizu-Trace-ID: 9fb25240eee3fefc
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
Subject: [PATCH 1/7] RISCV: KVM: run vcpu reset in sleepable process context
Date: Sun, 20 Dec 2026 15:07:19 +0100
Message-ID: <20261220140727.1258131-2-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220140727.1258131-1-clement.leger@linux.dev>
References: <20261220140727.1258131-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_060738_038207_09C96975 
X-CRM114-Status: GOOD (  13.81  )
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

a3ZtX3Jpc2N2X3Jlc2V0X3ZjcHUoKSByYW4gdGhlIHdob2xlIHJlc2V0IHdpdGggcHJlZW1wdGlv
biBkaXNhYmxlZCB0bwphdm9pZCByYWNpbmcgd2l0aCBrdm1fc2NoZWRfb3V0KCkva3ZtX3NjaGVk
X2luKCkuIFNvbWUgcmVzZXQgc3RlcHMgY2FuCnNsZWVwIHRob3VnaDogdGhlIFBNVSByZXNldCBy
ZWxlYXNlcyBwZXJmIGV2ZW50cywgd2hpY2ggdGFrZXMgYSBtdXRleCwKYW5kIHRoZSBTQkkgU1NF
IHJlc2V0IHdpbGwgdXNlIGxvY2tzIGFzIHdlbGwuCgpVc2UgdmNwdV9wdXQoKS92Y3B1X2xvYWQo
KSBpbnN0ZWFkLiBUaGV5IGFsc28gdW5yZWdpc3RlciBhbmQgcmVnaXN0ZXIKdGhlIHByZWVtcHQg
bm90aWZpZXIsIHNvIHRoZSByZXNldCBjYW4gbm93IHNsZWVwIHNhZmVseS4gTm8gb3RoZXIKdGhy
ZWFkIGNhbiBydW4gdGhlIHZjcHUgd2hpbGUgaXQgaXMgZGV0YWNoZWQ6IEtWTV9SVU4gYW5kIHRo
ZSB2Y3B1CmlvY3RscyBob2xkIHZjcHUtPm11dGV4LCBhbmQgS1ZNX0NSRUFURV9WQ1BVIGhvbGRz
IGt2bS0+bG9jayB1bnRpbCB0aGUKdmNwdSBpcyB2aXNpYmxlLgoKQWxzbyBoYW5kbGUgS1ZNX01Q
X1NUQVRFX0lOSVRfUkVDRUlWRUQgb3V0c2lkZSBvZiBtcF9zdGF0ZV9sb2NrIGluCmt2bV9hcmNo
X3ZjcHVfaW9jdGxfc2V0X21wc3RhdGUoKS4gVGhlIHJlc2V0IG1heSBzbGVlcCBub3csIGFuZCB0
aGlzCnBhdGggZG9lcyBub3QgcmVhZCBvciB3cml0ZSB2Y3B1LT5hcmNoLm1wX3N0YXRlIHNvIGl0
IGlzIHNhZmUgdG8gbW92ZQppdCBvdXRzaWRlIG9mIHRoZSBsb2NrZWQgc2VjdGlvbi4KCldpdGgg
Q09ORklHX0RFQlVHX0FUT01JQ19TTEVFUD15LCB0aGUga2VybmVsIGJlZm9yZSB0aGlzIHBhdGNo
IHJlcG9ydHMKdGhlIGZvbGxvd2luZyB3aGVuIHRoZSByZXNldCBydW5zIGFuZCBhIFBNVSBjb3Vu
dGVyIGlzIGluaXRpYWxpemVkOgoKICBCVUc6IHNsZWVwaW5nIGZ1bmN0aW9uIGNhbGxlZCBmcm9t
IGludmFsaWQgY29udGV4dCBhdCBrZXJuZWwvbG9ja2luZy9tdXRleC5jOjMxNgogIGluX2F0b21p
YygpOiAxLCBpcnFzX2Rpc2FibGVkKCk6IDAsIG5vbl9ibG9jazogMCwgcGlkOiAxMjUsIG5hbWU6
IGt2bS12Y3B1LTEKICBwcmVlbXB0X2NvdW50OiAxLCBleHBlY3RlZDogMAogIENQVTogMCBVSUQ6
IDAgUElEOiAxMjUgQ29tbToga3ZtLXZjcHUtMSBOb3QgdGFpbnRlZCA3LjQuMC1yYzYtMDAwMTEt
ZzFkYzZjNmRkMDU2OCAjMTI0IFBSRUVNUFQobGF6eSkKICBIYXJkd2FyZSBuYW1lOiByaXNjdi12
aXJ0aW8scWVtdSAoRFQpCiAgQ2FsbCBUcmFjZToKICBbPGZmZmZmZmZmODAwN2ZhNTI+XSBfX21p
Z2h0X3Jlc2NoZWQrMHgxMWUvMHgxMmEKICBbPGZmZmZmZmZmODAwN2ZhOGU+XSBfX21pZ2h0X3Ns
ZWVwKzB4MzAvMHg2NgogIFs8ZmZmZmZmZmY4MGM3NWUyNj5dIG11dGV4X2xvY2srMHgyMC8weDVj
CiAgWzxmZmZmZmZmZjgwMjFkMDE0Pl0gcGVyZl9ldmVudF9jdHhfbG9ja19uZXN0ZWQuaXNyYS4w
KzB4NjAvMHhjYQogIFs8ZmZmZmZmZmY4MDIxZGFkOD5dIHBlcmZfZXZlbnRfZGlzYWJsZSsweDEy
LzB4NzAKICBbPGZmZmZmZmZmODAwNDBhNWE+XSBrdm1fcmlzY3ZfdmNwdV9wbXVfZGVpbml0LnBh
cnQuMCsweDZjLzB4MTMyCiAgWzxmZmZmZmZmZjgwMDQxYmM2Pl0ga3ZtX3Jpc2N2X3ZjcHVfcG11
X3Jlc2V0KzB4MTYvMHg0MAogIFs8ZmZmZmZmZmY4MDAzY2Q0Nj5dIGt2bV9yaXNjdl9yZXNldF92
Y3B1KzB4MTFlLzB4MThjCiAgWzxmZmZmZmZmZjgwMDNkMjcyPl0ga3ZtX2FyY2hfdmNwdV9pb2N0
bF9ydW4rMHgzOGEvMHg2YjAKICBbPGZmZmZmZmZmODAwMmE4ZjA+XSBrdm1fdmNwdV9pb2N0bCsw
eDI4OC8weDg0NgoKU2lnbmVkLW9mZi1ieTogQ2zDqW1lbnQgTMOpZ2VyIDxjbGVtZW50LmxlZ2Vy
QGxpbnV4LmRldj4KLS0tCiBhcmNoL3Jpc2N2L2t2bS92Y3B1LmMgfCAyNyArKysrKysrKysrKy0t
LS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCAxNiBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2t2bS92Y3B1LmMgYi9hcmNoL3Jpc2N2
L2t2bS92Y3B1LmMKaW5kZXggNTcwYjY4NjRlOTRjLi5hYzNjNWFmYmVmZTcgMTAwNjQ0Ci0tLSBh
L2FyY2gvcmlzY3Yva3ZtL3ZjcHUuYworKysgYi9hcmNoL3Jpc2N2L2t2bS92Y3B1LmMKQEAgLTk1
LDE1ICs5NSw5IEBAIHN0YXRpYyB2b2lkIGt2bV9yaXNjdl9yZXNldF92Y3B1KHN0cnVjdCBrdm1f
dmNwdSAqdmNwdSwgYm9vbCBrdm1fc2JpX3Jlc2V0KQogCXVuc2lnbmVkIGxvbmcgZmxhZ3M7CiAJ
Ym9vbCBsb2FkZWQ7CiAKLQkvKioKLQkgKiBUaGUgcHJlZW1wdGlvbiBzaG91bGQgYmUgZGlzYWJs
ZWQgaGVyZSBiZWNhdXNlIGl0IHJhY2VzIHdpdGgKLQkgKiBrdm1fc2NoZWRfb3V0L2t2bV9zY2hl
ZF9pbihjYWxsZWQgZnJvbSBwcmVlbXB0IG5vdGlmaWVycykgd2hpY2gKLQkgKiBhbHNvIGNhbGxz
IHZjcHVfbG9hZC9wdXQuCi0JICovCi0JZ2V0X2NwdSgpOwotCWxvYWRlZCA9ICh2Y3B1LT5jcHUg
IT0gLTEpOworCWxvYWRlZCA9IChrdm1fZ2V0X3J1bm5pbmdfdmNwdSgpID09IHZjcHUpOwogCWlm
IChsb2FkZWQpCi0JCWt2bV9hcmNoX3ZjcHVfcHV0KHZjcHUpOworCQl2Y3B1X3B1dCh2Y3B1KTsK
IAogCXZjcHUtPmFyY2gubGFzdF9leGl0X2NwdSA9IC0xOwogCkBAIC0xMzIsOCArMTI2LDcgQEAg
c3RhdGljIHZvaWQga3ZtX3Jpc2N2X3Jlc2V0X3ZjcHUoc3RydWN0IGt2bV92Y3B1ICp2Y3B1LCBi
b29sIGt2bV9zYmlfcmVzZXQpCiAKIAkvKiBSZXNldCB0aGUgZ3Vlc3QgQ1NScyBmb3IgaG90cGx1
ZyB1c2VjYXNlICovCiAJaWYgKGxvYWRlZCkKLQkJa3ZtX2FyY2hfdmNwdV9sb2FkKHZjcHUsIHNt
cF9wcm9jZXNzb3JfaWQoKSk7Ci0JcHV0X2NwdSgpOworCQl2Y3B1X2xvYWQodmNwdSk7CiB9CiAK
IGludCBrdm1fYXJjaF92Y3B1X3ByZWNyZWF0ZShzdHJ1Y3Qga3ZtICprdm0sIHVuc2lnbmVkIGlu
dCBpZCkKQEAgLTU0Nyw2ICs1NDAsMTQgQEAgaW50IGt2bV9hcmNoX3ZjcHVfaW9jdGxfc2V0X21w
c3RhdGUoc3RydWN0IGt2bV92Y3B1ICp2Y3B1LAogewogCWludCByZXQgPSAwOwogCisJaWYgKG1w
X3N0YXRlLT5tcF9zdGF0ZSA9PSBLVk1fTVBfU1RBVEVfSU5JVF9SRUNFSVZFRCkgeworCQlpZiAo
IXZjcHUtPmt2bS0+YXJjaC5tcF9zdGF0ZV9yZXNldCkKKwkJCXJldHVybiAtRUlOVkFMOworCisJ
CWt2bV9yaXNjdl9yZXNldF92Y3B1KHZjcHUsIGZhbHNlKTsKKwkJcmV0dXJuIDA7CisJfQorCiAJ
c3Bpbl9sb2NrKCZ2Y3B1LT5hcmNoLm1wX3N0YXRlX2xvY2spOwogCiAJc3dpdGNoIChtcF9zdGF0
ZS0+bXBfc3RhdGUpIHsKQEAgLTU1NiwxMiArNTU3LDYgQEAgaW50IGt2bV9hcmNoX3ZjcHVfaW9j
dGxfc2V0X21wc3RhdGUoc3RydWN0IGt2bV92Y3B1ICp2Y3B1LAogCWNhc2UgS1ZNX01QX1NUQVRF
X1NUT1BQRUQ6CiAJCV9fa3ZtX3Jpc2N2X3ZjcHVfcG93ZXJfb2ZmKHZjcHUpOwogCQlicmVhazsK
LQljYXNlIEtWTV9NUF9TVEFURV9JTklUX1JFQ0VJVkVEOgotCQlpZiAodmNwdS0+a3ZtLT5hcmNo
Lm1wX3N0YXRlX3Jlc2V0KQotCQkJa3ZtX3Jpc2N2X3Jlc2V0X3ZjcHUodmNwdSwgZmFsc2UpOwot
CQllbHNlCi0JCQlyZXQgPSAtRUlOVkFMOwotCQlicmVhazsKIAlkZWZhdWx0OgogCQlyZXQgPSAt
RUlOVkFMOwogCX0KLS0gCjIuNTUuMAoKCi0tIAprdm0tcmlzY3YgbWFpbGluZyBsaXN0Cmt2bS1y
aXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8va3ZtLXJpc2N2Cg==

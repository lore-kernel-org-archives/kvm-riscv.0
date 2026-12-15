Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108B1606A321
	for <kvm-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 16:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EYnKCupt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Ye7cGeuI;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gg0fPWWL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cWGiEPShUpSXfZ24I0f5G2dip/Q/w1uq57eIkGaxVIM=; b=EYnKCuptV0vVMdoHiJDRatx4iB
	nAkSNLwTDobfTYUi5ITLurWm7eQyZGjIBP0TUYRacCKzXfmJ+v5eH1UOO121lwjTuzZkGkvWmkNNG
	zOUYvY0SB+QrxbfI/6tuP26KOhnJM8bjvxseVUvoJYZ6g/yEH5GhZIAIUVWwhGKmFfVBo8xdczdj8
	yfZ2QRUo8du0KDEQx1ureNPTCRZCIBc8NdQXqUxC1B0PIonwL19WFCj0OSzBid+z2opXV8PU9pHL1
	UKNuBB2pQSx1ucmmZyv0M4PP0N5619DjHg7kRgbDHzATg66McISa0V1xuqRF55FBtG2UlONuTwyC2
	9cW7FZBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUyS-0000000B7Hl-3FcS;
	Tue, 15 Dec 2026 16:01:56 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUyS-0000000B7H1-08Zg
	for kvm-riscv@bombadil.infradead.org;
	Tue, 15 Dec 2026 16:01:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=1aHFB41z2ko9hEw22zXipZoODa8Mx1UtPp+htKtBjFA=; b=Ye7cGeuIIwhTXF2ESniCj0z0Ij
	pjFHY8T6CJfzTffMMD1zH/aaKLpljEkbmw9v4XpwlnhYmdfi583LeKVRLFpTfmyGonNQiWDbRKLL6
	mUV8pTwMdnDvLzmf2KjSpn/buwMFYAe5+TKdoW+VUsih0WNloI0e3heDgnGNv2WhIAkPI0tzYvqzQ
	pm2CNQeykDW7nVouk4y5BMuPfZ2H9W6aqqRG67sGXvQ0ESe84UpaH7A2GZmx4uMkRuKU+daXZb4PN
	e8O0k3gZ4XO7opHIOCEnUPxoPrHeSioNdB43Rv2RXDq4KaLSS0P51KRLEu1vWFC/i9TPWqV1aTRz7
	Rj39CKuA==;
Received: from out-108.mta0.migadu.com ([91.218.175.108] helo=mta0.migadu.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUyK-00000005liF-1Rw8
	for kvm-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 16:01:54 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=mlWG3RF8ZTGzK1XG/EpqrITi6NCpqfhjMA08pzwR32I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797350502; v=1; x=1797955302;
 b=Gg0fPWWLhNaw1iMdDXu/5+DMNG/HNTjLOHhtxTGu3d5YoExXWt1T1kLLlnoAtebonDly/gv7
 Z61ro1jsgrY3hLcXKNwD2LTEcbj1s2m1CirEDfRIRsw0STbCUpoueoeiL/7XJcurHe+/9OjjXZB
 KYwfdgNDezz57qtql99nkxEk=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 444864a12b210e49;
	Tue, 15 Dec 2026 16:01:42 +0000
X-Mizu-Trace-ID: 444864a12b210e49
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH 8/9] riscv: sbi-sse: Check lower priority handler resume after preemption
Date: Tue, 15 Dec 2026 17:01:14 +0100
Message-ID: <20261215160117.254207-9-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215160117.254207-1-clement.leger@linux.dev>
References: <20261215160117.254207-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_160148_797853_EDF1F178 
X-CRM114-Status: UNSURE (   8.82  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.9 (/)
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

V2hlbiBhIGhpZ2hlciBwcmlvcml0eSBldmVudCBwcmVlbXB0cyBhIHJ1bm5pbmcgaGFuZGxlciwg
dGhlIGxvd2VyCnByaW9yaXR5IGhhbmRsZXIgbXVzdCBiZSByZXN1bWVkIG9uY2UgdGhlIGhpZ2hl
ciBwcmlvcml0eSBldmVudApjb21wbGV0ZXMuIFJlY29yZCB0aGlzIGluIHRoZSBoaWdoLXByaW9y
aXR5IHRlc3QgaGFuZGxlciB3aXRoIGEgbmV3CnJlc3VtZWQgZmxhZywgYW5kIGNoZWNrIGl0IGZv
ciBldmVyeSBhcmd1bWVudCB3aG9zZSBuZXh0IGV2ZW50IGhhcyBhCnN0cmljdGx5IGhpZ2hlciBw
cmlvcml0eSAobG93ZXIgcHJpb3JpdHkgdmFsdWUsIG9yIGVxdWFsIHByaW9yaXR5CndpdGggYSBs
b3dlciBldmVudCBJRCkgaW5zdGVhZCBvZiByZWx5aW5nIG9uIHRoZSBoYW5kbGVyIGFkZHJlc3Mu
CgpTaWduZWQtb2ZmLWJ5OiBDbMOpbWVudCBMw6lnZXIgPGNsZW1lbnQubGVnZXJAbGludXguZGV2
PgotLS0KIHJpc2N2L3NiaS1zc2UuYyB8IDE2ICsrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFu
Z2VkLCAxNiBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvcmlzY3Yvc2JpLXNzZS5jIGIvcmlz
Y3Yvc2JpLXNzZS5jCmluZGV4IDEwY2MxODI1Li45OTgwOGU5NyAxMDA2NDQKLS0tIGEvcmlzY3Yv
c2JpLXNzZS5jCisrKyBiL3Jpc2N2L3NiaS1zc2UuYwpAQCAtOTYxLDEyICs5NjEsMjIgQEAgZXJy
Ogogc3RydWN0IHByaW9yaXR5X3Rlc3RfYXJnIHsKIAl1aW50MzJfdCBldmVudF9pZDsKIAlib29s
IGNhbGxlZDsKKwlib29sIHJlc3VtZWQ7CiAJdTMyIHByaW87CiAJZW51bSBzYmlfc3NlX3N0YXRl
IHN0YXRlOyAvKiBVc2VkIGZvciBlcnJvciBoYW5kbGluZyAqLwogCXN0cnVjdCBwcmlvcml0eV90
ZXN0X2FyZyAqbmV4dF9ldmVudF9hcmc7CiAJdm9pZCAoKmNoZWNrX2Z1bmMpKHN0cnVjdCBwcmlv
cml0eV90ZXN0X2FyZyAqYXJnKTsKIH07CiAKK3N0YXRpYyBib29sIHNzZV9hcmdfaGFzX2hpZ2hl
cl9wcmlvcml0eShzdHJ1Y3QgcHJpb3JpdHlfdGVzdF9hcmcgKmEsCisJCQkJCXN0cnVjdCBwcmlv
cml0eV90ZXN0X2FyZyAqYikKK3sKKwlpZiAoYS0+cHJpbyAhPSBiLT5wcmlvKQorCQlyZXR1cm4g
Yi0+cHJpbyA8IGEtPnByaW87CisJcmV0dXJuIGItPmV2ZW50X2lkIDwgYS0+ZXZlbnRfaWQ7Cit9
CisKKwogc3RhdGljIHZvaWQgc3NlX2hpX3ByaW9yaXR5X3Rlc3RfaGFuZGxlcih2b2lkICphcmcs
IHN0cnVjdCBwdF9yZWdzICpyZWdzLAogCQkJCQkgdW5zaWduZWQgaW50IGhhcnRpZCkKIHsKQEAg
LTk3OSw2ICs5ODksNyBAQCBzdGF0aWMgdm9pZCBzc2VfaGlfcHJpb3JpdHlfdGVzdF9oYW5kbGVy
KHZvaWQgKmFyZywgc3RydWN0IHB0X3JlZ3MgKnJlZ3MsCiAKIAkJcmVwb3J0KCFzc2VfZXZlbnRf
cGVuZGluZyhuZXh0LT5ldmVudF9pZCksICJIaWdoZXIgcHJpb3JpdHkgZXZlbnQgaXMgbm90IHBl
bmRpbmciKTsKIAkJcmVwb3J0KG5leHQtPmNhbGxlZCwgIkhpZ2hlciBwcmlvcml0eSBldmVudCB3
YXMgaGFuZGxlZCIpOworCQlXUklURV9PTkNFKHRhcmctPnJlc3VtZWQsIHRydWUpOwogCX0KIH0K
IApAQCAtMTA5MCw2ICsxMTAxLDExIEBAIHN0YXRpYyB2b2lkIHNzZV90ZXN0X2luamVjdGlvbl9w
cmlvcml0eV9hcmcoc3RydWN0IHByaW9yaXR5X3Rlc3RfYXJnICppbl9hcmdzLAogCQlhcmcgPSBh
cmdzW2ldOwogCQlyZXBvcnQoUkVBRF9PTkNFKGFyZy0+Y2FsbGVkKSwgIkV2ZW50ICVzIGhhbmRs
ZXIgY2FsbGVkIiwKIAkJICAgICAgIHNzZV9ldmVudF9uYW1lKGFyZy0+ZXZlbnRfaWQpKTsKKwor
CQlpZiAoYXJnLT5uZXh0X2V2ZW50X2FyZyAmJiBzc2VfYXJnX2hhc19oaWdoZXJfcHJpb3JpdHko
YXJnLCBhcmctPm5leHRfZXZlbnRfYXJnKSkKKwkJCXJlcG9ydChSRUFEX09OQ0UoYXJnLT5yZXN1
bWVkKSwKKwkJCSAgICAgICAiRXZlbnQgJXMgcmVzdW1lZCBhZnRlciBoaWdoZXIgcHJpb3JpdHkg
ZXZlbnQgY29tcGxldGVkIiwKKwkJCSAgICAgICBzc2VfZXZlbnRfbmFtZShhcmctPmV2ZW50X2lk
KSk7CiAJfQogCiBlcnI6Ci0tIAoyLjU1LjAKCgotLSAKa3ZtLXJpc2N2IG1haWxpbmcgbGlzdApr
dm0tcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2t2bS1yaXNjdgo=

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B3B606A31A
	for <kvm-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 14:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CvsmJgfB;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gkr/sEXE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=00dWw5awUj/C8QkO3YKl4WhmpsQrB4tKui/7OTJLWRQ=; b=CvsmJgfBQfJafpZWww4VdO0D7a
	XxEscCKd7ZyIWemjPxYclty244+7Ck6shLa+TJcM7/lapI0yMKnYieUM6r3NwisnAguLb9e8FRpRn
	YBIyal3gswKOALxvLZa9q5DicMSnTl6rUVCoiPoa8zeUreHGcFa3+0zIYnc/iUIEZf0V3pSrzdMa4
	Nh/boYZhUxxXTr4X8tEU3kHXyhf1d4//TTrorcqvVOLfgN19YfQka/bxIJEdIypoAyx0tu6ZyxIbh
	8SR6tG+lAI5WmBepFyZO/gD4dwKDwVVWfMYE93qOGmVi2QqkE3hFQGFi024Q2KbbPWyViF/uMZviD
	HQTfQgZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHZg-00000006IBA-3W2M;
	Sun, 20 Dec 2026 14:07:44 +0000
Received: from out-93.mta0.migadu.com ([2001:41d0:1004:224b::5d] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHZa-00000006I3Y-2xh6
	for kvm-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 14:07:42 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=x/Akjipo7MTe2PSCO6F+LE5NWV5wdqF35wZ1FwcJN2E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775656; v=1; x=1798380456;
 b=Gkr/sEXEYFBR90zeaCCdcm9RxP2WB4OaV1QWD2ay+OaiA1YU4J8ccI3rONO7BPfHXwmgJuXE
 XbrgLxyI9pugkpxv0IM63N01ayl1C/K26B1UTHFTHM4DLa2Vljaf/lPlusptIDm4e4/ZPaKrYtF
 CSI+ez7+Vkrrd7XV90K73PFs=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id e73040cc652dcf2a;
	Sun, 20 Dec 2026 14:07:36 +0000
X-Mizu-Trace-ID: e73040cc652dcf2a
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
Subject: [PATCH 5/7] RISCV: KVM: add kvm_riscv_vcpu_running() helper
Date: Sun, 20 Dec 2026 15:07:23 +0100
Message-ID: <20261220140727.1258131-6-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261220140727.1258131-1-clement.leger@linux.dev>
References: <20261220140727.1258131-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_060738_905551_C3753239 
X-CRM114-Status: UNSURE (   9.58  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGNoZWNrICJrdm1fcmlzY3ZfdmNwdV9zdG9wcGVkKHZjcHUpIHx8IHZjcHUtPmFyY2gucGF1
c2UiIGlzIHVzZWQKaW4gc2V2ZXJhbCBwbGFjZXMuIEZhY3RvciBpdCBpbnRvIGEgc21hbGwgaGVs
cGVyIGFuZCB1c2UgaXQgaW4Ka3ZtX3Jpc2N2X2NoZWNrX3ZjcHVfcmVxdWVzdHMoKSwgd2hlcmUg
aXQgYXBwZWFycyB0d2ljZS4gVGhpcyB3aWxsCmJlIHVzZWQgYXMgd2VsbCBpbiB0aGUgdXBjb21p
bmcgU1NFIHN1cHBvcnQgc28gZmFjdG9yaXplIGl0IG5vdy4KClNpZ25lZC1vZmYtYnk6IENsw6lt
ZW50IEzDqWdlciA8Y2xlbWVudC5sZWdlckBsaW51eC5kZXY+Ci0tLQogYXJjaC9yaXNjdi9rdm0v
dmNwdS5jIHwgMTIgKysrKysrKystLS0tCiAxIGZpbGUgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCsp
LCA0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3Yva3ZtL3ZjcHUuYyBiL2Fy
Y2gvcmlzY3Yva3ZtL3ZjcHUuYwppbmRleCBhYzNjNWFmYmVmZTcuLmZjNTFhZGY1MTA1ZSAxMDA2
NDQKLS0tIGEvYXJjaC9yaXNjdi9rdm0vdmNwdS5jCisrKyBiL2FyY2gvcmlzY3Yva3ZtL3ZjcHUu
YwpAQCAtMjQsNiArMjQsMTEgQEAKICNkZWZpbmUgQ1JFQVRFX1RSQUNFX1BPSU5UUwogI2luY2x1
ZGUgInRyYWNlLmgiCiAKK3N0YXRpYyBpbmxpbmUgYm9vbCBrdm1fcmlzY3ZfdmNwdV9ydW5uaW5n
KHN0cnVjdCBrdm1fdmNwdSAqdmNwdSkKK3sKKwlyZXR1cm4gIWt2bV9yaXNjdl92Y3B1X3N0b3Bw
ZWQodmNwdSkgJiYgIXZjcHUtPmFyY2gucGF1c2U7Cit9CisKIHN0YXRpYyBERUZJTkVfUEVSX0NQ
VShzdHJ1Y3Qga3ZtX3ZjcHUgKiwga3ZtX2Zvcm1lcl92Y3B1KTsKIAogdm9pZCBrdm1fcmlzY3Zf
Y2xlYXJfZm9ybWVyX3ZjcHUodm9pZCkKQEAgLTcwOCwxMiArNzEzLDExIEBAIHN0YXRpYyBpbnQg
a3ZtX3Jpc2N2X2NoZWNrX3ZjcHVfcmVxdWVzdHMoc3RydWN0IGt2bV92Y3B1ICp2Y3B1KQogCWlm
IChrdm1fcmVxdWVzdF9wZW5kaW5nKHZjcHUpKSB7CiAJCWlmIChrdm1fY2hlY2tfcmVxdWVzdChL
Vk1fUkVRX1NMRUVQLCB2Y3B1KSkgewogCQkJa3ZtX3ZjcHVfc3JjdV9yZWFkX3VubG9jayh2Y3B1
KTsKLQkJCXJjdXdhaXRfd2FpdF9ldmVudCh3YWl0LAotCQkJCSgha3ZtX3Jpc2N2X3ZjcHVfc3Rv
cHBlZCh2Y3B1KSkgJiYgKCF2Y3B1LT5hcmNoLnBhdXNlKSwKLQkJCQlUQVNLX0lOVEVSUlVQVElC
TEUpOworCQkJcmN1d2FpdF93YWl0X2V2ZW50KHdhaXQsIGt2bV9yaXNjdl92Y3B1X3J1bm5pbmco
dmNwdSksCisJCQkJCSAgIFRBU0tfSU5URVJSVVBUSUJMRSk7CiAJCQlrdm1fdmNwdV9zcmN1X3Jl
YWRfbG9jayh2Y3B1KTsKIAotCQkJaWYgKGt2bV9yaXNjdl92Y3B1X3N0b3BwZWQodmNwdSkgfHwg
dmNwdS0+YXJjaC5wYXVzZSkgeworCQkJaWYgKCFrdm1fcmlzY3ZfdmNwdV9ydW5uaW5nKHZjcHUp
KSB7CiAJCQkJLyoKIAkJCQkgKiBBd2FrZW4gdG8gaGFuZGxlIGEgc2lnbmFsLCByZXF1ZXN0IHRv
CiAJCQkJICogc2xlZXAgYWdhaW4gbGF0ZXIuCi0tIAoyLjU1LjAKCgotLSAKa3ZtLXJpc2N2IG1h
aWxpbmcgbGlzdAprdm0tcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2t2bS1yaXNjdgo=

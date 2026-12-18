Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21B2606A68B
	for <kvm-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 15:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fI5zlGNk;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xRDGT7v6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cEGxWCbAp1n0azHyQApoW11Vm1sJgDhdnAoE8TnBIGM=; b=fI5zlGNkPW5OSFJ4l2/OehHIYP
	RkabYNbXTE85/41g87y3F/XjR4L3COrjnA4C6kA1d7rXgEYyPVRcdl3beMxzKyTYtJD4tAkN9gF9f
	jOEZSgzGQUQSF98Wa6yZxkGHtXIcnJyFe3dXjd+G/qQxroXwaPP883DqaA4F9ojpm+yjs7n0HAsE0
	lqrku0bpeBSCGD1b0dWma3mhHha3lnU6h/q5J3pqmFoM9BI4aDokd5KoW9YXYAum7D+7pPZcQoWYu
	goE/oVRqVD2A6p+jXrAZpoSrVX+yzzxlJroHg/0UUYqmqX/+NqnuCKSHlD/0zrcZYpcQV0jPYc0+1
	F0NjEyGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpd-00000002u3C-2cuD;
	Fri, 18 Dec 2026 15:25:17 +0000
Received: from out-73.mta0.migadu.com ([2001:41d0:1004:224b::49] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpa-00000002tzx-24C9
	for kvm-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 15:25:15 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=HBCkcIq2g//ydBrbWaj4k1Jy0WAKK4GqZ6tqUbm8Ilk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607512; v=1; x=1798212312;
 b=xRDGT7v6x9ON88Klaza7UFtGXVd/oG0vwP6GfLpamnsHC18/u4ep6xVFBkgM6SVdTPt6mI6A
 lJbDrk3v2z/hqKEOphscGH+NEPwOIY+Ka2XxqCwXn7KN7WbZAZ7WzRCZXpktYxm+4kgnF1d1qMd
 wZcm3NOYjwUcpuZ0jTSUQXsw=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id c99d764f067f426c;
	Fri, 18 Dec 2026 15:25:12 +0000
X-Mizu-Trace-ID: c99d764f067f426c
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 8/9] riscv: sbi-sse: Check lower priority handler resume after preemption
Date: Fri, 18 Dec 2026 16:24:44 +0100
Message-ID: <20261218152445.465486-9-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218152445.465486-1-clement.leger@linux.dev>
References: <20261218152445.465486-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_072514_673894_17013DCD 
X-CRM114-Status: UNSURE (   7.77  )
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
Y3Yvc2JpLXNzZS5jCmluZGV4IDQ2NjFmZGVjLi41MzYwMWY1MiAxMDA2NDQKLS0tIGEvcmlzY3Yv
c2JpLXNzZS5jCisrKyBiL3Jpc2N2L3NiaS1zc2UuYwpAQCAtOTY0LDEyICs5NjQsMjIgQEAgZXJy
Ogogc3RydWN0IHByaW9yaXR5X3Rlc3RfYXJnIHsKIAl1aW50MzJfdCBldmVudF9pZDsKIAlib29s
IGNhbGxlZDsKKwlib29sIHJlc3VtZWQ7CiAJdTMyIHByaW87CiAJZW51bSBzYmlfc3NlX3N0YXRl
IHN0YXRlOyAvKiBVc2VkIGZvciBlcnJvciBoYW5kbGluZyAqLwogCXN0cnVjdCBwcmlvcml0eV90
ZXN0X2FyZyAqbmV4dF9ldmVudF9hcmc7CiAJdm9pZCAoKmNoZWNrX2Z1bmMpKHN0cnVjdCBwcmlv
cml0eV90ZXN0X2FyZyAqYXJnKTsKIH07CiAKK3N0YXRpYyBib29sIHNzZV9hcmdfaGFzX2xvd2Vy
X3ByaW9yaXR5KHN0cnVjdCBwcmlvcml0eV90ZXN0X2FyZyAqYSwKKwkJCQkJc3RydWN0IHByaW9y
aXR5X3Rlc3RfYXJnICpiKQoreworCWlmIChhLT5wcmlvICE9IGItPnByaW8pCisJCXJldHVybiBi
LT5wcmlvIDwgYS0+cHJpbzsKKwlyZXR1cm4gYi0+ZXZlbnRfaWQgPCBhLT5ldmVudF9pZDsKK30K
KworCiBzdGF0aWMgdm9pZCBzc2VfaGlfcHJpb3JpdHlfdGVzdF9oYW5kbGVyKHZvaWQgKmFyZywg
c3RydWN0IHB0X3JlZ3MgKnJlZ3MsCiAJCQkJCSB1bnNpZ25lZCBpbnQgaGFydGlkKQogewpAQCAt
OTgyLDYgKzk5Miw3IEBAIHN0YXRpYyB2b2lkIHNzZV9oaV9wcmlvcml0eV90ZXN0X2hhbmRsZXIo
dm9pZCAqYXJnLCBzdHJ1Y3QgcHRfcmVncyAqcmVncywKIAogCQlyZXBvcnQoIXNzZV9ldmVudF9w
ZW5kaW5nKG5leHQtPmV2ZW50X2lkKSwgIkhpZ2hlciBwcmlvcml0eSBldmVudCBpcyBub3QgcGVu
ZGluZyIpOwogCQlyZXBvcnQobmV4dC0+Y2FsbGVkLCAiSGlnaGVyIHByaW9yaXR5IGV2ZW50IHdh
cyBoYW5kbGVkIik7CisJCVdSSVRFX09OQ0UodGFyZy0+cmVzdW1lZCwgdHJ1ZSk7CiAJfQogfQog
CkBAIC0xMDkzLDYgKzExMDQsMTEgQEAgc3RhdGljIHZvaWQgc3NlX3Rlc3RfaW5qZWN0aW9uX3By
aW9yaXR5X2FyZyhzdHJ1Y3QgcHJpb3JpdHlfdGVzdF9hcmcgKmluX2FyZ3MsCiAJCWFyZyA9IGFy
Z3NbaV07CiAJCXJlcG9ydChSRUFEX09OQ0UoYXJnLT5jYWxsZWQpLCAiRXZlbnQgJXMgaGFuZGxl
ciBjYWxsZWQiLAogCQkgICAgICAgc3NlX2V2ZW50X25hbWUoYXJnLT5ldmVudF9pZCkpOworCisJ
CWlmIChhcmctPm5leHRfZXZlbnRfYXJnICYmIHNzZV9hcmdfaGFzX2xvd2VyX3ByaW9yaXR5KGFy
ZywgYXJnLT5uZXh0X2V2ZW50X2FyZykpCisJCQlyZXBvcnQoUkVBRF9PTkNFKGFyZy0+cmVzdW1l
ZCksCisJCQkgICAgICAgIkV2ZW50ICVzIHJlc3VtZWQgYWZ0ZXIgaGlnaGVyIHByaW9yaXR5IGV2
ZW50IGNvbXBsZXRlZCIsCisJCQkgICAgICAgc3NlX2V2ZW50X25hbWUoYXJnLT5ldmVudF9pZCkp
OwogCX0KIAogZXJyOgotLSAKMi41NS4wCgoKLS0gCmt2bS1yaXNjdiBtYWlsaW5nIGxpc3QKa3Zt
LXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9rdm0tcmlzY3YK

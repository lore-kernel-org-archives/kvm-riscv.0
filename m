Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73601606A689
	for <kvm-riscv@archiver.kernel.org>; Fri, 18 Dec 2026 15:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SJK3QlYK;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NERbdjOn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fhCT3AA+APOOxN9JfbvuiwtKtCT4A19ICenmI5iH1qU=; b=SJK3QlYKr1q3RatAaf8o+/86LY
	+zM33YGqYZZ2uR57rmY1DHHR4/PrTrKrCIZDq1hqq8vd/j/wrstdcOONOhSc3QluZYBlMK9VGQECa
	gQ+L4pgiVrNgnW/7N82yX7mKplrAUwkDNS7eef/R8CAJjmIvDMNP/BrNNzZQOLZZwhUI5v/EIhqMe
	i+1Vtn9QW8k1UMC4a9vt8hU9xaSFpEkHOCGefdV47++oF2F3JVd2/9hVCy9vrEL4BtF4AK/h1Gq3p
	Q7f3e87n/oR/a9r0iQiWtfQ6U2teS2wGSKmgHzXX9AVg/HQ5LT81amqXXpKbJe/xXXbN8PwXoVDM6
	gveC8yow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpV-00000002tx8-0tQm;
	Fri, 18 Dec 2026 15:25:09 +0000
Received: from out-49.mta1.migadu.com ([2001:41d0:203:375::31] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeZpS-00000002tv0-0DK8
	for kvm-riscv@lists.infradead.org;
	Fri, 18 Dec 2026 15:25:07 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=1PKFU0rauT7LoexHlbRVL5NVMw7LZ2Cn7Uih2qJ6Og0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797607503; v=1; x=1798212303;
 b=NERbdjOnt+PObqpyMo3xqrs5Un5aQ8cFlihocLVBZdLvJ0fh64Ogws7cGNx2pPLd0faAenEI
 6U0YnFlPya8kmjaIDSnC00rDdwiE+Ayls7wzr2IFRB0+U1HTxjtnSwLbC6duvphvM2RqxvxCQ5U
 aczQ2Gvwfdf5XFO4fJI0BfuI=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 05846859907a4904;
	Fri, 18 Dec 2026 15:25:03 +0000
X-Mizu-Trace-ID: 05846859907a4904
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH v2 2/9] riscv: sbi-sse: Test sstatus SIE/SPIE save and restore across SSE events
Date: Fri, 18 Dec 2026 16:24:38 +0100
Message-ID: <20261218152445.465486-3-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218152445.465486-1-clement.leger@linux.dev>
References: <20261218152445.465486-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_072506_234809_2E9F151E 
X-CRM114-Status: GOOD (  12.03  )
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

V2hlbiBhbiBTU0UgZXZlbnQgaXMgaW5qZWN0ZWQsIHRoZSBTQkkgaW1wbGVtZW50YXRpb24gbXVz
dCBzYXZlIHRoZQppbnRlcnJ1cHRlZCBzc3RhdHVzLlNJRSBpbnRvIHNzdGF0dXMuU1BJRSBhbmQg
Y2xlYXIgU0lFIHdoaWxlIHRoZQpldmVudCBoYW5kbGVyIHJ1bnMuIE9uIGNvbXBsZXRpb24gKHNi
aV9zc2VfY29tcGxldGUpLCBTSUUgbXVzdCBiZQpyZXN0b3JlZCBmcm9tIFNQSUUgYW5kIFNQSUUg
cmVzdG9yZWQgdG8gdGhlIGludGVycnVwdGVkIFNQSUUgdmFsdWUuCgpTZXQgc3N0YXR1cy5TSUUg
YmVmb3JlIGluamVjdGluZyBhbiBldmVudCBpbiB0aGUgc2ltcGxlIGluamVjdGlvbiB0ZXN0CmFu
ZCB2ZXJpZnkgZnJvbSB0aGUgaGFuZGxlciB0aGF0IFNJRSBpcyBjbGVhcmVkIGFuZCBTUElFIGhv
bGRzIHRoZQppbnRlcnJ1cHRlZCBTSUUgdmFsdWUsIHRoZW4gdmVyaWZ5IGFmdGVyIGNvbXBsZXRp
b24gdGhhdCBTSUUgaXMKcmVzdG9yZWQgdG8gaXRzIHByZXZpb3VzIHZhbHVlLiBBbHNvIGFkZCB0
aGUgU1JfU1BJRSBkZWZpbml0aW9uIG5lZWRlZApmb3IgdGhpcy4KClNpZ25lZC1vZmYtYnk6IENs
w6ltZW50IEzDqWdlciA8Y2xlbWVudC5sZWdlckBsaW51eC5kZXY+Ci0tLQogbGliL3Jpc2N2L2Fz
bS9jc3IuaCB8ICAxICsKIHJpc2N2L3NiaS1zc2UuYyAgICAgfCAxNiArKysrKysrKysrKysrKyst
CiAyIGZpbGVzIGNoYW5nZWQsIDE2IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYg
LS1naXQgYS9saWIvcmlzY3YvYXNtL2Nzci5oIGIvbGliL3Jpc2N2L2FzbS9jc3IuaAppbmRleCA2
YThlMDU3OC4uMzdhNjNlYjggMTAwNjQ0Ci0tLSBhL2xpYi9yaXNjdi9hc20vY3NyLmgKKysrIGIv
bGliL3Jpc2N2L2FzbS9jc3IuaApAQCAtMTcsNiArMTcsNyBAQAogI2RlZmluZSBDU1JfVElNRQkJ
MHhjMDEKIAogI2RlZmluZSBTUl9TSUUJCQlfQUMoMHgwMDAwMDAwMiwgVUwpCisjZGVmaW5lIFNS
X1NQSUUJCQlfQUMoMHgwMDAwMDAyMCwgVUwpCiAjZGVmaW5lIFNSX1NQUAkJCV9BQygweDAwMDAw
MTAwLCBVTCkKICNkZWZpbmUgU1JfU0RUCQkJX0FDKDB4MDEwMDAwMDAsIFVMKSAvKiBTdXBlcnZp
c29yIERvdWJsZSBUcmFwICovCiAKZGlmZiAtLWdpdCBhL3Jpc2N2L3NiaS1zc2UuYyBiL3Jpc2N2
L3NiaS1zc2UuYwppbmRleCBmZjA4ZjhmYi4uZjI3ZjJlN2YgMTAwNjQ0Ci0tLSBhL3Jpc2N2L3Ni
aS1zc2UuYworKysgYi9yaXNjdi9zYmktc3NlLmMKQEAgLTEzLDYgKzEzLDcgQEAKICNpbmNsdWRl
IDxzdGRsaWIuaD4KIAogI2luY2x1ZGUgPGFzbS9iYXJyaWVyLmg+CisjaW5jbHVkZSA8YXNtL2Nz
ci5oPgogI2luY2x1ZGUgPGFzbS9kZWxheS5oPgogI2luY2x1ZGUgPGFzbS9pby5oPgogI2luY2x1
ZGUgPGFzbS9wYWdlLmg+CkBAIC0zNDQsNiArMzQ1LDcgQEAgZG9uZToKIHN0cnVjdCBzc2Vfc2lt
cGxlX3Rlc3RfYXJnIHsKIAlib29sIGRvbmU7CiAJdW5zaWduZWQgbG9uZyBleHBlY3RlZF9hNjsK
Kwl1bnNpZ25lZCBsb25nIHNpZV9iZWZvcmU7CiAJdWludDMyX3QgZXZlbnRfaWQ7CiB9OwogCkBA
IC00MjEsNiArNDIzLDkgQEAgc3RhdGljIHZvaWQgc3NlX3NpbXBsZV9oYW5kbGVyKHZvaWQgKmRh
dGEsIHN0cnVjdCBwdF9yZWdzICpyZWdzLCB1bnNpZ25lZCBpbnQgaGEKIAogCXJlcG9ydCgocmVn
cy0+c3RhdHVzICYgU1JfU1BQKSA9PSBTUl9TUFAsICJJbnRlcnJ1cHRlZCBTLW1vZGUiKTsKIAly
ZXBvcnQoaGFydGlkID09IGN1cnJlbnRfdGhyZWFkX2luZm8oKS0+aGFydGlkLCAiSGFydGlkIGNv
cnJlY3RseSBwYXNzZWQiKTsKKwlyZXBvcnQoKHJlZ3MtPnN0YXR1cyAmIFNSX1NJRSkgPT0gMCwg
IlNJRSBjbGVhcmVkIHdoaWxlIGhhbmRsaW5nIGV2ZW50Iik7CisJcmVwb3J0KCgocmVncy0+c3Rh
dHVzICYgU1JfU1BJRSkgPyAxIDogMCkgPT0gUkVBRF9PTkNFKGFyZy0+c2llX2JlZm9yZSksCisJ
ICAgICAgICJTUElFIHNhdmVkIGZyb20gaW50ZXJydXB0ZWQgU0lFIik7CiAJc3NlX2NoZWNrX3N0
YXRlKGV2ZW50X2lkLCBTQklfU1NFX1NUQVRFX1JVTk5JTkcpOwogCXJlcG9ydCghc3NlX2V2ZW50
X3BlbmRpbmcoZXZlbnRfaWQpLCAiRXZlbnQgbm90IHBlbmRpbmciKTsKIApAQCAtNTMxLDkgKzUz
NiwxMCBAQCBzdGF0aWMgdm9pZCBzc2VfdGVzdF9pbmplY3Rfc2ltcGxlKHVpbnQzMl90IGV2ZW50
X2lkKQogewogCXVuc2lnbmVkIGxvbmcgdmFsdWUsIGVycm9yOwogCXVuc2lnbmVkIGxvbmcgZW50
cnlfdmFsdWVzWzJdOworCWJvb2wgc2llX3NldCA9IGZhbHNlOwogCXN0cnVjdCBzYmlyZXQgcmV0
OwogCWVudW0gc2JpX3NzZV9zdGF0ZSBzdGF0ZSA9IFNCSV9TU0VfU1RBVEVfVU5VU0VEOwotCXN0
cnVjdCBzc2Vfc2ltcGxlX3Rlc3RfYXJnIHRlc3RfYXJnID0gey5ldmVudF9pZCA9IGV2ZW50X2lk
fTsKKwlzdHJ1Y3Qgc3NlX3NpbXBsZV90ZXN0X2FyZyB0ZXN0X2FyZyA9IHsuZXZlbnRfaWQgPSBl
dmVudF9pZCwgLnNpZV9iZWZvcmUgPSAxfTsKIAlzdHJ1Y3Qgc2JpX3NzZV9oYW5kbGVyX2FyZyBh
cmdzID0gewogCQkuaGFuZGxlciA9IHNzZV9zaW1wbGVfaGFuZGxlciwKIAkJLmhhbmRsZXJfZGF0
YSA9ICh2b2lkICopJnRlc3RfYXJnLApAQCAtNTgwLDYgKzU4Niw5IEBAIHN0YXRpYyB2b2lkIHNz
ZV90ZXN0X2luamVjdF9zaW1wbGUodWludDMyX3QgZXZlbnRfaWQpCiAJaWYgKCFzYmlyZXRfcmVw
b3J0X2Vycm9yKCZyZXQsIFNCSV9TVUNDRVNTLCAiaGFydCBtYXNrIikpCiAJCWdvdG8gY2xlYW51
cDsKIAorCWNzcl9zZXQoQ1NSX1NTVEFUVVMsIFNSX1NJRSk7CisJc2llX3NldCA9IHRydWU7CisK
IAlyZXQgPSBzYmlfc3NlX2luamVjdChldmVudF9pZCwgY3VycmVudF90aHJlYWRfaW5mbygpLT5o
YXJ0aWQpOwogCWlmICghc2JpcmV0X3JlcG9ydF9lcnJvcigmcmV0LCBTQklfU1VDQ0VTUywgImlu
amVjdGlvbiBtYXNrZWQiKSkgewogCQlzYmlfc3NlX2hhcnRfdW5tYXNrKCk7CkBAIC01OTgsNiAr
NjA3LDggQEAgc3RhdGljIHZvaWQgc3NlX3Rlc3RfaW5qZWN0X3NpbXBsZSh1aW50MzJfdCBldmVu
dF9pZCkKIAkJZ290byBjbGVhbnVwOwogCiAJcmVwb3J0KFJFQURfT05DRSh0ZXN0X2FyZy5kb25l
KSA9PSAxLCAiZXZlbnQgdW5tYXNrZWQgaGFuZGxlZCIpOworCXJlcG9ydCgoKGNzcl9yZWFkKENT
Ul9TU1RBVFVTKSAmIFNSX1NJRSkgPyAxIDogMCkgPT0gUkVBRF9PTkNFKHRlc3RfYXJnLnNpZV9i
ZWZvcmUpLAorCSAgICAgICAiU0lFIHJlc3RvcmVkIGFmdGVyIGV2ZW50IGNvbXBsZXRpb24iKTsK
IAlXUklURV9PTkNFKHRlc3RfYXJnLmRvbmUsIDApOwogCVdSSVRFX09OQ0UodGVzdF9hcmcuZXhw
ZWN0ZWRfYTYsIFNCSV9FWFRfU1NFX0lOSkVDVCk7CiAKQEAgLTY0NCw2ICs2NTUsOSBAQCBzdGF0
aWMgdm9pZCBzc2VfdGVzdF9pbmplY3Rfc2ltcGxlKHVpbnQzMl90IGV2ZW50X2lkKQogCXNzZV9j
aGVja19zdGF0ZShldmVudF9pZCwgU0JJX1NTRV9TVEFURV9VTlVTRUQpOwogCiBjbGVhbnVwOgor
CWlmIChzaWVfc2V0KQorCQljc3JfY2xlYXIoQ1NSX1NTVEFUVVMsIFNSX1NJRSk7CisKIAlzd2l0
Y2ggKHN0YXRlKSB7CiAJY2FzZSBTQklfU1NFX1NUQVRFX0VOQUJMRUQ6CiAJCXJldCA9IHNiaV9z
c2VfZGlzYWJsZShldmVudF9pZCk7Ci0tIAoyLjU1LjAKCgotLSAKa3ZtLXJpc2N2IG1haWxpbmcg
bGlzdAprdm0tcmlzY3ZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2t2bS1yaXNjdgo=

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B139606A327
	for <kvm-riscv@archiver.kernel.org>; Tue, 15 Dec 2026 16:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MQqgi07t;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=csODmDXO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i2U6IO6SXGwwcpIAcnFxbgMuDdRJoxAhkieH2qprWmQ=; b=MQqgi07tjRwMxO4Qccps3rINdJ
	kjgUz1QXn/ZuzPs/4dWIav/bCU0A9WrUfbuzgEg7ciGSAe+txc/g7irDFStPeOENpQebRmjgHHSo5
	p/Cw1SpJgEj/7IDZ89a5jL3wlcIk6AXGYyyfqUQ75t5TsLqBal8/cviobkBTfcTpRv8X+nv2BlXl5
	PyqwXJizrJRKkkwQZPAUspATRFalorM2ErkK9bnOdl3qDk9pdAqcrbuXlFn5ido7USeJOFfd8gJsw
	QKd8OHOhw+2uECvzLIq/DGA0Gqq9X9KvSykiXIlsUrEhwMiIj9rMKoD8ZNeTdbTUO5YDSulL/3KhU
	iu6k0lxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUyB-0000000B6z1-26an;
	Tue, 15 Dec 2026 16:01:39 +0000
Received: from out-218.mta0.migadu.com ([2001:41d0:1004:224b::da] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUy1-0000000B6qH-49jr
	for kvm-riscv@lists.infradead.org;
	Tue, 15 Dec 2026 16:01:38 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=FmXZCeqLl43G7UBwx9dWytwntfZowk5kCTlogb4T44w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797350487; v=1; x=1797955287;
 b=csODmDXOXA4U09RtyLI8k2xnlyKzkSKJXL84628nMGSdKC62CyLu5KMtLpzVFmJ3zTeT5/yB
 w973S+4xzCq9QlL/dBX+X+1SM7ZDmUAnX/t+2LVUKzmZqH2uafTJM4DmGX6IS4+PM+/EUzUij6k
 h+pwglVgEo3SilT6gwiFSQrU=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 2cd7f2d752582c4e;
	Tue, 15 Dec 2026 16:01:27 +0000
X-Mizu-Trace-ID: 2cd7f2d752582c4e
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Jones <andrew.jones@linux.dev>,
	Anup Patel <anup@brainfault.org>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [kvm-unit-tests PATCH 2/9] riscv: sbi-sse: Test sstatus SIE/SPIE save and restore across SSE events
Date: Tue, 15 Dec 2026 17:01:08 +0100
Message-ID: <20261215160117.254207-3-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215160117.254207-1-clement.leger@linux.dev>
References: <20261215160117.254207-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080131_034840_AF1FD875 
X-CRM114-Status: GOOD (  12.16  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
bS9jc3IuaCB8ICAxICsKIHJpc2N2L3NiaS1zc2UuYyAgICAgfCAxNSArKysrKysrKysrKysrKy0K
IDIgZmlsZXMgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAt
LWdpdCBhL2xpYi9yaXNjdi9hc20vY3NyLmggYi9saWIvcmlzY3YvYXNtL2Nzci5oCmluZGV4IDZh
OGUwNTc4Li4zN2E2M2ViOCAxMDA2NDQKLS0tIGEvbGliL3Jpc2N2L2FzbS9jc3IuaAorKysgYi9s
aWIvcmlzY3YvYXNtL2Nzci5oCkBAIC0xNyw2ICsxNyw3IEBACiAjZGVmaW5lIENTUl9USU1FCQkw
eGMwMQogCiAjZGVmaW5lIFNSX1NJRQkJCV9BQygweDAwMDAwMDAyLCBVTCkKKyNkZWZpbmUgU1Jf
U1BJRQkJCV9BQygweDAwMDAwMDIwLCBVTCkKICNkZWZpbmUgU1JfU1BQCQkJX0FDKDB4MDAwMDAx
MDAsIFVMKQogI2RlZmluZSBTUl9TRFQJCQlfQUMoMHgwMTAwMDAwMCwgVUwpIC8qIFN1cGVydmlz
b3IgRG91YmxlIFRyYXAgKi8KIApkaWZmIC0tZ2l0IGEvcmlzY3Yvc2JpLXNzZS5jIGIvcmlzY3Yv
c2JpLXNzZS5jCmluZGV4IGZmMDhmOGZiLi43MDcyZTY2ZSAxMDA2NDQKLS0tIGEvcmlzY3Yvc2Jp
LXNzZS5jCisrKyBiL3Jpc2N2L3NiaS1zc2UuYwpAQCAtMTMsNiArMTMsNyBAQAogI2luY2x1ZGUg
PHN0ZGxpYi5oPgogCiAjaW5jbHVkZSA8YXNtL2JhcnJpZXIuaD4KKyNpbmNsdWRlIDxhc20vY3Ny
Lmg+CiAjaW5jbHVkZSA8YXNtL2RlbGF5Lmg+CiAjaW5jbHVkZSA8YXNtL2lvLmg+CiAjaW5jbHVk
ZSA8YXNtL3BhZ2UuaD4KQEAgLTM0NCw2ICszNDUsNyBAQCBkb25lOgogc3RydWN0IHNzZV9zaW1w
bGVfdGVzdF9hcmcgewogCWJvb2wgZG9uZTsKIAl1bnNpZ25lZCBsb25nIGV4cGVjdGVkX2E2Owor
CXVuc2lnbmVkIGxvbmcgc2llX2JlZm9yZTsKIAl1aW50MzJfdCBldmVudF9pZDsKIH07CiAKQEAg
LTQyMSw2ICs0MjMsOSBAQCBzdGF0aWMgdm9pZCBzc2Vfc2ltcGxlX2hhbmRsZXIodm9pZCAqZGF0
YSwgc3RydWN0IHB0X3JlZ3MgKnJlZ3MsIHVuc2lnbmVkIGludCBoYQogCiAJcmVwb3J0KChyZWdz
LT5zdGF0dXMgJiBTUl9TUFApID09IFNSX1NQUCwgIkludGVycnVwdGVkIFMtbW9kZSIpOwogCXJl
cG9ydChoYXJ0aWQgPT0gY3VycmVudF90aHJlYWRfaW5mbygpLT5oYXJ0aWQsICJIYXJ0aWQgY29y
cmVjdGx5IHBhc3NlZCIpOworCXJlcG9ydCgocmVncy0+c3RhdHVzICYgU1JfU0lFKSA9PSAwLCAi
U0lFIGNsZWFyZWQgd2hpbGUgaGFuZGxpbmcgZXZlbnQiKTsKKwlyZXBvcnQoKChyZWdzLT5zdGF0
dXMgJiBTUl9TUElFKSA/IDEgOiAwKSA9PSBSRUFEX09OQ0UoYXJnLT5zaWVfYmVmb3JlKSwKKwkg
ICAgICAgIlNQSUUgc2F2ZWQgZnJvbSBpbnRlcnJ1cHRlZCBTSUUiKTsKIAlzc2VfY2hlY2tfc3Rh
dGUoZXZlbnRfaWQsIFNCSV9TU0VfU1RBVEVfUlVOTklORyk7CiAJcmVwb3J0KCFzc2VfZXZlbnRf
cGVuZGluZyhldmVudF9pZCksICJFdmVudCBub3QgcGVuZGluZyIpOwogCkBAIC01MzEsOSArNTM2
LDEwIEBAIHN0YXRpYyB2b2lkIHNzZV90ZXN0X2luamVjdF9zaW1wbGUodWludDMyX3QgZXZlbnRf
aWQpCiB7CiAJdW5zaWduZWQgbG9uZyB2YWx1ZSwgZXJyb3I7CiAJdW5zaWduZWQgbG9uZyBlbnRy
eV92YWx1ZXNbMl07CisJYm9vbCBzaWVfc2V0ID0gdHJ1ZTsKIAlzdHJ1Y3Qgc2JpcmV0IHJldDsK
IAllbnVtIHNiaV9zc2Vfc3RhdGUgc3RhdGUgPSBTQklfU1NFX1NUQVRFX1VOVVNFRDsKLQlzdHJ1
Y3Qgc3NlX3NpbXBsZV90ZXN0X2FyZyB0ZXN0X2FyZyA9IHsuZXZlbnRfaWQgPSBldmVudF9pZH07
CisJc3RydWN0IHNzZV9zaW1wbGVfdGVzdF9hcmcgdGVzdF9hcmcgPSB7LmV2ZW50X2lkID0gZXZl
bnRfaWQsIC5zaWVfYmVmb3JlID0gMX07CiAJc3RydWN0IHNiaV9zc2VfaGFuZGxlcl9hcmcgYXJn
cyA9IHsKIAkJLmhhbmRsZXIgPSBzc2Vfc2ltcGxlX2hhbmRsZXIsCiAJCS5oYW5kbGVyX2RhdGEg
PSAodm9pZCAqKSZ0ZXN0X2FyZywKQEAgLTU4MCw2ICs1ODYsOCBAQCBzdGF0aWMgdm9pZCBzc2Vf
dGVzdF9pbmplY3Rfc2ltcGxlKHVpbnQzMl90IGV2ZW50X2lkKQogCWlmICghc2JpcmV0X3JlcG9y
dF9lcnJvcigmcmV0LCBTQklfU1VDQ0VTUywgImhhcnQgbWFzayIpKQogCQlnb3RvIGNsZWFudXA7
CiAKKwljc3Jfc2V0KENTUl9TU1RBVFVTLCBTUl9TSUUpOworCiAJcmV0ID0gc2JpX3NzZV9pbmpl
Y3QoZXZlbnRfaWQsIGN1cnJlbnRfdGhyZWFkX2luZm8oKS0+aGFydGlkKTsKIAlpZiAoIXNiaXJl
dF9yZXBvcnRfZXJyb3IoJnJldCwgU0JJX1NVQ0NFU1MsICJpbmplY3Rpb24gbWFza2VkIikpIHsK
IAkJc2JpX3NzZV9oYXJ0X3VubWFzaygpOwpAQCAtNTk4LDYgKzYwNiw4IEBAIHN0YXRpYyB2b2lk
IHNzZV90ZXN0X2luamVjdF9zaW1wbGUodWludDMyX3QgZXZlbnRfaWQpCiAJCWdvdG8gY2xlYW51
cDsKIAogCXJlcG9ydChSRUFEX09OQ0UodGVzdF9hcmcuZG9uZSkgPT0gMSwgImV2ZW50IHVubWFz
a2VkIGhhbmRsZWQiKTsKKwlyZXBvcnQoKChjc3JfcmVhZChDU1JfU1NUQVRVUykgJiBTUl9TSUUp
ID8gMSA6IDApID09IFJFQURfT05DRSh0ZXN0X2FyZy5zaWVfYmVmb3JlKSwKKwkgICAgICAgIlNJ
RSByZXN0b3JlZCBhZnRlciBldmVudCBjb21wbGV0aW9uIik7CiAJV1JJVEVfT05DRSh0ZXN0X2Fy
Zy5kb25lLCAwKTsKIAlXUklURV9PTkNFKHRlc3RfYXJnLmV4cGVjdGVkX2E2LCBTQklfRVhUX1NT
RV9JTkpFQ1QpOwogCkBAIC02NDQsNiArNjU0LDkgQEAgc3RhdGljIHZvaWQgc3NlX3Rlc3RfaW5q
ZWN0X3NpbXBsZSh1aW50MzJfdCBldmVudF9pZCkKIAlzc2VfY2hlY2tfc3RhdGUoZXZlbnRfaWQs
IFNCSV9TU0VfU1RBVEVfVU5VU0VEKTsKIAogY2xlYW51cDoKKwlpZiAoc2llX3NldCkKKwkJY3Ny
X2NsZWFyKENTUl9TU1RBVFVTLCBTUl9TSUUpOworCiAJc3dpdGNoIChzdGF0ZSkgewogCWNhc2Ug
U0JJX1NTRV9TVEFURV9FTkFCTEVEOgogCQlyZXQgPSBzYmlfc3NlX2Rpc2FibGUoZXZlbnRfaWQp
OwotLSAKMi41NS4wCgoKLS0gCmt2bS1yaXNjdiBtYWlsaW5nIGxpc3QKa3ZtLXJpc2N2QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9rdm0tcmlzY3YK

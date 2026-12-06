Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73DC606A321
	for <kvm-riscv@archiver.kernel.org>; Sun,  6 Dec 2026 19:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OErVYmYj;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TEOOm8KY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+iIEy+udcfy+77C9Og/+t/glguURHrjvAn8nqks9BAM=; b=OErVYmYjVnnhIktR72UV3FG4ub
	08TcJ0G4GP9fJkkFDa1jzvzW1/QRoxt2/fyF4ehsGdeuwqGoqlveZJvCOOYTPA2bJH+bTW/qZMmS8
	iQzoINhYR12Aqmr0jLlZHals6yV7uD+Q438mHcXbSYJpVj1mM9TRrbun0K8/6kwpXGYc9n+2SvBXU
	Fh+dGC9k156Tg3AHENRtQlIwuiwcwOooVAqkHPHEp6/wDDJUMitAZQ5rC3RHoRUB3sZwJBWVbV6wj
	PvhrTYZg3499DOT69cSgJwTBCENk9wvVC34dUdm09K4LarUkgLbTvyXoELMJdvRowyvGLO18Jo36F
	oB9Jm5Og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI6e-0000000411t-1ZLn;
	Sun, 06 Dec 2026 19:41:08 +0000
Received: from out-137.mta0.migadu.com ([2001:41d0:1004:224b::89] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaI6b-0000000411E-1Agq
	for kvm-riscv@lists.infradead.org;
	Sun, 06 Dec 2026 19:41:07 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=4c32oRo9iZQZQIeF/z0DimaCf49CBSQmWPQu0c0PUEs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796586060; v=1; x=1797190860;
 b=TEOOm8KYgEcWobHkcYq42wnHRc5s4CfKQMuBUznu0xp4CK5L2pSiwMBspiTB6SLp0h3zlwfQ
 TK+aZ9aLGavRWxgGTCzln72WT33IIsFiLulRFvD0xuMIJi+W4iBnc9BWn2AYa3eRDRrD9ofo/XS
 VrOKZ+xaXDcJ7UyV2eels5q8=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 89913b8bf3d4066c;
	Sun, 06 Dec 2026 19:41:00 +0000
X-Mizu-Trace-ID: 89913b8bf3d4066c
X-Migadu-Flow: FLOW_OUT
Message-ID: <02d2d545-7acd-447d-bd2d-3182d43bc77b@linux.dev>
Date: Sun, 6 Dec 2026 20:40:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] RISC-V: KVM: Flush TLBs before dropping mmu_lock when
 yielding
To: Anup Patel <anup.patel@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
 Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Anup Patel <anup@brainfault.org>,
 kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 Kyle Zeng <kylebot@openai.com>, stable@vger.kernel.org,
 Sean Christopherson <seanjc@google.com>
References: <20261206132617.1644596-1-anup.patel@oss.qualcomm.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <20261206132617.1644596-1-anup.patel@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_114105_547987_45BCC69B 
X-CRM114-Status: GOOD (  16.69  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "kvm-riscv" <kvm-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAxMi82LzI2IDE0OjI2LCBBbnVwIFBhdGVsIHdyb3RlOgo+IEZyb206IEt5bGUgWmVuZyA8
a3lsZWJvdEBvcGVuYWkuY29tPgo+IAo+IFdoZW4gdW5tYXBwaW5nIGEgR1BBIHJhbmdlLCBmbHVz
aCBUTEJzIGZvciB0aGUgcHJvY2Vzc2VkIEdQQSByYW5nZSAqYmVmb3JlKgo+IGRyb3BwaW5nIG1t
dV9sb2NrLiBUaGUgRU5USVJFIHBvaW50IG9mIGhvbGRpbmcgbW11X2xvY2sgaXMgdG8gZW5zdXJl
IG90aGVyCj4gTU1VIG9wZXJhdGlvbnMgd2lsbCBlaXRoZXIgc2VlIHRoZSBwcmVzZW50IHN0YWdl
LTIgUFRFcywgb3IgY2FuIHJlbHkgb24gYW55Cj4gcmVmZXJlbmNlcyB0byB0aGUgb2xkIFBURXMg
YmVpbmcgZnVsbHkgemFwcGVkLgo+IAo+IEUuZy4gaWYgYSBNTVUgbm90aWZpZXIgaW52YWxpZGF0
aW9uIGV2ZW50IHJ1bnMgd2hpbGUgdGhlIHphcHBpbmcgdGFzawo+IGhhcyBkcm9wcGVkIG1tdV9s
b2NrIGFuZCB5aWVsZGVkLCB0aGVuIHRoZSBNTVUgbm90aWZpZXIgdGFzayBvYnNlcnZlCj4gdGhl
IG1pc3NpbmcgUFRFIGFuZCByZXR1cm4gd2l0aG91dCBpc3N1aW5nIGl0cyBvd24gVExCIGZsdXNo
LCByZXN1bHRpbmcKPiBpbiBhIHVzZS1hZnRlci1mcmVlIChpZiB0aGUgdG8tYmUtaW52YWxpZGF0
ZWQgcGFnZSB3YXMgZnJlZWQgb3IgbW92ZWQpLgo+IAo+IEZpeGVzOiA2MGFhNjczNGY1NDIgKCJS
SVNDLVY6IEtWTTogQmF0Y2ggc3RhZ2UtMiBUTEIgZmx1c2hlcyIpCj4gQ2M6IHN0YWJsZUB2Z2Vy
Lmtlcm5lbC5vcmcKPiBTaWduZWQtb2ZmLWJ5OiBLeWxlIFplbmcgPGt5bGVib3RAb3BlbmFpLmNv
bT4KPiBbc2VhbjogcmV3cml0ZSBjaGFuZ2Vsb2cgYW5kIGRyb3AgdGhlIGNvbW1lbnRdCj4gU2ln
bmVkLW9mZi1ieTogU2VhbiBDaHJpc3RvcGhlcnNvbiA8c2VhbmpjQGdvb2dsZS5jb20+Cj4gW2Fu
dXA6IHVwZGF0ZWQga3ZtX3Jpc2N2X21tdV9pb3VubWFwKCldCj4gU2lnbmVkLW9mZi1ieTogQW51
cCBQYXRlbCA8YW51cC5wYXRlbEBvc3MucXVhbGNvbW0uY29tPgo+IC0tLQo+ICAgYXJjaC9yaXNj
di9rdm0vZ3N0YWdlLmMgfCA5ICsrKysrKysrLQo+ICAgYXJjaC9yaXNjdi9rdm0vbW11LmMgICAg
fCA1ICsrLS0tCj4gICAyIGZpbGVzIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKyksIDQgZGVsZXRp
b25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2FyY2gvcmlzY3Yva3ZtL2dzdGFnZS5jIGIvYXJjaC9y
aXNjdi9rdm0vZ3N0YWdlLmMKPiBpbmRleCAyNDFmNGMxOWNhMTguLjhlMDExZmU3NDk3NyAxMDA2
NDQKPiAtLS0gYS9hcmNoL3Jpc2N2L2t2bS9nc3RhZ2UuYwo+ICsrKyBiL2FyY2gvcmlzY3Yva3Zt
L2dzdGFnZS5jCj4gQEAgLTQ4MCw4ICs0ODAsMTUgQEAgYm9vbCBrdm1fcmlzY3ZfZ3N0YWdlX3Vu
bWFwX3JhbmdlKHN0cnVjdCBrdm1fZ3N0YWdlICpnc3RhZ2UsCj4gICAJCSAqIElmIHRoZSByYW5n
ZSBpcyB0b28gbGFyZ2UsIHJlbGVhc2UgdGhlIGt2bS0+bW11X2xvY2sKPiAgIAkJICogdG8gcHJl
dmVudCBzdGFydmF0aW9uIGFuZCBsb2NrdXAgZGV0ZWN0b3Igd2FybmluZ3MuCj4gICAJCSAqLwo+
IC0JCWlmICghKGdzdGFnZS0+ZmxhZ3MgJiBLVk1fR1NUQUdFX0ZMQUdTX0xPQ0FMKSAmJiBtYXlf
YmxvY2sgJiYgYWRkciA8IGVuZCkKPiArCQlpZiAoIShnc3RhZ2UtPmZsYWdzICYgS1ZNX0dTVEFH
RV9GTEFHU19MT0NBTCkgJiYgbWF5X2Jsb2NrICYmIGFkZHIgPCBlbmQgJiYKPiArCQkgICAgKG5l
ZWRfcmVzY2hlZCgpIHx8IHJ3bG9ja19uZWVkYnJlYWsoJmdzdGFnZS0+a3ZtLT5tbXVfbG9jaykp
KSB7Cj4gKwkJCWlmIChmbHVzaCkgewo+ICsJCQkJa3ZtX2ZsdXNoX3JlbW90ZV90bGJzX3Jhbmdl
KGdzdGFnZS0+a3ZtLCBzdGFydCA+PiBQQUdFX1NISUZULAo+ICsJCQkJCQkJICAgIChhZGRyIC0g
c3RhcnQpID4+IFBBR0VfU0hJRlQpOwo+ICsJCQkJZmx1c2ggPSBmYWxzZTsKPiArCQkJfQo+ICAg
CQkJY29uZF9yZXNjaGVkX3J3bG9ja193cml0ZSgmZ3N0YWdlLT5rdm0tPm1tdV9sb2NrKTsKPiAr
CQl9Cj4gICAJfQo+ICAgCj4gICAJcmV0dXJuIGZsdXNoOwo+IGRpZmYgLS1naXQgYS9hcmNoL3Jp
c2N2L2t2bS9tbXUuYyBiL2FyY2gvcmlzY3Yva3ZtL21tdS5jCj4gaW5kZXggZTkyZDU2NGY5Yzc3
Li5hYTQyODc2Y2U0ODcgMTAwNjQ0Cj4gLS0tIGEvYXJjaC9yaXNjdi9rdm0vbW11LmMKPiArKysg
Yi9hcmNoL3Jpc2N2L2t2bS9tbXUuYwo+IEBAIC05NCwxMSArOTQsMTAgQEAgdm9pZCBrdm1fcmlz
Y3ZfbW11X2lvdW5tYXAoc3RydWN0IGt2bSAqa3ZtLCBncGFfdCBncGEsIHVuc2lnbmVkIGxvbmcg
c2l6ZSkKPiAgIAo+ICAgCXdyaXRlX2xvY2soJmt2bS0+bW11X2xvY2spOwo+ICAgCWZsdXNoID0g
a3ZtX3Jpc2N2X2dzdGFnZV91bm1hcF9yYW5nZSgmZ3N0YWdlLCBncGEsIHNpemUsIGZhbHNlKTsK
PiAtCXdyaXRlX3VubG9jaygma3ZtLT5tbXVfbG9jayk7Cj4gLQo+ICAgCWlmIChmbHVzaCkKPiAg
IAkJa3ZtX2ZsdXNoX3JlbW90ZV90bGJzX3JhbmdlKGt2bSwgZ3BhID4+IFBBR0VfU0hJRlQsCj4g
ICAJCQkJCSAgICBzaXplID4+IFBBR0VfU0hJRlQpOwo+ICsJd3JpdGVfdW5sb2NrKCZrdm0tPm1t
dV9sb2NrKTsKPiAgIH0KPiAgIAo+ICAgc3RhdGljIGJvb2wgbmVlZF90b3B1cF9zcGxpdF9jYWNo
ZXNfb3JfcmVzY2hlZChzdHJ1Y3Qga3ZtICprdm0sIGludCBjb3VudCkKPiBAQCAtMjExLDEwICsy
MTAsMTAgQEAgdm9pZCBrdm1fYXJjaF9mbHVzaF9zaGFkb3dfbWVtc2xvdChzdHJ1Y3Qga3ZtICpr
dm0sCj4gICAKPiAgIAl3cml0ZV9sb2NrKCZrdm0tPm1tdV9sb2NrKTsKPiAgIAlmbHVzaCA9IGt2
bV9yaXNjdl9nc3RhZ2VfdW5tYXBfcmFuZ2UoJmdzdGFnZSwgZ3BhLCBzaXplLCBmYWxzZSk7Cj4g
LQl3cml0ZV91bmxvY2soJmt2bS0+bW11X2xvY2spOwo+ICAgCWlmIChmbHVzaCkKPiAgIAkJa3Zt
X2ZsdXNoX3JlbW90ZV90bGJzX3JhbmdlKGt2bSwgZ3BhID4+IFBBR0VfU0hJRlQsCj4gICAJCQkJ
CSAgICBzaXplID4+IFBBR0VfU0hJRlQpOwo+ICsJd3JpdGVfdW5sb2NrKCZrdm0tPm1tdV9sb2Nr
KTsKPiAgIH0KPiAgIAo+ICAgc3RhdGljIHZvaWQgbW11X3NwbGl0X21lbW9yeV9yZWdpb24oc3Ry
dWN0IGt2bSAqa3ZtLCBpbnQgc2xvdCkKCkhpIEFudXAsCgpMR1RNLAoKUmV2aWV3ZWQtYnk6IENs
w6ltZW50IEzDqWdlciA8Y2xlbWVudC5sZWdlckBsaW51eC5kZXY+CgpUaGFua3MsCgpDbMOpbWVu
dAoKCi0tIAprdm0tcmlzY3YgbWFpbGluZyBsaXN0Cmt2bS1yaXNjdkBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8va3ZtLXJpc2N2
Cg==

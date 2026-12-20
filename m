Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF0160A262D
	for <kvm-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 14:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dnZ8aE/w;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O17QKrg8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=92nmV7T/+FuWQUH6SCqPtxK5pLZzZSE+1NE8QrhP2Zo=; b=dnZ8aE/wbbRFp+vq6UcepqnGBh
	pJ+k/RYvMUMlph0RobJnGh9qv0J8PWYgSqUf1LiYFOME0BKPFyfxYVTmYv+KLIO0UmXCR/s3cRgKD
	fLFnj2BiXF+JCgAfO2NjeYN8HyXqWRlftiEEiDtadcsTq7t1dxkyRjtsH3petbF09QO/a3LxfF1Jf
	aI6YUcbYFBWWeypNCiRJi+vAEs8/GlVNbFZfCszeYy/gR3boUhdf9zHTZ4SDJmk43Nvga3ZH8l1Om
	yiVMBYqn60iihRlA1DAYWkU9rg10GlqTcEdoBmPTMG4y+DVhbN/+vH05YdcomFzO9joXoA1gao985
	pvjG/kcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHZc-00000006I7C-1uFf;
	Sun, 20 Dec 2026 14:07:40 +0000
Received: from out-75.mta0.migadu.com ([2001:41d0:1004:224b::4b] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHZZ-00000006I3B-09vh
	for kvm-riscv@lists.infradead.org;
	Sun, 20 Dec 2026 14:07:39 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=UbHNWtF24q5WA6uhxzQBPnO8tQaEQBF5ENJQGl6374U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797775652; v=1; x=1798380452;
 b=O17QKrg80My5EPUv4v27f8BkNhalr3eoF7haIgo1broYrYstt4msvWHc6DZvM4G9Kxxa/56b
 zv70psxVw8lUDOlEKClnBeI9XDSFCm3NaPTtIPsYl8ZsX++zNk+uscqSoEyeBCwx+IgxbDV84ZR
 /3q9eyQTlfktlBiH69MGtbHA=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 33cad3b293ea22e9;
	Sun, 20 Dec 2026 14:07:32 +0000
X-Mizu-Trace-ID: 33cad3b293ea22e9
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
Subject: [PATCH 0/7] RISCV: KVM: add SBI SSE extension support
Date: Sun, 20 Dec 2026 15:07:18 +0100
Message-ID: <20261220140727.1258131-1-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_060737_611538_51686985 
X-CRM114-Status: GOOD (  14.27  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBzZXJpZXMgYWRkcyBzdXBwb3J0IGZvciB0aGUgU0JJIFNTRSAoU3VwZXJ2aXNvciBTb2Z0
d2FyZSBFdmVudHMpCmV4dGVuc2lvbiB0byBSSVNDLVYgS1ZNLiBUaGUgZmlyc3QgZml2ZSBwYXRj
aGVzIHByZXBhcmUgZm9yIHRoZQpzdXBwb3J0IG9mIFNTRToKCi0gUGF0Y2ggMSBmaXhlcyBhIGJ1
ZyBpbiB0aGUgdkNQVSByZXNldCBwYXRoLiBUaGUgcmVzZXQgcmFuIHdpdGgKICBwcmVlbXB0aW9u
IGRpc2FibGVkLCBidXQgc29tZSByZXNldCBzdGVwcyBjYW4gc2xlZXAgKHRoZSBQTVUgcmVzZXQK
ICByZWxlYXNlcyBwZXJmIGV2ZW50cyBhbmQgdGhlIFNCSSByZXNldCBob29rcyB0YWtlIGxvY2tz
KS4gVGhlIHJlc2V0CiAgbm93IHJ1bnMgaW4gYSBzbGVlcGFibGUgY29udGV4dC4gVGhpcyBpcyBu
ZWVkZWQgYXMgd2VsbCBmb3IgU1NFCiAgd2hpY2ggY2FsbHMgc2xlZXBpbmcgZnVuY3Rpb24gaW4g
dGhlIHJlc2V0IHBhdGguCgotIFBhdGNoZXMgMiBhbmQgMyBhZGQgbmV3IGhvb2tzIHRvIHRoZSBL
Vk0gU0JJIGZyYW1ld29yazogZ2xvYmFsIGFuZAogIHBlci1WTSBpbml0L2V4aXQgaG9va3MsIGFu
ZCBhIHZjcHVfcG9zdF9pbml0IGhvb2sgdGhhdCBydW5zIG9uY2UgdGhlCiAgdkNQVSBjb25maWd1
cmF0aW9uIGlzIHJlc29sdmVkIGNvbXBsZXRlbHkuIFRoYXQgbmVlZGVkIGZvciBTU0UKICB0byBj
aGVjayBldmVudCBzdXBwb3J0LiBTb21lIGV2ZW50cyBuZWVkcyBzcGVjaWZpYyBoYXJkd2FyZQog
IGZlYXR1cmVzIGFuZCB0aGF0IG11c3QgYmUgcmVzb2x2ZWQgYmVmb3JlIGV2YWx1YXRpbmcgdGhh
dC4KCi0gUGF0Y2ggNCBhbGxvd3MgU0JJIGV4dGVuc2lvbnMgaGFuZGxlciB0byByZXN1bWUgdGhl
IGd1ZXN0IHdpdGhvdXQKICBhbnkgcmVnaXN0ZXIgdXBkYXRlLCB3aGljaCBpcyBuZWVkZWQgdG8g
cmV0dXJuIGZyb20gYW4gU1NFIGhhbmRsZXIuCgotIFBhdGNoIDUgZmFjdG9ycyB0aGUgY29tbW9u
IHZDUFUgcnVubmluZyBjaGVjayBpbnRvIGEgaGVscGVyIHNpbmNlCiAgdGhpcyBpcyB1c2VkIGFz
IHdlbGwgZm9yIFNTRSBzdXBwb3J0IHRvIGRldGVybWluZSBpZiBhIHZDUFUgaXMKICBydW5uYWJs
ZS4KCkZpbmFsbHksIHBhdGNoIDYgYWRkcyB0aGUgU1NFIGV4dGVuc2lvbiBpdHNlbGYgYW5kIHBh
dGNoIDcgZGVsaXZlcnMgUE1VCmNvdW50ZXIgb3ZlcmZsb3dzIHRvIHRoZSBndWVzdCBhcyBMT0NB
TF9QTVVfT1ZFUkZMT1cgU1NFIGV2ZW50cyB3aGVuIHRoZQpndWVzdCBlbmFibGVkIHRoYXQgZXZl
bnQuCgpUaGlzIHNlcmllcyBhcHBsaWVzIG9uIHRvcCBvZiB0aGUgTGludXggUklTQy1WIFNCSSBT
U0Ugc3VwcG9ydCBbMV0gc2luY2UKaXQgdXNlcyBkZWZpbmVzIGZyb20gaXQuIGl0IHdhcyB0ZXN0
ZWQgdXNpbmcgYm90aCBrdm0tdW5pdC10ZXN0cyBTU0UKdGVzdHMgYW5kIGEgTGludXgga2VybmVs
IHJ1bm5pbmcgdGhlIFNTRSB0ZXN0IG1vZHVsZS4gQWRkaXRpb25uYWwgdGVzdHMKaGF2ZSBiZWVu
IGFkZGVkIHRvIGt2bS11bml0LXRlc3RzIHRvIHZhbGlkYXRlIEtWTSBzcGVjaWZpYyBzdXBwb3J0
wqBbMl0uCgpMaW5rOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC1yaXNjdi8yMDI2MTIw
MjA3MDAwMy40MjQ5MS0xMi16aGFuZ3poYW5wZW5nLmphc3BlckBieXRlZGFuY2UuY29tLyN0IFsx
XQpMaW5rOiBodHRwczovL2dpdGh1Yi5jb20vY2xlbWVudGxlZ2VyL2t2bS11bml0LXRlc3RzL3Ry
ZWUvZGV2L2NsZWdlci9zc2VfZW5oYW5jZWQgWzJdCgpDbMOpbWVudCBMw6lnZXIgKDcpOgogIFJJ
U0NWOiBLVk06IHJ1biB2Y3B1IHJlc2V0IGluIHNsZWVwYWJsZSBwcm9jZXNzIGNvbnRleHQKICBS
SVNDVjogS1ZNOiBhZGQgZ2xvYmFsIGFuZCBwZXItVk0gaW5pdC9leGl0IGhvb2tzIGZvciBTQkkg
ZXh0ZW5zaW9ucwogIFJJU0NWOiBLVk06IGFkZCB2Y3B1X3Bvc3RfaW5pdCBob29rIGZvciBTQkkg
ZXh0ZW5zaW9ucwogIFJJU0NWOiBLVk06IGFsbG93IHJldHVybmluZyB0byBndWVzdCB3aXRob3V0
IHVwZGF0aW5nIHJlZ2lzdGVycwogIFJJU0NWOiBLVk06IGFkZCBrdm1fcmlzY3ZfdmNwdV9ydW5u
aW5nKCkgaGVscGVyCiAgUklTQ1Y6IEtWTTogYWRkIFNCSSBTU0UgZXh0ZW5zaW9uIHN1cHBvcnQK
ICBSSVNDVjogS1ZNOiBhZGQgU0JJIFNTRSBQTVUgb3ZlcmZsb3cgZXZlbnQgc3VwcG9ydAoKIGFy
Y2gvcmlzY3YvaW5jbHVkZS9hc20vY3NyLmggICAgICAgICAgICAgIHwgICAgMyArLQogYXJjaC9y
aXNjdi9pbmNsdWRlL2FzbS9rdm1faG9zdC5oICAgICAgICAgfCAgICA4ICsKIGFyY2gvcmlzY3Yv
aW5jbHVkZS9hc20va3ZtX3ZjcHVfcG11LmggICAgIHwgICAgMiArCiBhcmNoL3Jpc2N2L2luY2x1
ZGUvYXNtL2t2bV92Y3B1X3NiaS5oICAgICB8ICAgMzMgKwogYXJjaC9yaXNjdi9pbmNsdWRlL2Fz
bS9rdm1fdmNwdV9zYmlfc3NlLmggfCAgIDcyICsrCiBhcmNoL3Jpc2N2L2luY2x1ZGUvdWFwaS9h
c20va3ZtLmggICAgICAgICB8ICAgIDEgKwogYXJjaC9yaXNjdi9rdm0vTWFrZWZpbGUgICAgICAg
ICAgICAgICAgICAgfCAgICAxICsKIGFyY2gvcmlzY3Yva3ZtL21haW4uYyAgICAgICAgICAgICAg
ICAgICAgIHwgICAyMyArLQogYXJjaC9yaXNjdi9rdm0vdmNwdS5jICAgICAgICAgICAgICAgICAg
ICAgfCAgIDQ3ICstCiBhcmNoL3Jpc2N2L2t2bS92Y3B1X2NvbmZpZy5jICAgICAgICAgICAgICB8
ICAgIDEgKwogYXJjaC9yaXNjdi9rdm0vdmNwdV9wbXUuYyAgICAgICAgICAgICAgICAgfCAgIDM3
ICstCiBhcmNoL3Jpc2N2L2t2bS92Y3B1X3NiaS5jICAgICAgICAgICAgICAgICB8ICAxMTAgKy0K
IGFyY2gvcmlzY3Yva3ZtL3ZjcHVfc2JpX3NzZS5jICAgICAgICAgICAgIHwgMTMxMyArKysrKysr
KysrKysrKysrKysrKysKIGFyY2gvcmlzY3Yva3ZtL3ZtLmMgICAgICAgICAgICAgICAgICAgICAg
IHwgICAgOCArCiAxNCBmaWxlcyBjaGFuZ2VkLCAxNjI1IGluc2VydGlvbnMoKyksIDM0IGRlbGV0
aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGFyY2gvcmlzY3YvaW5jbHVkZS9hc20va3ZtX3Zj
cHVfc2JpX3NzZS5oCiBjcmVhdGUgbW9kZSAxMDA2NDQgYXJjaC9yaXNjdi9rdm0vdmNwdV9zYmlf
c3NlLmMKCi0tIApDbMOpbWVudCBMw6lnZXIKCi0tIAprdm0tcmlzY3YgbWFpbGluZyBsaXN0Cmt2
bS1yaXNjdkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8va3ZtLXJpc2N2Cg==

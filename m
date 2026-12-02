Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73CF606A33B
	for <kvm-riscv@archiver.kernel.org>; Wed,  2 Dec 2026 14:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OIkJj9iL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=H+URMdqG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=auOIOjkbOhxam7nKhYc/P+FPAxCpc2nlzd2G1BzHtns=; b=OIkJj9iLVW2YyJmXr6nt5FhXa3
	R2s/7h7izHVOmWOznSo1EchHQPJy2+uyTaopfZjXjRTeZcDJEKsvDQiz1t6gWWCKMWUqnadHsFteK
	Csh7O2iYlPSj2q/fBHhSgN7+mMaP42cak/kUInvZtjmkhhOetGJzEGZnZPLLyzl26iLVT7nJ9z3hH
	RXCPzwWXwD1iSecCEePKfkLjBCzH+ssJOQY952GisxHee6YniEnJeRcw4BMzDx03tfjVwLOn43VwR
	vjbDMhghnl9/vTkC6vvyW2lQTAP6sOpokImKaSGIL057lNZ7dk3IeTt/0VMGvgiNtyP8mijJwgbE3
	Yw89bTDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlS6-0000000BmJc-2IbS;
	Wed, 02 Dec 2026 14:36:58 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlS3-0000000BmIF-320C
	for kvm-riscv@lists.infradead.org;
	Wed, 02 Dec 2026 14:36:57 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-491846221ffso11524607f8f.3
        for <kvm-riscv@lists.infradead.org>; Wed, 02 Dec 2026 06:36:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222214; cv=none;
        d=google.com; s=arc-20260327;
        b=fI8tcNidHv+gbbSFVkb8bipGsRPoRg00g8Nr3O3GdjMZlWIpmv5vdbawpPU5Z+zBNG
         p7uKo9tNYfSyqRl6xNpiJAD/LRm/7uzw0i6lpkvww5HPBw8udbS7jWCcYCA8Ywg0pzjM
         f7jq+OiwynGSaCwJCZbQse7yIfraNfRVDXClXTDL5c2YLsjmB/bj75hLjADlGa/iTKv/
         A5P0MznyrlK7YgRbfEOj56dX2jhlz/Uujx6hegKbDHSeOTIf3gSOEy1TwtTnWC92pm1I
         9wRXTfADQAYad9MrZf9Oj3qcgHJfwXczwZTMzm58tRXBXZ/vpqAYJR5Cmjnure4QlUtE
         5zdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        fh=qqcjbo9dg7tBzGBcJFHAkspPKFwR3Fu2EO/TZ5v4B88=;
        b=MttKbAwU+RjMKFB7FAQw9hyVJ/TwWwDwnL0D6piwKqcMTEyO49+LXAu8447sY2MWF5
         g32KH5XHp+SyUjq/as1WiglTqhcFLHwcs42BNTCTv0TTICVywHHWH4xL4SYdGzes4uBB
         VQNl8WzroWgw9iU9JpMeH86ve9J/wB+4eYkRE7oTcn7IqzRe6XtM7Sa78Bj6A+3kucpW
         WttLxuOLTxyj+ALMyKP28ZAkXYO9VF30I62GVWNQ1RghphBFfuRXqEKjA/+XlAk4weB3
         nIlm3UB2XfOXKvDvGNevLj0gpdxt3/U3zdW77ztoTRQeEzEfSfCWnADUnF6U2ZjfHG/2
         oKmA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796222214; x=1796827014; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=H+URMdqGyr0d0mW+yhny0WFU7vCK8KFhzSdBHnze54XbleKutv/BLld8H9vxw5JM8B
         Bm4AImUy8afqaek1hhmG87h3h1RJaxtesMCgpuT9YBeonW5xSyNmANlIacsQmujYSnnh
         C4nTDERDhU3b/vTJ41zsZBIIRVcmKpNdClT3pqvEgjDHzfTtvuJBy367feXpLoqKnx71
         TIX8BaDt5emwKl8HnUNyqdRH7Mum9GzI8rxDdXXSoZFOOvd7q2ItnPtEOHAkmRX4dB9V
         usbKSZcAajMpgo+1guEYTi39Z5TE+qsfMKdKJ8oL2sJDr4Jk9BIAuHIltyOPoe7n5K4B
         ezZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222214; x=1796827014;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=hvY5kmVm3pKQb9vOyECu0eIqRlPLu7Dav6Vwsh72WCujXPNqNBP7H+cPUhBTgwUi3D
         BVIHqhp0U5Yq98w6Bx4ASXKgVMumw+Qg3n5GaB3iFub1EvO+gSE8NANtnwzo9ENaDUmX
         lkDoBXEc0I08//uT4exhK03tY/a54QhSSSCnJf+2/FdsdVU43YbkdrxjfsvTtpleqDRc
         sE/kft7/ecaTcCFyVdERcle5AgOzYv6r4mfkKT26iMieBIw5eEEx9aScejsPtX3Aink1
         GbnCnTYFWExjXW7GtcHw72MmVE5TuqRTdfg5HzZ/Se16cl0hhUZysrMR9f0Te2i3JxyU
         Yelg==
X-Forwarded-Encrypted: i=1; AL+hErEvwH5RRi90ENUwXrz2/mI5JMOiHjoXop7kV22PsvhX9wObrci1TaggfZASxMox/wVqgqBO8GY+EeM=@lists.infradead.org
X-Gm-Message-State: APuU4Z8C6cK9E+v+Ls3ijiqdGZVZbWtNKqCbOAATJegdiBFzUKSlj8D3
	aTJM2VYv1zsh8MiHAbzkC+wODUOVJyJmg6iqnoqXyv1aC1ovWvUaPmLT9D382spbCiVTNe2IDAp
	LJXNnXdkdtp5sZRYTMkSpZnmfe6h9Fj+LNFbVH2YENg==
X-Gm-Gg: AZFdTZe9A9XCBBzrGTqeleJM/mR6oFMVwB5N4xcOGVip223gURC7rF1eMI1UIbHz3N8
	PEU0V+FJ/GXCuccsN1ULkY31dWoqsPzRQ7qN8nbgFobqExOewvQNrVHLfAKxpIBfUKNmP3iUzuQ
	GLQNuV0Y49+jhPUz5JcTgkvIVX11MTq6ovfUGbE6q9qezzp8vjycr+mzEXqdjY/RAyc3JDbCDQt
	uXWY1MXxnOeI5KqaCXBcSYCWZBMJgxXimOcUjNaa9d5WVXve5v/DqmlDrv1X4xkFRx+izKvTdtG
	zCt5xGD77Nn+dHqa+PsnI07GqWV2QyEznYbCscxABxcyYt1w1iiBj9o7LurCeXp3L885dpcECwF
	lC8nJJNRB534VbqCELspfYkY0LSYAQzqChKRC4FQtlnvHQk256nGbU1Hso/wKdQF9xhtmUcScIB
	R1anw/2a5jfDIq+tR8Xd/JbpQ1ewDkb7uAsF+qBwJ/9GzFM32npoCavg==
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bb887ffee2mr767556035e9.9.1796222213652; Wed, 02 Dec 2026
 06:36:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com> <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:06:42 +0530
X-Gm-Features: Aa3M54pao9K9wql_N45GKeyc0PHc-VugHBlfJcqDzi-GKBAvUpWGWCjBhnlcoDI
Message-ID: <CAAhSdy3LNa884g5rLf6azM2VdU_oat04kwxtqdTeAS-8iifczw@mail.gmail.com>
Subject: Re: [PATCH v4 09/20] RISC-V: KVM: Don't pass stack copies of pXd to pXd_offset()
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Russell King <linux@armlinux.org.uk>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>, 
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Jonas Bonn <jonas@southpole.se>, 
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, Stafford Horne <shorne@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_063655_791406_BB8E357F 
X-CRM114-Status: GOOD (  18.69  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMSwgMjAyNiBhdCAxMDozOOKAr1BNIFllb3JldW0gWXVuIDx5ZW9yZXVtLnl1
bkBhcm0uY29tPiB3cm90ZToKPgo+IFRoZSBiZWhhdmlvdXIgb2YgcFhkcF9nZXQoKSB3aWxsIGNo
YW5nZSB3aXRoIGdlbmVyaWMgY29tcGlsZS10aW1lIGZvbGRlZAo+IHBhZ2UgdGFibGVzLiBUbyBw
cmVwYXJlIGZvciB0aGF0LCByZXdvcmsgZ2V0X2h2YV9tYXBwaW5nX3NpemUoKSB0byBhdm9pZAo+
IHBhc3NpbmcgdGhlIGFkZHJlc3Mgb2YgYSBzdGFjayBjb3B5IG9mIGEgcFhkIHRvIHBYZF9vZmZz
ZXQoKSwgc28gdGhhdAo+IHRoZSBmb2xkZWQgZW50cmllcycgdmFsdWUgaXMgaWdub3JlZC4KPgo+
IFJlcGxhY2UgdGhlc2UgdXNlcyBvZiBzdGFjay1iYXNlZCBwWGQgdmFsdWVzIHdpdGggcFhkX29m
ZnNldF9sb2NrbGVzcygpLgo+IFRoZXJlIHNob3VsZCBiZSBubyBmdW5jdGlvbmFsIGNoYW5nZS4K
Pgo+IExpbms6IFsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvMDAxOWQ2NzUtY2UzZC00
YTVjLTg5ZWQtZjEyNmM0NTE0NWM5QGtlcm5lbC5vcmcvCj4gVGVzdGVkLWJ5OiBNdWhhbW1hZCBV
c2FtYSBBbmp1bSA8dXNhbWEuYW5qdW1AYXJtLmNvbT4KPiBSZXZpZXdlZC1ieTogRGF2aWQgSGls
ZGVuYnJhbmQgKEFybSkgPGRhdmlkQGtlcm5lbC5vcmc+Cj4gU2lnbmVkLW9mZi1ieTogWWVvcmV1
bSBZdW4gPHllb3JldW0ueXVuQGFybS5jb20+CgpMR1RNLgoKUmV2aWV3ZWQtYnk6IEFudXAgUGF0
ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+CgpSZWdhcmRzLApBbnVwCgo+IC0tLQo+ICBhcmNoL3Jp
c2N2L2t2bS9tbXUuYyB8IDIwICsrKysrKysrKysrKy0tLS0tLS0tCj4gIDEgZmlsZSBjaGFuZ2Vk
LCAxMiBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2FyY2gv
cmlzY3Yva3ZtL21tdS5jIGIvYXJjaC9yaXNjdi9rdm0vbW11LmMKPiBpbmRleCA3MzhkOWVlMWVh
YzlkLi41ZDUyMjVmMDA2ZWU1IDEwMDY0NAo+IC0tLSBhL2FyY2gvcmlzY3Yva3ZtL21tdS5jCj4g
KysrIGIvYXJjaC9yaXNjdi9rdm0vbW11LmMKPiBAQCAtNDUwLDEwICs0NTAsMTAgQEAgc3RhdGlj
IGludCBnZXRfaHZhX21hcHBpbmdfc2l6ZShzdHJ1Y3Qga3ZtICprdm0sCj4gIHsKPiAgICAgICAg
IGludCBzaXplID0gUEFHRV9TSVpFOwo+ICAgICAgICAgdW5zaWduZWQgbG9uZyBmbGFnczsKPiAt
ICAgICAgIHBnZF90IHBnZDsKPiAtICAgICAgIHA0ZF90IHA0ZDsKPiAtICAgICAgIHB1ZF90IHB1
ZDsKPiAtICAgICAgIHBtZF90IHBtZDsKPiArICAgICAgIHBnZF90ICpwZ2RwLCBwZ2Q7Cj4gKyAg
ICAgICBwNGRfdCAqcDRkcCwgcDRkOwo+ICsgICAgICAgcHVkX3QgKnB1ZHAsIHB1ZDsKPiArICAg
ICAgIHBtZF90ICpwbWRwLCBwbWQ7Cj4KPiAgICAgICAgIC8qCj4gICAgICAgICAgKiBEaXNhYmxl
IElSUXMgdG8gcHJldmVudCBjb25jdXJyZW50IHRlYXIgZG93biBvZiBob3N0IHBhZ2UgdGFibGVz
LAo+IEBAIC00NjksMTUgKzQ2OSwxOCBAQCBzdGF0aWMgaW50IGdldF9odmFfbWFwcGluZ19zaXpl
KHN0cnVjdCBrdm0gKmt2bSwKPiAgICAgICAgICAqIHZhbHVlKSBhbmQgdGhlbiBwKmRfb2Zmc2V0
KCkgd2Fsa3MgaW50byB0aGUgdGFyZ2V0IGh1Z2UgcGFnZSBpbnN0ZWFkCj4gICAgICAgICAgKiBv
ZiB0aGUgb2xkIHBhZ2UgdGFibGUgKHNlZXMgdGhlIG5ldyB2YWx1ZSkuCj4gICAgICAgICAgKi8K
PiAtICAgICAgIHBnZCA9IHBnZHBfZ2V0KHBnZF9vZmZzZXQoa3ZtLT5tbSwgaHZhKSk7Cj4gKyAg
ICAgICBwZ2RwID0gcGdkX29mZnNldChrdm0tPm1tLCBodmEpOwo+ICsgICAgICAgcGdkID0gcGdk
cF9nZXQocGdkcCk7Cj4gICAgICAgICBpZiAocGdkX25vbmUocGdkKSkKPiAgICAgICAgICAgICAg
ICAgZ290byBvdXQ7Cj4KPiAtICAgICAgIHA0ZCA9IHA0ZHBfZ2V0KHA0ZF9vZmZzZXQoJnBnZCwg
aHZhKSk7Cj4gKyAgICAgICBwNGRwID0gcDRkX29mZnNldF9sb2NrbGVzcyhwZ2RwLCBwZ2QsIGh2
YSk7Cj4gKyAgICAgICBwNGQgPSBwNGRwX2dldChwNGRwKTsKPiAgICAgICAgIGlmIChwNGRfbm9u
ZShwNGQpIHx8ICFwNGRfcHJlc2VudChwNGQpKQo+ICAgICAgICAgICAgICAgICBnb3RvIG91dDsK
Pgo+IC0gICAgICAgcHVkID0gcHVkcF9nZXQocHVkX29mZnNldCgmcDRkLCBodmEpKTsKPiArICAg
ICAgIHB1ZHAgPSBwdWRfb2Zmc2V0X2xvY2tsZXNzKHA0ZHAsIHA0ZCwgaHZhKTsKPiArICAgICAg
IHB1ZCA9IHB1ZHBfZ2V0KHB1ZHApOwo+ICAgICAgICAgaWYgKHB1ZF9ub25lKHB1ZCkgfHwgIXB1
ZF9wcmVzZW50KHB1ZCkpCj4gICAgICAgICAgICAgICAgIGdvdG8gb3V0Owo+Cj4gQEAgLTQ4Niw3
ICs0ODksOCBAQCBzdGF0aWMgaW50IGdldF9odmFfbWFwcGluZ19zaXplKHN0cnVjdCBrdm0gKmt2
bSwKPiAgICAgICAgICAgICAgICAgZ290byBvdXQ7Cj4gICAgICAgICB9Cj4KPiAtICAgICAgIHBt
ZCA9IHBtZHBfZ2V0KHBtZF9vZmZzZXQoJnB1ZCwgaHZhKSk7Cj4gKyAgICAgICBwbWRwID0gcG1k
X29mZnNldF9sb2NrbGVzcyhwdWRwLCBwdWQsIGh2YSk7Cj4gKyAgICAgICBwbWQgPSBwbWRwX2dl
dChwbWRwKTsKPiAgICAgICAgIGlmIChwbWRfbm9uZShwbWQpIHx8ICFwbWRfcHJlc2VudChwbWQp
KQo+ICAgICAgICAgICAgICAgICBnb3RvIG91dDsKPgo+Cj4gLS0KPiAyLjQzLjAKPgoKLS0gCmt2
bS1yaXNjdiBtYWlsaW5nIGxpc3QKa3ZtLXJpc2N2QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9rdm0tcmlzY3YK

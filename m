Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9DDD606A682
	for <kvm-riscv@archiver.kernel.org>; Wed, 23 Dec 2026 09:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0AKv6PwM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bJbIFJJU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e1DFnUMD4TNnptHn8PFI7F+8d18ylQAPGAjjbdPmSmg=; b=0AKv6PwMwQnPBev4l3tdsoEpTA
	ovw6nXJ+5RnHhQwVZbL+gmSqXvOOEwjxnXLz3vN5oYmbCbE39QxWSgoUpbtR1XlHPqt21Ox/42JVt
	EpIUhipxft1eBPnFEQHZ4f4s89qqMGozpue8tbWvg7lUY84J7yMWqWQCz6MTBGbzKkP6mfnRFnFS0
	y9BDYO5n9pe0o2u4Thmp7ijgFLf0MepGYrOFBrZSotcjqH7zbaa8JUP6B33qKEms8K4nSJqIdLOjl
	yu3U1sEryZBN+LXbJzp5dasnWSFeXE6vyf5w2XlNsFZmcyn48/amDSzadZCJKNSN5H/dWFI7vAPGF
	YWL3mChg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIp7-0000000CuLm-1w1T;
	Wed, 23 Dec 2026 09:39:53 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIp4-0000000CuKn-1j7n
	for kvm-riscv@lists.infradead.org;
	Wed, 23 Dec 2026 09:39:51 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38a3a7cb097so3246288eec.0
        for <kvm-riscv@lists.infradead.org>; Wed, 23 Dec 2026 01:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798018789; x=1798623589; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4FfDAmVv4r1BLIqOjKfGme2VeZ7jNqmVQdp8nSKUdmE=;
        b=bJbIFJJU+myK+kFUQ/KPANhig9oH3ErIWAA9DCXIjaGizKPjzkCCywE8mGgcG1Rt52
         7PzsAwTihWa1YOpguMdjE98ua6B6yCZmYVMySMc8jp3EOgwv+gG9YvwI7P0Q0io2eZia
         QLLwzRYmqhiMhVNbofehoBJ08p8tGd5e93bOCu/6KHsZ1CcPQS/Bflv83OhjlrdmrPjP
         G0T/oomrmvwsefElIBCmk6+M04sxmG1+VtgHz2NYs7owZhM2/sU18qE7GDVE4CZztaBI
         e3x9XC5dGeT6xZO4u0znPnVa7fg/kyXvQX0xJYQlHgaXktFBX5u/y/PHwqHBb26cXnxj
         CApw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018789; x=1798623589;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4FfDAmVv4r1BLIqOjKfGme2VeZ7jNqmVQdp8nSKUdmE=;
        b=NVN3EkEOHsCeoP9vijE8sRXyODikS37nPU0eWSYYqGf6sFI4ZlCezJndNC9oarbbxk
         MQLSzmsGxwublmmkTlVZoRTx5mX28Eribe4v33tysVE0EcKlt6UIZE7uz4TRTs9DdtLa
         EX/jen0DOn1IEwAwcnjlTHarz4cXOrxzzWC5UA/+MscCmeSqPBASQu4qTGkdpSCIYUlY
         MOOxDDse6KN75xJUYcrWuzKLzLFUDz7e3YDpx9dpQYdSqMBwiM7LdMarE60ap8xIcnQf
         QhOggN3UKQkRy8DfeKwXYBw8x1ZbYXzaVbeeH1fUGSBqbwL13c2ZusRd+9ChzakqS1Hr
         LcBA==
X-Forwarded-Encrypted: i=1; AL+hErHR1Pc8ZHf7y6AeVSppO4BVsHJWneydFI8BznS2MEHUXehe+a23qYZymIQt1eapjrJ5nCJJP0awhC4=@lists.infradead.org
X-Gm-Message-State: AB4q+uHN1I8OUbva0bij5pOcdkJalwy94HLGxgNs9bRe2YXF+l6fgWXI
	FOGn+LYBqFV3V7904RsQuKko9gEIw7H5AUAHT4zd2Vh1IyWAZ3FaU0OeK8J4Mlbr9t0=
X-Gm-Gg: AZFdTZe4hkuX0hWhMFDs4z2pmIEWiO+FcpdCp4Lii0r/YLR9uQsYb6ndgrXGBJGJ3BC
	kQHE9kXSGnV5PSbaG39NH1W/SCBY7M7HXiXlVoXlNku4vpJfa/rhKzY0w5dJk45cjoArGt4/6O1
	T1+ksT5hoASKUmdT6DtVzLZRgSsrx6C8inSS+XRba4+KUf9/8SuXlNSMfKLdLSI1Lv61zjgi98d
	NTqC1Lip9QC9MS2oNuNgXVkUDo6mXuRj4bdnk5gx6N66/d1nwl850hHyguu6nF+e6Ch7WrCn0I9
	f1WpKCJH9hDfvgVpW6rq4ku6ZX3dmo5fTeK2u0SCkt9Z1wJ8jzAW9qJUhD9jjE5cKSe/LGvJHjL
	C2kDQhulOJG0tdgmOfSDMZ0OugYKQ2L/gM2zhlGrssPx9JNtKO1OSD9VD0X3Ir9GrWef9Ueat3s
	FLoGHtW1FbWnVeFIiIHJ0I1p7VcmlnYlIrAP15FHZks38XQWw5QcJtNiQH6CRI0zwSmAkhSa7Ju
	EdlLAu/+Fac3jFnjcVdmWJefD6kb5+Nga7/Z8FbbuOOPohgifE1ACYhi2mZgP4NIx1YWyMzBInQ
	sYU4kki9PxHWpa6odEPKw9vxb+aUlptyPZUJwwBhiNffdpA9VNyTh5NgJqd3pO2WSBtHk9ohrjn
	DI5ospLrBPW9SiRk6XNhCJ6oK5w==
X-Received: by 2002:a05:7300:7256:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-38b2787c522mr5262789eec.7.1798018789295;
        Wed, 23 Dec 2026 01:39:49 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm43172540eec.26.2026.12.23.01.39.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 01:39:48 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: clement.leger@linux.dev
Cc: linux-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	anup@brainfault.org,
	alex@ghiti.fr,
	atish.patra@linux.dev,
	himanshu.chauhan@oss.qualcomm.com
Subject: Re: [PATCH 7/7] RISCV: KVM: add SBI SSE PMU overflow event support
Date: Wed, 23 Dec 2026 17:39:15 +0800
Message-ID: <20261223093939.46798-2-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261220140727.1258131-8-clement.leger@linux.dev>
References: <20261220140727.1258131-8-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_013950_452376_8BA391D2 
X-CRM114-Status: UNSURE (   4.86  )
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
X-Spam-Status: No, score=-8.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQ2zDqW1lbnQsCgpEaWQgeW91IHRlc3QgdGhpcyB3aXRoIFBNVSBvdmVyZmxvd3MgZGVsaXZl
cmVkIHZpYSBTU0Ugb24gdGhlIGhvc3QKYXMgd2VsbCwgb3Igd2l0aCB0aGUgaG9zdCB1c2luZyB0
aGUgcmVndWxhciBQTVUgaW50ZXJydXB0PwoKV2hlbiBhIGhvc3QgUE1VIFNTRSBpbnRlcnJ1cHRz
IGEgZ3Vlc3QsIHJ2cG11X292Zl9oYW5kbGVyKCkgdXBkYXRlcwp0aGUgY291bnRlciBhbmQgcGVy
aW9kIGJ1dCBza2lwcyBwZXJmX2V2ZW50X292ZXJmbG93KCkuIFRoYXQgYWxzbwpza2lwcyBrdm1f
cmlzY3ZfcG11X292ZXJmbG93KCkgZm9yIGEgS1ZNLW93bmVkIGV2ZW50LCBzbyBuZWl0aGVyCnRo
ZSBndWVzdCBTU0UgaW5qZWN0aW9uIG5vciB0aGUgSVJRIGZhbGxiYWNrIGhlcmUgZ2V0cyBhIGNo
YW5jZQp0byBydW4gZm9yIHRoYXQgb3ZlcmZsb3cuCgpIb3cgYWJvdXQgaGFuZGxpbmcgS1ZNLW93
bmVkIGV2ZW50cyBzZXBhcmF0ZWx5IHdoaWxlIGtlZXBpbmcgdGhlCmd1ZXN0IHNhbXBsZSBmaWx0
ZXIgZm9yIGhvc3QgcGVyZiBldmVudHM/IEkgY2FuIGhlbHAgd2l0aCB0aGUgaG9zdApQTVUgc2lk
ZSBhbmQgdGVzdCBib3RoIGRlbGl2ZXJ5IG1vZGVzIHdpdGggeW91LgoKVGhhbmtzLApaaGFucGVu
ZwoKLS0gCmt2bS1yaXNjdiBtYWlsaW5nIGxpc3QKa3ZtLXJpc2N2QGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9rdm0tcmlzY3YK

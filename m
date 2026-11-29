Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F8F606A323
	for <kvm-riscv@archiver.kernel.org>; Sun, 29 Nov 2026 16:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JcjkSa+E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gtoVZeC2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RvUJLtVpeG2GvWEIts77LLdNCGoQLQTP3TwjgYlynKY=; b=JcjkSa+EZMiyKC9xlvnDNWa/It
	bXHHzq1iyXuFgInxYMfDRAmP8zVE7BCywkuToshBPqB5aLYyANkg/blR1XF4/guKMZTog+GBvjc6U
	h80nVpR3MMOa0Sa3jAIwdFki6LXk0YewMIdwqOYYYUxHMn5DTlGPp2FtnPVTOaBAm4UdZCWNLk7RA
	vwgnzjp8yWhy5b/+ystPA3bXUJsk1mk6pH9aiRCArf9Tzo5R4J1s44DysFB/FmAY/QroU06gE/zHF
	Fau7JYasyRlT+saSkJOivm3SdjSz/uNVZm54rjTmpJ986JUVZ+0ESJ2uW+UesKTYmQ169NTGwMU88
	KI5dQJ2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhwi-00000002G9j-42Ty;
	Sun, 29 Nov 2026 16:40:12 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhwf-00000002G9I-47s7
	for kvm-riscv@lists.infradead.org;
	Sun, 29 Nov 2026 16:40:12 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38699cf08dfso12831437eec.1
        for <kvm-riscv@lists.infradead.org>; Sun, 29 Nov 2026 08:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970409; x=1796575209; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=gtoVZeC2bDiG5lKFdYR13j8qPI7ACvXa4VJ3MOBc0jrs7CMKKAe00hsua75XEadZB6
         YiYJzViPrWzl3+6OsA3eWquCWZtwRqbwqm5hnbSznlqAKyxRW8KwoL+gi2PkmCjzQsTe
         K5gF4umhj0oaamq3n60VPvqOXF59ZZTsWqE5T5MEUopXJqjntWEgcmRErL85XGPYneKU
         aSXTa7Y9xbBw+KsuL2BFkgION2/r7bDrUZDcDrrvAYtFow6BboCVWcy2MsiPc3k3O7O0
         rXFly1IiQZHT6BgA2bUvjJP8t5QYs30SYOqN0Kq5/NtEIzAX8xI81tUlXdtN8ScoybP5
         P4Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970409; x=1796575209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=paz3tqKzUhnnFzefCJZIgbCASAw6tGHCZNIotfBWfo4FFAb2iCpV41KTISpYOndcHw
         AvIAqlsO5XSFX5LH3X2sbC7pnknSJkhFc3PurBwzKZWqn/F5SW94s53WS5pOAsL7xUpu
         HZjq4HU/kNgpsI4nhoiYqz0DiAdpCNjX7Ha4JuLhHN5PMpNEMezKiQANSrzoKoxSsNmT
         myoAcMgoN0TYf/Gl06ObbrCshIBfvIu+RgK38OZ19w3MVRNuLf7aV8JjmXFxiTbF7s+M
         rUvL9FjlQSNpxFMKfx4TevyV+WuQqufBSeaZ8zFM9eJ9dBuFULRIePQrcrvePF4GIPyr
         /I9g==
X-Forwarded-Encrypted: i=1; AL+hErG6U4f0/VW4V9ShLDKAqU1nz+k6vqTvylOEYHjHpF7YzYjKvTmNvbJJpTSWzfCRnCJhTXD/nL+K8tA=@lists.infradead.org
X-Gm-Message-State: APuU4Z87Few5rREK6wMcs9z16x4MeKrCjhkML4ryYhALdTKYf5U9O1/B
	zeSad3DNCi5b59dvWq999iIxXYqZE2l2Txn/NS3EpLyii2n8c1Clg9AoaTfNSiFofeA=
X-Gm-Gg: AZFdTZfaFw+PNxZIdTKRQhaWMnooHe4x0v6m6lgOZT1U/4amWJ6/rxudfYCoHzZeOtQ
	DbttwLxrtUCUAUvUSSU0JgkS6uYRokxEX7QuGfD4X3b4g2YDpqCmVPnjyS0b406SxqZaQYECF1Q
	+30qEiveZXpTz7/fmaGYWS8K4FsGtHYslCLOI4e8MPZL8qwFYYZyQtM0A++AeyfJYlTUx95Od5H
	QS4kEo3FA8hX6dUHorlKGjuCCbmM4wuFq5Xnpi7ofHE0S1MxEbhftTfKD0MAYWYTYLd9xuk4z7B
	vEQnrL1LeANZqsGZL9SDCFg7YmtWcaI1CL4m6Cj6OCI+zisjdVCO5v2oLgmGebx0n3Rzj2Ectst
	EjU+xCBTJqmaxzgVgZ35tcisQNEwCScyKVRvEizkjYDE5HCHn+FyG8A7lpBBpXZ9RTguS3I5tR2
	VmTrURG7GkOrK9lBYPk08J3HDUiZTQ2tI4XvGCISPfw4aCR23lKZjyMBTchV3OfVkcvXGG78fnd
	uZQXz/+lR3y3K3blbRqWS9dgEDdvYQWLg38YgPLKYnZKnkpzn7Jrzr2JSfBMr7RGSeKMQMKMjh/
	Q7ssETITnx0F4M9gW9gHKaH66RoxswEU//3P4dDy+2dc3pPZWJ0OLwp/zI0TV1MlKafWkYEzbLd
	hwbkXsjCZfGIV71TM
X-Received: by 2002:a05:7300:1909:b0:383:f646:9feb with SMTP id 5a478bee46e88-3856c4b8304mr45182748eec.2.1795970408517;
        Sun, 29 Nov 2026 08:40:08 -0800 (PST)
Received: from dev ([223.181.113.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm51901718eec.17.2026.11.29.08.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:40:07 -0800 (PST)
From: Tanish Desai <tanishdesai37@gmail.com>
To: dwmw2@infradead.org
Cc: joro@8bytes.org,
	pbonzini@redhat.com,
	seanjc@google.com,
	thomas.lendacky@amd.com,
	ashish.kalra@amd.com,
	michael.roth@amd.com,
	nsaenz@amazon.com,
	anelkz@amazon.de,
	James.Bottomley@HansenPartnership.com,
	huibo.wang@amd.com,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kvmarm@lists.linux.dev,
	loongarch@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm-riscv@lists.infradead.org,
	x86@kernel.org,
	coconut-svsm@lists.linux.dev,
	joerg.roedel@amd.com,
	hmushi@amazon.co.uk,
	snambakam@linux.microsoft.com,
	dwmw@amazon.co.uk
Subject: Re: [PATCH 17/16] Documentation: kvm: Renumber KVM_CREATE_PLANE and restore the kvm_run label
Date: Sun, 29 Nov 2026 22:09:55 +0530
Message-ID: <20261129163955.17613-1-tanishdesai37@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261113002948.53522-1-dwmw2@infradead.org>
References: <20261113002948.53522-1-dwmw2@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_084010_026392_D7582C1A 
X-CRM114-Status: UNSURE (   7.46  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-BeenThere: kvm-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kvm-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kvm-riscv/>
List-Post: <mailto:kvm-riscv@lists.infradead.org>
List-Help: <mailto:kvm-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kvm-riscv>,
 <mailto:kvm-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "kvm-riscv" <kvm-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

David Woodhouse wrote:
> -.. _kvm_run:
> -
>  .. _KVM_CREATE_PLANE:
>  
> -4.145 KVM_CREATE_PLANE
> +4.147 KVM_CREATE_PLANE
>  ----------------------
[...]
> +.. _kvm_run:
> +
>  5. The kvm_run structure
>  ========================

I hit the same kvm_run label problem while reviewing patch 08:
with the original placement, the :ref:`kvm_run` in the
KVM_CAP_SYNC_REGS section rendered as "4.145 KVM_CREATE_PLANE".
Moving the label back above section 5 fixes it in an htmldocs
build, and 4.147 is the next free number after
4.146 KVM_SET_MEMORY_ATTRIBUTES2 in current mainline.

Reviewed-by: Tanish Desai <tanishdesai37@gmail.com>

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB41606A31A
	for <kvm-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 08:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G73H/XI6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bx8gbFZaDn6gbqhds90rIO0/+zvlm+cr7urbxMWXoNk=; b=G73H/XI6cejAl2wQ9nS/UzhT1J
	a8RibL0iZNMaCR5rT1qAAjnin0Q+QLGY/mVIZNTpJ/vEosrV6Ax/QzoTQfeaLIpMtTwpAhDZtfsPt
	+JhvQESnkdyssTPI2ZF5ELqeLoB0+7ukzhgd4WSVMD5mS91jxH22OGnvDFT3VFY/rlNVzQn1Ibxvu
	zcZwTPgxrJTkB+t8PzPhX8SC1Z9SLVxTWPBO+wRHLZ98hTvC+Jv40oZ2Tj7T75KH6slxOMBj4Qcdz
	vTdr+8zYwl1Z+XGeUzSlGL4sF0Ukp+RYFMxpDljyTI12fhYvUVO86N4R9EbsvvaeM8IGleLo0bvz4
	0U0QX5Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJha-000000077kR-0yYo;
	Tue, 01 Dec 2026 08:59:08 +0000
Received: from smtp81.cstnet.cn ([159.226.251.81] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJh9-000000077Wt-0hMP;
	Tue, 01 Dec 2026 08:59:04 +0000
Received: from LAPTOP-EELS64T6.localdomain (unknown [159.226.43.7])
	by APP-03 (Coremail) with SMTP id rQCowAAHFZYgjA5ruxYpAg--.40862S2;
	Tue, 01 Dec 2026 16:58:19 +0800 (CST)
Date: Tue, 1 Dec 2026 16:58:10 +0800
From: Tan Chi <tanchi25@mails.ucas.ac.cn>
To: "Nutty.Liu" <nutty.liu@hotmail.com>
Cc: anup@brainfault.org, atish.patra@linux.dev, pjw@kernel.org,
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH] RISC-V: KVM: Add missing write barrier when linking
 G-stage page tables
Message-ID: <aw6MImHCAminbPca@LAPTOP-EELS64T6.localdomain>
References: <20261125141840.2047392-1-tanchi25@mails.ucas.ac.cn>
 <TYZPR04MB74914A5C190F090E2645A323F34E2@TYZPR04MB7491.apcprd04.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <TYZPR04MB74914A5C190F090E2645A323F34E2@TYZPR04MB7491.apcprd04.prod.outlook.com>
X-CM-TRANSID: rQCowAAHFZYgjA5ruxYpAg--.40862S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZrW5KFWUZr1DXw1xGryxGrg_yoW8ury5pF
	Z7G3Za9rs5tr9akFnFqas2vryxKws5Gr18JryfKF1Uur13urn8tFnYg3yqg3W5ZrZ5A340
	vayjg3Wv9rs8Aa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBlb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVW8Xw0E3s
	1lYx0Ex4A2jsIE14v26ryjoVW7JcWlOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW8Zw
	CF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j
	6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64
	vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_
	Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0x
	vEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IUn_wIDUUUUU==
X-CM-SenderInfo: pwdquxrlsvqzpdlo2hpxfd2hldfou0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_005843_434536_8D38E5CF 
X-CRM114-Status: GOOD (  19.97  )
X-Spam-Score: -4.2 (----)
X-BeenThere: kvm-riscv@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kvm-riscv.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kvm-riscv/>
List-Post: <mailto:kvm-riscv@lists.infradead.org>
List-Help: <mailto:kvm-riscv-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kvm-riscv>,
 <mailto:kvm-riscv-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "kvm-riscv" <kvm-riscv-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nutty,

Thanks for the review!

On Mon, Nov 30, 2026 at 04:06:01PM +0800, Nutty.Liu wrote:
> =

> On 11/25/2026 10:18 PM, Tan Chi wrote:
> > kvm_riscv_gstage_set_pte() links a newly allocated page table
> > to its parent PTE without a write memory barrier.
> > =

> > A concurrent hardware page table walker may observe the parent
> > PTE before the child page table is fully initialized, potentially
> > interpreting stale contents as valid PTEs.
> > =

> > Add an smp_wmb() before linking the child page table, as is
> > already done in kvm_riscv_gstage_split_huge().
> > =

> > Sashiko reported this pre-existing issue while reviewing my
> > G-stage page table accounting patch. LLM assistance was used
> > to analyze the issue and prepare the changelog.
> > =

> > Fixes: 9d05c1fee837 ("RISC-V: KVM: Implement stage2 page table programm=
ing")
> > Link: https://sashiko.dev/#/bug/linux-9339e577-5f31-42a2-a5ea-9844d30b4=
3f8
> > =

> > Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>
> > ---
> >   arch/riscv/kvm/gstage.c | 7 +++++++
> >   1 file changed, 7 insertions(+)
> > =

> > diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> > index 0aace3215d3e..61ab60adb616 100644
> > --- a/arch/riscv/kvm/gstage.c
> > +++ b/arch/riscv/kvm/gstage.c
> > @@ -160,6 +160,13 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gs=
tage,
> >   			next_ptep =3D kvm_mmu_memory_cache_alloc(pcache);
> >   			if (!next_ptep)
> >   				return -ENOMEM;
> > +
> > +			/*
> > +			 * Ensure the initialization of the new page table is visible
> > +			 * before linking it to the parent PTE.
> > +			 */
> Would it be better to add an explicit clear_page() before smp_wmb() ?
> +=A0 =A0 =A0 =A0 =A0 =A0 clear_page(next_ptep);
The page caches in RISC-V KVM are initialized with
.gfp_zero =3D __GFP_ZERO, so newly allocated page tables are already
zeroed. An explicit clear_page() therefore seems redundant.

Thanks,
Tan Chi
> =

> Otherwise,
> Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
> =

> Thanks,
> Nutty
> > +			smp_wmb();
> > +
> >   			set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
> >   					      __pgprot(_PAGE_TABLE)));
> >   		} else {


-- =

kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

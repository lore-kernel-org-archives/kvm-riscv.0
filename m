Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B322606A327
	for <kvm-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RoUXr1RH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hXxDoJZi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vNiSBnU1e6JUm5zmimw9q2MbEv18Qvv73M5lEOYCjgE=; b=RoUXr1RHssdMMgdHyf553+eBgX
	HnqDApkx8KN8deNU8ZPSZor0451n6IuD+Uu/AsXS/or0gEF0D37LRK4Gft1xuO+dxOWWleceyqX8o
	5aGLemGqodhqgEPHYmtdYvPPN6THRk78snrVRH7VE5gdJZvkbI+n8JjON2c/NVK8uI9yG1IwT1yIs
	NpYOJkzjwJYdPRdQJbFVzN45/Jtu441rflBebRgKqezE5YYFs8A/d97culKSUx6X8KD1nf5n9eqFn
	GMHX3PjdSixiiF4XzHPUkm0VZO0OGIUD/EcELDgA9p+kcyNgz/mYHHjVC9Bm3YH0XITD/8Ie93tj5
	GW8bHpNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR7w-00000008nr6-3WYt;
	Tue, 01 Dec 2026 16:54:48 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR7u-00000008np9-1E5j;
	Tue, 01 Dec 2026 16:54:47 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B4CAD1575;
	Tue,  1 Dec 2026 08:54:42 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1B4F93F86F;
	Tue,  1 Dec 2026 08:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144085; bh=cFe9TMHh9WtOSGnA4q5C28DXv31d3jsD2yPgnP91ZcA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hXxDoJZis/nUL3+ytZXmisp33MYjFnwDlVqCluUFniJ+xqnSd72jUqfH74tfUu6e4
	 JA6fcAwWvcne/3b7Uy9ya+BOu+sFbikVOClLPpqWTFBcFF0SGQSHVJfbbfnGG/QPNB
	 DZrLlzRGk8JtnRZ3ZjO86kwgpBCh7IEjdZVPwkE0=
Date: Tue, 1 Dec 2026 16:54:37 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev, linux-mips@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
	linux-openrisc@vger.kernel.org
Subject: Re: [PATCH v3 16/20] mm/pgtable: optimize pmdp_get() and friends for
 folded pagetable levels
Message-ID: <aw77zbn3RTJxSOWD@e129823.arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-16-456081a8ed0e@arm.com>
 <ba298ae0-6c91-492a-a230-6d1e127df419@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ba298ae0-6c91-492a-a230-6d1e127df419@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_085446_421237_8C3F4B55 
X-CRM114-Status: GOOD (  34.61  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 01:06:18PM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 18:18, Yeoreum Yun wrote:
> > From: "David Hildenbrand (Arm)" <david@kernel.org>
> > 
> > Using pmdp_get() and friends in common code on a kernel config with
> > folded page tables is suboptimal: they default to a READ_ONCE(), forcing
> > the compiler to actually read that value even though it will not actually
> > be used afterwards.
> > 
> > This was recently reported by Christophe Leroy [1] and block conversion
> > of more common code to pmdp_get() and friends.
> > 
> > (using pgdp_get() as one example)
> > 
> > Most of the code ignores the result from pgdp_get() on configs with
> > folded page tables entirely, as it's hardcoded:
> > 
> >         pgd_present()==1 && pgd_leaf()==false
> > 
> > Common code will just treat it as a "this is a page table" and call
> > p4d_offset() or p4d_offset_lockless() for the next lower level, where
> > the obtained pgdp_get() result is ignored entirely.
> > 
> > So, return a dummy value and avoid any memory reads.
> > 
> > There is a catch, though:
> > 
> > 1) If code calls pgd_val() and somehow relies on the data, it would now
> >    see dummy values. The code really must be aware of folded page table
> >    levels. Fortunately, code usually ignores pgd_val() completely for
> >    page tables (with ptdump being one exception when calculating
> >    effective permissions). it's checked + fixed the x86 ptdump mechanism.
> > 
> > 2) If code passes the pgd_t to a function that would work on the result,
> >    it would now see dummy values. The only concern is really passing
> >    the pgd_t on the stack as a pointer to p4d_offset(). Most code that
> >    would do that, should actually use p4d_offset_lockless(), which
> >    handles this properly. it's checked + fixed problematic instances.
> > 
> > 3) Calling set_pgd() / pgd_page() / pgd_page_vaddr() with a pgd_t obtained through
> >    pgdp_get(). There was once such case in riscv code with set_pgd(), which
> >    is fixed.
> > 
> > As an example, this is the generated code for perf_get_page_size() with
> > PGTABLE_LEVELS=3 on arm64:
> > 
> > Before:
> > 00000000000052a0 <perf_get_page_size>:
> >     ...
> >     52dc: d53b4234      mrs     x20, DAIF
> >     52e0: d50343df      msr     DAIFSet, #0x3
> >     ...
> >     52fc: d35e9a69      ubfx    x9, x19, #30, #9        /* pud_offset_lockless() */
> >     5300: f9403508      ldr     x8, [x8, #0x68]
> >     5304: f869790a      ldr     x10, [x8, x9, lsl #3]   /* pudp_get() */
> >     5308: f90007ea      str     x10, [sp, #0x8]
> >     530c: f8697908      ldr     x8, [x8, x9, lsl #3]    /* pudp_get() */
> >     ...
> >     5360: 90000009      adrp    x9, 0x5000 <perf_prepare_sample+0x548>
> >     5364: 92746908      and     x8, x8, #0x7ffffff000
> >     5368: d3557675      ubfx    x21, x19, #21, #9       /* pmd_offset_lockless() */
> >     ...
> >     5394: f8757ac8      ldr     x8, [x22, x21, lsl #3]  /* pmdp_get() */
> > 
> > After:
> > 0000000000052a0 <perf_get_page_size>:
> >     ...
> >     52dc: d53b4234      mrs     x20, DAIF
> >     52e0: d50343df      msr     DAIFSet, #0x3
> >     ...                                                 /* no pud_offset_lockless() and pudp_get() */
> >     5318: 90000009      adrp    x9, 0x5000 <perf_prepare_sample+0x548>
> >     531c: 92746908      and     x8, x8, #0x7ffffff000
> >     5320: d3557675      ubfx    x21, x19, #21, #9       /* pmd_offset_lockless() */
> >     ...
> >     5334: f8757ac8      ldr     x8, [x22, x21, lsl #3]  /* pmdp_get() */
> > 
> > [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
> > 
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > ---
> >  include/asm-generic/pgtable-nop4d.h | 8 ++++++++
> >  include/asm-generic/pgtable-nopmd.h | 8 ++++++++
> >  include/asm-generic/pgtable-nopud.h | 8 ++++++++
> >  3 files changed, 24 insertions(+)
> > 
> > diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
> > index 019c3f074b771..acd62ee233536 100644
> > --- a/include/asm-generic/pgtable-nop4d.h
> > +++ b/include/asm-generic/pgtable-nop4d.h
> > @@ -34,6 +34,14 @@ static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
> >   */
> >  #define set_pgd(pgdptr, pgdval)	set_p4d((p4d_t *)(pgdptr), (p4d_t) { pgdval })
> >  
> > +static inline pgd_t pgdp_get(pgd_t *pgdp)
> 
> I think we should pass const pointers now for all 3 variants.

Okay. Thanks!

-- 
Sincerely,
Yeoreum Yun

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

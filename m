Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84013606A329
	for <kvm-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 16:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A1hDKCzj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kv1DkqnK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=phxCEFiOW8UM/OAzvIe1JT9dxO1dyYgXtgbCJ1vz2Q0=; b=A1hDKCzjaVgYSlxhulq8Beb9jf
	noI6ir+J1MLP/X9zPwsaQ2+FXA1WWamzArgckiLw1DEj+7nrw1eq5OvyIzKpER35Zi/itTF+IPorv
	98iVUcbtiW8h3EMOqxgjBffkK2xiT9+x37ZrqQ8AIzTMc5+H3wuW+N9Eno9OpksESRFsZ9X7YkaK0
	xUuOUxMW53KxkbWt+VqjMMu3MXaN2rH3l7N3O1I5fELb530gSeJqcwDAo5IyyIasZa9wimrbao/tu
	nyjVFbbY1PoWU7KBR5OS323YNtiPo3y4uXgkSYMTOMv7n+CtcnwtHoy4IE2LRMRlzjxXvPGSjc7/o
	L6REXYkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR05-00000008m1s-0rTR;
	Tue, 01 Dec 2026 16:46:41 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQzz-00000008lyM-2GWR;
	Tue, 01 Dec 2026 16:46:39 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 183F91575;
	Tue,  1 Dec 2026 08:46:31 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 829A63F86F;
	Tue,  1 Dec 2026 08:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796143593; bh=HBwOXgsyPVz/eYMt8zzMU1pslJ0XKapSYgWC/a9W8WY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=kv1DkqnKp/k+A+J7RRK3zAR4o1fuHXMfqM9psuE130G0sJ0sCA/iNAdeoxiP7mDyN
	 TSQYzroHHctRt0r01QrTE6TEgSVpa1n5WDbCkjpHYinYNJJ3neOdiKRCDAfLQyoVtK
	 pHtmVrdhBg5pvYbO0f0gSDMcg98lpwXKsTVn+vr8=
Date: Tue, 1 Dec 2026 16:46:24 +0000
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
Subject: Re: [PATCH v3 18/20] mm/pgtable: disallow calling
 (pgd|p4d|pud)_page, pgd_page_vaddr() and (p4d|pud)_pgtable with dummy
Message-ID: <aw754IB94ksFBfLE@e129823.arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-18-456081a8ed0e@arm.com>
 <5dc1169e-3d0f-4178-9934-7d6e4fbf6e2d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <5dc1169e-3d0f-4178-9934-7d6e4fbf6e2d@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_084636_616572_7A3FD967 
X-CRM114-Status: GOOD (  17.90  )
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

On Tue, Dec 01, 2026 at 01:17:35PM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 18:18, Yeoreum Yun wrote:
> > From: "David Hildenbrand (Arm)" <david@kernel.org>
> > 
> > These helpers silently fallback to the folded helpers. With e.g., pdgp_get()
> > returning dummy values, pgd_page_vaddr(pgdp_get(pgdp)) will now behave
> > differently than pgd_page_vaddr(*pgdp).
> > 
> > Disallow calling (pgd|p4d|pud)_page() entirely, and catch when passing a
> > dummy value to pgd_page_vaddr() and (p4d|pud)_pgtable.
> > This will catch most abuse of dummy pXdp value at compile time --
> > so far there were none, and it better stay that way.
> > 
> > Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > Co-developed-by: Yeoreum Yun <yeoreum.yun@arm.com>
> > Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> > ---
> >  include/asm-generic/pgtable-nop4d.h | 8 ++++++--
> >  include/asm-generic/pgtable-nopmd.h | 8 ++++++--
> >  include/asm-generic/pgtable-nopud.h | 8 ++++++--
> >  3 files changed, 18 insertions(+), 6 deletions(-)
> > 
> > diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
> > index 2d86325235da5..d2dccf7542da5 100644
> > --- a/include/asm-generic/pgtable-nop4d.h
> > +++ b/include/asm-generic/pgtable-nop4d.h
> > @@ -70,8 +70,12 @@ static __always_inline p4d_t *__p4d_offset_lockless(pgd_t *pgdp, pgd_t pgd,
> >  #define p4d_val(x)				(pgd_val((x).pgd))
> >  #define __p4d(x)				((p4d_t) { __pgd(x) })
> >  
> > -#define pgd_page(pgd)				(p4d_page((p4d_t){ pgd }))
> > -#define pgd_page_vaddr(pgd)			((unsigned long)(p4d_pgtable((p4d_t){ pgd })))
> > +#define pgd_page(pgd)				({ BUILD_BUG(); (struct page *)NULL; })
> > +#define pgd_page_vaddr(pgd)						\
> > +({ 									\
> 
> I think we have spaces before tabs here.

Good catch. I'll drop it.

Thanks!

-- 
Sincerely,
Yeoreum Yun

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

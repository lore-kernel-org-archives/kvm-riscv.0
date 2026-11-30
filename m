Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9ABE606A32E
	for <kvm-riscv@archiver.kernel.org>; Mon, 30 Nov 2026 11:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uenp0GRz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VomwTzKO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fr5QI9F0uL3qZoesBszNLQF4Rldyn+dBHMwSyxjFwvU=; b=uenp0GRzwf67Hss9BwTpezlz44
	t69Ni8mZhhNK+YapuMcWHw3j14CucL85hg6eqwhcB52mN8hNZrBz4JI1cnUWpSHdwgWsv0zWn61hf
	Vm+HM3vSRBlNjzX3xPg/gmWzHzMnJaEiUqbLeda18417HedbBsR9nQOKHldxX8018qXSQZDpHSw95
	EmrA4oP1SkwzqA2ki/KJkpptJdfOH7jaZGEuWTl+OaQoz4XJPIf2d52lZ1AtOwAAfXr1g2T5ssoI4
	ClEJDhf6dlDbmKyCstg1tR4IaWoxixds1APUJbTYAII9lR+yVNVJRPZRvvIVJC5YRMBRRw5t+PEkC
	tX/XoOyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzQ9-00000004J5X-2R6c;
	Mon, 30 Nov 2026 11:19:45 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzQ1-00000004J2y-1AcU;
	Mon, 30 Nov 2026 11:19:43 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CA2711691;
	Mon, 30 Nov 2026 03:19:32 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3766A3F86F;
	Mon, 30 Nov 2026 03:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796037575; bh=FHz9TzexS7b1JesroGotDL2fwEiG/DgFhwJzUINF25o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=VomwTzKOlLNr87M+zHTd2j8tR780i09lFu6fZDR9+QSiS3NiBwOSUyxZuZly4udBM
	 iN2HnPVUFaRWZxFAEsi3THSIbwdx/nIF4PqM7vOeTdAdF8+AKQNGX6GsNOxkHd15Er
	 hRW516ochssZeju7Ill66Da8jZ6J6IY9YjTZZJWY=
Date: Mon, 30 Nov 2026 11:19:25 +0000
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
Subject: Re: [PATCH RESEND v2 07/21] mm/pgtable: define
 (pgd|p4d|pud)_offset_lockless() for folded page tables
Message-ID: <aw1bvZVSJ9qoXNdM@e129823.arm.com>
References: <20261102-dummy_ptxp3-v2-0-78840b2ec73c@arm.com>
 <20261102-dummy_ptxp3-v2-7-78840b2ec73c@arm.com>
 <02ddd9ae-a391-4dea-8cee-a66118bbb0a8@kernel.org>
 <aw1AzFgKKoBU6X2u@e129823.arm.com>
 <f61256de-7b63-4de4-bfb7-19308753d4a4@kernel.org>
 <aw1Vnpe8pS_KqwxJ@e129823.arm.com>
 <5941e418-db7a-4dc8-b154-a7b33a2a0fc6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <5941e418-db7a-4dc8-b154-a7b33a2a0fc6@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_031937_401566_1938CF2C 
X-CRM114-Status: GOOD (  28.78  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 12:07:17PM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 11:53, Yeoreum Yun wrote:
> > On Mon, Nov 30, 2026 at 11:40:18AM +0100, David Hildenbrand (Arm) wrote:
> >> On 11/30/26 10:24, Yeoreum Yun wrote:
> >>> Hi David,
> >>>
> >>>
> >>> Thanks. I'll add with
> >>>
> >>>   Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")
> >>>
> >>> where applied pXd_offset_lockless() with stack value in the generic implemenation.
> >>
> >> Is this something we want to CC stable and merge early?
> > 
> > Agree. But I'm testing build on the latest mm-unstable again.
> 
> Please send against mm-core/for-next :)
> 
> > After above. I'd like to send the v3 series with below commit message
> > for this patch:
> > 
> >   mm/pgtable: define (pgd|p4d|pud)_offset_lockless() for folded page tables
> > 
> >   The default helpers fallback to pud_offset(), passing a pointer to the
> >   stack value.
> > 
> >   Let's provide variants that do exactly what (pgd|p4d|pud)_offset() do,
> >   but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
> >   pointer to the stack value like the default handlers would.
> > 
> >   With this patch, Drop the arm64 custom variant that did that. As it documents:
> > 
> >           Note: reusing the original pointer means that it may be
> >           dereferenced the same (live) page-table entry multiple times.
> >           This is safe because it is still only loaded once in the
> >           context of each level and the CPU guarantees same-address
> >           read-after-read ordering.
> > 
> >   Do not document this, as the double read will be removed in the next patch.
> > 
> >   Also, this patch fixes the pXd leaf recheck in fast GUP to read the live
> >   entry rather than a stack copy, ensuring that concurrent mapping changes
> >   are detected when the pXd level is folded.
> > 
> >   Fixes: Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")
> >   Cc: <stable@vger.kernel.org>
> >   Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> > 
> > Or, do you want to post this patch separately first?
> 
> Is it possible to move this fix to #1 in the series? then we can easily decide
> what to do.

Okay. once checked based on mm-core/for-next, I'll post v3 with above.

Thanks ;)

-- 
Sincerely,
Yeoreum Yun

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

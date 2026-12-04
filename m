Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD1D606A322
	for <kvm-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 12:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aUe3p7zv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdifTza2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IzOr5esKWNTT2R4GkhHOugKD+Fufadlq3nB52X55npE=; b=aUe3p7zvRetcZaJG1LuUprPi/x
	BcR87IAvboI+xyAzdtDC626RZuR3PWqd88dHqu+80S5poNcmcp7t8LLnVkV5d3vkyKpIcIscfDJV2
	y0y2aFCB/W9ywo5F0elbb28/dScFLQ1ogYN6XGrJUVMg9sqLlgPp9vqn4Xk+xJR8RIN142mqWAIF8
	lt9t2kpVjomGYuBMrI+50IfnC0Tc1V5mrKKcTilU6FPOlxd4PayiwcofQe54yyEewtGq4kDGPImo1
	08e1nhzWwgHAxU75+DrUae0V+ifHLflAvuYZo7VpTwEkzrcW6JCCutIJ+KSK+I2z+G4aNjuL56avA
	uZc3573Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSHM-00000000GDo-0aDs;
	Fri, 04 Dec 2026 12:20:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSHJ-00000000GCd-0oJt;
	Fri, 04 Dec 2026 12:20:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9E6BB45F29;
	Fri,  4 Dec 2026 12:20:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B63A1F00897;
	Fri,  4 Dec 2026 12:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796386840;
	bh=W4jaETGs0ucbbxaZYtGuPGi5nvrW2ecGKrVOZENfXig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UdifTza262FmGXtgshj5eQdROe2aQlwCzmb9ddCmcl8KDx3k1pfszFRssr5MDbWBz
	 W7PYzg4iekSaBH0wuXPecQ1gyeDNvakIHyZSbxUSrmUAY1KdzClpocTXr1i8Zz0VA/
	 Oje6QznRn9EU0cido0ilaY3km6kl7dKsQJaDGPFEluF680QwYA1QA46VwkLgPt1TYJ
	 nevX05TVjc5YOobF2t7DveeXRZLZq9lWInj9pP2lWEaoiObtc/4EhmxktNj9QnSO/l
	 LlY17Ov4E750nUTdxIYuOuyX3TFGhZFYD71ENPk/g1uupHae1k4YiYvMOqehO8CVnx
	 /tgAEtzq7gJew==
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>,
	Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-mm@kvack.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-openrisc@vger.kernel.org,
	stable@vger.kernel.org,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	Sohil Mehta <sohil.mehta@intel.com>
Subject: Re: [PATCH v4 00/20] mm: change behavior of pXdp_get()/pXd_page() in compile-time folded pgtable
Date: Fri,  4 Dec 2026 13:20:24 +0100
Message-ID: <179638673541.10322.9211891217991517574.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 17:07:02 +0000, Yeoreum Yun wrote:
> Using ptep_get() and its counterparts in common code is suboptimal on
> kernel configurations with generic compile-time folded page tables.
> By default, ptep_get() and its friends expand to READ_ONCE(),
> forcing the compiler to emit a load even when the value is not used afterwards.
> 
> This issue was recently reported by Christophe Leroy [1] for ppc32
> preventing further code conversion to ptep_get()/pmdp_get()/... helper
> and the same behavior can also be observed on arm64 when built with
> 2- or 3-level page tables
> 
> [...]

Applied, thanks!

I fixed up some more patch descriptions:

- * #1: fixed the subject (p4d|pud|pmd) and the Fixes: tag
- * #10: fixed a typo in the subject
- * #12: fixed two typos
- * #16: minor wording tweaks
- * #17: fixed the example (pmd_offset()) and a typo
- * Only kept the link to Christophe's report in #16

@Levi, your SoB was missing on the patches from Dave and me that you sent
(#1-#7, #12, #15-#17, #20), so I added it.

Please shout if you disagree.


tree: mm/core.git
branch: core-7.5.folded

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[01/20] mm/pgtable: define (pgd|p4d|pud)_offset_lockless() for folded page tables
        https://git.kernel.org/mm/core/c/76a63570
[02/20] ARM: mm: make nommu pgd_t a scalar
        https://git.kernel.org/mm/core/c/de21e5a2
[03/20] ARM: mm: make 2-level pgd_t a scalar
        https://git.kernel.org/mm/core/c/88243a1d
[04/20] ARM: mm: remove custom pgdp_get()
        https://git.kernel.org/mm/core/c/871f447e
[05/20] LoongArch: mm: define pud_leaf() only when PUD exists
        https://git.kernel.org/mm/core/c/28d67fd4
[06/20] MIPS: mm: define pud_leaf() only when PUD exists
        https://git.kernel.org/mm/core/c/c6d9c3be
[07/20] mm/pgtable: define (pgd|p4d|pud)_leaf() for folded page tables
        https://git.kernel.org/mm/core/c/e051d1ab
[08/20] LoongArch: KVM: Don't pass stack copies of pXd to pXd_offset()
        https://git.kernel.org/mm/core/c/fcb4277a
[09/20] RISC-V: KVM: Don't pass stack copies of pXd to pXd_offset()
        https://git.kernel.org/mm/core/c/9e6637be
[10/20] RISC-V: mm: use proper set_pXd() for generic compile-time folded patable in vmalloc_fault()
        https://git.kernel.org/mm/core/c/f78ab32f
[11/20] mm/pgtable: redefine PGTABLE_LEVEL enum with ascending order from PGD
        https://git.kernel.org/mm/core/c/d12f330b
[12/20] x86/mm: Introduce helper for checking direct map 1G page support
        https://git.kernel.org/mm/core/c/30c870af
[13/20] x86/mm: Use pgtable_level enum in effective_prot_pXd()
        https://git.kernel.org/mm/core/c/88b129b3
[14/20] x86/mm: Carve out the generic compile-time folded pgtable case in effective_prot()
        https://git.kernel.org/mm/core/c/eabd8260
[15/20] openrisc: mm: drop __pmd_offset()
        https://git.kernel.org/mm/core/c/356d139f
[16/20] mm/pgtable: optimize pmdp_get() and friends for folded pagetable levels
        https://git.kernel.org/mm/core/c/5a5dc605
[17/20] mm/pgtable: catch abuse of folded dummy pgd_t/p4d_t/pud_t
        https://git.kernel.org/mm/core/c/60d391ea
[18/20] mm/pgtable: disallow pXd_page() and friends with folded dummy values
        https://git.kernel.org/mm/core/c/88b2b135
[19/20] mm/pgtable: disallow calling folded set_pgd/set_p4d/set_pud with dummy
        https://git.kernel.org/mm/core/c/7f1e5a45
[20/20] Documentation: mm: clarify behaviour of compile-time folded page tables
        https://git.kernel.org/mm/core/c/7bd327d2

-- 
Cheers,

David

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

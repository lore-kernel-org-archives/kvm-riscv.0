Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F7F606A322
	for <kvm-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 17:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HmtCgv6L;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jKbylz3T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LSoZQZxJ2lVOHtV6s0Mhzy9FRX3zimfyfwU3qTATpZw=; b=HmtCgv6LqPZdVqBpsjQAVfk6g9
	MiYSaw3LjufiLJwpM4QEl8DExlKBog3Q6C6lBI8ZvtWHs3R8Ohx8ka7EHNEbZgqxBq4OfwLy6vevZ
	K3OOtZ8Je79ZhZrn8jNEJFY5kT3TKublUx+gw+enN+zq3u7OXPYTzzvRRaoZ8SA0vWBvcMxybri9K
	4dlg/GFVcxTos3N/uOYdXYpPmyQjWZoYguR2IHsgdQNCJAa/mjVfoLMFEfQu356GH4fqkbbLrJM7E
	HnbFaagB5FnAppKbZAtvLxx+Aj0Lm5XRyPrRAYqmUi6OzNn7Fi0yLb7aCU19cHN+loFryfTR6rM4H
	HaSGgfVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRKc-00000008qrd-1YcF;
	Tue, 01 Dec 2026 17:07:54 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRKY-00000008qn7-1jln;
	Tue, 01 Dec 2026 17:07:53 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E290A1A2D;
	Tue,  1 Dec 2026 09:07:46 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 667A03F7D8;
	Tue,  1 Dec 2026 09:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144869; bh=0g6eQ/StGyI2KDkDWO6IlvIfnP8UrVS8sx1teq53cmw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=jKbylz3T0QKem3jHDRvts5aX4KS9PN/05UoBbn768pSXVMloAHG1II6elz9yLD8IS
	 3d04Jm8/7gXb5a0hZ+8pUkAG2rCmvwm3wjPOCHJ0TahSJ/AmudYaTO9pkOQiLKZzM/
	 Ze0Sl36LOcwuAYJxGM+OSl23X5+BBUAtFVxerXsA=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:06 +0000
Subject: [PATCH v4 04/20] ARM: mm: remove custom pgdp_get()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-dummy_ptxp3-v4-4-9dec1da6a49a@arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
To: Russell King <linux@armlinux.org.uk>, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, 
 Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>, 
 Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jonas Bonn <jonas@southpole.se>, 
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, 
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
 linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=934; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=sMJM1JPs1rT7voiWe3yxYnbDaRCrKkVFCHxzTGaUF3w=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv68WOxhv8XnKiv/WuGP0WZKEdWcgTSrTcyeP
 qG8LQR4VTyJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vAAKCRBt1cPRWsUx
 M5zJDACqNlLVlzti2LWX+MIqkPZlQDpl4TOHUg8ZcfeHiyVipLrvjdyADb2wc5dtumy6Xc6bwEn
 DIWh3oj6+N0ZyH88g7vOCEKD46aNkPyHRbOlNMufvkEJDP7jt47HCZrOoAuWDIRObgraCI3D42G
 lQAdAmGxIU+oytLGson1D1M/Jm07pp4dGDPKD07OyhB88OFbl/LUyTTYsS7O3z7cDE2V+kfIfgr
 cWskJSUnYFXwguF6lRXo6ao1tS9DS7tRwKla8OAnOL3voTRC+KtjR5LypdNCkRUj2Ocu6W9V0s8
 iND1d0jXyB1+t7W5iiMEB7ghE/veBqPgeRJ+/6wiZ1eimHrTXqXP8CaP+1iVPbOW26ydEBfAf+F
 71lyZrPyWqitprdKoTp6HsLRtyaByU2Sy6gwdhy3WSemar9nJPWcmqCF1k3gALpYCxGLi4Co0QM
 xOqYXCMVEw/COzr5W4uiAYZwDHoMdygLN43wLjB7JaX71ByaeuWC1iRUAHMrWNwX67XLY=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_090750_592772_354AB1FF 
X-CRM114-Status: UNSURE (   9.36  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

Now that pgd_t is no longer an array, rely on the common
code pgdp_get(), which is a static inline function that returns pgd_t.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/arm/include/asm/pgtable.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/arm/include/asm/pgtable.h b/arch/arm/include/asm/pgtable.h
index 8dd17d20faa33..ff3868acea945 100644
--- a/arch/arm/include/asm/pgtable.h
+++ b/arch/arm/include/asm/pgtable.h
@@ -134,8 +134,6 @@ extern pgprot_t phys_mem_access_prot(struct file *file, unsigned long pfn,
 
 extern pgd_t swapper_pg_dir[PTRS_PER_PGD];
 
-#define pgdp_get(pgpd)		READ_ONCE(*pgdp)
-
 #define pud_page(pud)		pmd_page(__pmd(pud_val(pud)))
 #define pud_write(pud)		pmd_write(__pmd(pud_val(pud)))
 

-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

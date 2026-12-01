Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82319606A33B
	for <kvm-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 17:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BjgaWjjK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=diBwmdb0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TKUOEgMe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xNwxN8F+J6Hr/LzmWfwl7Rl/wWFINVcPY4eVD2wlrp0=; b=BjgaWjjKDRvFE96/HPR9CU/8Gp
	QiNv3s1LOhN5SC8ngWhlSrS+4jXYFhkDyG3ZalqWXHpu9zanaKr5tQl3IEB2mKV2Km8P0vcoBkMko
	y+DrL1r4K/FV3GQ9g2vltZ0QphQYw+hJg4vUvgBrcs8jMrQXG9mdwK9a1kiYzygWTOP9j0G4p21pQ
	q/DOrSdhzzMdp/dBCSZXvPdYiexT6jBSR8qVtTtX6el1mgWTcPkVFCF4soIa7FfnWw+N/c32iMVdt
	6H+NubNmdWD+hfG7d8KCYXcjzv4LQ1aoM/LbtqNiWFrTrt7Ei/snEuGBurRbClmHPz+XsLLKS0+ac
	z24vuH6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRLq-00000008s2Y-0zfT;
	Tue, 01 Dec 2026 17:09:10 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRLo-00000008s0f-3d3H;
	Tue, 01 Dec 2026 17:09:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=NVu+WJswwHFMQ6+1XR3rGo1PgQT2QhprI4uArj2uxzM=; b=diBwmdb0WfuZ5VnEuPuKsEUuQ7
	ohZZtNUuZ4f4nFhToG05lbRrrZYxSvXoJ9dfhZyzMvyRhnrJcSoRmpcZ5cuBrSi2eCCM/yyTsUpH0
	DQezto8xbVqGT7hhRGXTxwPjmWtD0OlppPT4p36ucPOTmx4BXn1eQ4AocMnqf5RtWfk/leeVHOYAu
	iAruPeOmTgdmpMovy6zWwLdj1lRrDcQsr8rp9+Gimi4bAM0mBw7qvQYdWoAY3knstoUnLmXW8sW1p
	YQRnUSwz3whdaHlzn2GnitOOawSrVuuYQZY3it4fFSVfZMeL6sCUjrUob14m5nEjz4I8kewrRuJB+
	HOrHDYzQ==;
Received: from foss.arm.com ([217.140.110.172])
	by casper.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRLk-00000009NRq-2pNM;
	Tue, 01 Dec 2026 17:09:07 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 92F0C1BD0;
	Tue,  1 Dec 2026 09:09:00 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 137963F7D8;
	Tue,  1 Dec 2026 09:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144943; bh=UonsUyHHY7j+8g5NxSBkP+8/Mnkkgl6e1InbEhRzgm0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=TKUOEgMejhfyp/lsDw2RM4nVT1pqIrVHT2Th6n7RnCSn5wk/sVYpg7MQktRtWS9we
	 A0xUiC05mqGRm3niQRkgbvOE4ru0WmPStYYgiZxO6HW2qDhZbSQd5iF/7xStZtFF6v
	 DAZH1fKlkyKI+xofqC5uD3JygMqNHPZUUBRKkvWM=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:17 +0000
Subject: [PATCH v4 15/20] openrisc: mm: drop __pmd_offset()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-dummy_ptxp3-v4-15-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1026; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=SoGufEoUfWpHm7STbWU0raxpcvUQp4m2f14PoiVtw1Y=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv7BHf5rFPjBJEprL5PNwuBQNJW6IrFAnA6cI
 VZYSJ5y8+qJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+wQAKCRBt1cPRWsUx
 M3y2C/0dPDd0sqv5qXafNXkXOlENHRMWf1r9hgjwfnz0Z9Z54rrxMVkuoFlKvw2BS/VtQ8Xm4qU
 FDc3DWU7WPzpPtSfzXuGwkNTL8KUsfGvz1DAjlrEDeA31hrqEA77rBnJVXjYOYrgt1mfDYgQQCI
 AFSDspTgnlXotrH8KDgLLvnqk3/jI98DZq2rPFwIOSf36Al7lki0ZIB7uc16B5gC3SyduydrPuu
 yuDFw4sAsrv+CooyCHN2D6u+x11ee5LOqaM8JhnDWJid0/ZHy2lTV8XfglBdA08vKgrf79i8JVC
 nSI9D0zIFWKDbkByGqsu0waA9e01ZyoznqI6AKAxPmT/+D1Jh7Jz8Zs0YdhqsH0agbhN+E0IZS8
 OzSEUBkqutEWM6nDnmAu+bcEuypGIvXyg6YN6GvSAZHKgcpl5osa5A3Ih0JAlzXdpDSwoTQUoH0
 BP5HI7HjGmkCkW4cuhzZ8iFsEpo709oVuI+aG7aVt2UeQaRfc8UUZuGAsPGaMv6WeceVc=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_170905_187203_92BC7258 
X-CRM114-Status: GOOD (  10.65  )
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

The macro is unused, and will collide with a folded page table helper.
Let's just remove it.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/openrisc/include/asm/pgtable.h | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/arch/openrisc/include/asm/pgtable.h b/arch/openrisc/include/asm/pgtable.h
index 13afcc0bd8631..7fceed641610c 100644
--- a/arch/openrisc/include/asm/pgtable.h
+++ b/arch/openrisc/include/asm/pgtable.h
@@ -331,9 +331,6 @@ static inline unsigned long pmd_page_vaddr(pmd_t pmd)
 	return ((unsigned long) __va(pmd_val(pmd) & PAGE_MASK));
 }
 
-#define __pmd_offset(address) \
-	(((address) >> PMD_SHIFT) & (PTRS_PER_PMD-1))
-
 #define PFN_PTE_SHIFT		PAGE_SHIFT
 #define pte_pfn(x)		((unsigned long)(((x).pte)) >> PAGE_SHIFT)
 #define pfn_pte(pfn, prot)  __pte((((pfn) << PAGE_SHIFT)) | pgprot_val(prot))

-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

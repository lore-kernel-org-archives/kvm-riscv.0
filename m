Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C87D606A32C
	for <kvm-riscv@archiver.kernel.org>; Tue,  1 Dec 2026 17:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b1AhekMl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=SXMPmMAx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=q1utAoGv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5ZuyY7saPthqcWL4Xw63uYFkqMI2xdNSQbaDY4iT9HI=; b=b1AhekMlTV3NlUxvqVIR9+qadI
	5D1xRCf7yjAh6Vf8/TOy8mbYkE+J5gUSdmyEmHyFl7Wk/1836K5pO7JVFM7LFwCCIc/9FWMRCtGBv
	rYNOXk+Bwlggnp31dfQFLK1OoxrljDTPLRo+aXZxjCYhacFfM2UuegPXADLYPoF2jqFvvOEc7Omih
	shQqmRGpmXEgAoMB9p5l/XfL+hXR/bVUlZkIoI0QGQz9I1KzYfmiutNgOvHe7UXbRSXsr8e/V7Jpi
	wI2wqn3yq3ocKgBp8W1SHUhptCxfBKGjvmiVLs51JfZ1PBl+OW9IHn+UrPFZT++gsFEM5RzzISYuJ
	VqSmXIHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRLP-00000008rdS-3mEm;
	Tue, 01 Dec 2026 17:08:43 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRLO-00000008ral-0l0S;
	Tue, 01 Dec 2026 17:08:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=RriUHNTNili33xDh1zpUckZbW/igmvwMO/XCBnclFlc=; b=SXMPmMAxi4VM/2wy+Z7wzIo4nu
	wob4FvwcqNkHWn7D3eZUlYL8QfO7pgK0a0onoTrtDayDpVG2hkSfba+j4xYNL0R5YyRaHwkTl4SBA
	+5cBgzIGXQnq2+wjUhhoQV9an2xvVhyPSGTJV2SSRy1YwuLcMRL0m/pVkJUN3iSH8XLHuz83droPU
	OOiT5dVtTAjqkGYMeaMyMqZ2OHEGCYO7sV9fKHD2/2br/uxmvXB/R2187MOsP5deawBCbgz85Ec28
	hsfaU89zTlRROR0vC696mYBeb4RAvwakvPzGxHwL+mAY4ZEZ3lAbjgnFVVl/YNSbFH7bxmEVvW7uu
	JNBxKNrg==;
Received: from foss.arm.com ([217.140.110.172])
	by casper.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRLK-00000009N5R-1QSR;
	Tue, 01 Dec 2026 17:08:41 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B81471BCA;
	Tue,  1 Dec 2026 09:08:33 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1F3E03F7D8;
	Tue,  1 Dec 2026 09:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144916; bh=Hq34e5h3Z40xi4KtnU/jbsIC3frVxnJ2jp996dH0+6M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=q1utAoGvb0zKL1m/DkhwW2OVa7X6qsrORzMIW+Xx54i4DLovYrZXcDMhPsy+J3NxI
	 Bm/ug7Jj7IJbhcnxAKKTfZUeO3vKQzWNLNIsJX2X432880AgrzjkccFm1D6OX88LFP
	 nfQrj/919gsJa/CbRz5DXtsL8yhRvuqcMUrTTXr8=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:13 +0000
Subject: [PATCH v4 11/20] mm/pgtable: redefine PGTABLE_LEVEL enum with
 ascending order from PGD
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-dummy_ptxp3-v4-11-9dec1da6a49a@arm.com>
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
 linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>, 
 Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1412; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=Hq34e5h3Z40xi4KtnU/jbsIC3frVxnJ2jp996dH0+6M=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv6/630xNxMw4UHioXmFRUztLuQDwH2RtLZQo
 FKdVwssMw2JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vwAKCRBt1cPRWsUx
 MzI1C/0S6LEwPadstrB1tIQtFHbegqfDQRE1FsmUy+p9/WuzAHjk1fdPuMSraUVQicvm7S5bxN4
 fmCgBJmgxGr9FnMaVC5WE2nCaaWrWQ/LsIY7LHAWWFn8FY6Ja/q6aPN5PAQvLRqwtW7w1CSSA3D
 AZd9LV5qeC8WuH3ySo3OvqGfALRkfWE8u3IBiIQUbJNnVwuVJXFWBSqdSQVI5ah/szndm5UZgxr
 zvbFdCT28dJ0ua2Eaz0X9xmEXjIQanAIEO5uZDdYcHNulYB0wUYCs+XF1YFSy9rGwL3NbBXCcoo
 WOqU0o7ZxeW94Y+ceymn+W9FjywsfP0xyvNv3AsVx3ADkhofVLPxTZbmSlS6txYNOjhlCRw4mch
 oDc61ib45nRuLiphCohOPJJtoAsLYfJzSm/aguKCxNgcT1yZ8VckSkp2ZmuCZEjCb/ShLIdokAV
 qThbuL81R5SS4GmNMSorQzL+CGCNvw9rfiSEmOFiR9DOJ7xTqTBlbudefqnAYj6bdUEUM=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_170838_680959_D4944D08 
X-CRM114-Status: GOOD (  13.18  )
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

The PGTABLE_LEVEL enum values appear to be ordered in the opposite direction
from their intended usage.

Intuitively, higher page table levels should have smaller enum values,
but PTE is currently assigned 0.

For consistency and cleanup, reverse the enum value ordering.

No current user relies on these numbers to be ascending from
PTE->PGD, so they can be changed to be ascending from PGD->PTE, in the
direction of the page table walk.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 include/linux/pgtable.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 66d369870a740..abe14728d280f 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -2312,11 +2312,11 @@ static inline bool arch_has_pfn_modify_check(void)
 typedef unsigned int pgtbl_mod_mask;
 
 enum pgtable_level {
-	PGTABLE_LEVEL_PTE = 0,
-	PGTABLE_LEVEL_PMD,
-	PGTABLE_LEVEL_PUD,
+	PGTABLE_LEVEL_PGD = 0,
 	PGTABLE_LEVEL_P4D,
-	PGTABLE_LEVEL_PGD,
+	PGTABLE_LEVEL_PUD,
+	PGTABLE_LEVEL_PMD,
+	PGTABLE_LEVEL_PTE,
 };
 
 static inline const char *pgtable_level_to_str(enum pgtable_level level)

-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

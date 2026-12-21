Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A26B606A339
	for <kvm-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 07:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a3Yf1saf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u/E+xaf6kqlYgpoGiZ0WMohVhq3kyeF8jwugBRjxFQA=; b=a3Yf1safAsKwb+hNUJho2PI4hl
	EMkURZYCTXcW3+57FDO+TkZmLLepj44t7OO9n7Gg0stf57MhWHLeKOqxnVz7g0hV/5oPlnuvD0VE2
	+LfuZilUT/y9dwuFsEdazT3uRq+kF4ASQ8sSL1QSIfcpMmnT7hjYJ8wvMw2KomgHhkOt/X2H7xFjf
	vBwNQCyO4HqZmWPlGMaQKsWk/DUquxBAbFtCvOZfREkgbB0RKM7Z1lnpI0KmT2kJegDMmmfEzhvRo
	wfm9aFqewwOUkCmBYwg7QcJ94ghS+xhiboWYgPm7LWWmjDK11+Y8SQX63LJc71iS9yRbC++AIctBu
	qq//aF+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXxq-00000007M34-0vzh;
	Mon, 21 Dec 2026 07:37:46 +0000
Received: from out28-5.mail.aliyun.com ([115.124.28.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXxk-00000007Lw3-1fBL;
	Mon, 21 Dec 2026 07:37:43 +0000
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00961139-8.5498e-05-0.990303;FP=16413053763815295178|4|2|7|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=ruoqing.he@lingcage.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kSknxPp_1797838653;
Received: from ubuntu..(mailfrom:ruoqing.he@lingcage.com fp:SMTPD_---.kSknxPp_1797838653 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 15:37:34 +0800
From: Ruoqing He <ruoqing.he@lingcage.com>
To: kvm-riscv@lists.infradead.org
Cc: kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	anup@brainfault.org,
	atish.patra@linux.dev,
	palmer@dabbelt.com,
	andrew.jones@linux.dev,
	Ruoqing He <ruoqing.he@lingcage.com>
Subject: [RFC PATCH 08/10] RISC-V: Add PVM guest memory layout
Date: Mon, 21 Dec 2026 07:36:43 +0000
Message-ID: <20261221073645.3768556-9-ruoqing.he@lingcage.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
References: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_233740_823969_955C8B10 
X-CRM114-Status: GOOD (  19.59  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Link the PVM guest kernel in Sv39 PGD slots 256..267 so host kernel
slots stay free in the shared shadow page table, and force Sv39 paging
for CONFIG_PVM_GUEST:

- Slots 256..259: 4 GiB linear map - Slots 260..261: VMALLOC - Slot 262:
kernel image - Slot 263: modules and BPF JIT - Slot 264: PCI IO and
fixmap, with a dedicated PVCS PMD - Slot 265: vmemmap

Disable KVM and KASAN for PVM guests, and panic at boot if guest RAM
exceeds 4 GiB.

Signed-off-by: Ruoqing He <ruoqing.he@lingcage.com>
---
 arch/riscv/Kconfig               | 12 +++++++++-
 arch/riscv/include/asm/fixmap.h  |  7 +++++-
 arch/riscv/include/asm/page.h    |  4 ++++
 arch/riscv/include/asm/pgtable.h | 41 +++++++++++++++++++++++++++++---
 arch/riscv/kvm/pvm/Kconfig       |  2 +-
 arch/riscv/mm/init.c             | 30 +++++++++++++++++++++++
 6 files changed, 90 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index d2db8f40c6..ab5b074b69 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -1158,6 +1158,17 @@ config PARAVIRT
 	  under a hypervisor, potentially improving performance significantly
 	  over full virtualization.
 
+config PVM_GUEST
+	bool "PVM Guest support (EXPERIMENTAL)"
+	depends on 64BIT && MMU && RELOCATABLE && !KVM && !KASAN
+	help
+	  Paravirtualized guest support for the RISC-V Pagetable-based Virtual
+	  Machine (PVM) hypervisor, which runs the guest supervisor in U-mode
+	  without requiring the hardware Hypervisor (H) extension. The guest
+	  relocates its kernel into Sv39 PGD slots 256..267 and uses the PVCS
+	  paravirtual event interface instead of direct S-mode CSR access.
+	  Guest RAM is limited to 4 GiB by the Sv39 guest layout.
+
 config PARAVIRT_TIME_ACCOUNTING
 	bool "Paravirtual steal time accounting"
 	depends on PARAVIRT
@@ -1354,7 +1365,6 @@ config BUILTIN_DTB
 	  This option should be selected if no bootloader is being used.
 	  If unsure, say N.
 
-
 config BUILTIN_DTB_NAME
 	string "Built-in device tree source"
 	depends on BUILTIN_DTB
diff --git a/arch/riscv/include/asm/fixmap.h b/arch/riscv/include/asm/fixmap.h
index a81823c5ee..7c8488eb0a 100644
--- a/arch/riscv/include/asm/fixmap.h
+++ b/arch/riscv/include/asm/fixmap.h
@@ -29,6 +29,12 @@ enum fixed_addresses {
 	FIX_FDT_END,
 	FIX_FDT = FIX_FDT_END + FIX_FDT_SIZE / PAGE_SIZE - 1,
 
+#ifdef CONFIG_PVM_GUEST
+	/* PVCS occupies its own PMD below FIX_FDT, mapped using fixmap_pvcs_pte */
+	FIX_PVCS_END = FIX_FDT + (PMD_SIZE / PAGE_SIZE),
+	FIX_PVCS = FIX_PVCS_END - NR_CPUS + 1,
+#endif
+
 	/* Below fixmaps will be mapped using fixmap_pte */
 	FIX_PTE,
 	FIX_PMD,
@@ -37,7 +43,6 @@ enum fixed_addresses {
 	FIX_TEXT_POKE1,
 	FIX_TEXT_POKE0,
 	FIX_EARLYCON_MEM_BASE,
-
 	__end_of_permanent_fixed_addresses,
 	/*
 	 * Temporary boot-time mappings, used by early_ioremap(),
diff --git a/arch/riscv/include/asm/page.h b/arch/riscv/include/asm/page.h
index b4bbae55e9..64278b6949 100644
--- a/arch/riscv/include/asm/page.h
+++ b/arch/riscv/include/asm/page.h
@@ -28,7 +28,11 @@
 #ifdef CONFIG_64BIT
 #define PAGE_OFFSET_L5		_AC(0xff60000000000000, UL)
 #define PAGE_OFFSET_L4		_AC(0xffffaf8000000000, UL)
+#ifdef CONFIG_PVM_GUEST
+#define PAGE_OFFSET_L3		_AC(0xffffffc000000000, UL)
+#else
 #define PAGE_OFFSET_L3		_AC(0xffffffd600000000, UL)
+#endif
 #define PAGE_OFFSET		kernel_map.page_offset
 #else
 #define PAGE_OFFSET		_AC(0xc0000000, UL)
diff --git a/arch/riscv/include/asm/pgtable.h b/arch/riscv/include/asm/pgtable.h
index 07ccacd51a..881a6d799b 100644
--- a/arch/riscv/include/asm/pgtable.h
+++ b/arch/riscv/include/asm/pgtable.h
@@ -22,7 +22,13 @@
 
 #define ADDRESS_SPACE_END	(UL(-1))
 
-#ifdef CONFIG_64BIT
+#ifdef CONFIG_PVM_GUEST
+/*
+ * PVM guest kernel occupies Sv39 PGD slots 256..267, leaving slots 275..511
+ * free for the PVM host Linux kernel on shared shadow page tables.
+ */
+#define KERNEL_LINK_ADDR	_AC(0xffffffc180000000, UL)
+#elif defined(CONFIG_64BIT)
 /* Leave 2GB for kernel and BPF at the end of the address space */
 #define KERNEL_LINK_ADDR	(ADDRESS_SPACE_END - SZ_2G + 1)
 #else
@@ -40,12 +46,24 @@
  */
 #define KERN_VIRT_SIZE          ((PTRS_PER_PGD / 2 * PGDIR_SIZE) / 2)
 
+#ifdef CONFIG_PVM_GUEST
+#undef KERN_VIRT_SIZE
+#define KERN_VIRT_SIZE		SZ_4G
+#define VMALLOC_SIZE		SZ_2G
+#define VMALLOC_START		_AC(0xffffffc100000000, UL)
+#define VMALLOC_END		(VMALLOC_START + VMALLOC_SIZE)
+#define VMEMMAP_START_PVM	_AC(0xffffffc240000000, UL)
+#else
 #define VMALLOC_SIZE     (KERN_VIRT_SIZE >> 1)
 #define VMALLOC_END      PAGE_OFFSET
 #define VMALLOC_START    (PAGE_OFFSET - VMALLOC_SIZE)
+#endif
 
 #define BPF_JIT_REGION_SIZE	(SZ_128M)
-#ifdef CONFIG_64BIT
+#ifdef CONFIG_PVM_GUEST
+#define BPF_JIT_REGION_START	_AC(0xffffffc1e0000000, UL)
+#define BPF_JIT_REGION_END	(BPF_JIT_REGION_START + BPF_JIT_REGION_SIZE)
+#elif defined(CONFIG_64BIT)
 #define BPF_JIT_REGION_START	(BPF_JIT_REGION_END - BPF_JIT_REGION_SIZE)
 #define BPF_JIT_REGION_END	(MODULES_END)
 #else
@@ -57,8 +75,14 @@
 #ifdef CONFIG_64BIT
 /* This is used to define the end of the KASAN shadow region */
 #define MODULES_LOWEST_VADDR	(KERNEL_LINK_ADDR - SZ_2G)
+#ifdef CONFIG_PVM_GUEST
+/* Modules in PGD slot 263, above the kernel image and below BPF/fixmap */
+#define MODULES_VADDR		_AC(0xffffffc1c0000000, UL)
+#define MODULES_END		_AC(0xffffffc1e0000000, UL)
+#else
 #define MODULES_VADDR		(PFN_ALIGN((unsigned long)&_end) - SZ_2G)
 #define MODULES_END		(PFN_ALIGN((unsigned long)&_start))
+#endif
 #else
 #define MODULES_VADDR		VMALLOC_START
 #define MODULES_END		VMALLOC_END
@@ -83,9 +107,15 @@
 
 #define VMEMMAP_SHIFT \
 	(VA_BITS - PAGE_SHIFT - 1 + STRUCT_PAGE_MAX_SHIFT)
+#ifdef CONFIG_PVM_GUEST
+#define VMEMMAP_SIZE	SZ_1G
+#define VMEMMAP_START	VMEMMAP_START_PVM
+#define VMEMMAP_END	(VMEMMAP_START + VMEMMAP_SIZE)
+#else
 #define VMEMMAP_SIZE	BIT(VMEMMAP_SHIFT)
 #define VMEMMAP_END	VMALLOC_START
 #define VMEMMAP_START	(VMALLOC_START - VMEMMAP_SIZE)
+#endif
 
 /*
  * Define vmemmap for pfn_to_page & page_to_pfn calls. Needed if kernel
@@ -108,7 +138,12 @@
 #define PCI_IO_START     (PCI_IO_END - PCI_IO_SIZE)
 
 #define FIXADDR_TOP      PCI_IO_START
-#ifdef CONFIG_64BIT
+#ifdef CONFIG_PVM_GUEST
+/* One extra PMD below fixmap_pte holds the per-CPU PVCS pages */
+#define MAX_FDT_SIZE	 PMD_SIZE
+#define FIX_FDT_SIZE	 (MAX_FDT_SIZE + SZ_2M)
+#define FIXADDR_SIZE	 (2 * PMD_SIZE + FIX_FDT_SIZE)
+#elif defined(CONFIG_64BIT)
 #define MAX_FDT_SIZE	 PMD_SIZE
 #define FIX_FDT_SIZE	 (MAX_FDT_SIZE + SZ_2M)
 #define FIXADDR_SIZE     (PMD_SIZE + FIX_FDT_SIZE)
diff --git a/arch/riscv/kvm/pvm/Kconfig b/arch/riscv/kvm/pvm/Kconfig
index bde662e87f..0209802de9 100644
--- a/arch/riscv/kvm/pvm/Kconfig
+++ b/arch/riscv/kvm/pvm/Kconfig
@@ -1,6 +1,6 @@
 config KVM_PVM
 	tristate "Pagetable-based Virtual Machine (PVM) support (EXPERIMENTAL)"
-	depends on 64BIT && RISCV_SBI && MMU && KVM
+	depends on 64BIT && RISCV_SBI && MMU && KVM && !PVM_GUEST
 	help
 	  Support hosting paravirtualized PVM guests on RISC-V without requiring
 	  the hardware Hypervisor (H) extension. Both PVM supervisor and PVM user
diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index bbc2d8cb46..c86183170b 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -226,6 +226,20 @@ static void __init setup_bootmem(void)
 
 	vmlinux_start = __pa_symbol(&_start);
 
+	if (IS_ENABLED(CONFIG_PVM_GUEST)) {
+		BUILD_BUG_ON(VMALLOC_END > KERNEL_LINK_ADDR);
+		BUILD_BUG_ON(MODULES_END > BPF_JIT_REGION_START);
+		BUILD_BUG_ON(BPF_JIT_REGION_END > FIXADDR_START);
+		BUILD_BUG_ON(FIXADDR_START + FIXADDR_SIZE > FIXADDR_TOP);
+		BUILD_BUG_ON(PCI_IO_END > VMEMMAP_START);
+		BUILD_BUG_ON(NR_CPUS > PMD_SIZE / PAGE_SIZE);
+	}
+	if (IS_ENABLED(CONFIG_PVM_GUEST) &&
+	    (memblock_phys_mem_size() > KERN_VIRT_SIZE ||
+	     memblock_end_of_DRAM() - memblock_start_of_DRAM() > KERN_VIRT_SIZE))
+		panic("PVM guest supports at most %lu MiB of RAM\n",
+		      (unsigned long)(KERN_VIRT_SIZE >> 20));
+
 	memblock_enforce_memory_limit(memory_limit);
 
 	/*
@@ -355,6 +369,9 @@ struct pt_alloc_ops pt_ops __meminitdata;
 pgd_t swapper_pg_dir[PTRS_PER_PGD] __page_aligned_bss;
 pgd_t trampoline_pg_dir[PTRS_PER_PGD] __page_aligned_bss;
 static pte_t fixmap_pte[PTRS_PER_PTE] __page_aligned_bss;
+#ifdef CONFIG_PVM_GUEST
+static pte_t fixmap_pvcs_pte[PTRS_PER_PTE] __page_aligned_bss;
+#endif
 
 pgd_t early_pg_dir[PTRS_PER_PGD] __initdata __aligned(PAGE_SIZE);
 
@@ -385,6 +402,11 @@ void __set_fixmap(enum fixed_addresses idx, phys_addr_t phys, pgprot_t prot)
 
 	BUG_ON(idx <= FIX_HOLE || idx >= __end_of_fixed_addresses);
 
+#ifdef CONFIG_PVM_GUEST
+	if (idx > FIX_FDT && idx <= FIX_PVCS_END)
+		ptep = &fixmap_pvcs_pte[pte_index(addr)];
+	else
+#endif
 	ptep = &fixmap_pte[pte_index(addr)];
 
 	if (pgprot_val(prot))
@@ -841,6 +863,10 @@ static __init void set_satp_mode(uintptr_t dtb_pa)
 	u64 satp_mode_limit = min_not_zero(__pi_set_satp_mode_from_cmdline(dtb_pa),
 					   __pi_set_satp_mode_from_fdt(dtb_pa));
 
+	/* The PVM guest layout and shadow MMU use Sv39 */
+	if (IS_ENABLED(CONFIG_PVM_GUEST))
+		satp_mode_limit = SATP_MODE_39;
+
 	kernel_map.page_offset = PAGE_OFFSET_L5;
 
 	/* Fall back to SV48 if RISCV_ISA_SV57 isn't enabled */
@@ -1145,6 +1171,10 @@ asmlinkage void __init setup_vm(uintptr_t dtb_pa)
 				   (uintptr_t)fixmap_pmd, PUD_SIZE, PAGE_TABLE);
 	create_pmd_mapping(fixmap_pmd, FIXADDR_START,
 			   (uintptr_t)fixmap_pte, PMD_SIZE, PAGE_TABLE);
+#ifdef CONFIG_PVM_GUEST
+	create_pmd_mapping(fixmap_pmd, FIXADDR_START + PMD_SIZE,
+			   (uintptr_t)fixmap_pvcs_pte, PMD_SIZE, PAGE_TABLE);
+#endif
 	/* Setup trampoline PGD and PMD */
 	create_pgd_mapping(trampoline_pg_dir, kernel_map.virt_addr,
 			   trampoline_pgd_next, PGDIR_SIZE, PAGE_TABLE);
-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

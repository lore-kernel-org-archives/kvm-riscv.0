Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4AB606A31A
	for <kvm-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 04:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zee1TDUe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aNH0xmdM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9gGvEI95DhcKYw3cmbnraW2bsKXDVucK/SJCUqBp/so=; b=Zee1TDUeUR6BYuO1G41g9vIVq7
	DXkNsyE9dxoSN1x7flOq/GjwUAPAAcpb5Ji3qQe/Jqmhw7HlC4+QXAFWmM3F8npUu4ENodaIYJaO/
	mmIKa0tzjS3Ur2j1Kck53vZ07jhRc+/tQBAKKcOmpLGTzqXM/3KvDCGgj9bWN77ieOCI2TN7A4ykw
	/PWsLcg57LHaLpsqAvNXUYc+x2e7LIf/yJ+PPyqHJdHz/SzfhmNsLPVpKRogNNtMJ9uGWL8nBlbVU
	ZGP/opxuvTf1CI9cY0al0C9qdEIadQxG3y8sLPNS7ZWuln+ZN67wXwECChKbDGQgUU0ibnBuIGLvv
	tuJibFPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfV3G-00000007ALM-04F9;
	Mon, 21 Dec 2026 04:31:10 +0000
Received: from mgamail.intel.com ([192.198.163.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfV37-00000007AKD-3dSH;
	Mon, 21 Dec 2026 04:31:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797827462; x=1829363462;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=AJHW2LzSeVThTGNNOknDQ0HmSZTD3xZjhyqbovP4yH0=;
  b=aNH0xmdMDp0AJQzL4UyKl9T5RrUAnWO3BCrkE+/Vo5stX/1O59DiXQjD
   +GcWzNzFmzrD5SORrvfaom2Fg9oKyNbV2T+rbsPCl6imz1KJUIl6JfpKH
   VnYn9571vZG+ay4mGa+GNLeoWK6YQxdMC1GdyEHRWG4+YT7aWT+L2PAHE
   U9xMy85anXsGAxZq7FaWjRYNkxpDEqk7rf1lHaj+9XdCSCiGfT6gw4DER
   TTRWYDNDXD6rl3QLspZrCL3YPIYqNcTy1H9uSxdLgVZlpY0fy+oe/aaw2
   Fj0+TL/byxrjpxOL50GOjS2ajuPECHUqnQip5P6xJHZPY4JG3g7Ci3cP4
   Q==;
X-CSE-ConnectionGUID: jN/qdwOLSlWiLa9buv2YzA==
X-CSE-MsgGUID: L6Z46haVR3aw9YzVySq2eg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6765474"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6765474"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 20:31:00 -0800
X-CSE-ConnectionGUID: ByeW8wyST9Oevsykg0ZrMQ==
X-CSE-MsgGUID: WW6BANsyQ0iqGDnq8TMyvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18641165"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 20 Dec 2026 20:30:56 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfV2z-000000000Jn-3zwN;
	Mon, 21 Dec 2026 04:30:53 +0000
Date: Mon, 21 Dec 2026 05:30:37 +0100
From: kernel test robot <lkp@intel.com>
To: =?iso-8859-1?Q?Cl=E9ment_L=E9ger?= <clement.leger@linux.dev>,
	linux-riscv@lists.infradead.org, kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Anup Patel <anup@brainfault.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	=?iso-8859-1?Q?Cl=E9ment_L=E9ger?= <clement.leger@linux.dev>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Atish Patra <atish.patra@linux.dev>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: Re: [PATCH 6/7] RISCV: KVM: add SBI SSE extension support
Message-ID: <20261221052721.8BQgEnNE-lkp@intel.com>
References: <20261220140727.1258131-7-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261220140727.1258131-7-clement.leger@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_203104_123073_AD88176C 
X-CRM114-Status: GOOD (  11.09  )
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cl=E9ment,

kernel test robot noticed the following build errors:

[auto build test ERROR on kvm/next]
[also build test ERROR on linus/master v7.4 next-20261218]
[cannot apply to kvm-riscv/riscv_kvm_next kvm/queue mst-vhost/linux-next kv=
m/linux-next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Cl-ment-L-ger/RISCV-=
KVM-run-vcpu-reset-in-sleepable-process-context/20261220-150719
base:   https://git.kernel.org/pub/scm/virt/kvm/kvm.git next
patch link:    https://lore.kernel.org/r/20261220140727.1258131-7-clement.l=
eger%40linux.dev
patch subject: [PATCH 6/7] RISCV: KVM: add SBI SSE extension support
config: riscv-nommu_k210_defconfig (https://download.01.org/0day-ci/archive=
/20261221/20261221052721.8BQgEnNE-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd7080=
29e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261221/20261221052721.8BQgEnNE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221052721.8BQgEnNE-lkp=
@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/riscv/kernel/asm-offsets.c:11:
   In file included from include/linux/ftrace.h:10:
   In file included from include/linux/trace_recursion.h:5:
   In file included from include/linux/interrupt.h:11:
   In file included from include/linux/hardirq.h:11:
   In file included from ./arch/riscv/include/generated/asm/hardirq.h:1:
   In file included from include/asm-generic/hardirq.h:17:
   In file included from include/linux/irq.h:20:
   In file included from include/linux/io.h:12:
   In file included from arch/riscv/include/asm/io.h:148:
   include/asm-generic/io.h:1209:55: warning: performing pointer arithmetic=
 on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
    1209 |         return (port > MMIO_UPPER_LIMIT) ? NULL : PCI_IOBASE + p=
ort;
         |                                                   ~~~~~~~~~~ ^
   In file included from arch/riscv/kernel/asm-offsets.c:13:
   In file included from arch/riscv/include/asm/kvm_host.h:26:
>> arch/riscv/include/asm/kvm_vcpu_sbi_sse.h:55:9: error: use of undeclared=
 identifier 'SBI_ERR_NOT_SUPPORTED'; did you mean 'DEV_DMA_NOT_SUPPORTED'?
      55 |         return SBI_ERR_NOT_SUPPORTED;
         |                ^~~~~~~~~~~~~~~~~~~~~
         |                DEV_DMA_NOT_SUPPORTED
   include/linux/fwnode.h:24:2: note: 'DEV_DMA_NOT_SUPPORTED' declared here
      24 |         DEV_DMA_NOT_SUPPORTED,
         |         ^
   1 warning and 1 error generated.
   make[3]: *** [scripts/Makefile.build:185: arch/riscv/kernel/asm-offsets.=
s] Error 1
   make[3]: Target 'prepare' not remade because of errors.
   make[2]: *** [Makefile:1417: prepare0] Error 2
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2
   make: Target 'prepare' not remade because of errors.


vim +55 arch/riscv/include/asm/kvm_vcpu_sbi_sse.h

    52	=

    53	static inline int kvm_sbi_sse_inject_event(struct kvm_vcpu *vcpu, u3=
2 event_id)
    54	{
  > 55		return SBI_ERR_NOT_SUPPORTED;
    56	}
    57	=


-- =

0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

-- =

kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76405606A6A3
	for <kvm-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 03:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qHqOreth;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n+a8KB8Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ayZiomvBrpbniClPbJR2kSjzPpLPKh5/4FemNaBqrMc=; b=qHqOreth3QdIObsRwsbPNWKSdv
	xCyMHVQUKq02mBl5HyrK1owrEIWWA0pn8s+y3dlfbyw1+n0xUzJGENkb9/26Zcs7o8hGt8/q85H95
	JcmpnWyQMWheNiwV9RkWSYhoUvJOPm5hwWr69sR3qUIgfRriiKNS5CQk68W1vEKqF+TaHQ2qWG/bG
	eilKQCHg6qIlyBJhpSgmy5JsQUIKWgjudBtWg838Q83QCscu2t7dmFpsisAehgBcJpaaNMClua4yC
	KX2X54B6PbZs7qcKhL6ZvE5kfDeLgXYHutJz+yhBF0dbFEjFy06GoqtufwIC4wFSih8QC5jS+CqxF
	DL0ouwQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfU6t-000000077vx-34TU;
	Mon, 21 Dec 2026 03:31:05 +0000
Received: from mgamail.intel.com ([192.198.163.8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfU62-000000077rV-3Lyt;
	Mon, 21 Dec 2026 03:30:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797823799; x=1829359799;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=/SYJwazIjQYS3FNmT7CWzuJDaoyoaiMWUllBtmy8Xso=;
  b=n+a8KB8Zy5s3Y/hR7s1HnOs/BRNzcEHrTy+HBAUywyPOT0cJzvy/tL96
   OkgqtiM4IWozz4mPppnzoFLgI0wYdy27rGPigjC6AT37RUpR7lYEgqgVa
   kMRgniI7UzmAqSW3cM4SXNyyFsUksFDOfb+F14PtmYiHeJp0QVsaPI7Av
   2L8j9hqx8vd22zcIy9Sqvf1wMMU1qSZPDpMCnnAP4KrPMe51srgAYTm+R
   3Nts6N3FDMTMfrMrxX9bZBcMMLDFhtYANf9saU71ofBSuHb6W2X6bi4Bd
   +z3xmI2gK54BD0n2YZJ2EAjq+0RXeIxk2vIDqaLrpLZgvpYML1bmHYDtQ
   w==;
X-CSE-ConnectionGUID: kBtW1edzStK+DZsewOPu5w==
X-CSE-MsgGUID: H4l7iVCYRZ+HCSCsNKyBPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6781402"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6781402"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:29:58 -0800
X-CSE-ConnectionGUID: OqzbZzTxR+2T5V9hcbvRTg==
X-CSE-MsgGUID: CbyDSq5CSsWjL2n1v9g98A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18473668"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 20 Dec 2026 19:29:55 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfU5w-000000000JP-2W3j;
	Mon, 21 Dec 2026 03:29:52 +0000
Date: Mon, 21 Dec 2026 04:29:38 +0100
From: kernel test robot <lkp@intel.com>
To: =?iso-8859-1?Q?Cl=E9ment_L=E9ger?= <clement.leger@linux.dev>,
	linux-riscv@lists.infradead.org, kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Anup Patel <anup@brainfault.org>
Cc: oe-kbuild-all@lists.linux.dev,
	=?iso-8859-1?Q?Cl=E9ment_L=E9ger?= <clement.leger@linux.dev>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Atish Patra <atish.patra@linux.dev>,
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: Re: [PATCH 7/7] RISCV: KVM: add SBI SSE PMU overflow event support
Message-ID: <20261221042227.pI3Gf3B0-lkp@intel.com>
References: <20261220140727.1258131-8-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261220140727.1258131-8-clement.leger@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_193005_137297_4801E0E1 
X-CRM114-Status: GOOD (  18.45  )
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
patch link:    https://lore.kernel.org/r/20261220140727.1258131-8-clement.l=
eger%40linux.dev
patch subject: [PATCH 7/7] RISCV: KVM: add SBI SSE PMU overflow event suppo=
rt
config: riscv-randconfig-2007-20261221 (https://download.01.org/0day-ci/arc=
hive/20261221/20261221042227.pI3Gf3B0-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 10.5.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261221/20261221042227.pI3Gf3B0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221042227.pI3Gf3B0-lkp=
@intel.com/

All error/warnings (new ones prefixed by >>):

   arch/riscv/kvm/vcpu_pmu.c: In function 'kvm_riscv_pmu_overflow':
>> arch/riscv/kvm/vcpu_pmu.c:333:46: error: 'SBI_SSE_EVENT_LOCAL_PMU_OVERFL=
OW' undeclared (first use in this function)
     333 |  if (!kvm_sbi_sse_inject_event_hardirq(vcpu, SBI_SSE_EVENT_LOCAL=
_PMU_OVERFLOW))
         |                                              ^~~~~~~~~~~~~~~~~~~=
~~~~~~~~~~~~~
   arch/riscv/kvm/vcpu_pmu.c:333:46: note: each undeclared identifier is re=
ported only once for each function it appears in
   arch/riscv/kvm/vcpu_pmu.c: In function 'kvm_riscv_pmu_sse_register_overf=
low_event':
   arch/riscv/kvm/vcpu_pmu.c:954:31: error: 'SBI_SSE_EVENT_LOCAL_PMU_OVERFL=
OW' undeclared (first use in this function)
     954 |  return kvm_sbi_sse_add_event(SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW,
         |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> arch/riscv/kvm/vcpu_pmu.c:956:1: warning: control reaches end of non-voi=
d function [-Wreturn-type]
     956 | }
         | ^


vim +/SBI_SSE_EVENT_LOCAL_PMU_OVERFLOW +333 arch/riscv/kvm/vcpu_pmu.c

   296	=

   297	static void kvm_riscv_pmu_overflow(struct perf_event *perf_event,
   298					   struct perf_sample_data *data,
   299					   struct pt_regs *regs)
   300	{
   301		struct kvm_pmc *pmc =3D perf_event->overflow_handler_context;
   302		struct kvm_vcpu *vcpu =3D pmc->vcpu;
   303		struct kvm_pmu *kvpmu =3D vcpu_to_pmu(vcpu);
   304		struct riscv_pmu *rpmu =3D to_riscv_pmu(perf_event->pmu);
   305		u64 period;
   306	=

   307		/*
   308		 * Stop the event counting by directly accessing the perf_event.
   309		 * Otherwise, this needs to deferred via a workqueue.
   310		 * That will introduce skew in the counter value because the actual
   311		 * physical counter would start after returning from this function.
   312		 * It will be stopped again once the workqueue is scheduled
   313		 */
   314		rpmu->pmu.stop(perf_event, PERF_EF_UPDATE);
   315	=

   316		/*
   317		 * The hw counter would start automatically when this function retu=
rns.
   318		 * Thus, the host may continue to interrupt and inject it to the gu=
est
   319		 * even without the guest configuring the next event. Depending on =
the hardware
   320		 * the host may have some sluggishness only if privilege mode filte=
ring is not
   321		 * available. In an ideal world, where qemu is not the only capable=
 hardware,
   322		 * this can be removed.
   323		 * FYI: ARM64 does this way while x86 doesn't do anything as such.
   324		 * TODO: Should we keep it for RISC-V ?
   325		 */
   326		period =3D -(local64_read(&perf_event->count));
   327	=

   328		local64_set(&perf_event->hw.period_left, 0);
   329		perf_event->attr.sample_period =3D period;
   330		perf_event->hw.sample_period =3D period;
   331	=

   332		set_bit(pmc->idx, kvpmu->pmc_overflown);
 > 333		if (!kvm_sbi_sse_inject_event_hardirq(vcpu, SBI_SSE_EVENT_LOCAL_PMU=
_OVERFLOW))
   334			kvm_riscv_vcpu_set_interrupt(vcpu, IRQ_PMU_OVF);
   335	=

   336		rpmu->pmu.start(perf_event, PERF_EF_RELOAD);
   337	}
   338	=


-- =

0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

-- =

kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

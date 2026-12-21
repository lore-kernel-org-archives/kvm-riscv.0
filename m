Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80183606A6A3
	for <kvm-riscv@archiver.kernel.org>; Mon, 21 Dec 2026 07:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KRMRyMyn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hT23WyZbiw4JUzqpaQnhTuGd5aWw0wweOIN5uHwky/M=; b=KRMRyMynn75O69xXUcClODzK2q
	m+6uSN6O/oWYbRUYZ90s4KnZgzhCGTlE54DzglmShQihRb+bVGj4WlPVtM2rBHZc6Ps75pujlHNkq
	DIgvmJyfxrvw21Bj5tJ0YGvPFLPgJOPbN3qsST4pL9Ggef2GMTTK2YdXIbtG8X0u419ZkXCc6sQv3
	AN6dqiUkGk01YxCDcy76Q2U+BnBFlwy5DBlwV/aMSjc0DeTsHrQZRKIb13FmDh/u7r4Dybauycu/O
	Hs7iNzqMqIEGpLsRuzV+ojpe9lQHa6AALyIBr4PE/YA2jztvMPV2Nw5c3l5ZEGzQP0RTQs6RvEaxq
	Xl6/j5Rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXxi-00000007Lw8-283H;
	Mon, 21 Dec 2026 07:37:38 +0000
Received: from out28-52.mail.aliyun.com ([115.124.28.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfXxc-00000007LsK-0zdY;
	Mon, 21 Dec 2026 07:37:37 +0000
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.08251986|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0837815-0.00042426-0.915794;FP=7584630052611514366|4|2|7|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=ruoqing.he@lingcage.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kSknxJg_1797838648;
Received: from ubuntu..(mailfrom:ruoqing.he@lingcage.com fp:SMTPD_---.kSknxJg_1797838648 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 15:37:28 +0800
From: Ruoqing He <ruoqing.he@lingcage.com>
To: kvm-riscv@lists.infradead.org
Cc: kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	anup@brainfault.org,
	atish.patra@linux.dev,
	palmer@dabbelt.com,
	andrew.jones@linux.dev,
	Ruoqing He <ruoqing.he@lingcage.com>
Subject: [RFC PATCH 0/10] KVM: riscv: Add PVM backend without H extension
Date: Mon, 21 Dec 2026 07:36:35 +0000
Message-ID: <20261221073645.3768556-1-ruoqing.he@lingcage.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_233732_615528_94B2B117 
X-CRM114-Status: GOOD (  14.21  )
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This series adds a Pagetable-based Virtual Machine (PVM) backend for
RISC-V KVM. With PVM, hosts without the Hypervisor (H) extension can run
Linux guests through /dev/kvm. The event model follows the x86 PVM
specification and uses PVCS.

RISC-V KVM uses G-stage page tables on H-extension hardware and has no
software shadow MMU, so this series adds an Sv39 shadow MMU for PVM.
The backend implements the existing RISC-V KVM UAPI, so VMMs like QEMU
do not need PVM-specific changes. The guest kernel is built with
CONFIG_PVM_GUEST=y to run paravirtualized S-mode in U-mode.

Patch 1 splits the H-extension code out of kvm.ko into kvm-riscv-h.ko
and adds kvm_riscv_ops. kvm.ko no longer creates /dev/kvm by itself;
load kvm-riscv-h.ko or kvm-pvm.ko to get /dev/kvm. Only one backend
module can be loaded at a time. Patches 2 and 3 add the UAPI header
and the specification.

Patches 4 and 5 add the shadow MMU and kvm-pvm.ko. Both guest S-mode
and guest U-mode run in hardware U-mode with two shadow page tables.
Host kernel PGD slots are aliased with PTE_U=0. The shadow MMU pins
host pages, uses rmap for mmu_notifier invalidation and dirty-log write
protection, and supports 2 MiB shadow pages.

Patch 6 enables the shared in-kernel AIA in emulated mode and emulates
S-mode AIA CSRs. Patch 7 adds the host PVCS path. Patches 8 and 9 add
the guest memory layout and guest PVCS support. Patch 10 adds KVM
selftests.

Current limits:
- The host kernel must use Sv39 paging.
- Guest RAM is limited to 4 GiB by the Sv39 guest layout.
- CONFIG_PVM_GUEST disables KVM and KASAN in the guest kernel.

The series is based on Linux 7.4 (87b69755cfd3) with kvm-riscv/next
(113be58dcf98) applied on top.

Testing
=======

Tested on QEMU virt with H disabled (h=false, sv48=false, sv57=false):
- pvm_test, pvm_huge_test, and pvm_race_test pass.
- Unmodified upstream QEMU 8.2 boots multi-vCPU Linux guests with
  virtio-blk and virtio-net over the in-kernel AIA.
- A CONFIG_PVM_GUEST kernel also boots natively without KVM.
- On an h=true host, kvm-riscv-h.ko runs H-extension guests and handles
  MMIO read/write exits properly.

Comments and suggestions are welcome.

Thanks,
Ruoqing


Ruoqing He (10):
  KVM: riscv: Introduce backend operations
  RISC-V: Add PVM UAPI definitions
  Documentation: KVM: Add RISC-V PVM specification
  KVM: riscv: Add PVM shadow MMU
  KVM: riscv: Introduce PVM backend
  KVM: riscv: Enable in-kernel AIA for PVM backend
  KVM: riscv: Add PVCS fast path to PVM backend
  RISC-V: Add PVM guest memory layout
  RISC-V: Add PVM guest PVCS support
  KVM: riscv: Add PVM selftests

 Documentation/virt/kvm/index.rst              |    1 +
 Documentation/virt/kvm/riscv/index.rst        |   10 +
 Documentation/virt/kvm/riscv/pvm-spec.rst     |  220 ++
 MAINTAINERS                                   |    4 +
 arch/riscv/Kconfig                            |   12 +-
 arch/riscv/include/asm/fixmap.h               |    7 +-
 arch/riscv/include/asm/irqflags.h             |   43 +-
 arch/riscv/include/asm/kvm_aia.h              |    5 +
 arch/riscv/include/asm/kvm_host.h             |   30 +
 arch/riscv/include/asm/kvm_riscv_ops.h        |  104 +
 arch/riscv/include/asm/kvm_types.h            |   15 +
 arch/riscv/include/asm/page.h                 |    4 +
 arch/riscv/include/asm/pgtable.h              |   41 +-
 arch/riscv/include/asm/pvm_pvcs.h             |  102 +
 arch/riscv/include/asm/tlbflush.h             |   15 +
 arch/riscv/include/uapi/asm/pvm_para.h        |   87 +
 arch/riscv/kernel/Makefile                    |    2 +
 arch/riscv/kernel/asm-offsets.c               |   16 +
 arch/riscv/kernel/entry.S                     |   10 +
 arch/riscv/kernel/entry_pvm.S                 |  180 ++
 arch/riscv/kernel/pvm_guest.c                 |  182 ++
 arch/riscv/kernel/setup.c                     |    3 +-
 arch/riscv/kernel/smpboot.c                   |    2 +
 arch/riscv/kvm/Kconfig                        |   16 +-
 arch/riscv/kvm/Makefile                       |   77 +-
 arch/riscv/kvm/aia.c                          |   49 +
 arch/riscv/kvm/aia_device.c                   |   18 +-
 arch/riscv/kvm/aia_imsic.c                    |    2 +
 arch/riscv/kvm/backend.c                      |  630 +++++
 arch/riscv/kvm/gstage.c                       |    2 +
 arch/riscv/kvm/h_ops.c                        |   81 +
 arch/riscv/kvm/h_ops.h                        |   84 +
 arch/riscv/kvm/isa.c                          |    4 +
 arch/riscv/kvm/main.c                         |   32 +-
 arch/riscv/kvm/mmu.c                          |   34 +-
 arch/riscv/kvm/nacl.c                         |   12 +
 arch/riscv/kvm/pvm/Kconfig                    |   10 +
 arch/riscv/kvm/pvm/aia_pvm.c                  |  125 +
 arch/riscv/kvm/pvm/asm-offsets.c              |   27 +
 arch/riscv/kvm/pvm/host_mmu.c                 | 2026 +++++++++++++++
 arch/riscv/kvm/pvm/ops.c                      |  554 ++++
 arch/riscv/kvm/pvm/pvcs.c                     |  603 +++++
 arch/riscv/kvm/pvm/pvm.c                      | 2253 +++++++++++++++++
 arch/riscv/kvm/pvm/pvm.h                      |  330 +++
 arch/riscv/kvm/pvm/switcher.S                 |  313 +++
 arch/riscv/kvm/tlb.c                          |    4 +-
 arch/riscv/kvm/vcpu.c                         |   95 +-
 arch/riscv/kvm/vcpu_config.c                  |    2 +
 arch/riscv/kvm/vcpu_exit.c                    |    2 +
 arch/riscv/kvm/vcpu_fp.c                      |    2 +
 arch/riscv/kvm/vcpu_insn.c                    |    4 +-
 arch/riscv/kvm/vcpu_onereg.c                  |    2 +
 arch/riscv/kvm/vcpu_pmu.c                     |    4 +-
 arch/riscv/kvm/vcpu_sbi.c                     |    2 +
 arch/riscv/kvm/vcpu_sbi_base.c                |    2 +
 arch/riscv/kvm/vcpu_sbi_forward.c             |    2 +
 arch/riscv/kvm/vcpu_sbi_fwft.c                |    2 +
 arch/riscv/kvm/vcpu_sbi_hsm.c                 |    2 +
 arch/riscv/kvm/vcpu_sbi_pmu.c                 |    2 +
 arch/riscv/kvm/vcpu_sbi_replace.c             |    4 +-
 arch/riscv/kvm/vcpu_sbi_sta.c                 |    2 +
 arch/riscv/kvm/vcpu_sbi_system.c              |    2 +
 arch/riscv/kvm/vcpu_sbi_v01.c                 |    8 +-
 arch/riscv/kvm/vcpu_timer.c                   |    6 +-
 arch/riscv/kvm/vcpu_vector.c                  |    2 +
 arch/riscv/kvm/vm.c                           |  182 +-
 arch/riscv/kvm/vmid.c                         |    2 +
 arch/riscv/mm/context.c                       |   14 +-
 arch/riscv/mm/init.c                          |   30 +
 tools/testing/selftests/kvm/Makefile.kvm      |    3 +
 .../selftests/kvm/riscv/pvm_huge_test.c       |  316 +++
 .../selftests/kvm/riscv/pvm_race_test.c       |  735 ++++++
 tools/testing/selftests/kvm/riscv/pvm_test.c  |  495 ++++
 virt/kvm/dirty_ring.c                         |    1 +
 virt/kvm/kvm_main.c                           |   19 +-
 75 files changed, 10010 insertions(+), 315 deletions(-)
 create mode 100644 Documentation/virt/kvm/riscv/index.rst
 create mode 100644 Documentation/virt/kvm/riscv/pvm-spec.rst
 create mode 100644 arch/riscv/include/asm/kvm_riscv_ops.h
 create mode 100644 arch/riscv/include/asm/pvm_pvcs.h
 create mode 100644 arch/riscv/include/uapi/asm/pvm_para.h
 create mode 100644 arch/riscv/kernel/entry_pvm.S
 create mode 100644 arch/riscv/kernel/pvm_guest.c
 create mode 100644 arch/riscv/kvm/backend.c
 create mode 100644 arch/riscv/kvm/h_ops.c
 create mode 100644 arch/riscv/kvm/h_ops.h
 create mode 100644 arch/riscv/kvm/pvm/Kconfig
 create mode 100644 arch/riscv/kvm/pvm/aia_pvm.c
 create mode 100644 arch/riscv/kvm/pvm/asm-offsets.c
 create mode 100644 arch/riscv/kvm/pvm/host_mmu.c
 create mode 100644 arch/riscv/kvm/pvm/ops.c
 create mode 100644 arch/riscv/kvm/pvm/pvcs.c
 create mode 100644 arch/riscv/kvm/pvm/pvm.c
 create mode 100644 arch/riscv/kvm/pvm/pvm.h
 create mode 100644 arch/riscv/kvm/pvm/switcher.S
 create mode 100644 tools/testing/selftests/kvm/riscv/pvm_huge_test.c
 create mode 100644 tools/testing/selftests/kvm/riscv/pvm_race_test.c
 create mode 100644 tools/testing/selftests/kvm/riscv/pvm_test.c

-- 
2.43.0


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

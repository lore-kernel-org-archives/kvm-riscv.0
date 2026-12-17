Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E37C606A329
	for <kvm-riscv@archiver.kernel.org>; Thu, 17 Dec 2026 13:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NF6Fjgvv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=VxfPl0OV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=azwbVr5HglnoTnJidVsRe0w+lmCL/0IRLiDcer/SG4w=; b=NF6FjgvviqR6+7NM5O9H2nxfnb
	ctTPrMvOhnKwckzESwHHPVXyXrKxb4rNn7EF6MgutZm0PvAxJYWdjH1Qys1EanEwWyiIkKkKYw77O
	SpkRaWnUAs+w6YKb3fdpeDs9FIESTZX/pIbQJur2rCRoc2q2MuZ7xxpeh9DxiOBTlLFt/6yICM9qZ
	o5IwAn3xeBzCCZ4V8pWtBZYQF8RK+XSHe8gPBS7UwOxsGqBxYz1S/3+COQKygtJmoJUXzIKSbA4IY
	C/0rjUYBN9qRPylB+SZ957xZ4wNE+qztGi7DFwmL79TbuZ5FIkqXVpewbVnhxHGl7nVUVdcXtTwkw
	Hg2M/8lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBAN-0000000GpeP-0ZDY;
	Thu, 17 Dec 2026 13:05:03 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBAJ-0000000GpaW-1noy
	for kvm-riscv@lists.infradead.org;
	Thu, 17 Dec 2026 13:05:01 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bc28257948so5904595e9.3
        for <kvm-riscv@lists.infradead.org>; Thu, 17 Dec 2026 05:04:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797512697; cv=none;
        d=google.com; s=arc-20260327;
        b=murqaBtWT0NtfevCKTZEC7Q9B+LN6XV6FT+iYjRoIV51iRyHJeusyQ9WmT1NrxGdlo
         KhdfAON/+MCpAQMklCGaMX3CYQvEv5jxykI3Ccv864kSY1X7hC1fJKIlRXb8PgJCo54s
         1oXHUOoltQ7vgTAZSI2KjlixrYGAfUiWBF+tOndixSllfgc1ycK+7zp2SURtoRpVBKNx
         cedkATZasSc3675X/QSHrX7OS2y4aROtAva00FkEwISh3DOcDWggxFRUNxex3aXFso+l
         o62gYW0YWu9VjgJuYiXOerwxa5gnjtmzrwEdVVt0bcJkVukDMUvhulNZnEA7ZFIX0Eeg
         J0Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=AKJFwpNQq7esxXtbeFSqhHNSW/TabP2P12HZemj2ZxI=;
        fh=O5ZVFtj5/aUxMwYxldbIcyTZyxjD0yyTP26TPTs3U/Q=;
        b=aeUmNf0HJl2uj3JPjIcDKinOgEbHIWtV5dUY4+hOLZqlB/gS1AYQ9xRZzrBgTYqB4z
         25llO4VilYumHgOF+oWEckAbIZoCdem4rk0GpYRIb7YOrU+WZ2TxWhR0y8P/K+NrBVr0
         DqA/K+huOj+/rG0qahn+MvkDeIOnp4xX0i6BmkQzDmnQKdVmEmTqZaevil89kz1VikVt
         O5avSXnmwTxwZvWFo6uFTlz5bH668YQoFi6Jb81r76Hmx+TZqkZfjOScM+ZhHYlK7DWx
         aGrJtNxJaEbVTzdzgwmsbFo+OylLKRHGJjbQDxJI9ckLNbRLUmqH+0oQ9N5OPUFo+4lq
         KE3Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797512697; x=1798117497; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AKJFwpNQq7esxXtbeFSqhHNSW/TabP2P12HZemj2ZxI=;
        b=VxfPl0OVSV6zrENJqvAcO3/lITUu8bY/xG3+oExBaDZuywJfVQw47Rde3vNln5SK4a
         6g8x080MC5yVVzwg9l7+VrfD3umsBIo+xrbeAOBIi7c23sJGsUshY1elNvX6y3iGfXCd
         ocUAlfcQsWdD83tkc0c6/4rWilx5RYpqVnq1NJ+S1RjLKmUePpxbMPmDvlbRCBsBoNno
         z86P0u6dCwd7AWmcsi6fTytJf8lIZ6aG33liyEnJvD0ZsUWv7Ipsy+i9KFhBrGYbNAvv
         +n4eAmGepL5nN0SOxkXID4bOaXXqSCUFZKvU4WbIPHXU9+ojH/foNqmfL0Aye7obP1fx
         ppiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512697; x=1798117497;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AKJFwpNQq7esxXtbeFSqhHNSW/TabP2P12HZemj2ZxI=;
        b=NZdUHlZyJ3/0IbPsU4LoSDANT8zT8YkcpKM3leJWVFMoDKrHq9Rs/egqk42hlpECTx
         iZVEg/jTrUnH0AzUm2RBUc56VhFwaQWYmNDNEKKG15YefcdP1R5ej2ZS57mVOsOCLs7J
         WdTfpUJV71PsHRsOjP1rH76dwLwx9x9JKrAOLaCWCJDlNpwczIheUpmcHuvEbfFu2IMj
         TxC0j+NzWnn900ebagFEixKVy6+G0UAvAqJrOgi2yWKx/g1GSMN5Venj3/zMY6wB5J7s
         2S7LmO4JNlY0YvZCe2LcRKHUnmMPkHGfWfdQ5nFMl3yAdiDsdJVNGi/90NQGLpRnXrmI
         yybw==
X-Forwarded-Encrypted: i=1; AL+hErGTBEL88qfobDMzS7MAzzTFlOCQi7qKDfeuXgvR9zJ7b003Zv1fM1gjGaoeEfc5BRqUkhzAZuqqIbY=@lists.infradead.org
X-Gm-Message-State: AB4q+uHtvZCOKr337U8cVagfPvZ/5H3Gw4xdL7b5T0UehIrd5KEUXQ46
	ri6aV/AFDMzeDvk0sSqOTkzDcrvYYXi68GQcPT+SlXzx05cNbLklAK+zfJW6FKi3XW8l9nj5N1/
	87h3Aw7jzIwTpB09BxRB0rU3VD4jZNG/XW5pAy1I/hNTnKHJ6sw0xWG4=
X-Gm-Gg: AZFdTZf/YwZpB+Ocfie3oSD9OKiJqXGPVWQNKEYLi5ArnWSb9JiwpHofRKqd7OB1iFS
	wid4BE+Mmym7cmihQzwG/oFOu9WlcIZEnpSaVnZT5LonOC2u2voSFYEPtZTfcE/BDoZl/rXQ7EM
	+FOYG1FPJTik6ciu6dljgsNCWLUhg0KT0FZaxa2YZBPBWnLK1YlEhRhEhmMFde7yTOvVp0Ayof0
	nUD1dp9g5ZrATAUcHlU3hEwxE+18/AY9+1C69Bq7z0hm1MMxWh7P36gemaAb79V7jjPPUjH3KPk
	m8owFZUQ7u6pWYQaUyksELreditxopcQafLb5CD49Gnd17LKsjjAkGP8RjZqE3yW0wtrKCkCuwP
	j5KueRuhgdaHj6fbXlcPjLkTGNt0JRvyfwkkNJst5dZhdzAR10SBh/daYdBe50JP65UR6SkS4Tb
	3VI6TuJEmbNERCjJc4zJNJm5o1WLCqJMZsKCILg1CQQL9hwtiw668XHkhj3o2uVEv0j1x6G4vQH
	rmF
X-Received: by 2002:a05:600d:10:b0:4bc:9068:fc5b with SMTP id
 5b1f17b1804b1-4bd9e0cc90cmr27788935e9.17.1797512696831; Thu, 17 Dec 2026
 05:04:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Anup Patel <anup@brainfault.org>
Date: Thu, 17 Dec 2026 18:34:45 +0530
X-Gm-Features: Aa3M54pjQmo1fzEXqJAi1oaAbDw7AezyUnPlr9dPXrWvebXgob99EOJEYrTp9eE
Message-ID: <CAAhSdy2LKvkjQ1ZjpsYQvNLbFZriboQfG5VwbOLGJZLBQ0eMyQ@mail.gmail.com>
Subject: [GIT PULL] KVM/riscv changes for 7.5
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Atish Patra <atish.patra@linux.dev>, 
	"KVM RISC-V (KVM/riscv)" <kvm-riscv@lists.infradead.org>, KVM General <kvm@vger.kernel.org>, 
	linux-riscv <linux-riscv@lists.infradead.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_050459_499586_412FE58C 
X-CRM114-Status: UNSURE (   8.33  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Paolo,

This time we have quite a few G-stage and TLB related
fixes and improvements.

Following is the full list of KVM RISC-V changes for 7.5:
1) Age G-stage PTEs locklessly
2) XArray based hart-to-vCPU mapping for faster MSI injection
3) Redirect misaligned MMIO fault to guest
4) Convert IMSIC vsfile_lock to a raw spinlock for RT
5) Lessen steal time update overhead
6) Only fast-path dirty-log write faults on host-writable leaf PTEs
7) Run vCPU timer callbacks in hardirq context on RT
8) Account G-stage page table memory
9) Sanitize TLB on both previous and next host CPU
10) Introduce gstage TLB flush and yield callbacks

Please pull.

Regards,
Anup

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://github.com/kvm-riscv/linux.git tags/kvm-riscv-7.5-1

for you to fetch changes up to 113be58dcf981c1f50232eb808b242d2bd96bc50:

  RISC-V: KVM: Use cond_resched_rwlock_write() in
kvm_riscv_gstage_unmap_all() (2026-12-17 15:39:33 +0530)

----------------------------------------------------------------
KVM/riscv changes for 7.5

- Age G-stage PTEs locklessly
- XArray based hart-to-vCPU mapping for faster MSI injection
- Redirect misaligned MMIO fault to guest
- Convert IMSIC vsfile_lock to a raw spinlock for RT
- Lessen steal time update overhead
- Only fast-path dirty-log write faults on host-writable leaf PTEs
- Run vCPU timer callbacks in hardirq context on RT
- Account G-stage page table memory
- Sanitize TLB on both previous and next host CPU
- Introduce gstage TLB flush and yield callbacks

----------------------------------------------------------------
Anup Patel (4):
      RISC-V: KVM: Convert IMSIC vsfile_lock to a raw spinlock
      RISC-V: KVM: Sanitize TLB on both previous and next host CPU
      RISC-V: KVM: Introduce gstage TLB flush and yield callbacks
      RISC-V: KVM: Use cond_resched_rwlock_write() in
kvm_riscv_gstage_unmap_all()

BillXiang (1):
      riscv: KVM: Add hart-to-vCPU mapping for faster MSI injection

Koichiro Den (4):
      RISC-V: KVM: Order writes to the SBI STA shared structure
      RISC-V: KVM: Batch user accesses when updating steal time
      RISC-V: KVM: Skip steal-time updates when run_delay is unchanged
      RISC-V: KVM: Run vCPU timer callbacks in hardirq context on RT

SeungJu Cheon (6):
      KVM: riscv: Age all G-stage PTEs in a GFN range
      KVM: riscv: Read G-stage PTEs once when walking page tables
      KVM: riscv: Write-protect G-stage PTEs atomically
      KVM: riscv: Free G-stage page tables after an RCU grace period
      KVM: riscv: Age G-stage PTEs locklessly
      KVM: riscv: Only fast-path dirty-log write faults on host-writable leaves

Tan Chi (1):
      RISC-V: KVM: Account G-stage page table memory

Yicong Yang (1):
      RISC-V: KVM: Redirect misaligned MMIO fault to guest

 Documentation/admin-guide/cgroup-v2.rst |   4 +-
 Documentation/filesystems/proc.rst      |   2 +-
 arch/riscv/include/asm/kvm_aia.h        |   4 +
 arch/riscv/include/asm/kvm_gstage.h     |  17 +++-
 arch/riscv/include/asm/kvm_host.h       |   4 +
 arch/riscv/include/asm/kvm_vcpu_insn.h  |   4 +-
 arch/riscv/kvm/Kconfig                  |   1 +
 arch/riscv/kvm/aia_device.c             |  54 ++++++-----
 arch/riscv/kvm/aia_imsic.c              |  82 ++++++++--------
 arch/riscv/kvm/gstage.c                 | 159 ++++++++++++++++++++++++--------
 arch/riscv/kvm/mmu.c                    | 121 ++++++++++++------------
 arch/riscv/kvm/tlb.c                    |  29 +++++-
 arch/riscv/kvm/vcpu.c                   |   2 +
 arch/riscv/kvm/vcpu_exit.c              |   4 +-
 arch/riscv/kvm/vcpu_insn.c              |  38 ++++++--
 arch/riscv/kvm/vcpu_sbi_sta.c           |  68 ++++++++------
 arch/riscv/kvm/vcpu_timer.c             |   8 +-
 arch/riscv/kvm/vm.c                     |   3 +
 18 files changed, 397 insertions(+), 207 deletions(-)

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9EA606A322
	for <kvm-riscv@archiver.kernel.org>; Fri,  4 Dec 2026 13:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lFzLrvy1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ooSmauxc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qC3G00vWYFUERQKFud3Nb6L6oc1otpOfJmHAeJu9Jvg=; b=lFzLrvy13c4GcDYIdETiK7ew0+
	M2Mcv7iyV0i00+HF/imKChKwhrttFGX9FdEXQxSveqmNMWIIKsbYTpKlfXKLu3ofN+ZPb82mepv10
	mJPc8RUQR++AS9U9ji8r+akea2ZFg9RQTnVbJ6QV2mpbAu0FlJeCUlS9nJMuADIYRUntSIBa+xGjU
	9pkIFvEP3g253FVx84zLYLpx5Ig8Z0rPNZ2XyDxIJ8X8CU1J6mtu0JEW8RMEYW6r8E4jvFnKWldg4
	ZS1TkUIOi/LMkzmaQx/wOeIxOB1/OGLwwl3sMe1u4xumT7wM5f1gWH8KSQXOfntOTXnr4eMyn2YAy
	BZPjBuXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTJy-00000000OI2-2vKJ;
	Fri, 04 Dec 2026 13:27:30 +0000
Received: from mail-pj2-x04.google.com ([2607:f8b0:4864:39::4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTJr-00000000OC4-49Bu
	for kvm-riscv@lists.infradead.org;
	Fri, 04 Dec 2026 13:27:29 +0000
Received: by mail-pj2-x04.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so204103a91.0
        for <kvm-riscv@lists.infradead.org>; Fri, 04 Dec 2026 05:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390831; x=1796995631; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wkRYR6FugSi+5osnbdRcgC1a6+e0VqHK4bn37yWnX2s=;
        b=ooSmauxcef4WTTnerf4IC0ERehvGFiADkOVX1SakGC0wbCiQJSKEGysqFl6dhjcxhq
         Z34txpTXxEvINsWTGHIWsxMlWV4LBzPDi8ZcA9i0+t5Ur/7DVF//IiR2AkxPSsIkxX7v
         mPs0pZz/D/zXjy1J1ehZM0rY9X2Wg58U6/n19ObQ17jBM1qkSDQ+xUjzQDr83bAOpMdT
         3/0EHMqX764ad0Kwn5/cLeoNrcaj0ArPnm9R/nL2LObdgjDfJecB17xnGABsPpN6VAHe
         Me2mBnBQ78VX+yw9TcCCvdZldWbO/zfamiFohyNZBXx0cUBX4NFrsyn7CORmvWlTkCHD
         UIkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390831; x=1796995631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkRYR6FugSi+5osnbdRcgC1a6+e0VqHK4bn37yWnX2s=;
        b=U3BQW0hpXkccgfB/V0CnYjp2OHjkj1tRMjO+P9wKGoofwZnon2S3oXl4gMRevNI8I5
         Zshscu9gdFP1PlM5Ke9nmEY/Dopy/Sy7zKStwwqS8szNyoSTNDRrE+3CEOIkncWtjg39
         5SKEm0amcvlerKV153mzZMt64nQhn99kP9+zzTOe2Fs3ijU4iPud9KQoOezT2nBK5OUK
         1Zg3qU2ZphyELCewroJWxduBR39xOj3dKPwcrCevPsGc6yIZd1J8zs65J7i0SjlzvX66
         CXFloMUYGygZ0qJzidwHY9WywPYzOmZk4xAyg8C65ek1N5SYNnRId6VVhYKSm0d5wFFH
         ihaw==
X-Forwarded-Encrypted: i=1; AL+hErHXqGwg9NDIG4zr3DyeUZIhNhUzBixXmGkFggm6Tl06QXwqwyCJR/t/WwW8SmN0po6r+w9LMEIe7jg=@lists.infradead.org
X-Gm-Message-State: AB4q+uGIW7TeF1A74I0W/Rvig1dkZbadSCWoJ7x4KLTvYlPGYRaLGY1K
	6FlnzD6GLSBxcvWjun6uWHayCUhRFr51Az9PBVJJvxXpbaiF9QmlIvih
X-Gm-Gg: AZFdTZcq24f2hCzFi26VmFqhCSsBcPNbNECEclUo1IQXnVnQOQhf6QndYkor45F/ED7
	IWmuxk21xdjJb/LiUQzpjmd4hofQ/D1qtC2HG7tfzzSG/TSFk8JfS0SDVvAQbSbnuTQI8tP4dy0
	S04Wm4rX55/jIx04wchiQvwxqrfsZukKFFOAW8Ra9nuPRFzpyfnIzbyv7O67qeFxAJdZK+EkuzZ
	B+Wfv3ZjZ7irQGsuAPeu965ePSp8ii0PK+jdhXg3IhyxiHbtRU5Xno9FDd6a5e6EyR8Y1sbJRDZ
	fh0HOVGjbyeaMcU9Vy1FAL3KLmUA0E6GtDo5HjKsDCtwbRvpAoEn68AoePXjC9tOvFCU2K+JBLX
	Zs6kaQ2HbN+iJ+bqduTlJ6Ebpq2/KZeFZMsPdEOEHRma61vTqrroXDekpTPw+Muaz7scPbTAgZc
	00G2cSf/oguwqg64rmTVNWA8Ds3w0pAVNB3rYgkMa5HrleZ1h5IQxnXJUFFGZ9C/OEsIgCzVbzX
	9A290obAhvGgGmykT4FqH+tmg026XB/C8u8UJW4n0icG4pdrUGp15Ds1hCXIgSB2fZfGln/+wkp
	jp9o+1SiiRtfcGBd8LZTTsFZwz4NcUIHgg==
X-Received: by 2002:a17:90b:58c5:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b5e05d66ffmr1601313a91.20.1796390831279;
        Fri, 04 Dec 2026 05:27:11 -0800 (PST)
Received: from [127.0.1.1] ([2401:c080:1400:1cd5:5400:7ff:fe1a:9a4c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c407asm1572585b3a.30.2026.12.04.05.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:27:10 -0800 (PST)
From: "Bingyu.Xian" <shanbeeyoo@gmail.com>
To: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>
Cc: Andrew Jones <andrew.jones@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Shuah Khan <shuah@kernel.org>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	"Bingyu . Xian" <shanbeeyoo@gmail.com>,
	kvm-riscv@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] RISC-V: KVM: Expose G-stage page table and mapping stats
Date: Fri,  4 Dec 2026 21:26:49 +0800
Message-Id: <20261204132651.413976-1-shanbeeyoo@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_052726_758213_65D7381A 
X-CRM114-Status: UNSURE (   8.06  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bingyu Xian <shanbeeyoo@gmail.com>

This series exposes per-VM G-stage page table and leaf mapping page counts
through the KVM binary stats interface on RISC-V, together with a KVM
selftest validating the counters across mapping, write-protection, huge
page splitting, and memslot removal.

While commit a92e6041c5e5 ("RISC-V: KVM: Account G-stage page table
memory") accounts G-stage page table allocations globally and per cgroup
via NR_SECONDARY_PAGETABLE (SecPageTables), userspace VMMs still cannot
inspect per-VM G-stage page table consumption or leaf mapping sizes
through KVM_GET_STATS_FD because kvm_vm_stats_desc[] on RISC-V currently
exposes only KVM_GENERIC_VM_STATS().

Patch 1 adds per-VM instantaneous counters (pgtable_pages, pages_4k,
pages_2m, pages_1g on RV64; pgtable_pages, pages_4k, pages_4m on RV32) to
struct kvm_vm_stat and kvm_vm_stats_desc[]. All updates happen under
write_lock(&kvm->mmu_lock) (or during PGD initialization), skip local
G-stages marked with KVM_GSTAGE_FLAGS_LOCAL, and decrement pgtable_pages
synchronously when page tables are unlinked rather than inside RCU free
callbacks. Matching x86's pages_4k/pages_2m/pages_1g naming also prepares
RISC-V for selftests such as dirty_log_page_splitting_test.

Patch 2 adds tools/testing/selftests/kvm/riscv/gstage_stats_test.c, which
verifies root PGD accounting on empty VMs, 4K pre-faulting, repeated
faulting and dirty-log write-protection without counter drift, 2M THP
mapping and eager page splitting (2M -> 512 x 4K, pgtable_pages +1) when
backed by THP and kvm.eager_page_split is enabled, and memslot removal.

Validation:
- Rebased on riscv_kvm_next (ffdc855900a8).
- RV64 full kernel Image + arch/riscv/kvm/kvm.ko (W=1): 0 errors, 0 warnings.
- RV32 rv32_defconfig + CONFIG_KVM=m (W=1 on vm.o/gstage.o/mmu.o): 0 errors,
  0 warnings.
- QEMU 10.0.2 (rv64,h=true,sstc=true) L1 KVM runtime test:
  * kvm_binary_stats_test 2 2: 2/2 pass
  * riscv/gstage_stats_test: 2/2 pass (4k_mapping_and_unmap and
    2m_thp_and_dirty_log_split), 0 kernel warnings.

Thanks,
Bingyu

Bingyu.Xian (2):
  RISC-V: KVM: Expose G-stage page table and mapping stats
  KVM: selftests: riscv: Add G-stage binary stats test

 arch/riscv/include/asm/kvm_host.h             |   8 +
 arch/riscv/kvm/gstage.c                       |  60 ++++++-
 arch/riscv/kvm/mmu.c                          |   2 +
 arch/riscv/kvm/vm.c                           |  10 +-
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/riscv/gstage_stats_test.c   | 158 ++++++++++++++++++
 6 files changed, 234 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/kvm/riscv/gstage_stats_test.c


base-commit: ffdc855900a894034a63a46d699e0326dea3c991
-- 
2.34.1



-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

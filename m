Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2349606A33A
	for <kvm-riscv@archiver.kernel.org>; Thu, 24 Dec 2026 09:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iBw7/Vg4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kav3Y+Bz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Pvc9Dtdn7kKvjynB7izFb3W2QPLkMBFSIzDypBMkk+c=; b=iBw7/Vg4TR/eP/Bn2GiKRgAger
	AFAB412hsQ80RrhUP0M38tuz0Gxn7sjngFkVbnZrz4Jc73rlPLr7vFIvP8yLmyd7K4mpXXizDSDXW
	DwvARuC7sN6rwAl+lJMzni2fY5h6NH1mqp0qRw4zHWppe1XXb4ShI4vo0Esh0pU0x7xv00uZTZ1LX
	l0QpGy9w9djc98hk2h6vblS1kJXT7bvsJb6gA3fbZ1fXWYMUvu/+6ZS+UXOfhY5K23rjiqmscgQYB
	nW/Z090J/AuMwittt26nmRWdpQzwePg4WDcCEtBqADNXU+WF4EM76TJGMXlgUpX529bmIXUORq023
	MQnmLKIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfM5-0000000EoWJ-0ZMV;
	Thu, 24 Dec 2026 09:43:25 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfM2-0000000EoVP-46ZS
	for kvm-riscv@lists.infradead.org;
	Thu, 24 Dec 2026 09:43:24 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f59f770a06so15826175ad.1
        for <kvm-riscv@lists.infradead.org>; Thu, 24 Dec 2026 01:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105402; x=1798710202; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/70RQZMe7MbLFmDYwKb0NTGR37oHSSdJX8xGnSxcVws=;
        b=kav3Y+BzCM1L3PVZDfrZuh+16iRDhxoUoQX0ecgm8MNgOWCrx15nsCz6RuYtstjocQ
         dxQQS50k/LzyIEmKonJ0PLlodvwkDqFtDs97F2X450L9mFIfApcO3/h6Jv4ZHOx0CUFs
         Z1VtHHVeIxKlOj+1EQ0wS0mSY1jvuxDj9sykN3xsqiFCEqzJfxxpyuT9nFcfH8wEsox+
         RwUnaynz2bwI18L7+7JOS6gMGfD2sRE/hXlw2tNkaPTs348k+hABN+ea1A1UXQsavtny
         hKYPaQrhb74QYlUEuAhdrzb6OJF93VPO6pMdfnvaLXh8OXJrM27WyxFtaB0DvKj8DElf
         BVCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105402; x=1798710202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/70RQZMe7MbLFmDYwKb0NTGR37oHSSdJX8xGnSxcVws=;
        b=FrOPgELuFNpS/x+tBJfMCu+O4y2kIQPtqfC//vAC2G06x0jKlPEAAypeMV8jUqRT8L
         0eTXoZ27uZOtPqOcCoE5/GBUDLQYKKO+DKK3cuelb4UFTGR6qfGIFBLt1qc3WyJ9mZKD
         aD35wMoxT5LrUrQSPc7ouFcFSwzSZIx8xoFR+qSPeR0DVOBWP7vMXvNJxvWm3nE9xGT0
         ZbNZfnARlfNzLv5FHd44qir/2mzwrl/Z4hxiulmD0qk3+NykMNioV54vmmFRmi/dfZV8
         vZG4rNnPPxJt9dcrgknq6YKKnpAXI82bwYECDlpwLR6Pey/z+/3U0ym1nP2q4oA8MiaL
         ndtw==
X-Forwarded-Encrypted: i=1; AL+hErEPg4w94HXQ/RyZrwBN7iPUvT+JEp8IH7vfqv8sI5FlsZOqTt43JM26qqJBPR7fitF4RDpHh8aAGm8=@lists.infradead.org
X-Gm-Message-State: AB4q+uEy3vYwt92VCFxm7z5HYTIwIsf0eEB+hWPjhfcjgRnOMQj/2+dx
	EbD6Ke0Io8QL5o9r9h9EU3sFVW+Y60oEBL+RIMIkc1y3mN/equsfIPTX
X-Gm-Gg: AZFdTZduea4vCj38AyFe9a7aJ2I29OUqcNES94IAv7ky22r370gimunj9Ll5uCH3dkt
	EP49iChiY5WHHgbP+/ZmFOQe1WjKLJjGNiNq6Of8K28GtS8fQuf6VswZZViDl02+l2MsQIkHH7v
	89wX6qkz8Hy8O4l7hW2uKIZ3aqaD1LjLwG1p+ITrFaSvNaiydhV6qVOD5QlCnP7A0HguRPvblFT
	Ti7cAjNsgTWFH72H68nWUEfIeXzW/MhG/UMA/cyTfgLB4kwoijrrH2F4C7LsgbncvgpQNP1eRmO
	iAkph455FfkB0+qAVvscIqDx/pfFrFcC0VrSKlSfN47kk+nQwIe4n3RhwWRFUdul5NdyAgYI1W3
	vYRfyIkLdaxyxPxhNySYUpd8O7Mrn5L3wfhCQg1itjinH1GeZSkhwjDjGHfWgL4TBp9bVMwB8lx
	UoXxj+AS1ql1ppfONUG/Fb//Rb2SLTNEs9HYI7VesXnvN59yNhwlzFtbVl6VDkr6Jx+ENhQxexB
	oDrIheyfl5foVuyHW9P/q7JVv9oqlJrzLJh1KxSHabqANeGBQaBlg5mf/umxwYfkcXgsnbZQF4X
	HdtbJ4oirC/qIIEkqOYOQB3TyW9sA3Djhwcg+2MqC606XHI8lvmTAMXaB5j46PW+B2Nh4Gotjsv
	ubgAxEyCqYerYxHsBIMry9Zc2JOY1vQ==
X-Received: by 2002:a17:902:e5cd:b0:2f7:13f7:52b5 with SMTP id d9443c01a7336-2f771d443e7mr70402005ad.5.1798105401966;
        Thu, 24 Dec 2026 01:43:21 -0800 (PST)
Received: from a-virtual-machine.localdomain ([218.194.32.161])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm78859135ad.34.2026.12.24.01.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:43:21 -0800 (PST)
From: "Yuhang.chen" <yhchen312@gmail.com>
To: anup@brainfault.org
Cc: atish.patra@linux.dev,
	palmer@dabbelt.com,
	pjw@kernel.org,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	pbonzini@redhat.com,
	shuah@kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhouquan@iscas.ac.cn,
	"Yuhang.chen" <yhchen312@gmail.com>
Subject: [PATCH v3 0/2] RISC-V: KVM: Add PMU event filter support
Date: Thu, 24 Dec 2026 17:43:09 +0800
Message-Id: <20261224094311.1032167-1-yhchen312@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_014323_024339_7911B9F9 
X-CRM114-Status: UNSURE (   5.71  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds VM-scoped SBI PMU event filtering to RISC-V KVM.  The
filter lets a userspace VMM restrict the SBI PMU events a guest may
configure.

The v3 UAPI stores event_idx and event_data together in each filter entry,
following Anup Patel's review that the v2 event-index-only representation
could not distinguish SBI RAW and RAWv2 events.  RAW and RAWv2 entries
require an event code of zero and compare their valid event_data bits.
Hardware, cache, firmware, and reserved event encodings are validated on
both the ioctl and Guest SBI request paths.

Firmware event handling follows the SBI PMU event table.  Codes 0-21 are
standard events, 22-255 are reserved, and 256-65534 are
implementation-specific.  Code 65535 is the platform event.  Non-platform
firmware event_data must be zero.  Legal implementation-specific and
platform encodings may be stored in the filter.  The current KVM
firmware-counter implementation returns SBI_ERR_NOT_SUPPORTED for Guest
requests it cannot execute, before filter matching.

Changes since v2:
- Store event_idx and event_data together in each filter entry.
- Validate complete SBI event encodings, including RAW/RAWv2 and firmware
  ranges, on both host and Guest paths.
- Add SRCU-protected VM filter replacement and preserve ALLOW/DENY
  semantics.
- Extend the selftest for Instructions, RAW/RAWv2 identity, firmware
  ranges, invalid inputs, and failed filter replacement state preservation.

Testing:
- W=1 CONFIG_KVM=y Image build passed.
- W=1 CONFIG_KVM=m Image/modules, modpost, Module.symvers, and kvm.ko
  passed.
- RISC-V KVM selftest built with the cross compiler and ran statically in
  QEMU 10.1.5 TCG with both built-in and module KVM.
- Instructions, RAW, RAWv2, and Standard Firmware Event ALLOW/DENY tests
  passed.  Firmware boundary and invalid Guest request tests passed.
- RV32 and RV64 UAPI layout static assertions passed.

Tool-use disclosure:

The original v2 implementation included assistance from
YuanSheng:deepseek-v4-pro.

For this v3 revision, Codex was used to assist with kernel implementation
changes and KVM selftest development.  ChatGPT was used for design
discussions, technical review, and test planning.

The submitter is responsible for reviewing the resulting changes, ensuring
their correctness, and taking full responsibility for the submitted patch
series.

Based on 4f069ab1ec243e6b60dc438772905855c60774e8.

Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Yuhang.chen <yhchen312@gmail.com>

-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

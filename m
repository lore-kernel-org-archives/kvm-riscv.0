Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFDB606A333
	for <kvm-riscv@archiver.kernel.org>; Mon,  7 Dec 2026 18:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BcW93e60;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ea8BLFfQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=i/6xJ80poqxkOJS/EaumZ8mhbNzthx/Jq9TPH5WKX4g=; b=BcW93e60bhZ2T1OxMGfSqW52pZ
	VllVfeNxaee4gVm1Zk5ZZ1NQ2M4+APCTraKoTGTqBIMGQdhsvbKRA1MUzQ6loEoECkG6Itirq//Rm
	/VA1laovqO1ZM8T97TgSQUx5M712Cqh/ulERbQbextuYfyn6a+/79RefNQoFaHMz7lKhCpIY6oIzG
	T/eJd16bew300FufdvtS7zu8/e0Hk40f4QBiYp9R6eWBBhwmAKOamkMDNZ6BLYEKYV80lUuvrO1jw
	x1awIJwjNulwPwtTkcFvu7o4wTDF4KHUiqW0SNpOXTdIyAPWwqZPksTna6HhXqFxQYqWWOX1tOber
	fo+tIyMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad1a-00000006oTf-21ta;
	Mon, 07 Dec 2026 18:01:18 +0000
Received: from out-106.mta0.migadu.com ([2001:41d0:1004:224b::6a] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xad1X-00000006oSH-432x
	for kvm-riscv@lists.infradead.org;
	Mon, 07 Dec 2026 18:01:17 +0000
X-Envelope-To: kvm-riscv@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=N2sHq+5HwvrhPQGUrPkGKfNcywaydWtb1fBztZtaZcw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666472; v=1; x=1797271272;
 b=Ea8BLFfQMc2iFI+rx7p33j6jeyS4NBCYbENitCT8GkUaJePLe2xsLAfyZkPU0UD1CwM0I4vo
 aoRDFEZ6lw9dClgaNRzcsvca14AmZro8ODCJuNcsRkXb/O/6jJ3X8nBAYdIgROVfzrtclUKendW
 GwvXMPrnBVibLdO6Qcuyu0nQ=
X-Envelope-To: kvm-riscv@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 43ef96414681dc72;
	Mon, 07 Dec 2026 18:01:12 +0000
X-Mizu-Trace-ID: 43ef96414681dc72
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 00/11] riscv: ACPI boot and BRS-I SBI tests
Date: Mon,  7 Dec 2026 19:00:06 +0100
Message-ID: <20261207180017.421875-1-andrew.jones@linux.dev>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_100116_213759_D96BAF15 
X-CRM114-Status: UNSURE (   8.17  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A v4 for Xiang's v3 series[1]. I noticed we needed acpi_available()
instead of !dt_available() to support handoff DTs. Also, --console=sbi
needed to be restored so it would select DBCN even when a UART is
available. Did a bit of refactoring and other minor changes too.

[1] https://lore.kernel.org/all/20261125014409.79852-1-wangxiang@iscas.ac.cn/

Andrew Jones (3):
  acpi: Provide acpi_available
  riscv: Apply acpi_available
  riscv: Capture IMSIC addresses at boot time

Xiang W (8):
  riscv: Initialize the ACPI RSDP from the EFI system table
  riscv: Add ACPI support for CPU initialization
  riscv: Add ACPI support for timer frequency discovery
  riscv: Add ACPI support for ISA string discovery
  riscv: Fall back to SBI DBCN when no UART is available
  riscv: efi: Allow ACPI boots
  riscv: Initialize ISA extensions for all harts at CPU setup
  riscv: Add BRS SBI requirement tests

 lib/acpi.c                |  18 +++-
 lib/acpi.h                |  70 +++++++++++++-
 lib/riscv/asm/imsic.h     |   8 ++
 lib/riscv/asm/isa.h       |   3 +
 lib/riscv/asm/processor.h |   2 +
 lib/riscv/asm/sbi.h       |   8 +-
 lib/riscv/imsic.c         |  87 +++++++++++++++++
 lib/riscv/io.c            |  58 +++++++-----
 lib/riscv/isa.c           | 122 +++++++++++++++++++-----
 lib/riscv/processor.c     |   1 -
 lib/riscv/setup.c         |  76 ++++++++++++++-
 lib/riscv/timer.c         |  35 ++++---
 riscv/Makefile            |   2 +
 riscv/efi/run             |   5 -
 riscv/riscv-brs.c         | 192 ++++++++++++++++++++++++++++++++++++++
 riscv/unittests.cfg       |   4 +
 16 files changed, 616 insertions(+), 75 deletions(-)
 create mode 100644 lib/riscv/asm/imsic.h
 create mode 100644 lib/riscv/imsic.c
 create mode 100644 riscv/riscv-brs.c

-- 
2.56.1


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

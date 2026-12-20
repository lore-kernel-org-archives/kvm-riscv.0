Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD76606A31A
	for <kvm-riscv@archiver.kernel.org>; Sun, 20 Dec 2026 06:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VLIHs8dj;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JnFKujD5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5JERCjZg8kt0W+a8JzZpHV9UmkR0kfpy592bb4YXpAQ=; b=VLIHs8djtFmI5haYrDst9QhjaL
	IyQtQ4xRbsPJXWQXr7fFwgOF7tqgN8HXpVbosS2zop0jsMKbhwPvQHdNeqo4WPmqOO2ebV6KmAYOA
	4u7xwzQXvVGq/TeZjo4dVN1T5aLjOn641HREIyXvmllyUocXnrNBR9VBBfIb6fIZdMVMMFtCWFkaS
	32wMuyrQpaHMLlLFdCFuqp7mSlkljbg613tnlSls1e/VLfyC6mONBJ0q42vo4KHBPLuR/MjiyB1N9
	0OT120xgvyrI3yLnOGkHA7WzOFykAGw1MV7+Rr77MkWZMS9kHLihbTKmJUG7js4pevCfjWoN+7Sjw
	kT+sp/tQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfA8i-00000005k3O-2Atq;
	Sun, 20 Dec 2026 06:11:24 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfA8d-00000005k2w-0yeh;
	Sun, 20 Dec 2026 06:11:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=6h
	tWhxGy0BxAL/vjUnKuFFbmALSWkKbZiQveZ1rnl6k=; b=JnFKujD5Oc1aueMhjY
	qTGfv9OYKMdTmlt/uPXFTELXO1AN9K2Ixjt+Udlm3Hxh1en9B4ANr7b3v+ZRF76S
	tyMDvoSxwEVA2gIeEFKPBII88jsWxCU26gXOH+VwDnwBPax1wnp/6LZuq2T9sP+a
	UDM6SbZs5h4+a6FD2Pd/V450A=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3n6M8cSdrD6UEQA--.61898S2;
	Sun, 20 Dec 2026 14:10:05 +0800 (CST)
From: Jinyu Tang <tjytimi@163.com>
To: Tan Chi <tanchi25@mails.ucas.ac.cn>
Cc: anup@brainfault.org,
	atish.patra@linux.dev,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	andrew.jones@linux.dev,
	radim.krcmar@oss.qualcomm.com,
	nutty.liu@hotmail.com,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	Jinyu Tang <tjytimi@163.com>
Subject: Re: [PATCH v2] RISC-V: KVM: Fix CSR restore after vCPU migration
Date: Sun, 20 Dec 2026 14:09:58 +0800
Message-ID: <20261220060958.19290-1-tjytimi@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208052752.615644-1-tanchi25@mails.ucas.ac.cn>
References: <20261208052752.615644-1-tanchi25@mails.ucas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3n6M8cSdrD6UEQA--.61898S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJrykKw1DAw18JF4xKryDWrg_yoW8GF4xpa
	yfZFs09F4kX3yfZFs7u3W7XF1agr4fXF43Jry8tF18XFs8CryvkFs5KF1UZFyfJwsYyFWF
	vFyqg34SgayDXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUWv38UUUUU=
X-CM-SenderInfo: xwm13xlpl6il2tof0z/xtbC8h0QiGsncT1fXwAA33
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_221120_152209_DB0265D4 
X-CRM114-Status: GOOD (  12.71  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 01:27:52PM +0800, Tan Chi wrote:
> The CSR restore fast path uses last_exit_cpu, which tracks the
> last guest exit rather than the last CSR restore.
>
> Consider the following sequence:
>
> 1. A VCPU exits the guest on CPU0.
> 2. Userspace modifies a CSR via KVM_SET_ONE_REG.
> 3. The VCPU is loaded on CPU1, restoring CSRs and clearing
>    csr_dirty, but returns before guest entry due to a pending signal.
> 4. The VCPU is reloaded on CPU0 with no other VCPU loaded on CPU0
>    in between.
>
> Since last_exit_cpu still points to CPU0 and csr_dirty is clear,
> CSR restoration is incorrectly skipped. The stale CSR values
> are then saved back to the VCPU context, losing the userspace
> update.
>
> Track the last CSR restore CPU separately using last_csr_cpu
> and invalidate it on VCPU reset. Mark CSRs dirty when initializing
> the VCPU configuration, since KVM_PRE_FAULT_MEMORY may load
> the VCPU before its first KVM_RUN.
>
> Tested on QEMU TCG with two harts. Without this fix, both the
> guest and KVM_GET_ONE_REG observe the stale VSSCRATCH value
> (0x100) instead of the value set by userspace (0x200).
> With this fix, both observe the expected value (0x200).
>
> Fixes: 1323a5cfe52c ("KVM: riscv: Skip CSR restore if VCPU is reloaded on the same core")
> Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>

Reviewed-by: Jinyu Tang <tjytimi@163.com>

Thanks,
Jinyu


-- 
kvm-riscv mailing list
kvm-riscv@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/kvm-riscv

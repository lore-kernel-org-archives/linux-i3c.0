Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AFB606A322
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 22:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IJSuK/vn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tqCDb2JB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7tTH6JgMIAZeA7CuFJhRUiSjzjHMRbCSrLkQQYVQr/g=; b=IJSuK/vnBdq3ph9QnVRaq/rSFk
	Bayt23FqajClljDFUE6iWLbiZiuUJEYVYImwMTG1QjnFyiK1J74GeOLIEVOV0XRC2SkDpJH/nYNAc
	jxTzJIdc16cvYmqv3fGZ6wEefLIabB8eR+n11jW2IZSsUwgHeGBqIcdvKooowmAxeGHTAs9iD559b
	rkL33DM7vFwgyBmXGRqKNwv2vau9PMm39NyPFB763WqfHm+rKm/hnggt61SPu0atiT7pp9T0ZGEEB
	y30AJL4msNKWr1Tsz5gfFFG0XXS2MSIySSV+szQnXw8K2gWhONkkDeaGC0+XXeWAySTZeolCxFtCJ
	bWG9sH0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsWC-0000000CuaC-1Dfb;
	Wed, 02 Dec 2026 22:09:40 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsW9-0000000CuZt-06vL
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 22:09:38 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 7FD611A18D2;
	Wed,  2 Dec 2026 22:09:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4E9F06075F;
	Wed,  2 Dec 2026 22:09:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A076511EA1D19;
	Wed, 02 Dec 2026 23:09:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796249370; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=M/uCkSTQQJE4Lsn/54JwwPdlJFlGzPVhCrtiST8ILRk=;
	b=tqCDb2JByTPeVydELaKMCTQ+XYxdb5+8vAOnopZUGd5uJbFZH8pbAC1U/i6KwjaJGjTbWn
	efchV6VWVcXxwnsVfGamsH3UZMc9B5XEOocC4EHvG3EoE/Rt0T78wEplezdmNEtcfH3SBE
	dlGxiEFXpRi2Vn1ZyKofQoeNyp11zMA/r9CjWcSQ5iya4GfPX0JJJek0wcMt0myO6i7G3L
	OPIfZ36yJc2bN30jAv+YmfBdR7fVuJDHzfEELjYRwcrvnoJe91tEh565/xMepp1HpapjJ9
	MufU7My8TMpi/sbBTTYBuhsIP61ZVue34rrkgY7PF26LoUpg0hlHB9mwXNC9QA==
Date: Wed, 2 Dec 2026 23:09:28 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Frank.Li@nxp.com, billy_tsai@aspeedtech.com,
	linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i3c: mipi-i3c-hci-pci: Skip Intel bus instance whose SCL
 is not muxed
Message-ID: <179624936049.689635.10182677577537654860.b4-ty@b4>
References: <20261127072355.26331-1-adrian.hunter@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127072355.26331-1-adrian.hunter@intel.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_140937_201359_AE29FC1B 
X-CRM114-Status: UNSURE (   8.85  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 09:23:55 +0200, Adrian Hunter wrote:
> Intel LPSS I3C PCI functions may expose a second bus instance even when
> it is not pinned out on the platform.  When the instance's SCL pad is not
> muxed to the controller, the mipi-i3c-hci driver still creates a device
> for it and probe eventually fails:
> 
>   i3c intel-lpss-i3c.1: i3c_hci_process_xfer: timeout error
>   mipi-i3c-hci intel-lpss-i3c.1: probe with driver mipi-i3c-hci failed with error -110
> 
> [...]

Applied, thanks!

[1/1] i3c: mipi-i3c-hci-pci: Skip Intel bus instance whose SCL is not muxed
      https://git.kernel.org/i3c/c/72e48f3a2dbd

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

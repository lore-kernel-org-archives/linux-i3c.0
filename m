Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69367606A31F
	for <linux-i3c@archiver.kernel.org>; Sat, 26 Dec 2026 16:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gpI3cy5w;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pN5aKMj3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UCCH1a3b9Mc1GUYYr4Zv4nM38ZgYzwpSvvLXrU9Vwy8=; b=gpI3cy5w4nLN7mepdTtuwe37dh
	/S0DYouaNg8dOjDU0f+Z+BzOlzvH5JcZimYqwXjbFWfm/3R9Bg0GWX4D8GI2+i3lcX5bfifVluIKf
	TEsypp8Wdkc5yiFVIVUP/NPP1VUAXUf+JTcDR9qvYJ13KpnIwaE/gIesaf/lFk+2+iIp7R5VIvEpt
	SvMb897Ndo76+r95ANlQiJfyqnmxuyihhAqyrRLkGmg0TOwONgdhaCx67XIm+jx87AFdOh7grTzHH
	Gvx4rqOKS3vbngCaI0q20XrNLFYuxzW6dZeKglWdIdyLP7VTwYP0yboTI43GtolL0XYuj8A0MPSVZ
	1SnvpM8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUez-0000000HaTO-0Ytp;
	Sat, 26 Dec 2026 16:30:21 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUew-0000000HaSg-0hBo
	for linux-i3c@lists.infradead.org;
	Sat, 26 Dec 2026 16:30:20 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 7B004C07289;
	Sat, 26 Dec 2026 16:30:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1C26D608A6;
	Sat, 26 Dec 2026 16:30:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 22C6311550051;
	Sat, 26 Dec 2026 17:30:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798302604; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=rqneCGsfZnv83kMNeoFdaALIt0EKLNlvPKqudpE0R9M=;
	b=pN5aKMj3FP3lvQXwewIsqQh9g55mhLEciqJe08hGunKVvnfv/RBW8oZBFVR70yQM16N5rP
	IXZIo+0qsmWunvkdPwx49XNgXnXlzVLtR2/N42czXItMklSkgxuB6DngtQFhTe3ChJ1b6T
	BuzrU747lYBUXClRYQgy2JNR58YnnvNvJcg+uEXMnxhrh8hdLn0S8cX0qqfQ2PJrytznj5
	7UURakctYVGpq175MGkuBUSBnn7epYAoiW0/blkLnJodMnq1Y432PbIQqN6tKyFC2jvfmG
	FUmmV2dqtsqHUYoNjgVo/K5H5oq5pt2mA6Ypn10COHfhSbGtN2uO7O8PGqAD0g==
Date: Sat, 26 Dec 2026 17:30:00 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Jimmy Chen <chunchichen@linux.microsoft.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org, Jeremy Kerr <jk@codeconstruct.com.au>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Shubham Patil <shubhamsanjay.patil@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>,
	Thara Gopinath <tgopinath@linux.microsoft.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] i3c: dw: Do not complete a transfer on an IBI-only
 interrupt
Message-ID: <202612261630003f449448@mail.local>
References: <20261218054744.358196-1-chunchichen@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261218054744.358196-1-chunchichen@linux.microsoft.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_083018_383350_2E96F4CD 
X-CRM114-Status: GOOD (  22.98  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,


On 18/12/2026 13:47:44+0800, Jimmy Chen wrote:
> dw_i3c_master_irq_handler() calls dw_i3c_master_end_xfer_locked() for
> every interrupt that is enabled in INTR_STATUS_EN. Before IBI support
> was added only RESP_READY and TRANSFER_ERR were enabled, so every call
> was backed by a response. Since then INTR_IBI_THLD_STAT is enabled as
> well, and an IBI that arrives while a transfer is in flight also reaches
> dw_i3c_master_end_xfer_locked(), with no response queued yet.
> 
> dw_i3c_master_end_xfer_locked() does not check that a response is
> present. It completes the current transfer with success and starts the
> next queued one. The response of the first transfer then arrives while
> the second one is current (every transfer uses a single command, so both
> use TID 0) and is consumed as the second transfer's response. The second
> transfer completes with no data, and its real response and RX data are
> left in the FIFOs with no current transfer, which keeps RESP_READY
> asserted.
> 
> This was observed on a downstream 6.6 based kernel as a write
> immediately followed by an IBI and a 65 byte read: the read returned
> zero bytes, and the controller then raised RESP_READY at a rate of
> roughly 230k interrupts per second until the CPU reported a soft lockup.
> 
> Only call dw_i3c_master_end_xfer_locked() for the interrupts that report
> a transfer result, RESP_READY and TRANSFER_ERR. IBI handling is
> unchanged.
> 
> Fixes: e389b1d72a62 ("i3c: dw: Add support for in-band interrupts")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jimmy Chen <chunchichen@linux.microsoft.com>
> ---
>  drivers/i3c/master/dw-i3c-master.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
> index 34aa8f8e1..566090ac6 100644
> --- a/drivers/i3c/master/dw-i3c-master.c
> +++ b/drivers/i3c/master/dw-i3c-master.c
> @@ -1527,7 +1527,9 @@ static irqreturn_t dw_i3c_master_irq_handler(int irq, void *dev_id)
>  	}
>  
>  	spin_lock(&master->xferqueue.lock);
> -	dw_i3c_master_end_xfer_locked(master, status);
> +	/* An IBI interrupt alone is not a command completion. */
> +	if (status & INTR_MASTER_MASK)
> +		dw_i3c_master_end_xfer_locked(master, status);
>  	if (status & INTR_TRANSFER_ERR_STAT)
>  		writel(INTR_TRANSFER_ERR_STAT, master->regs + INTR_STATUS);
>  	spin_unlock(&master->xferqueue.lock);

This doesn't apply cleanly on my tree, please rebase.

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

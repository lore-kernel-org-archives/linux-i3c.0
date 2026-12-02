Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F8D606A322
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 22:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1g/IomQm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yxxV4AAr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BoUbpwBt+SrJ010rhUfL2QR3dkAWCckmzoUAbbfte40=; b=1g/IomQmkTYH0/a9B5bmQZn3OE
	IH7Rj1QzvamcCAarQXgsaFEFvEtLIdM7NnvwYI7iSfGgYeQXip6PyjlhocxoR465xpdvdF1S/gDRb
	WbfXxlWkRTY3dq62bVWBrwcK7j+HijqVgmf/9nF4Jt9vYBt7jSGy9wfCPjivwdIQT41YfuQxWOHah
	UrzSUW56SI6GTiObDMeg74AYww17yfE4OPhuK5jynvMmBE0mClGRj2Fdh1knU+XryobPC3m9d33eh
	Xsv3QnaBwEWX3tatpMS5zVEwcFxrqi18KgRGRVN8CZsQK+QW/sPADmL8Bi2wcGnJqTePzRDVwB9VI
	EV9EYwww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsTG-0000000CuH7-3fHH;
	Wed, 02 Dec 2026 22:06:38 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsTD-0000000CuFy-290y
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 22:06:38 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B6FCC1A18F6;
	Wed,  2 Dec 2026 22:06:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8AE956075F;
	Wed,  2 Dec 2026 22:06:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5094411EA1DFD;
	Wed, 02 Dec 2026 23:06:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796249193; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=Q5oL9ycLk7sa7tt1JjAkVn6QMvPkDUnE7l/8otVHzow=;
	b=yxxV4AArGnVsQfBACQoOJ3LPMmFQoSAZsa2GmhomdcAUrnPexqZhioEvedfCXGJrrKhpwk
	jBafOfmbRADonw+4SHN4ar0n9Y+OImkQqVseZaNjJVFTTo/39gW9Dt1w3UQ/Kbqxf4sCBP
	NQqZIW9RuBPRx1A/7tIXX7uhhsB2TVFp8quMcoONAn728UevFQywxPfVrmOyvHqj5ot1mb
	VVxz78QnJyqWknMZIe6/fstUCX4PJ03c+VcZASN0s2fc2SbHmOYVw2VRDbD2LXjbhEEzYW
	/5FmxXFHhG859btRy8iU+4wAogqhw0ws5UevQ3QZBVd6Nedc+QV97NX1Tzh7/w==
Date: Wed, 2 Dec 2026 23:06:31 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, Jeremy Kerr <jk@codeconstruct.com.au>,
	linux-i3c@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] i3c: dw: check the response TID against the
 command count
Message-ID: <179624918060.688448.11470270430537557357.b4-ty@b4>
References: <20261124081839.3890375-1-maoyixie.tju@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261124081839.3890375-1-maoyixie.tju@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_140636_763414_91C71941 
X-CRM114-Status: GOOD (  10.66  )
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

On Tue, 24 Nov 2026 16:18:38 +0800, Maoyi Xie wrote:
> dw_i3c_master_end_xfer_locked() uses the 4-bit TID of each response as
> an index into xfer->cmds[] without a check. For a TID at or above
> xfer->ncmds, the stores to cmd->rx_len and cmd->error write past the
> array. If that response has data and no error, the driver copies the
> FIFO data to a cmd->rx_buf pointer that it reads from past the array.
> The error scan runs to nresp, the number of responses that the
> controller reports. It reads past the array when nresp is above ncmds.
> 
> [...]

Applied, thanks!

[1/2] i3c: dw: check the response TID against the command count
      https://git.kernel.org/i3c/c/c117307d6000
[2/2] i3c: dw: check the response data length against the receive buffer
      https://git.kernel.org/i3c/c/054cf01295ea

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

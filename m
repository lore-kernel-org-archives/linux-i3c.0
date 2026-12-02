Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DCF606A322
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 22:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xlP0sX39;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VAdbpB85
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ewtohe+zuBr4bJIn3fPq/0J41YPcikl5LEsm396Ke2g=; b=xlP0sX3930C1UFaYmzX7pqJGHS
	0KBgW86Fx9CXF+T8RDRVNxhaDr5xV48cUdCSVKNHkAVMbhZA12fDSmxno9L+T31ZpEYj8iUSxcqCR
	jZZT5Ue5qyfLV3B01rRp26HXILQ61ztR/a6uUFHs9eStDxto18xrjWw146MIckmHOQVleaV/0NRQI
	ow92SQoOjFskVWbTYT76fufsIu/E0p3477mxYIccXFq0HcJSoxlVhq0XDwoeU2T0ckkc3IrRgQ0Yo
	GX5qBN/CkLwFrDRkbmoDYMX1Mxdl06rmeg0srQYCTwn805CjOV4l2XwFwM4AHOoDM6EglSafpPZ6Z
	EcodJrMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsSA-0000000Cu7R-0pN4;
	Wed, 02 Dec 2026 22:05:30 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsS6-0000000Cu76-15cU
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 22:05:30 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 884911A18F6;
	Wed,  2 Dec 2026 22:05:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 475F06075F;
	Wed,  2 Dec 2026 22:05:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5A3D211EA1DF4;
	Wed, 02 Dec 2026 23:05:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796249119; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=7LjW2eNkJoGtO0loXeSE7x9hTDj60pirc4CXESs/ZUw=;
	b=VAdbpB85Ppl5vXUpd44YAcMO3gi+0wfdASpCm3xY7/DSLyOMkmRdFZDphOu0r8qVFufw1n
	FrMGCxCVCCKDQHArt4FWQR7y97qnHzrKO4KHQIB9VQ0o2X1Nd9IWYL8tQiKVnffD+vVzzh
	QyuehaqrL2wDwPwrAz2rBch784ey8L0CFmPUaVVU357GDVMmkXZ59nvPGbDxibHR7x4OHV
	knYTaQFbZTxvLFVI9KpDzVAvgPred7qQ8S5l6hbBNHQUAFru857QE8cTPF9tLTvjDZ7Sfp
	2SjujDgRfPqgmlRLhhTzko7vQLNsBDqC//HsQwY+o8hOy37ayxxEgVrPnqUxsA==
Date: Wed, 2 Dec 2026 23:05:17 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>,
	Shubham Patil <shubhamsanjay.patil@amd.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>,
	linux-i3c@lists.infradead.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, meaganlloyd@linux.microsoft.com,
	git@amd.com
Subject: Re: [PATCH v3 0/3] i3c: account for controller transfer limits
Message-ID: <179624910432.687852.5466388686639944728.b4-ty@b4>
References: <20261124060651.1987454-1-shubhamsanjay.patil@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261124060651.1987454-1-shubhamsanjay.patil@amd.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_140528_835262_A7DE23B7 
X-CRM114-Status: UNSURE (   8.61  )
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

On Tue, 24 Nov 2026 11:36:48 +0530, Shubham Patil wrote:
> Targets advertise MRL and MWL, but these values do not account for smaller controller transmit and receive buffers. This can cause client drivers such as mctp-i3c to request transfers that the controller must reject.
> 
> Add controller transfer limits to the I3C core, publish the independent DesignWare transmit and receive buffer depths, and make mctp-i3c use the effective target/controller limits.
> 
>  Changes in v3:
>   - Rename controller limit fields to max_tx_bytes/max_rx_bytes.
>   - Use FIELD_GET() and a u32 variable for the RX capability register.
>   - Use sizeof(u32) to convert FIFO depths to bytes.
>   - Add the DesignWare databook reference for RX_BUF_SIZE.
>   - Shorten patch 1's commit message and update patch 3's subject prefix.
> 
> [...]

Applied, thanks!

[1/3] i3c: Add helpers to get the maximum transfer size for a device
      https://git.kernel.org/i3c/c/5d498156ba9d
[2/3] i3c: dw: Track the transmit and receive buffer depths separately
      https://git.kernel.org/i3c/c/7580c0588b4c
[3/3] net: mctp i3c: clamp transfer lengths to the controller limits
      https://git.kernel.org/i3c/c/12b01f08bfc4

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0904606A322
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 21:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XgZqvNDk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JgC8PD+w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dAesGb6diVUdBdKRy34zcEn/9qEMTKGvSF6pEFg3T4g=; b=XgZqvNDkaCOBPaToTIWaP5iXmp
	TTTCLCQ748xu4W24EPeJazd/PvGAe/MSEKFA9z7cStWPXMf1auRwuA1B+KEXtE+xbDQ1ceIEFEqi0
	X+dbNbtd8hx4EGpDt1/34HzBVgLeqCv53MvWB4E9BNYCjtC26NP25aqLDswkOZtkYZrX1jrIARWWX
	9msSNeN/ZtTEkC04ZXW8wL+qXHr/XnTTtcn+KjQU6FK+VDVHXmHfOU3vwcO6qVRMMUrvfax7R8lfr
	dN/tsFH699lTFHXoC3ARkLwYNCGd4Irz3/RoX+U9xdNsII2NFYF3RfZ+JRIRYA8Y+P6sYKojq54/L
	bKq2zMsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYs4k-0000000CrK3-2ahS;
	Wed, 02 Dec 2026 21:41:18 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYs4h-0000000CrJ2-1an8
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 21:41:16 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C94FA1A18F5;
	Wed,  2 Dec 2026 21:41:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9EE816075F;
	Wed,  2 Dec 2026 21:41:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8F01C11EA1DDE;
	Wed, 02 Dec 2026 22:41:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796247670; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=PUOjYSFD9aTM0jmZSohD1X7AXd23mYcoe3jVO7j1h6U=;
	b=JgC8PD+wwNwDxq1FNXcB92bXCxWfpwQ7as/E44lX00iSPx9y9Z9o+L98OarKYkXWe4uYRI
	TB3dRFf60+41pGLPoZdgbz8ACd6Y9f2EMG9n2m8zdVYzrUCyXZ5C0ulLnCSsMi/QuxV2LT
	/J36T/ceihD/pChtZeLUmK0IuhMyAfu7z9on/2OLjwaS4nxxfVyemGFmpN0chCogtpQbQL
	5Gd7BQOafQamMyDwYBaSMu/H3qDaYF6Y83JO9zF0e3ZIXThY0+MVyEHpOFwgZrcj/P811e
	XFdrm0pMfAUvN+TC1vBDLlWLF1PhHLnHkLYco13vgGj9IuoBFJQ+/cZdp+Qv3w==
Date: Wed, 2 Dec 2026 22:41:07 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Boris Brezillon <boris.brezillon@collabora.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i3c: master: Fix i2c_dev_get_master_data() reference in
 kernel-doc
Message-ID: <179624765939.680200.1556511434737519282.b4-ty@b4>
References: <20260912101446.86506-1-kmehltretter@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20260912101446.86506-1-kmehltretter@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_134115_583373_769AE303 
X-CRM114-Status: UNSURE (   6.54  )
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

On Sat, 12 Sep 2026 12:14:46 +0200, Karl Mehltretter wrote:
> The i2c_dev_set_master_data() comment names the corresponding getter as
> i2c_device_get_master_data(). The getter is i2c_dev_get_master_data().
> Correct the reference.

Applied, thanks!

[1/1] i3c: master: Fix i2c_dev_get_master_data() reference in kernel-doc
      https://git.kernel.org/i3c/c/ff03fa21205d

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B83A606A32C
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 21:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VIOJXWWg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pQnoaVqV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mRuBW9JvMKGsX4nLPd5dt+2LSahe0F5PaIw6owTEyu8=; b=VIOJXWWgxx/JXrOuPcP24WPW/2
	xAgO9MbiZ8jySe/6i27eI5RJZvg1gt/5xWFi04ckvf49ZcYiW6+wWfegz5ComzcgP+QjPOl7mtMkL
	u5XBr2BKNfrNdXXB/g3zuB4eErd4FKUKIVvLpQmv0C7nB4eqjw7KuoADQvSzvgGdgr/CT5LjS4UC7
	mvVepvfV7QapsvkPme4yohsDbu0CCtvibZBUwtgo44RmPw2Sgrq7gkhxY8ypIV+TR3jAbzZkkYY6z
	WDhNz4vLOc1kc5tCGadgmWh/W/D+w7o4EevHzJ2lq22FVGKAfeuOJ7L6PXWB1VZfnN1EQNYjcZc2P
	tzlf2l9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsIB-0000000Cso8-1E6P;
	Wed, 02 Dec 2026 21:55:11 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsI8-0000000Csnh-3dGR
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 21:55:10 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BFB844E41850;
	Wed,  2 Dec 2026 21:55:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 772E46075F;
	Wed,  2 Dec 2026 21:55:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7148811EA1DE3;
	Wed, 02 Dec 2026 22:54:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796248500; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=dcHWWyZSz8gMughP/JCOXdXHRKrfooYqLBI1otQlT/M=;
	b=pQnoaVqVY9nGEJMjzJVdT6s71ID1G+ljGHtfhDHtWkJ0kBlJ1QW0Xugc+FFxQABCW9FKom
	ZVVDsbdP+hvbnKa51FdcOKGwHKdlvKwEUdtx/gNcrNyfZkcudRCdbmcK6hMsDygv1lVXuB
	AvmdF0cclzcVlXS0a97IKMgpx7wv+TJ6gOIK7ZvW9avVcscjDvq5zfuvLt2OpgrHVZMOBa
	CeiWRo8EDvX+nSjl8WRMFFxPiKVFGLawDCimM2WAuQ+LN7LcSWOQuitXarqLSneWjN98a3
	J1cH4bo81gbTAJPxcL/JyxE+2Jdh5Q6sguniyCu76QaZ8emOsVOByCSCL2hs9Q==
Date: Wed, 2 Dec 2026 22:54:58 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Zhang Yuwei <zhangyuwei20@huawei.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, chenjun102@huawei.com
Subject: Re: [PATCH] i3c: master: Skip IDR cleanup if bus ID allocation fails
Message-ID: <179624848856.684307.1781580049177782645.b4-ty@b4>
References: <20261116035317.132490-1-zhangyuwei20@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261116035317.132490-1-zhangyuwei20@huawei.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_135509_048197_5CF7C827 
X-CRM114-Status: UNSURE (   8.35  )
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

On Mon, 16 Nov 2026 11:53:17 +0800, Zhang Yuwei wrote:
> Since commit 9d4f219807d5 ("i3c: fix refcount inconsistency in
> i3c_master_register"), an i3c_bus_init() failure is handled by dropping
> the initialized device reference. This invokes i3c_masterdev_release(),
> which unconditionally calls i3c_bus_cleanup().
> 
> However, i3c_bus_init() only assigns the bus ID after idr_alloc()
> succeeds. If the allocation fails, a zero-initialized controller retains
> a bus ID of zero, and i3c_bus_cleanup() removes ID zero from the IDR.
> If another bus owns that ID, its mapping is incorrectly removed, allowing
> the ID to be reused while that bus is still registered.
> 
> [...]

Applied, thanks!

[1/1] i3c: master: Skip IDR cleanup if bus ID allocation fails
      https://git.kernel.org/i3c/c/9ef8ebc89cb0

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

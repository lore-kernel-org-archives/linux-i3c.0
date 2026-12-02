Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A04F606A322
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 22:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UpuJYh8L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=s49j1Ad5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qdbZrQq613pd2BZth7ioWKYq9WMiUNucX7YCB3z/+Zg=; b=UpuJYh8LxO1rn+yPf7MID3tfUI
	7yn1vkWtDrfCD+kOEtTzsynvex87hP8G0h537dtMeeCd17EjNfWDdnTK4sSIhj/6Oi+4a1kAfgdGc
	5g50MwqEpOOJA3fzq+D9uqL6bjQShnU4+gMjfpK/gvdys/OL0A6RgQDDnXSDSF3sim0XMRJNp75X6
	RoNqxfg2jfhPtZaDZHSYlKW42KsbQfMGSNlX3Vs4uivmBVHFZdHd7mSZ/y4NpjwLJ9BjT2Q++Hhb+
	nwA8vbcncePeyT878dwsnjC/qgdeu7PcV1Fm5k3yrCAxkC0UM2XwyrQtQxD4GKz+vrBboFxrF5qCD
	+9gxTy4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsd5-0000000Cuxc-3PZs;
	Wed, 02 Dec 2026 22:16:47 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsd1-0000000Cux8-299B
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 22:16:44 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id AD7CC4E41850;
	Wed,  2 Dec 2026 22:16:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7C8AE6075F;
	Wed,  2 Dec 2026 22:16:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0C3A611EA1E05;
	Wed, 02 Dec 2026 23:16:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796249801; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=fIDnQi/O5IWynoNV2OAVd+S5KNhogIQpXVWSkHDZTKc=;
	b=s49j1Ad5VzW85HFxjsHys2hBst3cmVL3X6LR/ZTHU78JhytTu1Z1/TsitO8be/yROqSYhw
	e9YeQVBjWBvFJ5rmh5+vU5AXR+o8DDIwFAARl0B7slzsvwdSx95+NQ8LzPJPrf9DiymJpZ
	EguJTRWD+IXI4ZUhzMYzyH8Kz31yeqxwtvWP8mmJFdp1fsyKdek0D+n6MjgUBwRTkuLyPo
	VLnDriXN7+VbNjw4Cr1RUWH9JW3Y+RJGYTe4h1eL5TulmJeXizmq9Y4hnbUfPLv8Otzsgf
	W8aV3gcH8lzQfpQmOB8fU3tOXG/R1vHeetRKFe7mg4pCcEgUTahwRx4n6J2+pw==
Date: Wed, 2 Dec 2026 23:16:39 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Peter Yin <peteryin.openbmc@gmail.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] i3c: master: mark OF bus child nodes OF_POPULATED to
 avoid legacy I2C rescan
Message-ID: <179624979372.692182.9948185706712579871.b4-ty@b4>
References: <20261202-i3c-master-of-populated-v3-1-68d504643bdf@aspeedtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261202-i3c-master-of-populated-v3-1-68d504643bdf@aspeedtech.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_141643_697269_7DD5C173 
X-CRM114-Status: UNSURE (   6.28  )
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

On Wed, 02 Dec 2026 16:23:53 +0800, Billy Tsai wrote:
> Commit f26ecaa0f0ab ("i3c: master: dw-i3c: Fix missing of_node for
> virtual I2C adapter") made the DesignWare I3C master's virtual legacy
> I2C adapter reuse the I3C bus platform device's of_node, so consumers
> can resolve the adapter by phandle. i2c_register_adapter() reacts to
> any adapter with a non-NULL of_node by unconditionally calling
> of_i2c_register_devices(), which walks every child of that node and
> requires a "compatible" property to build a modalias.
> 
> [...]

Applied, thanks!

[1/1] i3c: master: mark OF bus child nodes OF_POPULATED to avoid legacy I2C rescan
      https://git.kernel.org/i3c/c/7e0cef0dcbe0

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

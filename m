Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33931606A683
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 21:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UN0rKLBe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Rp1ZWKVk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PzNaeSRuV5iBri89W5Bu8vSBYYjp8A2xwNg87bMeNHg=; b=UN0rKLBeWp+ZKHbdK9D+YVrkF8
	QSiQimIxPDJMeGnI82kp7pSw49TRuF1kdWYkOtUc21gUFU60TJTJmFgZ2y0x4FHhfTVf8kh62K2dy
	VNAcYxX8SjLCwHhG5bILcn7Tze0TQPjW/vslA7yhul5i7RGmszJBWeIJmbB1uLdnLN8t0Clf1MVCm
	sqaEpAIHfnBAbh2SbTfyVlKJMSuBKiyc0WPiXWgoWCex5kqfqmZ8TfplM3lyhwBBu95nKzd1U/avk
	af9m9vQa7+Slf4K950p+DurFN1TPskPPK0EkUgumpymYTfoC3l9L2iyRbaqk/JN6bUKmGJvqpEznB
	RLssBcVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsFq-0000000CsaD-3vd1;
	Wed, 02 Dec 2026 21:52:46 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsFn-0000000CsZa-3krn
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 21:52:46 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 20BBA1A18F6;
	Wed,  2 Dec 2026 21:52:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E315D6075F;
	Wed,  2 Dec 2026 21:52:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 57D6F11EA1DEC;
	Wed, 02 Dec 2026 22:52:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796248357; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=UOU7rbUgl7lUeSjU81RbRtTVhputHUsMpGk2ow9DIeQ=;
	b=Rp1ZWKVkMevl2bSx/Z3W4SSdV0TKO5CfEp8PQkW0AgbSZoihRA12mw+tpGvVKcOmJJMal9
	gxsPyeJVrELLIohYb7B6GVOtJFsf7H2XqluMJuca7SlLCFZ+CgE1nF+SqvYQEavg5RviJ8
	j8iSVt7ARdFNoC/NvDc9z2xIGB0qIV1J7ok10pH6h6tbEX4h6Vy2x9xR3g0roVEqwIh1bl
	qWfRpuUIJEHE8CJ0a676WeIqpkeEZApgDL5N8Wjo0qgIDm+ULE0S7GpT3VaV/7A4uiOnZk
	5dCgHy2lZeLOr9mF/H6L5rfrg4B17vudRFhALMg+Xj5zq0hYRW3YzL8aFwNmMQ==
Date: Wed, 2 Dec 2026 22:52:35 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Miquel Raynal <miquel.raynal@bootlin.com>,
	Joshua Crofts <crofts@kernel.org>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev
Subject: Re: [PATCH 0/2] i3c: remove redundant
 pm_runtime_dont_use_autosuspend() calls
Message-ID: <179624834707.683576.6582110326645879662.b4-ty@b4>
References: <20261107-dont-use-autosuspend-i3c-v1-0-80a1546354ce@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261107-dont-use-autosuspend-i3c-v1-0-80a1546354ce@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_135244_074007_3E664BAD 
X-CRM114-Status: UNSURE (   6.97  )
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

On Sat, 07 Nov 2026 12:06:22 +0100, Joshua Crofts wrote:
> Since commit d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()"),
> driver core is now responsible for undoing any
> pm_runtime_use_autosuspend() calls on driver exit.
> 
> Remove the redundant function calls.
> 
> 
> [...]

Applied, thanks!

[1/2] i3c: dw: remove redundant pm_runtime_dont_use_autosuspend() calls
      https://git.kernel.org/i3c/c/148ad8c7d3d3
[2/2] i3c: master: svc: remove redundant pm_runtime_dont_use_autosuspend() calls
      https://git.kernel.org/i3c/c/d14ad3ac87c0

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

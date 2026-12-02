Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE99F606A322
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 21:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LNTzRI7P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JhoPJZEj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YkmQIBF1ZJTeaM0EJvajWihRcHXIN7dnW1cBbFM9aeA=; b=LNTzRI7PvGI+kicQMvDBuHzOtR
	nCORy0snh+qozSm/7XD2GyOF5s7ibBek0l8oqFDPvca2htG44GAEp25vHF4QIE/i3FyB+wAYCFq9K
	hqnvgEcc87KYJeCVCl+3Ka3PA5R37PIhk2cz0pDsp5cWzHROTwk43AMQlUcWtnMObc/7GsIFanKZI
	ZPiITECT8FDmgBRMOcAN6+8N2qxnRcxsneaHwraWA2p6qBEqv8T7NSVzVlCMrZxxf8Wd+ycuxB3tS
	A+HS+iH0yjxsln+LVxNwyp7c8VKH8iwXImte0JP1eCE9nbVO2xYCKCQIkTIVKU/9uF2dLTQ4nYR/l
	PTxCI91A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYs4u-0000000CrNF-2zCg;
	Wed, 02 Dec 2026 21:41:28 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYs4r-0000000CrLw-3N3i
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 21:41:27 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C5EE3C01339;
	Wed,  2 Dec 2026 21:41:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A67026075F;
	Wed,  2 Dec 2026 21:41:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 519D011EA1DE2;
	Wed, 02 Dec 2026 22:41:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796247679; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=/kXJs/DIPKDJ2nH2uJ2+ldG3n62GZlL9djX9lqJ2iGI=;
	b=JhoPJZEjGvKOJ/xWbG5FSI4aWKJmQqNWd4SL11lZlUkQCSRF369FALK/rDKMfUpL5T36Bx
	xBQkY5uQWTmV3oQsL8YqoGM/bLcrksYsKbhQYMpFCAvuhhoYORj4V4twvMHzM6GveEEH6f
	HLqWiYsXuMHEIS7SWtFia4Y9CMFq3ihSvXCTv9fzDWoQn0+5mNbUFx2XNIdTtVh9dE3FeC
	7bfAtnZ/dzF2bGDDPWpRMe8a4gGcdEYRqdVK+JCY2nhG0fRuSJLw9gKP/VCBqmW/jyHpoI
	CiIXPSb7JsR5ziM+/rFyzS2Zk87hK569ffHOmddGOisl0KAzlxHKBkcibuIIGw==
Date: Wed, 2 Dec 2026 22:41:16 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Rui Wang <wr574332525@163.com>
Cc: Frank.Li@nxp.com, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] i3c: dw: Prevent premature transfer completion on IBI
Message-ID: <179624765940.680200.16832269275818741241.b4-ty@b4>
References: <20261112090538.1917-1-wr574332525@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261112090538.1917-1-wr574332525@163.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_134125_992701_031782CC 
X-CRM114-Status: UNSURE (   7.28  )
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

On Thu, 12 Nov 2026 17:05:38 +0800, Rui Wang wrote:
> An IBI threshold interrupt can arrive while a transfer is pending and
> before its command responses are ready. The IRQ handler calls
> dw_i3c_master_end_xfer_locked() even for an IBI-only interrupt. If the
> response queue is empty, the function completes the transfer with a
> return value of zero. Later responses can remain unconsumed and keep the
> response-ready interrupt asserted.
> 
> [...]

Applied, thanks!

[1/1] i3c: dw: Prevent premature transfer completion on IBI
      https://git.kernel.org/i3c/c/fa9dd321636f

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDB3606A6A9
	for <linux-i3c@archiver.kernel.org>; Sun, 13 Dec 2026 14:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fYVSVZks;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NWHV20iU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RpGE4EYKj9g/6eCunZkKnY9gbCKApSmuAB1ED1k+Q9I=; b=fYVSVZksWBPOh5x1sWm8kNX//z
	i/3CJ6RUGfjKspg2FOr+5PNZwX/W/CCm4D2PBg3bUpGdfwf6pn3xu3CMBfcOX6TQ9eShntIg6zmIG
	uWhJPPXQUVSg/9fhNY3yJX950MWGgOTnE19K9fiZsXb6hv5e1HoFf6IFXlaeBM566OyxAWX5mQfX0
	sjfT2FvdrAy84FgcyGTjvPhmlZMLiF7aSwYGzbpe3gVVp1SBXhtsrhfXZ7DSNEcbWik59cuKSQYKS
	LMlGP45v0iab7UBrXYknL/SenuYd0WeMMV13Y7XQZsDDYTWxWxm2fzKOuSisHatVwY5FCY7x9Slv3
	NoipyuVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckr5-000000059Pt-277e;
	Sun, 13 Dec 2026 14:47:15 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckr1-000000059Nt-489Q
	for linux-i3c@lists.infradead.org;
	Sun, 13 Dec 2026 14:47:14 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E3FBC4E4199F;
	Sun, 13 Dec 2026 14:47:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9FFCC60887;
	Sun, 13 Dec 2026 14:47:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 170AB11ED0169;
	Sun, 13 Dec 2026 15:47:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797173222; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=gRfeYLG5JJgPSSevixR6UBQ57tG5HymmJZWRFE1NA9k=;
	b=NWHV20iUTZvCZwcGZPbCs/hvfg+e6Qe/dKsUvyRBwsiPzdLkxuofgXBCofo89i2f02WHKm
	Doifg1aSSbB3sJkHLAZ1izPaA/nnHcYJlEXXDZTXqUN5gr+8uVWcG415391QyFfvyD0JUA
	jxmJX6hF2L1RjyPNJT3bf1kRfJrPF8wVOjC3lvAN1eLyfRKQckTqvZoO3eFCvsWWtt2weD
	sgrt+pR/vYO2g1C8x7bLo8pX2JztaOVGPnJb1nDn0rRf4zGUY1kXCGNbmxCIIEDA68RWSB
	whaCntNrELIyONrlJFd9YWor2zEtucKQUnO6tmmC6Oc+WjWsW5uRObn/cAssgQ==
Date: Sun, 13 Dec 2026 15:46:59 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Frank Li <Frank.Li@nxp.com>, Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Subject: Re: [PATCH v2] i3c: renesas: Fix MDYAD(x) field length
Message-ID: <179717319989.226480.3426351243478325002.b4-ty@b4>
References: <20261203-divo-ssgrlpcsrc-2966-i3c_mdyad-v2-1-04fc63ce9863@renesas.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261203-divo-ssgrlpcsrc-2966-i3c_mdyad-v2-1-04fc63ce9863@renesas.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_064712_460903_1042822D 
X-CRM114-Status: UNSURE (   6.80  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 10:54:36 +0000, Diogo Ivo wrote:
> Fix the length of the MDYAD(x) macro to be 7 bits as it represents an
> I3C address, which is 7 bits. The length of this field was confirmed on
> the documentation of the RZ/G3{E,L,S} SoCs.

Applied, thanks!

[1/1] i3c: renesas: Fix MDYAD(x) field length
      https://git.kernel.org/i3c/c/c4bb0b3bc9c5

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

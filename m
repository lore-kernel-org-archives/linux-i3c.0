Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF12A606A31A
	for <linux-i3c@archiver.kernel.org>; Sat, 26 Dec 2026 16:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ofVFNyu1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Vq37nXwh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1DaLYQu4yd0/49YCMVskxcm257oXskw02jdj47KpJPo=; b=ofVFNyu1PotLqedfR3iP+kdvfW
	543OW+um6hYi05hfRGSds8JbHkMqSTnduXvBdPk4sFzqO0TWQF7C4TZiQ319s/lOmrU59Veyr0q50
	/A2cfAXToHR6RuODwYPNP49o0uvCvcgDiTI/12NZD1PMyxxtj9fO0PFzvpAdgt6QbPdNr6z2SvaTh
	QAxZr/pa1inDPxMkZnfebFphBoS9dhfRvaKK2sAQc2wi9qkVuO8+0cp3bLt0xhcfdu8iGqKP6xNIr
	Z5fIIULY+oExqlavzvyWfe1I2+XJPvnoMJFoGWrssqJAvemeYz8L6yufHWh0qWP6outcuCgWrRPgU
	PgAqKVVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUfk-0000000HaXw-17M8;
	Sat, 26 Dec 2026 16:31:08 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhUfe-0000000HaXS-0h4b
	for linux-i3c@lists.infradead.org;
	Sat, 26 Dec 2026 16:31:03 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 959A51A1C43;
	Sat, 26 Dec 2026 16:30:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 69F0E608A6;
	Sat, 26 Dec 2026 16:30:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CFE1A11550051;
	Sat, 26 Dec 2026 17:30:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798302658; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=TaRzLh1Q+PA/evDWU/uu0fDF8VB3pjfBAUbAXi0R60M=;
	b=Vq37nXwhbUsVKVU7YGQQmDM7di5kv/6Mah7jMwdHTxpxH7JwMpkev4P+Gb3QKbpghi1FDB
	TJzeUaMppjFCfrEwgDs2luAQX7Qjc+DCZw9xCJjeEotbVwIZNpbzAKqnohyU8J5ZzxIHLc
	ylooscM9PCvZC5NDQM062ZAFUubTI24OciY/z4TQB0cfYZBFJdRu0tlWxLDMPYh8u8qkJR
	1ZmSn1FAAN4FGkCndlRNttxRZC4yi1EqTDiis5zZiBXMpM36ftE53kXrB54J8L/JCJzj5E
	evza1h4OSGqKrLBMlOozGdx28CYKh+1Yc6xIhaMVKolDE/kowVV0YlmevU266Q==
Date: Sat, 26 Dec 2026 17:30:56 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Diogo Ivo <diogo.ivo.sx@renesas.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Frank Li <Frank.Li@nxp.com>, Geert Uytterhoeven <geert@kernel.org>
Cc: linux-i3c@lists.infradead.org, linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH] i3c: Make bus rate constants unsigned long
Message-ID: <179830265020.2445761.16379632490390755905.b4-ty@b4>
References: <7218b03901dea6ddb0a3258c38e9f68efeee938e.1797258421.git.geert+renesas@glider.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <7218b03901dea6ddb0a3258c38e9f68efeee938e.1797258421.git.geert+renesas@glider.be>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_083102_485549_C5891FD0 
X-CRM114-Status: UNSURE (   5.73  )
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

On Mon, 14 Dec 2026 15:30:13 +0100, Geert Uytterhoeven wrote:
> Generic clock rates, i3c_bus.scl_rate.i3c, and i3c_bus.scl_rate.i2c all
> have type "unsigned long".  Hence add "UL"-suffixes to all definitions
> denoting I3C bus rate constants, to make them "unsigned long", too.
> 
> Replace the related unneeded use of min_t(unsigned long, ...) by min().
> 
> 
> [...]

Applied, thanks!

[1/1] i3c: Make bus rate constants unsigned long
      https://git.kernel.org/i3c/c/8704e453a745

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

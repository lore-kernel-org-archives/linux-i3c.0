Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA418606A327
	for <linux-i3c@archiver.kernel.org>; Sun, 13 Dec 2026 14:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t4m26wmu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fO3NBofZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ReO/z2OclZAo5WDNyIzqhpD6++45SD4uukTpePo6RyA=; b=t4m26wmuGa9Lw7S5q1iMYmBGzf
	6xVtLCrceZGmnC1uyION3HSXayMJDqlW8K6f+fQkBV0hXHu7sgEFOIz216y3GoprdXMRkLFc2znhq
	oVRp9NkzJRWYXyqLb06wVUYcW39M6ohz7tOLeX/ENK2R1zyOUHCKMhoH2GxeYahH/HL9i4FB6O7Mf
	s52/V0sEEn4UvUqs0/SaGNbd/zOKya/9CbH9swMdJW/rNqCJSuClWcisGxwxAoEkm8CL0+tDMlCTK
	8EeaY3Yi2kBmIdPtPFcEuXaMwkzLTbzF/y0KxehBukIt7gA8eEvcW1ZzAdUVOWhqVrK1k3/sevljx
	YCNL0D1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckrS-000000059Ue-2QsG;
	Sun, 13 Dec 2026 14:47:38 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckrP-000000059Tc-2bSb
	for linux-i3c@lists.infradead.org;
	Sun, 13 Dec 2026 14:47:37 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 7C26E4E4199F;
	Sun, 13 Dec 2026 14:47:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 45C9660887;
	Sun, 13 Dec 2026 14:47:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0507511ED0448;
	Sun, 13 Dec 2026 15:47:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797173252; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=hD9pCM987/GP3fx7KrSklWT73+6HJBsT/hXAMdJH1v4=;
	b=fO3NBofZTMKXzdcPx9jRdHJOVkeRrb6lgBaF3ToKKlBTxhY5lk8EpVSCgIXJNlQmTBnmhf
	eQ9Fq7Eg9MnFZ7+CuT2gVjJKtl4TZCY5uGzgBsutIddOmA4xthrCv9ciHHMtmtNk5fNYqs
	CkvRaHHoc7LkL4W8x67+8q6s7dqjKoevP+fIRVKRAssai9C/TY6uUvDYIfmq+PfE3oSGRN
	s9rhhnJ9/vaO77jZlw58SnQFuDw5JP1xrkghqzXbd/uMxPFsSnAHOit0MZVQkx+w9b5dUQ
	EmDtc//h3IkYNTNhVnEVZ/E296dD7Xp7YSlrPTUdGIxCUVdcxn03b+O/02JEZw==
Date: Sun, 13 Dec 2026 15:47:25 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org,
	stable@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v4 0/6] i3c: renesas: Add RZ/G3L support
Message-ID: <179717319993.226480.13456053664651974909.b4-ty@b4>
References: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_064735_886070_752C0FDF 
X-CRM114-Status: GOOD (  10.25  )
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

On Wed, 09 Dec 2026 11:36:58 +0000, Diogo Ivo wrote:
> this series adds I3C support for the Renesas RZ/G3L (R9A08G046) SoC and
> enables the controller on the RZ/G3L SMARC EVK.
> 
> It starts with a driver fix, which is independently applicable and
> marked for stable: on a pure I3C bus, the I3C core leaves the I2C SCL
> rate at zero, and the driver used to derive a zero-width open-drain SCL
> from it. It now falls back to min(1 MHz FM+, scl_rate.i3c) limit instead.
> There is also a small cosmetic patch removing a comma after the sentinel
> in the compatible table, for consistency.
> 
> [...]

Applied, thanks!

[1/6] i3c: renesas: Fix zero I2C SCL rate on pure I3C buses
      https://git.kernel.org/i3c/c/545e1e531bab
[2/6] i3c: renesas: Drop comma after OF match table sentinel
      https://git.kernel.org/i3c/c/a4e742e0dfd1
[3/6] dt-bindings: i3c: renesas,i3c: Add RZ/G3L support
      https://git.kernel.org/i3c/c/4fdd9e7d0050

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F61606BCDD
	for <linux-i3c@archiver.kernel.org>; Thu,  3 Dec 2026 12:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=29qIF14X;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=kzsFeVWS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0OLvlaiJ/QiOylKYF8m5hoCGzpLS4vFUyRU8DI8bmYM=; b=29qIF14XTXrpRm57gvMampmP4X
	cFRep0HwP58P71AAZZy5H+VBZ2rujnuarwP5M6Gfphy5INJnKqb96KAszRVV5TnITAQ1j3Ccv+8Ey
	zUv1uthsUjpas2t2QqTLYZFT8H6I6MVu3egpSKFaPeF55xOqUnt+Ewi/BYACL/MYLCHnqx3eg49Bi
	LIgsnollbj7QNmTn7lVJ+qbbGoVtt43wiOrAP04GxxjxGRAyew0lxi4pwp7IN0+hiXKTktpqzg+BU
	wyahwH2reAXFciEZjRUT7Kx3pu4xT2oZmqqGkJduMfZlR9z0ISX/P2x6+xk7ONkjk2MlOV8tRomEA
	BWHsj0Jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5h2-0000000EXyT-06oN;
	Thu, 03 Dec 2026 12:13:44 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5gx-0000000EXwt-1ccZ
	for linux-i3c@lists.infradead.org;
	Thu, 03 Dec 2026 12:13:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=ajzH
	NE2APO5UqPcPfiGHZZP7gPHYRH78AQh9PefCK8U=; b=kzsFeVWSHjB2/rxTjRRI
	kXSaoUHLRqlKFg3PSZgcl14+z/06nLsIkK5D2GETQhJjZE1xvHpcDJ9+y7vPF1Kv
	DxEyrE8oqw1WwhV88nxRmemF5h6uEnE8e9Nurfg5guV8swzsKGcqq6gg/EOROWxp
	TCGhE0t0f0JEL7lXPqRVEbUe6nlmkbDvELfUB+y/gGAVP0kn5ipkflqTm2tzPXbc
	gcj7s0HEMqIfD0q5snxuDdy/wW8z5X0wju4r+x0UeIP7wKijZyKWr6AAIip4T38S
	DpOG2mzd58QtNGhnveyMxMOA7g3IRAxndXT0BCnZhcblCKkl8VC5IB4nhP1DtaFj
	Mw==
Received: (qmail 273731 invoked from network); 3 Dec 2026 13:13:33 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 3 Dec 2026 13:13:33 +0100
X-UD-Smtp-Session: l3s3148p1@U6QwsLlhO4ZUhszu
Date: Thu, 3 Dec 2026 13:13:31 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: linux-renesas-soc@vger.kernel.org,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-i3c@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: i3c: renesas,i3c: add R-Car Gen5 support
Message-ID: <axFc6yjgw9IR9ehe@shikoro>
References: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
 <20261201095257.4446-5-wsa+renesas@sang-engineering.com>
 <aw84UZfBtDJ1j15E@lizhi-Precision-Tower-5810>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <aw84UZfBtDJ1j15E@lizhi-Precision-Tower-5810>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_041340_339589_F726B10E 
X-CRM114-Status: UNSURE (   5.43  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> > +      - items:
> > +          - enum:
> > +              - renesas,r8a78000-i3c # R-Car X5H
> > +          - const: renesas,rcar-gen5-i3c
> 
> not sure why need this fallback? if new soc coming, should fallback to
> renesas,r8a78000-i3c

We tried this ages ago and concluded that family-compatibles match our
chips best. See, e.g.:

Documentation/devicetree/bindings/i2c/renesas,rcar-i2c.yaml
Documentation/devicetree/bindings/mmc/renesas,sdhi.yaml
Documentation/devicetree/bindings/spi/renesas,sh-msiof.yaml

I could list many more...


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

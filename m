Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FCA606A324
	for <linux-i3c@archiver.kernel.org>; Wed, 16 Dec 2026 14:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lQyfG0zq;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=X23sw0GF;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yM6I/QCi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:References:In-Reply-To:
	Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=ZhY+p8csCb0uYg744j5E08sMr+OOxDxw/Ru8tegXQnA=; b=lQyfG0zq9UCBo9CDC5Jn4/eQuY
	TrVqvM0dvzrq/aIrZqcJF/2D6KJavzhfcJDPv93kcQ50H1o/AMk0l+wqvokaPHJVH2a1UMcKYwgHh
	8XOriBlYuok5x4hznYG8kDUQpDkQfuEJKUTiDnWHtl1+RoQBKmmeEDL0ibrDc5hGVHCKEH98Aukdy
	ndBd6PnHu4F2OV3z5PDMzq6a7CMQN0yGtrHAvNvk+NXwUDIz2xnQiomxhQgYCoytbo5l8KrMTw6We
	/9CUOrhzKSfSU3eiSgGKjHW/USw0Vqkw8DarAGYCdN9/+K9uiOb2X43y2FTSy13Y6ZqSO57a6VxOC
	AkU5udRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpiK-0000000E0Nf-1BXY;
	Wed, 16 Dec 2026 14:10:40 +0000
Received: from flow-a5-smtp.messagingengine.com ([103.168.172.140])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpiG-0000000E0Mt-1gJk
	for linux-i3c@lists.infradead.org;
	Wed, 16 Dec 2026 14:10:38 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 6BE2E1380308
	for <linux-i3c@lists.infradead.org>; Wed, 16 Dec 2026 09:10:34 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 09:10:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797430229;
	 x=1797433829; bh=gu0IdQpv564ImKJfzoM0+B6oCXzAXFzVI1JqQwUQpac=; b=
	X23sw0GFGRQbUyq8k+1kIEXvRuFtDgd5Q1WrRij2dz41w83Dpk6vV3c+QNIeSiIq
	2ZoRjEHcT4wL2muL8pX/AX5i4CEsWd4SWHyPXvz88VKYGigLPeNzOAeLmPPbyIPg
	eA3nVPB/7WJ1nMOKk92NOsAYyDh0rX4Acik91bjGyS1iGtXlmh0H6OFTsbABRXAI
	f6jBe05T69kDwcm+KH6U+XjouCdnR3cprLaJfYFGJ83Kaap+uT2MzTR5W3pvUKaf
	Vq5T1fRU0I24opzT/unsgxbo7xFkShRK25oMkRBO7U5c07nJ7lU+NZAVJFNd1bEo
	w7rZVcaTMK+BYA1bz0QT+g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797430229; x=
	1797433829; bh=gu0IdQpv564ImKJfzoM0+B6oCXzAXFzVI1JqQwUQpac=; b=y
	M6I/QCiIi7Lktu6sdoePDqcmR5uXxTMi00iYA/CgWwjMT2MGlrf3jwjSCM9/6rcL
	p6Novo8yBVvKRvKrDySWxpTR8dvvSjgi+gvhPsKSLVDh68V/Sq609neZ41UQxEPI
	5j/D5vFDIFMcAnCsc0yZXtg5/hLEcTg7u07BQjzKUSHyngHu7Rr6a/lEbVfY7psH
	xgE8J5AMVdf4x0ZJoJWO6vsa764b/akRwUVb2YahmA+Km+a0nzjit7reRQvHtEtL
	aglUdOpBvv9+GaYQtKK4dWSB2pglINrp1dspcyiI5BpaBhPswgio9bn6+PigBlj9
	IJaiK2e9pnOGZZgiIkBPA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797430229; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWkzY0BsaXN0cy5pbmZyYWRlYWQub3JnPg==;
	s=fm1:rsa-sha256:VfS3C+hv/h49ZNvxQpAwKVM5Y5dKSYbmLgYeoGLQKrg65cz
	u01MUCZ8w0WsfMvSSKNM1OA+BqXR9AJlUqkWJDLd1KAFvDJ1Ta82kX+o++yLx0c7
	hBWLiDq2FifcKlfMKXdeyMl9ZOkemohxIHNVh+FywOjab5DvpabnKjZkWIIAz9zM
	LJWdNTIY6a5t55lnO01Ph48hS0BmCMBmJ3a5sx+RB4W7xYbNw8V+gHe03Ou3K7A/
	+KQ2XKswar4cOJA4JiVaKL8v9e4T1oRNFokaANnnqv8CsZcg5SLHUdDMJ9P65pTz
	FlJ4aoki9X5HCZaAvfCDPe5kbbS0TjIZ+k6avng==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1nrv7U9tTI/iU5ldxhfaSF9VY4jwtuLuo+3sxj1wgAM=:vTCbbyMAJxI7CEeZkg1CY5PR/SSoDPH2ttGoM3A71bI=;
X-ME-Sender: <xms:z5sia2JdJbgQko9NXnZ8aI7gLz6o17VzGSoTAduG5tBpoca7iOLOug>
    <xme:z5sia4-ited2ORfQaHJV5NLujoh8r2WR-gjp7pQJHQsE0gC6-Ot7CWqUquJXmLwIY
    y1F-x5ch9Skmuhj40o7sY5H_EnkaE_AT8kyGWIQdQqsPr1tDFBpla-W>
X-ME-Proxy-Cause: dmFkZTFV2AA11Mh5Ao6Ht7gtmy+YxMFEIwW5xCWz/6jX4bePGhYryOtwg9LZFbfUkTwCNk
    UagoxMXEaXg7PK3cPHD/SadBCdvH1uKFPHcPhpWyNLdutV4umOZP1PaO5xF3ORgdIYHLJ3
    /doVKuVxhZUsXSrGYP3d2psA7Pz/c7cqKLZpPirkx1CFKx3KtxpOK7oCuQbrwznfCZyI0W
    /iBPtEGhf78wpcaQ3cG/YSA0Sus150tnLs98fLtwtTz1smYJg1zkE0hvhpA0PUl0FYB5Og
    AODxGubPglPPkJfmJMg9xfthvlLUso1VmkZAMj1c8FOxMUn4vRPko/2i+QczLFvd5sI4L8
    GYeSI0XYCUd6Sgmq8q27oEvo2Aj+c3IhN+0LgNNkAnYJVoSPRb4RDYn46vw/5E7YAagSoZ
    NkR+AytNUxeImR5s4xGwSsBXzg0GEj320WKSx6iSHJCADKVWB6E0rTgvdgOFppymTmdVuE
    fjsQLeIqnMlNc2ZIivWMd/azBbTf0kg3o+Y7ydugQBjX3iit+5aH0iI2FZSPvBzayHzoi8
    2LOfbNQVqd2+M0MfbGH58PBJU4nVHhBKYYg8WbyQURcqUcDidnx3vJInNAkvrguNSsdkQR
    3yHIQVJDMzYPd5fyuvOT4GA7Je8E7vP4tkiGtZi3vpzgHsONwQVKX45V2I3Q
X-ME-Proxy: <xmx:0psia_vMl-FI_r_3EWck3C-S356K42AegrQyI6_IgVKJrOfdEkMRrg>
    <xmx:0psia-2yomTvz81laliJW8BPAXfX5dX4pZPak688g4MU6tq5GxcsjA>
    <xmx:0psia-zV7vmgXfub0imL5kkNJDReN8vSyJPExpoiOMhMS2tFerr3ZA>
    <xmx:0psiaxW0zpyVNIFvz10yWXKXY9Qia0Pmfu4BQQbe_pe_1AtpPzn2Bw>
    <xmx:1ZsiawefFGc5VgdtNA3y9QfiI6X7FrzoABPL8PooOWQ_4Qyfvgf26Ie3>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7165AF8009E; Wed, 16 Dec 2026 09:10:23 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A6zBcjvMxxss
Date: Wed, 16 Dec 2026 15:10:03 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Diogo Ivo" <diogo.ivo.sx@renesas.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>,
 "Frank Li" <Frank.Li@nxp.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Linus Walleij" <linusw@kernel.org>
Message-Id: <6974aaaa-3884-4be0-898c-d909a9763c03@app.fastmail.com>
In-Reply-To: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-4-6e3098ede5b7@renesas.com>
References: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
 <20261209-divo-ssgrlpcsrc-2966-i3c-v4-4-6e3098ede5b7@renesas.com>
Subject: Re: [PATCH v4 4/6] pinctrl: renesas: rzg2l: Split SoC-specific masks in struct
 rzg2l_register_masks
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_061036_517090_48CA39DB 
X-CRM114-Status: GOOD (  19.53  )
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026, at 12:37, Diogo Ivo wrote:
> struct rzg2l_register_masks declares the masks of the OTHER_POC register
> of RZ/G3L and of the I3C_SET_POC register of RZ/G3S in two branches of an
> anonymous union. As both branches share the same storage, initializing both
> other_poc_pvdd1833_oth_awo_poc and i3c_set_poc on RZ/G3L would have the
> designated initializers override each other, ending up with the I3C_SET_POC
> value in the PVDD1833_OTH_AWO_POC mask.
>
> Fix this by declaring all masks in a flat struct. While this technically
> wastes a few bytes in SoCs that don't need all the masks it makes adding
> new masks simpler, so the trade-off is worth it.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
> Changes in v3:
>  - Flatten the layout to a single struct containing all masks

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-pinctrl for v7.6.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

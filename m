Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5708C606A332
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 22:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z1EcsGLC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eP5oyrUA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KNOikpL4YqckMEQCPsFjmFjfhOh7pxlr3Boh2zcChQc=; b=z1EcsGLC04/hHAOAp9kg/Juv1+
	qhAPewNvwgxhfFNPo+x4Ab5A6ALE9jYjFK7+V9GFBw5ibpKzcXuLENzPegUBEyyo8Roaoc36VlE9q
	cIsy1zrXQ76slKmVz7Iz+YKhupKCy0z/urXGooXNGl6yM0XeBRxf5ethtR7nQUlgUkZIcULjdshvM
	BVEt+728lCoueekqZe7yvzKPBwOaAY1lo0uAJWRymis9IQESOzm++twh2JZTU5V5ODdQQ+4DmMQsp
	FppmNY2bXs9y2Y1CsAqzUhp6GwkI8543batQMZAEWKk1ZVuQ5Gq7pRj9IcL6J/zy+AMyMGuEHz7dT
	RJZ/W/Kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsbm-0000000Cupn-0Lu9;
	Wed, 02 Dec 2026 22:15:26 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsbk-0000000CupP-0D5t
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 22:15:25 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 13554C01339;
	Wed,  2 Dec 2026 22:15:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C3B2E6075F;
	Wed,  2 Dec 2026 22:15:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DB88811EA1E07;
	Wed, 02 Dec 2026 23:14:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796249717; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=x5BwiB2QuILROl0ik+Xam3njTZ2HJBJwsrA8O3732Vo=;
	b=eP5oyrUAQtSTOE5E6fu/5AePrsAqv9JID64dXC+zw/RUDjmUyYKn2z/jjTIyeNfQC4pPSE
	u1anVoibqouCp6KUhuU3nV02c1t1S83gvXJbqau5baj4BvOTHdcuRCfPr5f/vx6dDhoYt9
	M7AysS5jFKgTQL2SPvTX91dxQGgkyuZCk4qzmmB4OJDtUKklU/NILpM+3BidIObYN4Zmo5
	ZTmcBCDKi3o6j595OB8jeilFCTgzShYhbJjZN58GCMYdkffQVPXoH+ehM/Qlj6zJ9YVoC0
	FgjXksUU/biXVWL1FEEDhXajQlkp6wjg+I/tIZv59FZQW+9MZ5h7y126RfshSg==
Date: Wed, 2 Dec 2026 23:14:53 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] i3c: renesas: Fix MDYAD(x) field length
Message-ID: <2026120222145313ce2484@mail.local>
References: <20261001-divo-ssgrlpcsrc-2966-i3c_mdyad-v1-1-2250225e6d20@renesas.com>
 <a394e1f4-1a4e-4dda-a39a-5ae7322dc849@renesas.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <a394e1f4-1a4e-4dda-a39a-5ae7322dc849@renesas.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_141524_263284_7705A181 
X-CRM114-Status: GOOD (  18.58  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25/11/2026 10:15:48+0000, Diogo Ivo wrote:
> Hi all,
> 
> On 10/1/2026 4:10 PM, Diogo Ivo wrote:
> > Fix the length of the MDYAD(x) macro to be 7 bits as it represents an
> > I3C address, which is 7 bits. The length of this field was confirmed on
> > the documentation of the RZ/G3{E,L,S} SoCs.
> > 
> > Fixes: d028219a9f148 ("i3c: master: Add basic driver for the Renesas I3C controller")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> > ---
> >   drivers/i3c/master/renesas-i3c.c | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
> > index 28c0927a0179..8b264f72e55c 100644
> > --- a/drivers/i3c/master/renesas-i3c.c
> > +++ b/drivers/i3c/master/renesas-i3c.c
> > @@ -37,7 +37,7 @@
> >   #define  BCTL_BUSE		BIT(31)
> >   #define MSDVAD			0x18
> > -#define  MSDVAD_MDYAD(x)	FIELD_PREP(GENMASK(21, 16), x)
> > +#define  MSDVAD_MDYAD(x)	FIELD_PREP(GENMASK(22, 16), x)
> >   #define  MSDVAD_MDYADV		BIT(31)
> >   #define RSTCTL			0x20
> > 
> > ---
> > base-commit: 66b734f67a4a0a4c2313afb89033d5ab8b8f7523
> > change-id: 20261001-divo-ssgrlpcsrc-2966-i3c_mdyad-0ba701c9add9
> > 
> > Best regards,
> > --
> > Diogo Ivo <diogo.ivo.sx@renesas.com>
> 
> Gentle ping on this patch.

This doesn't apply, please rebase.


-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

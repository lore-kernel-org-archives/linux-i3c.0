Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C50C606A32F
	for <linux-i3c@archiver.kernel.org>; Thu, 10 Dec 2026 10:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5ABiO5GP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Od3RHyci
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9ZkhGgMMbPWAi4vaprgpyuBz5WGvO9OZuQtaAYQmumM=; b=5ABiO5GPDfRUxwfxfEAd19EXHK
	iSDAwzIHri4VbHtr0czd2G+scVerXAtM/myDXLTQas4IoQQ/IiDJeajWmRhUccEw5BsrPLeCcKrCc
	Da5CDoqoTMtFmGjIPdQxjZaEGs3l8OokPK3YIa3Ey8kM4G21Dm09t0ypQCFFH9oWYc0aogtyKrWaz
	rWhQ4eIFi0dBYcF9Yz04o/TRszndrfUih/PR9UR6wDv6j2uEuh0NH/CSbHp1wgs0auuJVwb/Vlt80
	Fegyy1uRj3VzGOxBDfXJ7twD3nNbWr3kkmYjrjFna/UByOcacQo+MqSUntWu2KQv6Rvrrj11tbnBC
	VERHtT2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbYt-0000000Eb9n-3Zw5;
	Thu, 10 Dec 2026 10:39:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbYs-0000000Eb9g-1LXn
	for linux-i3c@lists.infradead.org;
	Thu, 10 Dec 2026 10:39:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 805A3623C2;
	Thu, 10 Dec 2026 10:39:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB2C71F0092B;
	Thu, 10 Dec 2026 10:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796899181;
	bh=5Puui+ORyQ1ie1mSYvASjIOaxgE7idvquWhYxND+gYg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Od3RHyciscIwN7BhuisgJlrU/rG+yzfTgrZcrbH1jBTtpZF2/CGt5csn4FsDS3yld
	 nphkjWx3SawJpxjE9JFGBusyM66DdoiKJ7058GsujU4YmrfQ+hRiatGUuvQxzonoy+
	 4HiMOCxqls3bYpcBqXMWJ3JL47hoKcmWufli0qJSaldkLj9gqZxfhFNNUnR1yfS7Dg
	 kWEO3tfPce3mN+9Sd3ps7vt1fUF9VouV8Sy2K4wJO5DQalnBUyB8NJg43EZ+ouFqlo
	 zOjD64YNfDxkjb54LpCn1ubYCx8jXVXzLk1bDMdPzb2xK7AFhuSn9vXavdUPxsdmm/
	 T8RFQV397WlnQ==
Date: Thu, 10 Dec 2026 10:39:36 +0000
From: Lee Jones <lee@kernel.org>
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: linux-kernel@vger.kernel.org, linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com, broonie@kernel.org,
	mfd@lists.linux.dev, Frank.Li@nxp.com, lgirdwood@gmail.com,
	vikash.bansal@nxp.com, priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com
Subject: Re: [PATCH v23 2/5] mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c hub
 and on-die regulator
Message-ID: <20261210103936.GC49569@kernel.org>
References: <20261129090506.101213-1-lakshay.piplani@nxp.com>
 <20261129090506.101213-3-lakshay.piplani@nxp.com>
 <20261210103828.GB49569@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210103828.GB49569@kernel.org>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026, Lee Jones wrote:

> On Sun, 29 Nov 2026, Lakshay Piplani wrote:
> 
> > From: Aman Kumar Pandey <aman.kumarpandey@nxp.com>
> > 
> > Add core MFD support for the NXP P3H2x4x (P3H2440/P3H2441/P3H2840/P3H2841)
> > family of multiport I3C hub devices. These devices connect to a host via
> > I3C/I2C/SMBus and expose multiple downstream target ports.
> > 
> > All variants share the same register interface. Read the implemented
> > target-port count from DEV_CAPAB, so no per-compatible driver data is
> > required.
> > 
> > Signed-off-by: Aman Kumar Pandey <aman.kumarpandey@nxp.com>
> > Signed-off-by: Vikash Bansal <vikash.bansal@nxp.com>
> > Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> > Reviewed-by: Frank Li <Frank.Li@nxp.com>
> > 
> > ---
> > Changes in v23:
> >  - Rebase onto v7.4-rc4.
> 
> This has probably gone on long enough, so I'm going to apply this.
> 
> However, I would like you to follow-up with the following changes please:

Sorry, I missed that Frank had comments.

Please fix this up in the next version instead.

-- 
Lee Jones

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8F6606A326
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 21:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HxQhE2Sq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NSCB12bi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=b/XuqSTYitVzcVY1z8N/LIxx/RlgTEc76bJ8Rd9KMUg=; b=HxQhE2SqsVtVqGqst0xpQgmTJ7
	v6PYYQS3muepgwj9Ia2z6LFZCaIDdhefhPJ9tp1IrvFEzhLvWxpNb9wo1TKu2NUPoGLl11Ua6sZIv
	DeIJKW63XxaD3PNlXYBFh1MjKrq2kkFp7j5xCEazEkHUbWVNmBx/fvclEeS9g4P2v6KHVa19vjbk9
	d4jZep39GwS0o55ukhYIa9qVvjUUDglEIJ98/engFaw/zimuLpJN3V/O11TupVnmSflU4lns2Z8qU
	Aqboeutv5oSF5L3TZ5v0aeN/8IXhIaE671puwOu+7tl6zsw/XWIr0Lezo6c7YLJX1b3LvJeLpy2Ti
	gD7nL6Cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDvJ-000000090Am-14H7;
	Mon, 14 Dec 2026 21:49:33 +0000
Received: from mail-dl1-x1246.google.com ([2607:f8b0:4864:20::1246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDvG-000000090AB-17yk
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 21:49:31 +0000
Received: by mail-dl1-x1246.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso90669c88.1
        for <linux-i3c@lists.infradead.org>; Mon, 14 Dec 2026 13:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797284969; x=1797889769; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5skhEbeO88C4UtzIfzSXd3FaAjBi3OpMIZlJH59e2Yc=;
        b=NSCB12biRZCnmGvHTsxnnxXhNIKRsDcT/JTrfIMnPYe7/zSc35/u02sHC5nNCAWsON
         40yokiPvizn9d6ln383D8yjrHO9mFJHwGhfcMOJxhW0n+GTWVhNPPygLGqU90d/bDodU
         S8bMrEMfFGfMGTjcNElsM2kDfVjGiP1VsB+yc2Y0GKb9f+eA63zwroJF40i8s2pS60a7
         lWhPchIjU6Pg12iMhk+qTaWbh/+poQiPEJqeK0mfdZrgrKfl+Z7QshgMQ1O3gjwXNQT5
         hPbayFmKI1ZbEiKoWH/U0UAAFryAM/vd+3rqY4Qu2NHv8LWXtuhGTAUbC1rTWpTBsJO/
         xbog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284969; x=1797889769;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5skhEbeO88C4UtzIfzSXd3FaAjBi3OpMIZlJH59e2Yc=;
        b=XNaWXkg3wu8iJ9L3NHq3FlCAM2Arkow6M0jUizMueLqYlMAq+rcp63Wijik4zwuT8P
         wEHktBYCdDrcAl4cdzlPJFME7xBNyEdrXESrujhYGGL9ZvO/a5xf0hUMMoVatd3eo/N4
         k217xY+XVZOipgiR6V5XQXzpCxSGSPmuBwW2osxzmT9LscdWCPiHqdT3SlIXsa00Pq/J
         akEEEvLMLxmlz9svIJVYYPCQC+IuzPEb3TumMQDBUu1C2+8DbYgOVMzxrbqFv4qt/GbS
         qwNy9Ktif3FQmmuv5uB8BRorhFuvud9Qecck0jIIr8C6zXitedZ3PfuhrTHR7SDrtkDR
         PxCQ==
X-Forwarded-Encrypted: i=1; AL+hErFNlTSBgYCSs1lYYs9UbPL6AkoKEdVo+RUKzXFZHpM/oqXAjG6FZQIbWSF4SwWtt78mNuaUBHfgBE8=@lists.infradead.org
X-Gm-Message-State: APuU4Z/xmmnbF97/TNl8Q9JKT39v6iHxSQ7WbfAep0PdoaetUxGHnCOI
	mygFcxsKWQqU+gAFezWHcP0ny9iUsdIa7aXscWHDvxIc1eANWTYAObKGL9JuBI7nSjQgH92smel
	dGZbImA9yBAu8dSx3C05VENuOh93i2g==
X-Received: from dleb18-n1.prod.google.com ([2002:a05:701b:4252:10b0:1b2:4da6:71c1])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701b:4188:10b0:1b5:9c35:13e with SMTP id a92af1059eb24-1b6252db6b8mr5349720c88.33.1797284968528;
 Mon, 14 Dec 2026 13:49:28 -0800 (PST)
Date: Mon, 14 Dec 2026 21:49:26 +0000
In-Reply-To: <72c5cb3c00c0970eb6c82f22dbaab540659bc1e8.camel@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208002704.2542659-1-samagazaryan@google.com> <72c5cb3c00c0970eb6c82f22dbaab540659bc1e8.camel@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214214926.2222005-1-samagazaryan@google.com>
Subject: Re: [PATCH v6 0/4] i3c: add i3cdev module to expose i3c dev in /dev
From: Sam Agazaryan <samagazaryan@google.com>
To: Vitor Soares <ivitro@gmail.com>
Cc: Sam Agazaryan <samagazaryan@google.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org, 
	Frank Li <Frank.Li@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
	Asutosh Pathak <asutosh.pathak@linux.intel.com>, Vitor Soares <vitor.soares@toradex.com>, 
	Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>, 
	Bart Van Assche <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Jorge Marques <jorge.marques@analog.com>, 
	"=?UTF-8?q?Przemys=C5=82aw=20Gaj?=" <pgaj@cadence.com>, Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, netdev@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_134930_307849_5A088438 
X-CRM114-Status: GOOD (  13.12  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 2026-12-13 at 23:04 +0000, Vitor Soares wrote:
> Hi Sam,
>
> Thanks for picking this up and carrying it this far.

Thanks for writing it in the first place.

> Sure, for patch 4:
>
> Signed-off-by: Vitor Soares <vitor.soares at toradex.com>

Thanks. v7 will add it to the i3ctransfer patch, together with a
Co-developed-by, since the tool is based on your i3c-tools version.

> On patch 2: v6 is a rework of what I posted in 2020 (new binding model,
> new UAPI, most of the code), and I have not reviewed this version. I
> think it should go out under your authorship (From:). Keeping my
> Co-developed-by and Signed-off-by is fine with me.

Will do. In v7 the i3cdev patch goes out under my authorship, keeping
your Co-developed-by and Signed-off-by as well as Oleksandr's.

Thanks,
Sam

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

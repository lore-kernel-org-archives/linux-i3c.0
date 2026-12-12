Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB328606A334
	for <linux-i3c@archiver.kernel.org>; Sat, 12 Dec 2026 23:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NkPy9b52;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dYY3cEQ1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=vL+YcpgR3vhwWlNv/W9tBVCpGPRuHiIK0hMtgjZvb20=; b=NkPy9b52rZ3zRRP3lJ1epOHXW6
	scbfbCfPv+0MZOJXrTz5n3ci9hJHJxICBwYFXMAy9gQwoGNl2HVdEyR0fYFsvo7EMIOuxal8X66U2
	EqFuRdrVC/6kRS1/jYuk8VvIbwNrLmBpOAyt8HQ74nJ4858azK8TqI70LXRz64ArOiq6Xr9ruZ6ON
	Ayw3WDFb/UMtz7Mcsm3zRqAjbPdTPvIDPXHujFi0JiN2LMSHPshuoMUpczwJR4tSrz4GYP7q9ZA+W
	kLZlF9/aye9YVKfLvvO0LxeXaGhpUda5oJ2Jl2lnv2XS7WcMaY0MaduAghp1ysfZ7fRMFnapVyF0X
	e6d0+k0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWnO-00000003ksG-1Nu4;
	Sat, 12 Dec 2026 23:46:30 +0000
Received: from mail-dl1-x1248.google.com ([2607:f8b0:4864:20::1248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWnM-00000003kqV-1UnT
	for linux-i3c@lists.infradead.org;
	Sat, 12 Dec 2026 23:46:29 +0000
Received: by mail-dl1-x1248.google.com with SMTP id a92af1059eb24-1b5d5f27b91so2323810c88.1
        for <linux-i3c@lists.infradead.org>; Sat, 12 Dec 2026 15:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797119187; x=1797723987; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwEnt7JRWrYb7ippZ17yp5AHrmNtPOiI1jjraowDBRo=;
        b=dYY3cEQ11aenC9oiKrAMzrZtIthoSyZ1PjR7q9llCKVocI5Gk2HV/TRP2yvmuEHFj0
         OxNm4RzTRsDwh9M3di7nUNLPnD5nxmMIxzVmilOKrlRLUzyTdVicES3D+yYyMvVfS/6s
         c5t/qwkNvzMluxTqkBXutKa6WPZM0Gzj9WNPPpdmP8gLd29mTvfozewzXvozxMTvIOLY
         ivkrz4HG4D9VbPeraAlWFtmrYZZZ1YNue8VcuUPiHl8+pC9POv8qVdFLRcXYBVfpI56T
         0jDWYGL6z3xRk1sbFYH3F6SZokwPrCCi1icPYV4YYdiXPNda7assv2qSdGMklm7dQg6G
         g52Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797119187; x=1797723987;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HwEnt7JRWrYb7ippZ17yp5AHrmNtPOiI1jjraowDBRo=;
        b=rpPEn1HMQOANicrkZKQbtIkFhjkZYz3X3E4DEDGPCCyN8D0X692FxyDKcjPgQ9M8h5
         1UeOQRCexBw4RQdClm7Zxu/gZHj49tWSUsZWkn44WMbkAiBwu8Odnq0dIOz2pm/31+Yb
         yWKEUglW4G0shD1NBjj8n+Zo3/GJ+BFmFoewvhXG9BI9bsZHN+q3iAYs0cGTZ25pEkiZ
         llDNak733ig/1xc/DyYBqT09ZqEL4+S7lOezFFjQlDy3zWD7LlhOYvPFUW3poIwwzlzn
         KQ5ppf9fItccW5UaDKdU3jjXfjZNatuHCGbbIT1SyqXvAbJrrppidieaL/vPF2Y+ilcH
         RpDA==
X-Forwarded-Encrypted: i=1; AL+hErGECW3GlcktEqeArBRKqbzODJZJsdtnd/IazAGVDfuDAX4QxYmcVAkEZBY4u9IjDb+JAsWBRqUMUi0=@lists.infradead.org
X-Gm-Message-State: APuU4Z9mBkOu0F2tzl7JS5vUxMmVVneyM6Kq5IkL8aofg0lzv3y3Jcg4
	qcblvCtMLKyf8NzKqDIuEh4zjL5s7+WPN4m6f2fvXrBgO8Y0+RbPsSum1B7YRuC8+2wu5SRCpr7
	LSRaHOgd5PSMCTDN/LGZNAkMoUkRdwg==
X-Received: from dlgt33-n1.prod.google.com ([2002:a05:701a:cbe1:10b0:1b5:df10:111c])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc19:10b0:192:74cf:1db2 with SMTP id a92af1059eb24-1b62519072amr1321697c88.11.1797119186306;
 Sat, 12 Dec 2026 15:46:26 -0800 (PST)
Date: Sat, 12 Dec 2026 23:45:16 +0000
In-Reply-To: <axmLc_vtDOeFzthQ@lizhi-Precision-Tower-5810>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208002704.2542659-1-samagazaryan@google.com>
 <20261208002704.2542659-3-samagazaryan@google.com> <axmLc_vtDOeFzthQ@lizhi-Precision-Tower-5810>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261212234516.3099924-1-samagazaryan@google.com>
Subject: Re: [PATCH v6 2/4] i3c: add i3cdev module to expose i3c dev in /dev
From: Sam Agazaryan <samagazaryan@google.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Sam Agazaryan <samagazaryan@google.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org, 
	Vitor Soares <vitor.soares@toradex.com>, Frank Li <Frank.Li@nxp.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
	Asutosh Pathak <asutosh.pathak@linux.intel.com>, 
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
X-CRM114-CacheID: sfid-20261212_154628_438660_9C369ABC 
X-CRM114-Status: GOOD (  12.93  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 05:10:11PM +0000, Frank Li wrote:
> On Tue, Dec 08, 2026 at 12:27:02AM +0000, Sam Agazaryan wrote:
> > +	/* Allocate the kernel transfers and their buffer pointers together */
> > +	struct i3c_xfer *k_xfers __free(kfree) =
> > +		kcalloc(nxfers, sizeof(*k_xfers) + sizeof(*bufs), GFP_KERNEL);
>
> Can use new struct, which embeded i3c_xfer, if need a addition pointer.
> And why need additional pointer, can you direct use k_xfers.data?

You're right, it isn't needed. v7 keeps each buffer only in
k_xfers[i].data and frees it from there, so the extra array and the
combined allocation go away.

> > -enum i3c_xfer_mode {

[...]

> Use prepare patch to do such movement

Will do. In v7, a separate patch before this one moves enum
i3c_xfer_mode to the UAPI header.

Thanks,
Sam

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

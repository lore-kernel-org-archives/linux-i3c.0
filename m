Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CC2606A327
	for <linux-i3c@archiver.kernel.org>; Sun, 13 Dec 2026 01:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=snY5WRQU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=alaILPAR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=Ad03os5QhgC/zukxWPVn4ZKLNaaJdk8I0YsOXP18xQE=; b=snY5WRQUg+98JL0UzRy1nt99G+
	vukpkTNTisMVvOlUXHrJYfuckk14Ktg68H8v2EkCBWo88w63qk9iGI7gcSL/rSwr2ttaCOsacya14
	KvGU9cumy3NwfasFVde3JE10NkbIN8kaNJuHDzUCsg4UFY3X1NK0/GfcYOBFJFoenhdTeNSGFFVPM
	eerfMItgYRSNv4Kpa2fDffuZsP2dqRJlsbUjQxeYS08g6chlkpU9vY4kxCW8RmGu+VDFyORj4SbVZ
	9MpJzpP/RE9CClpYUaGtYBFYon95T33Qx9zAaZfGzl07/YKMWnrJYCd250LFIV53HGMceGO4N9t+b
	BtNmZfcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYVF-00000003rVk-49XW;
	Sun, 13 Dec 2026 01:35:53 +0000
Received: from mail-oa1-x46.google.com ([2001:4860:4864:20::46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYVD-00000003rVC-0fvc
	for linux-i3c@lists.infradead.org;
	Sun, 13 Dec 2026 01:35:52 +0000
Received: by mail-oa1-x46.google.com with SMTP id 586e51a60fabf-4ba0e4ca606so1192291fac.2
        for <linux-i3c@lists.infradead.org>; Sat, 12 Dec 2026 17:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797125749; x=1797730549; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=40Qh8LEJctfgxQL/1EeDRj+X8cDMnzRhO94LLzJnp58=;
        b=alaILPARO0yW6lXQfF2B8bR0ZPvnBeM6TGNpVno5CO3XSMGYy4kYs/Ri9Xs4MaWC0y
         3j4LlYUObOWAa4Jt9eR4jIKmCBkhn2eGnOaCUc/hp49wrcddy4Y9VyJCLqlEpmscV24A
         AcNzv0n3GPYhs5Z4F+67m7Ob2cw+Tj3yub9p0LQ6VzJQKq5Tei1GT0d6Re5kFn4YsAld
         KGtcPg1YnFnkjsQwZQ0lcHVqvPO7d/fGxCozznMn2N2/GblDZW4GS4dE7pgCY+I5Z8vn
         SFpSdjvKrboNGW+hN9lUOAUXKfY6Mp12sU6IjascKyTRdAjRs4OtpDbmfUBctrhwhQtt
         0EOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797125749; x=1797730549;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=40Qh8LEJctfgxQL/1EeDRj+X8cDMnzRhO94LLzJnp58=;
        b=eDADF0VPcYreVHoATGHSRgvj6Mfkx1NISfyrkS8is5ijmuaMi1E1zY4ZmBKF6E8MFV
         k6ZclCD3S75RrcS9ekxmHTplRtP8RS1hiNgsu/NYBta/WK8i5Xymw8RfdsXoAo1bh+mN
         fTpkx8WOMktueRwUX9ZOR3lA+mZD75/j0tNm7+S4liKMQ+9oAWsAR16a7dTI+VhD3GLF
         I2MptRhTL0cr9yzYdRHoXaYTs6Nr/0EpZfUnZXt4kNkyKZZkT3MSvM+3/FBXFsg8/bKX
         tgLGdkRKGS/mzykSjXqoeoJmaM37Xk6UqEFULP41024zo3j/ZllaRmpf7ht/+aNljo1W
         Ce+A==
X-Forwarded-Encrypted: i=1; AL+hErHitvqoiUIfQ12/jP1/lAOCVi0GsmUcVo0qUcbk33VXIrOigb1wkRXJtyha1oUp2xpzJl1qnPqAjNg=@lists.infradead.org
X-Gm-Message-State: APuU4Z/dE6s2QZfkwftu3BFvzq5bUoQoPlIFnLkf0yv5/GmSjGplJFv6
	odgi6ZZ/evRlMV1EYG9ZNYPqrG5PyTUgMIyIJGHpthmQj8lAnZxYx2J9DcJIcvWOPLtdydER8Yy
	lf1zBDVv9deyaPaKY9IU22gsp69TIHA==
X-Received: from jabms3-n1.prod.google.com ([2002:a05:6638:e043:10b0:624:3ec6:d2f2])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3203:b0:572:61c7:bee2 with SMTP id 5614622812f47-57fed871c87mr3043435b6e.1.1797125748156;
 Sat, 12 Dec 2026 17:35:48 -0800 (PST)
Date: Sun, 13 Dec 2026 01:35:44 +0000
In-Reply-To: <axmHJo52PkPPLXV8@lizhi-Precision-Tower-5810>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208002704.2542659-1-samagazaryan@google.com>
 <20261208002704.2542659-2-samagazaryan@google.com> <axmHJo52PkPPLXV8@lizhi-Precision-Tower-5810>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261213013545.3361716-1-samagazaryan@google.com>
Subject: Re: [PATCH v6 1/4] i3c: use actual_len for read transfers
From: Sam Agazaryan <samagazaryan@google.com>
To: Frank Li <Frank.li@oss.nxp.com>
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
X-CRM114-CacheID: sfid-20261212_173551_238896_5BCCF820 
X-CRM114-Status: GOOD (  16.60  )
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

On Wed, Dec 09, 2026 at 04:51:50PM +0000, Frank Li wrote:
> On Tue, Dec 08, 2026 at 12:27:01AM +0000, Sam Agazaryan wrote:
> > - * @actual_len: actual length in bytes are transferred by the controller
> > + * @actual_len: number of bytes received on a read, valid only if the
> > + *		transfer succeeded. Set by the controller driver and clamped
> > + *		to @len by the core; 0 for a write
>
> 0 for write is not what expected, suppose it should be the same as len for
> SDR. after support HDR, some target may reject some data, which may less
> than len.

Makes sense. In v7 the core will set actual_len to len for a write
before calling the controller driver, so a write that succeeds
reports len unless the driver lowers it because the target accepted
less. Reads still start at 0 and are set by the driver, and the core
still clamps actual_len to len and zeroes it on error.

svc writes 0 back to actual_len for writes today, so v7 will make it
copy actual_len back only for reads.

I'd also like I3C_IOC_XFER to return actual_len for writes, not just
reads, so userspace sees a short HDR write once a controller can
report one. Does that all match what you had in mind?

Thanks,
Sam

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

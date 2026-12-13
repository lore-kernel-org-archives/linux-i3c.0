Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCE5606A32E
	for <linux-i3c@archiver.kernel.org>; Sun, 13 Dec 2026 23:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=46OspdZy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+WUkcnH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8Vkiif2ubRa+/5iNUKDbyvSD9U341TPW9N4TPjfAl84=; b=46OspdZy7WgO5rd+e2Jwi/hQ09
	Tcx4K35VssRxQC8i3zHXPburxTi3RlNBhVP0A5yOBykEPr7LLb30r15qIw4QrA2zLZMVlS0/DWN3I
	g/PeZeW1LTaIWAiN1KMIgfHNSHko/H2ll67W6OEWfUGy+0Vdj0HkTKs4lWJ3JEH/bHhCooyAnhWX8
	AvmjziO5BfpCSOJCIukWhg/9W+QVjKhq/yEdreC5XiPVQAhbaSscvagw2wKDDbMh+BDpQp4Xj9d7H
	fLBinjhL1wbnK25CjAPvw++Wr7E7PkhJYw4PWpQ77SI2IbQvU4bpPc0ArDO0SXuJy6TMVkDCH3Vw4
	iChKVccg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcscS-00000005pVs-2HMc;
	Sun, 13 Dec 2026 23:04:40 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcscP-00000005pVI-2jGn
	for linux-i3c@lists.infradead.org;
	Sun, 13 Dec 2026 23:04:38 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso19335255e9.2
        for <linux-i3c@lists.infradead.org>; Sun, 13 Dec 2026 15:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203075; x=1797807875; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e21SmqOQ39yGvko4pc1wzPfjR1qlqptmoKhVRuHCfeo=;
        b=d+WUkcnHRX7zaq/4IFHEEjHjgoygpDGme98qcG45euJfXeaWBWPtzhyJHR6Mb/luuC
         K7vn9VXPSHkjugeMf/2JWOG4ugDaokE4qcoRAyG2fOgAUmlyzWqzF4GW59YZZW7Rtfj6
         WQruS73qcPidJa4T5WHRMvlz2BxleleX/vKTiK6P1Gm/JdIkgjSmWqdSt4wyc1JPTYqk
         88HIf4mbdNzUEmhB9nJGIXIRcmENr5fcSxA1WjrK6Jx4EQoCrUVacHRbyyg/h0TQISMx
         2WjnCeKR7I6alVfMKSWD+nGFUn3dVABWy1KYBvW3q1YMgCWmw+wFZABwjtnONtvVp9NZ
         Z52g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203075; x=1797807875;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e21SmqOQ39yGvko4pc1wzPfjR1qlqptmoKhVRuHCfeo=;
        b=Mzd+eoGySekkHiJT5UzUpKUyAyZZJm8cEkhXtm5rULmxxmz2lTit1cXSz8JfGIv+XZ
         NCq5LDSwi8hjpwwuS24roIr/UsGmCe/6y2q/PoAjH00mUnC8T7LseJ7j4mbckWuk8Hgr
         WeOgXY2g2c3F+n1DYsggIi1CdvVkj/K4qh5y/HHJy4ZAIC7WTYZoTtMq/cUpHwciFmBm
         jdririeEuMnAUZMqw5naisrZtEwAPsJzx85spbYBqmD8aUPvJKn0OuCdtrPeELz8o0Uh
         s2aoblxYvT5Yk5fC/0Zui018AJhfLO2vWJwSnexFtHO/vlX2eAFVzfX4a3FQBk5pl/YN
         14FQ==
X-Forwarded-Encrypted: i=1; AL+hErGv0O/1Y7lzIN0Osxn5K6T4hcuf3ew5HzIzgIeK+N99kptOwhWF8JfH/ZjG0O7Fm/d3fiYHo+5fh6M=@lists.infradead.org
X-Gm-Message-State: APuU4Z+nq1sxyF/NMXyfiiRi/I6q0teo/7AR75lOF41vFHPmlUlSJXUJ
	nb+tOZqtvBqahdQgHGXYnfH/Jy0pnAQziOvP8TWenS87vTFleougx2aN
X-Gm-Gg: AZFdTZc3PT8j0hpMRI8FBEvMvuUVtXIRRRX4fJyxMf/Uu0avLfMaucSg/4Cy5dec2pD
	kEKnf+vrVBql0F5vdjdnjaxwIQC5cGhASEpy6CBhBdQiE4/eSKjOW1lHJHHrm4M1ogrilgUV7bE
	GFz2V4f2L1NidtGGCL0KIrnfHxvBig+KJdszRfnnJpRmTGC0y1N9QNVXD9kgibj10s5enOymeqD
	DhJCe4Usu52jrlNcO2/hfXig7VN5gijpVbu2LGtc7ZSCXhvcXx2MiimVcYTBX38IkpkDFWdORKi
	zmeJy1Pzebb/G4amkj26LrSCEOL7WBP/lzc3ayXcefwsihp0yW99ztVu2XruC0uPoOHpd2xFSs0
	tXKDukldnfPai7izm0T++4qU0Uh0wuKCDDT1TTVdG+oqgYwgBRYEfTnrsOshWk2b/WCn0H8ZF+q
	5ogPaQ/YBF5HVDbDaZwwwGkaRoUpGw+L7JQZ+wxaO5oID5yszXKSuoDhYh318htrPBwFIODhKIJ
	hbcVNB/RpeVnXEYrE0v0A0D6a2T60dh29d4TfSLBElfagkCLEIG9AaDvsJLCvccjLElcCoOotAr
	zSlde76ECVIHEvOVraw0br87x9MjdqMiuZkL4Dof8UnpbL4e0sbQ7iDd1j9rSaMMb7BjF1I=
X-Received: by 2002:a05:600c:4e91:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc34d25218mr87882735e9.16.1797203075264;
        Sun, 13 Dec 2026 15:04:35 -0800 (PST)
Received: from ?IPv6:2001:8a0:c4c6:f00:de41:3df6:1bb3:e360? ([2001:8a0:c4c6:f00:de41:3df6:1bb3:e360])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm264575385e9.1.2026.12.13.15.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:04:34 -0800 (PST)
Message-ID: <72c5cb3c00c0970eb6c82f22dbaab540659bc1e8.camel@gmail.com>
Subject: Re: [PATCH v6 0/4] i3c: add i3cdev module to expose i3c dev in /dev
From: Vitor Soares <ivitro@gmail.com>
To: Sam Agazaryan <samagazaryan@google.com>, Alexandre Belloni
	 <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>,  Andy Shevchenko
 <andriy.shevchenko@intel.com>, Adrian Hunter <adrian.hunter@intel.com>,
 Wolfram Sang	 <wsa+renesas@sang-engineering.com>, Meagan Lloyd	
 <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
 Asutosh Pathak <asutosh.pathak@linux.intel.com>, Vitor Soares
 <vitor.soares@toradex.com>, Oleksandr Shulzhenko	
 <oleksandr.shulzhenko.viktorovych@intel.com>, Bart Van Assche	
 <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, Jorge
 Marques	 <jorge.marques@analog.com>, =?UTF-8?Q?Przemys=C5=82aw?= Gaj
 <pgaj@cadence.com>,  Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston	
 <matt@codeconstruct.com.au>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>, Jonathan
 Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,  Randy
 Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, 	netdev@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
Date: Sun, 13 Dec 2026 23:04:32 +0000
In-Reply-To: <20261208002704.2542659-1-samagazaryan@google.com>
References: <20261208002704.2542659-1-samagazaryan@google.com>
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_150437_711599_7BC08722 
X-CRM114-Status: UNSURE (   9.37  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sam,

Thanks for picking this up and carrying it this far.

On Tue, 2026-12-08 at 00:27 +0000, Sam Agazaryan wrote:
> Note to Vitor: the original i3ctransfer commit in i3c-tools has no
> Signed-off-by. If you're OK with it, could you reply with your
> Signed-off-by or Acked-by for patch 4?
> 

Sure, for patch 4:

Signed-off-by: Vitor Soares <vitor.soares@toradex.com>

On patch 2: v6 is a rework of what I posted in 2020 (new binding model,
new UAPI, most of the code), and I have not reviewed this version. I
think it should go out under your authorship (From:). Keeping my
Co-developed-by and Signed-off-by is fine with me.

Best regards,
Vitor Soares

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

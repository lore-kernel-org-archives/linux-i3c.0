Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C5E606A322
	for <linux-i3c@archiver.kernel.org>; Thu,  3 Dec 2026 10:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hJkJ75Eu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z7r6HK+O1Osa+q7UrYPbThKPYs4FWqHzTLW4rfh29nE=; b=hJkJ75EuzN8na8OEnnSpJBStk7
	Y8GEKkQDwHtCcoosZZcfBsYFpGzsXaA9P9hjyVSe6vnbEZXfAXEv0R7nwe8TbhdVOP566YfPpps/r
	6AVp/AgkPIeR2eae2ltVxppfQr4yCGdBmuMXvSOor27SheI0gcq9k+z1kNHHhDoCDQTjgTlCLgW1Y
	1/XSK6yfmSOMdlYzjpRWllnrSxiJlPUHlxaaDOTQRXmZNH+fSCgfCSlcx7Iyaqdb/74HzoTULRipR
	U5O/5ypYuoahto5MG+W+RRkLonIgSdYlXaghSUWU3Cjkn1WP4K0taN0QZsWGas0baMdE3keMw++pd
	SCxpxIqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ46k-0000000EAei-32zL;
	Thu, 03 Dec 2026 10:32:10 +0000
Received: from mail-oa1-f42.google.com ([209.85.160.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ46h-0000000EAe6-2nNC
	for linux-i3c@lists.infradead.org;
	Thu, 03 Dec 2026 10:32:09 +0000
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4d3dc583029so3145522fac.0
        for <linux-i3c@lists.infradead.org>; Thu, 03 Dec 2026 02:32:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293926; x=1796898726;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i0RzC1FSrRMrfkOK9aKDwjkE8P6UY8I82M9tV4qlS0A=;
        b=EBk91NNlvxhA2XTc2ooBMk3gjx+zAhjGZ954ZJ950TnXQynXb/AWe6+Rz1/NDM3Pyn
         FPQ9BhNjM1Ty3fUU1KRH4YFPAIy7JrrVtHW5WjRmgxqkW5UGWH1lL+hr62dtIu4/q1YC
         dH20grMDVSVx6epjQPsoz0BODbZipQIvRE+GCtxOhseX6Fc9ghlHEnOXDf4vSPKY20GA
         Ha+Kl1FjPff2YwPYYJjQ1IAYHHpybIxvgOLojJ+JTA+ClIoupDrVGhBvB4VcUdLcU6nB
         uFeRQvTx1sjhE8jjMspFv9r7KPOG1uSx290RO0palG0h9MNUqNxLmQxwON8PtBPK1uE/
         PzzA==
X-Forwarded-Encrypted: i=1; AL+hErGm7AzxEg9VUMJiuVF4cGCiut4r4qZL+3NkPMVF5qjOh/stJ2DMkXtsyY8UDx/Pf+wBevbM4i/WZ2w=@lists.infradead.org
X-Gm-Message-State: APuU4Z8UQIcC+qTTFuiS5NJS6++HAFZ/g2KdCGhbA0mgOZvVxC52HE8t
	ZpAZ0SS66vQ/pGifH9Zt0M5egBQQm8g+kNywwxle8ujkysRUeopp6jTzaissky5B
X-Gm-Gg: AZFdTZc222KmXJ+3Yw0bGa9cxaglPVFxd0ewxFRtHpksNpCBo14NnVHBlGZJ4pYyh+m
	Vu+Dj/pVz7RBs+HvmT/CiKNg265flqLEJvB3fMFfzDe3dB4wNG+GZ6NjTSwMFGJFfZ2us5hsVvh
	UMCVZIEFYFFsG0HHxqcgQusHtl8l3mgjQ4Nud+sGBm/P80JfYcyVqKHDRAqf/TrjTC5lOO1/yh4
	X/YA5akiqlKAntec4ZEKuLvFwAqlG8jGkqdWYQutd0FE0MVOhI7TR0926pocwJwpkQQVmMcYPwx
	QA0JTa0Wt/5j5cRGGl/ZT1yxBUsZWn8YvGHEjec3CEOLg+omhrYjlwWQdHPKjIpgtElR+gZ2Qo5
	h0Bf6hjc+nUzZ6jMHvTB6azMYVRtu9BLDqxpT4nzXEPzfbyWNWu/M7+UIAgXxSWa2SxpXvgmCYr
	ibCT4nYSZNClvW34zrpvd/b1BIoG7/dj0uyBArdc/LBDq91uKWL7h+87bsqwG2X9ZsR6RlxzNMg
	WvxC1Q/Gssm81Va4lwH7if28waaGmOZxXgKUezK1VcP6FEgCMuFwpTmJqrYAuFfgQ28GbA3rKAN
	XCoKmNUcuXqiVlqYGEY6tGm9wYQdM0W2L0iFiXOXunGgv5D1FwIBmGPqrJyjD2BTVQ==
X-Received: by 2002:a05:6820:350b:10b0:708:d449:478d with SMTP id 006d021491bc7-71b3957d98amr26312187eaf.74.1796293926269;
        Thu, 03 Dec 2026 02:32:06 -0800 (PST)
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com. [209.85.160.46])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380c6815sm30558127eaf.12.2026.12.03.02.32.05
        for <linux-i3c@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:32:05 -0800 (PST)
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4cde045b023so3834204fac.2
        for <linux-i3c@lists.infradead.org>; Thu, 03 Dec 2026 02:32:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGCdY+YmITa03d/DG4Sy9y64MACm9pnf1+vtoPcD+wkF2lmk/qsOD9w36Up/WzISOMZPnVV6efMRCw=@lists.infradead.org
X-Received: by 2002:a05:6102:508f:b0:7cc:174b:f7c3 with SMTP id
 ada2fe7eead31-7d739674d2fmr28027763137.30.1796293443435; Thu, 03 Dec 2026
 02:24:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com> <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
In-Reply-To: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 3 Dec 2026 11:23:52 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWGYuuaJREsN79te=qUMMxfgvCpw7DSCT27vEXMOq+3Wg@mail.gmail.com>
X-Gm-Features: Aa3M54qT18zfl4eQLR7zy5Phf2tR0JCfsL5YIQMWsxliGAxVsUR5ej5HuY0rFkY
Message-ID: <CAMuHMdWGYuuaJREsN79te=qUMMxfgvCpw7DSCT27vEXMOq+3Wg@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] pinctrl: renesas: rzg2l: Add RZ/G3L support for
 selecting I3C power source
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Linus Walleij <linusw@kernel.org>, linux-i3c@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_023207_725687_B9B874A1 
X-CRM114-Status: GOOD (  18.01  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 26 Oct 2026 at 12:37, Diogo Ivo <diogo.ivo.sx@renesas.com> wrote:
> The Renesas RZ/G3L I3C pins can be powered at either 1.8V or 1.2V.  The
> pin controller provides a register to select between these two options.
> On RZ/G3L the I3C signals are multiplexed on the P2 port pins.  Update
> the Renesas RZ/G2L pin controller driver to allow selecting the I3C
> power source on RZ/G3L SoC.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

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

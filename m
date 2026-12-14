Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03823606A31D
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 20:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ExW5NxMO;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=M/a82Kgp;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ltxh5PKQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:References:In-Reply-To:
	Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=F77jFW6l00Hi9C3RPIxnOSo2mWPm0kcRGUedx5YFto4=; b=ExW5NxMO6yD3k3nFz1R3cCYZpI
	DGKkkbh5REe1vqr4q3HDVGz9hlvbhmiTyuUATHDbMVNGsVugiy+5LJa5+ukNzSPA5SA6OnM21J/eF
	VudH/sajYdWvuPJxaoQMt2hEza0O69G1tGyQgtcBSqi86p87pEj/h3xQQbAShiYioLjFY9t3hiCSM
	Jus/pwWAucuOJzH0F09jt9OGYguUi+BnAh9HIIwyyY995OqWYVGbDzSHKMyTXQ8u83js/QFnbE43U
	TizsDMkKO/qOrqQrlfUqb9NXoUjJXTeeM/t9Re6tf2HYh/Cu2Uh4TSXxa3mX5+ZtF2MRNGJZ84NBf
	jPQk65xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCkT-00000008rAD-3058;
	Mon, 14 Dec 2026 20:34:17 +0000
Received: from flow-b1-smtp.messagingengine.com ([202.12.124.136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCkR-00000008r8k-10eE
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 20:34:16 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 300791307CEA
	for <linux-i3c@lists.infradead.org>; Mon, 14 Dec 2026 15:34:09 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 15:34:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797280447;
	 x=1797284047; bh=BhCzGvsb1WIq+dP9ihgxyUztXDjf9fSnWcjxXitxISY=; b=
	M/a82KgpvoPcJPGpG921OYxW9WsMFRcEA7XPCFpiJdjgEQYrWKUCvnlyj4Vy8Yli
	IriwR7GEnyRwloZLcVfI6aMWeDg3vzjXajzMXh2zbNfWJ9vclJxmTNnF0ALarbz3
	PptPIvGcj8pXzjTizBUhe+6PxTRsxrAbObPnFiw7fWkRUO+C8TlyP/epmAv5xMCm
	NXH/12eTh6E9jhU0tT0sz2TGl6YyUQDCP8AcuCHpeXUG8AwicToO4emE3WiROzRu
	bBAFsd1FyyMDMYn8xilCeC4FjWMajgDY9L+U9HtVGoLWku2KDI0jyw/eyrSVHxl5
	atg1FnvurL23d1NZnt5WjQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797280447; x=
	1797284047; bh=BhCzGvsb1WIq+dP9ihgxyUztXDjf9fSnWcjxXitxISY=; b=l
	txh5PKQgBGv4UMLEMe+LNBFeXoMwOGEGgER/Ua8lSseP+dYSkrurYrgURg0Qe0nn
	sMGq6xVDSrIDtLZEfrchrd1HnxDooThyWytFrDkF0EysHGu/nb0Ehmjr99UPXJ3G
	5KB+bmpsbQtOmMceAoJSYetp2nM0cOYFHHcZ9BAWDR7PE2oz2SA8UuvIRqecUMIv
	X5YBLiPSTv5IWR1RUykMux4YUHPalXGM+MnrNFk9O7yp2iHiRWVbzjowu/U3U2KC
	wtkUQXYb+xx6BZ4YML1IBBi7Ccy8pbDkZM6cMSvzvMebPc1goYYI0x3mtOfBfjZ3
	Eejl+t/HG7k9suG0Lhirw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797280447; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWkzY0BsaXN0cy5pbmZyYWRlYWQub3JnPg==;
	s=fm1:rsa-sha256:Gv3H4VHpnPi5CyfADOfA+eD8sjvup0j7tb5LltOmLNCWOni
	3eqWObFTahI2mfIcMs5Sp4J645MGY647ifKb1N8Dn2YbHHlI5DuJDIeyQWzZmyrG
	RGzeBIDu/Pb7qlJ7kRri5zE832hU/BwY0idOY2dfU6rUbuD390KivFRiz+ndrLp6
	BoV7SCwOVXRQGs5GtJyXhsiszoIH86B12W9nLeiGGOwTPdnsUkIUI7IKAXab6nn+
	n4cS2mZPOqbYS8DQGG66v8p4O356Jk/H3MYCmfsPD+09q5tAy2oYDzZeMsqV5tn+
	CQIU6KuKZPlP60e60UmAZtbLrNy/Pwxti77ozyw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:n5PVK9TRDgXE3/N0+OOnoCeFPEf7SWnOB2k5L1q7f34=:BaCovx/r9l0gY5UODowNWx/EzKPG6EK35fC8OfoxkaY=;
X-ME-Sender: <xms:ulIga1nBCW76Z7PcmLmhcbeYkSQgkgXSfwb91BWhpkAtii-mvIR5xQ>
    <xme:ulIga7oceOU-aZGNZc86oX3OVzWvictxX5sS5JX5RcNNrL-j6TMf0nhoxOr1rkLIC
    ep5ON1w79oAA_r610HZcvuxyeBFDr1yKeqFJEAXC3Df09GYeSi7uXXP>
X-ME-Proxy-Cause: dmFkZTGr7X5Erss2Li8M7PoHKcAPmOkjgbb+XPuz1LQmrYtpmSWXfGw0tNedEFpnCZX+iI
    WQpzph4HSQFbasunuY6lesXMvVk3CGDyHHf82fvl69rbdwxhuCqRjHDSUpULMN5eWQUmqJ
    F/oF+OSWnlre0GP8xmrNQIKTs+VbbgcRUWxK/gkH+O27laMNSLpfJM02tLlEy8awcYaBo9
    dl9P4kiJfB+0bGYkNAbo5Wgld4zh5N48B3tkZ6wm03NO+IQp+IEUC+1SVgPTAYB2wANP5q
    Q3YYpSMTn6BrafjdUq9PEpLQrwnybFjqi3GcsJjYO9SeA0XGPDWFKsFCqGo+sIBQXWLYYr
    S7fcr3NNWj1gvGMQ3wJQgFmcpMjehILrU/3ZZT2tsikI76teK+iJjfjEaHb7BddDI/TFlq
    /JCoKxmI31ZcZ3iF3544qEIE5585STxziaRkAx+jyV7YZAKlYyHBRG9IOVQb1kbXPKCnHb
    k1wm+kDAVIgPylIN85ppY4KMDDF93O9yYz9UlQyk1aEtdV9hQNwDSfYj4RYU1PmgTVcA08
    hQfTo1/+ecXO9V+WQSfVFSmYEwgJT+Avzb3YwMm36kWweSsof+jhlOtUJUVl6AR06nwBDt
    uepLAzQId7eQZsJp4+rYMn83a3bVODqbV03Hmn71B1KSQBW4vxcgdDhZ91NA
X-ME-Proxy: <xmx:vFIga2C5cE36Orqa0QJVUFvfABj-YdhdNvEXHAO_ejJs-UOcohfepw>
    <xmx:vFIga1fjl3F16sUjDgWjA0MLFozMJkdXwZTXZQlNAbghifDiNo7-Ig>
    <xmx:vFIga90loFvToFHTlMciAT1qOokkIc_XsVn0lDXkFvxSm-TYLGfZzw>
    <xmx:vFIga0hjkoRtjwxoPifkdacNeMOZAF3fY2huOx0d4kafgBawtIgyIA>
    <xmx:vlIga5sUXbtv8uYJ2e6t0GRIn-zKqmd_FpeDfbid-E8oQeVnD8TtBUip>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 78D4AF8009C; Mon, 14 Dec 2026 15:34:02 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 21:33:46 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Frank Li" <Frank.li@oss.nxp.com>
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>,
 "Diogo Ivo" <diogo.ivo.sx@renesas.com>,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>,
 "Frank Li" <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
 linux-renesas-soc@vger.kernel.org
Message-Id: <3e72681f-d966-4e7a-91ef-72a47ca94c9b@app.fastmail.com>
In-Reply-To: <ayBLFlqzk9tvExWN@lizhi-Precision-Tower-5810>
References: <7218b03901dea6ddb0a3258c38e9f68efeee938e.1797258421.git.geert+renesas@glider.be>
 <ayBLFlqzk9tvExWN@lizhi-Precision-Tower-5810>
Subject: Re: [PATCH] i3c: Make bus rate constants unsigned long
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_123415_463680_2EC49F52 
X-CRM114-Status: GOOD (  20.69  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank,

On Mon, Dec 14, 2026, at 21:01, Frank Li wrote:
> On Mon, Dec 14, 2026 at 03:30:13PM +0100, Geert Uytterhoeven wrote:
>> From: Geert Uytterhoeven <geert+renesas@glider.be>
>>
>> Generic clock rates, i3c_bus.scl_rate.i3c, and i3c_bus.scl_rate.i2c all
>> have type "unsigned long".  Hence add "UL"-suffixes to all definitions
>> denoting I3C bus rate constants, to make them "unsigned long", too.
>
> Any error report without UL?

No, I was a bit surprised not getting an error when dropping
either the UL suffix or the min_t cast...

> according to
>
> commit 80fcac55385ccb710d33a20dc1caaef29bd5a921
> Author: David Laight <David.Laight@ACULAB.COM>
> Date:   Mon Sep 18 08:16:30 2023 +0000
>
>     minmax: add umin(a, b) and umax(a, b)
>
> Patch 5 (rewritted for v4) allows comparisons of unsigned values against
>     non-negative constant integer expressions.  This makes
>     min(unsigned_int_var, 4) be ok.

Ah, that explains it.

>> Replace the related unneeded use of min_t(unsigned long, ...) by min().

So min_t() was unneeded before.

>> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
>> ---
>>  drivers/i3c/master/renesas-i3c.c | 4 ++--
>>  include/linux/i3c/master.h       | 8 ++++----
>>  2 files changed, 6 insertions(+), 6 deletions(-)
>>
>> diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
>> index c473cc99d270a842..793d295859a24228 100644
>> --- a/drivers/i3c/master/renesas-i3c.c
>> +++ b/drivers/i3c/master/renesas-i3c.c
>> @@ -603,8 +603,8 @@ static int renesas_i3c_bus_init(struct i3c_master_controller *m)
>>  	 */
>>  	i2c_total_ticks = DIV_ROUND_UP(i3c->rate,
>>  				       bus->scl_rate.i2c ?:
>> -				       min_t(unsigned long, bus->scl_rate.i3c,
>> -					     I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE));
>> +				       min(bus->scl_rate.i3c,
>> +					   I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE));
>>  	i3c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i3c);
>>
>>  	i2c_parse_fw_timings(&m->dev, &t, true);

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

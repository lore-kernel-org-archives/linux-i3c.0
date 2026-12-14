Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84086606A33C
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 20:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TFl3IuSk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BuebtJ2/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rvCDuj7vhTG3UY86M3jGdqOnuWyrQaX3LVyYSD0soSY=; b=TFl3IuSksvY4Q6nv+Ur0vK3GUe
	wQK7OMyJrPYEHSpYLvQlpJeJx4/YaD5KLr6bbf/YRx1hmUEqctbrBU1mL2sedE2PJXsoixgh1GYR+
	owt3Tj0Pw+P232R1ACXMzeoInGpqPB8kkn5eZirlD4kvwQKI03GLiehThkDwQdG2VMnRpqBMIRtYG
	cTAIEFpMxi20DrvYRh//YEySPYivpyu/lF36nf0j+WEIoDwhDcS0gygwYgfbiJCpsvsW8MqQuEpRW
	WWr6X3qbZfiYc11w2ACfVB9Ufx5+2j+c6TPGbwql/1b51RTA9gNdgv/W5SnnxKyBuBpIsLMEhTYpd
	s8NVwPyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCEw-00000008nWC-1DZc;
	Mon, 14 Dec 2026 20:01:42 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCEt-00000008nUx-1qgL
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 20:01:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FB68nI4Jf0UiwYcb2/9eaWr4hpjVIPePLJs9mRL+0OvC8QssQiCfEAje83tI72pMN5AJrM0FzVuYytggOZ7+eguy6ICQsoctUkrRBGfCgyW8/ORggRiDgL+uXDxRK9pO2gfNx6CM2tGNFq032J9ezKiA1b4tqmJclF0YAZiAfeHo2eBfZlHV6fyNKx//UIabwpS9DKICExUoZcU1+Sh6+H+fwa8rZDErt9T0eH0g4ZryvTL7dpcVsAJAOhnKcuiUm7nPlHG1TMNO4Qi8iOhZvTqi8aKOIJT7Z8c5JSHpj+kRRgZy9OspMA3t5i6D1vjTuyZ2z2evRByDXHwY3M6eZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FaM6MPJjwihutxccGfpzd1p2xCWVH83biJq9V9xbJTg=;
 b=y4L/h9K6HuQ2Df6AgDMXJh2PPoJtK7kQkrzrdZx3LLVj3un0rAWbtfIXM01vyCwNwbqjVgbzDjd9jafNAA30a2PFls2tZmXN83r9xgotBZxUYrLEWvp4US2GPoCQHn3W0f0cZarNYGXH/r66UROp825yU6ry5ubkml41NKGA/qUCfFhlXg3LbTcLabxNfHkJh48qEern+S/7C9YO4eWT/SfXZsE1PuSS/iJfPFQBzM7bF+52NBC4NVdz09lnJWuoQEBCWSiNfgYkVLvrzaY3kbX4X7hY3ZZocW7foBBRzBlb159vTqIULaiaUFEE4V/zNl5HzNVDBF6KDNwC0lHauA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FaM6MPJjwihutxccGfpzd1p2xCWVH83biJq9V9xbJTg=;
 b=BuebtJ2/nIMqcx4zkHzpEfZPrF1LNzt4gFdikJ4KJuG8Eikz825OBZ+x6OGThdmgZiRz4my0bHsFBYPHjp8EldXCxeue7HvF8i8Bw37NA7atd4b4P2rOWTNRPQoUtAKU/ybqeCt/MLZKtA1KHFsKSgQC3P/1MWhlwqFqt0qdDG/cA7+sr+E8AeDEykif4TIKy5aQnBmUQm49sLzPEOQ99u+/GVhK7Ts34yESxrb827AEtjCVg1Ye2M/rOzdiPBUUZHCcRSyud9RAA6EzwNLQ9gbFsQ0qsfisreejVGFVdZJ5Z7GKdOwo6268IZpN0GCjKOV28L8Brk15ntcv38OSIg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB12032.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 20:01:33 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 20:01:33 +0000
Date: Mon, 14 Dec 2026 15:01:26 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Diogo Ivo <diogo.ivo.sx@renesas.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH] i3c: Make bus rate constants unsigned long
Message-ID: <ayBLFlqzk9tvExWN@lizhi-Precision-Tower-5810>
References: <7218b03901dea6ddb0a3258c38e9f68efeee938e.1797258421.git.geert+renesas@glider.be>
Content-Disposition: inline
In-Reply-To: <7218b03901dea6ddb0a3258c38e9f68efeee938e.1797258421.git.geert+renesas@glider.be>
X-ClientProxiedBy: PH8PR02CA0017.namprd02.prod.outlook.com
 (2603:10b6:510:2d0::20) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB12032:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2bc37801-7a2a-4358-9d8f-cd49ea73ade3
request-id: 09b8e9fb-411f-4411-daa3-08df5a1d0d46
X-MS-Office365-Filtering-Correlation-Id: 09b8e9fb-411f-4411-daa3-08df5a1d0d46
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|19092799006|366016|18002099003|22082099003|10067099003|261021121427099003|261028144727099003|261022105027099003|261021123027099003|261026140227099003|261102123227099003|261009223027099003|261009221227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: tMKCJJiYB0NMr7km/IcKDGrCfB+NZxJ/T+WIceLb14S1d+oQZ9T7vMmyDiArHlvq9RHQqA+GGr+HRVcMJcObSk5azsB3hYsBYQ3lmnmKB5AxoNorgi/y2QUyzIh2nLQkh1Ncrrpr3CQugeRrsCo1nTpy6OHeSIovtRMK1kbO4gRl8t1xEH8DxZmB2QLEGzmlCc2m+Who32XI/+JJoLFcpi6l6KtjILlt2IY5KXW/SskxcYBGuGjqUaqF+rkFEdNDbz9e4OSQoxqDyZmGOW6YsgVugQ/JaXnB9lqHdCJ4Txq/gRbrtW43nw+F7W1Txe4WNTF2ZGctvvmhXpBNCc1ErQR/R4BkDwTo0umb1AO1NxkZZ21s/TImK5OI+4wh40lA9viRIBvbfVXziNNoyA6eUmu6SiLKQVEQ93fJsErhD20iuDatNAyaljIoTnkdgMA1WlRZLPlnhLjj0rpX4TPmF5TR6pVltrmlL4HDiPvkOyS6ssV96CBMPBgexothdSEM5jPf+h6lG4QF+6q5HRnsEADkr7OPVXA/Wkh/v2i/o1T1e5QkJRsdlNPZBxlVrD9SFETkqOlv8YLYi5X56gVcViiaQQhE69RpBfNvwX3wQk5CIo1GHMb6P12pWOKidWR5GpE6S9Drn5bUI32lihDiimMvs+dq16QM2dI/E5uFskQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(19092799006)(366016)(18002099003)(22082099003)(10067099003)(261021121427099003)(261028144727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261102123227099003)(261009223027099003)(261009221227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?takVqIcqI0JZ9STxkwm0sUJSouBX2ODozWn6pBDXTvymvTMiNRTy418Mhtp3?=
 =?us-ascii?Q?A6eORyafIp9eQB0Z5SSVdY9dAIINGFgBORPZfN6hs4TDrtzT8S0tii12+hTb?=
 =?us-ascii?Q?cHfvB/kmn+xTYypFxKkzxB37nJPJB01toxWP32OaBnQWV0kBqTGTj/jy+TJS?=
 =?us-ascii?Q?OT22aIXQ1vq2A70hk/0JFBmnL5IXaFJr1J7M/BWy67j0OuT0bnFVR6U6xoW4?=
 =?us-ascii?Q?eGSbqM/tJn3eTDkrms31ImwgC728N/CQoJcLNxQgrPvKo0QPBHEB1OwQUSOk?=
 =?us-ascii?Q?Fq50S0VTVuAehwJmnqjKdwwL4OWNTnDxqOjvVu8shSgOIfGyRaQbVUexPm9j?=
 =?us-ascii?Q?fZcqqj5glwL+jlRMAhRLnBv6+psgVTEkIKqmTRDLjfx6JUpCSnPoe84bnVE2?=
 =?us-ascii?Q?mBVN5rEv1J74hydLyAtg/jEF0Hd3SqvcCPhoThcibBjJYnZouONTEkv9zd6j?=
 =?us-ascii?Q?y86haqwqDmP+FqrlCHCTseDes0e875MZZu3D7wp3jwFi4MRYwZK+nf6HMTI6?=
 =?us-ascii?Q?a1HqTWd0L8v6EWsB4y9MM63YGd3HtynoSB7KrHITDJzk70qLkCRFrhP4QE36?=
 =?us-ascii?Q?fxY2PvuRJx7dbRVk7IY7p3ixAP8zkayeTrjYIZsZHfpI+yFpnk3tHaTS67my?=
 =?us-ascii?Q?NJvYtHtEhSJ3irYajlEIvd3ljwo2d9Xupa9LnUVg8rO4kSySSyLOHJLVBgWY?=
 =?us-ascii?Q?k/GYC/jtTLfKGLbG647xNa1vGEIkIOdtjnd10mQnrSY7KelOxOMYfIxQKXJQ?=
 =?us-ascii?Q?7j5C2n6tvYjJWoG8fVjhkPbabgIvQ7f56A7byWESmfwf7aEvbEd7sKKITv8L?=
 =?us-ascii?Q?dJwGK1IxFIUlPowRyKoSZdbvGDcGNgT0fVqcdcFWT+qvalLUKX8Q0cZoHO1T?=
 =?us-ascii?Q?PicW4vc6HeaVxNyx8ux9IL7Cwq3AwL4My/nxgxeBBdNYhk6ikuJLandVwlzy?=
 =?us-ascii?Q?mO5LpfTXzBOGpn6rADoQr35PNnCsRCpVinU+Ecc5A1vi0BN+Zioi8EknvHVQ?=
 =?us-ascii?Q?jF0UmfVtkDn7VNLA95seUw1xCbPQ2mf2VuPNgfumpjxgCoPuQ5D1cJ0ZMOzO?=
 =?us-ascii?Q?WbKN2wZb/AIPRey1UGSwXqwmT8Du+yQwUD5GKAYA8TIO0cRLQZrO6P0Wifzh?=
 =?us-ascii?Q?Svwm6xmrZFfSUec4JiDT52OMe/RH/9BM58Cfu/BxDoRxEwAcqZFvvTxR2GX9?=
 =?us-ascii?Q?rVNvFr2/12R0fIpbRnKEU5H2i7m2tq6Jyj6Z820ebvdcMGTYSnYK9GYhSvsV?=
 =?us-ascii?Q?FBnW17mfxMkXhe8mr7Wagkeed+U0AwfMxzRSnGj9zhUIP+9h+9Tj0HwPHX7g?=
 =?us-ascii?Q?0mvpgmqJArD9xuaZisgXTtGcfR1b7uohVptluI6COSL6DQesxJANUQAaSLfo?=
 =?us-ascii?Q?CTl6BRIhq9mcAyYgvxm0nUk4pZG6U1FrWSLCSDhXSMsTjB/CjOMjHz0b8jjJ?=
 =?us-ascii?Q?kSpekfRtWlYhTnoy1yHXuf8k3i9uMgUnJ23vrct9aP9PgE0sweDJ5zgZJrk6?=
 =?us-ascii?Q?QaTosX5ni6S+KIod4suMyzvLjwgjXaL5Y8xJYiR6CrfcE1apEqscqGBJFrUr?=
 =?us-ascii?Q?MqPpCVNfQ0URS8IoMmRfcxG+/GuArYG+4FZ5dxgH0a7/HadXi9p+cM0bnHo4?=
 =?us-ascii?Q?sGf8VoR+uj3YDHX6OKMTziJyzZxdluInxlsrEy5KZKagYuvOYUlC/P/2M0w9?=
 =?us-ascii?Q?+IZ0S46JjrRASH99O57RBTCedSblLcjE4vXEGBkl+ukS5uUNf7ptvzhV/ETT?=
 =?us-ascii?Q?LqI1myYXqjF53TPi+oKbMkcC6QmZlvCsw/YPGouL3qQY7yLJD/lr?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09b8e9fb-411f-4411-daa3-08df5a1d0d46
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:01:33.5830
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YZYDmpB6FA9lxcMJMp3PCrZFDsx2sDotF7GAssCLcrksMYilA16nMGcGX3WHpajjAi+ddlomJPtVCovvIzLZxb2UHm+PFUJFaXNLEN55WsJNflBQPWy4PZEUmSFwllEI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_120139_486559_37959E84 
X-CRM114-Status: GOOD (  14.98  )
X-Spam-Score: 0.0 (/)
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

On Mon, Dec 14, 2026 at 03:30:13PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
>
> Generic clock rates, i3c_bus.scl_rate.i3c, and i3c_bus.scl_rate.i2c all
> have type "unsigned long".  Hence add "UL"-suffixes to all definitions
> denoting I3C bus rate constants, to make them "unsigned long", too.

Any error report without UL?

according to

commit 80fcac55385ccb710d33a20dc1caaef29bd5a921
Author: David Laight <David.Laight@ACULAB.COM>
Date:   Mon Sep 18 08:16:30 2023 +0000

    minmax: add umin(a, b) and umax(a, b)

Patch 5 (rewritted for v4) allows comparisons of unsigned values against
    non-negative constant integer expressions.  This makes
    min(unsigned_int_var, 4) be ok.

Frank
>
> Replace the related unneeded use of min_t(unsigned long, ...) by min().
>
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> ---
>  drivers/i3c/master/renesas-i3c.c | 4 ++--
>  include/linux/i3c/master.h       | 8 ++++----
>  2 files changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
> index c473cc99d270a842..793d295859a24228 100644
> --- a/drivers/i3c/master/renesas-i3c.c
> +++ b/drivers/i3c/master/renesas-i3c.c
> @@ -603,8 +603,8 @@ static int renesas_i3c_bus_init(struct i3c_master_controller *m)
>  	 */
>  	i2c_total_ticks = DIV_ROUND_UP(i3c->rate,
>  				       bus->scl_rate.i2c ?:
> -				       min_t(unsigned long, bus->scl_rate.i3c,
> -					     I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE));
> +				       min(bus->scl_rate.i3c,
> +					   I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE));
>  	i3c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i3c);
>
>  	i2c_parse_fw_timings(&m->dev, &t, true);
> diff --git a/include/linux/i3c/master.h b/include/linux/i3c/master.h
> index d58070a72a49600f..19533472a51ecf43 100644
> --- a/include/linux/i3c/master.h
> +++ b/include/linux/i3c/master.h
> @@ -263,10 +263,10 @@ struct i3c_device {
>  #define I3C_BUS_MAX_DEVS		11
>
>  /* Taken from the I3C Spec V1.1.1, chapter 6.2. "Timing specification" */
> -#define I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE	1000000
> -#define I3C_BUS_I2C_FM_SCL_MAX_RATE		400000
> -#define I3C_BUS_I3C_SCL_MAX_RATE	12900000
> -#define I3C_BUS_I3C_SCL_TYP_RATE	12500000
> +#define I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE	1000000UL
> +#define I3C_BUS_I2C_FM_SCL_MAX_RATE		400000UL
> +#define I3C_BUS_I3C_SCL_MAX_RATE	12900000UL
> +#define I3C_BUS_I3C_SCL_TYP_RATE	12500000UL
>  #define I3C_BUS_TAVAL_MIN_NS		1000
>  #define I3C_BUS_TBUF_MIXED_FM_MIN_NS	1300
>  #define I3C_BUS_THIGH_MIXED_MAX_NS	41
> --
> 2.43.0
>

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

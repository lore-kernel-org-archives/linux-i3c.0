Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 986F3606A684
	for <linux-i3c@archiver.kernel.org>; Fri, 18 Dec 2026 16:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yVI/YRgq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LP1JxMxw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/XCo0EGAKedVIOPGH5ORCHKCH/cZd3Cy/HHPk3/sQCQ=; b=yVI/YRgqQSIlCqGaZGbDpYkJZY
	34kpQcT94Td6/YFzj2csQ9WLtDj/6owmdBC/QbRP/fH9K3L/tFv2s0lknykxGsQl0guGSITeyhvdp
	8HNXGHNzM3PEWC94ef3kKI3sOxV/FVXrzOgcp5GUob5dYLoWw+QRGl309RUj1IkhtAqyWadxOS/M8
	/rmutrXD8RyHYoys43Nq544CMyz0ap7lQCH7XJEYhibhwPdFvNDpeBZ0xR1Xw+asfzr0yMPkQC8am
	dPUeMdToPrT1zXId7wsTnnaH8SswGY5UfIz7GwPMtVHV2yTSVWdPlYe5yNJ0WvtypQmxL8Hr76WVl
	m74Llj8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeb6E-00000003D2J-1MCN;
	Fri, 18 Dec 2026 16:46:31 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeb6B-00000003D1k-0SN1
	for linux-i3c@lists.infradead.org;
	Fri, 18 Dec 2026 16:46:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ClZD6mpte65odRTKzwTvFI0W8ROWvMXzv9Bq7tpmudkQKUIl9aMRHZAC2RFljBFf8u3l3SM1ba6L70WCewCB3nt46zpbOgd17Q2Y4gNoOav133vCZwalFrJb9XJlfIe7/C6FmtoVjU78+MjeDEO12RLWoXA8I0mg9fVlj2rcEMw26Iq2c1FIqblYVqyLrVbRYZ8gQ70A5YheDQJGKo/deDntK71/EHZEm8jHz7XE6o7mwiJWfMGvmFVu5Q1RRSUV2PUGxANBZXN3ez2SzGV3Rz+arHzY6fCmRKvP9ns8G/oGzAVamaToGZzorCtYCp8GDtbqOl5TxUFDOSupRTx6EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ka4SZ2XoKTTsgTolFKKI2mjVmVH4lSOsO3Jvhy6BbCw=;
 b=r2O0ngNut9QlhtuYYcnYc18i5oNraK6i1ssU10RZv0bDLDAR+V3B8zU6zSX25YN1VeR8aqA+8754y6Qtb4zP7mAsjjQKwFMiX6cz43Wgk98oIpV4EsaaFsUekEAAXZUn3m2iysYTeRx0MryUvdWmnNeFzNITYqJuKhm3y2ZZyzYIVJzkG2bnh+jbSHUy5lv35xISa5PetTDTZsNFAbtnQyIJYVCL4BxwpQp9c976T2bzz5OAKcWhsvSZHW+Nf1h/s+GuI9V+XYe8XkzepnDGAKPIySV6FIm70vNL7Yy3hMhJOKWFPATiJVEjhNiNIBmXhWhvocFEx0eO6BHsOoEN+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ka4SZ2XoKTTsgTolFKKI2mjVmVH4lSOsO3Jvhy6BbCw=;
 b=LP1JxMxwef2DJnl/nFzVi0w5dOcJHwCr6UYi/TCgSYfwBD9efqjwv0CrExRpgJrVS3y1XQ51wOemRngpkwoAUdphsJO/DnabAeWfhh9DNDQiRWYr8TgzIzaXqZpy1JfAvvOLvTvqMd+05sX7pFmXHf3bzPOcnq0eKKz+JN++aBfb86RQMadgZhC1qh3I4+DpnBdbzRvfc0aKAB1TaWCCGSje4K1SfOmVvPrsiKtIqZVzFIJB1XGdtPs2QZ3lRwrFfUSzAcIRIDizk6KiIgfeGlYTydWe5m/uvpvjdtSrxq3NuhQCUkLF7XVmMlZuyI3MojQyP3OoE/SELks6yiHNMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA3PR04MB11249.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 16:46:21 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 16:46:21 +0000
Date: Fri, 18 Dec 2026 11:46:15 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: linux-kernel@vger.kernel.org, linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com, broonie@kernel.org,
	mfd@lists.linux.dev, lee@kernel.org, Frank.Li@nxp.com,
	lgirdwood@gmail.com, vikash.bansal@nxp.com, priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com
Subject: Re: [PATCH v24 08/11] mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c
 hub and on-die regulator
Message-ID: <ayVjV-UmWT-yBPTR@lizhi-Precision-Tower-5810>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-9-lakshay.piplani@nxp.com>
Content-Disposition: inline
In-Reply-To: <20261218065004.3915317-9-lakshay.piplani@nxp.com>
X-ClientProxiedBy: CPCP307CA0012.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::13)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA3PR04MB11249:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3d5a665f-7db8-44fa-b657-998cffa05c0a
request-id: 83594452-2b45-4324-a834-08df5d267224
X-MS-Office365-Filtering-Correlation-Id: 83594452-2b45-4324-a834-08df5d267224
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|19092799006|10067099003|6133799003|4143699003|11063799006|22082099003|18002099003|56012099006|261009223027099003|261026121527099003|261102123227099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: HS7V+YZaVHimT9+svxTMjdTiHfXxf1XzEoAGBMKAE3OLjSezMO7ru5XUeI+rroB1KNSRXDjr1cXvV6iJ1nvC+wM08xr2l/VkXYBeMT/bJRsUT7p5VctF5rHfECp1UtPjDrYnKMkuYPgUn1LltFJ30fjwohUK+6QFz1c8SuMS3fA5ILvh7YT8Fh7XlhnQNT5u1u65kUxH77n7xWY6aI/BHUf+UoFRowJmeXCN+KxSEwJE93/+lMsHGRjq+4V+LGlRGBjWUQnLSMzt+9ASOxIxHJcd7Z71Yrf0X2uPYgKxK4ww/iwpVekEf77YuDQ6LJBgjokjlMuR2o9UW8r4QzRolsG1a5L7VGW/4gPmLFzsqtUoxrTJb6YX1PMscdriTlgc+aqpaWT+prvyvru0Dsod57K/wHFRdMBx/vb4ZP0ETKMrXhHGT1iJugHIJgA2Q1Maib62PQef7GVnbqbMo+HPyFZcdbzHLNJNSvNFVeCC9sQYA5ydSlgqg9ncIlTW3yp5qRRQrbkYWNVKBDQTqdP7jKjeBktwYLdVV8AhX99bCuoBW2qavJUhcrrzPA+Umnt59fHn87taIvlVK+gnnbhLZoOwWuHQ7l/8i0tR4DD6pWzDy9/cgSJxBIsbvpYiHO7mXyy0Lp6UT5pDmTaxXYfkw56BZDbUb5wr9Xq+6J1vXjw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(19092799006)(10067099003)(6133799003)(4143699003)(11063799006)(22082099003)(18002099003)(56012099006)(261009223027099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BXCdDxHFoaSXdvtNC9lVLC/Xz5FMuV3O5SUS3V69wfzYPThMSRZFteZaEatu?=
 =?us-ascii?Q?IzBovAuFdJl8Bi4epDyUlP9yhXMHHwYRAXjb5bZTlyzINYGEtgrEPx3S5re+?=
 =?us-ascii?Q?b2tfIQgyadEY4NxOI7NpywtgYvJYtdv9nrnt0KHJ8y2cTz+iig+DLbrrSufk?=
 =?us-ascii?Q?Y1Yvaz8rzwsgUTcum0teOIPVbq5sP1fuuoSX2OlnDeC4Ku+dMMliXo+tU+SS?=
 =?us-ascii?Q?cC3VkZdh2zKOnNfthOk1WgsKCKc+o1jaisYW9LrMb6HaaH891stwDuZFeZp0?=
 =?us-ascii?Q?hZtkZ07vT0LvQxZ1s/ymDkP7Uxc5WVgf7SRBlTIdzF8DVO24rvBCx0ltB0pd?=
 =?us-ascii?Q?Fcu49pxOZu3Qgo8WCdKZu7SkCCGNVJv4UBTuy/clpXBeMzAKZG4Tzi2MZG9s?=
 =?us-ascii?Q?KbpALyDZ/GsPdAd1TZiFiP3GRR9lSXeXa/dD8xt3nHctMPMchgql2kV33sam?=
 =?us-ascii?Q?0Giadw9fH25gxCXDhGQ+sB3OMrlOiOZavKzy5ntMlgn8wctaCbc25WPIwAeW?=
 =?us-ascii?Q?Tw1lFM+qniJ0fw2mt71og0/2GcQL3eH6NtAUc8TKgwGjRF+xzUzwXjztYanv?=
 =?us-ascii?Q?QbhSlugltFg+bYIMYYKH4go2jwq1mDrPgzTs15Lc/LvBmx8rzst2i7LO/gb/?=
 =?us-ascii?Q?up9qmP6s1i5vwQjf75xWklhRFvzYYhLqDlwiceO+Z6vV01MQ11HDotF1nuhq?=
 =?us-ascii?Q?xsZj8HIbEnGupBcjknVyCfAeBJu3DIkbDgbHeptxFb7k7QuH1xZQssOeQsCv?=
 =?us-ascii?Q?Ad7zqWLn+cyHJ0EMktFx8+jKBc71akB+vFDBxw19EdO/tdUC2en0/Eu4wi4C?=
 =?us-ascii?Q?yAt82drL6B7wKXlzQ++kgKlCUZzm1KY+eZ4MclmmoldGT6wGqA7D3aH1anYc?=
 =?us-ascii?Q?qlbGGam5xER14Ow0LyNSgNENUM58ermaHs3K1JYDeJva7Fcz5qt5XUxmSGi6?=
 =?us-ascii?Q?SGBB416k5fdBrmygI7syFxGdO5gj/c1hk1VRJMGmb2k0P5LxUO2kkYL6Ibmi?=
 =?us-ascii?Q?BSCpxBMQNBH+13Ej+d+RjywWjVw93aqHHttm+uTYBHNcKQfZGKV+b1iC1oV4?=
 =?us-ascii?Q?HBpGXy7dhe0vk1wbjzl+aoh/VGGS16bvmIa3vr0cwKoOAL5jKFA3ozI3F+4H?=
 =?us-ascii?Q?BssqoLysSRX3UyxdS+uBTuor2k+hbW6P59v1ujr+jCxWCnxpZov1ThHFzgEB?=
 =?us-ascii?Q?OeYGFiW94u5+Whf10P0wqFew9o+adt205EkERgA02BgLY38MVw0EaL3VdHCN?=
 =?us-ascii?Q?M8gt7l3H5VbfRfNbN216kaLaEvLoHXoN72HKOUwKfkxBkjGQGBMh5kZWnlyD?=
 =?us-ascii?Q?dAfOqUr5ImYk8Fi3AnobfKFvphsi+MQs25ykpTvI5yKDy4aVpAbDhE76kQcb?=
 =?us-ascii?Q?i2Lxx+ymnOEIuhRpyY/2VcNpLiBReCS/CBLENoYXte9yaAX8CqkKM3py/AT6?=
 =?us-ascii?Q?HiPjmUx7phb5YjBwv5GiSn4bTYvwfG5HYY8N7zhI/1mMCN10jRwIlMj9tYXV?=
 =?us-ascii?Q?vcOwN8WCig5rw5O+T8C2sLVv/44IF0MOln0KgvuEQgxpNkelPtpiu2jpcij+?=
 =?us-ascii?Q?2FduwuI4Zf1SYoR4+iy28NIl3uJKFCVrSullzGwhFqOi4BpNrsn+bJcyROX8?=
 =?us-ascii?Q?p8ICEgZPFdnj4taeKHFK5BknrCm1dMOL+CR7Ae/qkYpBiE8G8phK1hyBFg8h?=
 =?us-ascii?Q?Ji/+cCCHOlX6QhtwX/4d7YalCxqNCKz6XIMHZp0srUOlYvpBQ6DHUNKDThlh?=
 =?us-ascii?Q?0Nb6YKqXo+jcm4vIwmdJHSfiR2S684AIOMCbcu/spHglXCXmEah/?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 83594452-2b45-4324-a834-08df5d267224
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:46:21.6626
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: epqLYaRa08UR3GdcqaFFCCKS9L7IJ1CnMokM64esuJTA2ZQggjXo6kZoqWjwBUyNPb570qzRGNktUj8iCHu91nZY97EuqMxyajQkAEZtUEMlhKFAOW1agO58pphJ4GO8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3PR04MB11249
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_084627_160579_6683C6D7 
X-CRM114-Status: GOOD (  17.31  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 12:20:01PM +0530, Lakshay Piplani wrote:
> From: Aman Kumar Pandey <aman.kumarpandey@nxp.com>
>
> Add core MFD support for the NXP P3H2x4x (P3H2440/P3H2441/P3H2840/P3H2841)
> family of multiport I3C hub devices. These devices connect to a host via
> I3C/I2C/SMBus and expose multiple downstream target ports.
>
> All variants share the same register interface. Read the implemented
> target-port count from DEV_CAPAB, so no per-compatible driver data is
> required.
>
> Signed-off-by: Aman Kumar Pandey <aman.kumarpandey@nxp.com>
> Signed-off-by: Vikash Bansal <vikash.bansal@nxp.com>
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
>
> ---
...

> diff --git a/include/linux/i3c/device.h b/include/linux/i3c/device.h
> index e30ea2cb13cb..24b8819db6ef 100644
> --- a/include/linux/i3c/device.h
> +++ b/include/linux/i3c/device.h
> @@ -86,9 +86,11 @@ struct i3c_xfer {
>  /**
>   * enum i3c_dcr - I3C DCR values
>   * @I3C_DCR_GENERIC_DEVICE: generic I3C device
> + * @I3C_DCR_HUB: I3C hub device
>   */
>  enum i3c_dcr {
>  	I3C_DCR_GENERIC_DEVICE = 0,
> +	I3C_DCR_HUB = 0xC2,

This one only use p3h2x4x_i3c_ids, so you can direct use 0xc2 at there
without touch this file.

So Lee can pick this patch independently.

Lee:
	If there are chance for 7.5, I suggest pick this one through
mfd tree firstly. Other I3C change's do't affect mfd part.

Frank

>  };
>
>  #define I3C_PID_MANUF_ID(pid)		(((pid) & GENMASK_ULL(47, 33)) >> 33)
> diff --git a/include/linux/mfd/p3h2840.h b/include/linux/mfd/p3h2840.h
> new file mode 100644
> index 000000000000..eb4792de5440
> --- /dev/null
> +++ b/include/linux/mfd/p3h2840.h
> @@ -0,0 +1,41 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Copyright 2025-2026 NXP
> + */
> +
> +#ifndef _LINUX_MFD_P3H2840_H
> +#define _LINUX_MFD_P3H2840_H
> +
> +#include <linux/bits.h>
> +#include <linux/mutex.h>
> +#include <linux/types.h>
> +
> +/* Device Information Registers */
> +#define P3H2X4X_DEV_CAPAB					0x0a
> +#define P3H2X4X_TARGET_PORT_COUNT				BIT(3)
> +
> +/* Downstream target port counts per variant. */
> +#define P3H2X4X_TARGET_PORTS_4					4
> +#define P3H2X4X_TARGET_PORTS_8					8
> +
> +/* Device Configuration Registers */
> +#define P3H2X4X_DEV_REG_PROTECTION_CODE				0x10
> +#define P3H2X4X_REGISTERS_LOCK_CODE				0x00
> +#define P3H2X4X_REGISTERS_UNLOCK_CODE				0x69
> +#define P3H2X4X_CP1_REGISTERS_UNLOCK_CODE			0x6a
> +
> +#define I3C_MANUF_ID_NXP					0x011b
> +
> +struct p3h2x4x_i3c_hub_dev;
> +
> +struct p3h2x4x {
> +	struct i3c_device *i3cdev;
> +	struct regmap *regmap;
> +	/* Number of downstream target ports (4 or 8). */
> +	u8 num_target_ports;
> +	/* Serializes protected register unlock/lock sequences across MFD children. */
> +	struct mutex protected_reg_lock;
> +	/* Hub context for the IBI handler to reach hub state via the parent i3cdev. */
> +	struct p3h2x4x_i3c_hub_dev *i3c_hub_priv;
> +};
> +#endif /* _LINUX_MFD_P3H2840_H */
> --
> 2.25.1
>

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

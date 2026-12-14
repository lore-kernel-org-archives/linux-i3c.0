Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621B6606A331
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 20:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2IDBBYRo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NqYauRrP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IpBhmP6NOBWbWURReUJlWPGV1rgRjxM4KwPpRQjBMHk=; b=2IDBBYRo8YjDoNoCA07DeItR5Z
	1ibgzeL2X8W4PQ6VO2wD9xuyMM2xgjhxsJASJtXEU8fuOdAauDWBL0RJsaib+N51deohCJ1Xe9h+n
	RBXYe6UCawnePs+mvkF0QaAH6ly40M9U5RbE6A/uQyXWEpJf3rBKeZCRN79ARuliX8ZxNzy7R6ykr
	4QZfzRu8h0SEnD6Mu/j7sGAhi9ktir0M7hHJn8D1wI/j3UbA0OlqbFo1cN+fq4tgSxNYM1FrRC1Zs
	FL+wn46nZ8Fsu2QL4pw4uSz1/35ANVHLOUJbLdx3d4bOFqyJJOVbaCC346q0N9DOGpDvxSaOfyCTq
	XLk8QPFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCLO-00000008oDM-0Vjf;
	Mon, 14 Dec 2026 20:08:22 +0000
Received: from mail-northeuropeazon11010012.outbound.protection.outlook.com ([52.101.84.12] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCLL-00000008oCe-3myZ
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 20:08:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AUjHdlDDykVq6RWrvzsY/NSR2kcnWP1hVqFeKdPDyXdRQA3GYQt6wyEG0fNYvHG+zeIEHKzFN+l7JMvgB7abCDgNu3gSLiyL0aTOAhc5lV/iOjV553QaZrjOabV2VCb8g81SPIpHlkQK7u3XqoBQZnGcLCF3HgoFqWasaYpq8ULVvqvX4kdgfnwwCNOgMpvUrwiy3/NEu+ctoU96OoiSI25SViJIdhY1cOY5YkoxUNFXCBfMPR6Ib4e/hQglummCmWs7mFUEWIMf226YHRdcIMgZnEDbV9wWgk7qy7J6jKe7dvcxHSJ2SWMDyFmLCoO/O13YyvYKIdmxVTV5d2S2Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G/ziESQp2qev/xNT3aMNxJJs/wOlKAMa7/+2YNC36Rk=;
 b=ZZoLbMTsDmw0n4VtWfbbKujJM37EahjqahK89G/2FaFCzfhax9QobKaP8WtlGBlLa6qJZ4Q879mq3vFKbpVrEWgMSp5WdO7ZOeN8kgb1HE7wTxHRCwN1MH9x4rnGpeDYNIi6ZP6fN1T/w5RGalgj69QHz1fwJDz/WCtqrWntfQWJDC7NLjDEfXUzayw2n7z+hVFZV59VxLH2aRkqz2pX4BXQM5LX8gTvf+0lOo0SUgljHPtlVCU0/Ejhjya5kjePf6UYLBvOoVraMSnS57r4sGnJzH32Y9UsS+3EEbV7Ai/H/hUBfMyL8miQZkeFJF8+2NlUlFgsXC+trkZ36+3QFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G/ziESQp2qev/xNT3aMNxJJs/wOlKAMa7/+2YNC36Rk=;
 b=NqYauRrP/haLVnveDlCgrYypbS2ilek2sMSL3Xc0kQvs1CpQsrgaGLs4QKAUG/Bbl1YAHtV2pWH6qZFUTpuoD/ljs26bCIbtnRG8L/GnxB1nBQIZGWodvridOxmDBGKmsRmeKPB+YE636dDcaMrA+9AG1z+I3G0X+/ZvFFC2l9wokRxO7uX7cJNJON27Get+hGgZ018K3eQWqxzxIfCfxV5ArBl+wN321KXDZhnE1MTawO/STdaDO4azm7a8MXCLCQNdYvPnhqdjx5IDv3u5SD2MJHB/p6LPZog/wJHx4cZzXDvQ+7OhkTEg7xqybr/7ZxuyA/738cP0pN/EDYpD1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MI9PR04MB362179.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 20:08:15 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 20:08:15 +0000
Date: Mon, 14 Dec 2026 15:08:09 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Felix Marti <felixmarti@microsoft.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Sam Agazaryan <samagazaryan@google.com>,
	Frank Li <Frank.Li@nxp.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-i3c@lists.infradead.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2 1/3] net: mctp: i3c: read drvdata under
 busdevs_lock in mctp_i3c_remove()
Message-ID: <ayBMqSI2OVDZtQLo@lizhi-Precision-Tower-5810>
References: <20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com>
 <20261213-net-mctp-i3c-v2-1-f9e8ad8b04b0@microsoft.com>
Content-Disposition: inline
In-Reply-To: <20261213-net-mctp-i3c-v2-1-f9e8ad8b04b0@microsoft.com>
X-ClientProxiedBy: CPBP307CA0005.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:1::8)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MI9PR04MB362179:EE_
X-MS-PublicTrafficType: Email
client-request-id: 45bd6c12-dedc-4b07-8536-863bffb549d1
request-id: 87d86fe3-1760-485b-15ae-08df5a1dfd0a
X-MS-Office365-Filtering-Correlation-Id: 87d86fe3-1760-485b-15ae-08df5a1dfd0a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|19092799006|366016|376014|7416014|1800799024|56012099006|11063799006|4143699003|5023799004|261009223027099003|18002099003|22082099003|261022075727099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: P+bMeL+jMRtuz/J790fUB7uCgJ2zn62IdljFxl31e6P471QWT0NHDpF4oV/NjYnFjai5Hp4XWoHWtfYdqzLfcOkfbwP8p4yMGCTVV2DPDRPCp6HwwmAPzeypzHTx3YmS9o9xZaw6jmW26+D1d/qTo12cXEcq/uAgFPaVlZVED68CuY8MNYwKltlAJjlWbBDDE0zVZXyle2H1dgtBb6rdUQ/8fFQKtblGAhb+H8fc4b0wdE+/QR4eom6vsK1BFtuZf/3TIlCQC5WEKE68gmqGaJJJYwV8sSfnhlqG9rAMtO2gg+njIvfe1sSxudWJkSganAvM1d2DFqKFvL6JbFw58dP5zQzuFPntuuvWu3vQ1VlMi6wDf2UKeU6R04wCnMQyCAszFDoe0HKw2IlYt9SbX9vUDuSVfcjFQwHW9Md4Vg29uiE44E2RE05sa1k0jlRNPAIhnkYa89wLog7qo6cif3kHKTrnw1qi3s3gRGyuqMtDs/Ck6h3mMjW+bHrzL9ua/lOLsw1NlS21j1czFUNietfJM6DQ1RgiOj4y6bDu3xbP/OIddiQg8Uqv6G+7AIakkceLDUl0mm0eNnEbgkUHWNogXiN1g/HAgcaWymqhEp1tDE08FGlqwS1Ejojh2ZYHnDET5B3OET8HwmjZBViYchHWh4JkpCcgbORTYcInDGk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(5023799004)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yJkKJU5FZUEmuSeSGvr4vQ6oOYKjn/sRfhJuuQnkEZ2iZm+ZSPel1P/kvikL?=
 =?us-ascii?Q?YvgLOlIALxsALYL8dxVfax4o8+lu5OPoz7fxj4eJSRtZsXrSBrGCIjDvRnpf?=
 =?us-ascii?Q?BAzNnY6o1S2XxwfbIxvzK0coER0stHK75ieY7aQlqFdjKm6zbHhdZ6tt1vLL?=
 =?us-ascii?Q?+h5N6tGKCoeMVuh/cf0FUOLqhIuluWo7PQvUxWuAqLBQpltS3DecRTEm4NB1?=
 =?us-ascii?Q?UiwRgE9RBPAsFof0zdINtPUaCf/lSQKvtwORzlaywgBlpU7ZSBxluxpx+dXH?=
 =?us-ascii?Q?obJAAdj2PV6OgvquR6i1mmCKqc+vRrjW0Mmw8dGQk7hp9QQUn/CEbpBPRFzg?=
 =?us-ascii?Q?V5E079bj7PsCadn87a3pExlreX1hejTV399fr7rmXibANzdxMI6Ftj61TJcJ?=
 =?us-ascii?Q?lUHsjYbGkH/NXPhafiQi1H7/hLzFP3511S2ziakcDoXEKe/XjcB4ppx7jYkT?=
 =?us-ascii?Q?6QCqo3+NeLTtYErbj2yQVc3tIbjmXevo2whV3YGgMgt7gMqbYXE0ml5f5LHZ?=
 =?us-ascii?Q?RBSI8Z9/4Z6+/dyy91UBH25JsqHNIr4jadT5V4AzpR78dmh//AA9kReneC4D?=
 =?us-ascii?Q?UhHjg3J+roTiACN2rS7P1JtaoTQCFsCnfPWYutzUbtAqaOEQQn9YecT2NCI5?=
 =?us-ascii?Q?ibf6epwAIDgo4kjdMmS8Bk6BoHFVIbEpJndtn+5Fh1bGGxohAAc0W3jmIYwq?=
 =?us-ascii?Q?sfWTnIXaToQMMWuXsnoz0xU1LahrtICmvGWTTDrkjGk5FIRiyYr32FCd0pRE?=
 =?us-ascii?Q?8IXOttSp4W0kyUJNcsipgIaZEeeFKh79vVAVcavYiTdnrLt0ATIjKftMhoUQ?=
 =?us-ascii?Q?jd2xOacvUVDmR8LiXiWK+ykJr+6CR8YgHxqyd4VLQf2hNg1MiFWNyphdYpWE?=
 =?us-ascii?Q?Xb6yDr+7Oq/8irAdnCmuiCw55Dcpt5XZ7qCU/pMXaYc/Qs1WhNPEsWGUzjLi?=
 =?us-ascii?Q?vc/YCFaYocUr9dZGIngNWiO19zhe51FQHGaM252iqZyIWdziBEMmuWAXpXR0?=
 =?us-ascii?Q?ElgsDqOujgLQ4fqmJ54n9CKUysh5Gk9rLJZL1phgQdlyKMBuK3DXfvGsCljA?=
 =?us-ascii?Q?XGL/7ZiHubfD2Ib/rMBP9m3pJP/yGbywMZ3X6C6Wco8H+obKyzQeRA/DBWJy?=
 =?us-ascii?Q?jSiukWT2z/uH1OY3cBtfI4pNjchVZiOp7qgkxfo3QKjJALZLMN3ZSv6C2EWT?=
 =?us-ascii?Q?Bk3G5uQIH9TPq8covNAuFyzqTeN7FW10zSZ7oznxs7PxAtPQu9gabYG1m7Au?=
 =?us-ascii?Q?cnUuXUG541rtGR5I5J939ZlccMy7mYmO9mrcXesLeg4PIGkGW/yDSZxQpoVB?=
 =?us-ascii?Q?nlA5PCp9QONqzDn3heKqMspskGyK313MVxHPNDVegRGkJ4m2BC57gJeiJLIN?=
 =?us-ascii?Q?YBWa178uPlZLnpjFtw6/zDP7gxmUTR2Chw8n5VoiVx7RJVWv7YxVIBYZvxP/?=
 =?us-ascii?Q?rPWrTvfjKfp+KvnnxiUjerTQZseT2zS8JIxflUhh3Q5u4C78zXWtizir9g61?=
 =?us-ascii?Q?UZEVqwoJxEaIpys6YqiYN2/ml+7wtjGPiIlyofyoX2OMSDlheJTRMFtdtIc3?=
 =?us-ascii?Q?3/gEgJ2Ha7WgG9OFGBofEvIIatUkkBstcmEmxYJPDPAfJiV8RX9BJPXJ1a3b?=
 =?us-ascii?Q?g1xvpOYZ1K8b6xxOrwnmbElko25mYguqE8FydIMFJ+FyNAa2ShO5f+ldFLhP?=
 =?us-ascii?Q?t8TUK7Fm7jZSeqC7RCdqxQrIz3r2dmDncfMUINoGjOJ3kJiXzaBoUIvMq00M?=
 =?us-ascii?Q?HdnPWYjbjKy9v9tPZ+XJKyZyj1Uhsl7FVxOU1tUoWcQKNEPQLH03?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87d86fe3-1760-485b-15ae-08df5a1dfd0a
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:08:15.6551
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RsKSjiMHkWKOmP8GkmDAuUYvb/MiPA0GmJ3jADUZG7lPgYCbCVSsk0BhH53o8faRuLxWn3jJkzcHdZYRjMhLFmbi65qANcXOLi4+JgK9P5ZKSW50fHy6HCDUGKXoDcZw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR04MB362179
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_120819_956020_DD1879AB 
X-CRM114-Status: GOOD (  22.78  )
X-Spam-Score: -1.9 (-)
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

On Sun, Dec 13, 2026 at 01:21:25PM +0100, Felix Marti wrote:
> mctp_i3c_remove() reads the drvdata before taking busdevs_lock. An
> I3C_NOTIFY_BUS_REMOVE for the same bus also removes the device, under
> busdevs_lock: mctp_i3c_remove_device() clears the drvdata and frees mi.
> If that runs between the read and mutex_lock(), mctp_i3c_remove() uses
> the freed mi.
>
> The I3C core sends the bus remove notify before it unregisters the
> devices, from the same thread, so the two only overlap when the driver
> is unbound from the device at the same time. One example is unloading
> mctp-i3c: i3c_driver_unregister() runs mctp_i3c_remove() while the bus
> notifier is still registered, so the controller can be removed
> concurrently.
>
> Read the drvdata after taking busdevs_lock. The notify path clears it
> under the same lock, so it is either still valid or already NULL.
>
> Found during an AI-assisted code audit (GitHub Copilot), which also
> drafted the fix. I checked the ordering by inspection and compile-tested
> the change with W=1. I have not reproduced the concurrent unbind and
> have not tested on hardware.

put this after ---, needn't in formal git commit message

Frank
>
> Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
> Signed-off-by: Felix Marti <felixmarti@microsoft.com>
> ---
>  drivers/net/mctp/mctp-i3c.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
> index 978238434c0d..f21ef8d82c30 100644
> --- a/drivers/net/mctp/mctp-i3c.c
> +++ b/drivers/net/mctp/mctp-i3c.c
> @@ -332,16 +332,15 @@ __must_hold(&busdevs_lock)
>
>  static void mctp_i3c_remove(struct i3c_device *i3c)
>  {
> -	struct mctp_i3c_device *mi = i3cdev_get_drvdata(i3c);
> +	struct mctp_i3c_device *mi;
>
> -	/* We my have received a Bus Remove notify prior to device remove,
> -	 * so mi will already be removed.
> +	/* A Bus Remove notify may have already removed and freed mi. Read
> +	 * drvdata under busdevs_lock so that cannot happen after the check.
>  	 */
> -	if (!mi)
> -		return;
> -
>  	mutex_lock(&busdevs_lock);
> -	mctp_i3c_remove_device(mi);
> +	mi = i3cdev_get_drvdata(i3c);
> +	if (mi)
> +		mctp_i3c_remove_device(mi);
>  	mutex_unlock(&busdevs_lock);
>  }
>
>
> --
> Git-157)
>

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

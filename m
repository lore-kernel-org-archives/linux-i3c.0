Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75308606A32D
	for <linux-i3c@archiver.kernel.org>; Wed,  9 Dec 2026 17:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rcyG7LuE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=N7k+WYit
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RvPD1gYr07uZGzDxbZvs5roDVDKPndeCJZ00DFt90zs=; b=rcyG7LuEwQLrR8ZguBR1zYATm4
	Ecf/jJhGYCi0pubeZ+15WnT0qf6bAjXwfSV/s0QWdwfqmWazYgVd2YQMqkcw/xdNtZKCD3BVWspdE
	ordGMOZn+BdwVPLowIg975wZGfWmYbZR6WRUYrio8fyVknZ6bi25YRyXdVpEzYdVhIO22SnX7bGDP
	ImD/GN3a/r9RQHuS9u6T4uYlrgshiXpL7KduV6iIRfYDra0XZpVkYlWga0WFVXhkJXAVXgLzcNCMH
	q67aH4/Z5Qyri9pH2UZWtLDQFjzoKr7KPOBZU4X+jR2n0w67L3JPQCRPLODuLr5V/AfjAo3DxfzGn
	slZ2Rc0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLto-0000000CvBd-0u54;
	Wed, 09 Dec 2026 17:56:16 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLtl-0000000CvAL-1g8a
	for linux-i3c@lists.infradead.org;
	Wed, 09 Dec 2026 17:56:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pq4OEvIIS+Y23FMgo0YeZp7D5vhx8S6r31uKsV83L28Pt/8FCSYCJouXII+X//jKku6U1WVD1vVnh6OccX22wOSMQfsy2OdyMH1IgC9l+TjLlsfF+/vOFJ6Iqfn7dmGov1LYWqPzCVijh95JoFt0DSkDfG6snguSP1bxzFzgD8Ay1omrxBQNNm+stZ+lalAPBtjsVzsgz3jvWHE8fU43jTKOLXN3vwTNCTkC1B1HQT6Va7ClRw4En33kU64jj3YKSk/i6GGIfETKQtGJmF5JQq9iAywky6COQlvHGwTi7apitrdH2y2/tWLUdm39EkS1NL3aJuTUuvMDrfELA86SMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VPenwelbD28gSS+gXHxeHvTZ8pw/WoGEyGj6l2ORqzc=;
 b=L/AEPRP4q/KODeCGguLC6tJXabjjQ04nNxGOGXZkdbTGcXBEDVUTv31iXOOCebOfJy5wTAE1JlHZ+v7vFF7wMgsLl+9aASoJFL2VEMJSzsOWIlQA7Sf5GDWgBwKfwmeNswGMMNs6b8iIloaNoOco3OMOLcZn2FKxko2rvxypd9vVI2Lszp4EpqfgMX3yBL7itIHJ4Cg07fcvPMFZ/A62xykxJm/Cfk7asuVhPS8HXEy/jkvuRtET2W9rGSvNAyb9VwuppYcxYSsSk3lW6M+kBQLf0RPlzM2GtReYELqwZXjqSuEgMMcSGDZgx7dmma3h1GtScCiUgvTAQjg5aXxKew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VPenwelbD28gSS+gXHxeHvTZ8pw/WoGEyGj6l2ORqzc=;
 b=N7k+WYitUzbsyn/SRonn+VJ4QzCNCOpOouUacbY6hlFXNbSZackYyo/e5Gb/iAYb0uHnUkIh55LYw2KcOWIJ1mRgDT8UkHv5ricXIannsrSxP+FNwWm86F4lShsqtb1JhggIstnLDCVy8IhvkVra3a9zZOAwGRUiyQzJDIgyfGb+WVqkvk4rDsINR707NVfBTUtsIwSv6kA/G+HFTS8a4vC7DtKjENg8DPNUXNgZUHw570TfE9nwjjyZWfZeX+3h0BVpKlZXO4CNMe/XvqddA1cIork0pqaQC1otUaNEbjvmGHdC11tpO/O6GJLVE7HkWG7xicUE5dX7A9h3RU1qag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8391.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 17:56:01 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 17:56:01 +0000
Date: Wed, 9 Dec 2026 12:55:53 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: alexandre.belloni@bootlin.com
Cc: Frank Li <Frank.Li@nxp.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] i3c: master: Give I3C devices their own fwnode
 reference
Message-ID: <axmWKXwshRrucBXk@lizhi-Precision-Tower-5810>
References: <20261202223014.696672-1-alexandre.belloni@bootlin.com>
 <20261202223014.696672-2-alexandre.belloni@bootlin.com>
Content-Disposition: inline
In-Reply-To: <20261202223014.696672-2-alexandre.belloni@bootlin.com>
X-ClientProxiedBy: PH8P220CA0030.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:348::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8391:EE_
X-MS-PublicTrafficType: Email
client-request-id: f46567d5-9114-4986-8590-3bc2a4712df0
request-id: b8ca3dbb-8117-4558-a2a7-08df561dafd3
X-MS-Office365-Filtering-Correlation-Id: b8ca3dbb-8117-4558-a2a7-08df561dafd3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|22082099003|10067099003|261021121427099003|261022075727099003|261021123027099003|261009223027099003|261009223327099003|261009220027099003|261009221727099003|261102123227099003|261009221227099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|18002099003|56012099006|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 7UFzq3H1eY0MmDQdIQlvVOXRqZaThCdEVQt9JEBcte490FkdeqnEpZt1vnAeJPD9EN/zTsG+b21tI+AEkKGJ5kXJUDqdAvZUdRHZP9iaz8ztCpqPiVhwZ/Eqwd3lJjSvHsbqB2di90hzdpfLHu55IMh5tHGTqlPSWtJ+GLWSoH173PVeNBtYMvxHzHgPxjNoiTaxbLRXjnUnFu/vb9SVYTNWuXfCB/RwaSUJ1dYZiI2xRBCQWaoCB3AKnyXBUuiIDQ1Bf2V73QKeAobIh+1J/cb9ojftQug7D9L/xh+I3KzBcksr10v9jC3f4PPKb6AJuZ79ECfwuUpcvBVI7h5Zhdb8WwleBaSgl7hoo9PpFjA2LdmSuQanLgpp6JQZhVWAaPr8w0RkWLmcFzUeP78cwRrO3TV9704/5yVO7AYWyT78/7SLQAKwSXzliZwkjBJA09G2T25tbi/qRQpAXECYHDri1vsNcHPN6IB+RkQBOsmXgvjp2ddPPogrIbX8kDFcgLXfS3qh6FWph+RGi2Sa2KzHBgD0cnMNh64EzlVvZ5N9a/0nKvop5DS3spEbSH/A54sOu+yDaISnSbfGL1dYN6x5uhLhGeqo1qXhdQANZI3Yg6pSLy7efd+QrQbbn/y5QjCoAIarOFl2paILtE0Rb/7VWyGGLBDt3nZYoVAKrZ4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(22082099003)(10067099003)(261021121427099003)(261022075727099003)(261021123027099003)(261009223027099003)(261009223327099003)(261009220027099003)(261009221727099003)(261102123227099003)(261009221227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(18002099003)(56012099006)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Jd69TdPbpXh0moisMesewwyDrk5cOg7GFw7RQVo81Qa18Y70LLfFB/tozzgN?=
 =?us-ascii?Q?nLqykLO7BV5PGKwkWhDB4TxciOuYfNwpckecSiKyYCRet64WN431I4b2XTeT?=
 =?us-ascii?Q?5QO9M0sOanWAZdubXb4HvwBfqoeNnqsErBlkJlsZQoScFwVIpwpTOTi9fIxa?=
 =?us-ascii?Q?jfQsHW/AbtVFJ3BYzxsLPBzn1JF/ZSTBuOkZ9/wYH7DIwmJlwFyghiFSYUoN?=
 =?us-ascii?Q?Cvc00n+e7wSY3UgF54+jtY0lTw4t91srv/mxrv8wYSBvbm2/g4Ql/IPV1+wt?=
 =?us-ascii?Q?7kvsJzQMoNoh2MPlmRqbBKGs/yTlVf+b5tfmkhThAXLmNT15x9CPa1UGC+q8?=
 =?us-ascii?Q?AZmRH2OSoHPr8bd5NblmksUS3RzeX9X1fBDoBEbKt8zz4IiY7B2wxqmYwRCa?=
 =?us-ascii?Q?nnHKJRN4ikd+Knjb3O7lUcqbpKUd6hktYZXmBOr4YtktUwuaecQ2mkgbt0J8?=
 =?us-ascii?Q?jfIJQdSk5IsnwN+NoN1Vem8jhXUiQdtzmfjO5pRiLWbRQMDjx5g5k8BerBWk?=
 =?us-ascii?Q?hUfFN8EluENdQmvxe/0xIh2YQvg4R1JRHCdoWVTfpJ518cRM1KAq+zpWvkhF?=
 =?us-ascii?Q?bBJUEGE9cRwWk440y7nByAPAjTKNp4jjvY0t36xUoHDiBaHEnxmbgZYgYXoM?=
 =?us-ascii?Q?ZSM2M95DEua24iC8bZj/+aFmfHK/sTRJm0ORqCK3dPeDtQdlUWmzPS8uulvZ?=
 =?us-ascii?Q?XOK1TBG5c1rM6KkA540rmvK3nZBuRmdpcnKJhjgvnrXeTdEx9Du8AyZmONDj?=
 =?us-ascii?Q?jqcd1Ax7T2C6F1x/hP+PM6F4c0geXMejFzwkTdXk9omgnRF1vV3asI8o3P6Y?=
 =?us-ascii?Q?PpL2uECV7m3F5czAkNwKr4av22NF7qZ1kK78uH6tccKYegRKGbxY4wTeSa8j?=
 =?us-ascii?Q?mykPwa+tN2bjBu1zy5mm7AbIEE4OsgsS+FJndMAzEtMjQYbgmn8gZBf9aJVM?=
 =?us-ascii?Q?5M0DG7qPBhvGSLLgIKCAe30sv9z7CJrsGM3S84jEYLPY+34oj6MG3dQsc/Pr?=
 =?us-ascii?Q?klRocN5L2p0HRI3tPxAGBwjKtH0i5hf9xnt6p+13qM59a55JM9ekRjRuOMWr?=
 =?us-ascii?Q?sHItIvsWcYl4h1GN5n1pQ+Vy22yJx9YF8dv0UmrcZqh5rwxzjTC5i4GaYIyN?=
 =?us-ascii?Q?huf9k3o5gewCVr2tt5n68vfRd0EAOdAkfKqyBX0ubJQ//4q8q/FRdkNBTxBG?=
 =?us-ascii?Q?ULP4l34G/TJi4Tlt6NDX/NzVai7IsUMgFA7EUYKpR94d8ygDQYO/oBJJwd3h?=
 =?us-ascii?Q?+dqLb3kPJFYvWFPXhkCuVPWPqmIYCAvkmw32wiGMb+YexG3Wkr+3Md03sL1A?=
 =?us-ascii?Q?BoARzOh7cq0IUU3LXd0j7O62m1Ywrq2UXyuaO0ouwmA3h5hJAMRoTnHxYP7H?=
 =?us-ascii?Q?ZhLMJcvvvmhqJ4kNSegl0xRbGfYZwMER4r17PyZyneYB1CiODY0mPf/mAA/p?=
 =?us-ascii?Q?6a2z/Xi5EkiJURYGTHw4ahVxQmgzfnMHNyUf9qqo6g9OhEaKxCpCQZ4fJn45?=
 =?us-ascii?Q?Lr4+DgERrT1KSF3nfmwO+CnIiLmSpoQFEzT7IICKOpKj6cMMcmIQx8Ghx3zP?=
 =?us-ascii?Q?AE57DYWlEzYagVMV6FtGp8zX8/8Sjkg65RAgFyIqU1iUX8MpN7BJH2RYpBrX?=
 =?us-ascii?Q?7C0xPedWYaFYI7kdA3SePK9k5b0AcuLL1La32/dlGCM2ACVxy5CJxnWqGZBw?=
 =?us-ascii?Q?oGbXPXh9EjMQd8Ypog7o9bSNHk25EaKlXOU/LniAfELdOz9ePecjMVwWdsTY?=
 =?us-ascii?Q?zkHpVeCtsfgpB8BPKeLi/cSF5Yo7GZlHOEjnGJf1hE3UQCWOgGHC?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8ca3dbb-8117-4558-a2a7-08df561dafd3
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:56:01.4717
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9L7R1aJBsrj2QM8ByNLxmI053uFOcfIXYeDotIOJNUizPIswtHrQl+y06nJWZ9ENfhQWmNh3OkiSzTNDIICfQDyPQm6SxNHp76Sta8qim8U2rNZMqy8V/iAebScv4nmP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8391
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_095613_442618_84D06CAD 
X-CRM114-Status: GOOD (  24.96  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 11:30:13PM +0100, alexandre.belloni@bootlin.com wrote:
> From: Alexandre Belloni <alexandre.belloni@bootlin.com>
>
> i3c_dev_boardinfo entries take a reference on their fwnode, which is
> transferred to the I3C device created from the boardinfo by a plain
> pointer assignment in i3c_master_register_new_i3c_devs().  This leaks a
> reference for boardinfo entries that never match a device on the bus
> (the boardinfo is devm-freed with the master without dropping it), and
> if two device descriptors ever match the same boardinfo, both devices
> would release the single transferred reference, underflowing the fwnode
> refcount.
>
> Let each holder own its own reference: devices take a fresh reference
> in i3c_master_register_new_i3c_devs(), balanced by the existing
> fwnode_handle_put() in i3c_device_release(), while the boardinfo drops
> its own reference through a devm action when it is released.  Devices
> are unregistered before the devm resources are released at master
> unregistration, but each reference is independent so the order does not
> matter.
>
> Fixes: 3a379bbcea0a ("i3c: Add core I3C infrastructure")
> Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i3c/master.c | 21 ++++++++++++++++++++-
>  1 file changed, 20 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> index 677d547bc12f..409545a6eda3 100644
> --- a/drivers/i3c/master.c
> +++ b/drivers/i3c/master.c
> @@ -2242,8 +2242,13 @@ i3c_master_register_new_i3c_devs(struct i3c_master_controller *master)
>  			dev_set_name(&desc->dev->dev, "%d-%02x", master->bus.id,
>  				     desc->info.static_addr);
>
> +		/*
> +		 * The device takes its own reference on the fwnode, which
> +		 * is dropped by i3c_device_release().
> +		 */
>  		if (desc->boardinfo)
> -			device_set_node(&desc->dev->dev, desc->boardinfo->fwnode);
> +			device_set_node(&desc->dev->dev,
> +					fwnode_handle_get(desc->boardinfo->fwnode));
>
>  		/* If the device has IBI capability, set as wakeup capable */
>  		if (master->ibi_wakeup && (desc->info.bcr & I3C_BCR_IBI_REQ_CAP))
> @@ -3197,6 +3202,13 @@ i3c_master_add_i2c_boardinfo(struct i3c_master_controller *master,
>  	return 0;
>  }
>
> +static void i3c_master_i3c_boardinfo_fwnode_put(void *data)
> +{
> +	struct i3c_dev_boardinfo *boardinfo = data;
> +
> +	fwnode_handle_put(boardinfo->fwnode);
> +}
> +
>  static int
>  i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
>  			     struct fwnode_handle *fwnode, u32 *reg)
> @@ -3205,6 +3217,7 @@ i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
>  	struct device *dev = &master->dev;
>  	enum i3c_addr_slot_status addrstatus;
>  	u32 init_dyn_addr = 0, static_addr_method = 0;
> +	int ret;
>
>  	boardinfo = devm_kzalloc(dev, sizeof(*boardinfo), GFP_KERNEL);
>  	if (!boardinfo)
> @@ -3266,7 +3279,13 @@ i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
>  	}
>
>  	boardinfo->init_dyn_addr = init_dyn_addr;
> +
>  	boardinfo->fwnode = fwnode_handle_get(fwnode);
> +	ret = devm_add_action_or_reset(dev, i3c_master_i3c_boardinfo_fwnode_put,
> +				       boardinfo);
> +	if (ret)
> +		return ret;
> +
>  	list_add_tail(&boardinfo->node, &master->boardinfo.i3c);
>
>  	return 0;
> --
> 2.56.0
>

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

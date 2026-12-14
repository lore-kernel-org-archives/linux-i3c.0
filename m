Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D95606A329
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 17:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oy7tmrJK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=efjVwryE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vmlcK/VwmcTVC1eXSon8qd3nWC761GQz/Os4SHFB8+4=; b=oy7tmrJKtgtJqbZBxV9x67Hj/A
	apfDcmKKmWDd0yZRO5ZFta2uBoxrJ5GQFIoWRGTtZELH7QYyQZnf0A0PBTjrW9OHfa9G3QAikFqdl
	0ODEqyIvIHIAyRAPvTEwQHL/2Os1y1e5xh2tEgMedpQbH/idQTjoMVdGclIeQ1z3O3XdRZjz4KnKW
	mnk+Kj0LjEnk4Ttv/tBn3U5qszVPVEsm5KXciFJ38d1Pd76mTglaHT7E4bB3mIvRNUPHbxrcOyv3d
	2Wz2v+gM220T7sQRT9M+7rqm9fGFUdLJ6vt2qrsRgme8RzlE7LvAA8sBOVFfHYRPEbvLhnKReDV0o
	F+TC4H5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9XK-00000008LCL-0dKS;
	Mon, 14 Dec 2026 17:08:30 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9XI-00000008LBz-1GkC
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 17:08:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q/cy8Aqz4nm6zBaM9SyGtW1pa4Texibh0jtV4dAGD7134dBWy7hT1d1cqt99lloagaTd81cpvoQycVFjBRxid1Gl1w39aHlTIoMtN6yYumc8rKEJiUauBczE497Mn3YBnrUWymQ4IEc1YOXdpa58RJpQboVBM0CtgXCD1vDVCKJOddiGvKbJZCYgiFpVHYoFkWgJb10+hGS6zHbFJL2zGCEfA66eYH8jHtrmi8cMVyVdljLuMHNMZaaeV+g7FeImcTibYcNYB0uqevNsM9p8cW1QlZEHJ7a9obfR82kN7cLrhPkrtRDFxQPqND4cKatgOzD4vIGJulLKx3iqDvtY8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Lq27lNLn92XVA7JZ4nryJ4t7hbCBOkG7luAiQ0bYjQw=;
 b=YpKbf3qQnbl3xVr7g4RgfJznB9aseZpTNTf6VtoApcnrV0g4c1+CHfIQ3JUZ3evxtIvpgeCmnHaYa+MU5JIFDkdxZ9ZttB5lwpntOXcdf0aqjdnp/1N0y2Rsj37ot1MgdkjgBHWJwwJcpeQDxGKrLPFxHLs+8RW6TgAKXYoNyAarXQS9/DyYdrNaXVsKleF8bet02GhI31SKy4xk2YJhqeUK1LJsshsXrFK9Pw+4dp6Wr3O8Ac54dkt+ONidH6HTE3a/SuAFunvoEzulVirbNKOiYfiaAznFUPX1Yk95sTa+UX6ksc3o/cGygTW8xaP7Caw678Xj+ii+oXsaYUcv8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Lq27lNLn92XVA7JZ4nryJ4t7hbCBOkG7luAiQ0bYjQw=;
 b=efjVwryExlJBHmeDa7leEd3xIrcGJ438xBdynnlpr8EGQbxDRLZRZqdvouGeqOBHKatMnVwnYF0YnkN9523JezTqKmHn4p4lgiAH7k0Mpx/Xx+Ut50OnFTsrEgcwKKSwmKD5MVpZyUQqdm9466Wy+Hr5ULJrfjtlDbeMoWyskdHgJZP20mwwbJQp/8y6zbOH1/8kCh9J4Q4tOp3jDU/56qNNJZXXYw5tuNmHDjWc1NVBtpYm7IvxUhwshWlXIo2HMLgtO58u4XCpsR1LpRhobPCbk1YWZP3PMnKXID8qqFlryoCjqHXTEGB42IBOJCnjrcWXFuPjaHD0sEepA4sADw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB7348.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:08:24 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:08:24 +0000
Date: Mon, 14 Dec 2026 11:08:14 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Frank Li <Frank.Li@nxp.com>,
	linux-i3c@lists.infradead.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	imx@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] i3c: master: svc: initialize locks before requesting the
 IRQ
Message-ID: <ayAifn0eCow9XSdk@SMW015318>
References: <20261214082936.2497467-1-yuanfuxie@stu.pku.edu.cn>
Content-Disposition: inline
In-Reply-To: <20261214082936.2497467-1-yuanfuxie@stu.pku.edu.cn>
X-ClientProxiedBy: SJ0PR13CA0044.namprd13.prod.outlook.com
 (2603:10b6:a03:2c2::19) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM8PR04MB7348:EE_
X-MS-PublicTrafficType: Email
client-request-id: c7cae2af-82ca-4643-a402-e0e0e067c81b
request-id: 1b17b140-ef81-4353-cba5-08df5a04dc89
X-MS-Office365-Filtering-Correlation-Id: 1b17b140-ef81-4353-cba5-08df5a04dc89
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|1800799024|11063799006|56012099006|261009223327099003|261009220027099003|261009221227099003|261009221727099003|261009223027099003|6133799003|18002099003|22082099003|261026121527099003|261102123227099003|261021121427099003|261021123027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: bZat03a84D4v5MvPSr1YtoROVChKRI8p0+ARdVzhcaYvY03dvFHLsGCDKrNVvO7NU1tLcD2aNzyAG4uUVfTfpgwdzm+xFrDpgZhWEBUAYZGVZI1Z2tBnYGHymPYfZZ10/saB23CenLdFvvreqpKmZPjhOP/mOy1Ni44bFN5UgK2NSTR98GPChaocLtqJS1ar3VAQ22fPkiQ5PPAKlZQsOfeV7dkmbzzO5EQfjtrlnZQe4Uo4fgpKfHPx4+H3t2e0amjdFCQJnmzM79FvhEG6lrXsXrDuC4KYXPh2wTOIamykfLeXEHgItHFQtVptgStaKDBaQiLhZxBxSapEfC4fYlY6JjuR1A5BGUVQzPfXRUxVFM8fbIr7C7cMZdl6iOti528uwEXKyH7LrAjVdzG3p/+IpeYl9xc0O2kexg6Jkk2JS4+YgcSlvyMmRyNl6ujl4JrdFGnfbNcJ11VFNoNXAM7YOfacRfR9FflJ25gRTfEyEMMVJ3N6d8tQw94Fz+7j+OMhzB5SYECmaIDQsjRzZNKvKdCpbFgEPm0M5/KEOnKFeFA6iBlv/BUxHCBk0FT5MmBPZxd1sr9/PP6isI+aF25MUAMsKCPEguIybscZOYu3jTWWYq3eGQxvjDBu7sjDNG4DbnrQDTGQonvaQ6mh2vGNDx8TU/XaMbnVz4QBQZw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(1800799024)(11063799006)(56012099006)(261009223327099003)(261009220027099003)(261009221227099003)(261009221727099003)(261009223027099003)(6133799003)(18002099003)(22082099003)(261026121527099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4uQkhp53b2tLyb0TwLpDD/A6paRcZ3nYiaBvGufyZRH8fw3UT5YiWf3URxXi?=
 =?us-ascii?Q?EscU31TMFZlNsIMfy2eGnWc86qe1/AgROYMQRTZDqVmEyoUkiAFQvk2Iia35?=
 =?us-ascii?Q?//R9RSRDF2miF1+q21YN2bx68NybhWgqBPu5oXQoLn1DXhAwEWUqHmyQ8RoV?=
 =?us-ascii?Q?Hdort+Xuq1CpcVX68MBQsfMWrucNEqq9G/c9gZ5EYupnIG70mhNpDqaZXdgy?=
 =?us-ascii?Q?jDRH1JL8hMHa6rjBkeVMNoEA9aa0AH+XHOkL56D9BDpAv9Rbnu0l3Lf4tLSe?=
 =?us-ascii?Q?P5IcFxvDr0HHDuXb9AlX+7EFRbNW5O7tc5NLwK5N0kMk88t12DzdWrHMm64e?=
 =?us-ascii?Q?yD85gFZRxuMtAdCP8TK6+CRRQ9ibR9jXMbmmDwsTW8jhFVW4mLzlTUGNe8OY?=
 =?us-ascii?Q?cBUO9gUn588YtLdzn9AsajLS3+pDGFGbMX0guAro0CotxtMQk0duDbvBfHYI?=
 =?us-ascii?Q?jXNi7SwlpXW9T7BAKiwzmAJ8adKdb2ZwE6/fBezxzk5Ajv3VOPZppcd48sRD?=
 =?us-ascii?Q?ipMuaYfEGalVbOyh4KjL5VJgilPwQRte8Y0VKBtyfwy1oSvMxwEEqsEJ1RCB?=
 =?us-ascii?Q?l1on6AWfHK6e3aEbpFY/B465vAZejPdjAliFdcVYfPe7V6xqXJivthsgYJwH?=
 =?us-ascii?Q?5ee7JcgEh5US4I4lTkTuhvOOri31O6APeUD3xfLuz9NlVW6QoWdgXN81OmCO?=
 =?us-ascii?Q?fAR1I2bnG8ttEo2LQdO8beOI/lYNL169pzDcg8Ej4TrqSOz632FF7Y6iNj1G?=
 =?us-ascii?Q?BKl7Z9yxjHQy4f617vd3/k90jE3xpsNuXhEsxiOXVmuWN/guRFM+BMh8WNfH?=
 =?us-ascii?Q?zaoDsPBpgAXcmV7ZNup1u1MDB/9CCr92ivV4/nfLP9jDEKYvq1cfhe6ckxvT?=
 =?us-ascii?Q?hC66Qpq9gqyO6l4thRb7TxA6/t3WbLwcy+2WutMCI663CId/SlWB7TmmG2OI?=
 =?us-ascii?Q?bZ/tGle0xfRWR+CwldbOH1ZAJxxeTZLlbzmQU8m9pKCd2LS9T7yPZ1e3CGZM?=
 =?us-ascii?Q?GiUfPRvfsqkYXTFmjVxeQ5vnL4JYHeawY9jFgCLtrxTdMFDrs8fJRQKKITh6?=
 =?us-ascii?Q?k+QzHB5eaKIs/k3TNFVqm3OxunA2ULdqQRCA3KSJ7snXBe2MI3cFqYQBvObV?=
 =?us-ascii?Q?wmy3nB616tKYt3j4t+zcl1Z71oYDOjHx6xe0txNnf5D3roJwMq9TV8SeGv1d?=
 =?us-ascii?Q?YtP0K0ABeFsxhjgxBe8vs8gKSQd1oje1+gI4KpxsfMX+mrv24aQQIv5GMb3a?=
 =?us-ascii?Q?HS7dp/dFXVqcwRqsTfHD8AJ/Neqah13EZ4SLA5X2I/E2KWKd0frc6fwcIUOp?=
 =?us-ascii?Q?grOgfFxghobwYJ2KFijQ109e6fEteYO5zSrqlX98aEDN9wOYciUfazpl2rJg?=
 =?us-ascii?Q?d1AJSzyN73M0x6uJzP2nZ5ppgzcfZbOF7Ry6w8qbdRA7SyTlT8cb1xF1qoM3?=
 =?us-ascii?Q?TMMMYxVx4RvUKjvWBz/Q/TMZmUQXNsfDvnQcY6e6aAlmrfWGkEEs2L60dHkA?=
 =?us-ascii?Q?ZBngZucmoYqqU/uzl3l3GJ5/S5LUdzMfbt8GuJOyXVT1AcdD+bohI9R68yhb?=
 =?us-ascii?Q?WwE1sKkuAGLACRMm4pSdkwRR5FRMJWQbW4/kOlA9oR0nQsLfkWybfa5pIWQS?=
 =?us-ascii?Q?ZrW8of9QEMVzYuYZFwAeWuc57kNMh22lBiS5P69Zrs2rhczrYi7Qhe4DHoF6?=
 =?us-ascii?Q?FkrjrfoVJoUPcxQL/1HYLl+Hh1clu6aTDQeBtm0htXJNJ8bp15RCaSu/QMH4?=
 =?us-ascii?Q?xE0hCQ7zpm2taTEXNYdU6+BFozAoTwVkwIwcIuTW2GRCsUkPBzwK?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b17b140-ef81-4353-cba5-08df5a04dc89
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:08:23.8774
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uWCciKpvj5lCpErT6mS//N0BDQ3ZsyNypBfLPeg18sCAVc3FKRSswMssh8JjgxW9e1GIaonZqzprqqz7Bt6O7HXLgbHKTi2DSbOoJQN6JdFewzqVWrJsTLeCDraHGxGF
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7348
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_090828_371981_67838170 
X-CRM114-Status: GOOD (  16.85  )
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

On Mon, Dec 14, 2026 at 04:29:36PM +0800, Yuanfu Xie wrote:
> svc_i3c_master_probe() requests the controller interrupt before it
> initializes master->xferqueue.lock and the IBI slot bookkeeping.  A
> leftover SLVSTART interrupt from the bootloader, or an IBI from a slave,
> delivered in that window reaches svc_i3c_master_ibi_isr(), which locks
> the zeroed xferqueue spinlock (the IBI bookkeeping is initialized later
> as well).
>
> Initialize the queue, locks and IBI slots before devm_request_irq().
>
> Fixes: dd3c52846d59 ("i3c: master: svc: Add Silvaco I3C master driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Compile-tested on v7.3 (c03c1a14507d) with the default and W=1
> configurations: no new warnings.  The patch applies cleanly to
> v7.4-rc6 (292ac9b693fa).  Not runtime-tested: reaching the interrupt
> window needs a Silvaco I3C controller described in a device tree, which
> this x86 test environment does not have.
>
>  drivers/i3c/master/svc-i3c-master.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/i3c/master/svc-i3c-master.c b/drivers/i3c/master/svc-i3c-master.c
> index e700392f0801..659332bf7d39 100644
> --- a/drivers/i3c/master/svc-i3c-master.c
> +++ b/drivers/i3c/master/svc-i3c-master.c
> @@ -2043,11 +2043,6 @@ static int svc_i3c_master_probe(struct platform_device *pdev)
>
>  	mutex_init(&master->lock);
>
> -	ret = devm_request_irq(dev, master->irq, svc_i3c_master_irq_handler,
> -			       IRQF_NO_SUSPEND, "svc-i3c-irq", master);
> -	if (ret)
> -		goto err_disable_clks;
> -
>  	master->free_slots = GENMASK(SVC_I3C_MAX_DEVS - 1, 0);
>
>  	spin_lock_init(&master->xferqueue.lock);
> @@ -2063,6 +2058,11 @@ static int svc_i3c_master_probe(struct platform_device *pdev)
>  		goto err_disable_clks;
>  	}
>
> +	ret = devm_request_irq(dev, master->irq, svc_i3c_master_irq_handler,
> +			       IRQF_NO_SUSPEND, "svc-i3c-irq", master);
> +	if (ret)
> +		goto err_disable_clks;
> +
>  	platform_set_drvdata(pdev, master);
>
>  	pm_runtime_set_autosuspend_delay(&pdev->dev, SVC_I3C_PM_TIMEOUT_MS);
> --
> 2.43.0
>
>

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

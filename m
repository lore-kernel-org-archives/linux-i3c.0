Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B49606A32C
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 20:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ub9XFDl7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jkKGI2mt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PFsmwHjXN7QM4jeaVFwvvKv9KNnOy3BuG4E8PuFBSVs=; b=Ub9XFDl7nwCWs34L8PE81+mgQX
	Zd021zh1AL9CYRB5y0svLwcJ1L621vWdq9M2mzO80iucCnKkdpHLVDyNhMyjIuGMMVM35vrSqxTat
	tDdZxVq6EUvj8mBYyZJyl3cNLr9qF1+q7206YO8ONr4R8qERW12mnuk1C8Bo749M/+x9tiyEpCkwV
	38IuLPRF3rJwBzm/AEas4pQqKM0atazcDr92HkHzw7VtZ3Y6I0tkb6yfnyyO4l9Qo6jwYFFuO8Tvd
	nE5HAr03Ott5286UTtNp8InK6KMqsKtjG5fakbAvo3ehE0fySzpN7WgZwduVE+JX6KxaKlYEcRkNf
	F2WJwaeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqiZ-0000000ChNU-2d8a;
	Wed, 02 Dec 2026 20:14:19 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqiX-0000000ChMY-1ZkA
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 20:14:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d1LCAT/KFXmwYKEdMgCvqNNilXxgSFVnGYETWcjK+6/R7ixyw7r/aOd4JOXNMTlOOBWTknmF9NMjF1w1LIYQK3iRFuZeqa3e5pCc1xXW3zL9mXV8rv8jmAq80fJypMfkT3894+xAvxaX4sA4XU7GQ/Q2hX2fire6TaLj8Er2ZaaHUyqZVxyQYuwJtrw+/e4IoJcfnIWPbRUYxwtuJcNzR7bLu0t3cW3oiwuGbSFcGpN2RG9QaB54Rj5LzIoXEyzAzmXXO8/CxbfbgFrtK3IHYhDG46bSbmyZW/qpnMhisVQcBUWKhjcXzve4FGJ+mxHLGKnU3fIzbtpUMGwrIEO2AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kuuMeuu1TPFcOsqvOJ/V7x0VbI6NPuKTT8ZaiOxd0IA=;
 b=aYuqfpXLgk28lhkGvJFbJGp1UBtQzEDrCpbn7yLfSSWoBm0ROjZRXDRYfuscB20M8ymzINJzuHmPhAXA0P1x+WGdQgWcDIxiQCaJm88CU7eb3ube3yKIdztSyezwXgHiQG87mfuIc3YkhKx1RZ7sOyJr0M0caQtYZf1D0XJiA6SxiIP2BrMMp8cCDw6lrRsHQXCX6M2e3+/jnZW3rHJsjlwsbU5LTIcxowwH9+b6Sv7Sahuc4mQgGp7dZevDGRNdPuK8RHApTqL/ZmNrWHTEZK3j6gOXduVlDRqrHMnaQwoJwz4vlOjVJEYZQIOA7jaFcsMouoslkCC0hvYn+S+G8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kuuMeuu1TPFcOsqvOJ/V7x0VbI6NPuKTT8ZaiOxd0IA=;
 b=jkKGI2mtrIwMGFZDboWuhEGyri6WsTxMpmiILiduMvBLngidC3oskjP4wiejoKEZwpuACqEQh3H3sXZ0osFB7VdLo7cP+x6LyszJ0DrX11H7PPRmXjR3dsCNV895rnwI1iPcpcqNkbuJhSEjOqxUHZrGQrIrdeWdQj+H20cHzJ5qNQS0R08M1X47JGAaSCG+owpHVJoZjsqVmSfUqXw1/1caiZxGcrGn3OVwY5xpJ5hITfA4JEcuRmvI32rS2oQKyDADF0Jj0p+eST9QfSWYChuoyyFW2dUFwtOhuh7uVHxKE9aA4oZRi+6dwwSipXI94O4hcnEqmy7yyrgkiNGl6g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS5PR04MB9895.eurprd04.prod.outlook.com (2603:10a6:20b:651::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 20:14:11 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:14:11 +0000
Date: Wed, 2 Dec 2026 15:14:05 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Sam Agazaryan <samagazaryan@google.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-i3c@lists.infradead.org, Frank Li <Frank.Li@nxp.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>,
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 1/2] i3c: master: Drain IBI slot pool before freeing
Message-ID: <axB8DSq2bdYF4ANK@lizhi-Precision-Tower-5810>
References: <20261202022502.3661797-1-samagazaryan@google.com>
 <20261202022502.3661797-2-samagazaryan@google.com>
Content-Disposition: inline
In-Reply-To: <20261202022502.3661797-2-samagazaryan@google.com>
X-ClientProxiedBy: CPAP307CA0007.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS5PR04MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: cb2a742f-91d0-4cc0-18c9-08df50b0d400
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|19092799006|376014|23010399003|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021123027099003|261022115727099003|261021121427099003|261028144727099003|261102123227099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: u8wcCTTJ0bp4LPbi3aN/g+gKxZkZ3xfxJMtTzCAIkgeIr0938ICR7fhNvtrQhymdfIaEgg60e6q8Tn3LuGLxvMgf0EDFG+re0XHZTySfVUvukFtDKdDy+2kHfem7jR6v5QEePWRr0kNT7qy46pNPy2RTihOOv7cavBfK5BUUDfaEiKEgzzFJyR1kSA/MHpXp/juCo1VoaKY3i21MmpLMKPRBDzzegN4cvPEvkLquJilyptG4aULDvuY2S1Gnt2RnYypem+b435nY/zY21dsCPzbAFKIrIkZtPlOKDDULSWKsgCsvRAXQ7bZavwemNFRIcZjrUWDe/Atde57toICrywI+sK/2NVbOXJKct5/8LdiJXisMXyS7n4xA0Df194j+SXRKcFL5mVYnAO4zh2PacPskyVl6nv61G5qvrdtbuxl3hyPCllJDupVCklSt3vdb1CR2ePLtTXfNGqYDqWsic/sbgBGpAz0XL1P5qmLmQiG3rQj/s8UKPHWip4tgSzC3KW+FprvBTKSrdXefEP3alDTFPt5ShUj+2xSFansz7a94+WK1shR+Mgv1qcoRb7IbftUaMKdUh+hSV7PDsJixZIGQFPlH/hh2u5xg1e9/zT+Ywgm0Tvmoi4zix1RSYM311zTqJz7jw3tWFsC1Ik1cX0dYZMTLZ6HAj27DXx7KTyw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(376014)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021123027099003)(261022115727099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7KWhsuYO7YUw41mPVHapEVDfYqSbyoeqZaU1G3nWGMMPpJTEOJ414X0iv5+M?=
 =?us-ascii?Q?rff6UGbPgM62A7/DDCGKkoz/UcyNm9AVh7ChiUtUWY6pXl6DWvrkY1gS0iub?=
 =?us-ascii?Q?ImfeOFXHrNDC+n06o4Ax0uocTnvRCNaKseMNK+hAtirAYVYVL45K0zQF4dRc?=
 =?us-ascii?Q?vBa+y6k70b4ri9tXiY87T2WpwbXYN7klwtLMyHjqq+ONh4wILJnvTlPl9Ib9?=
 =?us-ascii?Q?E6U0Am65CPS9DyHBSAgU14oSbckTPBBTWpTgj0N3rdrv8fZL62I3CEutGkbB?=
 =?us-ascii?Q?NJlKr4zeF2Easw+DkmY8Qpgqot79WIP1fFMigE4yIHaepw4Vp21mXcsQWmzH?=
 =?us-ascii?Q?5UsA4mBVkkKk0sqIQqA6ExIDtLvYOVAOFwQfJqXYYmKzp5xj1QolklREDJNF?=
 =?us-ascii?Q?y/YllQvHpgONpe0CCgDDfMKHk89zPMwkZ42sw10T62Bz2n39Ntqt+9WnHK/3?=
 =?us-ascii?Q?YSQqDBzNDWqQpBm7hnl8JxsLtB4VeA+onCFprtZ2/+PihExPJeIeGbOU7PBr?=
 =?us-ascii?Q?5YlN8GV3rW3ZHmln9tBvnyhSqN9LMvooksmygJOIFDx0rfsxa3ijQb3n0hXr?=
 =?us-ascii?Q?YwlrSJQ1OBWOwky9UZ4OuOXcwNqM35iq8rUZNj27/ugXTQCiU3pj5QLLVup6?=
 =?us-ascii?Q?2VEvGwjV/QSUNef7G4gRXj6dQp6P9+NCIhNso5URs8zWnSjM+Hq099bfOrt8?=
 =?us-ascii?Q?pwYoHQudOh33GFrZakxt5BirYBcpDA0BqtDS7520RFUWcIpk0pWJEfA3KSI6?=
 =?us-ascii?Q?IUAzmp5RwBaYTpBmsRekVPSCjEXempETuw5kpTCu15yKazKqhRnA1fbFMFmd?=
 =?us-ascii?Q?Db92guyPKRCjS6jTGktXA729mStymxkgkOT9VHFgUfeX/iG0ewLglKLeXexd?=
 =?us-ascii?Q?ipuKH2bWw2bziHv3V9/gGj5B7Kmmpe97X/64pDWd+OvsLukyaMEEzI3VEjEG?=
 =?us-ascii?Q?AnofH2Umh4nE9HSh3pLP4Tmw6VDVBKaaJZT6gJO2AmpCXhR+k5Iz4oBRz5ED?=
 =?us-ascii?Q?DHnmf3OY4za18+aBeEYZUoMNmz+DXzWBZYiyc24nz6zhr4poDW+7EFb+dVp7?=
 =?us-ascii?Q?BVhj0+ocdH4un8zFpiWXZ/7t32Pxkw/4aaPIom2sAFCbbflNYeq81iigGE/R?=
 =?us-ascii?Q?IgmnoWJKkd21WcsfpQQq4z/j3JVN1I9lUV5Cif9g41NE0HEH0d0XUC2e/FkR?=
 =?us-ascii?Q?/oeBKg7eDVHyeJbXySNW52zFbt9JWvIcud+PUsngRJ2mroCkFgwJSYfILmS0?=
 =?us-ascii?Q?aVGt/l2Jw82AHF1FdxZXMAFbJzYR72AOarufW0xSbxjqSCLi2h1SiLrxzsff?=
 =?us-ascii?Q?GyOdTyea1bKuYHPW7OozYuwO+PvU1+cC66STCfKL88tHlRGPbW6RZzFtTAWe?=
 =?us-ascii?Q?qgGInlQXadDXkR6MtMqmiy1TGHqnK/10zKTg4cbPuCgo9Hve1fQvp2s6dRAw?=
 =?us-ascii?Q?Ie+DlSi4FzDxwMTGGVAonwxnfaH5BdxrXXNsdVbRzkv7dawe1qqGRj7RMa3z?=
 =?us-ascii?Q?nvS40I8P6kvhBavl+eXUAT6D6PkinULLUdFcqdbpRZRNZXAJHyoFhfbd3Ul4?=
 =?us-ascii?Q?PvXmu6qYeIFq3NGKBP4LeA1IkcMmJH825KQOziG20gegXk8n76S8cYL0XyFM?=
 =?us-ascii?Q?UiAqmH9U4bEJXsnOUdeX6piToFd3V4Vcq0VJkqwGk2nKjBFZknmBRADmJhbL?=
 =?us-ascii?Q?PFyD4WUoKCdEeZmBxpRIm94hN9EmRwqxxYIyj9LW2hkCMRM41a4bBitPz4DO?=
 =?us-ascii?Q?EkSTY/x8/BwsmGwkPBn19RR671pOe16KO2bqvAN7veU5bU55pLJH?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb2a742f-91d0-4cc0-18c9-08df50b0d400
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:14:11.1928
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WJuEO0cYrYxEfY2wnVYk4I1KKSqa98xb03G2UHdcJKdqmr+e11E2mzpz6/oE85h7wuYgBFllWuhuZr80gWboifJTVS6I2ucjHs1tBQJSsDJ8zG1IT76bmd1oB7/prahM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR04MB9895
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_121417_416515_9E706292 
X-CRM114-Status: GOOD (  21.46  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 02:25:01AM +0000, Sam Agazaryan wrote:

Remove RFC

> When DAA re-adds a device that is already known, as on a Hot-Join after
> a target reset, __i3c_master_add_i3c_dev_locked() clears
> olddev->ibi->enabled before calling i3c_dev_free_ibi_locked(). That
> skips the wait for pending IBIs, so the controller frees its IBI pool
> while slot work is still queued or running on dev->ibi->wq. The handler
> then recycles its slot through the controller, whose per-device IBI
> data is already gone:
>
>   Internal error: Oops: 0000000096000004 [#1] SMP
>   Workqueue: 10-20a0168000f i3c_master_handle_ibi
>   pc : hci_dma_recycle_ibi_slot+0x1c/0x38
>   lr : i3c_hci_recycle_ibi_slot+0x2c/0x40
>   Call trace:
>    hci_dma_recycle_ibi_slot+0x1c/0x38 (P)
>    i3c_hci_recycle_ibi_slot+0x2c/0x40
>    i3c_master_handle_ibi+0x78/0xe0
>    process_one_work+0x154/0x3b0
>    worker_thread+0x28c/0x3a0
>
> Make the pool safe to free with slots in flight. Each slot now records
> its pool, and i3c_master_queue_ibi() records the IBI info and device the
> handler needs, so i3c_master_handle_ibi() no longer uses slot->dev and
> returns the slot straight to its pool. i3c_generic_ibi_free_pool() stops
> handing out slots and cancels work that has not started. If IBIs were
> ever queued, it frees the pool from a work item on the same ordered
> workqueue, which runs after any handler still in progress.
>
> This assumes every slot passed to i3c_master_queue_ibi() comes from a
> generic IBI pool, which is true for all in-tree drivers.
>
> Fixes: 9fd00df05e81 ("i3c: master: handle IBIs in order they came")
> Fixes: 36faa04ce3d9 ("i3c: master: Remove i3c_dev_disable_ibi_locked(olddev) on device hotjoin")
> Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
> ---
>  drivers/i3c/master.c | 149 +++++++++++++++++++++++++++++++++----------
>  1 file changed, 116 insertions(+), 33 deletions(-)
>
> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> index 01e05bad8661..75c44c45bd08 100644
> --- a/drivers/i3c/master.c
> +++ b/drivers/i3c/master.c
> @@ -3619,6 +3619,26 @@ static void i3c_master_unregister_i3c_devs(struct i3c_master_controller *master)
>  /* Approximate time for IBI handler to run */
>  #define I3C_WAKEUP_PROCESSING_TIME_MS 100
>
> +struct i3c_generic_ibi_slot {
> +	struct list_head node;
> +	struct i3c_ibi_slot base;
> +	struct i3c_generic_ibi_pool *pool;
> +	struct i3c_device_ibi_info *ibi;
> +	struct i3c_device *i3cdev;
> +};
> +
> +struct i3c_generic_ibi_pool {
> +	spinlock_t lock;
> +	unsigned int num_slots;
> +	bool stopping;
> +	struct workqueue_struct *wq;
> +	struct work_struct free_work;
> +	void *payload_buf;
> +	struct list_head free_slots;
> +	struct list_head pending;
> +	struct i3c_generic_ibi_slot slots[] __counted_by(num_slots);
> +};
> +

Use prepare patch move i3c_generic_ibi_pool to here

>  /**
>   * i3c_master_queue_ibi() - Queue an IBI
>   * @dev: the device this IBI is coming from
> @@ -3629,14 +3649,32 @@ static void i3c_master_unregister_i3c_devs(struct i3c_master_controller *master)
>   */
>  void i3c_master_queue_ibi(struct i3c_dev_desc *dev, struct i3c_ibi_slot *slot)
>  {
> -	if (!dev->ibi || !slot)
> +	struct i3c_generic_ibi_slot *gslot;
> +	struct i3c_generic_ibi_pool *pool;
> +	unsigned long flags;
> +
> +	if (!slot)
>  		return;
>
> +	gslot = container_of(slot, struct i3c_generic_ibi_slot, base);
> +	pool = gslot->pool;
> +
> +	spin_lock_irqsave(&pool->lock, flags);

Usu auto cleanup guard()

Frank

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

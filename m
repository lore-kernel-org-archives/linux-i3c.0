Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D84606A32F
	for <linux-i3c@archiver.kernel.org>; Fri, 18 Dec 2026 16:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gvS9bfEZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=O0g5MoFY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=70k2XJR0DQO5pa2lz/RSrxKdmqL4Z4mSz9oNnFdiEqY=; b=gvS9bfEZ0tUrpLyL9no2ISXxNV
	8gastmzzJSdKu93pblCzxMnWg683/f7vlGLkNBvhgX8QPgl0Ir4QV9tgK7cGRakKPWVWgo+xf/ayT
	9ylBQs/1JTMwsyUVH77inOU7qMiIxjEp+lQpEpC+ZePqyBiU0ilnlQkeli8w7NdmRTv9dIE0ozkd3
	2tR4At8WehbVDbiP8/4vptdsZcSzlkooVfYvspXy3qr0Tpdht7PFYRQEDHfrNOd4Tw7UQb5FBX6d1
	Ue+RA9szg3SD/eLA6pXgiGuXf4dOkDdhBgGzpin08NJXkj9Gx/EDlfQS2NQvFZIgKXjWKfev9JjKb
	CkKdLMGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeb9R-00000003DaQ-02Nx;
	Fri, 18 Dec 2026 16:49:49 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeb9N-00000003DZc-21Dl
	for linux-i3c@lists.infradead.org;
	Fri, 18 Dec 2026 16:49:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MTevvs9t2QyHNNLNsmHNs8zxD1dSbsK5tihf2rMo5Jy4vQ0cwItC0JTKM8dpJs3RMB4Yg8sXRrTRv6CQtcee1M0iSgl5PO8i6CNUT7RcwTNoahGKWTniCBCRVnZfaWFnDbiUmoLb1YMzXK6NuXprK56xH453zSyYwyfJICmMmZ4+XQlLHKStsYcvOekY5uA9pk9J7BrioesIG1RxEfXPhBQ0lpY5Cm3aWjKaMevt5MHAuis7tuE4JIliYl5r9bFMj0h8Tv9RRAFaZZxtC2Xr3Zmgmve1vY9S6DKxv+wyyZ2u4qFESZuiwxpNiD1Lcf5O6kjiihzCRHHj0l3CoV8mDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BX6aIj7QnHrM/scdC8ZmsOR+XjGXQRA6OgJMQJEMcnc=;
 b=PNfZgZUpzaaehc0ggOlkV1rYuMYzeUPFPZLWwDAEHi6XCNHumj01HH5AndGcGZoKtTn97aQd637aCWKEdXCcWTJ62hyv52zEQNludF82Qp4uQZCUrGDjl1CqR2ELpAfAjFYo45+3cbsZ57THje7O45KZcYSoqDYFh1KWI5nE6vH/pbxvRUxo16hLzCbS2nzFRQL53RIHTBKmkA6/tous7kME4RlkRnvNf9no06yKVObWdWLBLgkAUbx6kA69XWszcxalF5Ax5TnjT6gL+fkbFm0Z/R5yr/MdTrqr2jsFJs5O6NuY8DikbiXbIYwykuzkHnKCnuh+e6GnQTGIfnNy0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BX6aIj7QnHrM/scdC8ZmsOR+XjGXQRA6OgJMQJEMcnc=;
 b=O0g5MoFY4+HQBiawfVJUH2WxsWvmzGCgEQM7aLf5l7y+LP/mAt3M/kG1R/w+t9GwYdBCufBwVgXATvnCnn8YIzGB6F9WRDtJUi8d9Gst6UKzeS7HySGP2tJKfypnaOznCXoIOtzvoFm5v0GGVHAZRdUVH5YbDrZxUFAMMJdxi6IUnrP6LA3GGyWoIilwZNercSVqL0Z8hNHkzD35O+xSdlv5Qa8A+Gu+ckK6XDgdvdftqF6J5A/HuqgmXn9MpzcRJql1zqtDOc5+fq5U1IKh3YSP0J4rt3GnrMUNQVn8ezIhHlAlSYc3Tt5rnXv6UVpqGxFbXbNICXK4hFWQmNIX7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB7809.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 16:49:41 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 16:49:41 +0000
Date: Fri, 18 Dec 2026 11:49:33 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: linux-kernel@vger.kernel.org, linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com, broonie@kernel.org,
	mfd@lists.linux.dev, lee@kernel.org, Frank.Li@nxp.com,
	lgirdwood@gmail.com, vikash.bansal@nxp.com, priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com
Subject: Re: [PATCH v24 07/11] i3c: hub: Describe downstream ENTDAA devices
 to the parent
Message-ID: <ayVkHefpOu3PTeiv@lizhi-Precision-Tower-5810>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-8-lakshay.piplani@nxp.com>
Content-Disposition: inline
In-Reply-To: <20261218065004.3915317-8-lakshay.piplani@nxp.com>
X-ClientProxiedBy: PH7P221CA0037.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:33c::9) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM8PR04MB7809:EE_
X-MS-PublicTrafficType: Email
client-request-id: a718fa3b-0c3d-4d52-822e-8a64c1211394
request-id: ce8c0235-bf69-4d4e-f893-08df5d26e95f
X-MS-Office365-Filtering-Correlation-Id: ce8c0235-bf69-4d4e-f893-08df5d26e95f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|19092799006|1800799024|376014|11063799006|56012099006|5023799004|4143699003|261009223027099003|22082099003|18002099003|261028144727099003|261021123027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: Lq58Q3VXkqnTNuMYjR0eZpvmy0wwFuZSJhGkcswLvqQoQTzt+9u2doOBxeZ0F0P4P1LaLDQUV2diUve700tht+mxRrsSoN8NVt/eNG1mWcOG2f312wz3xtDvo0KmAGt1IWWLii30tX/bqii6lt0kN1r4eZJpDFxxtT/GFlZ5ctyr0ciVBmvh3mtTVcpdnpYF66EnahQTqFoNA71egkgSR77nI31jRAIM+zwJuvUeQnoOiEG7egtoHzPqM86PUW4Ner45KSMo1Oi7qvK6Pti/B0/g65obmAn/JxiQO84oq2cR/mJg2giKFzszYKcMoR/rgb5mU+NcIZjZp4y//gaBEMAviVUXlS0oWmj2ojV+T8h2XS1EdxTGBu9UdOxo1/agVnhJrwDi4+hbc732FzPKlNLp+kElBJE/iyHd4RHxBERhw1Yvxjo/kEQj3CyHy+mn7cLx4hb2HHCvIn7NXUqU3asuNqGcq6Ffao4rcAiRp+Fm6nK6sbkwBeoX5WVVXHbNmFkxO37+bkiR5018ycwkzE1UdNykBQWAoE2SE6vIq8lcCCoX3pCtmzAFDKbqmqEIRZcm2xfb1zN9+wuj+sfeffQ/GwRQJ9R3xCOQ+dMVN0mNHNDlnfn+n26suX4oex6gNdPXQozm1s4Ics9DBCnU4FpuXY2oCmAoT1lZ+x0inpg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(19092799006)(1800799024)(376014)(11063799006)(56012099006)(5023799004)(4143699003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261021123027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xXBDx/rEfF+ZZ+hoJIGjbz+VO1Q78yYvWeOc7dmxoOsFLvZMe/ExsoI0P5Zu?=
 =?us-ascii?Q?gBVPTyyNjE07eZfnYe3KuJdvrMuI1Y25M6HTlbSpEY2+V8naPc2AHOe38ccA?=
 =?us-ascii?Q?orfBzY5LhckkiPAsfyOmVBjv6IWS1KNvMpsTrIV7qVJWBPsH3BefD8qIhT4F?=
 =?us-ascii?Q?jMTQ60FfSHfRrCDg/rLbavZ9DSTttjdnXQNHkizW7JoV+zvJQoY1KpxtJUXy?=
 =?us-ascii?Q?mFfkUZFN219xDfdgfp1hB8aKpBM7YHHKNXas490W1oe3SgFll7MVwwFSM5bq?=
 =?us-ascii?Q?Gdoai3i0WnRczMuQczJTGIZBq7Vs9P5SGZ2D23OZ0aU6s+yztYmSXqW0284q?=
 =?us-ascii?Q?8yhACldTWe1KZerQCi09WwbrL0ExF9qGKv2uQEhZodTBVdYrCmcR+J96X8ez?=
 =?us-ascii?Q?udNWfIQ0TKblDdX0q27P/Ts2NzrbSZ5oTauRKSXwirhVO1P+80tCVAY+9FpA?=
 =?us-ascii?Q?HhoxMfiYmjQC5x+UdmokiRaspu/7lkS0rM4lFHvjtU+KpeSZL15AdX24wkG6?=
 =?us-ascii?Q?Eezbfoe+y87NRX5YPwS0cNKN8C6iaDvAg/MFIvkQJZJsi0EbVZ+/BdciIhVY?=
 =?us-ascii?Q?1+hvdllT9DgCp3hH2kBLmxgshZXzgPpwfn1vxWPrYzE/R6zKdXsmomxhalOb?=
 =?us-ascii?Q?sdBucQFvWSUfYUUWIKELPZSNJW3KJ+VLBUBoBhEyKVkEODkSmM+RpGPVk4J5?=
 =?us-ascii?Q?sbVFy04VxngjW6tIjiOnVjzb+Yib0aoYpW3eoWZnTGak71o7z9iNtQcIJLoZ?=
 =?us-ascii?Q?QF0fqeakxPgDWafoZIr2kZNSSr9fzjIdlj3FdvDkV41S3kvOHJ8/EGtTRTIR?=
 =?us-ascii?Q?A7rcKiuNSlhrGQaocbxjxdn7MMwfLiR/60Ga7SMlOr2i3cKz5UGpzQS87D8j?=
 =?us-ascii?Q?c+MBOG/k4PMYq9y9xr9z69w8RusgIJbIXLkm6vJr2ftnj2Tts6vUmseGDIrU?=
 =?us-ascii?Q?gHzhgQ07XYiTY0tzqMuxZbxEVVEnisxUMvSQgZIbeGgDmFYaIHy9698wIkcv?=
 =?us-ascii?Q?j/+5OzW1sGHvcGMr2Apib0hK02uHb8cHaNA8r/R/Wy7PEvKSnWZdaH9n/b+I?=
 =?us-ascii?Q?nDQMPKvGIvEq4hrWiTGopGmktxcc8F7nWuks5Bt4bVaTyPlLN2kTdl8W/Wro?=
 =?us-ascii?Q?nQLjr04bsICDHc3YyoC5oeIl+wHszlaJ7N2EinlUqCv5BU+PLWQBM+QbRNjR?=
 =?us-ascii?Q?OEnrLLtCG/ZWIBpODiN46/CBLktgSBMthC1B+PUumsk1xAYY28uMbao+dXKh?=
 =?us-ascii?Q?gnueMuQVVP23N8407/73P6xFiRF+sXgxLWzS9j/liyMciMTSm/AuTxHgkRDB?=
 =?us-ascii?Q?AOUN4DM5/aPTo4KAica8euTqOzXmNF5/Ucia5Ias9IlFwUg4BGG/nBC3UyWS?=
 =?us-ascii?Q?pfCylmxI9SggbSrSxuobXSsei1q4yxKZrQNAbI96uf/dflteFJs3OGjPWxJR?=
 =?us-ascii?Q?LkDSxEsKI02N0fyj90QP+oih6HYDzcjsfPDZLuqIh4lX3ANGrPN1rESOPAyk?=
 =?us-ascii?Q?rT9a+wH1nnK7NcEccdhqQ0vEI6ZpgjV2UEZOYKccElqgsgnZUKsjtiVlHuBK?=
 =?us-ascii?Q?FT3RZZe9Tof8Mtk5N50kq+4LqYyfceCGifoy5yV7IW3yQFpBTe9yWhh3wC21?=
 =?us-ascii?Q?yrNy2WNby0AW36Qe3ErW3MZayN1tk0yUWUdYqCGDETEPNs3FB+D7ihEiKcBz?=
 =?us-ascii?Q?Z8/IUqrwiRQENmoNDYDsQOUVvUXvdsojPEOE8W65gpprXVDDNtb2KsGTiznh?=
 =?us-ascii?Q?/CNsxgG/6SfB4Rvl+c7y5KnWFFgtz6ZwEpRnrRf4RCN0nf2ajXnN?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce8c0235-bf69-4d4e-f893-08df5d26e95f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:49:41.6390
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kyvvSapKcD1crWYxLQgzUYqvaPPDrOhIhulqLbkxBFzt+Ko0l46wv8f4C9VAVUH604MJ/UV+Y1o+vbflMza3E1OfVKctt5PQb7pQ1KVN3pet0LKEZlneRrZ/IcTPOKjX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7809
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_084946_572707_FA25AD4C 
X-CRM114-Status: GOOD (  27.57  )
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

On Fri, Dec 18, 2026 at 12:20:00PM +0530, Lakshay Piplani wrote:
> An ENTDAA device behind a hub is discovered and registered by the physical
> parent controller, because i3c_hub_do_daa() forwards discovery there. Its
> firmware node, however, is a child of a target-port bus, not of the parent
> controller, so the parent never parses it. The parent therefore cannot
> match the PID it reads during discovery, cannot apply the requested
> "assigned-address" with SETNEWDA when that address is available, and
> cannot associate the firmware node with the device it creates.
>
> Describe those devices to the parent with
> i3c_master_add_entdaa_boardinfo_locked(), from the same Device Tree scan
> that reserves the other downstream addresses, so the parent recognizes the
> device it is about to discover.
>
> The description belongs to the parent and is kept for its whole lifetime.
> It survives a later node in the scan failing and the hub being unbound, and
> a subsequent probe of the same topology finds it by firmware node and
> reuses it, which makes a partially failed scan and a rebind safe to retry.
>
> A device the parent discovered before the hub was probed is already
> registered without this description. Rediscovering it restores PID matching
> and the preferred address, but not the firmware node, since only
> i3c_master_register_new_i3c_devs() associates one, when it creates the
> device. Probing the hub before the downstream buses are reachable, the
> normal case, avoids this.
>
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i3c/hub.c | 34 ++++++++++++++++++++++++++++++++--
>  1 file changed, 32 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/i3c/hub.c b/drivers/i3c/hub.c
> index d7b88ef8b654..dbed88456624 100644
> --- a/drivers/i3c/hub.c
> +++ b/drivers/i3c/hub.c
> @@ -1350,6 +1350,23 @@ static int i3c_hub_reserve_dt_addr(struct i3c_hub *hub,
>   * controller is registered, so a node accepted here can still be rejected
>   * later, after earlier ports have been registered.
>   *
> + * ENTDAA devices are also described to the parent controller so it can
> + * recognize the PID, associate the firmware node, and apply any requested
> + * "assigned-address" with SETNEWDA once the device has shown up, when that
> + * address is still available and the command succeeds
> + * (see i3c_master_add_entdaa_boardinfo_locked()).
> + * That description belongs to the parent and is kept for its whole lifetime:
> + * it survives a later node in this scan failing and the hub being unbound, and
> + * a subsequent probe of the same topology finds it by firmware node and reuses
> + * it, which makes a partially failed scan and a rebind safe to retry.
> + *
> + * Limitation: a device the parent discovered before the hub was probed is
> + * already registered without this description. Rediscovering it restores PID
> + * matching and the preferred address, but not the firmware node, since only
> + * i3c_master_register_new_i3c_devs() associates one, when it creates the
> + * device. Probing the hub before the downstream buses are reachable, the
> + * normal case, avoids this.
> + *
>   * Only the addresses firmware describes are protected.
>   *
>   * Return: 0 on success, or a negative error code.
> @@ -1401,10 +1418,23 @@ int i3c_hub_reserve_parent_addrslots_from_dt(struct i3c_hub_controller *hubc,
>
>  		/*
>  		 * ENTDAA: the address is a preference, not a commitment, so
> -		 * the slot stays free and nothing is reserved here.
> +		 * the slot stays free. Hand the parent the description it
> +		 * needs to recognize the device it will discover.
>  		 */
> -		if (dt_dev.mode == I3C_HUB_DT_ENTDAA)
> +		if (dt_dev.mode == I3C_HUB_DT_ENTDAA) {
> +			struct fwnode_handle *fwnode = of_fwnode_handle(child);
> +
> +			ret = i3c_master_add_entdaa_boardinfo_locked(parent,
> +								     fwnode);
> +			if (ret) {
> +				dev_err(&parent->dev,
> +					"%pOF: cannot describe downstream ENTDAA device (%d)\n",
> +					child, ret);
> +				break;
> +			}
> +
>  			continue;
> +		}
>
>  		ret = i3c_hub_reserve_dt_addr(hub, parent, child,
>  					      dt_dev.init_dyn_addr);
> --
> 2.25.1
>

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

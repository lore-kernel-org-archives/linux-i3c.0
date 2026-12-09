Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1848E606A31D
	for <linux-i3c@archiver.kernel.org>; Wed,  9 Dec 2026 16:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b+Yoa4ER;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UqndrI6d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1Lnz8BO110n59Dx+thmSTRVdxHkWOwB105c3xyyf6ds=; b=b+Yoa4ERHta6vqLs0Ed1FNFPmM
	hciK+9ApgFX3iS/5Zw/9BNNvrfWE2E31oUE/6p2YB55y0jvkPzpC6FExpB3/llTErXWI2cv6Z/0O5
	wtMbIqnIJLhojjvNm3kyKdVaNbvuH35Hl+Kl0HgtLhf3ZsBZIeZGMwqqNSUR39my2DY25Bh9tVSb5
	BrF24J5bXt1+nOfB9Y+K6JRL03r2blMQ8H9whPejV4F5/USDOJk6Z7nYrxDVDsx8e49VEADgiGJ5f
	3ZWdVgkcdjtv8+29k24pgtgcwSf75xJn9ZzmA0pM/N9/icY0Omx5QDzQ8lqdM4UeBOmpH4r7owCTO
	ZrmYyfPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKkR-0000000Cgjj-3Cq1;
	Wed, 09 Dec 2026 16:42:31 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKkF-0000000CgXu-3kQE
	for linux-i3c@lists.infradead.org;
	Wed, 09 Dec 2026 16:42:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=szzT/7QN6fisdspHEDsOe0wuw7jpYy/4atQMNgh7Ay5dgvKFxEug05qzOeyt9HNJNY27t2XVn9QnnLV2gFREQu/WgX3B3JuXH1GHe0naxpxmN4LaDMir3hu8KvpSaNi0u/cknqKfl+a4ocYp/mXqV2pJUVIS9UyMk6MIKwWS/Sf7TZ377sWQLIm9BRBhMeyjOQy7XthZ6qQjfLRb54upVrUWCQWkwSiISgftXw7P72y2g9LBmdLNVzCxUGz/1/2YrsgSADybGvlj42y6b7mbqfVa4NcLh5BmdzAMK1OH6SfYaYNCUEbmpnbwz9L93dEAM3KrqPpS3+KCB4HfPNkKWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EippUnBJPKH/GXYHs56zv/4ZHRosJGniyaUCQl3BI+c=;
 b=fwiKxT5KJmZqke4RPiKYZSb9nIyyf0ju1DmqjyHPsTcmapKScmrpm1+5Dao0Ntk27rHvyBAuJMWa9jDhZRE6+SPUO0bpy9nY+wlfKpE0W60SQwN/Tniy5oABykhnuSXq9BLza6XCKwKjvLzI6Vpr4r1iLfIDd6+ZiSCmiMa9uI5pcs+hskUT0o+uVTmx/6o+qkLvAAWAq2vlJkXt3u87aXXyM9AnZTE2kI/+U34XNcKXC/8Lf6fHeTLaqwOu1d3qRFFd9bhisgIrZm40SgSjQm7nqePm4cRjh/Zla9abp1V9NPpwQjSP15zrfDu09s7O3KM9j4cQtTsDPlSWy/vkgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EippUnBJPKH/GXYHs56zv/4ZHRosJGniyaUCQl3BI+c=;
 b=UqndrI6dQzlLtn8OR5FhX1TuSkkrE003FfK8T/9X6nnEH3AXY70Sr+XYcgGQf3myZSxMlrCdM7k8+rG2HNfDoyQwLEK4P2/5B9OFloVVmIsOAbp8lrvrEDs7vZmSSEi4iXna/Oys9LDSbk0W5BJx6Tv6FMYS7fyoHYX9TrJGhGO4qCis1h8ykLvaUfyU6dsw+3sXXZwvVbfArUaYnQufv9IPwNI4XFrqoBGi7aGkzPuHau8rGmXGAXSzR8lWJ5sm3VSGfa1jLEfsnIgKc38dgvgxRGqheQUltqYqt/uj7UYSelPB/lrNuNP2yQ9pfkfBPA+hc/rVWa08WY4aADCKvw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM0PR04MB6834.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 16:42:11 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 16:42:10 +0000
Date: Wed, 9 Dec 2026 11:42:02 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Sam Agazaryan <samagazaryan@google.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Leo Yang <Leo-Yang@quantatw.com>,
	Bart Van Assche <bvanassche@acm.org>, netdev@vger.kernel.org,
	linux-i3c@lists.infradead.org
Subject: Re: [PATCH net] net: mctp: i3c: fix deadlock on device removal
Message-ID: <axmE2giLzAfJK432@lizhi-Precision-Tower-5810>
References: <20261208075450.3594767-1-samagazaryan@google.com>
Content-Disposition: inline
In-Reply-To: <20261208075450.3594767-1-samagazaryan@google.com>
X-ClientProxiedBy: PH8PR02CA0027.namprd02.prod.outlook.com
 (2603:10b6:510:2da::18) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM0PR04MB6834:EE_
X-MS-PublicTrafficType: Email
client-request-id: f6c5f25d-adca-4c7b-9a3c-89226f846a28
request-id: c5567a29-df03-411d-2f56-08df56135ec6
X-MS-Office365-Filtering-Correlation-Id: c5567a29-df03-411d-2f56-08df56135ec6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|19092799006|23010399003|10067099003|56012099006|261022105027099003|261009221727099003|261022115727099003|261009221227099003|261102123227099003|261009223027099003|261009220027099003|261009223327099003|261021123027099003|261026140227099003|261028144727099003|261021121427099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: NlPYeBegn81R5rGsq3RjQwXRtEpIer414TDXr3Yyg2nEIgXoSCriATgK6paYLMZeExjNkUZeOO7UBTVu5Cnx8SBiAvxVd1rfpzuSADQKyRKINlKChHj3wboPzTUcgUl3aNT/h6kqfWD1XexqBw1YwNuKGU61iLvjG0Tq2u6eK3+g4qBQiXNSuIaBHr7RL6SW6eHBdiRZITzxyRkcCnKaTDW7F+A1DL7hkNfwmkKbT7J2u2Dz8tJBo+XDxJjtxB+/QY3i1fmY2cMO0qaV/RS3lIlAUeeQ/ovgWpsLD3G99mHlfNLu/znXNZStr2jFRzq6zXYF6uJmm6uO8cwGUhmgnSgkBg5TGr2rbDN29SoP3er3lAi1i3yE0B7aBX3Cbo/aRztCplRa8V2R0uLUGfrbttgeYcWEC07fe3HI3zJQOYgeshCdLSDPdUs/8hytbfvr6B/q0gh/hOZUjAzoyHzynbORKA2OW6sO1Ue/AN6zkJbcd2xkulE/tosG1ZIQLvZZEKf+reCpCm1t+Om46u0SNbbI2vZzL1nwfTCyLIdPNkbWfos0g7m8pxWyrfePqDy72OaHZ2K5rqGAw0vKW6vErvyQ0YwCWTrl6lBfLMzwceJ920oVFrKJ4z3t/zDuNyXADep1AmCcugaV+yG9axWnzksCDdoTmaLnfOlLECFb4Lg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(19092799006)(23010399003)(10067099003)(56012099006)(261022105027099003)(261009221727099003)(261022115727099003)(261009221227099003)(261102123227099003)(261009223027099003)(261009220027099003)(261009223327099003)(261021123027099003)(261026140227099003)(261028144727099003)(261021121427099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ICvTKnj+AQvTNrGborNPNGYD0ed/kMY+P3Zdw6+qK60E2gi9aRqjAVowRdNg?=
 =?us-ascii?Q?dvBcjjSXfXGKqi1Qb1BaWrUbdmpeW53Ylv/hGznJWVVOExOTuTl+/cIzbu8S?=
 =?us-ascii?Q?vNgYV8P8Fi4wD1dBD6oEQOe9dPB0uiilV8RlG9VFvMdw27j+USM/mIjKJ9Pb?=
 =?us-ascii?Q?kdIScZfpmJnuqC9RybxZ0Z1WPM6TH9K9Dvqe21LTd5YpZI/dgFyZybn5ZRW7?=
 =?us-ascii?Q?NHalDY/OTnRlkcWeb6+Oe6Dzf03ByJmjh1hLW/p4PFz5jDDnKKRaEyf8CbJi?=
 =?us-ascii?Q?a82c13nGWnuFTKwilKxt8deLK9y32FuP08XIJ/bnlrBrVYLZ5cqkFLTGi6Mq?=
 =?us-ascii?Q?bokyWlJIjgHF/oD14ie/ZUEqphIWGliSwjVmvSSI/VlnrCmHwMlJ1ku+9yJA?=
 =?us-ascii?Q?qbBxLR29pGSkZB7nShlhzfYOppgI/JDfDfX0vBSHhZEPcx6elzQgFzOzSQx2?=
 =?us-ascii?Q?VxZPS19r0frQcbClDPqkV+iWoGodc+8Yg/oRBJyI/e4xb4JQr4Zh5xbNsfZ7?=
 =?us-ascii?Q?3DXHDUZTnZA2RUvNsIk4izYNStsIzKcYf8q26HDFBsDa0SAXnCCvxzDJocQe?=
 =?us-ascii?Q?N7YGJa6RUbOy107T3Bt4jVQdLx3TtNIouK81Ct3Mo9cx+KYBi/fgQXVyXDsD?=
 =?us-ascii?Q?/5+xslUgnsyQGOwK1nzkyM4aWgxR5byfQFtrua5Nivmy4hRVYcvSEW0A4SVi?=
 =?us-ascii?Q?yvCZCi+FLhRRIbOgd2ZTOdpz+EsrATt99or7l38RE4QRTcdkOjAs4JmLXzZt?=
 =?us-ascii?Q?4+WgaEcW9X7hcufAPdm/3v5XWGR8btY3j3+avDALnDQbUAwqyy6BGfbtQ/le?=
 =?us-ascii?Q?cgjZyFzF5qPM9rZSzMxP1kiz4+ScTxUJAlXD84MS1CBDu3V7pSedhS7FpoyY?=
 =?us-ascii?Q?Zk8lCjsNaWepliDhq5phIqYYwO8Rxjbvc+vnCHDBQYr3hzaPVYfvfPwZl3KR?=
 =?us-ascii?Q?42mTLe+m5mzTcOPrZDzLOzY+sFHe4kuDsf5eb6U5SEpGP0Wtgu4rNgZKrif/?=
 =?us-ascii?Q?aobYlpiv3jE7QrdgblX+g1p7Ew1n6NDBNhctrWoVbMl5a/RN2Ts0Qs5777VV?=
 =?us-ascii?Q?jOJRKcpdDbjLDx+PF05LlJXP4jYLeHtHJPVE7+K0hz7Vgp7bYSzgxEUCHNIk?=
 =?us-ascii?Q?t1rrZIv9aRhJhnTnLPHuTcfDZJ2OOdgaAfQGnVCnYzyhvisPMn229I4AvXPQ?=
 =?us-ascii?Q?qE5XwrDEN/eZ5L24xR/rO8KDXf12sXNKRzQMHx9JerWV6e6w8SoK9d4ynS33?=
 =?us-ascii?Q?OygirhEosdJYa4ORLEPGPOEPrW9DVfv0Nka+99Ea/F8OQoegeNyV9S0XXMHI?=
 =?us-ascii?Q?KMIZQstE/IjTRAjH4GuB0C0hzX7gWfyQp1MtAfbPn9Ipu8rwurhKkS1EiPfK?=
 =?us-ascii?Q?8ZdtoiwHXnEoBWaRVEzKzSEIf+rmSRwEY1fjBGhy3iYomLzM2nGPv2BN4YKA?=
 =?us-ascii?Q?3Df5WOv6FzZJ1r8NS3gEyXKrJTsS3qdIScVeRLOaUsd4iEWCYcrMldGZZ9xX?=
 =?us-ascii?Q?bxM07nZ4sfMuLNOiIUKC/669kbHQzSsdQjuUEdJrxbMD4AtdM+5AVy8036ad?=
 =?us-ascii?Q?Q+xPLGJnzyvij9gMmOxHx77KwLOpb0GPPqtOfCb3qygAVL0SnXNxyaGiBh/I?=
 =?us-ascii?Q?IJhf28A51X6rZctxBTq2l++SallNbL57Ha1sdtNfgzLeUWagjvdsCO3NSQx6?=
 =?us-ascii?Q?NzHOMcJZNIbNeWMhMeLhJMwYaxubemrgipOzQ3nh1YEHIFMb4yNA8LtzK9JB?=
 =?us-ascii?Q?xBeIaCVcGWlAArKG28zJ0B3tIz39b9RwIeCSliCOJKkRqf2B2EjY?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5567a29-df03-411d-2f56-08df56135ec6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:42:10.5905
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qUamXUsTkDXtshksXWZOcZFWAwETEfowcwEHhlBXx1yM4/Z78C35pfwcjPqevukqncgTPH2QRsOBoVcQrcOvu5Ii2hCJUI6w08zDYNUCMJcnhVd0ONnq2T6jzKuLgGbl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB6834
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_084219_970212_50631017 
X-CRM114-Status: GOOD (  22.03  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 07:54:50AM +0000, Sam Agazaryan wrote:
> mctp_i3c_remove_device() takes mi->lock and then disables and frees the
> device's IBI. Both wait for an IBI handler that is already running:
> i3c_device_disable_ibi() waits for pending IBIs to be handled, and
> i3c_device_free_ibi() destroys the IBI workqueue. Since commit
> 2d2d4f60ed26 ("mctp i3c: fix MCTP I3C driver multi-thread issue"), the
> IBI handler takes mi->lock in mctp_i3c_read(), so removing a device
> while one of its IBIs is being handled deadlocks:
>
>   INFO: task kworker/u16:0:510200 blocked for more than 31 seconds.
>   Workqueue: 10-20a0168000f i3c_master_handle_ibi
>   Call trace:
>    mutex_lock+0x3c/0x50
>    mctp_i3c_ibi_handler+0x124/0x2e0
>    i3c_master_handle_ibi+0xc0/0x150
>    process_one_work+0x178/0x3f0
>
>   INFO: task sh:526818 blocked for more than 31 seconds.
>   Call trace:
>    wait_for_completion+0x80/0x160
>    i3c_dev_disable_ibi_locked+0x7c/0xa0
>    i3c_device_disable_ibi+0x38/0x70
>    mctp_i3c_remove_device+0x2c/0x90
>    mctp_i3c_remove+0x34/0x50
>    i3c_device_remove+0x28/0x58
>
> mctp_i3c_remove() also holds busdevs_lock, so the tx threads of all
> mctp-i3c buses block behind it, and MCTP over I3C stops on every bus.
>
> Disable and free the IBI before taking mi->lock. The lock only needs to
> keep the tx thread away while the device is taken off the bus list.
>
> Fixes: 2d2d4f60ed26 ("mctp i3c: fix MCTP I3C driver multi-thread issue")
> Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> Notes:
>     Tested on an AST2700 BMC, with a test-only delay at the start of
>     i3c_master_handle_ibi() so that IBI handlers are still queued when
>     mctp-i3c is unbound. Without this patch the first unbind hung, with the
>     report above. With it, 16 unbinds on two buses completed while handlers
>     were queued, and MCTP traffic resumed after each rebind.
>
>  drivers/net/mctp/mctp-i3c.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
> index 5f225999d715..15a2d670cec8 100644
> --- a/drivers/net/mctp/mctp-i3c.c
> +++ b/drivers/net/mctp/mctp-i3c.c
> @@ -311,13 +311,16 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
>  static void mctp_i3c_remove_device(struct mctp_i3c_device *mi)
>  __must_hold(&busdevs_lock)
>  {
> -	/* Ensure the tx thread isn't using the device */
> -	mutex_lock(&mi->lock);
> -
> -	/* Counterpart of mctp_i3c_setup */
> +	/* Counterpart of mctp_i3c_setup. Stop IBIs before taking mi->lock:
> +	 * the IBI handler takes mi->lock in mctp_i3c_read(), and disabling
> +	 * or freeing the IBI waits for a running handler to finish.
> +	 */
>  	i3c_device_disable_ibi(mi->i3c);
>  	i3c_device_free_ibi(mi->i3c);
>
> +	/* Ensure the tx thread isn't using the device */
> +	mutex_lock(&mi->lock);
> +
>  	/* Counterpart of mctp_i3c_add_device */
>  	i3cdev_set_drvdata(mi->i3c, NULL);
>  	list_del(&mi->list);
> --
> 2.56.1.987.g2ec0ab4260-goog
>

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

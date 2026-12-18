Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7FD606A32E
	for <linux-i3c@archiver.kernel.org>; Fri, 18 Dec 2026 16:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OIhyDp1/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BqyiRU80
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vq5XoPtUqF80r9Q8KgdrO6dE4mxNPJAo0VakF4FjUeQ=; b=OIhyDp1/cVyOWKHb1MoehAR+VH
	VV7+o4wcFnqDnf8H8b8yAnexrwzFiSnvIFVz0z9ngDwWFnT4TK6JO/rffmvHGKBSl+3rbJcHeRn/S
	0CpwUUdzJyFbV2tNX50MZp1plui99Ish5NszZRtM3VWsh3RXQxvpTowHwSvtKjc6yNhbJkzi1e2Im
	d2WkYSrZKY+C3Po4TzwdCGpMPxmHU5JKOBEr4ix1ywFyoLwP/gCDjg7IVt60lVz3AY7un1X+3RDII
	FlmDkhRJd9O927IzTyu4Wne3CkoYtocOkHwpdRewd/zHtqG9T2sUWb5GPh/ucFuXIyz+7n8vsbzs+
	KhuMaZpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebHi-00000003EL1-2DZo;
	Fri, 18 Dec 2026 16:58:22 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebHg-00000003EKU-12iH
	for linux-i3c@lists.infradead.org;
	Fri, 18 Dec 2026 16:58:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qggjezGvPJwIJOMd5t7K4cjp3Y5L20hTgJiTaXKUtzQ1r2pRRAV42guG+SqTBcE0alusp2jA6qBZdqQKT6nvNBJDXTmPAY4GxJH+udOFVojGw54TAR/C937UtnENZXlAPMHlEf7CSx1QQJZwoZDD8ryVFRGGscu+GwYHy04pxDZ6Ch6sw8G+h0vJq8AtLXKB9LCjfITtwjxFxrEwpTNPWd3TiKxzbbav0W8wuSulWTBEHH6UihvbDC3Th6fav89hEBNRuQQ494ywT157ZP7m/IBR4L+Ikiu7zBD8LpzIbn4Vk8N4AhblIsDfjHS8wGL5/RBDI65u7p1F4a6V2TCxhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5Iu2CscIHMeHtLX+52C+7sJk2WUOHASgtaq+2dWtkOc=;
 b=czZMHoiXyyz69I7DreyDBvfY3A158cQpPCNtiREkDQK9MvrO2RVZ/9pnmtetQzO67XQvReAX89aj2WUKY2IkE9nNDejzxed7Qe4JAK12cjSCUsFiklAuPw5PuHRGzgBDN8sRT0QfeNq2I4fFpqSH49N9zBhfxbINk0tcloE6vuoVGChqUwWU4T2iVR4Bi/qenwAiBuKyP9E9C7a1RKPkOSr4qA6iY+dAin8WTjuatU8lnt2JUxFjmFIJS7kgQLfk4jOaOyQvZsnO/N1+/TYjwatqskG5XzWeE9ZkZeZ+N+mV19+EzqgfYf/xPt2NOotuNZ6LSWrYxN8+xKvF/MPBhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5Iu2CscIHMeHtLX+52C+7sJk2WUOHASgtaq+2dWtkOc=;
 b=BqyiRU80EpOKygoXUW1cNzRxbKFmRtF2JCFKLM3euWc9Pwis5lDte5cjfMTcT8z9yzWrry8pROU4nKo/8mt9Y9vjcWh6d6XI8cLB08cs/Ca7caMDMs5AYlm3dmo6lpu1SeL+GhaDjNHh5kFGKHLDbWV1KwNr6HMHYW/CuzhGjCtqNUX583gLaStJOsQH76KSfq0PRarw9+za5O4g+353iaql/oqOr+WkC1TNiijNut8yj6dWIZn5OLnvbwxDDtRZWWkGe/4uWEm/fJwyH0lfE9Ef2XRFVGmWmZKP4mPoJ0EONQaOWcLJvx3glpWIL25hiiKHnNJ07MOk3rVNfta9eg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB9045.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 16:58:13 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 16:58:13 +0000
Date: Fri, 18 Dec 2026 11:58:07 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Jimmy Chen <chunchichen@linux.microsoft.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org, Jeremy Kerr <jk@codeconstruct.com.au>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Shubham Patil <shubhamsanjay.patil@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>,
	Thara Gopinath <tgopinath@linux.microsoft.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] i3c: dw: Do not complete a transfer on an IBI-only
 interrupt
Message-ID: <ayVmH-gFNwM_exlT@lizhi-Precision-Tower-5810>
References: <20261218054744.358196-1-chunchichen@linux.microsoft.com>
Content-Disposition: inline
In-Reply-To: <20261218054744.358196-1-chunchichen@linux.microsoft.com>
X-ClientProxiedBy: CPAP307CA0004.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB9045:EE_
X-MS-PublicTrafficType: Email
client-request-id: b2649d17-abae-43b5-91d0-d69951214a43
request-id: 94a9dea4-2ffe-4085-b3ab-08df5d281a70
X-MS-Office365-Filtering-Correlation-Id: 94a9dea4-2ffe-4085-b3ab-08df5d281a70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|366016|23010399003|7416014|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261009220027099003|261009223027099003|261021123027099003|261009221727099003|261009221227099003|261021121427099003|11063799006|261022105027099003|261009223327099003;
X-Microsoft-Antispam-Message-Info: Wiw+KjsHIq5RZQ8FDw8mT3xqMGe6n8Us8F9ZtxcOzGe/xF8ZbtHilfbOkEQlhmAVzLWSYDKKkFE9/JWAB3jTXDDgy3PuF0deAPbEynGiOGl9CyslTGnIXgxRuF5dm0fPs+3Jvx3PVeQTpMiB7k8oAUY/KvoOluX1eKm9xDi7QeyLudmsh8Wh7AWVeeSqLwKd5XM/rN6+bbFXd465IuOwsr5Lh1UAnl5JZE0M+/qX0TecbvG03ZA65jK7zKZiNkfUF3KxetjMs/FSavddiUPK9HBFhL2TTz7Txih00/meNMWuv0a38I5pD6NR195NsZl9vjvN/2CVX2apvZ9p+Yv3Hul/p1CX++9LoUYu/3txk69/8KcTav9IUXlulJGbyXKHiK5s3VVp63CFYXCQni703e6qTWbgykdl3x3mJ8ehm38LbA8jm0vvw7bXHEojm0y6yTvH+M1nLFudE07R3Cd2I9W8tDmHDP+GRJD8mJcfKO8FbUChqMGM1psh7Url0fjAoWNSZ38TCIpL+Q68uJMVobKUU+1foInddZYqwjsKlU5XTBkSTJqVQq6Xi6+UfzImPWrZbXqmwkVLNqA5UlH/hLuEr0jdmtZxr2o+c+hAqVDIwIFSjPvrslbJvAfpuNlRhy0B+T/zavHF924G/q5tOe5Y8df5ChUvrviPY4Cw9DM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(7416014)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009220027099003)(261009223027099003)(261021123027099003)(261009221727099003)(261009221227099003)(261021121427099003)(11063799006)(261022105027099003)(261009223327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HCOqHxmZP2pyGmoy67ArUjvIhfpA6jczDVb18Nae0VZ9Vjp9sm5f26nhCCso?=
 =?us-ascii?Q?gf5QInqVKGFu6vCsq6dfiU9seqZrgh5xDf5JR76NTZE1hy+kNnaH69G+QuNA?=
 =?us-ascii?Q?pTaDncG+IcSsFoibECyiJ7p7lbDkm2yPofUo2huLhgx1dx4L/FHxwU8wv0Yc?=
 =?us-ascii?Q?oVJiHztI+LRUN76Mky1fZkEHywGePPrmd3ukFWn2R7QlBloVfazGVYkSMRWO?=
 =?us-ascii?Q?5SVacm4LbBrM7EUYlpbdYLaBIGHwt9vB81RX/qpOd37dsxyfuz7ZMLuykbIA?=
 =?us-ascii?Q?3+0QKAxgS5GcEBkM7/QT48rO/GhldSI9hh65SRlnS3zhYUr6xArdrVJwWF7k?=
 =?us-ascii?Q?8GJQzZf89rOnjVfrmUxieVEV9PluX50pEbh916Yq3EBJBUFEraweN99h1juz?=
 =?us-ascii?Q?nMzFIxOGWMgxX/mORsUeoBWYFX3l3SJaYYuFVkPSqwnWwLYQDmjZNezZ9i+A?=
 =?us-ascii?Q?HSac5bTw9WspImzqcqvFaS31trzcGZ/xWhZxCkF6Ieyw47xP4L3GtB1Sradn?=
 =?us-ascii?Q?I5oxsHVRGYH55kQPVdbhw5pcrk8Rxa9IOnys6c1SkVXRBgSwcy2aOsHBNPwx?=
 =?us-ascii?Q?OINTvYqoP0tVCNMa27f734KzChlPBssJ65aGJcueEzHK3OCj6JxD3ZfjWIPQ?=
 =?us-ascii?Q?FNgV530XJQ7TZq+59bixLYv5L9i1KIWOQnh+4woxjzrcR68O5Z1FdL5Q/4pq?=
 =?us-ascii?Q?zEa0Yg4Wgq4OWRhPL9leT6/aWrbAkTB/d0a3ac6xZ9qH2cn13kyLloFahKAP?=
 =?us-ascii?Q?88sLddLKTboe2nkphHM3gbIf9o/FwXMGRT9p9p388kaH8EMyJs1HkcaT/Uqj?=
 =?us-ascii?Q?6JSD4Bdj4uSBHDbUYxc7+AQw8kQ2Q9pvkPawvHEd1mdOBQ/plqNt8dM3F9U2?=
 =?us-ascii?Q?l03PO9LaZ2x2pzt0n7KtE0Oc4caD9wIOuxTqQMhVQxXAnvS2vWjp2PN0bMnK?=
 =?us-ascii?Q?vnPAcLn3QDLdt4urDkee1DU1LSmg/P6sLXzet8aQ/G+0WUCHn2CyYAomub4h?=
 =?us-ascii?Q?lOhdvpkDW4uBy5aRmOsq78pT7I3/99Zu2ZUbW03xU1vBcoZkFN9Y7tahck1o?=
 =?us-ascii?Q?agmcufRzaDpzIR4uxAg9zXsi8XGbHv3MbeuCjo3+xTl/Qk0GbURcNjzNxqK3?=
 =?us-ascii?Q?E8RPL3DQl/9R/OQqcj3A9a0KxBUpkbpqbrKaKR56UIm/EAOqZq0ZkIwBcYOn?=
 =?us-ascii?Q?YTRm4z2X+o1j9IpN7wiJ4VRtSZ4q+ZN3wUCrRy0WpdR8mDMMyUeUm/Bpij0q?=
 =?us-ascii?Q?LHeJgckLkV+islVTHUtNBQsBcdmQ41R1wZ3oX1Xbnn4D1h+CVTY1baevUX8A?=
 =?us-ascii?Q?5hu9RUGAtoweG45S6oDpPTARjTTgzJCS3KjO9C+uhDUqQJHPkEbQv0NDSbRC?=
 =?us-ascii?Q?jHDaq+BamE/PNh0IRI3gpsYP7vtguGyvvxCl1CCfYeOb/VOB5oF02ET3NHRO?=
 =?us-ascii?Q?ZZGf4I3AUgje30SHSTfxTZLy29jsdF2Z6CFRJFoCXMroFXxukSPGKaiUYh2t?=
 =?us-ascii?Q?K8UVl6AL/v/w0FBK4QFdkJdAXBLrwNKf3DLseT65NoQCOBWrC+drKm7ivTRa?=
 =?us-ascii?Q?D7Esky9RlAnZvJusCZAmm1H0e4uvL70+2kMgCzhVJLCRf0zYQDXvHj8Wn5T7?=
 =?us-ascii?Q?IHuQfy4BVyjHuS/ttp59oCS6QDucCeG56zgB1KIbKoHdqj18a/bCUcDQW0gC?=
 =?us-ascii?Q?G57ugMD/nykan/ckjOniNYJZGgTyDAr/Lc8iJTIHl+WdvQh6DjOeTnAHLBzY?=
 =?us-ascii?Q?YtEUo5jI9A78cUTB+5p5uE8dOWov9Wjd35jwMnVccGpNGDkHGLk8?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 94a9dea4-2ffe-4085-b3ab-08df5d281a70
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:58:13.4650
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5GlK9Xzq869CmjXnegdQNg/p/3AafBJrLDgArOLIQTvcS8pI8KiObkva/eQY6gWx6renB18deLwsphK+Fdz0/Q4721PtlHMJn2otPeBr2vcBnteZZkoIJtF46PIt8tyU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB9045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_085820_451029_2443F7A5 
X-CRM114-Status: GOOD (  22.26  )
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

On Fri, Dec 18, 2026 at 01:47:44PM +0800, Jimmy Chen wrote:
> dw_i3c_master_irq_handler() calls dw_i3c_master_end_xfer_locked() for
> every interrupt that is enabled in INTR_STATUS_EN. Before IBI support
> was added only RESP_READY and TRANSFER_ERR were enabled, so every call
> was backed by a response. Since then INTR_IBI_THLD_STAT is enabled as
> well, and an IBI that arrives while a transfer is in flight also reaches
> dw_i3c_master_end_xfer_locked(), with no response queued yet.
>
> dw_i3c_master_end_xfer_locked() does not check that a response is
> present. It completes the current transfer with success and starts the
> next queued one. The response of the first transfer then arrives while
> the second one is current (every transfer uses a single command, so both
> use TID 0) and is consumed as the second transfer's response. The second
> transfer completes with no data, and its real response and RX data are
> left in the FIFOs with no current transfer, which keeps RESP_READY
> asserted.
>
> This was observed on a downstream 6.6 based kernel as a write
> immediately followed by an IBI and a 65 byte read: the read returned
> zero bytes, and the controller then raised RESP_READY at a rate of
> roughly 230k interrupts per second until the CPU reported a soft lockup.
>
> Only call dw_i3c_master_end_xfer_locked() for the interrupts that report
> a transfer result, RESP_READY and TRANSFER_ERR. IBI handling is
> unchanged.
>
> Fixes: e389b1d72a62 ("i3c: dw: Add support for in-band interrupts")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jimmy Chen <chunchichen@linux.microsoft.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i3c/master/dw-i3c-master.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
> index 34aa8f8e1..566090ac6 100644
> --- a/drivers/i3c/master/dw-i3c-master.c
> +++ b/drivers/i3c/master/dw-i3c-master.c
> @@ -1527,7 +1527,9 @@ static irqreturn_t dw_i3c_master_irq_handler(int irq, void *dev_id)
>  	}
>
>  	spin_lock(&master->xferqueue.lock);
> -	dw_i3c_master_end_xfer_locked(master, status);
> +	/* An IBI interrupt alone is not a command completion. */
> +	if (status & INTR_MASTER_MASK)
> +		dw_i3c_master_end_xfer_locked(master, status);
>  	if (status & INTR_TRANSFER_ERR_STAT)
>  		writel(INTR_TRANSFER_ERR_STAT, master->regs + INTR_STATUS);
>  	spin_unlock(&master->xferqueue.lock);
> --
> 2.34.1
>

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

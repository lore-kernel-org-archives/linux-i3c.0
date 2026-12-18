Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3227606A32E
	for <linux-i3c@archiver.kernel.org>; Fri, 18 Dec 2026 16:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P+/1/O03;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oB6LSWB0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+3KiJDYHdIRTQJlRm2uGMg+hCFCkdXJAxOO8OR/+nIE=; b=P+/1/O03+BMNqwl0I9nysKf+m1
	JIzOWm9gsZOeN9LyusqBSCQMq0YlOc6FRv4yvYQPpqdKC2O8LgfLN0wCOU2RMVKcJpNyTzVxeT2ag
	04dVq2mavFdsbfYz7cV21L+Dthpbjt2G5YHB69xymam/6FQ6gOac/bmjgIyLJ9avk/8TjLJLWoXc2
	gR9MNqtoh2046hfysi+7NYcUtEHGnOV7nb+w2AuVNhSJpPdC9p4MAXVk0ICMMQqCtuyhYmgfQbd2C
	CEOxpsp8YLWvK3mCajHT7ZoCtepo7DRPktpZMrMg1gNNneQhItBsDrUGO0dHD28dV6K0HDKVQXmBn
	PX9MQyyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebBo-00000003Drh-2gjP;
	Fri, 18 Dec 2026 16:52:16 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebBk-00000003Dql-0Z5S
	for linux-i3c@lists.infradead.org;
	Fri, 18 Dec 2026 16:52:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yl6NW7/A6AxI3yKN1aNjqaGiZ1HNFQfJwBXxaNn30IolIrVXdhQceHPKR4LTJGKK5P1kQ0w/rzlMU31lyj3HD3C91YM+4F5BJxALQbs2iC5kgYjdh6zWc88nDWvWS73u7RKB6bXDezXeuE9eFOMvSTXzytWI0c20cDf08IWKql0ABotrI3JIPSsz2Rbt2rfUDKwuXhbJQ15NvjKDRlAJD2cesynfUr5YedLrgxWWtemzfWDJY0D14L5Nrqec3ZlYGsG1iK5/WtzNMLnY+LuaqkfG3JAKljj28Dm/Il6W2f07XfKGuSiv8aFlBGOI94k5CFAqslfU+Ws71Ev2gPoWnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8zKjCDYm67sJnpalqqiSPlGP795xIYdIfwG2rJP0xAQ=;
 b=e/219pODEsR175OFLEMnqomTgfp5KLmBf2hPJeso1+L4Fa0+p3ownb6lhleV3ZTpbq9PqJWegyIrtfcTxB4DrKRnfU6xc4+WHqrOJF5I+BaCKQ7L/4aw2+aam2dLBPN4OG+xHysrSvEG/tP3XzGZ0D8BhV3bRIBDNcU70jaeVSPnU14ntP7sdgg5gKTZdj3wGAi6AFZLZLm2Xi2QmdTimLiUre/FLRKBxDFBrDNoY1jJnp4XKHZpIPW/QKK6c7uV06OchNYeb+0eqJWN4IHMtaWQpARiv0gS55ZWltagfE/VUzg+tsgIaC3OGfEWq3zSd4APvoZtk4habd1E3Y5BBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8zKjCDYm67sJnpalqqiSPlGP795xIYdIfwG2rJP0xAQ=;
 b=oB6LSWB0i9JWLccO/i0+hKY+BPqRBd2tyflm/eGEWET9dnAStjmHitTBlU+5a8k1TUbt22x27FFJAtKnWtG1zWtNuqaTaGcwBGm2liaqhg6I9GabUo8jERt0UC4oi3n5C4k4Q0JDwrAQTVXH9+v4d24An3TGXUwi1RrfADD38xmzwxTG/6v6ihEv+tU/G4iN7jE7H+72+w3XXM9JkHOg2KHQhebZoNJB/K2ET3lcdIBfMVx6cwPLjMLcbuXXd6eJ0TZJgzphO3Qkqed2fF6VVeF7zf+llLGZyJN5mtJ9VhoCar/4/p4qzFp/Yswv+QfrPGH1+GBmqIPsblOrO0NWew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU0PR04MB9393.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 16:52:07 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 16:52:07 +0000
Date: Fri, 18 Dec 2026 11:52:02 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Lakshay Piplani <lakshay.piplani@nxp.com>,
	linux-i3c@lists.infradead.org, mfd@lists.linux.dev,
	Frank.Li@kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>, lee@kernel.org
Subject: Re: [PATCH v24 11/11] i3c: hub: p3h2x4x: Add SMBus slave mode support
Message-ID: <ayVkskqgHugGkQF2@lizhi-Precision-Tower-5810>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-12-lakshay.piplani@nxp.com>
 <sashiko-outbox-276894@kernel.org>
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-276894@kernel.org>
X-ClientProxiedBy: CPBP307CA0019.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::7)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU0PR04MB9393:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4e673fc9-58ef-4c4a-a65d-f3175767e98e
request-id: 33ce59b9-1533-4886-d196-08df5d27403c
X-MS-Office365-Filtering-Correlation-Id: 33ce59b9-1533-4886-d196-08df5d27403c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|19092799006|376014|18002099003|22082099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261022075727099003|261026121527099003|261022113327099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261009223027099003|6133799003|56012099006|4143699003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 233I1XC6Zcjh+rPHx1TlYHgLlFow4YYgWSTJ/UD4Cb3Zr4d0IkcW6lP0qyUBPfzywJle9QtAv1BqNFMrh4DJRcld1r4WTC5xRYHFzNIG7Mv9HIewVTlMWaqmEczzqvRGV/iRPb+aKu8OcpSt+cnW3SgFOKlUaFDo8AVpcOksANmnIPBCN+8zirg/ZJMsD/Al4eL0OG3MwexfBFzYkCan4xjX5QyOQIuMJGI6f04aOqsEVdEB7COesEZ48EFCC0ij9OtSD7JjsMbP1JYu2OPEh8q33ggILXEVtSpOYdD9hr93hhcXC6RtpxmfqDROZ1ZcI5IRdmMoBXiCZAE92Qg3Ks958FD5MtcIC5A5N4qquv5rQFxoHB83+hxYxiPtYt76EtcNTlyDr6CFGM6Wsx/3lnoE9fm4cMvFunr7KT7F4sy/Y3lwPXy0fH7GNW8XwvFIlW5afqGxnv9P4hY8TLkEe0XaUYWtr0J3No/Sf3jIqnaonwSTeGJq9yqu+6cXST1RcVqqg84jUaHmrYN5OQjmXScde1koo/TJtlEQ2OAkPkMyZVtqaY25rvTXG4MxHfett0jx6fLyhBSnXGadlJgyFXuEaqEUd76m9tlLL5lykU8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(19092799006)(376014)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261022075727099003)(261026121527099003)(261022113327099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?u6jZGL8fktdI+zTR6hopPsK8vC+Ric3QHSjWb8feeFARgPSATw8G/uYfK6?=
 =?iso-8859-1?Q?pnCWaCuvuZ1WHDoI8nLt1m1QLTPp4uvrlHdXN22+2jIgGvQHq+oXlqv6Jk?=
 =?iso-8859-1?Q?I6aERMm5Asz3347Y5cIC+xXpQ7XeXFDdh2hgU+dUV31XYLGQx+KnC3sJIT?=
 =?iso-8859-1?Q?LcYbvPKGzya4f3+/5DrQwsxFMg80lfPpqcDY0zUpfWTOt+HFsnRZ2L+OO3?=
 =?iso-8859-1?Q?3cotnvjxnVzkgrVSw7uq9I4CZfetW/9eRU11iXFqcleHReFJ/D17cPLf8q?=
 =?iso-8859-1?Q?q6WqURVApuGvSIc5gtsrRm+Zgqhf3+8Skugnbcip4lio4xxMajczyK7JtD?=
 =?iso-8859-1?Q?33IT1xkvR8Uw10FTarihsDxTQnwB6zXtROrUNHHBDffE6hrOsG052x3uQ0?=
 =?iso-8859-1?Q?iR57VZ9HTwhNp8nyij0Oxq3CRF/i8VAklLMQjTXpSf3Sf51BImRJrN63Rh?=
 =?iso-8859-1?Q?MHZDu5tvQc6tbGOqTmjZTB6C2ypcxEllXZH9oSe61D4xL/w0z38ljsh0Q6?=
 =?iso-8859-1?Q?dPgZRW+mvi5EJIEFlqlUtEG56ZASyYZYhaV0bc1YhKiNp5QR1cxSDWGZUb?=
 =?iso-8859-1?Q?ByTW2MfSS5mXNoZ+7TDC8hjgVxqDliLzJ/7T9FBBbBB12XueAHIyycE5a5?=
 =?iso-8859-1?Q?4GKVTuILAFy60LOT3+Nke9tDHcNttXfbGdfv05e9vXJI8EJROj9zZ4f6t7?=
 =?iso-8859-1?Q?uAgnMzu3ObzwXGTl9Lhaxqgjim9MSDQ6m+mPl9uoHn0FO4T5gsIDEPoSLh?=
 =?iso-8859-1?Q?svjEKYQW48uHHOqURPyLyRNxqSvqHeeuIdMIX13+ZpQyVXjvc7Ykr7V0/r?=
 =?iso-8859-1?Q?lTdGUQAvzuISCxhksGop+J0XQ+HcR7w3wDuAqhqK8WZqLXyppWP0cZeNsv?=
 =?iso-8859-1?Q?t/s/BYPIoFuYgAugUyQy4BNiWBlt6Guauam4tsgPY4EJVbI0olx3tJ0Zk3?=
 =?iso-8859-1?Q?kAMrJQmZPa+u93cxOq+Wo0NYGWT/AitzV2nDEWlBBPglCGV6ItCy+ABlYw?=
 =?iso-8859-1?Q?sMSJ7f6iWAzo81HCDQj/tHRYLzSPq2B8LCfzSph1jz3myqTk9IkZSlaqmR?=
 =?iso-8859-1?Q?WlQ33DLCKo3i0luYhwksA6ircpBN9lxto901bMikzFEprjVHyKXk3q1FNx?=
 =?iso-8859-1?Q?kjqNFS4Nd48NxD5m3mbWHqsYWLEK3AIRfrOW38c46PmfMRMF4SeMIqpHtC?=
 =?iso-8859-1?Q?zCkN2By7HjTdJ87+HjnaZMEnedYTkLQG4zXYciW+j2mG9qrAU7dAxvlYCc?=
 =?iso-8859-1?Q?ScSXW1Y0yISXFK+UbO8oZYwynBm7GWF2qkMlPPmMsewTeJVkFxBqqz1KW/?=
 =?iso-8859-1?Q?hGCxrdo0kDd+C8FuciLc0ogns33wEymwWPDnZFAs9g8ymz3BDNL88hesM0?=
 =?iso-8859-1?Q?Zi/I1Zcxmx0QRV7CP1x6RiFbKciLpvaAQ/otOFL47P0ZfR3/HmAkd9BVVG?=
 =?iso-8859-1?Q?FgtSeEIBxECVoxlaeb0xiH0Y8YEmyTPMN/MYuxL7gaDf8QYMJKXb2P2qmv?=
 =?iso-8859-1?Q?ag+9L1x6es4oP+d9rZZxnPdNRDti4bWlJy65caM0xGn2a1XqaUcjWIFns0?=
 =?iso-8859-1?Q?OSildlfDaPlReHho/8haRHEvZl5Xgd16duUK5Ee3IFhW1HwGRyflHsN88c?=
 =?iso-8859-1?Q?ps/uLOMPYIMkxV89YHIWNTUwQhN+feTaJ/y32MHn7YhSubuTBhUm6DgEa0?=
 =?iso-8859-1?Q?mSKxnox23jmY74fL8a4XrSnt1f1NkNNlAcxnm0KUz5zuWrgQq7ljPFst4v?=
 =?iso-8859-1?Q?HKnKL5M4H0gxxAvZStSVjG/Qd7S64z2MOyJAlyVw9NLdtvdvkzgF3cX1vR?=
 =?iso-8859-1?Q?f8b9kH2ka5SHhGknOtb8iAJCTWIYWDJkBi2cRiZinLeEEprCS7f4?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 33ce59b9-1533-4886-d196-08df5d27403c
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:52:07.3587
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aYmzoYP0BjGJ37H9fo8DGbu2avKk2zw4jsMmr1TqTCDKwFz3Kl6/fg60m+4pLZuXQkLzPJIGWWqBJHdRBoay7eFMOqS/7KOTqbuTxsqteNWXS8sKjcSQU0QeKjAXY2Qy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB9393
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_085214_266022_FE20D34D 
X-CRM114-Status: GOOD (  28.74  )
X-Spam-Score: -0.8 (/)
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:17:32AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 12 potential
> issues to consider:
> - [High] i3c: hub: deadlock on parent i3c_bus.lock in
>   p3h2x4x_ibi_handler()
> - [Medium] i3c: hub: IBI enabled before SMBus IBI mask and target
>   flow-control setup
> - [Medium] i3c: hub: probe unconditionally enables IBI, blocking parent
>   runtime PM
> - [Medium] i3c: hub: p3h2x4x: hub-wide etx_mutex stalls IBI RX behind
>   SMBus polling
> - [Medium] i3c: hub: p3h2x4x: fixed RCV_BUF_0 before RCV_BUF_1 order
>   reorders packets
> - [Medium] i3c: hub: p3h2x4x: unserviced RX buffers can wedge downstream
>   SDA low
> - [Low] i3c: hub: p3h2x4x: use of deprecated .reg_slave/.unreg_slave
>   callbacks
> - [Low] i3c: hub: p3h2x4x: %u format used for int i in
>   p3h2x4x_ibi_handler()
> - [Low] i3c: hub: p3h2x4x: shared is_registered bypasses SMBus guard in
>   IBI handler
> - [Low] i3c: hub: p3h2x4x: un-ratelimited dev_err() in SMBus IBI RX path
> - [Low] i3c: hub: p3h2x4x_read_smbus_agent_rx_buf() ignores address R/W
>   bit
> - [Low] i3c: hub: p3h2x4x: p3h2x4x_read_smbus_agent_rx_buf() ignores
>   slave errors
> --
>
> commit 1981372adc83ae0c731ad25443adf4bf9df6dd29
> Author: Lakshay Piplani <lakshay.piplani@nxp.com>
>
> i3c: hub: p3h2x4x: Add SMBus slave mode support
>
> This commit adds SMBus slave mode support for the P3H2x4x hub SMBus
> target ports behind CONFIG_I2C_SLAVE.  It requests an upstream I3C IBI
> to drain the target receive buffers and forwards received payloads to
> registered I2C slave clients via i2c_slave_event().
>
> > diff --git a/drivers/i3c/hub/p3h2840_i3c_hub_i3c.c b/drivers/i3c/hub/p3=
h2840_i3c_hub_i3c.c
> > index 3648bd74c4d82..d9134281222e2 100644
> > --- a/drivers/i3c/hub/p3h2840_i3c_hub_i3c.c
> > +++ b/drivers/i3c/hub/p3h2840_i3c_hub_i3c.c
>
> [ ... ]
>
> > @@ -79,6 +87,16 @@ static void p3h2x4x_disconnect_i3c_ports(void *data)
> >  	i3c_hub_release_parent_addrslots(hub->hub, ret =3D=3D 0);
> >  }
> >
> > +#if IS_ENABLED(CONFIG_I2C_SLAVE)
> > +static void p3h2x4x_free_ibi(void *data)
> > +{
> > +	struct i3c_device *i3cdev =3D data;
> > +
> > +	i3c_device_disable_ibi(i3cdev);
> > +	i3c_device_free_ibi(i3cdev);
> > +}
> > +#endif
>
> [Severity: High]
> Can synchronous regmap I/O inside p3h2x4x_ibi_handler() deadlock on the
> parent i3c_bus.lock?
>
> For an I3C-attached hub, regmap reads and writes go through
> i3c_device_do_xfers(), which acquires down_read(&parent->bus.lock).
> p3h2x4x_ibi_handler() runs on dev->ibi->wq, which the I3C core flushes
> and destroys while holding parent->bus.lock:
>
> CPU0                              dev->ibi->wq
> ----                              ----
> __i3c_master_add_i3c_dev_locked()
>   down_write(&parent->bus.lock)
>                                   p3h2x4x_ibi_handler()
>                                     regmap_read() -> i3c_device_do_xfers()
>                                       down_read(&parent->bus.lock)
>   i3c_dev_free_ibi_locked()
>     destroy_workqueue(ibi->wq)    <-- deadlock
>
>  *** DEADLOCK ***
>
> The same lock inversion can wedge driver unbind in p3h2x4x_free_ibi(),
> where i3c_device_disable_ibi() and i3c_device_free_ibi() wait on
> dev->ibi->wq under down_read(&parent->bus.lock) while a concurrent
> maintenance writer queues on down_write(&parent->bus.lock).  Deferring
> the regmap I/O to a driver-owned workqueue cancelled before
> p3h2x4x_free_ibi() would avoid taking parent->bus.lock from dev->ibi->wq.
>


Please check this deadlock problem

Frank

> [ ... ]
>
> > @@ -208,5 +226,38 @@ int p3h2x4x_tp_i3c_algo(struct p3h2x4x_i3c_hub_dev=
 *p3h2x4x_hub)
> >  		p3h2x4x_hub->tp_bus[tp].is_registered =3D true;
> >  	}
> >
> > +#if IS_ENABLED(CONFIG_I2C_SLAVE)
> > +	p3h2x4x_hub->slave_rx_buffer =3D devm_kzalloc(p3h2x4x_hub->dev,
> > +						    P3H2X4X_SMBUS_TARGET_PAYLOAD_SIZE,
> > +						    GFP_KERNEL);
> > +	if (!p3h2x4x_hub->slave_rx_buffer)
> > +		return -ENOMEM;
> > +
> > +	ret =3D i3c_device_request_ibi(p3h2x4x_hub->i3cdev, &p3h2x4x_ibireq);
>
> [Severity: Medium]
> Should IBI setup be skipped when no SMBus ports are configured and
> enabled on demand when a slave is registered?
>
> Unconditionally calling i3c_device_enable_ibi() at probe holds a runtime
> PM reference via i3c_bus_rpm_get() for the entire driver lifetime on
> masters with rpm_allowed set and rpm_ibi_allowed clear (such as
> amd-pt-i3c-hci), permanently blocking runtime suspend.  It also allocates
> a dedicated WQ_MEM_RECLAIM | WQ_HIGHPRI workqueue, six IBI slots, and
> slave_rx_buffer even on pure-I3C or SMBus master-only setups.
>
> > +	if (ret) {
> > +		dev_warn(p3h2x4x_hub->dev,
> > +			 "IBI not available, SMBus slave mode disabled\n");
> > +		p3h2x4x_hub->ibi_ready =3D false;
> > +	} else {
> > +		ret =3D i3c_device_enable_ibi(p3h2x4x_hub->i3cdev);
>
> [Severity: Medium]
> Is IBI enabled here before SMBus agent IBI masking and target
> flow-control setup have run?
>
> p3h2x4x_i3c_hub_probe() calls p3h2x4x_tp_i3c_algo() before
> p3h2x4x_tp_smbus_algo(), so upstream IBIs can fire before
> P3H2X4X_TP_SMBUS_AGNT_IBI_CONFIG is cleared if any port bits were left
> set from reset defaults or a previous unbind.  In addition,
> p3h2x4x_tp_smbus_algo() calls i2c_add_adapter() before updating
> P3H2X4X_ONCHIP_TD_AND_SMBUS_AGNT_CONF, allowing DT slave clients to
> register and receive traffic before buffer-full SDA-low flow control is
> enabled and loopback is cleared.
>
> Clearing P3H2X4X_TP_SMBUS_AGNT_IBI_CONFIG before enabling IBI and
> programming P3H2X4X_ONCHIP_TD_AND_SMBUS_AGNT_CONF before registering the
> SMBus adapters would close both windows.
>
> > diff --git a/drivers/i3c/hub/p3h2840_i3c_hub_smbus.c b/drivers/i3c/hub/=
p3h2840_i3c_hub_smbus.c
> > index 611290f02f437..6877a7e28a24c 100644
> > --- a/drivers/i3c/hub/p3h2840_i3c_hub_smbus.c
> > +++ b/drivers/i3c/hub/p3h2840_i3c_hub_smbus.c
>
> [ ... ]
>
> > +	/* notify slave driver about received data */
> > +	if ((client->addr & 0x7f) =3D=3D (slave_address >> 1)) {
> > +		addr =3D slave_address >> 1;
>
> [Severity: Low]
> Should this check verify that the R/W bit in slave_address is clear
> before delivering I2C_SLAVE_WRITE_REQUESTED?
>
> Shifting slave_address right by 1 discards bit 0.  If the hardware ever
> latches a read-addressed frame into P3H2X4X_TARGET_BUFF_ADDRESS, the
> driver would dispatch a spurious write event to the slave backend,
> violating Documentation/i2c/slave-interface.rst; checking
> !(slave_address & BIT(0)) prevents that.
>
> > +		i2c_slave_event(client,
> > +				I2C_SLAVE_WRITE_REQUESTED, &addr);
> > +		for (i =3D 0; i < packet_len; i++) {
> > +			temp =3D slave_rx_buffer[i];
> > +			i2c_slave_event(client,
> > +					I2C_SLAVE_WRITE_RECEIVED, &temp);
> > +		}
> > +		i2c_slave_event(client, I2C_SLAVE_STOP, &temp);
> > +	}
>
> [Severity: Low]
> Should non-zero returns from i2c_slave_event() skip the remaining
> I2C_SLAVE_WRITE_RECEIVED events and jump to I2C_SLAVE_STOP?
>
> Per Documentation/i2c/slave-interface.rst, further data bytes must not be
> delivered after I2C_SLAVE_WRITE_REQUESTED or I2C_SLAVE_WRITE_RECEIVED
> returns an errno.  For example, ssif_bmc_cb() returns -EBUSY on
> I2C_SLAVE_WRITE_REQUESTED while busy, and continuing to push write and
> stop events overwrites its unread request buffer.
>
> [ ... ]
>
> > +	payload_byte_two =3D data[1];
> > +	guard(mutex)(&p3h2x4x_i3c_hub->etx_mutex);
>
> [Severity: Medium]
> Can taking the hub-wide etx_mutex here stall SMBus slave reception behind
> unrelated master transfers?
>
> p3h2x4x_tp_i2c_xfer() holds etx_mutex across multi-message transfers and
> up to 50 ms of status polling in p3h2x4x_read_smbus_transaction_status().
> Because p3h2x4x_ibi_handler() runs on a single ordered workqueue with six
> IBI slots, blocking on etx_mutex delays draining the two-entry target RX
> buffers on all ports, risking downstream timeouts or buffer overflows.
> p3h2x4x_read_smbus_agent_rx_buf() also invokes i2c_slave_event() while
> still holding etx_mutex and before releasing the hardware buffer via
> flag_clear.
>
> > +
> > +	for (i =3D 0; i < p3h2x4x->num_target_ports; ++i) {
> > +		if (!((payload_byte_two >> i) & 0x01))
> > +			continue;
> > +
> > +		if (!p3h2x4x_i3c_hub->tp_bus[i].is_registered) {
>
> [Severity: Low]
> Does checking tp_bus[i].is_registered let I3C-mode ports bypass this
> unregistered-SMBus-port guard?
>
> p3h2x4x_tp_i3c_algo() sets is_registered =3D true for I3C ports as well, =
so
> a stale or spurious IBI bit for an I3C port would fall through to paged
> SMBus register reads instead of taking this path.  Checking
> tp_bus[i].tp_smbus_adapter (or mode =3D=3D P3H2X4X_TP_MODE_SMBUS) would m=
atch
> only SMBus ports.
>
> > +			dev_dbg(&i3cdev->dev, "IBI for unregistered SMBus port %u\n", i);
>
> [Severity: Low]
> This isn't a runtime bug, but i is declared as int while the format
> specifier is %u (unlike %d used later in the same loop), which triggers
> -Wformat-signedness warnings.
>
> [ ... ]
>
> > +		/* Service the receive flags independently of the overflow flag. */
> > +		if (target_port_status & P3H2X4X_TARGET_BUF_0_RECEIVE)
> > +			p3h2x4x_read_smbus_agent_rx_buf(i3cdev, RCV_BUF_0, i);
> > +
> > +		if (target_port_status & P3H2X4X_TARGET_BUF_1_RECEIVE)
> > +			p3h2x4x_read_smbus_agent_rx_buf(i3cdev, RCV_BUF_1, i);
>
> [Severity: Medium]
> Can always servicing RCV_BUF_0 before RCV_BUF_1 deliver SMBus slave
> packets out of order?
>
> If Packet 1 fills BUF_0 and Packet 2 arrives in BUF_1 while IBI 1 is
> reading BUF_0, IBI 1 clears BUF_0_RECEIVE and exits without seeing BUF_1.
> If Packet 3 then fills the newly freed BUF_0 before IBI 2 reads
> target_port_status, IBI 2 sees both receive flags set and delivers
> Packet 3 ahead of Packet 2, breaking sequenced protocols like
> multi-packet MCTP over SMBus.
>
> > +
> > +		if (target_port_status & P3H2X4X_TARGET_BUF_OVRFL) {
> > +			/*
> > +			 * The helpers handle receive-flag acknowledgment. Clear only
> > +			 * overflow here, as a released buffer may already have refilled.
> > +			 */
> > +			regmap_write(p3h2x4x_i3c_hub->regmap,
> > +				     P3H2X4X_TP0_SMBUS_AGNT_STS + i,
> > +				     P3H2X4X_TARGET_BUF_OVRFL);
> > +			dev_err(&i3cdev->dev,
> > +				"SMBus receive buffer overflow on port %d\n", i);
> > +		}
>
> [Severity: Low]
> Should this overflow log (and the per-packet dev_err() calls in
> p3h2x4x_read_smbus_agent_rx_buf() and p3h2x4x_ibi_handler()) be
> ratelimited?
>
> Overflow happens when RX traffic already outpaces buffer draining, so
> un-ratelimited dev_err() calls under etx_mutex on the ordered IBI worker
> can flood the console and worsen packet loss.
>
> [ ... ]
>
> > +		ret =3D regmap_clear_bits(hub->regmap,
> > +					P3H2X4X_TP_SMBUS_AGNT_IBI_CONFIG,
> > +					bus->tp_mask);
>
> [Severity: Medium]
> Can masking the port IBI without clearing pending receive flags or
> managing TARGET_AGENT_BUF_FULL_SDA_LOW_EN wedge the downstream SMBus
> segment with SDA held low?
>
> p3h2x4x_tp_smbus_algo() globally enables TARGET_AGENT_BUF_FULL_SDA_LOW_EN
> in P3H2X4X_ONCHIP_TD_AND_SMBUS_AGNT_CONF, and target RX buffers keep
> filling while the port IBI is masked.  If both buffers fill right before
> p3h2x4x_tp_i2c_unreg_slave() masks the IBI, or while no slave is
> registered, nothing clears BUF_RECEIVED_FLAG_MASK and the hub holds SDA
> low indefinitely, blocking both downstream peers and master transfers on
> that port.
>
> [ ... ]
>
> > @@ -249,6 +562,10 @@ static const struct i2c_adapter_quirks p3h2x4x_tp_=
i2c_quirks =3D {
> >   */
> >  static struct i2c_algorithm p3h2x4x_tp_i2c_algorithm =3D {
> >  	.master_xfer    =3D p3h2x4x_tp_i2c_xfer,
> > +#if IS_ENABLED(CONFIG_I2C_SLAVE)
> > +	.reg_slave =3D p3h2x4x_tp_i2c_reg_slave,
> > +	.unreg_slave =3D p3h2x4x_tp_i2c_unreg_slave,
> > +#endif
> >  	.functionality  =3D p3h2x4x_tp_smbus_funcs,
> >  };
>
> [Severity: Low]
> Should these use .reg_target and .unreg_target instead of the deprecated
> .reg_slave and .unreg_slave aliases in struct i2c_algorithm?
>
> --
> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261218065004.39153=
17-1-lakshay.piplani@nxp.com?part=3D11

-- =

linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

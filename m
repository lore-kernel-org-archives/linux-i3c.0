Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73E6606A68A
	for <linux-i3c@archiver.kernel.org>; Wed,  9 Dec 2026 17:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=neHRCmpo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jJk7XbRW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ELP/0j5tgRrLd5+yl+owKtY823zoHT+10Q0tvlbIbXQ=; b=neHRCmpoZQ5n0QQsMjHBZufs3Q
	exlpFztgUuG5r513xYyw7vU0SPqBBLLyh3cTN6koI7oLuVGOIUlGVq1LIXPau3uBeogwQ0h1GPXQ1
	sh3XgJ+u6bXVZJrwRoZWVM4JEtxAzLOJo2S2KIpCwu/kojtUxqnavbnJzwOS/qiivxr/acO3zKt2c
	OWnoGDkdIvTCxCerAKji8CU4CUCk71cqf89gYNk4toXb68VwsnEM4XU/JPQmkFcHNipbKXYwoXCH3
	z6C8Ifu/D5nRqm7jY2zrFVgQda153CkuKf4PH8oon/UOeswmdzeK+VzIeAcpIYLMKedsoSCpqjhBI
	MQpH25ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLLV-0000000CpI5-0oiF;
	Wed, 09 Dec 2026 17:20:50 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLLS-0000000CpH4-1lVW
	for linux-i3c@lists.infradead.org;
	Wed, 09 Dec 2026 17:20:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C4rxeI7cvaR07Atis1GjHkBKX8X+rvGSM8Q4B40NuACT0Rnhv9L7wEUAP+jT+XdTOND3Kx4JKdVigvf+gTt22nmUVb/mGaeiZskyYoHe/5D3KCrfcvpsBqcfJAYxeQp5YCDnvwbJrq6wqnTjYJ3Tv+ujx3fT/Sjylqi2AxnfShV3vc8J4Qz/I5XP2CiQ2qf85N9qYTFDgInOlmhBRXdOIutljxs+n+cd0xELv5QFAE03gFeGRDuHARgK6IG7ZjvxUSdeEmDQ1kPCJ5YLgvJtWajmzmvv89qNgzLp3tW1LDoUBmhTBK8I9FWgXGZ8quAKb5ldf/PZqVL4vnKlHiAaFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fllTvJdUc5+L8B/Wo+GSGevfcvF53J5KODmK2uuak/c=;
 b=f+eSo5Tksv5TReNrH6RI24Rl8Dqx8HflAOHHZ4nwluCMQ/NcLDCHexQD6dJ6+YoC0rrRizR88qNtCdJp6AVS/GSttywzMTWcqX5rEj+WxBW0baTmaPdKoR7OFtbXNFSti279btaeNNFkFL8BAJ7Bo0OzPwp1OrNe1I5zCtPFtqDFj7k7hOa+GzUFatOXqpnvWBlOZWfHwP8Zhdzpx8Zh7hop/G+KkDsKncSk9p0yIlHUd6bfe8p3puyI4hcyA2u8diyzQsGk2R29JtSBbz1XziRTzdgGkSKuXmjCgGxbr+/ySjVou5RoqDlyRfX2YtkNFTkWtK4ToUGI+FrqVNB4Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fllTvJdUc5+L8B/Wo+GSGevfcvF53J5KODmK2uuak/c=;
 b=jJk7XbRW+qfODegP4w43k2DCC3H6lBbq68ypa+9Hdf4GPJWY1aP6rV2bRLpRP6w26K8FS9x0wV56ajLUGNWfUJsCjwe/sAZDS0FEoJw+MVYMzNbvcuFblC1BTFdh0PaMubUJgOJUTYRFmLs4G9jGh0lBfBajoVF7wu38WKFFfMnNSgFaAY1BZSgNtzj81BOUdpwQhayHlzQAzelp4eKRtlbBOz41LqoFn9AHmvA+dsXxpv0Hk2dptYD1LxG6zyDVh1pvb2yrolzJIsFsSRsuVR7GfEjO9iLvgHNNe/KHw5xM1CSejEHOdI2X2ANV2FXlYqK+t+Hmdt83AqGV1EMxDg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU2PR04MB8982.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 17:20:42 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 17:20:41 +0000
Date: Wed, 9 Dec 2026 12:20:36 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Louis Sautier <louis.sautier@ovhcloud.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org
Subject: Re: [PATCH v2] i3c: dw: limit the DAT depth to DW_I3C_MAX_DEVS
Message-ID: <axmN5KiG-YZsO0Ja@lizhi-Precision-Tower-5810>
References: <20261206-dw-i3c-dat-depth-v2-1-47493a3bcc7d@gmail.com>
Content-Disposition: inline
In-Reply-To: <20261206-dw-i3c-dat-depth-v2-1-47493a3bcc7d@gmail.com>
X-ClientProxiedBy: CPH2EPF00000135.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::616) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU2PR04MB8982:EE_
X-MS-PublicTrafficType: Email
client-request-id: e54124b8-043c-4c24-878d-1542af79ff24
request-id: 8240c191-317e-4eb9-bcbe-08df5618c060
X-MS-Office365-Filtering-Correlation-Id: 8240c191-317e-4eb9-bcbe-08df5618c060
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|1800799024|376014|366016|23010399003|11063799006|261009221727099003|261009223027099003|261009220027099003|261009223327099003|261009221227099003|18002099003|22082099003|261102123227099003|10067099003|56012099006|261022105027099003|261021121427099003|261028144727099003|261021123027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: Kk1Mr0cDULLeXQN/H5fLVnGice/L8+MOe37N6yGXZI+HQGm3n3hCNPjr47vVxswW/Lpq8CxTQ3JLCZVz8q18TrpgJOkWoZPjcoHLa579Cx/pPo5OZbHMd/sSdyXG+PfCmIQWY61VkXklRem84JhXv1KUBqScNJeIwyG4Y35aHJbsyi0gOzqsLeFGZl7iJosYcCLrD1MYej/m01bc2pRHkIo4jG1+ozUBhvbdf5v+M8410+HEl/pvrl7T5k6YqsvAQNiZi5yzqHs95OUA2kEUXqE062bLdqESU1WNZVEwDSFBzxcaOjDpZv0fS87c96mLz16tJ2yDXdkVAIBzLElHWXr5J2rbMFcPd7Ux4zrBWIfBIHH4Xdi/uLVqG5KBFFw1KZaUAI1ULtsgFJ+9PsW3wNoSSUJ7BZCHd/fm4e/WfxjVhrPnbqybtjQ2Fk+WR0avaXqDHR7uAyTdkvJZBvaFUwZqC7BxmanLOXAhHJ0jK5Ql57x/YftOFFfNeFGz/rj75DLAMqJUEbDcC2RkY4sAk2UmosDcFLD5agsow4JUhjEc0RPiYIbsphfo8z25/R0xDnPQJtrLvjf5CzO2YDbS8mVTAzUmDUZ5xNGn3TnpN7F4pU5YrIxsS0bi95vkeRs+
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(376014)(366016)(23010399003)(11063799006)(261009221727099003)(261009223027099003)(261009220027099003)(261009223327099003)(261009221227099003)(18002099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261028144727099003)(261021123027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OYWeRraQOdEhjeT9FvnSum0R8P14ScNipuyQ5N62DTQVUWn0C1gKVsJdvDpz?=
 =?us-ascii?Q?mgjWG2J1/aWi6Vlfyf7Hkkz7WQYEEMjfY/AZcgt6C7+nKc34YsWwUz/mQgTS?=
 =?us-ascii?Q?GWRZ0nFHzeCpFvyN+s3S3xXI4NKPT9IiZTBbqvSyZNQh8hLs0xOLyWGUCYQ1?=
 =?us-ascii?Q?zBK2NW64EykfxZO+rjGO3Q620SCu3kdip5NIJOruKtZN0pefkyjECdTsYd4G?=
 =?us-ascii?Q?8pRsr740uugkBU46ikgiXnFE8uFC5+onDssmAVRJqJFqMADRHs1fagHQvrCx?=
 =?us-ascii?Q?zF6fAsQbMC2/b/OOP8+/X0dt386XDMsDBKFgPgolXi5DSqdonVhdFPvO0qJQ?=
 =?us-ascii?Q?XkWsn8eS3n+S12Q00nDm6oIQJok1t0HA1LTaaJ7B8kvrdN+qQ/WwiHlUxWc4?=
 =?us-ascii?Q?5ahpEmlEiQZJKlrlWY+18Vh7JaicV79TXvQ14ryhWKGw64A/ui1hD2MsPyXZ?=
 =?us-ascii?Q?uKvt3iUeVBh9r9EF55W6q+8vcEJuNpuW46Z76BelHuyW1EsLs3lFSIeI6ou/?=
 =?us-ascii?Q?T0pyhbCDSWmBSeisr2p0UUb9M3ZgMUDJK0QuL+o3qyOQkrYBknCT0hpY28XF?=
 =?us-ascii?Q?pNBnegjvFoQbIuUIi8UE3LWDupUGrihtdFABqpbPgLp4QidJFal9ZoVGa7BE?=
 =?us-ascii?Q?V+v000KwEQj4HFL2JeZNItT4bhB2emJfzI7dwoGB9awOD4iJ0jPdSQxhyiff?=
 =?us-ascii?Q?W44SmhTeCm8i607yXTGFHzm5Z8sJDxCPl4hhbJOHuyoSG3aJEmdBNG4HJjC7?=
 =?us-ascii?Q?Vo9uhOVhNca7XNeBr5YO/+gCZqO1jfpi4t9h431hCxsRD0OwHlVQgtI4CasX?=
 =?us-ascii?Q?g0pW1U2DIflm77PFTMRXPbM6R8MHwS4viK8VydFpvhSoWyvCH8pgbdC879JE?=
 =?us-ascii?Q?ZUtPVXWyuJgkFqW7bAhgJOqqz5xynS/cNdTe0qvaPoLvBgg+4khYlBEwXOq8?=
 =?us-ascii?Q?K2wPZp6bMTjQuGaUPKIQEHcGqh/z5q91t80VEmuj6n4B2uTGRQii1UE5XpP1?=
 =?us-ascii?Q?SyVOP95hyqT3WVi+G6cJdFrcNDJthhKaULyVUs+vgbsIDPT+Xlml/c1EalXb?=
 =?us-ascii?Q?JY2TW1MIs5eh4yyzje057a69WSuoyzN2SUB/zUEe5ijSh+m3ejocPbe85tGa?=
 =?us-ascii?Q?PmLLzt9hQDrbcz67PaP44s+TvXPR780w94S2bk/Jw5M/uoRK1Wu98DmQNPBG?=
 =?us-ascii?Q?fKCt7icadyVoXdXL8dTx6UhzpU2oPcUgfKeR4tdF1bKhg0qjeX8uj2adJq04?=
 =?us-ascii?Q?fgxWnHqcRrwhBB/DujdXGeL5j8tCtuqWhvVqU6N1XTyTE7xgH516qY/l+JWv?=
 =?us-ascii?Q?4oZ8l28L+NZHOnGWznvJIDvLmyNDGW62NetA81XOK1rJXVCQX9qDHglg/zDb?=
 =?us-ascii?Q?x9CSN2vzpiIZ98O9aOTDwBZTEqfX2p+hOWWz0f64x9iCcMCmDIutESfVYnG1?=
 =?us-ascii?Q?VRUyX8Sz3WxHc6ygYityMpmryH6aE60M4T1xw1e6BGO1NzBOTOTcmNUqTlv8?=
 =?us-ascii?Q?3h1U5Ag6Wt8T6wW+BYFeiVKZz0YaBTn2CiqwHD4IjUUtCg0cBQicNLZ27oSq?=
 =?us-ascii?Q?48cWJwQnV3TIsh0OP2X3VxX4oDofTOKTky6zwhPWgCPsmKg9jBuo67UDhn3D?=
 =?us-ascii?Q?DrrnB3+cGjZZRE67HA89oT78TyOUKekVVateWmEUBszSWsw15/NYIqKrO/PK?=
 =?us-ascii?Q?3dm93oWN4qr+xV+NIOwkIztT8LNFuq3ZraGlBdrgsl0fn+ICA0XqzozeyrO7?=
 =?us-ascii?Q?BjwdLwtAuKEJAM+svUmPwMlFyBwzY2PDpaql1WZYlTbtoqmUr8d0?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8240c191-317e-4eb9-bcbe-08df5618c060
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:20:41.8197
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VuzEKmS86Wpipf9pbF3CxRlPuBJwgM5UX3nCUh0mskUvX/ksIMgtw+AjBn3neQMHd9V+AAE9VZJSO4tGNZz8bwZS4l5zauqCLFNuxUUkI9k1zexFR584UKlj85MpXm1N
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8982
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_092046_522909_7FCDE8C3 
X-CRM114-Status: GOOD (  19.51  )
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

On Sun, Dec 06, 2026 at 12:10:13AM +0800, Maoyi Xie wrote:
> dw_i3c_common_probe() takes maxdevs from the upper 16 bits of
> DEVICE_ADDR_TABLE_POINTER, so it can be up to 65535. devs[] has
> DW_I3C_MAX_DEVS (32) entries. The DAA writes devs[pos].addr for each
> free position below maxdevs. dw_i3c_master_restore_addrs() and
> dw_i3c_master_get_addr_pos() read devs[pos] up to maxdevs. With a depth
> above 32, these accesses go past devs[].
>
> A controller whose registers read as all ones reports a depth of
> 65535. GENMASK() in probe then shifts out of bounds, as reported on an
> AMD server.
>
> Read the depth with FIELD_GET() in DEVICE_ADDR_TABLE_DEPTH() and limit
> maxdevs to DW_I3C_MAX_DEVS.
>
> Found with a CodeQL-based static analysis tool and compile-tested only
> with W=1.
>
> Fixes: 1dd728f5d4d4 ("i3c: master: Add driver for Synopsys DesignWare IP")
> Reported-by: Louis Sautier <louis.sautier@ovhcloud.com>
> Link: https://lore.kernel.org/r/55935d9e-a647-4cd0-86a0-915c4aebc302@ovhcloud.com/
> Cc: stable@vger.kernel.org # needs linux/bitfield.h for <= 6.18
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v2: use FIELD_GET() as Frank Li suggested. Microchip DS70005629C
> (24.3.21) shows a 16-bit depth field, so I kept 16 bits and the limit.
> If only bits 20:16 are valid, I will send a v3.
> v1: https://lore.kernel.org/r/20261204082119.2977813-1-maoyixie.tju@gmail.com/
>
> I used an LLM to help write the harness and this patch.
> ---
>  drivers/i3c/master/dw-i3c-master.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
> index 76875301b5ce..9e65268948af 100644
> --- a/drivers/i3c/master/dw-i3c-master.c
> +++ b/drivers/i3c/master/dw-i3c-master.c
> @@ -163,7 +163,7 @@
>  #define PRESENT_STATE			0x54
>  #define CCC_DEVICE_STATUS		0x58
>  #define DEVICE_ADDR_TABLE_POINTER	0x5c
> -#define DEVICE_ADDR_TABLE_DEPTH(x)	(((x) & GENMASK(31, 16)) >> 16)
> +#define DEVICE_ADDR_TABLE_DEPTH(x)	FIELD_GET(GENMASK(31, 16), (x))
>  #define DEVICE_ADDR_TABLE_ADDR(x)	((x) & GENMASK(7, 0))
>
>  #define DEV_CHAR_TABLE_POINTER		0x60
> @@ -1772,7 +1772,7 @@ int dw_i3c_common_probe(struct dw_i3c_master *master,
>
>  	ret = readl(master->regs + DEVICE_ADDR_TABLE_POINTER);
>  	master->datstartaddr = ret;
> -	master->maxdevs = ret >> 16;
> +	master->maxdevs = min(DEVICE_ADDR_TABLE_DEPTH(ret), DW_I3C_MAX_DEVS);
>  	master->free_pos = GENMASK(master->maxdevs - 1, 0);
>
>  	/*
>
> ---
> base-commit: 7e0cef0dcbe0c561f09e8bbb950617ac36fb7dcb
> change-id: 20261205-dw-i3c-dat-depth-7d7133bdbe4c
>
> Best regards,
> --
> Maoyi Xie <maoyixie.tju@gmail.com>
>

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

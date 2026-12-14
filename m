Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC02606A326
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 20:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GdrjzbfU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=phJ2RKfv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/d5AlkYwWawEJg67JFYMtvrT4cGQh/lJKv9mxQ6Pi2U=; b=GdrjzbfUf9XxOzmW+Q85jfUvhs
	Xvu+LfpkITfkm1xP0+Bx8zJB8Ec93lR+ZzPsIJFOEfJ7GCA8qAAz6WbNge9+KA6cPZjxtB4r+w1ll
	2jdKcRxOVWFQTzwYhvLuS/FgZDsupfNblioqSMT4Vp1e8u6KP4HoNPZWG/Dr9vkN1ErYYF/FSV3lG
	P/9Qtpm1TuEEUrGM9XOZPwS6AKs694ctKepqbHXt2OM3Vqjcp6E++srj+BbU5ovpb7X5/P4w67M9/
	ZJC0kHQBOR9t7qs5boc9622Uvw+f1Bbs+tPIfWHVxV2flm49Rg31dHrzO7GZyeE0wMOKq+R3sqdmi
	DA0oO4iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCVD-00000008pLz-0qsL;
	Mon, 14 Dec 2026 20:18:31 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCVA-00000008pLd-1bOH
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 20:18:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sIJHTz23b2KwWikw0MueUUpXixWt/3RSsBlVPRwiTs4hfamsIQftvPgOZZ0hbnHNrepXCuPOSVW8B8kTrFUkciO8f9xyil6xKaJ2+4INkO7rc1OQFz1bfMkoVKr7TyHZlD1PH2S8TiD/8S5DuAcABLBx4mhO8MR/ZsjsejFdWHhkrSLPzY4hHunU7SAhDe8fmac4L+4ZZR2p1QPr26knSyRhQ9Jtt2A0vkSF9wXYdNQRSS0vb1ATclEYHbLoj130MQcGrAa4mBSUDRv6nMt33K/Erb0Hwr7uTJMGj6/NSA9OKg4grN+/OsZGdY2bV2Xb5i5TP443jttfGAI/3z1lFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WmyoL4albTtime/v1RMfgVe6IBlcd6Y6NjMF+o6ATgc=;
 b=Nbh6Vzc5/ELvPJr77Ni0Jn4gpp/L+ngiY6ahsqDW4fghlUc4SrtPnGWTVMt+bia4i/RSqH2ykAnCy+DN2GGJZdMqIhTZBk6LqSx/ImlYSI7lyQfINlavQiM+rb+93Z+XqhkicVcN26Pj/hsiGC2CR7JLuEyprra+Ua0tVmMS0bRrag1fqmZBcDxGt18jis10Wdm2mGYi8fobncUZs8Nb6A+vzr+/sltr3aHstLxcavNemaKUhixShXCkiu0lsKply72ZvJwiD3bENmU0NOKyYVCS8iZuyKWxsEiTIMfblTe3EvlozW0jZ+2i7RjXNWWASD/c7+Jg58Iat1cHtMugPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WmyoL4albTtime/v1RMfgVe6IBlcd6Y6NjMF+o6ATgc=;
 b=phJ2RKfvqjjh497B2O0UmLp6NYWxvU5xUEFqhq3RbFeU6JeEtQ0mmQnhTQQH2IEkHhrmAgdRZy4yKaMQY/zDO6N8ZJy4q12+5g/Qi2Au78md+liy+5q84fUL6mCfTUKTVvYecAreuCRupAKsxb54562sFG/RqeS1PnH/6Gt9/YXo+J0BVsC/eACwDDAS7TmNoFxyWX8GBEbFpRpnVe/PAxVLSLj4fhHfNLe2TcS8VP/2CqXqtUtKq+XhoCX0UhJcnOxZd4B5KePQxxw6CH3eFcFIdJk9EOjvECJz1N6FUuMkw5+ZAvSTfGIGso9yFWKPbhBOU8oPUfMnaVBuxzHAxw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB11568.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 20:18:22 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 20:18:19 +0000
Date: Mon, 14 Dec 2026 15:18:13 -0500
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
Subject: Re: [PATCH net-next v2 3/3] net: mctp: i3c: don't free mi while the
 TX thread is still unlocking it
Message-ID: <ayBPBVh0pdolS72E@lizhi-Precision-Tower-5810>
References: <20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com>
 <20261213-net-mctp-i3c-v2-3-f9e8ad8b04b0@microsoft.com>
Content-Disposition: inline
In-Reply-To: <20261213-net-mctp-i3c-v2-3-f9e8ad8b04b0@microsoft.com>
X-ClientProxiedBy: CPH1EPF0000054D.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::658) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB11568:EE_
X-MS-PublicTrafficType: Email
client-request-id: 74dacd8b-4039-46c8-9f14-212ca4edd140
request-id: 805bf20b-216e-441c-3d7b-08df5a1f6526
X-MS-Office365-Filtering-Correlation-Id: 805bf20b-216e-441c-3d7b-08df5a1f6526
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|19092799006|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261022075727099003|261021123027099003|261022105027099003|261026140227099003|261009223027099003|4143699003|11063799006|261021121427099003;
X-Microsoft-Antispam-Message-Info: 3BLFdd46uR/QM+FNewFVfYx9v0tQokOQfEKG5JK05Aa1WDp+wnvp0I0QbqY5p0WHxC+mmn8p7xUnlH4fniEuHKkM8+QarVGeRxzxJRgyhKwTO9mQF7SYpCCTjBvcbpM3bDgCJjVjE627EHbve/y5r1K0FtSWD7u4dGJ+hkgs9E68sGS6DTcTMWRLCLho5ukUcyfVUNNXxZmmmxCSTuLgJkcWW6S78HwJOyLtEvty4et2eYLelFIq/o9RLkq/b5+WHtqZTthCT/1vtgbAGGjC1r32srp5K0G1bnBkEuAfUHy8Pyny3nqIM/EDSLlObePVsdT+lOZC8eoEvMdYUfCdXTjuBDgcoE3pm6Fmz9cDUkCquzJwzeSZ5Oz57rUvtNuBSvvmq+6PhLGTm3bOV1Ec0H2VoH9EfeLoRfjhMOD6cDLLOAQ7TUqyB7T3pVMvUEdozJvllqicCDWa5Hu+9QneJm6Fk2G4ZBNg5kD3cVFnhgt7aK4Z4KLxsZMT0Wg/MNh3LkjoLNmsEn2pbx9sT2hd+DfQ8fP2gR5+UdeGJl1xSSrgNG9qAcRgK+Ix60Yjk7R3YAOmHTJWvElKcR8FKW7/ZQX8MHrxtsnUaGohmAQDaKQ6+l8IRawlDuWgnD+i1ictsthQ01sVJNF3jkuJ/9S999PTXdpd3jZqxV77L4//yOw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021123027099003)(261022105027099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bKKhuQf76XHUpuxND3mos5aQ5nJ41SDBa7biPf5QOEMqv5zCswgCLvUBN8TY?=
 =?us-ascii?Q?nkF2wQZ7xqy1DwmiuOlUily4UFI5EblsPm5AQtulOvYaJVX9FOLrbs4cVFj/?=
 =?us-ascii?Q?tdv2cHIxIQhIV9vzmP/sXfEawueWSN7fNkKaj2GiKa7IXNefwJfxLtsrHRhz?=
 =?us-ascii?Q?Q/h4HkpM1KnXh9hN349STz0lzUy3A2BdjGnW8tKcF14w8fsriFhz1VROrRhp?=
 =?us-ascii?Q?fMrpvWcJstIjueeXH7p+NvswjG2l8ZK8cPeyP0666yTse22HhHc8g9EoM9lc?=
 =?us-ascii?Q?E1MOjSZPoLCYi/fxsXSF/c3G2XGI8JpjphG+kBm3G5DtDYecQub1k14nQqym?=
 =?us-ascii?Q?76aFgyhknWOTkL/oQUVSCcCXdUTd69yoKNXNLv7Oy5IQ6y6FiznCtJXGTxkn?=
 =?us-ascii?Q?VzdLx8310S2GOoZf1keP9bquPd7NSmoNXLJFWgYHHfsBX6mmA13/hqr3BEIG?=
 =?us-ascii?Q?GIA4tQgPZcW7WhyQ5G47A/RFszoxphK2V/5BM4yuzTwSN6HyRQTvr8+AQeho?=
 =?us-ascii?Q?nWqgOG3r0qLjazWK4RN1qSwPU7Fv74fCd7kMXWAUVkmlg8zi8SscCNz+ZZgZ?=
 =?us-ascii?Q?IASdu70VaeqEwGx0n3L9UzZ+NQw5JZouAVFJvxXL+8oT0I9xbtelORYzniCe?=
 =?us-ascii?Q?dYlC2It3GpQkvowWnq2FkRIY4uXvx0iFk4XjOlhVQIfCm3PrP+4qWFY/U6lV?=
 =?us-ascii?Q?oLOd0mQXrasy2wVGRmrVRXKzM1X2McFUavreBvFIGMTIM9tF4l8QeYdRy4GC?=
 =?us-ascii?Q?h5Tc3U20UMRP83NdMHUL7ZWJpe62/DRhRTlkKhxhlZyNz9sOTnDp6JWt+Q1s?=
 =?us-ascii?Q?znL8/F8ShYLvJhpod+TxCRuRzTO+Ml2Ul/0lXHF6mtnrEHeT8hkhegBH2UtQ?=
 =?us-ascii?Q?tKhP/GwEuU1LIfNkwLgECjBHlas03RARlMb5JOkYm2oAapl24F08QRNkpEgp?=
 =?us-ascii?Q?0Ph4oq+2DHh8/pCIcG2SBFN8NnU+CILKc5ZdH8yXX+2s0dvfO0/g/a1f+VFS?=
 =?us-ascii?Q?9A6moNNtiWeQC0vPWdRSTAK92laayLv+K9OQkVWpOMuxeyjTLHFHhvM2tF6O?=
 =?us-ascii?Q?kH9pBOfiFwOb0Sg/VjyNvXglZRs6L8mWn+KD0gU87KFTrxPPRMXmbzEr2eWu?=
 =?us-ascii?Q?1oxT/vn/5N77H+sXQTUTjm+0oJziExyB19PfIPwmhjfQFFYrUukof6tnrevI?=
 =?us-ascii?Q?0mR+r7ut0GkuuP0z66A6kIMOsef9kEIPhuASeFVHLmpbFbDcKh/I4WQZIvoE?=
 =?us-ascii?Q?tSFcurevwPefNHj6dqcEmB7aiDZBRyLODeNXG0wsEnpgsB0juIGlQgCsB8d4?=
 =?us-ascii?Q?fHxIznKVVIQ55Tqhrd7IUYSX91W46QW+ZJ953Ohpw7rJukNUbC0oNpYqnBcF?=
 =?us-ascii?Q?KJFhZCudN3NJ/wrkuBa8MmzapsctP7+9uhv6JJq+fdCMb5NV+nn3s2vwzlka?=
 =?us-ascii?Q?cg3YwLfULB6TLWk85OjuGs7rMhU/LKN/DIdSdiaA2lFGVNRkdeLB/jjrZo1e?=
 =?us-ascii?Q?LhH7Hyc7aZVl9RbMGUBAhz8Yv9hSS1toeIP3PKP8tNXdXA+4UAB8waV3buAD?=
 =?us-ascii?Q?7toTalvPDyFvO7V7SCKD6xD0HRxON+B4YIZI0wljknrmLTaKJGTsKHlmLlla?=
 =?us-ascii?Q?seX6F13ORytYP9X4pEZyxDaSiAdGChNBwxSLe0ZHgouSoP9mI6+38tLHsRoq?=
 =?us-ascii?Q?wcqtA3+YPwEZZjmiwBcxzU12HzXj2p/J3M0GITKEhbUO7RxcIFQiXXLfQJR2?=
 =?us-ascii?Q?aplUmQLQqrLbpNmoVTPUJNze2dH7JqRRn4QxyuoAaSK7xqLwz4lV?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 805bf20b-216e-441c-3d7b-08df5a1f6526
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:18:19.8269
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oEwCwOVomeh5E1A+gDJkZ+X3k6EKx4pMagiA4F4Dk7s6RCLaifdf+4tfp/pZr0onUCWcDtFdp2WoUYrNbMkETXZ6o6MG08J1kBd7q+Eh4VettpcqoUL1AZHUNbp/ngIL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11568
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_121828_434712_09180D4E 
X-CRM114-Status: GOOD (  32.95  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 01:21:27PM +0100, Felix Marti wrote:
> mctp_i3c_remove_device() waits for the TX thread by taking and
> releasing mi->lock, and then frees mi. That is not enough. In the
> contended, non-handoff case, the unlocking TX thread clears the owner
> and then still uses the mutex: it takes lock->wait_lock to wake the
> waiter. Disabling preemption on the unlocking CPU does not stop a
> remover on another CPU from acquiring the mutex and freeing mi in that
> window. Documentation/locking/mutex-design.rst says that callers of
> mutex_unlock() must keep the mutex alive until mutex_unlock() has
> returned.
>
> Bus removal is not affected, since mctp_i3c_bus_free() stops the TX
> thread before it removes the devices. Driver unbind is affected:
> mctp_i3c_remove() runs while the TX thread is still active, both for
> an unbind of one device and for module unload, which unregisters the
> driver before it removes the buses.
>
> Give mctp_i3c_device a reference count. The bus device list owns one
> reference. mctp_i3c_lookup() takes another under busdevs_lock, and
> mctp_i3c_xmit() drops it after mutex_unlock() has returned.
> mctp_i3c_remove_device() keeps the lock handshake that waits for an
> in-flight transfer, but drops the list reference instead of freeing mi
> directly.
>
> Sashiko pointed this out on v1 of this series. The fix was drafted with
> GitHub Copilot and reviewed by me. I tested it in QEMU (ast2600-evb, not
> physical hardware) with an out-of-tree module that starts an endpoint
> unbind after a TX transfer has reached a mock I3C controller. Across
> five boots, 100 unbinds and 25 bus removals completed with KASAN and
> lockdep enabled and no errors reported. The test did not determine
> which thread dropped the last reference, and the original
> use-after-free was not reproduced.
>
> Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
> Signed-off-by: Felix Marti <felixmarti@microsoft.com>
> ---
>  drivers/net/mctp/mctp-i3c.c | 21 ++++++++++++++++++---
>  1 file changed, 18 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
> index f2ba4217c877..ee05117d51f2 100644
> --- a/drivers/net/mctp/mctp-i3c.c
> +++ b/drivers/net/mctp/mctp-i3c.c
> @@ -10,6 +10,7 @@
>
>  #include <linux/module.h>
>  #include <linux/netdevice.h>
> +#include <linux/refcount.h>
>  #include <linux/i3c/device.h>
>  #include <linux/i3c/master.h>
>  #include <linux/if_arp.h>
> @@ -76,6 +77,8 @@ struct mctp_i3c_device {
>
>  	/* Held while tx_thread is using this device */
>  	struct mutex lock;
> +	/* One ref for the list, one held by TX until mutex_unlock() returns */
> +	refcount_t refs;
>
>  	/* Whether BCR indicates MDB is present in IBI */
>  	bool have_mdb;
> @@ -266,6 +269,7 @@ __must_hold(&busdevs_lock)
>  	mi->mbus = mbus;
>  	mi->i3c = i3c;
>  	mutex_init(&mi->lock);
> +	refcount_set(&mi->refs, 1);
>  	list_add(&mi->list, &mbus->devs);
>
>  	i3cdev_set_drvdata(i3c, mi);
> @@ -308,6 +312,12 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
>  	return rc;
>  }
>
> +static void mctp_i3c_device_put(struct mctp_i3c_device *mi)
> +{
> +	if (refcount_dec_and_test(&mi->refs))
> +		kfree(mi);
> +}
> +
>  static void mctp_i3c_remove_device(struct mctp_i3c_device *mi)
>  __must_hold(&busdevs_lock)
>  {
> @@ -327,7 +337,8 @@ __must_hold(&busdevs_lock)
>
>  	/* Safe to unlock after removing from the list */
>  	mutex_unlock(&mi->lock);
> -	kfree(mi);
> +	/* tx_thread may still be returning from mutex_unlock(&mi->lock) */
> +	mctp_i3c_device_put(mi);
>  }
>
>  static void mctp_i3c_remove(struct i3c_device *i3c)
> @@ -344,7 +355,8 @@ static void mctp_i3c_remove(struct i3c_device *i3c)
>  	mutex_unlock(&busdevs_lock);
>  }
>
> -/* Returns the device for an address, with mi->lock held.
> +/* Returns the device for an address, with mi->lock held and a reference
> + * that the caller drops with mctp_i3c_device_put() after unlocking.
>   * Returns NULL if no device matches, or if kthread_stop() interrupts the
>   * wait for busdevs_lock. The bus removal path holds busdevs_lock while it
>   * stops this thread.
> @@ -359,6 +371,7 @@ mctp_i3c_lookup(struct mctp_i3c_bus *mbus, u64 pid)
>  	list_for_each_entry(mi, &mbus->devs, list)
>  		if (mi->pid == pid) {
>  			ret = mi;
> +			refcount_inc(&mi->refs);

Can add helper mctp_i3c_device_get() to symmetry with mctp_i3c_device_put()

Frank

>  			mutex_lock(&mi->lock);
>  			break;
>  		}
> @@ -427,8 +440,10 @@ static void mctp_i3c_xmit(struct mctp_i3c_bus *mbus, struct sk_buff *skb)
>  	}
>
>  out:
> -	if (mi)
> +	if (mi) {
>  		mutex_unlock(&mi->lock);
> +		mctp_i3c_device_put(mi);
> +	}
>  }
>
>  static int mctp_i3c_tx_thread(void *data)
>
> --
> Git-157)
>

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

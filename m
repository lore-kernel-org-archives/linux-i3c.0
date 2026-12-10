Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B76B606A32D
	for <linux-i3c@archiver.kernel.org>; Thu, 10 Dec 2026 15:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h6FBGeBi;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=OMm/nKma
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e/9UFmJTYHsQ0s/rweOGi0BvxApmvPk3K8r7nQeNK2I=; b=h6FBGeBikSD6wpngc3S+NjURcI
	9Dy+YedgQBT0ZH0Mtxuq8H+KXX3abNFWTBPMJxGyz2lWpaNhIMuJE9x1upU+sj1/3YEppfdybLKLx
	wzQg9E4LoVQb9c917ejZWedkG8/31/7FXD4wnmdHWY2JEzaBvEZe/DiCy5q50SDMouoKLHpntjvCm
	UQGpXbIZrO86BT6ke+z21NhKFZ/ttu0mqlXhVhMOy6fGDNIa5L0A7mC/pw/e7Lv3mBbh/YKeV9nuQ
	xUr4NhVUvUByeU3Xl3waYbGg7lr8BFE6E5toDQ5JgMkbzps4GxFyEVOO+0BlgBFs9KJtFTRaBXl5g
	4psQj8Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfeQ-0000000Ffpi-0O3x;
	Thu, 10 Dec 2026 15:01:42 +0000
Received: from mail-japanwestazlp170110001.outbound.protection.outlook.com ([2a01:111:f403:c407::1] helo=OS0P286CU010.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfeN-0000000FfoN-13Fx
	for linux-i3c@lists.infradead.org;
	Thu, 10 Dec 2026 15:01:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dYVl7oeYvN/4uvMFbql1V2U4HoIrOxP6A2UzN4sT/A3D8SQkv4SRZwMTtCyE+LGdk2ShdTV/mxhY7KP/KaQqok59H8UKUpO2/2NL2affPVIUmdDo3dltnRyH5sgoJwfyrh7Bf+sbl6kXze/MYyEYxxnraqqVEcYckktcxPVaSqGiaeuzY8YDO0BY43CljX4P2P6ufcGR+so9NuDbqV0Y7C/zKP6KmcNpZXgXm2UcQZm2g4B2sZJTWm2Bvb1Dku/uxHK63s8Qy+lNLZVH95FDeNAM8Y9a9UpUfAEwzuWDhrC1XgYd/ge/J3snqVJW+uWAE6BkeuH4iz7euUNgQWkALQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ukm8AEklhtTC5OUyx48fs89IxqqsC9E2hERV11g9jWo=;
 b=cYQ1zdAV4t+IR+9PZxBk7aZYz/9Y6wkiplJ03hfy8aXMOeoexiyrGqG6YXWtkGD9u7vn7tDy/F/jNLodL+i4wYe2tBO5fksODwDTwqQjYHbIka+fWka/mjqYFUs7LHemrlxyVPO3Ytf2OQ/whOAWvu7Fz2W6BN6IeW2UVQM5YzEO4ALY/0pU/tBA7Q23yQfu1u/7QwPMsjedrzUdCsediKKh00e2Y49G4pjwzdgJR3X6XnbSwZSqbwEkPvvS2TqCnfok1JDXzcLGwqd9MxCTIrn/K3BuxsfXNhU3bfnirixe9Gsjg+ks/p1LoLS2pkX7xNaScWA1I45kyOfmKnnWfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ukm8AEklhtTC5OUyx48fs89IxqqsC9E2hERV11g9jWo=;
 b=OMm/nKmaEFkwYDEA6A+SnVihHqm7AA8Dv0cRkEkt23JRYlAcmmi5plaaY30GlwoKk5zJFTTohWpyYn1aysY0kzRtUp2Zsqv+LTVfr1j5u3pBMohgSvVMu+bUDMm6iJSAj7yqwfiM4S+z8e0o7oGHI7oPcwMLRrHkEoDKDiiJyn4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11) by TY4PR01MB591329.jpnprd01.prod.outlook.com
 (2603:1096:403:72e::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 15:01:32 +0000
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4]) by TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 15:01:32 +0000
Message-ID: <c44bcf3a-ae42-4f78-87e0-ad9124d01c2a@renesas.com>
Date: Thu, 10 Dec 2026 15:01:18 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 6/7] pinctrl: renesas: rzg2l: Add RZ/G3L support for
 selecting I3C power source
To: Linus Walleij <linusw@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-i3c@lists.infradead.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com>
 <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
 <CAD++jLkKUitToh5x2aiWL=JHZVfdHDJ10XzDDw0bVKd=acER+w@mail.gmail.com>
Content-Language: en-US
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
In-Reply-To: <CAD++jLkKUitToh5x2aiWL=JHZVfdHDJ10XzDDw0bVKd=acER+w@mail.gmail.com>
X-ClientProxiedBy: AS4P191CA0027.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d9::10) To TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYYPR01MB15118:EE_|TY4PR01MB591329:EE_
X-MS-Office365-Filtering-Correlation-Id: b23b0096-9742-4e36-0aae-08df56ce79c2
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|366016|23010399003|10067099003|56012099006|261026121527099003|261009223027099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: L8bS7Tx3lPb9BHvmA3Bx2F5qZL8DIl2Ny8y948HBaUeXkxP3u7WGMesdm50zYxwBjH932IrzhOADueapErFRg2sikK+rOJN8o+lwCWKUsCPR/5gaOkpIlDqmyTN1JK5LYLT5jGq2IPNEsA/vb8a4o/sNO8xF75rjtE32C508D8OqtWxCTfnkmMPTyUASR0s/IS9UcH1y3lzzsd4d9LTuyB904kF/SR9THgj95teyfdJYxtR37UozO7QNG+Ji2Hjc896u29iE3fQUPAyvkdExrHlh2tertl0ZIwS5tan+ebxulrwCv3TIxV7L/pGu9shAvBmDeZB05SwIWsTCVqLX6J2eZWz6/A7kwTQUGtGciZDf/iU46XD7xwK55HZc0jZjCcL7ZIu6AAvX3sHXkVL2OeZ6KcOoerPpuUB9xi755uysxQC4DCL+jjgJ5KKTN36KYUWJAlmcVVqNeGUzfmmGa1SCA3yI4vLDRnrN0SmTdGc3MjswcgVlq37H/bWwRUazyA71Yyfst6TkBWS3u+KMiCYbnzoYHo3SMgw5dcu+FLDpRALPce94hTejX5z5v3oaA/GKFHeteSVQyF6Tejv1wjQ4GhvqgRMmw/pxXzbl0rE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB15118.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(10067099003)(56012099006)(261026121527099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YzNkSjZNTmtHS2gzWjVQdWcybWp1T3VKQnZSUWhnU2xFbjB1NENqNDYwa0Z1?=
 =?utf-8?B?RVB1alhYUVVYUzJHT2QwaXltYUFLVXRDRHNPRmE4anRxYWE4WVhJNUY2Q0Qr?=
 =?utf-8?B?dVlVQVdnd3A4RlE2NmZyUU5lY2FmQlZwSmVvVEdBb3Y1ZXBoTlRNUzR3bTdM?=
 =?utf-8?B?elo4K0swUDJDVDVldkx3Q3IxTTlvVkxBWUF4eDg1Qi9uYVNCVXlNTXRjMW1z?=
 =?utf-8?B?TGdzalI5cVFCaEk4MXJJZ3VZcUVQT0JXc3BnZXZ5VHk1STRsVjRtS2QrZzdY?=
 =?utf-8?B?WTF2WTdmVEtkK0JoOFN0M0dkQmtmNERTa1NtTFZwZ1hVdkprSjUrdnBUMU1n?=
 =?utf-8?B?SFJYK0NVbGJQSzRQNlAwTFZiM1ArdUs2QnhFTElNQVNsM3g2SjVMZnVEZzVq?=
 =?utf-8?B?alhZcXVMMnNLaGhLU1p1U2xCRy9pQXJkVThWcjhVR0U3Vmc5VDV3VjA0UjlN?=
 =?utf-8?B?SFdLTE1hOGF4TVV2b3lsbEpjYStJVGhEaU14cVlhbmhUMkdYUjAwWmtBeVAz?=
 =?utf-8?B?ejZMWW5nTmdCQUZ0V0RLUXBwV3ErTk9FSHBmS09pcGwwM0tyKzArSGprYUw3?=
 =?utf-8?B?NGE4Y3VNL0NDbzYwdEJCQ1cvQmdDeVVYcG5VamJFQW1QSHE5WHRIZ2lwaS9h?=
 =?utf-8?B?Q1NCVTBZNGw4WVlaL2NkRm1JaXA4RlFnVm1Vbjk1Yk5XUmN1aEJXOTZjdi9E?=
 =?utf-8?B?LzRteHBlbFBwL3pZMVpPWkZYa2UzQmhKZm9lQ3BodFM3ZXVXeCtDeWRrMlVN?=
 =?utf-8?B?bzZvaTFGcDNnL0tYQlFrTStNUkU3WkhZYWVId20xZVBGYjduamNKUHhpUXVt?=
 =?utf-8?B?dUMwRUtiVkhLdGVRclNpa2pIYjkyakdXMi93VllIbC8wK2w3Vk1KYlVBcXY3?=
 =?utf-8?B?ajR4by9qSVQ5MWQxMytVMkIxZWE4RnkvVnNsby9wdHROdWMxaWllRlQrSlBK?=
 =?utf-8?B?ZE85S0JmeGF5UE1ieThhdnBYN2V2WHhSYnZ2dG1CS1UxWWdqU3MxdndRVmw1?=
 =?utf-8?B?aERoSS90Wm1qaXhST3luaFYvcS9ieDlvQUtHUDZPZmRTMzIwV3JCa1VwZGwx?=
 =?utf-8?B?N2E0UGp6c29HcW1kYVM1OExmbllUQ1VNenlPUk0yMmNEOSswa3ZibmZZTnhF?=
 =?utf-8?B?NjltWjJsWE9EZGFiUWRZUDRUdmF2ODFCVVljb1JWYVFONmlhVERXaWFWVUcy?=
 =?utf-8?B?L09WdndsU0hIUjBQWDlDM3AxVHNsQkdCSlRWMkNXeXhxWFcydUg2L0xVam9s?=
 =?utf-8?B?VDcrci8yMjd0Y2V0LzdicEE1bUwyNVM4bVhQV0t5TEh2VUVXNW5MZ0VsaTFU?=
 =?utf-8?B?Zzdwa3RaSDhGL1N4clEreG9IVWV2U010WHlYZ005VFlRdXRMenBEUVVobTV0?=
 =?utf-8?B?cmR4SVFwckMyNHIxSWZUVEl3K1lHMkxDZTRLblk2UVpHYjZZa2FBcTRkZysv?=
 =?utf-8?B?L1BXVzZHZ1FDWVlLanplalVEWU9SdlJYV3RXTzRBT0FJVGl0bkpSajhONzdR?=
 =?utf-8?B?bjNsNVczK1ltazdnZlQ0N20yTHdEdlJ3cG80djA3aGtZbUtQN0hOTXl1cjVF?=
 =?utf-8?B?bnQybWxtWUdzRGczODIwNWw4cVRtaFF2d2dsOVFISDd3WHgxRzVWZEhSTTVu?=
 =?utf-8?B?SlJJd1pUem9pa1FhMzJGNjFFMGVXRk9Xd0JwZm1UOTdUZ0VFT01LeXVaQnBX?=
 =?utf-8?B?RUM2czdtNlBqanFIckxXQTFZUGhjUGhncy81emJ0MEl0S011a2s4YlJYSHpu?=
 =?utf-8?B?c0EzNHFaZmU2dVhiSnJWMC8rWjNmOXpuS3lmUkJVZHZvbFhneWRnWDR3QXQy?=
 =?utf-8?B?dk1lVm90V09LeVFNeG1YVkdUSmM3Ti9sWEdiTzBSUFppcWNHUTEvRmZpUWwy?=
 =?utf-8?B?QXlGZDRoK1pYZS9mTnFlbUtpNTVXQkY1Yk81c3JhdHhZVWJRZTJWUEhnWnZL?=
 =?utf-8?B?OW00c1ZDTlExU0kzbm9yRlIxQ2ZYNWVHdkpBMStINWljQmFFREYvK2tRclJY?=
 =?utf-8?B?ZFFrajZqWGs2WVVYcHFQdjhrZnp5aStBa3RqbUM2eSsxcStWeWMyUXJTdVdJ?=
 =?utf-8?B?ai94Z2cwb1BBZGFKcnVvdmcrM2hrTStxeGNTQ3pxOHNwZUVyZmlobm01TE9a?=
 =?utf-8?B?NWl6cHgwYzk4cGF5OGZtZkttYW5Hc1RENG9oUlE2QWdtTWF5aE02RDBmRzJY?=
 =?utf-8?B?UnF1MXo5MXlwcDJjR0Q1VVBuNXVZV0hYVVpqeXphR3JNbE5CemxBdWprTHAv?=
 =?utf-8?B?b21vYjVnd2Nxd1E4T1pJLzVWMEU2OS91Qkg4Zkc5aWw5bzNyRTdWa0QyN2Nu?=
 =?utf-8?B?UHFEU05raGJLaVJya3NmYmU3ZWJqd3JNWHpwYzRFcnRzNFhFR2xBUEgvd2lJ?=
 =?utf-8?Q?RxOetUQPejA8Ic5E=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b23b0096-9742-4e36-0aae-08df56ce79c2
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB15118.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:01:32.0027
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LXUiER+ZGxDFyQBSgNHjYtEv0Hlf5UVQcRFD86RtLDAbHfg57zE7l1iuEEBSfG0TILMB8G7Em0uQkVAeGePg4grdfamNZHNrPI+VzyuQ0H8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB591329
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_070139_300907_04941FAD 
X-CRM114-Status: GOOD (  13.27  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTGludXMsCgpPbiAxMi8xMC8yMDI2IDI6MDIgUE0sIExpbnVzIFdhbGxlaWogd3JvdGU6Cj4g
T24gTW9uLCBPY3QgMjYsIDIwMjYgYXQgMTI6MzbigK9QTSBEaW9nbyBJdm8gPGRpb2dvLml2by5z
eEByZW5lc2FzLmNvbT4gd3JvdGU6Cj4gCj4+IFRoZSBSZW5lc2FzIFJaL0czTCBJM0MgcGlucyBj
YW4gYmUgcG93ZXJlZCBhdCBlaXRoZXIgMS44ViBvciAxLjJWLiAgVGhlCj4+IHBpbiBjb250cm9s
bGVyIHByb3ZpZGVzIGEgcmVnaXN0ZXIgdG8gc2VsZWN0IGJldHdlZW4gdGhlc2UgdHdvIG9wdGlv
bnMuCj4+IE9uIFJaL0czTCB0aGUgSTNDIHNpZ25hbHMgYXJlIG11bHRpcGxleGVkIG9uIHRoZSBQ
MiBwb3J0IHBpbnMuICBVcGRhdGUKPj4gdGhlIFJlbmVzYXMgUlovRzJMIHBpbiBjb250cm9sbGVy
IGRyaXZlciB0byBhbGxvdyBzZWxlY3RpbmcgdGhlIEkzQwo+PiBwb3dlciBzb3VyY2Ugb24gUlov
RzNMIFNvQy4KPj4KPj4gU2lnbmVkLW9mZi1ieTogRGlvZ28gSXZvIDxkaW9nby5pdm8uc3hAcmVu
ZXNhcy5jb20+Cj4gCj4gSSBzdXBwb3NlIEdlZXJ0IHdpbGwgbWVyZ2UgdGhpcz8KCk5vcm1hbGx5
IEdlZXJ0IHdpbGwgc2VuZCBhIHB1bGwgcmVxdWVzdCB0byB0aGUgcGluY3RybCBzdWJzeXN0ZW0g
YWxvbmcgCndpdGggb3RoZXIgcGluY3RybCBwYXRjaGVzLgoKPiBPciBkb2VzIGl0IG5lZWQgdG8g
YWJzb2x1dGVseSBnbyBpbiB3aXRoIHRoZSByZXN0IG9mIHRoZSBzZXJpZXM/CgpUaGlzIHBhdGNo
IG5lZWRzIHRvIGJlIHBpY2tlZCB1cCBhbG9uZ3NpZGUgdGhlIG9uZSB0aGF0IHByZWNlZGVzIGl0
IGluIAp0aGlzIHNlcmllcywgd2hpY2ggYWxzbyB0YXJnZXRzIHBpbmN0cmwuIFRoYXQgaXMgdGhl
IG9ubHkgZGVwZW5kZW5jeSBmb3IgCnRoaXMgcGF0Y2guCgpJIGJlbGlldmUgdGhhdCB0aGUgY2xr
LCBwaW5jdHJsIGFuZCBkdHMgY2hhbmdlcyB3aWxsIGJlIHRha2VuIGNhcmUgb2YgYnkgCkdlZXJ0
IGFuZCBoZSB3aWxsIHNlbmQgcHVsbCByZXF1ZXN0cyB0byB0aGUgcmVzcGVjdGl2ZSBzdWJzeXN0
ZW1zLgoKSW4gYW55IGNhc2UgSSBoYXZlIGFscmVhZHkgc2VudCBvdXQgdjQgb2YgdGhpcyBzZXJp
ZXMgWzFdLgoKVGhhbmtzLApEaW9nbwoKPiBZb3VycywKPiBMaW51cyBXYWxsZWlqCgpbMV06IApo
dHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC1pM2MvMjAyNjEyMDktZGl2by1zc2dybHBjc3Jj
LTI5NjYtaTNjLXY0LTAtNmUzMDk4ZWRlNWI3QHJlbmVzYXMuY29tLwoKLS0gCmxpbnV4LWkzYyBt
YWlsaW5nIGxpc3QKbGludXgtaTNjQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1pM2MK

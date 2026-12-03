Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20961606A6BB
	for <linux-i3c@archiver.kernel.org>; Thu,  3 Dec 2026 11:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X3cTFyF2;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=SZ9B+wWN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zpBPtdKRAYKmkza+AvG/JJCAdYftZSTIg3RU1rQPyIM=; b=X3cTFyF2HUjinbDlXjJAGQBS4J
	RtQ6igBX88M1FzhO2cxsUwjRGUVdv+RKYQeWRCKXc0bJ64QOgk7645cjmMaLYsvbz6Tv0w2tTf06c
	zE/j8lla7w3ZG0sD8dr9mro5HqEPLnL+Zc1XyImb+Fb2LOg6k8RsnZ6c6xhXLUnz+54wzTRbcapdm
	LiIj9wnzb2HaaXR5BPcy9udVRls8W2D0P2Xryls8D0YEOKPBYEXLHtsm/in+Sy/Aprkr1OeILi7NA
	4K4vIf5/kXYDHeE/nbS73qkDKM+OgEU3Bh+Xbj0ouOTHjBqLLaHALunRZgY1moVAGC4JyMLfrsTlO
	VjTwCmbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4fI-0000000ELXy-3SB6;
	Thu, 03 Dec 2026 11:07:52 +0000
Received: from mail-japaneastazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c405::1] helo=TY3P286CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4fG-0000000ELXd-3ySM
	for linux-i3c@lists.infradead.org;
	Thu, 03 Dec 2026 11:07:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sj54GFFvyguFlkqwg5INmCS95Zrq2cWtHKPMPy+JCZo0ECR90VUH0TqZ/VcWq6lKaiy739gJ1Dia9D9fSnGaR+8yP6iU4nhAxVYi/uT6vYYAVLM3SJLxq/bpzWvz+t2MbmeOMxalIXOWWNA/HEi4mzrlNBKynGUQTXglr0CTPIsoc1ZOxqGLX8yx44v/Y6xunkW5ey0zQmDQsXm6hkyq+XJjYuR5H4sEblxMTD2Yd666Chm9BUzoCEW5gOgHA4l1uDcdw3UJF1/3TB2L8dSqlM03yTmvbfI0bVIv3bl5M4xwejPgmK83opeqNywVBFxzPPEOqkyN8y6RWzHjAMyxyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4tVPJ1hqScnQj5Vo0DqopRSge455P7cJ7tyJSPofC50=;
 b=QurbxRc/wtecI4YrrbBsFk0im5CELEffYDXP0zMFsBU+ic6OoBFPMCN7ZXb0bQ8cm7ZP22wy39XNE0CiAl6lyKazjsv4Y0V52jWQw2jeVBZd9TGH7VIHZsDH9nN63TK3tp96u5eWbX+AOnc7OlCog86vn+v1Xf1dThipNoqGtvJ2JSzgzo1Q9HYaZccz+xOe71SZy7eLqbKEVKqTUwXVWC09uLDHtruCu4dBOuLPxuHOZ/htcpNIUOWs7eBNPMv9mdhlZcy15MvvSlSRCEy2/1234IH5c/rLNobWNMtO+W7ygxBlxIi7C5DJ9XOZh8m/aMpyp1LUdsYUAMZ7idluQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4tVPJ1hqScnQj5Vo0DqopRSge455P7cJ7tyJSPofC50=;
 b=SZ9B+wWNNb1N6TxkrTZ7DZtrWn4k5GhZUBM8tbLPs8GlWAXXp2YgSZ2ylPzWpMyC1syJJH23CjQlDpbDeHLQefts7XuEFSKlYx1FCnTUtkJzugoqYWdPSdSTpYZ3jd3YpLYs/FigzuV3puxmMcsthP39JlC2iW7/zMBsLbWsi5o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11) by TYCPR01MB7339.jpnprd01.prod.outlook.com
 (2603:1096:400:f2::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 11:07:45 +0000
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4]) by TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 11:07:45 +0000
Message-ID: <530f081f-b8e1-4972-920f-52853bd2c34b@renesas.com>
Date: Thu, 3 Dec 2026 11:07:34 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/7] pinctrl: renesas: rzg2l: Split SoC-specific masks
 in struct rzg2l_register_masks
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org,
 claudiu beznea <claudiu.beznea@tuxon.dev>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Magnus Damm <magnus.damm@gmail.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com>
 <20261026-divo-ssgrlpcsrc-2966-i3c-v2-5-2e76b87209bb@renesas.com>
 <121cc552-86b6-40de-ba9d-0ae40f8a1ed2@tuxon.dev>
 <5689301f-f7b0-43ce-9555-22faa7af965d@renesas.com>
 <91df9c96-b023-4717-a476-e500034ec9ea@app.fastmail.com>
Content-Language: en-US
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
In-Reply-To: <91df9c96-b023-4717-a476-e500034ec9ea@app.fastmail.com>
X-ClientProxiedBy: FR4P281CA0376.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f7::19) To TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYYPR01MB15118:EE_|TYCPR01MB7339:EE_
X-MS-Office365-Filtering-Correlation-Id: 901d90d1-0dd4-4335-cad5-08df512da865
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|18002099003|22082099003|10067099003|56012099006|261022105027099003|261021135927099003|261026140227099003|261026121527099003|261028144727099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: CXKq5usFf31Jw3WbynJFyX+jhGaUfNl6T32Ph05Dx6xY3nN0fgoeBqf8lU/NQaDJXeN+RXMrTXJa1+S9tOiKnpyl9HP59gnjByopT5zfVc7O75ryz8Z52we5IA8IS9JXNBUDBcwbHO6bg5vEr5Lht+7j4d076grH325ztzY+83gJaFmI9tXn12DckLX2efHofBQlPDeUsHwANQcsvQDYDrpVKTEerul1hYjAK1C+fNJORH/xYHIs9sTag5bnPWiVn8yTXCW4AuupEDiKfrYxUfad4iKqocw65mYAN9bxUF4M9DXC1356dV7pL5qiYkfDl2LZwwXcFheBRYB7tYje9CQPbnfGYQfM++m8ZWEpM6k3Omw8WzpHtlv+OGifZDyV1bTRA/9W4edmWrCOcFl3vXkDmLsWvIsyB7fWZjnxPxj1qSHEIwo15u8PFdHpYAP58G8GQcJIrltwC8myNwcAvAfDz97f9vSJSKcRlB4i8fXrCO96B3bEv2WpU1O5dZuJJObNw7WaAK8S+/O+FK3Iw6nUh9YOOEKgWMtkWCnxl8ESpnsGpHFLHRHga+AvQDG8l5ScedPAm78gYQqNl4j0iGNGZ3rAL26dDx9D6sWFmSQqoIg43eFBZIkm64Eqf7AUdbfHIDhOrP10NZ1uqmO88d0/z9dFVdyNAdlkL5zbpvw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB15118.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261021135927099003)(261026140227099003)(261026121527099003)(261028144727099003)(261009223027099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UFRWRE04NEZRc2dmOU14VmNZaStqSGZuQ014V2xCd3kxSFZXWW5VVGU1ejR3?=
 =?utf-8?B?TThWMkZreFlQU1BtREhmMWsyQW9zeFV6czVsSEtoTEM4YndtTVBRTzVCeldy?=
 =?utf-8?B?OTRLNFhQZC9hSUhzRVdjWlhaT1Y5RkhXOEJNbzdycVZaNDczRHdoUDV1bnJ2?=
 =?utf-8?B?Rk8yd3I2TkhqRnZLc0YrS3JYQ1p0ekdTTGd1Zi85dk1WVGJBaFNDcVp1aE5P?=
 =?utf-8?B?TlQ1bnFkbW93bE44ZmFJNmVHQ2ZCMThTSmJSbXRLOFYwUXYzMlo0VjlaOEF3?=
 =?utf-8?B?K2dZdU1Ib2VTUjZxb0RIUVQ0aDVqa2ZNOGJQUk5QQVFtQnJRVXpvcnphNVlI?=
 =?utf-8?B?SXRLcFFWOXlOcmlnbHNIbmR3eXBkZnpzS01SZXRiek1ZK1R4N2U4SFQzYUtQ?=
 =?utf-8?B?eGtZNWEvcjd6VU5wcW5pL0FvdVBLbGlFOU9Mdy9FWlg3Wk5ucWIzSDVmcTgy?=
 =?utf-8?B?T2dva0hQaVgyS29Za0FPVTFVY2ZLZVl5NWhaQ2ZLNXVXTTBvN3ZPdDgvbWo1?=
 =?utf-8?B?aVQzcE9DL2JrYmszYitWV0Rybzc3cVEwWjdwU0RBelNUbVRVeHVJa0NlS2pl?=
 =?utf-8?B?clV1R3MyTWs3ajRNYnB5dnRMNUFVNWFsK1d4MXQwdDA2NENYWmVCelFvWDZp?=
 =?utf-8?B?dkNLSCtHTHhBRnA5cWExdnY0aXV1SERpdEpCalYydWZSQnJpS0xtb0czVStp?=
 =?utf-8?B?N2tQanRFbVF5L0dnQ3pjeVhQbVZYZUQyY0ZKMkFuckk3eDZhRDZnY1JFQWdu?=
 =?utf-8?B?ZmVYQy9LM2lIZnJMZG1wQzhMM29GYkoxbGRoTnZRL3d2Mnc4dXpaY01XQVda?=
 =?utf-8?B?RzNwc2ZTdk9CaDBiRXFmd2QvRlJqb2lPamw0Z1gwNE5rRSthYXVlUCt6MjJq?=
 =?utf-8?B?UUwwbVlZNUhIb0I3cWZJZFBxZmRFQXBJa2FyckFpb2JmdUl2eVQxL2hoS25K?=
 =?utf-8?B?RjJycEVpbWxleTNrVldLMTZLcDRJVmhCSmRJdi9JTkozWFk5Q2tCZmQwVnQ0?=
 =?utf-8?B?cTNOMURzQVMxNnlZRmIxZnpSZHlPRkdQS1lLUkFPK2lDN1pCc2lmcWd3dEd5?=
 =?utf-8?B?UFQya0FMblgyQjNuYVFIQ2ZlcE9NUVRvbXM2L3RwV1A5ZWNSTWpKdnZMZ0Zy?=
 =?utf-8?B?S2Fwc3ozRWx2aTZjMHZKb0VScG40eUEraEhYSkJINEV1eTQvcmJ6eDZVZ3Ux?=
 =?utf-8?B?cHR1enVBa0FNMExaQlBuSUpBOUVMTWsxb05RZmJLV2NybGQrSjdnaWZTZmNa?=
 =?utf-8?B?MFdIQmZUQ3lIZHlidU1BK2F4OENjQ1o4cXlqNm9BelVsNXZXcHIvbUNsdkUr?=
 =?utf-8?B?RU1XTzQzYWhqUUpDRU1idDZSY3FSV0FSM09GMWloOXlvMkN2Rkl1Q1kwSU9H?=
 =?utf-8?B?c2RWdVJTYklnZzRyVHlkSHpySVJsck56MnpndHZFSTY2MEx5cVZVdVVCUGVz?=
 =?utf-8?B?VlRZMTlyaGx5dkFqRUpPc3lLa1FqUGE3RWYzbWVnUE5sN1ZiWmt3eTNiazFy?=
 =?utf-8?B?U1liRFNiWVpQYUNTR0VZUXNtRWZOY1V6RWZ0YlhUaVhSZXlUSlFkOHZYL3NC?=
 =?utf-8?B?SHpOalpmMEFGdEgyMWVXWDlZT2l3ODdVMzRyL2MzdTI0bTFYaTlackhtb05G?=
 =?utf-8?B?Nk94bStidnUxcC95eXdIcFJyMWVSSjV5am9PZmNRRFN1L0xjNmZSQ2tzaW95?=
 =?utf-8?B?VlFIa21YSy81bi9MMUNSTlhhZkZkUk5VR09IUmtRR2hQREF4UTd6RVEvdnZL?=
 =?utf-8?B?ckRQVFFjWnBScUdNcCsrWlV1ZXBTYjZNTko1K1hEVUF4Mk9QMVFXSGlVaU9O?=
 =?utf-8?B?YkZSSUc4MGhVYnM0NE9sUi8wcGYxcll1TU5BWUgrSjV5aHNqRGpjMFI4K3Jy?=
 =?utf-8?B?eEIyRHZ6VmZsRUtQczRDMUlmRHFnekk1bWRGQ3pmQTN2bTIzNnpxclFIWjhT?=
 =?utf-8?B?LzRBWkM1NytmWXJIdkV1Zjh0VjVTVSt5OGt1N20xVzAybXpuZm9pbTVBbnAw?=
 =?utf-8?B?QitpS0ZKdEE5SnJtZUFHMFZOa25NUlBDVXZ0a0RPb3dRSzltbFdtU0dKTXJR?=
 =?utf-8?B?bndyd05zek1EZjN5bkFBUXYxSWFkZVlPczNKdlVlMTJEeE1SalVqTTZvcUh3?=
 =?utf-8?B?aEFSRjZwQXNnZ2Z2R3JCRnl1OFQzNEhlM2tYeUJNQ0kzMjJVUytwN1c3bnlx?=
 =?utf-8?B?aVVHU052VU5acUs4YVVkVkdXKy9UR29pYlBXWnZnT0dJQU5uYUk5YVVxUTVn?=
 =?utf-8?B?SHozTUNNa253NkR3SGVYUHpOV3dzMlRvL0txSFBWc0NqRitPdXI1SDU5a1I3?=
 =?utf-8?B?ektKOXhaWG9UZm9MSVk1ekVlb1N1cHBzdktic0VvK1dTMlUzbE4ydGxWRm1G?=
 =?utf-8?Q?SNhNY6GKw7mMO+OQ=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 901d90d1-0dd4-4335-cad5-08df512da865
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB15118.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:07:45.5059
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LWz2e3ZuxBBLfmWgxyGFFh6OLyYVAeHmreHJ79oWCxrz5vHWneYUlhp2b55yh+K/lsiuUmj2auU47gV9fYLQ5bx3uo5SWKd7FshV3Ea6hQI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB7339
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_030751_013142_9F9D713F 
X-CRM114-Status: GOOD (  33.01  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgR2VlcnQsCgpPbiAxMi8zLzIwMjYgMTA6MTAgQU0sIEdlZXJ0IFV5dHRlcmhvZXZlbiB3cm90
ZToKPiBIaSBEaW9nbywKPiAKPiBUaGFua3MgZm9yIHlvdXIgcGF0Y2ghCj4gCj4gT24gRnJpLCBO
b3YgMjcsIDIwMjYsIGF0IDE1OjAzLCBEaW9nbyBJdm8gd3JvdGU6Cj4+IE9uIDExLzI3LzIwMjYg
MTA6MTYgQU0sIGNsYXVkaXUgYmV6bmVhIHdyb3RlOgo+Pj4gT24gMTAvMjYvMjYgMTM6MzUsIERp
b2dvIEl2byB3cm90ZToKPj4+PiBzdHJ1Y3QgcnpnMmxfcmVnaXN0ZXJfbWFza3MgZGVjbGFyZXMg
dGhlIG1hc2tzIG9mIHRoZSBPVEhFUl9QT0MgcmVnaXN0ZXIKPj4+PiBvZiBSWi9HM0wgYW5kIG9m
IHRoZSBJM0NfU0VUX1BPQyByZWdpc3RlciBvZiBSWi9HM1MgaW4gdHdvIGJyYW5jaGVzIG9mIGFu
Cj4+Pj4gYW5vbnltb3VzIHVuaW9uLiBBcyBib3RoIGJyYW5jaGVzIHNoYXJlIHRoZSBzYW1lIHN0
b3JhZ2UsIGluaXRpYWxpemluZwo+Pj4+IGJvdGgKPj4+PiBvdGhlcl9wb2NfcHZkZDE4MzNfb3Ro
X2F3b19wb2MgYW5kIGkzY19zZXRfcG9jIG9uIFJaL0czTCB3b3VsZCBoYXZlIHRoZQo+Pj4+IGRl
c2lnbmF0ZWQgaW5pdGlhbGl6ZXJzIG92ZXJyaWRlIGVhY2ggb3RoZXIsIGVuZGluZyB1cCB3aXRo
IHRoZQo+Pj4+IEkzQ19TRVRfUE9DCj4+Pj4gdmFsdWUgaW4gdGhlIFBWREQxODMzX09USF9BV09f
UE9DIG1hc2suCj4+Pj4KPj4+PiBTcGxpdCB0aGUgdW5pb24gaW50byBhIGNvbW1vbiBhcmVhLCBm
b3IgbWFza3Mgc2hhcmVkIGJ5IG11bHRpcGxlIFNvQ3MsCj4+Pj4gYW5kCj4+Pj4gcGVyLVNvQyBh
cmVhczogdGhlIFJaL0czUyBhbmQgUlovRzNMIEkzQ19TRVRfUE9DIG1hc2sgbW92ZXMgdG8gdGhl
IGNvbW1vbgo+Pj4+IGFyZWEsIGFuZCB0aGUgUlovRzNMIE9USEVSX1BPQyBtYXNrcyBzdGF5IGlu
IGEgZGVkaWNhdGVkIFJaL0czTCBhcmVhLgo+Pj4+IFRoaXMKPj4+PiB3YXkgZXZlcnkgbWFzayBn
ZXRzIGl0cyBvd24gbWVtYmVyLAo+Pj4KPj4+ICAgPiBhbmQgbmV3IFNvQ3MgY2FuIGJlIGRlc2Ny
aWJlZCBieT4gYWRkaW5nIHRoZWlyIG93biBzdHJ1Y3QKPj4+PiAocG9zc2libHkgaW5zaWRlIGEg
dW5pb24pLgo+Pj4KPj4+IFRoYXQgbWF5IGJlIG1pc3NlZCBieSB0aGUgbmV4dCBwZXJzb24gYWRk
aW5nIGl0Li4uCj4+Cj4+IEFjaywgdGhhdCBpcyBhIGdvb2QgcG9pbnQuIEkgd2lsbCBhZGQgaXQg
dG8gdjIgaWYgR2VlcnQgaXMgb2sgd2l0aCB0aGlzCj4+IGFwcHJvYWNoLgo+Pgo+Pj4+Cj4+Pj4g
VGhlIGV4aXN0aW5nIFJaL0czUyBkYXRhIG9ubHkgaW5pdGlhbGl6ZXMgaTNjX3NldF9wb2MsIHNv
IGl0IGlzIG5vdAo+Pj4+IGFmZmVjdGVkIGJ5IHRoaXMgY2hhbmdlLgo+Pj4+Cj4+Pj4gU2lnbmVk
LW9mZi1ieTogRGlvZ28gSXZvIDxkaW9nby5pdm8uc3hAcmVuZXNhcy5jb20+Cj4gCj4+Pj4gLS0t
IGEvZHJpdmVycy9waW5jdHJsL3JlbmVzYXMvcGluY3RybC1yemcybC5jCj4+Pj4gKysrIGIvZHJp
dmVycy9waW5jdHJsL3JlbmVzYXMvcGluY3RybC1yemcybC5jCj4+Pj4gQEAgLTI3OCwxOCArMjc4
LDE0IEBAIHN0cnVjdCByemcybF9yZWdpc3Rlcl9vZmZzZXRzIHsKPj4+PiAgwqDCoCAqIEBpM2Nf
c2V0X3BvYzogSTNDX1NFVF9QT0MgbWFzawo+Pj4+ICDCoMKgICovCj4+Pj4gIMKgIHN0cnVjdCBy
emcybF9yZWdpc3Rlcl9tYXNrcyB7Cj4+Pj4gLcKgwqDCoCB1bmlvbiB7Cj4+Pj4gLcKgwqDCoMKg
wqDCoMKgIC8qIFJaL0czTCBtYXNrcyAqLwo+Pj4+IC3CoMKgwqDCoMKgwqDCoCBzdHJ1Y3Qgewo+
Pj4+IC3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHU4IG90aGVyX3BvY19wdmRkMTgzM19vdGhfYXdv
X3BvYzsKPj4+PiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB1OCBvdGhlcl9wb2NfcHZkZDE4MzNf
b3RoX2lzb19wb2M7Cj4+Pj4gLcKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgdTggb3RoZXJfcG9jX3dk
dG92Zl9uX3BvYzsKPj4+PiAtwqDCoMKgwqDCoMKgwqAgfTsKPj4+PiAtCj4+Pj4gLcKgwqDCoMKg
wqDCoMKgIC8qIFJaL0czUyBtYXNrcyAqLwo+Pj4+IC3CoMKgwqDCoMKgwqDCoCBzdHJ1Y3Qgewo+
Pj4+IC3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHU4IGkzY19zZXRfcG9jOwo+Pj4+IC3CoMKgwqDC
oMKgwqDCoCB9Owo+Pj4+ICvCoMKgwqAgLyogTWFza3MgY29tbW9uIHRvIG11bHRpcGxlIFNvQ3Mg
Ki8KPj4+PiArwqDCoMKgIHU4IGkzY19zZXRfcG9jOyAvKiBSWi9HM1MsIFJaL0czTCAqLwo+Pj4K
Pj4+IEkgd291bGQgZHJvcCB0aGUgbmFtZXMgb2YgdGhlIFNvQ3MgY2xvc2UgdG8gdGhlIGkzY19z
ZXRfcG9jLiBUaGF0IGhhdmUKPj4+IHRoZSBvcHBvcnR1bml0eSB0byBncm93IG92ZXIgdGltZS4g
QXMgR2VlcnQgY29uc2lkZXJzIGJldHRlci4KPj4KPj4gT2ssIEkgd2lsbCB3YWl0IGZvciBmZWVk
YmFjayBoZXJlIHRoZW4gYnV0IEkgYW0gb2sgd2l0aCBkcm9wcGluZyB0aGUgU29DCj4+IG5hbWVz
Lgo+IAo+IEFncmVlZC4KCkFjayEKCj4+Pj4gKwo+Pj4+ICvCoMKgwqAgLyogUlovRzNMIG1hc2tz
ICovCj4+Pj4gK8KgwqDCoCBzdHJ1Y3Qgewo+Pj4+ICvCoMKgwqDCoMKgwqDCoCB1OCBvdGhlcl9w
b2NfcHZkZDE4MzNfb3RoX2F3b19wb2M7Cj4+Pj4gK8KgwqDCoMKgwqDCoMKgIHU4IG90aGVyX3Bv
Y19wdmRkMTgzM19vdGhfaXNvX3BvYzsKPj4+PiArwqDCoMKgwqDCoMKgwqAgdTggb3RoZXJfcG9j
X3dkdG92Zl9uX3BvYzsKPj4+PiAgwqDCoMKgwqDCoCB9Owo+Pj4KPj4+IE9LLCB3ZSBjYW4gZHJv
cCB0aGUgdW5pb24gYnV0IHRoZSBuZXh0IFNvQyBhZGRpdGlvbiBtYXkgYmU6Cj4+Pgo+Pj4gLyog
TmV3IFNvQyBtYXNrcyAqLwo+Pj4gc3RydWN0IHsKPj4+ICAgwqDCoMKgwqB1OCB4Owo+Pj4gICDC
oMKgwqDCoHU4IHk7Cj4+PiB9Owo+Pj4KPj4+IElmIHdlIHdhbnQgdG8ga2VlcCB0aGUgaW5pdGlh
bCBmb3JtIHdlIG1heSBuZWVkIHRvIHBheSBhdHRlbnRpb24uCj4+Pgo+Pj4gUGF0Y2ggaXMgT0sg
Zm9yIG1lLCBqdXN0IHdpdGggdGhlIG1lbnRpb24gdGhhdCB3ZSBuZWVkIHRvIHBheSBhdHRlbnRp
b24KPj4+IGlmIHdlIHdhbnQgdG8ga2VlcCwgZm9yIHRoZSBmdXR1cmUsIHRoZSBhcHByb2FjaCBi
ZWZvcmUgdGhpcyBwYXRjaC4KPj4KPj4gT2ssIHRoZW4gaWYgR2VlcnQgaXMgb2sgd2l0aCByZW1v
dmluZyB0aGUgdW5pb24gZm9yIG5vdyBhbmQgcG9zc2libHkKPj4gcmV2aXZpbmcgaXQgbGF0ZXIg
SSB3aWxsIHN0YXRlIHRoaXMgY2xlYXJseSBpbiB0aGUgY29tbWl0IG1lc3NhZ2UuCj4gCj4gQWxs
IG9mIHRoaXMgbG9va3MgcmF0aGVyIGZyYWdpbGUgYW5kIHN1Ym9wdGltYWwgdG8gbWUuCj4gCj4g
VGhlIHVuaW9uIGF2b2lkcyB3YXN0aW5nIHNwYWNlLiAgSG93ZXZlciwgYXMgc29vbiBhcyBhIG1l
bWJlciBpcwo+IG5lZWRlZCBvbiBtb3JlIHRoYW4gb25lIFNvQywgeW91IGhhdmUgdG8gbW92ZSBp
dCB0byB0aGUgY29tbW9uIGFyZWEsCj4gYW5kIGl0IHN0YXJ0cyB3YXN0aW5nIHNwYWNlIGFnYWlu
IGZvciBhbGwgdGhlIFNvQ3MgdGhhdCBkb24ndCBuZWVkIGl0Lgo+IE9mIGNvdXJzZSB0aGF0IGlz
IGp1c3QgYWJvdXQgdGhlIGRhdGE6IHlvdSBhcmUgc3RpbGwgd2FzdGluZyBzcGFjZQo+IGZvciB0
aGUgY29kZSB0aGF0IGhhbmRsZXMgZGF0YSB5b3UgZG9uJ3QgbmVlZC4KPiBBcyB0aGUgd2FzdGUg
b2YgZGF0YSBpcyBvbmx5IGEgZmV3IGJ5dGVzIHBlciBTb0MsIGRvZXMgaXQgbWF0dGVyCj4gdGhh
dCBtdWNoPwoKVGhhdCBpcyBhIGZhaXIgcG9pbnQuIEluIHRoYXQgY2FzZSBkbyB5b3UgcHJlZmVy
IHRoYXQgd2UganVzdCBkbyBhIApzaW1wbGUgc3RydWN0IHJ6ZzJsX3JlZ2lzdGVyX21hc2tzIHdp
dGggYWxsIHRoZSBtYXNrcyBkZWNsYXJlZCBhbmQgYXZvaWQgCnRoZSB1bmlvbiBhbmQgdGhlIHBl
ciBTb0Mgc3BsaXQ/IFNvIGluIHRoaXMgY2FzZQoKc3RydWN0IHJ6ZzJsX3JlZ2lzdGVyX21hc2tz
IHsKCXU4IG90aGVyX3BvY19wdmRkMTgzM19vdGhfYXdvX3BvYzsKCXU4IG90aGVyX3BvY19wdmRk
MTgzM19vdGhfaXNvX3BvYzsKCXU4IG90aGVyX3BvY193ZHRvdmZfbl9wb2M7Cgl1OCBpM2Nfc2V0
X3BvYzsKfTsKCmFuZCB0aGVuIHdoZW4gb3RoZXIgU29DcyBuZWVkIGl0IHdlIGNhbiBzaW1wbHkg
YWRkIHRoZSBuZWNlc3NhcnkgZmllbGRzIApoZXJlPwoKS2luZCByZWdhcmRzLApEaW9nbwoKPiBH
cntvZXRqZSxlZXRpbmd9cywKPiAKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgR2VlcnQKPiAKPiAtLQo+IEdlZXJ0IFV5dHRlcmhvZXZlbiAtLSBUaGVy
ZSdzIGxvdHMgb2YgTGludXggYmV5b25kIGlhMzIgLS0gZ2VlcnRAbGludXgtbTY4ay5vcmcKPiAK
PiBJbiBwZXJzb25hbCBjb252ZXJzYXRpb25zIHdpdGggdGVjaG5pY2FsIHBlb3BsZSwgSSBjYWxs
IG15c2VsZiBhIGhhY2tlci4gQnV0Cj4gd2hlbiBJJ20gdGFsa2luZyB0byBqb3VybmFsaXN0cyBJ
IGp1c3Qgc2F5ICJwcm9ncmFtbWVyIiBvciBzb21ldGhpbmcgbGlrZSB0aGF0Lgo+ICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAtLSBM
aW51cyBUb3J2YWxkcwoKCi0tIApsaW51eC1pM2MgbWFpbGluZyBsaXN0CmxpbnV4LWkzY0BsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtaTNjCg==

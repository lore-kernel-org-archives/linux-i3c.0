Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF7D606A31D
	for <linux-i3c@archiver.kernel.org>; Wed,  9 Dec 2026 06:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jike7oH7;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=k1/HBsx6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2i0ka1vlzkkQoqayQ5NsFCC9scXT+HixiDplvjs9Pfs=; b=jike7oH7DctQwVo4mV6aTlHbQW
	KqTpwFG37TzC6HMkWCEvnldDidiihqYfPzbkKXYe21FteMti4YWOluBVCHVcKEdt0sdgypZjhq05N
	Ae2ex4CY/3OoWL1qKbwug5CmzLsyHQWigcoMoXxN9tdnwgD8tmbNQAZABz4b6cnx3VPlob3sWzXNW
	Q5IgvL2LDpnEmZoPehvLmitsRCIn8eoGbzx2fkpbTPRUg7ry/ELWSPGJD6xFUgW3hrtoftuY2e27E
	OEcPEVRlLHcf1UDWFLBJVkpWllw3WnCDD+pRZZLd7TpWKpJYjrHU/fBUdeRPkR+fn+a51uPS+iYg4
	FN+OxvKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBZE-0000000B0nY-48WL;
	Wed, 09 Dec 2026 06:54:21 +0000
Received: from mail-northcentralusazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c105::1] helo=CH1PR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBZA-0000000B0mg-3DoD
	for linux-i3c@lists.infradead.org;
	Wed, 09 Dec 2026 06:54:19 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GnV0hpTudeOPozB4DWQ7w4EVWWmnU10ozcoDur1n3tntG+TkF8s2d5+G66KJ5pwMfyXaBpFfgbcMafjtid7g9zgJ707tPl3tUjreZQUOZLEa2KaPesYgwyh5JF6a906JsxYy/Q7/AqbhCLKs7hjohCw28J5NCPS32Aw5gxBQI1+Zo7Kqq4tmYeFF+uJQlQYCmbOOj2S28ZqvcqCcyHwC0mqOKatQaGJ9V58Aq6leCjJUoTZwuILfg23jCKgmVi4TQNeQDyuKqWVWMDcLKQb2lnS2KYvVTScOezmlknbX/fx8m8UltLyO9mvw8xWxETijuaURKJqPtoL0ux4YQwsliQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a0FcP27hfpOWcfZDbbjVTCtAOKOaI/kpllLnhAt/WeE=;
 b=LsF/QzKJJhszCxsouauVe2lvu6XoUaxWMx78sNJ+g9w3ADXLyXF0oUhQdsiT9aUmTOZfqqwcLvMRm5trFbY4qniTJNnLLNqjKOeXgFmYRrBqGz6nZA9MLG9GNim/znqORhVCe/Epp2HaLfoiQYwNpJlVwVwkqWxGF7NaBynOjldx48wJMajweCqa1DRdYZM8mdXHIIfSEUjkC2CO7Gz9zb4JLtYCq7W1bUL70Q3wCkZTaVgs+qaB/1Mzp8KiUtO8h4tXWSXx12PTVlC7Lu8+VOyfNpMqO1bkdScIxNAO6Qbm6GUiXTQF4JOHipqAFJGR5B9KK9MkZPQK7qHQcPvKHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a0FcP27hfpOWcfZDbbjVTCtAOKOaI/kpllLnhAt/WeE=;
 b=k1/HBsx6uO8KWFIbVYdhejlWMD4uQj99NKB5/8eDm1QiUpp1a9OctDT9bQNaqwFqu02Dqa/lImn732afGQaRZ+Yyfj4GzooIAbbxxdvglklaBxFEv+ZbaUWy43qkLfEFXX5WD+21sY+q79P/+1efoiUukETyFEvjgz/p0WQdR83yxB5Wm9JynVSvisVe3/YM7C0x4ED3lwVyCnHLkkW/KWL1RbeUsBr60r7ynhp+KqOu4Dz3X5QEOPWZx4fMUWxkkex31KkiDyLoAg9jDsIcfOt6rzf3MzDAkDccOIGiHUwVUaGuR/xcXV/6QO39z04517Zme3CH9RH74NqjNSyJMA==
Received: from DS6PR11MB523643.namprd11.prod.outlook.com (2603:10b6:8:468::12)
 by SA3PR11MB953716.namprd11.prod.outlook.com (2603:10b6:806:536::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 06:53:53 +0000
Received: from DS6PR11MB523643.namprd11.prod.outlook.com
 ([fe80::1cc0:e019:a70b:f954]) by DS6PR11MB523643.namprd11.prod.outlook.com
 ([fe80::1cc0:e019:a70b:f954%3]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 06:53:53 +0000
From: <Manikandan.M@microchip.com>
To: <Frank.li@oss.nxp.com>
CC: <alexandre.belloni@bootlin.com>, <Frank.Li@nxp.com>,
	<adrian.hunter@intel.com>, <Jm_Liao@asmedia.com.tw>,
	<Patrick_Yen@asmedia.com.tw>, <linux-kernel@vger.kernel.org>,
	<linux-i3c@lists.infradead.org>
Subject: Re: [PATCH 2/3] i3c: mipi-i3c-hci: add Microchip quirk to derive SCL
 timings from gclk
Thread-Topic: [PATCH 2/3] i3c: mipi-i3c-hci: add Microchip quirk to derive SCL
 timings from gclk
Thread-Index: AQHdg8puGv7u2YUpZEuYF6rlrGp3UrdNVNcAgAb3roA=
Date: Wed, 9 Dec 2026 06:53:53 +0000
Message-ID: <2eb05e6b-0030-43a7-878a-91c46b52df1a@microchip.com>
References: <20261204083449.933526-1-manikandan.m@microchip.com>
 <20261204083449.933526-3-manikandan.m@microchip.com>
 <axMivi1jMQnatowp@lizhi-Precision-Tower-5810>
In-Reply-To: <axMivi1jMQnatowp@lizhi-Precision-Tower-5810>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS6PR11MB523643:EE_|SA3PR11MB953716:EE_
x-ms-office365-filtering-correlation-id: a5577dbc-c9d3-480f-9222-08df55c13031
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|261028144727099003|38070700021|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261009223327099003|261021121427099003|261021123027099003|261009221727099003|261009223027099003|261009220027099003|261009221227099003|4143699003|11063799006;
x-microsoft-antispam-message-info: IsWGH5itSLL56u8uxrSdvV4sKk5n/i4YPGP6su9dKZCZoIHn88n7FgeZIs4MoLe30xEKo8NxNSAz9T0Nw872faVQOGVgMtNg4KHBnesS852+FbqiUVaqQ/FyQtfvPBGSwE141MUB1bc0930Z7+34aMLNgpdSUEaUUQLMK0pr7vfX+2xDzrDgj96MFLp2kioam2EAbeOwBk4amm+kln56kGZshpIU/NUZZ+D9w6g9vgnbG8L+mtmCQP2/FIRxa9b06yHF0Y0evHlmTSIomwvsqnfvnjkTrk3re7cG1R/a/9QtnZKQvtYinzEbcvVYAfws8NiaGWfkpZtVaYcOo9iO2EOwwlIRAIoCI+X3IPaP/1WMvKRqhjEgZhRzzTGPHpcSIcFEPQEmOKSheL4Ji3HBt5au899BtbCCEZwJ9VmpKH1yI++fEwIDhUV3Nztqyiiuf7cFZDoSzPycVpejgd1nzbU5QfRQVHNO6QPlwR4uuyY8dUzjBgtBbb+nHzYPRnGg4NdxXB45Iv5j2l4+RAL5hf30XpSGhX0fWRiFl4cHV8EsMknD0Fbs7RMgMtXjBLjLvMr6ah++PptsFrpzatfU96Nr5RgmTC3I9y3iF9n+7dC+micIM1N0E1WOS/Zo9YsHwJrz3wU5KZeD17Gph4mgusPx04y77SqklUk96O/nwv3vIUnOhIAnnOr+mm2AOhtFNliDmIk312ybo72YaK2UVlNzO3uEjFBdo2JQKfvBHCs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB523643.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(261028144727099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261009223327099003)(261021121427099003)(261021123027099003)(261009221727099003)(261009223027099003)(261009220027099003)(261009221227099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VFBON2VRT3pvOSs4cXU1c1kwMWxFbFVheTFEVjY1UDFiVi9OanVqRVovQnIw?=
 =?utf-8?B?SEM2dGZ3VzRiMlJ5amo2dHlTVmdxL1JLaEhkd2ttMzdnd2ozQVZvb1BDKzI4?=
 =?utf-8?B?TWtMaFVSUXhhb3dpWW5mdGtqa2twdU45QTJoRTFHRXE1T0EvVVlrT3R6Kzhx?=
 =?utf-8?B?OVl2UlNzVE5MTEdoRUoxb2o4VUxmcmYxcDJJYlJ2dHRzdVBPdjBCVkhYdmVm?=
 =?utf-8?B?dUxXbFd2c1graUliQ1htUU1FSitQaS91VGNpK0dzcTYrQ1dteGExYkM4RVVt?=
 =?utf-8?B?aTVUMkkyRkx5VWE0V1MwY3dQZmZXZEwrQXJtUUpwSFdpbFdvbGljNmxwOXAr?=
 =?utf-8?B?NUd5ZXdGRTdTWWNYUDIxMms1UkIza2NNR3NmOXVVNjFkWTlET015RWZXT1FZ?=
 =?utf-8?B?WTd4NmFBenBTUGpMSEdpcGFkUklJalFvZ1N2REthWW9QQlFwSk44NEJiNHB1?=
 =?utf-8?B?L1BhcEZTb0dGY3ZVUFJhU2ZmdGpTOURNZmJaTWtyZTUyU2h0bkpUUnZIYXgx?=
 =?utf-8?B?VGhXakpXS0xxalh1UzBxSWdvTmZrd3FMUEdHZmFIRkhUM0hvRzRza2ZQNlRK?=
 =?utf-8?B?aWJNTlQrTVg1MXB0MmJnc0t5VXM1ajV6ZzNLN3lacGpFbXBOQXJqVkFnRmVR?=
 =?utf-8?B?enYzNVdyQkdZZmx6dkNTTmhnM3ZQSEM0YjkzeGE1eVpQR1Y2Q1g3Z0JES1F4?=
 =?utf-8?B?Qkw0cXFSNGw2QUVhdXhDMWl5bDMyZkxaWTc4TkFhVWRYYjdBYmtuSDNjVTVa?=
 =?utf-8?B?Qng5OWhsVXI1NTBVWitzMlljTHhFdXFUWE1VR2xwUitybkpsdHRTc3Z0Q0FE?=
 =?utf-8?B?NEZHT1gvRWY2UFRNUkwza3dGUHVYNXlnY05EenNKaXh6a2lLOG45Yll6NURU?=
 =?utf-8?B?d3JHckNucTZuNnZGdmtZTnUxZHlpV0ZZdWQzVTJpZUJrMktZbXZBVmVWZ0FO?=
 =?utf-8?B?UFcxOGljb3JjRHdNZnNSUzhOUzJ4ZnBQYkVWcHJUeXRYQTZyYzVobmRBTSth?=
 =?utf-8?B?eGRJUXdVS3ZSbmwwc3Y2TFp6ZGV3bVBlMGR1eldmKy9aMHEwUVJGUUtYUHo5?=
 =?utf-8?B?VFhyN2RDczM3TVFkbTJGU2V4NHJhdG9vTEhvbjJpKy9xbXJWb2pZZVBUaGY5?=
 =?utf-8?B?MEtsU0FxcStRQzVYV3hyeXlBN3FYNGk3R1RkTWs1ancwWVJKRkdwOHFzS2R5?=
 =?utf-8?B?cnl0Y1g1bGRuZDgrODZUODNyb2xYSWJhK3R6U1NHREg0Z2NyNXJweHYzWHEz?=
 =?utf-8?B?MnQrT0x0dm1EQ05Rc3FadUh0aEhNWFk3Yjd3dkNsTUl0VW9COHZMblVsY2Vs?=
 =?utf-8?B?K3VVTUJZZS91K1d5N0xqRlZLeDB2QUxtZWU4bnRBUDZjVnBGN0FGSzhIQmpV?=
 =?utf-8?B?aFVFbkhyL21WQmtoWjdmc1JGZjkya1JCMTg0V3lXWHN0T3pHNElTMUZFNkUv?=
 =?utf-8?B?TWRENERJVG14WEdaN0tPYWRCM0I5YUM3T2x1cHZFQll1b3FZQ0RINGptZDIz?=
 =?utf-8?B?NVlDNUJJVFQrOC9zcWxJNEdXVUdBbFRaOXYxR3h3cjBYYTRvbXNLR3pCMVZN?=
 =?utf-8?B?K2FpQkw0Q2hZOElLMmlKc0hjRWZVcEI1ZXdsUXdhZDRLK05JVGRKOG1qK1M4?=
 =?utf-8?B?STJHWFNyQ2t3anZCbEZ6cmF5SU94VWJIQ2VrOHVqTzlKWXIyRHdXK0FlMXZk?=
 =?utf-8?B?ZG0yVEZhLzU3eE1JVEJGdGJ3L2VJbDZKK2cvOUFYaVdYOUxXTEJiajg4OTAx?=
 =?utf-8?B?UVVsR24zTzVpMUxDRlNqL0ZObXJWZWs3Unl4YWlHbHpxbU5sYmp1UU4zRG5D?=
 =?utf-8?B?c1hPSXNOcktEUGwvT1Zwa2pmbWJYT1JqZlU5OVpCZEptMldTajZzVnpJWkJ2?=
 =?utf-8?B?K3ByY1RYWEgxbVVQMy94elVyRlBYTmpuOW5DelAyR2x4TUk5WTdiRUN3MHZp?=
 =?utf-8?B?bHlIUC9UMDgwMmRwelRmT3d6dGwvMW9TSVZTS3M1M1h4OFB6TmI4dCtIYzd5?=
 =?utf-8?B?UE9mVjJZRit6TmFpYU5aaVFYUmR3UE9WREh6dk83WDhvbWFaSFV1Y2lJQUJY?=
 =?utf-8?B?a3J5ajVKTVBnVElwVDBCM2R1bHN3Y1dCb21rZHQrcWNodW9QZUlSYTZzNk9S?=
 =?utf-8?B?MjIwWlozRVdIaDhWY01GNVdPRTdNZ3VQMGJ5QjRJVE80bWI2S2FhZXZXNnlp?=
 =?utf-8?B?blJlRFU2Q1kvaUhPUmxvcnJ5V2NaZUplOVM0eVQ5RExvYjVnWUhKUkZIRndh?=
 =?utf-8?B?NGx3SXVHSEJ3SDF4RHBlaExMSFpzM0doem5ZNXNkdVhxeDBvQTJicmZ2aEpu?=
 =?utf-8?B?UnZjdk1sMjNud2JtSzVBYUh3NmFCMkl6akJQTnNYWng2dGgrelpHZz09?=
Content-ID: <F1A5FFC0D5487A4A878EC24CFA89BA7C@namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: microchip.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB523643.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a5577dbc-c9d3-480f-9222-08df55c13031
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 06:53:53.4715
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hs9euyIwzvHUFc5amj3dfAOhxWVHefgxmjvv8aMKLBjyDzaeVk2jXSttj30kMx4HxHHQuatm6uwT95FYgu/CdxHRAFPNm+pK0zEm72mNhdk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB953716
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_225416_877003_ABD445F5 
X-CRM114-Status: GOOD (  20.44  )
X-Spam-Score: -2.9 (--)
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

Hi Frank,

On 12/5/26 1:59 AM, Frank Li wrote:
> EXTERNAL EMAIL: Do not click links or open attachments unless you know the content is safe
> 
> On Fri, Dec 04, 2026 at 02:04:48PM +0530, Manikandan Muralidharan wrote:
>> The SAMA7D65 I3C controller currently reuses the AMD OD/PP timing quirk,
>> which the register values tuned for the AMD core clock.Introduce
>> hci_quirks_mchp.c with mchp_cfg_od_pp_timing(), which derives
>> the push-pull, open-drain, SDR1..SDR4 extended low count and bus free
>> timings from the gclk rate and the bus I3C/I2C SCL rates, and gate it
>> with a new HCI_QUIRK_MCHP_OD_PP_TIMING quirk.
>>
>> The timings are programmed from bus_init(), once the SCL rates are
>> known, and from i3c_hci_reset_and_init() so that they are restored
>> whenever the controller is reset.
>>
>> Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
>> ---
>>   drivers/i3c/master/mipi-i3c-hci/Makefile      |   2 +-
>>   drivers/i3c/master/mipi-i3c-hci/core.c        |  21 ++-
>>   drivers/i3c/master/mipi-i3c-hci/hci.h         |   4 +
>>   .../i3c/master/mipi-i3c-hci/hci_quirks_mchp.c | 124 ++++++++++++++++++
>>   4 files changed, 147 insertions(+), 4 deletions(-)
>>   create mode 100644 drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c
>>
>> diff --git a/drivers/i3c/master/mipi-i3c-hci/Makefile b/drivers/i3c/master/mipi-i3c-hci/Makefile
>> index e3d3ef757035..8139d3a049c0 100644
>> --- a/drivers/i3c/master/mipi-i3c-hci/Makefile
>> +++ b/drivers/i3c/master/mipi-i3c-hci/Makefile
>> @@ -4,5 +4,5 @@ obj-$(CONFIG_MIPI_I3C_HCI)            += mipi-i3c-hci.o
>>   mipi-i3c-hci-y                               := core.o ext_caps.o pio.o dma.o \
>>                                           cmd_v1.o cmd_v2.o \
>>                                           dat_v1.o dct_v1.o \
>> -                                        hci_quirks.o
>> +                                        hci_quirks.o hci_quirks_mchp.o
>>   obj-$(CONFIG_MIPI_I3C_HCI_PCI)               += mipi-i3c-hci-pci.o
>> diff --git a/drivers/i3c/master/mipi-i3c-hci/core.c b/drivers/i3c/master/mipi-i3c-hci/core.c
>> index 23853ca134fb..bc71871be2f0 100644
>> --- a/drivers/i3c/master/mipi-i3c-hci/core.c
>> +++ b/drivers/i3c/master/mipi-i3c-hci/core.c
>> @@ -183,6 +183,13 @@ static int i3c_hci_bus_init(struct i3c_master_controller *m)
>>        if (hci->quirks & HCI_QUIRK_RESP_BUF_THLD)
>>                amd_set_resp_buf_thld(hci);
>>
>> +     /* Configure OD and PP timings once the bus SCL rates are known */
>> +     if (hci->quirks & HCI_QUIRK_MCHP_OD_PP_TIMING) {
>> +             ret = mchp_cfg_od_pp_timing(hci);
>> +             if (ret)
>> +                     return ret;
>> +     }
>> +
>>        scoped_guard(spinlock_irqsave, &hci->lock)
>>                hci->irq_inactive = false;
>>
>> @@ -961,6 +968,10 @@ static int i3c_hci_reset_and_init(struct i3c_hci *hci)
>>        if (hci->quirks & HCI_QUIRK_OD_PP_TIMING)
>>                amd_set_od_pp_timing(hci);
>>
>> +     /* Configure OD and PP timings from the gclk rate for Microchip platforms */
>> +     if (hci->quirks & HCI_QUIRK_MCHP_OD_PP_TIMING)
>> +             return mchp_cfg_od_pp_timing(hci);
>> +
>>        return 0;
>>   }
>>
>> @@ -1186,7 +1197,6 @@ static int i3c_hci_init(struct i3c_hci *hci)
>>   static int i3c_hci_probe(struct platform_device *pdev)
>>   {
>>        const struct mipi_i3c_hci_platform_data *pdata = pdev->dev.platform_data;
>> -     struct clk_bulk_data *clks;
>>        struct i3c_hci *hci;
>>        int irq, ret;
>>
>> @@ -1222,10 +1232,15 @@ static int i3c_hci_probe(struct platform_device *pdev)
>>        if (!hci->quirks && platform_get_device_id(pdev))
>>                hci->quirks = platform_get_device_id(pdev)->driver_data;
>>
>> -     ret = devm_clk_bulk_get_all_enabled(&pdev->dev, &clks);
>> +     ret = devm_clk_bulk_get_all_enabled(&pdev->dev, &hci->clks);
>>        if (ret < 0)
>>                return dev_err_probe(&pdev->dev, ret,
>>                                     "Failed to get clocks\n");
>> +     hci->num_clks = ret;
>> +
>> +     /* Microchip SCL timings are derived from the second (gclk) clock */
>> +     if ((hci->quirks & HCI_QUIRK_MCHP_OD_PP_TIMING) && hci->num_clks < 2)
>> +             return dev_err_probe(&pdev->dev, -EINVAL, "Missing gclk\n");
>>
>>        ret = i3c_hci_init(hci);
>>        if (ret)
>> @@ -1268,7 +1283,7 @@ static void i3c_hci_remove(struct platform_device *pdev)
>>   static const __maybe_unused struct of_device_id i3c_hci_of_match[] = {
>>        { .compatible = "mipi-i3c-hci", },
>>        { .compatible = "microchip,sama7d65-i3c-hci",
>> -       .data = (void *)(ulong)(HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING |
>> +       .data = (void *)(ulong)(HCI_QUIRK_PIO_MODE | HCI_QUIRK_MCHP_OD_PP_TIMING |
>>                                  HCI_QUIRK_RESP_BUF_THLD) },
>>        {},
>>   };
>> diff --git a/drivers/i3c/master/mipi-i3c-hci/hci.h b/drivers/i3c/master/mipi-i3c-hci/hci.h
>> index 6a5b1f9875e1..0137c91e84cf 100644
>> --- a/drivers/i3c/master/mipi-i3c-hci/hci.h
>> +++ b/drivers/i3c/master/mipi-i3c-hci/hci.h
>> @@ -53,6 +53,8 @@ struct i3c_hci {
>>        void __iomem *EXTCAPS_regs;
>>        void __iomem *AUTOCMD_regs;
>>        void __iomem *DEBUG_regs;
>> +     struct clk_bulk_data *clks;
>> +     int num_clks;
>>        const struct hci_io_ops *io;
>>        void *io_data;
>>        const struct hci_cmd_ops *cmd;
>> @@ -178,6 +180,7 @@ struct i3c_hci_dev_data {
>>   #define HCI_QUIRK_RPM_PARENT_MANAGED BIT(7)  /* Runtime PM managed by parent device */
>>   #define HCI_QUIRK_DMA_ABORT_REQUIRES_PIO_RESET       BIT(8)  /* Do PIO queue SW resets after DMA abort */
>>   #define HCI_QUIRK_DMA_REQUIRES_HC_ABORT              BIT(9)  /* Use HC_CONTROL ABORT to abort DMA */
>> +#define HCI_QUIRK_MCHP_OD_PP_TIMING  BIT(10) /* Set OD and PP timings from gclk for Microchip */
>>
>>   /* Vendor-specific SCL timing registers shared by the quirk files */
>>   #define HCI_SCL_I3C_OD_TIMING                0x214
>> @@ -191,6 +194,7 @@ void mipi_i3c_hci_pio_reset_all_queues(struct i3c_hci *hci);
>>   void mipi_i3c_hci_dct_index_reset(struct i3c_hci *hci);
>>   void amd_set_od_pp_timing(struct i3c_hci *hci);
>>   void amd_set_resp_buf_thld(struct i3c_hci *hci);
>> +int mchp_cfg_od_pp_timing(struct i3c_hci *hci);
>>   void i3c_hci_sync_irq_inactive(struct i3c_hci *hci);
>>   int i3c_hci_process_xfer(struct i3c_hci *hci, struct hci_xfer *xfer, int n);
>>
>> diff --git a/drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c b/drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c
>> new file mode 100644
>> index 000000000000..dff319d6287f
>> --- /dev/null
>> +++ b/drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c
>> @@ -0,0 +1,124 @@
>> +// SPDX-License-Identifier: GPL-2.0-or-later
>> +/*
>> + * I3C HCI Microchip Quirks
>> + *
>> + * Copyright (C) 2026 Microchip Technology Inc. and its subsidiaries
>> + *
>> + * Author: Manikandan Muralidharan <manikandan.m@microchip.com>
>> + */
>> +
>> +#include <linux/bitfield.h>
>> +#include <linux/clk.h>
>> +#include <linux/i3c/master.h>
>> +#include <linux/math.h>
>> +#include <linux/minmax.h>
>> +#include <linux/time64.h>
>> +#include "hci.h"
>> +
>> +/* Clock order fixed by the binding: pclk, gclk */
>> +#define MCHP_GCLK_IDX                        1
>> +
>> +#define SCL_I3C_TIMING_HCNT          W0_MASK(23, 16)
>> +#define SCL_I3C_TIMING_LCNT          W0_MASK(7, 0)
>> +
>> +/*
>> + * Microchip I3CC extended low-count timing (not part of the HCI standard).
>> + * Each SDRx mode reuses the push-pull SCL-high count and stretches only the
>> + * SCL-low period through its own field.
>> + */
>> +#define MCHP_SCL_EXT_LCNT_TIMING     0x228
>> +#define MCHP_EXT_LCNT_SDR1           W0_MASK(7, 0)
>> +#define MCHP_EXT_LCNT_SDR2           W0_MASK(15, 8)
>> +#define MCHP_EXT_LCNT_SDR3           W0_MASK(23, 16)
>> +#define MCHP_EXT_LCNT_SDR4           W0_MASK(31, 24)
> 
> can you keep bit order consistent. previous define desc order.
> 
Sure, I will update the fields to keep them consistent with the previous 
ones.

>> +
>> +#define MCHP_BUS_FREE_TIMING         0x234
>> +#define MCHP_BUS_I3C_MST_FREE                W0_MASK(15, 0)
>> +
>> +/* SDR1..SDR4 target SCL rates (Hz) */
>> +#define MCHP_I3C_SDR1_SCL_RATE               8000000
>> +#define MCHP_I3C_SDR2_SCL_RATE               6000000
>> +#define MCHP_I3C_SDR3_SCL_RATE               4000000
>> +#define MCHP_I3C_SDR4_SCL_RATE               2000000
>> +
>> +#define MCHP_SCL_CNT_MIN             1
>> +#define MCHP_SCL_CNT_MAX             0xff    /* each count field is 8 bits */
>> +
>> +/*
>> + * Cycles for one half of an SCL period.
>> + *
>> + * @core_rate: I3C peripheral (generic) clock rate
>> + * @scl_rate:  target rate for the phase/mode being programmed
>> + * @base:      cycles already used by the opposite half of the period
>> + *
>> + * Returns round_up(core_rate / scl_rate) - base, clamped to a non-zero
>> + * 8-bit count. Shared by the PP low, OD high, and SDR1..4 extended low counts.
>> + */
>> +static u8 mchp_scl_cnt(unsigned long core_rate, unsigned long scl_rate, u8 base)
>> +{
>> +     u32 period = DIV_ROUND_UP(core_rate, scl_rate);
>> +
>> +     if (period <= base)
>> +             return MCHP_SCL_CNT_MIN;
>> +
>> +     return min_t(u32, period - base, MCHP_SCL_CNT_MAX);
> 
> now needn't min_t(), min() should work
> 
Agreed, I will switch to min() and clamp() instead of clamp_t() in v2
> Frank
>> +}
>> +
>> +int mchp_cfg_od_pp_timing(struct i3c_hci *hci)
>> +{
>> +     struct i3c_bus *bus = &hci->master.bus;
>> +     unsigned long core_rate, i2c_rate;
>> +     u32 ext_lcnt;
>> +     u8 hcnt, lcnt;
>> +
>> +     /* SCL rates are only known once the bus mode has been set */
>> +     if (!bus->scl_rate.i3c)
>> +             return 0;
>> +
>> +     core_rate = clk_get_rate(hci->clks[MCHP_GCLK_IDX].clk);
>> +     if (!core_rate)
>> +             return -EINVAL;
>> +
>> +     /* A pure I3C bus leaves the I2C rate unset, run open-drain at FM+ */
>> +     i2c_rate = bus->scl_rate.i2c ?: I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE;
>> +
>> +     /*
>> +      * Push-pull timing. SCL-high is time-bounded (kept below the 50 ns I2C
>> +      * spike-filter threshold so legacy I2C targets ignore the fast I3C
>> +      * clock); the low half then fills the rest of the I3C SCL period.
>> +      */
>> +     hcnt = clamp_t(u32, DIV_ROUND_UP_ULL((u64)I3C_BUS_THIGH_MIXED_MAX_NS * core_rate,
>> +                                          NSEC_PER_SEC) - 1,
>> +                    MCHP_SCL_CNT_MIN, MCHP_SCL_CNT_MAX);
>> +     lcnt = mchp_scl_cnt(core_rate, bus->scl_rate.i3c, hcnt);
>> +     reg_write(HCI_SCL_I3C_PP_TIMING,
>> +               FIELD_PREP(SCL_I3C_TIMING_HCNT, hcnt) |
>> +               FIELD_PREP(SCL_I3C_TIMING_LCNT, lcnt));
>> +
>> +     /*
>> +      * SDR1..SDR4 extended low counts. The SCL-high count is reused
>> +      * unchanged; EXT_LCNT_x is the total SDRx low count, so that
>> +      * period = PP_HCNT + EXT_LCNT_x.
>> +      */
>> +     ext_lcnt = FIELD_PREP(MCHP_EXT_LCNT_SDR1,
>> +                           mchp_scl_cnt(core_rate, MCHP_I3C_SDR1_SCL_RATE, hcnt)) |
>> +                FIELD_PREP(MCHP_EXT_LCNT_SDR2,
>> +                           mchp_scl_cnt(core_rate, MCHP_I3C_SDR2_SCL_RATE, hcnt)) |
>> +                FIELD_PREP(MCHP_EXT_LCNT_SDR3,
>> +                           mchp_scl_cnt(core_rate, MCHP_I3C_SDR3_SCL_RATE, hcnt)) |
>> +                FIELD_PREP(MCHP_EXT_LCNT_SDR4,
>> +                           mchp_scl_cnt(core_rate, MCHP_I3C_SDR4_SCL_RATE, hcnt));
>> +     reg_write(MCHP_SCL_EXT_LCNT_TIMING, ext_lcnt);
>> +
>> +     /* Open-drain timing, ~50% duty derived from the I2C SCL rate */
>> +     lcnt = mchp_scl_cnt(core_rate, 2 * i2c_rate, 0);
>> +     hcnt = mchp_scl_cnt(core_rate, i2c_rate, lcnt);
>> +     reg_write(HCI_SCL_I3C_OD_TIMING,
>> +               FIELD_PREP(SCL_I3C_TIMING_HCNT, hcnt) |
>> +               FIELD_PREP(SCL_I3C_TIMING_LCNT, lcnt));
>> +
>> +     /* Bus-free time matches the open-drain low period */
>> +     reg_write(MCHP_BUS_FREE_TIMING, FIELD_PREP(MCHP_BUS_I3C_MST_FREE, lcnt));
>> +
>> +     return 0;
>> +}
>> --
>> 2.43.0
>>


-- 
Thanks and Regards,
Manikandan M.
-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

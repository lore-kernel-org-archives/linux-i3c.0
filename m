Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2813606A31A
	for <linux-i3c@archiver.kernel.org>; Thu, 10 Dec 2026 06:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HV4X+UN3;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=ltKidLUV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e77Lt+INeeQaNuWzjrD/vfXyUMd1ZxlJO66jOnNzmT0=; b=HV4X+UN3SDRmOoJRJR5GVofpaY
	gvtZQRURMlQF3zx0dSdJeGS9JchaPqKn+VGkADOiRmmv6wxhMio8+Um0hgdaOr0NqM2tg8aU4C71t
	EeHQE+iOU2iX2zuvwWA9urMnnrHP0M9U2FIccWL3zZyIivFE5IqUsM6Eo5Cr5Z2qZht/nSjaHmbiQ
	XTCnsGQbY83fznZ8iooTQtbTPa1zMylH+34cAAQBGwLItC6URak38bsQqbca1l4ZN8TW1TYEjga1F
	Tw6AHdkazxBBo0EiMULnZc1OAlJVyoi3gavlDtyVAOKKatn0QEw0KUajIEEyvio/0ZrmsIY5X29Oh
	zuPeH3Ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXCp-0000000Dw9X-26qA;
	Thu, 10 Dec 2026 06:00:39 +0000
Received: from mail-centralusazlp170100005.outbound.protection.outlook.com ([2a01:111:f403:c111::5] helo=DM1PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXCm-0000000Dw7j-25nr
	for linux-i3c@lists.infradead.org;
	Thu, 10 Dec 2026 06:00:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vulYP2lENdexcvP0b9f9S1pn1zZ+ryYrLCGD5XC+JoqI1SqvQKkATpA00gKg3tl8COAzFjL0IEkbAY5OwuT4yvJ9absTWru5n0mVWQwVOW4gqwAyqtNr9y1VnArAnCMFL1v1Xmfn19QHC47vcpWZRCaQXC8Fy9ZI3t0z7SiDQ9ndoX+8yU76189wLLPfUb6JsGuZj75uUr6XdJFZFXRUhbGE7hHhgVFqrVKpCC4FAIHP1goq/RtLR1n6uPsH4MUN2ISc7Y2JbpC5f2ScSQQu46n8oHYI8AnCPHIRxDJcGK82ZhhFUW3t4MUUWUaMXyjA+STZ8a1Rf5qs/z0Oizh7Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F/wGRE1MjNKJ77CRhqkNcIfuM9ckQUrd96ChsRVo0Z0=;
 b=ID+fyxYCE54LH3RsRTLzxLYeuo/Io3WAbpqAyBD4+q+MM3EXosS+/MfF8o6PSXZGg0k6MnN6fIRoxo2KMDGkv2b9VL+owRSLnfCjrrFMqXcDexR0s3yw5oAfqP5b7+a8vGhQ+dyw9nDUGsyYbfEdMaMtXum8h7MBP0e+48gxb9TUnfV6aE197nk6zoLgVADFAP9PboGJB/8Z2RehaqOwPDlaXsj3FY9ivG/0IG8Vr3DyJML5r06AbaJXUk6h5660IiFZ5gBPZ3g1725ZrvQb8//ZHG1jtqlnAXpo80NvBaCsuu+6JxZr8hNW88Zupm/p2qF8xL+m72SPBuM8RGW2KQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F/wGRE1MjNKJ77CRhqkNcIfuM9ckQUrd96ChsRVo0Z0=;
 b=ltKidLUV/UM7GT4DWnWBAyIjpMwtUyYP0cdIxRwDqQeJcgO/Om/5bef3lS5Z4ejFGXDDNsjcXnI82EfqLwpkV2i8wAHuOE3lFjcUGf/WRyWNdKV41zfjxXgmNm8dXthSdxIkavUH1ZxA9Y2bsR0t4ZpYvlERHjQ0t33FPAmluyc8wNSs5S8XIpvn6J0bpZFxc8vnYo5qh1DUOWEWZ1jTO1KItxICOatyt+cKTkUdLdps9XKxEHBYaWLOL+vQjWjBw5IEV8Oraoh8U3kx2fBJx1K0vzUVmHAnXCvDghSZb/exsBb/ih0VMzZ7uxFY6GAjJi1HvBp/BLUIe3nb/YRxHw==
Received: from DS6PR11MB523643.namprd11.prod.outlook.com (2603:10b6:8:468::12)
 by PH7PR11MB6556.namprd11.prod.outlook.com (2603:10b6:510:1aa::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 06:00:25 +0000
Received: from DS6PR11MB523643.namprd11.prod.outlook.com
 ([fe80::1cc0:e019:a70b:f954]) by DS6PR11MB523643.namprd11.prod.outlook.com
 ([fe80::1cc0:e019:a70b:f954%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 06:00:25 +0000
From: <Manikandan.M@microchip.com>
To: <Frank.li@oss.nxp.com>, <Guruvendra.Punugupati@amd.com>,
	<krishnamoorthi.m@amd.com>, <Shyam-sundar.S-k@amd.com>
CC: <alexandre.belloni@bootlin.com>, <Frank.Li@nxp.com>,
	<adrian.hunter@intel.com>, <Jm_Liao@asmedia.com.tw>,
	<Patrick_Yen@asmedia.com.tw>, <linux-kernel@vger.kernel.org>,
	<linux-i3c@lists.infradead.org>
Subject: Re: [PATCH 3/3] i3c: mipi-i3c-hci: add Microchip quirk to set
 response buffer threshold
Thread-Topic: [PATCH 3/3] i3c: mipi-i3c-hci: add Microchip quirk to set
 response buffer threshold
Thread-Index: AQHdg8puTOBHv2o7TkC/KqZfGdvztbdNVgEAgAh56YA=
Date: Thu, 10 Dec 2026 06:00:25 +0000
Message-ID: <fa3db99f-9605-42b4-86fc-6d3e762d12c1@microchip.com>
References: <20261204083449.933526-1-manikandan.m@microchip.com>
 <20261204083449.933526-4-manikandan.m@microchip.com>
 <axMjuCpig4vGZTzh@lizhi-Precision-Tower-5810>
In-Reply-To: <axMjuCpig4vGZTzh@lizhi-Precision-Tower-5810>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS6PR11MB523643:EE_|PH7PR11MB6556:EE_
x-ms-office365-filtering-correlation-id: 43f6f554-c35a-4d2a-fd81-08df5682e276
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|18002099003|22082099003|10067099003|38070700021|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223327099003|261009221227099003|261009221727099003|261009220027099003|261009223027099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: aOzg1fWmDAyJqrYix0wHP7E+cVe3ai0fFJ4EFL9rQZAqIOIUSyDl64Ing7OJ98IIFukNfHzkaQyvZTtoBV61Eu6WPkKs+uhz4FR8zX1wwKcYzwZbF+IWY3o7uEG8ToFLt9q14/h87DFnGhmeMWWhs1/3eIAQ+DcNL7aeFTYBU/RWG3cz0PZfUgEA8JIlf4719gs/AylNcH2mjzxFsFlGgRK/dccvH5o7yZ/+LM4tW8x7yuNS5Zc94ha2B5oeYPRjjlwHWODnuuh4+Cjihs0YondNbB0A8E570rh4tkssVrh2EE2Lp3LlcT3oo5CMPK6oaOq+/v0QMaS88PHaDpKLRRAum/HVl+ArIPTESW+Ct6YWZJAvhJPQXrLJDwSxbXJIQTbDhzPhoIK3RJZS+rp5Zj3YAMn+osDK+I/mJPFOAR5iUmWx71pz4Lb+nmE1QyXuQovfN+1w55fB4b2ldQOB28sjsT4UGMeth3znx2TVT3zueip/wz/v45Cfnwqmx5xFqxzZP/0ndJwLSjdOugmgUbfjOaNJx2TVc+EMbH+qxEoKcrXaiFZ0q167ZfBAljam+LvscGWnKUAyZUA5qfSiC0xFmqCGC3AkI85NZ/NVQBfkfx2P4n1HnkqkP7OzmIWdJPGnXFRmDHm6xqSkkyEsgdGese5U2Cnm/oPcH0kyX74Uv61GwuO2jJP/h3d8FsFHbB950pPaY0t6Gtz5ET0x6k+i0Jmsvx+urCwRUqSbTHs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB523643.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(38070700021)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223327099003)(261009221227099003)(261009221727099003)(261009220027099003)(261009223027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bFp5d2xQczRxZU5WaExuK3pwYUxjWTRNWjE3dnJKQ0taaDFZTGlHUnJnRzFm?=
 =?utf-8?B?R1pSRFhkaU0xbTg2Vmcyby9taXQ5VlBOMU91cnY4UEc2R3lZRjJQc2prU0VD?=
 =?utf-8?B?MStuT09DUXFURUlPMEZhZDg5ekNOOWFPbW5ZZWc1TGVmWTduZGN6NzE0a3po?=
 =?utf-8?B?dktZcWVBWlZSeTUyazIzRnNVZ0VHREF1dUt3Z0M3ay9tb1g0K3FnT2RXVTJn?=
 =?utf-8?B?YnBkMlJsSThOQThJODZ6M2llaVpIY0tET1VCTjQ3NHhUTlZWUzd4K2x2VjJT?=
 =?utf-8?B?U0Q0aGFsTldKZUFnZWlqUjdOVmhCQlZNQ0ZOSFVJT3p4YkVkRnk3QnV2TFIr?=
 =?utf-8?B?aExadk1XeG1nalFLK0FPdzNJV05OdHMwVy9NWVBvbnh1NUFBejNSRnl6K21R?=
 =?utf-8?B?NzJGMnhieFRvOTdPTmIwS1NkeTZjN1FqQURGYkFBc3ozVkFEdmtnNlIxZjNC?=
 =?utf-8?B?anVtQ3FBMlhZWWhNZ3EzT3lncC9NdlFJOTJNcjJUcm5YSHp6VlpkeEJSK2Rh?=
 =?utf-8?B?a3MxdjViOXpKOENlbCtUQXpIK3FYckR2cHg0amJtVGpXWWh1R0JRdlVZVlhX?=
 =?utf-8?B?UVhBekRUUE9ZR3JiekJSQVcvMnN2U3BKQzhMZkdBNGhPQTBTZDlHZ3lZbW5m?=
 =?utf-8?B?bFNPL3d6eXB0ckl6ZVo4MWgwZndVMC9vUkVRanpCWjRRNkt4MHVlV2VMckFN?=
 =?utf-8?B?T3JWalE0aGJSbzJBbDdzTFZwUS9xOWlKL1Vwai9nSEpxRWJWTytlbUZway9t?=
 =?utf-8?B?elJ5ZVUyMmZXR3AyNHdPN1E0YWhWZXJCZW9oK1N6V3RrRkREMFVFa2E4ZzFj?=
 =?utf-8?B?NTJ5TGJmS0JiSWdoTTFYRGlhTkNMVEV0Y21zM1QrVk9IcHo1QUFoTWJ2K1lK?=
 =?utf-8?B?VnFwRVI5ZUZ4RHRDSm03cXJHNUxzdU1VY3BZaCtLUnVqQUxBbVM5OXJSeGRW?=
 =?utf-8?B?TnNKOHBYMG1QR0JIdFBnZlN3TkJDRVBRejZyc1dVWWxqdC9IOHQ0V3ViTUJF?=
 =?utf-8?B?cUE5Y3dEa3NEV0pLai9saG5qWFJEZ0IwaHFVaExhVnM1aHFXWVdFa1piWnlC?=
 =?utf-8?B?SzMzaERNYzV4bkdzK0VxYWo0emxScHg4MklmZGtPdVJWNlVPV1htZzNTZ1Nh?=
 =?utf-8?B?Unp1WkVGLzBpem1QT2JvbjJSUTVrT0dQSDhGT2owaE9VUnB0Sy9WbE9YUjhz?=
 =?utf-8?B?Z1JpY3QyL2FjdzhSMUUvejhWNDlpeFRqbFJPQ1pzVklkd0VUNUkrNHp1OUR5?=
 =?utf-8?B?bGdlRklxRUY3RnVwbDk1TWI2ZzFKakdVK2dXanZvc2pKMzc4a1RFcG9RTW5W?=
 =?utf-8?B?YWlKRG04NkhTMnp1TkREQTNiYWlHZC90UGZpR0E3Rnk3UTNaVUxXeUJ1RjRM?=
 =?utf-8?B?N2R1V0lJYVhqM2ZibWlNV3Q1R0Nrc25Hb0l6N1VKY0tMVHJlOUluNzBib3RI?=
 =?utf-8?B?MU1DeFRMYTlSYTBLSmsrandEeEVTT1V5TVNzRWpxUU40aHdPeEdGZnprR24z?=
 =?utf-8?B?KythT1hhWElrMnMzL3htMHlWRDBYcWdwTHVkV0tMQ1g0WDhLOWhiVTNGNElE?=
 =?utf-8?B?OXRUVlRSVEZ4RTYzNmQvSiswY01wdExNOGZjV0xrSmltWHl0cEVhTlVOTjhN?=
 =?utf-8?B?Y3RqeXFSQWM0QU0zL1hPdnMwaUpnZ0NUNVM1NVNpYXBLbndVV2FyNENQOEV1?=
 =?utf-8?B?K0RPd1MzK1NienRsK2sveHErV04vaUFTQUF0K204NnF5Vll0eVVia3V2T0dW?=
 =?utf-8?B?cXdDU3gzdWZKS3YrQlMxRmxpSysvdXBLNlVPMm01c0hCYlRZNUw4bGYxWllx?=
 =?utf-8?B?ZmNXY0xkeWVCNENvNWZKSldrMk1nTk5Kd0dMOGtKMjI4bVlyWGs4ZGdGZUky?=
 =?utf-8?B?RWg2R0o1MWdqVDZVTVRXU0JiTzBIMmtFRTlYcDJMZ1RIWHY3eDYvMkg4eVJv?=
 =?utf-8?B?Y2VsR3VGbXlrTHFWd3JTRnF3K0lNcjJOaFR0RTYyaXRNVDI1a253dCt3MnIr?=
 =?utf-8?B?MzdxdlJvbVplSEtMU3lqT3NPdDA5MHEyaUV0N1c5eEhidEdIbW9ta0VwZUdr?=
 =?utf-8?B?cjEzMStMZ255RG1BZStuNFZIUUZ4bUxmYzR4aGxLS01QSGlUREdWSkpLL25U?=
 =?utf-8?B?OFk2Tnc1T2xuNHpvSURqT0w2V3cxMGg2U0tMWVJ3Z0JBTFh4SVlTdDZzTjNt?=
 =?utf-8?B?OXN5dE1FU0F5UEx6cExNYk8yQXhUeXBzQUNwWEhtR2xzNExOY21GajdrcTJz?=
 =?utf-8?B?RDU5ZitTL3NZQVNLSWg5TldRVEsrczByblBHQ2U3OVBhaWN3b1pTcSt6SXlM?=
 =?utf-8?B?MCtnMTh3OVdDNkJSY29KQWNIckoxYVQ1N2NzVTE1TmdiOTN3RVlwdz09?=
Content-ID: <F1944A8388A6F24994BDE553379D46C8@namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: microchip.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB523643.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43f6f554-c35a-4d2a-fd81-08df5682e276
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 06:00:25.4971
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RLQhBa2jzif/599OwPzODG8c1ZZfojSp7vHa4rKuCzzxqbXvEUAvEc5ls5gOgIcoDZrWVUqpn8dCo1yfhLJzrUWToyW2C8zEiLOUQ4ivL0k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6556
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_220036_776733_BB2AED0B 
X-CRM114-Status: GOOD (  23.89  )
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

On 12/5/26 2:04 AM, Frank Li wrote:
> EXTERNAL EMAIL: Do not click links or open attachments unless you know the content is safe
> 
> On Fri, Dec 04, 2026 at 02:04:49PM +0530, Manikandan Muralidharan wrote:
>> The SAMA7D65 I3C controller interprets RESP_BUF_THLD in QUEUE_THLD_CTRL
>> as N+1 entries, so the default threshold of 1 delays the response
>> interrupt until two responses are queued. It must be set to 0 to get an
>> interrupt after every transfer completion.
>>
>> Add HCI_QUIRK_MCHP_RESP_BUF_THLD and select the response threshold
>> directly in __hci_pio_init(), so that the register and its cached copy
>> stay consistent across IBI threshold updates, runtime resume and
>> controller reset and restore.
>>
>> Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
>> ---
>>   drivers/i3c/master/mipi-i3c-hci/core.c | 2 +-
>>   drivers/i3c/master/mipi-i3c-hci/hci.h  | 1 +
>>   drivers/i3c/master/mipi-i3c-hci/pio.c  | 8 ++++++--
>>   3 files changed, 8 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/i3c/master/mipi-i3c-hci/core.c b/drivers/i3c/master/mipi-i3c-hci/core.c
>> index bc71871be2f0..159645b21362 100644
>> --- a/drivers/i3c/master/mipi-i3c-hci/core.c
>> +++ b/drivers/i3c/master/mipi-i3c-hci/core.c
>> @@ -1284,7 +1284,7 @@ static const __maybe_unused struct of_device_id i3c_hci_of_match[] = {
>>        { .compatible = "mipi-i3c-hci", },
>>        { .compatible = "microchip,sama7d65-i3c-hci",
>>          .data = (void *)(ulong)(HCI_QUIRK_PIO_MODE | HCI_QUIRK_MCHP_OD_PP_TIMING |
>> -                               HCI_QUIRK_RESP_BUF_THLD) },
>> +                               HCI_QUIRK_MCHP_RESP_BUF_THLD) },
> 
> It worth to change to drvdata like
> 
> struct
> {
>          u32 flags;
>          int buf_thld;
> }
> 

Sure, I will add a structure that carries the quirk flags and the
response buffer threshold for all platforms.

This also addresses the point that the new quirk duplicates
HCI_QUIRK_RESP_BUF_THLD. I propose to set the threshold to 0 for both
AMDI5017 and microchip,sama7d65-i3c-hci, and to remove
HCI_QUIRK_RESP_BUF_THLD and amd_set_resp_buf_thld(). Writing the value
in __hci_pio_init() keeps QUEUE_THLD_CTRL and its cached copy in sync.

Shyam, Krishnamoorthi, Guruvendra,

Are you fine with removing HCI_QUIRK_RESP_BUF_THLD ?
amd_set_resp_buf_thld() writes QUEUE_THLD_CTRL at the absolute offset
0xD0, which is only correct when the PIO section starts at 0xC0.
__hci_pio_init() writes it through hci->PIO_regs, at the offset the
controller reports in PIO_SECTION.

> Frank
>>        {},
>>   };
>>   MODULE_DEVICE_TABLE(of, i3c_hci_of_match);
>> diff --git a/drivers/i3c/master/mipi-i3c-hci/hci.h b/drivers/i3c/master/mipi-i3c-hci/hci.h
>> index 0137c91e84cf..10015a43cc7e 100644
>> --- a/drivers/i3c/master/mipi-i3c-hci/hci.h
>> +++ b/drivers/i3c/master/mipi-i3c-hci/hci.h
>> @@ -181,6 +181,7 @@ struct i3c_hci_dev_data {
>>   #define HCI_QUIRK_DMA_ABORT_REQUIRES_PIO_RESET       BIT(8)  /* Do PIO queue SW resets after DMA abort */
>>   #define HCI_QUIRK_DMA_REQUIRES_HC_ABORT              BIT(9)  /* Use HC_CONTROL ABORT to abort DMA */
>>   #define HCI_QUIRK_MCHP_OD_PP_TIMING  BIT(10) /* Set OD and PP timings from gclk for Microchip */
>> +#define HCI_QUIRK_MCHP_RESP_BUF_THLD BIT(11) /* Set resp buf thld to 0 for Microchip platforms */
>>
>>   /* Vendor-specific SCL timing registers shared by the quirk files */
>>   #define HCI_SCL_I3C_OD_TIMING                0x214
>> diff --git a/drivers/i3c/master/mipi-i3c-hci/pio.c b/drivers/i3c/master/mipi-i3c-hci/pio.c
>> index 439578a6eb54..cf6e97711ea2 100644
>> --- a/drivers/i3c/master/mipi-i3c-hci/pio.c
>> +++ b/drivers/i3c/master/mipi-i3c-hci/pio.c
>> @@ -146,7 +146,7 @@ struct hci_pio_data {
>>
>>   static void __hci_pio_init(struct i3c_hci *hci, u32 *size_val_ptr)
>>   {
>> -     u32 val, size_val, rx_thresh, tx_thresh, ibi_val;
>> +     u32 val, size_val, rx_thresh, tx_thresh, resp_thresh, ibi_val;
>>        struct hci_pio_data *pio = hci->io_data;
>>
>>        size_val = pio_reg_read(QUEUE_SIZE);
>> @@ -192,9 +192,13 @@ static void __hci_pio_init(struct i3c_hci *hci, u32 *size_val_ptr)
>>        }
>>
>>        pio->max_ibi_thresh = clamp_val(ibi_val/2, 1, 63);
>> +
>> +     /* Microchip encodes RESP_BUF_THLD as N+1, so 0 means one response */
>> +     resp_thresh = (hci->quirks & HCI_QUIRK_MCHP_RESP_BUF_THLD) ? 0 : 1;
>> +
>>        val = FIELD_PREP(QUEUE_IBI_STATUS_THLD, 1) |
>>              FIELD_PREP(QUEUE_IBI_DATA_THLD, pio->max_ibi_thresh) |
>> -           FIELD_PREP(QUEUE_RESP_BUF_THLD, 1) |
>> +           FIELD_PREP(QUEUE_RESP_BUF_THLD, resp_thresh) |
>>              FIELD_PREP(QUEUE_CMD_EMPTY_BUF_THLD, 1);
>>        pio_reg_write(QUEUE_THLD_CTRL, val);
>>        pio->reg_queue_thresh = val;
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

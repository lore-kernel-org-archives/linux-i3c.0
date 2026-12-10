Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE37606A32D
	for <linux-i3c@archiver.kernel.org>; Thu, 10 Dec 2026 02:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LZAX67Sm;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=dttYpPyX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=puh/yygtjwq/xgsxP3W2R+S0cpIPdhqw9jJHTg0rVlk=; b=LZAX67SmUPW6KyKN4hPDN8YjYs
	+BSheLU/tPp18TsOF1Uli6nAiMy8otwnMooBiQgbvozBka8ed7st40N7pRFsYi9v+dGfcMY3hyp/Q
	DTxsVNAt+4Nw/Q6QQN0D2zbep/woVrJvgEtZgNi7XzYBHizrPBb1bGOF3sC0R74tk6LjMEh79cTEn
	8BQry5Ub+o38Kbr1M0l0WiEEm0Zsmq2IBrzxUnGCXeAt5Dtie2rtzpiluRIdhpdrfuNCec1i61Uyk
	w28eaiNO1giieX5u4FgDMSmF1JBNyC745r86Az4FpdUujd1v1uhRvtAJpFyEOWkeyYnklk/sLgSLn
	Ibnj2LZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbU2N-0000000Dixy-116P;
	Thu, 10 Dec 2026 02:37:39 +0000
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbU2L-0000000DixP-1FIT
	for linux-i3c@lists.infradead.org;
	Thu, 10 Dec 2026 02:37:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tTzStUuSoQLJ9vZvOHiLqtEF0T4b96wUJaZn1oMBi016LJ/k8jAAFgQ+Ec8cnuAq7gWqeo8A9lUh3MvMDoKhcr1ZroIbMFlYfEfSEUh8/FtBW4wfMt84UBJeNYd6S/dSQgljRdpwlmJiTEmfUG8MQvhB5x1IFgLcqFwGW+RUwZacXn3VlkLgcKeu77p5yNGN2mIK49CT+XcSuCqesCJoleQFuqlSoFFtOlLTpHZ0PpQW7ghQ1ej5apIxSu9EEFXhqv7O61ZvSm/FCZaIoH5cHHH3ls+PxBGgEMsTU4m9vh/0yoGdYRXVhsU9n6n+xiick36IZgN7e30rCQWrggOsuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ykri7yQ25qO73uS7j1m8iVjXexcIRtSVjCRGsw619EM=;
 b=HxAQrMZeIM4sr5BU7OoMa6cis6CzAdYYgPqYoCCm9IO/I9lTOJnvVaAEDEuf8RvgQo1AMBtuK1b4RNec1H430Ldu5EwpHXHORwAvlf2B7vHM/TuLfttTnzQGcHzq7VmvsQLvR4CowJpqUR+/swYfBTsbUO8mzpJ4gZkpgyr9725p6E3vBeA4waJNbcCxAl3vLUVONhPrwnq3m7TH/mFaSL8Mk99uneqRWMY4GkhZB67cguVTF1rOvNkTBjgiFVU0lNuvMP2qdShuQeL1UPqzqqv3EU+gbuKp8FLX2MTcCak+dpeH9teNV7GlbnezN+J27w3ogvnJ+ESAOEppmRnTyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ykri7yQ25qO73uS7j1m8iVjXexcIRtSVjCRGsw619EM=;
 b=dttYpPyX95zSYuy3GSfrZtxd6FIV9TQ5sr7kXKN+2X7xBV4SRbwS1Yel1dKPpBdEQ/1oEhS77Y3z0QbnepfoXGw2GtP95oqfnIybSYLBTXyqNaLq8OsKHl88IdwQ2cIxIXSwY3t6GO9jWLsp9Oy02gbGcR6Lbe5jMT47SoW2p0VqBb4FV4yDrjJApykflU+OC89S0xkEJsLXkiHukOJClEflpW6BQPkfuK7fSldDxreA4xIvf49CC/Yf4EGUj1dERVa71cwj38OmWycg3FT7kNZYJzkQJQv8hGqXgLdBJ/F9P55wPOgNvGEbPSwyMNP8K5QjAReFmAHvdQkpQWHmkA==
Received: from TYZPR03MB5743.apcprd03.prod.outlook.com (2603:1096:400:74::7)
 by KL1PR03MB7456.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 02:37:24 +0000
Received: from TYZPR03MB5743.apcprd03.prod.outlook.com
 ([fe80::7f51:5771:90c4:8c40]) by TYZPR03MB5743.apcprd03.prod.outlook.com
 ([fe80::7f51:5771:90c4:8c40%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 02:37:24 +0000
Message-ID: <6d6bdca5-a9bb-48a5-8283-30ebc3af881f@amlogic.com>
Date: Thu, 10 Dec 2026 10:37:21 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] i3c: master: svc: fix clock balance when runtime PM is
 enabled
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Frank Li <Frank.Li@nxp.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Clark Wang <xiaoning.wang@nxp.com>, Jun Li <jun.li@nxp.com>,
 linux-i3c@lists.infradead.org, imx@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261207-i3c-bug-fix-v1-1-01a303d92417@amlogic.com>
 <axmO4HPrw0578Pkh@lizhi-Precision-Tower-5810>
Content-Language: en-GB
From: Junyi Zhao <junyi.zhao@amlogic.com>
In-Reply-To: <axmO4HPrw0578Pkh@lizhi-Precision-Tower-5810>
X-ClientProxiedBy: SEYPR04CA0029.apcprd04.prod.outlook.com
 (2603:1096:101:2ae::12) To TYZPR03MB5743.apcprd03.prod.outlook.com
 (2603:1096:400:74::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB5743:EE_|KL1PR03MB7456:EE_
X-MS-PublicTrafficType: Email
client-request-id: f235bad2-5291-4876-8a59-d3b100e90ab8
request-id: 38e90555-9b24-4ce3-ce5b-08df56668596
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|22082099003|10067099003|261102123227099003|261009223027099003|261021121427099003|261009221227099003|261026140227099003|261028144727099003|261022105027099003|18002099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: HPAT6QX6Z9XB7qha4ZCciq00D3CcxGV28T06UVpTWNHPIicAw5CyeQ6wj6y/8r0nl/QiwpGBX2UQ4grgA2w3+kLIARM0agWSzGDuD0EQqi/GWXVCO7sJLdfJdD+4h2zDQwMzJVV/i4NmV3R+3qf0/nMBkItREYey1+Z3AP+QPXjU25sZz5hW2z9eP5B6LD0SM2Brso9eEYYfLkskkK+ZgatksJPhvn0YSwn1ZZxs9iojZFyRzYxk+Gl/TsSl4erxOma/WZgHEL9XgJmvkgNsZO/OBzg3ikDsn8k0hz2iLmQQf7DO87vuZoz7TsidmxIcEHjzTxBZCtDv9az+q8fYePRAiGvvcpVFKMMwKNM4URxgapve6uX5qDi8h0p3maH2/Rc1ZFOqhiUYNQHgr3fJ9BQw5ZdMbdYp8PL5j5/YO54/5c313CzAHTSdvXHLoH2Z1z5GMmlu6sBwt97s7d7bfH9o+5geqm1j75z9Z5L0OSe2YmHQm1ysRyRrroiq2M68BvUsWXHHNAX8TbiEy9p9AgVNHyPO7dSaa3EKJK6Y/+iOSwBXkSeVePKa1ZFfTDJtLoNuh3VopBHGUmwNnfI/H9tOyexmUtas6sR/bMqIa6yqrVE0CVSWdVyctMvjLahxiBeSqkFV7L4HXzKrJntkzOLNbsjzE3bpYQsetijckek=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(22082099003)(10067099003)(261102123227099003)(261009223027099003)(261021121427099003)(261009221227099003)(261026140227099003)(261028144727099003)(261022105027099003)(18002099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dlIxbWk4QVVpMjR1a0RzR3Jmb0lBREVlaG5IZWlCdDA2TlpMTzVkd0FIeW5K?=
 =?utf-8?B?OCs3cW1tMFdJdkRrdlcxejRYWTAvajlDcmtsdnM4MEhqcmorM1NBcHhDcXR6?=
 =?utf-8?B?c2QwME44UURmZEd1VU9YMUtlSFcyNmdlMjNVUlV0VDF1a25wNDdrOTVoZXM3?=
 =?utf-8?B?VHlOTmF5ZHVFOVB6NE1rQ3pwOWlTNit6SUdVNWRYOWJyV1NNaHJTUHBPck9C?=
 =?utf-8?B?MVR5eFBuUHdPdEx3MzlJNHk0L1poTDBzZVVhTFlKOWdPOFlLRnV2dm0xaFVq?=
 =?utf-8?B?Z3dMb28rWVAwUmFteldlaUoxK2kyeXZxeGF3Vm44ZXFpWWNFMmVSYVVZV1Bp?=
 =?utf-8?B?SFhXWVhxTlZxazB3dm9lNW5MM2lFQXIyTm5nanNtSEwwUlU4cG8rM2xNdEl0?=
 =?utf-8?B?aHQ3ZDZBelR6ZU1qL2VhVGtqd2hCZ3RKTFRiczA4SEdjWTdhYnhjd2s0Nkxx?=
 =?utf-8?B?eWtuMlMwTnJ3bHFCbG5paWtXQkVSVEFmWU0zNzF4SG0rNnhnRlBzYWRCNzFQ?=
 =?utf-8?B?R29Jb0lCVFY4YXNBTUdUTUVwK1BGRFpiajlGbkg5MFlFNXAvMXZTVVM2alZQ?=
 =?utf-8?B?SEVsMXUvVE95cWZuUTU1eWtydlJLdlM1REtIMWFkK2RaUlEwN3JvT2EyS2FY?=
 =?utf-8?B?MWk1aXp2UFVsMFlCZFdNTHY4ckMvS2Q1cDRreG5WeEZ2RVE4VDBMdjg1TjNH?=
 =?utf-8?B?V0hsVDJLcFAvYnFRb3hNVUNJQ2wvc3haZGhQVWlLdFFLQ0ttdGJreDAwV3hF?=
 =?utf-8?B?L2FpMDhuZ2xNRnltYUFTQlRMV29XSHJvT2lobG9pSWx0aUVweUQ1bmZ2elhG?=
 =?utf-8?B?UzBrcUFZVTN0NUZ0SjRkdXZ1L2UySW5zT1R2b2gwT2RhZ25FYnhEdkZkNTB5?=
 =?utf-8?B?SnJ6VUVSRnlyRlAwN0x4TWVtODJxTkJuMWw2ZFJkYk5GTEg3QkYvM1diZFNi?=
 =?utf-8?B?aXo1WFhTSnZMb2p4eEt3MDdSZXFrbUxmS0ZYMVJFbS84KzA1eDlJTjFNVDMv?=
 =?utf-8?B?aTk2YU1SZDBRNXRQM1ZsaDR1RzRuVzNlRmZYZUpoQ1hUazAwUzNLdGhEbXFt?=
 =?utf-8?B?RmZoZC9HV2xvRnErTm9xc243TXV5YjhsYm9mNVJtMnl6bDFuZjNZcWFONVBt?=
 =?utf-8?B?MldOTUxjR0lWTTMvVXNDTzBNWlN3bWhkdkhLbUI0VHo1b3BHY3RUQ3RuWFRq?=
 =?utf-8?B?SStMZ0JRMTVoZGxHTlJHSXhOdGFUSlBqengvZnNrN3o0TVlUYk5NWFQ1NjRW?=
 =?utf-8?B?d3J3SDcvN0xnUjlzc1daY2VNMndFb3FFTjNId0p6Ym5teU55d1Qwd3NzSkI5?=
 =?utf-8?B?d0FmQS8zOVBBTFFUK3psVWcvRENYcGlLc2p3VzBpaXFlaGtiMldJRXNYdWtU?=
 =?utf-8?B?dmhRWE5OZkxFN2tXeElhVHRrMjREQllhV0NIMGprVk1IRFdHTXFITXZyVFBl?=
 =?utf-8?B?VWlSdmlyb2dsR2UvQmlsV0VTcFBuTWU1TW5CRVhaOElQelJHcnFxeGIxakRr?=
 =?utf-8?B?d1ZYdHBrMG1EbVAxNER5NkxucTY2cnZDeEVkbWhuRzJ1VzN0ODBlWCt2RnFF?=
 =?utf-8?B?ajJlUXFrYThGMUFHb2pLVTgrbUtselplRWFYY2pFMUlpaVFoT01sLzZPeEJp?=
 =?utf-8?B?L3dSSTFHMGt3c2I5dVEvZVVoQVBiejNUYmU5UDdPWnlzKy9IbmVNdDN2RzlP?=
 =?utf-8?B?Z3M2VmxCNnJRejdCTDFTQ1FmWmRkZS9ROFRiWVBQQW1MYTRvUEhKZ1hKMEk3?=
 =?utf-8?B?UG01dFFhNldqNHZlaHpFNU5EbS83QzRHQXhvN2ZXYmlDd2dJaTJNNGRFNGtx?=
 =?utf-8?B?bGh6bTZlTW5MdndTUmtXNk1OckszdzhraFpvWkhoTy9hWW1PRWVtT0o3dnJu?=
 =?utf-8?B?QlZOU2VhU3lQK041T0llUEVZZkswRWNTY0tyY0owakpHRFZsOWJ6aFZVQnBy?=
 =?utf-8?B?ZDJJYnd5K2pWUHhNa1lMUHcybU9YZUtHeDBWekFNa21pVTFYU2F0Mk10aEhU?=
 =?utf-8?B?TExqM3ZjTmlENERtclZydFgzazZWUnhGNGFxVlZFd3JVRzF3U0NZVWwvUnlo?=
 =?utf-8?B?NFowV2hMek4wdXR1WEh0endhSGhwTjJFYVBIcEgrQis1eCsvZlFhbmttRmVS?=
 =?utf-8?B?eVovY1NrYU92cEV2WWdNNTZNRHhQQWcwWThtaFJ1VnBDUXlMOGhKUDZHUTZE?=
 =?utf-8?B?M3pycXFLNzB6bXRybGowVCtnRWZmSXE2R0JhTUVISWdRNG5vNTNSNjZUMDFW?=
 =?utf-8?B?ZVl2Zno0OXNiRFhSV3ZkWlRrN1NqYitpMHhmR0RCdHlvOVZ6RlRjZFhMODhH?=
 =?utf-8?B?eldrN1JOYTR1ek5zL29NSEtFeDJhQlZpTEp2NFhhQWw4UW4yQTNRUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38e90555-9b24-4ce3-ce5b-08df56668596
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB5743.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 02:37:24.0665
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qZOOC9p95NC0BT/dd6voFK+yWZvImeOUrhmxcD5AojkeXnL2C0qR6dEOglAvaJzxtqkQPfyGpHXIATJ7fiAwIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR03MB7456
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_183737_376630_B77E5D47 
X-CRM114-Status: GOOD (  16.69  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgZnJhbmssCiAgIE9L77yMIGRyb3AgdGhpcyBwYXRjaC4gdGhhbmtzIGZvciB0aGUgcmV2aWV3
LgoKT24gMTAvMTIvMjAyNiAwMToyNCwgRnJhbmsgTGkgd3JvdGU6Cj4gWyBFWFRFUk5BTCBFTUFJ
TCBdCj4gCj4gT24gTW9uLCBEZWMgMDcsIDIwMjYgYXQgMDU6MjM6NDRQTSArMDgwMCwgSnVueWkg
WmhhbyB3cm90ZToKPj4gVGhlIGNsb2NrcyBhcmUgZW5hYmxlZCBieSBjbGtfYnVsa19wcmVwYXJl
X2VuYWJsZSgpIGluIHByb2JlKCkgYW5kIGFyZQo+PiBvbmx5IHJlbGVhc2VkIGJ5IHRoZSBydW50
aW1lIFBNIHN1c3BlbmQgY2FsbGJhY2suIEhvd2V2ZXIsIHRoZSBydW50aW1lCj4+IFBNIGNhbGxi
YWNrcyBtYXkgbmV2ZXIgaGF2ZSBydW4gYmVmb3JlIHRoZSBkcml2ZXIgaXMgcmVtb3ZlZCwgZS5n
LiB3aGVuCj4+IENPTkZJR19QTSBpcyBkaXNhYmxlZCBvciBydW50aW1lIFBNIGlzIGZvcmJpZGRl
biB2aWEgc3lzZnMsIGxlYXZpbmcgdGhlCj4+IGNsb2NrcyBwcmVwYXJlZCBhbmQgZW5hYmxlZCBh
ZnRlciB0aGUgZHJpdmVyIGlzIGdvbmUuCj4+Cj4+IENoZWNrIHRoZSBydW50aW1lIFBNIHN0YXR1
cyBpbiB0aGUgcmVtb3ZlIHBhdGg6IGlmIHRoZSBkZXZpY2UgaXMgc3RpbGwKPj4gYWN0aXZlLCBk
aXNhYmxlIGFuZCB1bnByZXBhcmUgdGhlIGNsb2Nrcy4KPj4KPj4gRml4ZXM6IDA1YmUyM2VmNzhm
NyAoImkzYzogbWFzdGVyOiBzdmM6IGFkZCBydW50aW1lIHBtIHN1cHBvcnQiKQo+PiBTaWduZWQt
b2ZmLWJ5OiBKdW55aSBaaGFvIDxqdW55aS56aGFvQGFtbG9naWMuY29tPgo+PiAtLS0KPiAKPiBz
dmMncyBydW50aW1lIHBtIG5lZWQgcmV3b3JrLCBhbmQgc2FzaGtpbyByZXBvcnQgb3RoZXIgcHJv
YmxlbXMgYWxzby4KPiBybSBpM2MgYnVzIGlzIGxlc3MgcG9zc2libGUgYXQgYWN0dWFsIHN5c3Rl
bS4gSXQgaXMgbm90IHdvcnRoIHRvIGZpeCBpdAo+IG5vdy4KPiAKPiBGcmFuawo+IAo+PiAgIGRy
aXZlcnMvaTNjL21hc3Rlci9zdmMtaTNjLW1hc3Rlci5jIHwgNyArKysrKysrCj4+ICAgMSBmaWxl
IGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKQo+Pgo+PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9pM2Mv
bWFzdGVyL3N2Yy1pM2MtbWFzdGVyLmMgYi9kcml2ZXJzL2kzYy9tYXN0ZXIvc3ZjLWkzYy1tYXN0
ZXIuYwo+PiBpbmRleCAzNjU5NjlmYmJkOTIuLjU5OTRlNWE0MzAxNSAxMDA2NDQKPj4gLS0tIGEv
ZHJpdmVycy9pM2MvbWFzdGVyL3N2Yy1pM2MtbWFzdGVyLmMKPj4gKysrIGIvZHJpdmVycy9pM2Mv
bWFzdGVyL3N2Yy1pM2MtbWFzdGVyLmMKPj4gQEAgLTIxNjcsNiArMjE2NywxMyBAQCBzdGF0aWMg
dm9pZCBzdmNfaTNjX21hc3Rlcl9yZW1vdmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikK
Pj4gICAgICAgIGkzY19tYXN0ZXJfdW5yZWdpc3RlcigmbWFzdGVyLT5iYXNlKTsKPj4KPj4gICAg
ICAgIHBtX3J1bnRpbWVfZGlzYWJsZSgmcGRldi0+ZGV2KTsKPj4gKyAgICAgLyoKPj4gKyAgICAg
ICogUnVudGltZSBzdXNwZW5kIG1heSBuZXZlciBoYXZlIHJ1biBiZWZvcmUgcmVtb3ZlIChlLmcu
IENPTkZJR19QTQo+PiArICAgICAgKiBkaXNhYmxlZCBvciBydW50aW1lIFBNIGZvcmJpZGRlbiB2
aWEgc3lzZnMpLCBzbyBiYWxhbmNlIHRoZQo+PiArICAgICAgKiBjbGtfYnVsa19wcmVwYXJlX2Vu
YWJsZSgpIGZyb20gcHJvYmUgaGVyZS4KPj4gKyAgICAgICovCj4+ICsgICAgIGlmICghcG1fcnVu
dGltZV9zdGF0dXNfc3VzcGVuZGVkKCZwZGV2LT5kZXYpKQo+PiArICAgICAgICAgICAgIGNsa19i
dWxrX2Rpc2FibGVfdW5wcmVwYXJlKG1hc3Rlci0+bnVtX2Nsa3MsIG1hc3Rlci0+Y2xrcyk7Cj4+
ICAgfQo+Pgo+PiAgIHN0YXRpYyB2b2lkIHN2Y19pM2Nfc2F2ZV9yZWdzKHN0cnVjdCBzdmNfaTNj
X21hc3RlciAqbWFzdGVyKQo+Pgo+PiAtLS0KPj4gYmFzZS1jb21taXQ6IDdlMGNlZjBkY2JlMGM1
NjFmMDllOGJiYjk1MDYxN2FjMzZmYjdkY2IKPj4gY2hhbmdlLWlkOiAyMDI2MTIwNy1pM2MtYnVn
LWZpeC05YzRjMmQ0YmFmOGMKPj4KPj4gQmVzdCByZWdhcmRzLAo+PiAtLQo+PiBKdW55aSBaaGFv
IDxqdW55aS56aGFvQGFtbG9naWMuY29tPgo+PgoKCi0tIApsaW51eC1pM2MgbWFpbGluZyBsaXN0
CmxpbnV4LWkzY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtaTNjCg==

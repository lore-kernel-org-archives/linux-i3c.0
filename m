Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A33B606A31D
	for <linux-i3c@archiver.kernel.org>; Fri, 18 Dec 2026 04:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fS+sqlcT;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=u3Zq00Dz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tG5WgZ2aYwMROsnCGQ0VaQk2eLqQFEvqewusBnvfc14=; b=fS+sqlcTW1VmBk2lUlBEJApuu2
	PReHMPzm3Dy34oXPPmb0d5WDVgDbtgcktZh2LB8i7Q40VXu6yuAsqps8XbYKP9C4wLWm54DqWIsPt
	mRvBJy+lBRiXarRWobeZc6nbNBxODUxnSwSlbFoKG5lsaRNfuxw5YjwDQL+q08JTUaqkiHQHRbttV
	2WGoArDOk+iYyREnFJ1++fSAnR1hoaX8MBRQeSMw+XyGmdTKT2vgAX11zibiWrNw2mFAoKP3rTlZA
	VWFDIupHBcmH2L/Pva4qFtgpRcDr++/mBlfDXr+qyquUWjpm2qtH6PlxT9uq38P0lYXXnKIFfKQw9
	KbUEFMDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePCw-000000019Oq-3SsU;
	Fri, 18 Dec 2026 04:04:38 +0000
Received: from mail-northcentralusazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c105::7] helo=CH4PR04CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePCs-000000019OC-28D4
	for linux-i3c@lists.infradead.org;
	Fri, 18 Dec 2026 04:04:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bjVla5FNrOY3IP4c3D7yS0WzY8A+xKjbRbAoCijh8jkr4xuK/hsJHeXML+3XTvyldXVmi+pC9YeOqGb0YDQmU6LbRYsUEWGjIbmmb+Q8g+94arBoikDzdGocILcuq5bO4zDC3hgQdeM2dxlZKNZYf1Gkd8ELJIyXQEf4ipCs+dE/YqPtmgk6LyTnHqHCyA7TNkpTzF1oYbim+GTN57TEc+I6NOpdh6Y79dacbJG8MqEBGmU38qO8DddshdMAydcgCFDaLN3zARSS9Ld/JwN+UdldEuJT4Pu7fX6Zj+D7na6OFY5KCSSv86Z+YM3OkaBuJZphfsVE0GOlfotex8i4ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CfTkwNCKt7RtoXyjIXyrdg3ZluvZa3ZezKkYXQ5Q2dg=;
 b=hOzYaMCfPvk9qNBO4nRYEVJEVhUVc76Hs8CZgDIJcO/LhE3ODj7WUZ2zbcd4ms0OpLuIOdsUgUAWFoCu71f4xN/NVH6wuJ7OhoDBleYAlIviIOReh5YAZDQDGgLH0I+VFG61NQO09eaFBOmpFBBcdIoSxKONATLv3ZkYdwknOx8KiZ4TGG3LFLGCiG5udUBlVuWnNHQjj+0sOddRBeoLW/+D5PtJ9qtT8ki6buxzihGiRG6YHOC5Uajz77fjBNRB9FXGerNHKCSW36EIsYLXAS87IuHWVfQnMUZvXiXktWSCMKkm4GbY0b6PI+LBM0tN+abl7SL5jmIuwUXemVxZgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CfTkwNCKt7RtoXyjIXyrdg3ZluvZa3ZezKkYXQ5Q2dg=;
 b=u3Zq00Dz2TkuZZolE78brjk7de/5W4LM7fVnZVUMQksqtbED4Yn1uNqPkXGOjhHpKGgnEJRNM/K0faumg4zTF58WG1Cv6zKBmMr6FLvFiij9rUnLTt7rC8Ab1JEGMrPcLbTCu9Hp/oF1tf+6k1suva3f3+0Za+CP5CRODsPTnSo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB6942.namprd12.prod.outlook.com (2603:10b6:a03:449::13)
 by FT1PR12MB689230.namprd12.prod.outlook.com (2603:10b6:170:c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Fri, 18 Dec
 2026 04:04:25 +0000
Received: from SJ0PR12MB6942.namprd12.prod.outlook.com
 ([fe80::20d8:2aab:1836:8d69]) by SJ0PR12MB6942.namprd12.prod.outlook.com
 ([fe80::20d8:2aab:1836:8d69%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 04:04:25 +0000
Message-ID: <b588ddb9-6ca0-4d64-b7c1-a47aa1a72d0a@amd.com>
Date: Fri, 18 Dec 2026 09:34:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/2] i3c: master: amd: Add IBI and hot-join support
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
 linux-kernel@vger.kernel.org, michal.simek@amd.com, git@amd.com,
 Shubham Patil <shubhamsanjay.patil@amd.com>
References: <20261217114818.3323126-1-shubhamsanjay.patil@amd.com>
 <ayPOMDc0P65UKvj0@ninjato>
Content-Language: en-US
From: "Patil, Shubham Sanjay" <shubpati@amd.com>
In-Reply-To: <ayPOMDc0P65UKvj0@ninjato>
X-ClientProxiedBy: MA5P287CA0068.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b3::16) To SJ0PR12MB6942.namprd12.prod.outlook.com
 (2603:10b6:a03:449::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR12MB6942:EE_|FT1PR12MB689230:EE_
X-MS-Office365-Filtering-Correlation-Id: eacdbedd-bb9a-4b61-24fa-08df5cbc0111
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: RPkfPg0IyOUaE625THJzdb+kKUHebJsTIoShpIZOa2/Y1PckgN1Tck1WFk1mvSr0/aurPyeXrpdVGyuEyLNxCXx1CE0MV+WAIz46woEjbajfDZKPv7NZM7GgLQE7doc3oDtQcS2CpUwxlgk9p9jPyB1oQ8ZZ10gB+fvNClllb284PFeN8/8M6HAqwUF7SBkeiD2qu8MhIiM6cJb10iLh6ZnSLfUwTWsHr2yvtj9ZYya5VIjMgeHmr6/n1c4QBYa5kvIUCX/bZfgHdvPa4EL1Gbgq2s64ZbUE68DbuazrcVPtulwgUySmrRgpK8Fx1BNjkL/QxqJbXpcm1tfPWnMd/qIZDRjmnEqHQU3SpUGgq0mkaFB/lVIVSAEt479IutBYEdb/ZShZ2DBGGmeqdEPaGPX33As1sq8/yNUZX+UblbIF/6diJrKlOOBrN0f756NrYi7qUmdOATEwNX0JqhfaIJm9S5KB/++pdk1nybSXhLLDIsPWyyIW1m9rhdLMPFDmij7ubnv7pJs0C2Mo+64hHKsQPutVuusXHGl/5TGNh6gKrYBnaSEtvcVWWresThNx4Su3AUBzCmtd7MIQpOfr+fGSs8cdA80sUQceumgKyz5XWd1BazecnWhlBbxWcwfo5Osk91546k/0Xfd2k6AGrGjEtjjPgTpsK5JtQClBOX4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR12MB6942.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N0p5OW9ObVRJK2JVenNaTzI1TTUxZDFyL2ptcE4wNVErMWFvUzZwZ3hvMytj?=
 =?utf-8?B?MDFaL01uVWZYWTFCVHBhNTlUOFNGNjF0ZzBSamp5ajBBRTYrUHBSV3NMUm1a?=
 =?utf-8?B?OGozVUoxYjZWcit0NlFMNnNIdnFkZVRPQXF0ZDc3NnVXRlBUVFJNTUExekU0?=
 =?utf-8?B?U0RBcEtCRGRBZkVpbmI1cmRmQXNoT2JoYncrOXRVVEI4dFF2Zy9OWWRMOFFW?=
 =?utf-8?B?cUZ6TXJVMSsxeUNoVzB2TnRjNE1TVEhwME9wUU5ZSGs5S0pYQnowR0FONkdY?=
 =?utf-8?B?UWtVZEhaQy9qalYzZW1aNnNSWHdmMzMzamozSGk0OSsxKzZLZG9YMnVXVkg3?=
 =?utf-8?B?U3V5djJzOGFOMUJBVkQrWTJ1M05kVFp0L2dSY1JuQXUvZU52anlvTXdWdjVS?=
 =?utf-8?B?aVdnK2x4RWpvc2laRXBvY3RmbE1JcmlsL3ppbEE2eDZHU2tpUzRMelBldWZx?=
 =?utf-8?B?WkNyVkg5N3E2RVpoQVNXSFZOMHVDZ0ZDQXRkVytpL1JrUVU0ektscFhDRXNl?=
 =?utf-8?B?b3c3VTlaWStHWDFnaUQ5T1M2UUlLOG1wT1laNjhNbGthbHR2NzVRRENmalhH?=
 =?utf-8?B?dnBvUDlBbXVmdUxGZmVNd0NzdStaWUNUMkE0L2RxYm9FRzBIT01oSjVLN2M3?=
 =?utf-8?B?bERMRXZqdkpCNDB1cDRPbmdqV0UvRkE4NHhTUXRDczRSc0ZVYlJ4UVZ0L3Nk?=
 =?utf-8?B?NkhnYTM3cThLTzUrVkkxNTB2dFZEbkpQU3hsV1hzR3pnRkVmMUdGTVZkT0x6?=
 =?utf-8?B?WGVCTFJZeTlxTTMzdXl3YnF5bkluaVhQQi9kS2JiWG4xK3Uyb1daYjR3QVJ0?=
 =?utf-8?B?NkVBellMdkphMXlhNzRkaEtrUUJCMmxQWVFtdkxGNk5abGZiL1NpVWM5Wndm?=
 =?utf-8?B?M0xvUitlSy9QOG5SSWtFN3RBTXFiZlBaY29Fb2JMTlZseWF4UC81OE43VEZP?=
 =?utf-8?B?VnN0Q1l5UDRSYkhoR3FabmlyUmtRNXJ4dlBWWWVocld2Qkh3Q2xDYU9HUDdB?=
 =?utf-8?B?Wmt2a2JyTDUxZzV1MzBDanYzc1RyR2VtQkI5amNWVEszWkh0MDU4YmRUMm9x?=
 =?utf-8?B?Z0dVS29aL1oyV2N2Y2pRRy9ocEZ4aTkzWXZIM2VoWDN2NklubmxRVG1NVUkz?=
 =?utf-8?B?RUU0SDZPcDhmd1RHZlVrWDFraklTNHlpTTZmdVEwSFVsNlM4eCtvdUxwRE4w?=
 =?utf-8?B?S1kxOHBBa2tieURRbU1PcSt3b3JzbHVNaFZGMXJsMmVzbHVXdVRNekR1TUZD?=
 =?utf-8?B?RVhBOFNoOHF4a3YvZHUrUkgwWFNyUzFlaFl6dnA1WDFnbHVIUUtKa3huZHRW?=
 =?utf-8?B?MG02aTNjL1kxaXhER2RDSWRSWGJzTDUxS1dnUDZ2WWtic1RyZlJJZi94TnBl?=
 =?utf-8?B?SUtPenAxSTh0Mmo3VUdRU3lxL2Y0VUI5VVBaaXBtclY5UW1JNW5ONktPblYy?=
 =?utf-8?B?eS81bkkvWUhGT0p3YzJmZnMwaUZuZVJpQU9UaWtBOFp6aVZuNGVjSC9icVhG?=
 =?utf-8?B?eGlsT3hCRHhRUGhFTytuQ0dzK2w3QmJWc3duVkpPRHJHUEViSUlGV1VPLzZw?=
 =?utf-8?B?WTZ1YnByZldiRDQvSzhXbGlrMlFQQnJOV0wxaUxQK052OXJlUGhtZVB4OGVu?=
 =?utf-8?B?SHNUZUJqdnZSOFZoVlc4WktDMnhSZ1RhN29Nc3RIMVRISHVBTzBpOE9vOGxL?=
 =?utf-8?B?Mm9kMCtWTXBWc2s1WUkxWGJ3NVFpVWhVYVNYRkhxL3Z2VlRpcEtvQTIyc2NV?=
 =?utf-8?B?YUh5U0dJNU9wYWtQdFlrZzZiNDYyekNvR2poNTVBL0N1WUVOeG9LTHlYVFlD?=
 =?utf-8?B?SGRsU2szdC93N1pEQ0RPUFJDMEZLSG96V21SUlF3WDBLOUhkWWJMK0k5ZTRX?=
 =?utf-8?B?Ym9CM2FTb2E2bHB1TFZEYzRnK0ljZTkvNTd1UGV5OU93UUh2VjRLK2luRFpy?=
 =?utf-8?B?RlVKYWFUZzhNTUdRcFoxcm04WXJYejBUeHk1NFpQcTRIYU1IQllvZ0xwMkxZ?=
 =?utf-8?B?UUEvR0p1THJ2Vk9mVi9TejJmOEJ3Tkx6YmFVcXk3NzhnNU9NOGVLSUY3VXUr?=
 =?utf-8?B?alN4YlcyL3JGa2xxVDBWbnVTSXFVU3hCTXZxQnBnN0VzUUF6MGtpK1Q1Q004?=
 =?utf-8?B?c2tqZE5UTVI3bmMvZVBoZFVoeWxoaUViZTFLQkNsSm8vUWFTdnFBaFBSNUU4?=
 =?utf-8?B?eFdNVHdJcGtzdW4xeHQ2M0Rla29rSUdDVHRWNkxWeHNUdjhEMitHdXVPSkZY?=
 =?utf-8?B?bEtsaGZvT0FENTNMWFYvNWxLcW4yL1c2K0hyWjU3Q0drdGNpQTRIbTVGNFhW?=
 =?utf-8?B?ZkphOW15ejBsY2FXaFgyam9qbWVyS216U25TNTF1VDBtcFA3N1JIUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eacdbedd-bb9a-4b61-24fa-08df5cbc0111
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB6942.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 04:04:25.5636
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OJVSkyWVfTXIGytuBgZWFMnwO1cUT8CktQVZLcV1GLiTn9wxTaYY3T4PZ185salrrR1iWMnjRWV5TEOpR/qtGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB689230
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_200434_755010_0B4B20FB 
X-CRM114-Status: UNSURE (   8.42  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.1 (---)
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/2026 5:27 PM, Wolfram Sang wrote:
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
> 
> 
>> Patch 2 adds Hot-Join support through i3c_master_queue_hotjoin().
>> Hot-Join acknowledgment is disabled by default and can be enabled through
>> the I3C core's sysfs interface.
> 
> Out of curiosity: can you share with what target you tested HotJoin?
> I could only find one and would happily extend the list.

Tested with Prodigy as a slave device

Thanks,
Shubham


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

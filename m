Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF57606A32C
	for <linux-i3c@archiver.kernel.org>; Fri, 18 Dec 2026 04:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B0kO5Ejx;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BnShZ/uX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pw+q/0PYCW7qJYR4bLgLYRxVmHxltCcB8ZHVMn/5LW0=; b=B0kO5EjxMGv635HM9KW78cEcSJ
	+srLcwJAXsyQs/5m/cKrj/aCvfbBILq1AQq3UWI0EG0ViBXqcX/QakGKiO4EnPclUHua3UK5aUHQq
	O3srZAyIH4+rpWtqdcnH0Rj6lfAkn3c6AA+vFVIXj8HjXHkzHBUbcpPkp0Q47GV0wtNJNfAYRd+FM
	y/2MXlFzlKXTS6HXTl2tsITAMH9I4AYiEFYaYhF0ONPS1ydZC4WEasjOeBkyJ9GXtemT5Cv6i/SsR
	ThtjZdFTDfYqmbM1puw6Yufso8vpoqSUpO4D0SyjJGDFWIVsOEJhfmBi5i/cjp4QUFUdkvfyapX8u
	0IF909bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePQZ-00000001AAJ-05bQ;
	Fri, 18 Dec 2026 04:18:43 +0000
Received: from mail-eastus2azlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c110::3] helo=BN8PR05CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePQW-00000001A9V-1qm4
	for linux-i3c@lists.infradead.org;
	Fri, 18 Dec 2026 04:18:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a/nIo8Yywoqj9yNZf5SBOT4djg/1bGy8MQ45AXnBURJeidphJj+4HbZQWxzeVI6vWixPoewIHpD1IFd3WJtWpvmw4jz1D75+UBkeAx6G9h1+YzWX117AhF5+e7mqbPHK+/ASz09L1UW1Ld8lSy58+vgmQoBAWU/m82ZhkJbLwJOT6CPKwCeqhTUZNqPwrwvwM7hjVH8nVMdVEkHr95VlPbDiEPHcTdwpuQ5f5BEtgjnwzNSpc6lRthTmdLCtBe+M3lqGwVlCADOKTi+NCdBRDRjKpmSyeXNRMVJuGwdAL7LjxEwQnOGDg+ahYQbwJLT9v9aIguF2HizWBX8bZetxxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UkSdgUrna2gnnTPKF176Muk7k2XiXcag7wWxm+e86TE=;
 b=MkheJ0yKRYPZ6Nv6O2Wm5Lh3TS+odXIKqDbJ00RT6j5fEN5zlRflgvVfOUOYm1HNK+8/9rl/wVv4bgOJguJpg7j6/+YAo9qQ6Is4ldOj0csqmVqq4XRC24IE2tokio4Lh8S4IfEU8/ZQor3Y9VnrP7+2KP1WDGfjMlzMhhJYZWxKyE/ob5U32RvDIv8rXMb2z77J3z15jRbEnbMIH35dLYTbTcac4GeJOzANXSaMbM14CtSGibEZbSEuS/9yqRtpvYRiG2Ix5n475SVTd53PrueLo65q7612ECqjvmWh+DtcC/1q3xFB7Fbe3Jdww3EI/ZGUfXEYXe0nfSPeCYp03w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UkSdgUrna2gnnTPKF176Muk7k2XiXcag7wWxm+e86TE=;
 b=BnShZ/uXQ8eSzLkQtWlQbxdCAoCwMZausP2iqvcPLNHgUxg35ebpTEDdCBG04v3PO6l23NsyKME2h6kfjauGtk1oVKoe+l7phuk+ZVsDJHXl8FLr0NhFkiN7h6BSvz7QrrzlqPPYGAh4PC2cQtWqgAPxwnHsPuCI6aJ108kjxOE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB6942.namprd12.prod.outlook.com (2603:10b6:a03:449::13)
 by SA0PR12MB7480.namprd12.prod.outlook.com (2603:10b6:806:24b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 04:18:30 +0000
Received: from SJ0PR12MB6942.namprd12.prod.outlook.com
 ([fe80::20d8:2aab:1836:8d69]) by SJ0PR12MB6942.namprd12.prod.outlook.com
 ([fe80::20d8:2aab:1836:8d69%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 04:18:29 +0000
Message-ID: <de843669-32dc-4804-822a-b6611eb2bfe8@amd.com>
Date: Fri, 18 Dec 2026 09:48:24 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/2] i3c: master: amd: Add hot-join support
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
 linux-kernel@vger.kernel.org, michal.simek@amd.com, git@amd.com,
 Shubham Patil <shubhamsanjay.patil@amd.com>
References: <20261217114818.3323126-1-shubhamsanjay.patil@amd.com>
 <20261217114818.3323126-3-shubhamsanjay.patil@amd.com>
 <ayQJf4PrgqAfysQT@lizhi-Precision-Tower-5810>
Content-Language: en-US
From: "Patil, Shubham Sanjay" <shubpati@amd.com>
In-Reply-To: <ayQJf4PrgqAfysQT@lizhi-Precision-Tower-5810>
X-ClientProxiedBy: PN2PR01CA0026.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:25::31) To SJ0PR12MB6942.namprd12.prod.outlook.com
 (2603:10b6:a03:449::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR12MB6942:EE_|SA0PR12MB7480:EE_
X-MS-Office365-Filtering-Correlation-Id: ee1d5768-d96c-4f42-5332-08df5cbdf850
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|56012099006|5023799004|11063799006|4143699003|261009223027099003|261009221227099003|6133799003|3023799007|22082099003|18002099003|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4rqUQS/o7VgFQxf4JzN6DR9jCeh4mi4LtW5PfjVWmOTWsQDyk8qxthwB7o1PaQtd7C7RzckDK3fTE9aalzqzmT5TUAM+LqVUlVE+ExPmdwhk2jr3sucW+wtjl02EeNLZfDWolyQwS4G5vCNSTVEr0rZ4pg3Jh6fJ8d6ZXgtiI11d0LZvSTKlWgS206vE8A+KckffIOUSebDX1KxQWxCBaOSVAcFpg3/+ReqKBcx38m5IZ7XXxssP2EYCL3YRHqFqw59xYsFy9JiM15zo1ckzE2umNFMAdk+/DQ8tEMDkvNX70p8rS+hUG/k0m9bIVwTGy4Dd905wXRRXZT4KTMnkQWb9kLnHUZd2OWsELH4xtL2lJ1SQ70g8U5l8XTQoSZcPh8DHurnSIdWKqBzVH9ZHcW6qiYwn1kZ5vRkdiZXFKblMXxFGKgNdIPcvHoS+yrCwyPo+CRJavFjGhEWY/qm1+awoTxi2DxuDSq56zhDrat22dRZfvjDIafaKYjwQC6wkRKsC8C3kUK73Jy20Jq/067lUPy96yR4E+wUL4iQ16MaZ20OmOiAL3PwjOEkNhxIoyMJ7MZBP6rn+5qaT5XadHg+5fxExs09sjsTCv8VHLa3ym4LECXyXf1WxpZa6ZEVedOmU8w+hheq/8ANRJ0/3Z3ftshhSSoJHLVCef1Cgw3o=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR12MB6942.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(5023799004)(11063799006)(4143699003)(261009223027099003)(261009221227099003)(6133799003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZVNydjVhL2pLMEp5Q1dHOGMva2FrWUo2emFGOHNqRlR6VU43YVlGWGR2R0lF?=
 =?utf-8?B?TDg0dncxUmJMR2NqQlBqcnNFUms5VFNLVDNRQnBJSU56cjduQlJpbTNaU2xO?=
 =?utf-8?B?aWJKMEEweUUydlNCL01CeW1zTGtTeWEvck5jOWF6enNaVDZBZmtUOGVwY05W?=
 =?utf-8?B?N205ZzhmcHBYRTlYU2RoakhFTm4xZVdXenlvTHpaOHBxSkVSTTNKNEFzMHpn?=
 =?utf-8?B?cEI2dkVJb0Q4di8wSk94alhPNHVGcDFEcUZIdGp4dEZqbW1rVzFZdEJOL1F3?=
 =?utf-8?B?VDZyVlRnTlNCY2orRDRLQUYxdWxjSThoODlkd0plRlNaTGZ0UXFoR3VHM0JL?=
 =?utf-8?B?MDdSVE1SV1RKbVFLeUhmcnhsMnFQZUZaSFZhK0dLQkZEUW1qRE1kUjNCWFgr?=
 =?utf-8?B?RlkxSWh4cU96cEh3TjhnQjJSbGhDUlpJQ2dnVGZaOTU5YzNmZDQ0TDh2NzJ4?=
 =?utf-8?B?eTVteG5GeEp1cTY4WURYOU8zd3lLekVCYk9jM1o0NkFSakpKeGpZRkJMNHlO?=
 =?utf-8?B?b2RsUzJBMkpVOERvZ283S28vbk1JMnFyaFY1TW9wMnMxWEVrTnpoMFloNVJN?=
 =?utf-8?B?bzZuOGwxZGxuaU11ckxFTmsyU29nM25WQ3c3NVppZzhtSUswUy80dzZVdkg4?=
 =?utf-8?B?UDZoYncvdm9SU1ZNdWdYYUZTUDAyeFIvMks5NHBCTWt5QWxhOTJEb3lWT0RS?=
 =?utf-8?B?L2toUTlkMkN6c1dldzJXd3dWUzFCb2xISnJOUitnYWZweEhuTlI2N244QnBK?=
 =?utf-8?B?aFFlajJMcWE1Y283bk1QNWxiY1N4WEpmVXlhVEZubVRNaG1neWd2bjJEM2VG?=
 =?utf-8?B?MnZTWjVOM2pzSmJHWTVZOXltMFRnb3hwTmY2OHI1cFVncE5HZExHL3ZyUUNE?=
 =?utf-8?B?UnIrLzgxV2ttUFdiOUo2NDBHaUE3VXJnbmZBVzRTVTl3TGFHbEVyeTA0MXRn?=
 =?utf-8?B?K0dGSUxZUmZhNzFyZnliWEMyaXhLSVIyQkd0anNyOFB4aVRlUnlWdW1lL2Iw?=
 =?utf-8?B?SzlVQStZai9DSGd4eXRmaGs5V1JQWVhwSUk4N1FEanlLWkVIeHBjM2trUHR1?=
 =?utf-8?B?SnZKelJPUkp5dXhrZ0pkcmw1TTVJSkJnbTM0Z0JKUElvUDRrUWpIQnlOYng0?=
 =?utf-8?B?UWtuTUNFSXArWDRVVFIyalFRaVNDRGM1dllVV2wrVms3WndwNFA2T29zaFhs?=
 =?utf-8?B?ZmNnaUdhNkdrdzZZMHh3dGpJbUNlQ1dGZG9aRk5oYkxrcnZNRWt1dzZLVi80?=
 =?utf-8?B?eUVRNzZ3QmRVb2FybHV0M3YxUDJsTER0V2pidHR5NFNXcVVVTy9SWG52RlZM?=
 =?utf-8?B?dDU1ckxzQ1NxazlYQXJFU09wQTlzMGxsQlpXc1R2NEFYditES2J6eUllcCtK?=
 =?utf-8?B?bmMxc0lBZEE2cVA2NHVBRjVQaGs2bjVVMUJMbDRmYUVsdE52MmtXc1VGT3B2?=
 =?utf-8?B?RzFtdUxjdVlRVHZKZDlPd3NHU0dXWG5IVDg1Z3RSRVNSQTVmNVo5TnZzNG8w?=
 =?utf-8?B?WVpZY1B6dzYyNTZ2Wm5qVDdHbEtJcnpNTW10SDNIWFkzbThQR0J2OGlHb2lF?=
 =?utf-8?B?QTNKQXBEa2hUaTIwdDF4M2JxWlRmSUFieW1GdFFlOEw0c2IzN0J5N0ZBc3hs?=
 =?utf-8?B?b2xuZ3A4QTdsdVRlbDV4NDZMUk1nSk85YWl1NWVDelduYkdXODhwVXJ4Z09F?=
 =?utf-8?B?NHlMckQ2cEpSVWRWY0s4dG5pOHNld3lTc28vendkaU9XdStyUlgyRXFneU9K?=
 =?utf-8?B?WG9GVHZTcDQ2eEFlQTdZNS9Oam15UjdGZGFRRkpkZmcvMU4wanpEODg1N2Ji?=
 =?utf-8?B?bmNRZzI1VFVCdzdxL09MemxGa2R0TmJJdGpjaFRrZGE5SEl4NEovcHNQYnhz?=
 =?utf-8?B?NkZMWlJSZFpzN25wdXRtd1J6b0Z0WHhGRUN6QVM3M3BUMUloRG9yQnNZT3Ry?=
 =?utf-8?B?SmVWaXdUQlZ1RkVGT3ZST21VSGlTdVRGWHcxUnVSekhOa0pqaTJtVmtxMGRh?=
 =?utf-8?B?MWdod2FDNGVzOURhS3ZYNUxZdzBlM3NjNHRLMXpKUktmTmVtdFNPZmYzSytY?=
 =?utf-8?B?Ukc3OS82TExpSy9COEVCYjhBNlJWRjBFWU5ENUtLVVFzMi9uUTFBdDIzcVp1?=
 =?utf-8?B?TzUzc0xNWWFNVllnTXZFc3RUVWRhbGI0dkZYUWFIRXM4ZnhNVEpTT3JZMW50?=
 =?utf-8?B?WWVEWDZxWXFoSS9BbEY2M0VJdjZncG13NDh0MHNKd3VaZHJTSGM5ejg1bGpY?=
 =?utf-8?B?djlHeUZuc01JZFZtSjFNOURoTVRxcWFDMmNtSURoSVA5MUlLWVBCejlSWkU1?=
 =?utf-8?B?RC83VGVNdUNaN1BUcFJlbXViL2hKOGttS3dqcUxpUCszd2pVdnJOZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee1d5768-d96c-4f42-5332-08df5cbdf850
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB6942.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 04:18:29.6309
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mK1bGyfvf+NdN0/AUVo2nilsV6SNATMF64RJNa21N3uI/ULRwkGmHjeR/RieUHjx9CWsRUWG/ebOrCb8PvB7bA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB7480
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_201840_558003_3DACA92D 
X-CRM114-Status: GOOD (  25.20  )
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
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/2026 9:40 PM, Frank Li wrote:
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
> 
> 
> On Thu, Dec 17, 2026 at 05:18:18PM +0530, Shubham Patil wrote:
>> Add hot-join support for the AMD AXI I3C master controller.
>> By default, the hot-join acknowledgment is disabled. Users can use the
>> sysfs entry to enable it. A hot-join event is handed to the i3c core
>> with i3c_master_queue_hotjoin(), which runs DAA from the core workqueue
>> so the new device is enumerated.
>>
>> Register Hot-Join callbacks only when a controller interrupt is
>> available and the Hot-Join ACK-enable bit reads back as set.
>> Runtime enable/disable stays on the controller ops / sysfs.
>>
>> Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
>> ---
>> Changes in V6:
>> - Unmask the Hot-Join interrupt before enabling Hot-Join ACK. Disable
>>    ACK before masking the interrupt, so the controller only accepts
>>    requests while the interrupt is unmasked.
>>
>> Changes in V5:
>> - Detect Hot-Join support by writing the Hot-Join ACK-enable bit and
>>    reading it back. Register Hot-Join callbacks only when an IRQ is
>>    available and the bit reads back as 1.
>> - Update the commit desciption accordingly.
>>
>> Changes in V4:
>> - Probe "xlnx,hot-join-capable" again, matching the restored v2 binding.
>> - Update the commit desciption accordingly.
>>
>> Changes in V3:
>> - Probe "hot-join-capable" instead of the xlnx, property.
>> - Update the commit description accordingly.
>>
>> Changes in V2:
>> - Use the core's i3c_master_queue_hotjoin() instead of a private work
>>    item, and only queue when hj_capable is set; the core owns the work
>>    and cancels it on unregister.
>> - Update the commit description accordingly.
>> ---
>>   drivers/i3c/master/amd-i3c-master.c | 51 +++++++++++++++++++++++++----
>>   1 file changed, 44 insertions(+), 7 deletions(-)
>>
>> diff --git a/drivers/i3c/master/amd-i3c-master.c b/drivers/i3c/master/amd-i3c-master.c
>> index 6ae28f9740e7..3c769a67dc8a 100644
>> --- a/drivers/i3c/master/amd-i3c-master.c
>> +++ b/drivers/i3c/master/amd-i3c-master.c
>> @@ -56,10 +56,12 @@
>>   #define XI3C_CR_EN_MASK                              BIT(0)  /* Core Enable */
>>   #define XI3C_CR_RESUME_MASK                  BIT(2)  /* Core Resume */
>>   #define XI3C_CR_IBI_MASK                     BIT(3)  /* IBI ACK enable */
>> +#define XI3C_CR_HJ_MASK                              BIT(4)  /* Hot-Join ACK enable */
>>   #define XI3C_SR_RESP_NOT_EMPTY_MASK          BIT(4)  /* Resp Fifo not empty status mask */
>>   #define XI3C_SR_IBI_STS_MASK                 BIT(7)  /* IBI in progress */
>>   #define XI3C_RD_FIFO_NOT_EMPTY_MASK          BIT(15) /* Read Fifo not empty status mask */
>>   #define XI3C_INTR_IBI_MASK                   BIT(7)  /* IBI event (INTR status/enable) */
>> +#define XI3C_INTR_HJ_MASK                    BIT(8)  /* Hot-Join event */
>>
>>   #define XI3C_BCR_MASK                                GENMASK(23, 16)
>>   #define XI3C_DCR_MASK                                GENMASK(31, 24)
>> @@ -190,10 +192,11 @@ struct xi3c_xfer {
>>    *                been taken from the shared response FIFO. Guarded by @lock.
>>    * @xfer_resp: Response word claimed for the transfer in flight; valid while
>>    *          @xfer_resp_valid is set. Guarded by @lock.
>> - * @irq: Controller interrupt line, used for IBI events; 0 when the controller
>> - *    has none and runs in polling mode only.
>> + * @irq: Controller interrupt line, used for IBI/Hot-Join events; 0 when the
>> + *    controller has none and runs in polling mode only.
>>    * @ops: Controller ops handed to the framework, assembled at probe time from
>> - *    the base ops plus, when @irq is available, the IBI callbacks.
>> + *    the base ops plus the supported IBI and Hot-Join callbacks when
>> + *    @irq is available.
>>    * @ibi: In-Band Interrupt slot tracking.
>>    * @ibi.lock: Protects @ibi.slots against the IBI handler.
>>    * @ibi.slots: Per-device IBI registration, indexed by slot.
>> @@ -1268,14 +1271,15 @@ static void xi3c_master_bus_cleanup(struct i3c_master_controller *m)
>>        struct xi3c_master *master = to_xi3c_master(m);
>>
>>        /*
>> -      * Disarm all interrupt sources and the IBI ACK so the controller can't
>> -      * assert once disabled; reset the refcount that tracks them.
>> +      * Disarm the interrupts and the IBI/Hot-Join ACKs so nothing is left
>> +      * armed for a later bus_init(); reset the refcount that tracks them.
>>         */
>>        scoped_guard(spinlock_irqsave, &master->reg_lock) {
>>                iowrite32(0, master->membase + XI3C_INTR_FE_OFFSET);
>>                iowrite32(0, master->membase + XI3C_INTR_RE_OFFSET);
>>                iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) &
>> -                       ~XI3C_CR_IBI_MASK, master->membase + XI3C_CR_OFFSET);
>> +                       ~(XI3C_CR_IBI_MASK | XI3C_CR_HJ_MASK),
>> +                       master->membase + XI3C_CR_OFFSET);
>>                master->ibi.enabled_count = 0;
>>        }
>>
>> @@ -1590,6 +1594,32 @@ static void xi3c_master_process_ibi(struct xi3c_master *master, u32 resp, u8 da)
>>                xi3c_master_resume(master);
>>   }
>>
>> +static int xi3c_master_enable_hotjoin(struct i3c_master_controller *m)
>> +{
>> +     struct xi3c_master *master = to_xi3c_master(m);
>> +
>> +     guard(spinlock_irqsave)(&master->reg_lock);
>> +     iowrite32(ioread32(master->membase + XI3C_INTR_RE_OFFSET) |
>> +               XI3C_INTR_HJ_MASK, master->membase + XI3C_INTR_RE_OFFSET);
>> +     iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) | XI3C_CR_HJ_MASK,
>> +               master->membase + XI3C_CR_OFFSET);
>> +
>> +     return 0;
>> +}
>> +
>> +static int xi3c_master_disable_hotjoin(struct i3c_master_controller *m)
>> +{
>> +     struct xi3c_master *master = to_xi3c_master(m);
>> +
>> +     guard(spinlock_irqsave)(&master->reg_lock);
>> +     iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) & ~XI3C_CR_HJ_MASK,
>> +               master->membase + XI3C_CR_OFFSET);
>> +     iowrite32(ioread32(master->membase + XI3C_INTR_RE_OFFSET) &
>> +               ~XI3C_INTR_HJ_MASK, master->membase + XI3C_INTR_RE_OFFSET);
>> +
>> +     return 0;
>> +}
>> +
>>   static irqreturn_t xi3c_master_irq_handler(int irq, void *dev_id)
>>   {
>>        struct xi3c_master *master = dev_id;
>> @@ -1610,6 +1640,9 @@ static irqreturn_t xi3c_master_irq_handler(int irq, void *dev_id)
>>                        xi3c_master_handle_ibi(master);
>>        }
>>
>> +     if (status & XI3C_INTR_HJ_MASK)
>> +             i3c_master_queue_hotjoin(&master->base);
>> +
>>        return IRQ_HANDLED;
>>   }
>>
>> @@ -1632,6 +1665,10 @@ static void xi3c_master_init_event_ops(struct xi3c_master *master, u32 caps)
>>                master->ops.disable_ibi = xi3c_master_disable_ibi;
>>                master->ops.recycle_ibi_slot = xi3c_master_recycle_ibi_slot;
>>        }
>> +     if (caps & XI3C_CR_HJ_MASK) {
>> +             master->ops.enable_hotjoin = xi3c_master_enable_hotjoin;
>> +             master->ops.disable_hotjoin = xi3c_master_disable_hotjoin;
>> +     }
>>   }
>>
>>   static int xi3c_master_probe(struct platform_device *pdev)
>> @@ -1690,7 +1727,7 @@ static int xi3c_master_probe(struct platform_device *pdev)
>>                                             "Failed to request IRQ\n");
>>
>>                /* With the core disabled, read back which ACK bits exist. */
>> -             iowrite32(XI3C_CR_IBI_MASK,
>> +             iowrite32(XI3C_CR_HJ_MASK | XI3C_CR_IBI_MASK,
>>                          master->membase + XI3C_CR_OFFSET);
> 
> Did you set i3c_master_controller::hotjoin to true? if not, framework
> think your controller don't support hj.
> 
> Frank

The driver leaves master->hotjoin false at probe so Hot-Join starts 
disabled. It registers both Hot-Join callbacks when an IRQ is available 
and the ACK bit reads back as set. i3c_set_hotjoin() checks those 
callbacks and sets master->hotjoin to true after a successful enable 
through sysfs.

Thanks,
Shubham


> 
>>                caps = ioread32(master->membase + XI3C_CR_OFFSET);
>>                iowrite32(0, master->membase + XI3C_CR_OFFSET);
>> --
>> 2.34.1
>>


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2149606A31D
	for <linux-i3c@archiver.kernel.org>; Tue, 15 Dec 2026 06:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ot5ZHpHy;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wDEkX3l7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ee8OEvmQPSi8hYHjf8A3DjTjVS3OkxITneK1E0CjX68=; b=Ot5ZHpHy5hOQl2d88S9VbelbJl
	Mho0px7Dt12+KLFu+fD+8w/39Nniux+D4qEM/kCrhtoq5z7IKmv6j/Sk6WXMmTDTzlVSiuMlA+OnX
	Kzsy+sUp0jY1m5VKkOfFfcVVx0EBfkBH2i7Lbq1jVH/i5LjkVUXU1TUi372rPP3QbEPWYSk/M9nny
	LsumtcPOAB8KJUHme5o+/4kH16HxyYYpSv/E0kbTDx1g5pqqy+SmS32jp5Lg6L24wd3v/gwwV3dzN
	bskLsdeg6s68bz4T9Nb6cluzECvlUxgIVmaiRhRwNPj6/2t0r5wJmckQMeXZbyR9g0MIXFxCH2HjF
	yyyPZmyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLyT-00000009ig7-2NH3;
	Tue, 15 Dec 2026 06:25:21 +0000
Received: from mail-northcentralusazon11013008.outbound.protection.outlook.com ([40.107.201.8] helo=CH4PR04CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLyP-00000009ifC-0R3k
	for linux-i3c@lists.infradead.org;
	Tue, 15 Dec 2026 06:25:19 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g0k5Kxwh39pjukuonDpvvyovbVpgFgwLkeLbTknEsXVz0JJXdsdLAywTlJkIuDBgQbfnYOHcqADfclnLhezF62EQAJoG4RiooC9hjeY1r3Nv5Cf7K0rHqOJFm+2+gtKNSqhbvi3CikM+XS0ZfHTe2x3lej7+5d/XN406wmk1uLyHIzfoWtd3RDqcxJiJYLaiRXB3/qmFhzQk2Ujrk81ED+WI4mjPPraspdfLkfXuxJPdCAEE57NNBMyE2cX5T6Xj4nASy/beMkvmjBsvkl4zx+dT6Y9gB2jOTpGOgUZlXvAvvhGfbjxR5EhYdiSTwz/9rwk5R3h/x86p3DIWu6tfxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lFZ79S3o+YddloE1ACBp6ORGkiVszJR4mfPbrNLhhXI=;
 b=KUAHpYTotdmFh613lWdLDYHKZF9h8knYUoKnFTs/2mRYoI/Or0FpOZhVSZOTGSepjVCGIrBnGCgfen/i3fvbzQ+frKC8oePYwamVYnWtT6lMUw3/pGWTKwdMzwzV1YdKK1D66ECj+bfBT4t0IOMgkhkcTx3J3RiMj/wixjDAkg4qfW7a90VZR9wnBm2WdDy0NuRYfFC1AKWTPU19agpBMYVc5ryry6fxS/kJVt3/HqUfmSBdlGWYJ7zXS4nYybH3Jeb/IroyjcLvQICV3UmdEB9GC0ifgaAaWA1zdHsfPnzuMUv9jZVRtBi8HJ9G/gEw6ZoDtaPBjYUcbG4ZuQO0MA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lFZ79S3o+YddloE1ACBp6ORGkiVszJR4mfPbrNLhhXI=;
 b=wDEkX3l7cF6DrHnS7YafRZW2ON01XkW6jhweYyIK9VzlUFbPFMQk2ym2u86c2oEghfplBorO8uKmKJeda2rvgfF5UTPpw3QMmGWnxeqfjha12m3mjKdCZdBmfGXqRtnNs+pD2s0mbpm1NniLnICepmAozXDiAM84uhI9ylZo8n0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB9733.namprd12.prod.outlook.com (2603:10b6:8:225::13)
 by PH8PR12MB6794.namprd12.prod.outlook.com (2603:10b6:510:1c5::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 06:25:10 +0000
Received: from DM4PR12MB9733.namprd12.prod.outlook.com
 ([fe80::aeaa:23b5:1d59:602c]) by DM4PR12MB9733.namprd12.prod.outlook.com
 ([fe80::aeaa:23b5:1d59:602c%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 06:25:10 +0000
Message-ID: <9d800a20-b2f6-4998-a8d0-7cf41a79806b@amd.com>
Date: Tue, 15 Dec 2026 11:55:01 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] i3c: mipi-i3c-hci: add Microchip quirk to set
 response buffer threshold
To: Manikandan.M@microchip.com, Frank.li@oss.nxp.com,
 Guruvendra.Punugupati@amd.com, Shyam-sundar.S-k@amd.com
Cc: alexandre.belloni@bootlin.com, Frank.Li@nxp.com, adrian.hunter@intel.com,
 Jm_Liao@asmedia.com.tw, Patrick_Yen@asmedia.com.tw,
 linux-kernel@vger.kernel.org, linux-i3c@lists.infradead.org
References: <20261204083449.933526-1-manikandan.m@microchip.com>
 <20261204083449.933526-4-manikandan.m@microchip.com>
 <axMjuCpig4vGZTzh@lizhi-Precision-Tower-5810>
 <fa3db99f-9605-42b4-86fc-6d3e762d12c1@microchip.com>
Content-Language: en-US
From: "M, Krishnamoorthi" <krishnamoorthi.m@amd.com>
In-Reply-To: <fa3db99f-9605-42b4-86fc-6d3e762d12c1@microchip.com>
X-ClientProxiedBy: MA5PR01CA0046.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d6::15) To DM4PR12MB9733.namprd12.prod.outlook.com
 (2603:10b6:8:225::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB9733:EE_|PH8PR12MB6794:EE_
X-MS-Office365-Filtering-Correlation-Id: fed80c91-2b6c-4af8-098d-08df5a742b6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|56012099006|11063799006|4143699003|18002099003|22082099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009221727099003|261009221227099003|261009223027099003|261009223327099003|261009220027099003|10067099003;
X-Microsoft-Antispam-Message-Info: WUEMtfZVTvirA1iAbl1q7F7P/+/ZDbWAKFo7Vefl7K0gXlCEgnXC5dIU+rcXw8QOxmrQ5hEaYV3sk/HrYSg5aN6+2hLHzdGtNGHqrfI0z/hUX4XJo0vMruEoLiGIWb61ENt8OEoe3YNABb1LpcSSAkm8M/9rUqC2saLoHOj2oBQXIX7kvIK/VCYBd1NUrMeixlgSYPkqUoJP61lGGCjU12RWWeHq0VL9odKxTZ6QwU2yzexjDzo924RupFijtkbj0UZsPVo36WhrYQeRpSjycOFMKpxt48I/8d8TIv7ij3+feVA5ID8ZJe5dza+qr5ZvHG1hLKo1DQDHP851fCldLXScwD5o+d5WoJ5Mq8OxHm/P60xjanNeMZ/kaizoYqJQ//8cclzEzXgCI6QKxzOu6xQtFCqADOIA6bknJyXIHqFwJY3TxQv5UjLKrEQWD0XEjQ3ra2Hv0K1emZlacAYFbu8lbhz6eKc6JbxYnEd7WmAv+rtdd034WNMlSFMhoPsTlZyaa7i+CH0xnZplUjcf0N8DjD1h4yDTEKoDJX8kOjeCGHtHdzEgBE3pQbzLjWqZfDQRWRNtXtlEnuRpAvO6xp6a19/c//BcAAFTz27qTGtACNtrAjkxj0znHt3fV1AsXOdxWMX5EcBSNwTmqeII7aID/u/oTnlhzwLpypZ6DJM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB9733.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009221727099003)(261009221227099003)(261009223027099003)(261009223327099003)(261009220027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bjVHa01FODduSnAvMHdyalBjUmNRRUxEVEpsVUVWY2ppUnVPdnU3TzIzQzlN?=
 =?utf-8?B?OHdkdHZGK1loVEtOVFhPTmJ0a0I3a2ZmQmcySVE0WW9mVVNhRXlQN2VrenVJ?=
 =?utf-8?B?UjFGMFllczVnWTFieFhsNjJodTg2bjJnUmJkb0JJMmszVlpETHVxNS8xWEp5?=
 =?utf-8?B?ODNPTFhETVU3dmF2YnlkZG42bElrU2dHOWtNbEVqTnRxNVNqMzhiWDB2NHZT?=
 =?utf-8?B?SExRaTdZbzBQUVdOems1ZkJmb1AxRSs3OVRDeXZwa0tXa2ZJS1ZRY053ekRa?=
 =?utf-8?B?bldtYjNab1p2Ny9iOGdUWklvclhWcDZDTDl4NU1wUXg2ak9VT1lCeGpUZUNB?=
 =?utf-8?B?TmNUZXpCMDBLL3FFd0IxYTB2bWxRMUpubGpHTVRnUjExeVJ5ZnMvMm1iYldX?=
 =?utf-8?B?eDZCZFdzZ0VkMU9NWHN1Ris4NW5mc0UrOW9pSkp6REt1MTExR1FndTgzcG1Z?=
 =?utf-8?B?bDE5TU02d2dTUGc3R2QvdUNQcFRseUl5MVV2N3JPM1dvdkRxNWZ1TEVUQmth?=
 =?utf-8?B?TTlVSjR0bUdZZ1hacnVNQ05XSWxNR3A1eFBqVzViVURrYUtiYTk1bDBKQlA5?=
 =?utf-8?B?QlR6QnBxSDlZUktrajhFd1J6OGpobFc2bkZoa2ZNa0FJUmlPUm5UOVA4dzVh?=
 =?utf-8?B?dnVRaGVhbEZyTkpZaGJIVW5Yd041RzZQQStSNzZlNWRwYnZPYnB2OE42aVJy?=
 =?utf-8?B?WDkzaTdQc3hYcUdsMDk2Yi9SUHZDYmE0aDVENjJUQkIwOFIrcUQvd1QraS9o?=
 =?utf-8?B?bFlHdkh3cHNvbFdKbTRpeHJIbGdnWkp3V0sxNndOS09QUnpyQUx0ZXdUZTZl?=
 =?utf-8?B?bURhTHdHSHh5Wm9JWFRSYjlVL3RkaGFKcGZMQitlTy9kZjRkSCtraUZiL3Bz?=
 =?utf-8?B?QTdJcVVaN1NlMGdkdVJGYzVFVGdQV2N1bFZ3NVRUc3pVWVFLSnBoZG5iK3pL?=
 =?utf-8?B?bFJZQWtMNlh1NWIzQXo4ajRZVkJFSEkwcW9lcDlyNlhHTnRZU01IM3lMb2Vx?=
 =?utf-8?B?TTR1djhOdEZ3eUFYK1l0bjU2RU05OVVGRUJTMUxTbmxEVEt1QXYzTXM5WUpW?=
 =?utf-8?B?MWFidm9aZ1BROE9TbENiZHFTbUJSUTlnYnpLWjRnM3kyRThmYzFib3JWN215?=
 =?utf-8?B?V1BuZXIvczU2RTIwRFFOWkk4S05DYUtFRmRhVk5ySE8vOGJFYkhIeGRKaU1B?=
 =?utf-8?B?VVdseFBNS28xZTlwVHJuTS8ya2FHTFUyMVRnakthQmRJVTgrK2Qrc3EwVlcz?=
 =?utf-8?B?SWRpNVZIUk9GSHZ5YSt1RGE1dklnVjN1R3dMY1RibTJHT0w0MUdQVy84dWow?=
 =?utf-8?B?NnRLK3QyemsvY0dobk9ZM2NpM0tmbzEvOVJQeGErKzM3ZVZKODFaZk5BdHc3?=
 =?utf-8?B?QUI0MnQreW9PSTZHOGxsaHVxRzlXQWZUaXFHMTQybUVVWE5ESVZsOFg3ZnFM?=
 =?utf-8?B?SWluZWpvd3B0YmxmaUlMR0lVMUdjaVZ1Nzg3R2JobUN1NVp5TklBK2UvWjFv?=
 =?utf-8?B?MnliMVRNL2RSK09CL1pwbVR6a2JIU1dwWnUxWTQrdDhMajNwUFZFcFFGZjZs?=
 =?utf-8?B?cDVGbnc1V0xMcEdGbCtTYjVXV0N6cjFmNFdqNHZyZWZQNmVjVkhiZTRhUFJ0?=
 =?utf-8?B?SDNscFZmZ1RGMW5iTXQ1T1ZFY3RkSHdZQWFYUy9MQU9aZUkrOTNEVG5weGdD?=
 =?utf-8?B?SFVKSWk3aFlPREh1eVU5NU5GR2hjR0JsUHp6YkxZS0tSVlZFVksybVd5VDY4?=
 =?utf-8?B?dEs5Q1N1NjlKVlpDR3FQOTFJVVZFK0RDUW4vNVNTY3pKc1IwZm9yemRaek03?=
 =?utf-8?B?YWJoM1JuMjZuUVg2NlZQWnU3TVpMQUQzaVd0SGZVWFdvcGswK1J6VklqQzNR?=
 =?utf-8?B?NmVWMWJURGpPM09VVm8rdmNmSlZianNzRHNUanYwVlM1dUVZcVBoaUVQTnNw?=
 =?utf-8?B?ZDRta3N6VjJpZVJWRjJUZUJMMlYxbi81ZldOL3NlTDdQNnpIeVpzMHBXaHo3?=
 =?utf-8?B?eHNqaFRuVllWMjRPMEw5blZ5bGc3MmY2RGszS253UmFMWitEOHZqL1BGbDVX?=
 =?utf-8?B?L3pjSFdRYnd1VlAxYStYd1hBM0dmMGFrUVVZM2hIMEZLbXdlYi9iM3IzVXlN?=
 =?utf-8?B?RHBKVmJtYnU4NmdCaXMxVkdDalkwN0xYYWJqSmgxNXRnRWk2akdUU0xOVUM2?=
 =?utf-8?B?dFo5bm92RzBicXFuaGlFdUorUGJSUmczNGpCLzUrbUd2VWUzNlJpS1kyTTBO?=
 =?utf-8?B?OUo0OTR2Q0dINFU5N1U3VTJsSmM2QmcyVnc1QllCUXhpdHB2cXR2U29pMEtx?=
 =?utf-8?B?VEF5eUN0aUZUSEFvbVVnNzFRUFRjR1cyUlljUUFucUhYbHFnZmUvQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fed80c91-2b6c-4af8-098d-08df5a742b6e
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB9733.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 06:25:10.2340
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qCjhU8nZ7Y+fC59Rz1RR0VsWPXm35rxAdu8zh0jy2VGhbh5WeTRfBX1THkvVWbZ7joquZO5nm00N8sGljqcbKA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6794
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_222517_215684_79E23B8C 
X-CRM114-Status: GOOD (  23.23  )
X-Spam-Score: -3.7 (---)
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,


On 12/10/2026 11:30 AM, Manikandan.M@microchip.com wrote:
> [Some people who received this message don't often get email from manikandan.m@microchip.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> Hi Frank,
> 
> On 12/5/26 2:04 AM, Frank Li wrote:
>> EXTERNAL EMAIL: Do not click links or open attachments unless you know the content is safe
>>
>> On Fri, Dec 04, 2026 at 02:04:49PM +0530, Manikandan Muralidharan wrote:
>>> The SAMA7D65 I3C controller interprets RESP_BUF_THLD in QUEUE_THLD_CTRL
>>> as N+1 entries, so the default threshold of 1 delays the response
>>> interrupt until two responses are queued. It must be set to 0 to get an
>>> interrupt after every transfer completion.
>>>
>>> Add HCI_QUIRK_MCHP_RESP_BUF_THLD and select the response threshold
>>> directly in __hci_pio_init(), so that the register and its cached copy
>>> stay consistent across IBI threshold updates, runtime resume and
>>> controller reset and restore.
>>>
>>> Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
>>> ---
>>>    drivers/i3c/master/mipi-i3c-hci/core.c | 2 +-
>>>    drivers/i3c/master/mipi-i3c-hci/hci.h  | 1 +
>>>    drivers/i3c/master/mipi-i3c-hci/pio.c  | 8 ++++++--
>>>    3 files changed, 8 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/drivers/i3c/master/mipi-i3c-hci/core.c b/drivers/i3c/master/mipi-i3c-hci/core.c
>>> index bc71871be2f0..159645b21362 100644
>>> --- a/drivers/i3c/master/mipi-i3c-hci/core.c
>>> +++ b/drivers/i3c/master/mipi-i3c-hci/core.c
>>> @@ -1284,7 +1284,7 @@ static const __maybe_unused struct of_device_id i3c_hci_of_match[] = {
>>>         { .compatible = "mipi-i3c-hci", },
>>>         { .compatible = "microchip,sama7d65-i3c-hci",
>>>           .data = (void *)(ulong)(HCI_QUIRK_PIO_MODE | HCI_QUIRK_MCHP_OD_PP_TIMING |
>>> -                               HCI_QUIRK_RESP_BUF_THLD) },
>>> +                               HCI_QUIRK_MCHP_RESP_BUF_THLD) },
>>
>> It worth to change to drvdata like
>>
>> struct
>> {
>>           u32 flags;
>>           int buf_thld;
>> }
>>
> 
> Sure, I will add a structure that carries the quirk flags and the
> response buffer threshold for all platforms.
> 
> This also addresses the point that the new quirk duplicates
> HCI_QUIRK_RESP_BUF_THLD. I propose to set the threshold to 0 for both
> AMDI5017 and microchip,sama7d65-i3c-hci, and to remove
> HCI_QUIRK_RESP_BUF_THLD and amd_set_resp_buf_thld(). Writing the value
> in __hci_pio_init() keeps QUEUE_THLD_CTRL and its cached copy in sync.
> 
> Shyam, Krishnamoorthi, Guruvendra,
> 
> Are you fine with removing HCI_QUIRK_RESP_BUF_THLD ?
> amd_set_resp_buf_thld() writes QUEUE_THLD_CTRL at the absolute offset
> 0xD0, which is only correct when the PIO section starts at 0xC0.
> __hci_pio_init() writes it through hci->PIO_regs, at the offset the
> controller reports in PIO_SECTION.
> 

Yes, I agree with removing HCI_QUIRK_RESP_BUF_THLD and 
amd_set_resp_buf_thld() in favor of platform-specific driver data.

Setting the response threshold in __hci_pio_init() uses the correct 
PIO-relative address and keeps pio->reg_queue_thresh consistent with the 
hardware, preventing subsequent IBI threshold updates from overwriting 
the response threshold.

We already have this change planned as part of our upcoming series, so 
your proposal aligns with that work.

Thanks,
Krishna



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

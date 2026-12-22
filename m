Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECEA2606A31A
	for <linux-i3c@archiver.kernel.org>; Tue, 22 Dec 2026 07:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hGlEFb5z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SFCP8Irn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:
	References:CC:To:Subject:Date:Message-ID:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=2Ake3lqbYME0EakSAvOprm69Fm4A9t8/O8Ge3umurk4=; b=hGlEFb5zVDc0AwHbVapliaNAHC
	MRImstAIAr+mJUsP2jzsLkbXSONLkEtw2QH6A7jx6ROuazEYCAl88Mh3Hu6u57v+WRkZlKMscmlrs
	0ID49rT5qkyQpxTpx3NhuV5kUd3/CfvphO4vSI/fmk9Zp1tryb1zugCIFD54KcWbs4HHvmIn3fTIw
	qy5eaWjcW65HSXjKUDySOmYD0sl/0GAAcgyR2/Dzl8/KMPm71/DLgDqq/A1ZbcAEsLfg4A+AOov3k
	7G24d0RUITFVpMkVYYlqIhCXkJKAZKBCaGsZJfoyZI/WMTmiqXZShE+7FCcxzbRofQLUEdCGqZ8qX
	CfwiqRbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuMe-00000009xW3-2haV;
	Tue, 22 Dec 2026 07:32:52 +0000
Received: from mgamail.intel.com ([198.175.65.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuMb-00000009xVT-215u
	for linux-i3c@lists.infradead.org;
	Tue, 22 Dec 2026 07:32:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797924769; x=1829460769;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=T6IrUfnMEor+92KknlbPy4kXUIwJraii4kkTJI8Doq0=;
  b=SFCP8IrnZ0iLZoK4VYyByN9fQSxAE7E2UYJHmoC087TM+yrd8uLZ8Tbp
   GrGlYRdWA+TNhhFWq1A+mLOZG+lQlUxUZvZFEsB+j/oa/Zwv0/frCeXCm
   YTUnyAggxT2sp5A8+28GsYh4TAWoWP6ECcbsPfc2LJjXmm07dKLosrCP4
   q3lm3tO/0TehpYuoiJSyfPxd5HfUqATtMILAQ4MpMsCWQ2dTHvQsfYeMy
   T5plf+JfCpcmdGdXrtDKKgiv9hWQXNgO09sdNgvJtHN9ae2TBjqUT9Qku
   SOLnaQXnT1EOp2naYK08Sx+DZtG2F+DZ/O7x/QUYdsTM2uQWbNyGXt8nX
   g==;
X-CSE-ConnectionGUID: NIxdB9SyRJOOEfvIrA69GA==
X-CSE-MsgGUID: pxCzIwveRly6/MDHq/f2+g==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6942291"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6942291"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 23:32:48 -0800
X-CSE-ConnectionGUID: G9Sx1/xWTOqm5u7jmOFXiA==
X-CSE-MsgGUID: gRXJhvIvQ4SInQMxzqD7ag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19525200"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 23:32:48 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 23:32:47 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 23:32:47 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.71) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 23:32:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wlqP7hJnhfaqdXsDjr0aj/X89vkcG31YvSgKp5HFA53MjJ74KMGmIWndv1F5+ras1g/Edb9ElbE2LNXrIrSLf+m/goxOy9z6oOXqqgugzw0aZa/QSachKvPus0G3ggQeUc9FyzwoG7b2eOoDHxBcZBlp1p0xCi+wzdIgyQMt+LuTyD7VmQJ2aFawymHRFNRoK13UChHd5WryCOAN3mb6fh/r1eZKPq1/3SyLX/cJTfvZ4Uh/ZxkR1/yK09Mq3B7/7Xti/UJss7l+yuvvI29fsgtBsIvMupgKEhz12V74K9Mi2DbbLKb9Hysbj/g4C+OthelKobTL3grayiV1cNr0xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T6IrUfnMEor+92KknlbPy4kXUIwJraii4kkTJI8Doq0=;
 b=c+xbRVflqhkElwuPQgLT7TQmiTP7wDCdi5ADRSxKJb+x59HGG6NuZayAD83ZR0bRCui95/bQLg4Ojy6earbJbc7L5Y2vFDzE7Nfnam3Fc5s8DkCN/zsHz1HgmRaExEuT8hlghthCTDVGImRlFg3gqYisb4zlUFv74Wxqn5d35xnv56suMALH4LTcQl2VBaO7y9F4WXEk/82HMQtib2iGwFZhdFZMV8ABK5VrdgiPO1JnlGCB5Bz32EFm+l5UUe8V/ERmLSSZU1gS94hMKqjlfJJk431Eos8LodW0lFJHAZuEqLuJNvAENGA6mo5iS+yBwU0sdZlhErFe0B5ZhspPaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by LV4PR11MB9516.namprd11.prod.outlook.com (2603:10b6:408:2dd::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 07:32:45 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 07:32:45 +0000
Message-ID: <ea70ce08-d80c-4aea-ad95-74d2b4e448d5@intel.com>
Date: Tue, 22 Dec 2026 09:32:41 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: i3c: IBI handlers and system suspend
To: Sam Agazaryan <samagazaryan@google.com>
CC: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>, Bart Van Assche <bvanassche@acm.org>,
	<linux-i3c@lists.infradead.org>
References: <20261221213552.3823273-1-samagazaryan@google.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261221213552.3823273-1-samagazaryan@google.com>
X-ClientProxiedBy: DB9PR01CA0030.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::35) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|LV4PR11MB9516:EE_
X-MS-Office365-Filtering-Correlation-Id: 61c7fbe4-484e-4867-cf32-08df5ffdc570
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10067099003|261009223027099003|18002099003|22082099003|261028144727099003|261022075727099003|261021123027099003|261022105027099003|261022115727099003|261026140227099003|261021121427099003|261026121527099003|5023799004|11063799006|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info: wsixQOgjo8q1sFJdMBoxyY+lCebGOVXfR2F/aAFucR7du2PaXeP5aW8YKLBeJdee89krAOEMEAtsBzSjbe6/mKWdbRpD+GdgG/LYyY4ktRb3v1DGwX1pUTRpo2QEThYJNC5m91ZFNNd4zpLOYzEJYQ5Dli/T7Fec+7Xz1fTqhXmtkRFFmUrJarYWfkvmMvbvVie5F4mMX0MzdKeqfXWwZRQiG84ion50glz1/0XskURQ9S2/lbyfAsFhjTCdU77tHUMiKOeh11kSbeBjdtcgr75HHRUoNM4bQe5Q+vkvMHD8hyEbpEoVTSYdTK2z0ziFj3Buu5qkFkGWnk/juyWOfLZrY4K2Va0WnSbCbDzskTTxa0xXVDTwjWl0ZBhNjGgUZ6b4nC9RV0herhkAKrCQipnAkOTLrtyJWGKFyGZRcz/zW2Wy1Ak8iEfdn1kGK9AJM6gzgr19nhdMZrbVzNSdD7zJ3SqmksPa15itHtP9BIbY0WKa0BXBYWvM53exhaxfqQQSlsFcQ+IQAXVsmE2SJ+13hkzGH4ZnPn3MfAV2XRCxIY2zbADnT928oCYufOkrugApk62pcKPUiO7JpJ0DlONwhge9V68QRwRgvXVfO9KJQQFArL94GDaKBzvj1SxA
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10067099003)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(261021123027099003)(261022105027099003)(261022115727099003)(261026140227099003)(261021121427099003)(261026121527099003)(5023799004)(11063799006)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ek9uOUI2blJMRVRyOW00UmRLM3NsQ0xQNzkzY2Q0TTNsUXNhd1J4RU1wUWNP?=
 =?utf-8?B?Umh5Qjlic1FYdWFJWm1QUzNiMmhBVUtJbGt0eXZzNTZlaG1PTENjVlZ3UVY0?=
 =?utf-8?B?eVpvb3JPZUMxSnNzaWlncWVZcDZEbW1jT0pxQ0JQVENlVXJMVUdiRURXVUc2?=
 =?utf-8?B?STRTMTVOVXBaUG1WaE85djhRUGdncElSdkZmTnhQUVIxUThvVjJraHB6cFNO?=
 =?utf-8?B?cWFkRm81MkpEVHg0Q1RkeXFxeGRpQ2hheGp3YU0vYlNSNTlVSjlWQzdUN1ZU?=
 =?utf-8?B?bXJxYVdwZFppOUdZbFYrdDJDZWlSZTJwSnI3NWlUVitSc1JVUDdXTTBiSm9h?=
 =?utf-8?B?ZzluRkl1NFdTZjhKSG56eW54MlBnTDZMM0xKZXBzdHRvKzM0c3FWZ1FnajdK?=
 =?utf-8?B?ZGFNMzMrNDVHRHpLbURnNGgwUjllQ0MxV1VBNTdiK28xWlZ1aldjQ3hRNUND?=
 =?utf-8?B?VGowc0Q1Skw2elFwTzFLQThFZFBSYTRGTm5ickRUOFBhWExldjRkZWlGeFFK?=
 =?utf-8?B?SnBnSlVtd2VCS3Y1d2pUbSt4TUd6ZThYbkdPTklyQkNpV2tvSFllaGtVZjVS?=
 =?utf-8?B?dk5FMDVNTFpIZDFaR0wrMC9iMUhUQ2RJTnJvK2xIbXZDRVlWUE53citPN3ZZ?=
 =?utf-8?B?NUk0ZUtaeHZnQi9wd05JTG83Y1lGcksvZDhoYWMrVEhhV2E4UFVZTFdvMFR0?=
 =?utf-8?B?RmRQaUZVTTFFem4zeWQ3bXIzVnF6VHRTKzVpRDZqOHgwdUhZcy9pcmVoWUlT?=
 =?utf-8?B?TVFOMC9RNFk0TTRDajA2eTBVT1Jqd3ZoekZDTDFnU2dMVGxUMjAvNVZPMGF6?=
 =?utf-8?B?UXZGc3gwTStYWldnQ3k3WEMzdDkvU1hSdWUzZmJoaFJNd0M1eUtqdmdWVXVh?=
 =?utf-8?B?Z05MUEwzMWJjVWQzU2dneXp2Tm1URGlMRmJiSWI0M0wxZGFELzE1NkVEOTdG?=
 =?utf-8?B?OUE2U1BkRWJJOGtBWmNXc2lScVhOVGNvNVRvOGtOVUNtUEkwU2Vnc205ejJK?=
 =?utf-8?B?YmdIZ1U0R0kyMDNFeTR4Y2w0bytRZGRNcEM1aXZxWXFaQjROYzJLWUJIMGNi?=
 =?utf-8?B?ZHhoOW5iYzVJNytxb291TnE1b296cWxjSFUyMisvbXkrbDI3dytoYXVLMnF5?=
 =?utf-8?B?ZXcwTU16WWVKL01mL3JDV21JNnNvTFEwMVF4YnZVSDBpQjlRaTZOeldRcHFF?=
 =?utf-8?B?aHBVTzBLSjBJZVNsYUhoaTZLdlBVTWpDK3FrWmVRa3VlY2pLYmpoTG5QUVBr?=
 =?utf-8?B?K3ZCZ1Fia3V3Wk9lbWJFLzluaTBNT3dkNHMzSFFrem9Vd2dTejh2VWVuTVN4?=
 =?utf-8?B?N2hKWk5EaVdMb3c3clArS0EvbzZtSU9GN1MvQVNLMlU0T3VGbVh4QklLS2Z6?=
 =?utf-8?B?T0VaendOZzJwRG1udVoxd2JIUEhid0l2ZjN6akRPTUR3aGFNSmQxV1dkZnZC?=
 =?utf-8?B?Ty9Rbld0dmlMcEdiRzkzbWR6ak1HdnVRd1RKVnN6RS9aVEdYVU5TK3Ftc0li?=
 =?utf-8?B?NzdoLzFNMVlrZ01UOVpDcUQ3dGlFSkdWTStmTHpqS1pUcGw0STBPdTNTYUsr?=
 =?utf-8?B?clF4dnVMa2NTdnd5N1ozMmdUYytaU1lqbWg4MGtZZFhmYUFiU0szUnNjM1N6?=
 =?utf-8?B?QloxUXVXK0lVblpHM3FhckMzNmppWk0vallWb0VGaHFZeUVXL2JsZWg1VnZi?=
 =?utf-8?B?d3VINzJ6eUxrSUdmRGtqLzZGTGRmTVQvV3VZd01DSGpvU1I0bk95d0V0bXRq?=
 =?utf-8?B?cUVVaHdlNDhyU1RjQUNMUGRiL0VTRDJ0NU1JUXg5Z0JCbm5GR1FGVE5jVTBD?=
 =?utf-8?B?ckVzSE5YQjBYYkdhRjFmTFZjcFZoTFpsdVJHM3p1d3lRVXRWMGRjRHJDSzNQ?=
 =?utf-8?B?eXJ1WFJPQ1d1VStVNzVwNWVrT1FvVEFyNm83aGRLNzkwbkVDN3N5SHJrUlNj?=
 =?utf-8?B?Zm8ybTh0cUR4Y3U5S1VOMjR0cXpKdWkxRWluZGs3a0g1ODA5c1VDL1RZaFp2?=
 =?utf-8?B?UUdWbkZmdEVoeGFpdlVEOWYrYzgzazJidDVlOVE1QVNWa1dXdlFWd0hEdzRT?=
 =?utf-8?B?SXhNSityL3RoM1o0U2szVTNCN2lKVnNnZ1B3NDB5T2tXUTFoWDMwaWlWSzJX?=
 =?utf-8?B?VmdiNGJaNmJjRHR2czdHMlJSWkRGVlBvaVJuVHNRQmlVUDhsZXRSbDhLVWQ1?=
 =?utf-8?B?OE5tSExxdThhTk50Nkl2L1pTMTZhQmN6empWeFRCK285UzZIQmdnK0VDTXJk?=
 =?utf-8?B?QVVsSDkyOVhEQ0ZXMjRkNTkwQUVqaHJHU2FCNEpraS8wT25Dc1BScWJDa2Rr?=
 =?utf-8?B?Uk1TLzNoelNEOHJlNmdMc3JnQlVva2xMUWN1Z2JhNktFN1gxVnpIQkUvYmZ0?=
 =?utf-8?Q?54q6gzU6wvSmEpwg=3D?=
X-Exchange-RoutingPolicyChecked: C3FQDSoN9TWqK69mHMd7r+HefAQg4qdsegAHD/E2LTtuxKbyuOoGYEbNjrTZzHK4w4x9HB5r+v0Qu30g27jf7cjbfhqNCLir03cIZ0kdV4ob07LzUZ1skcCRqZOTFBhX/ScrvrOFmmPrt5MlMo82y119J47ka3jpban6rLT5mHxe91794WZVZeE0sh4ga7+daL9xhi3r3bLgqaQIPweGv9XcwYNj1wYxSnibKkb1vhBvgdUdJkGNUXskbg+OJwzs/KcvZpA9yk0wNvhTf/wzI22ATxKp4nawOrLgoNQI2i5tWAw5DKUYVJ5aaNN+26vcTJOYGaoor9dYpoGJjV1rnQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 61c7fbe4-484e-4867-cf32-08df5ffdc570
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 07:32:45.5704
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XJf1Ua30qF9CJOL+i9Tf4hCmDOeewY9A0cDf+Xkmb4bi5p0nPrkHYplzG9CahLWSbrbaAuRtWej7AXszahMsbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV4PR11MB9516
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_233249_681242_7ACE6A12 
X-CRM114-Status: GOOD (  26.18  )
X-Spam-Score: -5.3 (-----)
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21/12/2026 23:35, Sam Agazaryan wrote:
> Hi Adrian,
> 
> While reviewing my IBI teardown series [1], Sashiko pointed out that
> IBI handlers run on a per-device workqueue that is not freezable, so a
> handler queued just before system suspend can still run after its
> controller has suspended. Before I write anything, I'd like your view,
> since you made master->wq freezable for Hot-Join in commit 527756cb9ebb
> ("i3c: master: Make hot-join workqueue freezable to block hot-join
> during suspend").
> 
> What can go wrong: a target raises an IBI while the system suspends.
> The controller queues it on the device's IBI workqueue, and the handler
> runs while devices are suspending, or on resume before its controller
> has resumed. If the handler starts a transfer, as mctp-i3c does, the
> transfer reaches a suspended controller. With runtime PM in the
> controller driver that probably just fails, but a controller without
> it may touch powered-down hardware.
> 
> Making the IBI workqueues WQ_FREEZABLE, like master->wq, would hold
> queued handlers until the system has resumed, which also seems right
> for wakeup IBIs on mipi-i3c-hci-pci. Two things worry me:
> 
> - i3c_dev_disable_ibi_locked() waits for queued IBIs to be handled. A
>   driver that disables IBIs from a system PM callback would wait
>   forever on a frozen workqueue. No in-tree driver does that today, as
>   far as I can see, but nothing prevents it.
> - Without my series, DAA on resume, which mipi-i3c-hci does, destroys
>   the IBI workqueue of a re-added device, and that would hang on a
>   frozen workqueue with queued work. With the series, DAA moves the
>   workqueue to the new descriptor and cancels queued work instead.
> 
> The options I can see:
> 
> 1. WQ_FREEZABLE, and document that IBIs must not be disabled or freed
>    from system PM callbacks.
> 2. A core helper that controller drivers call from their suspend
>    callback to stop IBI delivery and flush the IBI workqueues before
>    the hardware goes down.
> 3. Keep the workqueues as they are and have controller drivers reject
>    transfers while suspended.
> 
> Do you have a preference, or was there a reason to leave the IBI
> workqueues out of 527756cb9ebb? I'm happy to send a follow-up patch once
> we agree on the approach.
> 
> Thanks,
> Sam
> 
> [1] https://lore.kernel.org/all/20261221211120.3778774-1-samagazaryan@google.com/

Hot-Join WQ was made freezable to avoid creating devices while
suspending.  It is an issue I3C core has to deal with.

IBIs are a bit different.  I3C device suspend/resume is also
handled by the I3C device driver.  I do not have enough information
about what I3C device drivers might actually need.

Perhaps an I3C device driver needs to receive IBIs up until
its suspend callback.  It then puts the I3C device into a
low power state that no longer permits IBIs.  So then there
is no problem.

Alternatively, there could be drivers that would like IBIs
to be disabled.

Or drivers that would be fine with a freezable workqueue.

Is there a one-size-fits-all solution?  Or perhaps I3C
device drivers should tell the I3C core what they want?
Or the I3C core just provides helpers, and it is up to
I3C device drivers to use what they want?


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

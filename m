Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B41606A332
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 20:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oYaj3UNe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=BpmSdHIv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2uKsQ/BMOzZbhSG9ZjFPnmdaC+ug5hnhmpAhfHu0Onk=; b=oYaj3UNe9dPFg+LoMOnMhQDvtB
	1v7EIDzM8ebbXJ1+zO0YDT/Y8RpKIOPWkbo5Nk0QJFgx/DrAEIPExL8pKXGrKT9rcdNq6izviqw6M
	mJLWhkUcGuKYYCFT+aj5d2QS/6Yngh8FLDDyxL7AzkuoI70g3GSMkC/YO2L09FwRGMoZk/mGSxXnO
	vjNMmuXiEeusIv8uU7ZYzCH0GTPlMpW1kFxjLTzpxuIY2uOLaE7Vko5NGUb9GN6NM+hA3CR0f378/
	EAnnFK9MttVlAtwr9+Zz53a9ESrTs6tuzNvQR/p6bHBgCw5lYjtEG9W0ozJPoYlIO8OIfeBewRdGC
	MohXYhFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqqq-0000000CiT5-2EGU;
	Wed, 02 Dec 2026 20:22:52 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqqo-0000000CiSA-149s
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 20:22:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y7ztvHatp5hrpxoBqwgqvs+lkX8ZDNmd1vqwsBdg6G0nXYghRYMCysRmPfvUttYbxbKX5dBjx0n6tYP+D6pMgATPOk8nsXrvBbxp01VAKwjTpFkiS/iUZc0uqCm3N2ro31pD/CE/7L9o8DMeVQW8Z4lMQMVAZuR8QgeotqQcgq4RzN+FXHNfF8+idv3kZQYxtqSR9q6SEitr/sjR/O+ktlNaZwJg8pIXBcXmrd7XQoNtDoRnin5yN6FtxCQJzWMmXH7GMR2ehBMOXr3PKtsQZ5FokK00pH2WJK4la42TNryCDotrYMw9rzSjLb/2evwp+pbyHvwFDMwbVVlgiRj/Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mjJQBHe+jua8E/YXUjMgcPY3YwrfI9pX2wp4o47WCgg=;
 b=EfgsbC2ckF/4Gujy2lbHRHZ6XtGqj9g0ljiJCD7lA2F3gvR6ttQCQAKaFxVv+qzxGXGQsMZQsseV3hxgbtbUf/I/VBod+/aX/N81PVc4CBN8qPAGbD89RZYURfHYL6IQULXWzJWM3CtvgGUvT/hmS+pDqzkWpvwWqvjLtYPi9PMkyrjJczyOIBgVUTGYQUDgUpqrJ+g+O4wECH7/qXZiWQtY1daL3zpppqkdbDfteX5ZsdeRR+9dftEgrSPn0/Gg6qdGWgj4xpCCnpOwCCieMQwOnfqe8uqSy9lIJq+p/9u2bgT4JkrrZjuSOURMb4KBiUdGyUtIIY5S+sMJMerxkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mjJQBHe+jua8E/YXUjMgcPY3YwrfI9pX2wp4o47WCgg=;
 b=BpmSdHIvKjwfAANWEJIv02clYt6sMgwX3pHqz9YiJbOiSdMBikaobGecDLQeWTJPXGKeOWu/6IB/TzkGZkVhU+LocmQXTXtq5wq5+AeR9KH87C0H//6Ly8LM/HE5etA29WYC6WkMgNKQTKz5SVvCX5jrRqYjgcL144otaL1EU1LbhVQutOHAMh/2zEVLSZTqV+eKAypJMEp+xxT9UBClHvVDWowxbb0GabxGtWMXhYAusu2NkSFaaFX+Nh6MI/+bclZfFWIDeNxFhnMsQ0xbQJcZQJDxGYSNzX4krsAC2OY4YeRBE7mhScZYUuJWPde76Pww9vG9JHqOvEr0g9NBpw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMDPR04MB11651.eurprd04.prod.outlook.com (2603:10a6:20b:71c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 20:22:43 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:22:42 +0000
Date: Wed, 2 Dec 2026 15:22:37 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: sashiko-reviews@lists.linux.dev
Cc: Sam Agazaryan <samagazaryan@google.com>, linux-i3c@lists.infradead.org,
	Frank.Li@kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>
Subject: Re: [PATCH RFC 2/2] i3c: master: Preserve IBI workqueue across DAA
Message-ID: <axB-DeNEdWUY7opy@lizhi-Precision-Tower-5810>
References: <20261202022502.3661797-1-samagazaryan@google.com>
 <20261202022502.3661797-3-samagazaryan@google.com>
 <sashiko-outbox-244720@kernel.org>
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-244720@kernel.org>
X-ClientProxiedBy: CPBP307CA0015.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::9)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMDPR04MB11651:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ffb7610-2491-4f2a-0188-08df50b204c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|19092799006|23010399003|261009223027099003|56012099006|10067099003|11063799006|261028144727099003|261022105027099003|261026140227099003|261026121527099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: keR3i6z8N3iPZkbKrkRnEdCHDog098R5WdfOSHX7lE1qBrr+1fjgxHugdII6Cu+jdX/l7+3B+c3edQpCF3z6aZWUokwKPLZra50qCV0qqjxqnOyP2hJQ4vUj3HGgdqxxD1QTSAlvfXPVS7DWxt17VvOG7RlhlzD50lZoZKdX9IppQI6zPx6cuzbMADlqj+4DDwavx37nSCMM4ppLsYAytMIniUGP5ERL2VrNsYXVN7Z/fDaFNuvpFkEtTyvlU+o2Lv8bLXkze8IW8x2IsJSaJalMuSgZtrDouvPSzVDTA5FnJvM9sblKqhk+ddQqpnOM3wCJPbIP12Am8DSb+g8wQow5XA7wGYy0xIxXkKkSpvR+CTarcvjNUNQbgBvqlK+I7Drbb/CmYriFuDQydbljnNCin2AlqCvNRqfEL1Ivn01Q/nTa26PNUoCOKMq+o2ZIl3pxvA/3zA1grVtSjD6EWnCjQde1zkt14G1hpCImQ6Ew4GPBkt6CqWkB95J4jPYeJ7gCQpd3FnCshT9pI232yNiKbQUp59nA2KAufUlRa2frRfQ0YTxFySPJn22OyaM9dx6Rz9SUUr5tllV3ZhTz7RPBBdUOY5VrvM+nvKYU9yL3JacKTE0HdB1nY77+lBzxsnbdDU2/wLme0NrmP1thMUQzbM1jIZBhTLLw4OdBqdQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(19092799006)(23010399003)(261009223027099003)(56012099006)(10067099003)(11063799006)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OM7u+BSYSNuZ9Tpwr3fQKCB51x7r4A4OETcxu7zunhxLx7AL4aR91rPp4PNl?=
 =?us-ascii?Q?EbOJGu+dEdhfUSpw1JmDZKD+fcXPc932y5U71ZhVaYrVhVkpxfY8qlgj+5ZA?=
 =?us-ascii?Q?xFevV9fE/8MDu5a7EQou1Agj/JDtTiQb/iGP9zVT6Mwoi/IKBx0gUIuzFPAw?=
 =?us-ascii?Q?0KMplrnHyoB9/Tqd/iJvX42MrH32CkUtuMH6auQbRjbvI1HVUCeb+ur+4zC3?=
 =?us-ascii?Q?pyvNBdpDmZqYF2DkI/92CdxxnEDQmtCDjXfdGSJQkdSDUwTsCJKdVHoCl4aO?=
 =?us-ascii?Q?ZvmstfdTiop8PIdQp0/74l2ze/I0B92aWOKmQBmIiA0t9vB7SExXrNuwU1bi?=
 =?us-ascii?Q?60hBkGkpZopFjsfVnjKrz9h5oRT3cUzoJ0hxuxG6yoA6XRIcxuRjdKf7oSJC?=
 =?us-ascii?Q?/EPk3bt97n5RS8g3jjyCCKl/ikoM5psWk49FQqy7Om++2NC13FKHp24u88Cy?=
 =?us-ascii?Q?pLaQg40vHthM4RAKen7v0HV3qjvNMvjvsEihcLbM9jSFwFJJmyRZ/z28rpos?=
 =?us-ascii?Q?/YqaNSGA16pBlSWAwNKIKaYhkQDTtfUo5vlPoSPQQIMnvpfiyORV4HvNl+1C?=
 =?us-ascii?Q?0m9jKm2Zmxbg5wGXwUJ95dpzIIbeSjgdXGmoo85W92qoRkReho5jg3W+NNBC?=
 =?us-ascii?Q?nVQMr1/XamVLotmv+fv5hTRBZD2OsCMlioonbS72bcMEu+FZz1wpTZVdSqk8?=
 =?us-ascii?Q?BO8zvXqY0AwhFTTXV0d71cGuzRTF430BhkLug3Af20o3Q5vANs7H+Aa9/V40?=
 =?us-ascii?Q?EFCKAWi5Bh60ELN1Z9ZrJp4WHlTzItCg3VPaLnfd1RQ48La2gNkh1xB7RjZB?=
 =?us-ascii?Q?Zx2w9sE7zonHNcICp6xC+aWOukmGMqPK2FTN/+/fk3ALos0CqUd3qTp89TmM?=
 =?us-ascii?Q?1UxKf+7NryghyBrsBpkr0FLuXv7KGWclLkC0cBdhx64UlkJy4yTp8HzS+wfc?=
 =?us-ascii?Q?dGQTgis9BtxfOV2fh+m3LzqX8zsL2OAWHi8yB+Vu3G5CcfSOTO9DKwG5PB9X?=
 =?us-ascii?Q?yxu3XjcnsgF+JrlSAccEntC6RLQr3Tx+eYXXsaiydNht8mbDGmfwFIoOBQ0T?=
 =?us-ascii?Q?JpV06lakI8wr7EtLxmoNU78AbbUNTOtIMMcUiW7pZUHCrDkGzbjnicuNBHhF?=
 =?us-ascii?Q?qLLquLdOxKZiAX6cnRbjh+6n/wvRFu5LuSTzwOWvBvlkvnZ4ADGt7/oMulG+?=
 =?us-ascii?Q?097DKfx5MGd+cLi0Nvx3hTRTDMYKyA0/kgpNw/VTvDK7Xyq0Y5niug9FIfmk?=
 =?us-ascii?Q?R1M9EDClFKyKaSYf6cyvn63ucxAZlmuphWYrViBTwZ1tMi4q9hNlusAy6i2m?=
 =?us-ascii?Q?+YUPrNIUySYBhFQr8hlpmy8xaruzQSJdKpBRcZYvGRHod8Z1c7JGx8SFWJZH?=
 =?us-ascii?Q?MMOQnAZyLH4Up6F+uPVzE43BeMTJAarcNDgS2ggBR7xOb48/X9SAsGULLUqD?=
 =?us-ascii?Q?XOuJWTPLbrKU1noiuWzM1GKXqc0AyesrZzulHp6vIbHQJKg/K0ZyZy9CKtjn?=
 =?us-ascii?Q?qtZnO09yd2/Bn7m5Mw9iGYDSpAUiOy0AJuubey3WO/wLsDB7oCcgn24lJmiu?=
 =?us-ascii?Q?JHy+/QwKNIKK+SfwrdB7Y3SBVrmX3TFMOZCz/QEAkkPC6/9VgY5PgLnQy8lW?=
 =?us-ascii?Q?JC8orIyFFWzGbkXV6GxKzqzBDg0cgcQytCs+PM4Pajbq1gNH4eur+Q+tdUgm?=
 =?us-ascii?Q?kAjmxW8NxJC537ITHvvexq47/iqBdPFbly+GgyshikG4MBq6GiM5torenO1w?=
 =?us-ascii?Q?JY+r5dF8IzT/+D80tPfLDjobrvYrCAb5xL9pHdyvaCfXK/08kMLA?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ffb7610-2491-4f2a-0188-08df50b204c5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:22:42.4992
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hCSzvMSokbAZeCqGE6y1hGcby+/O6KV5TXXkBvXsL7Iy9+1g83630loPA/sAlg3DWaQ7DrOkcECJKKseV22LYedD282oeJSnsFTSFEK8Z0lJ/jhJagYAYwfZp0GIyMfB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR04MB11651
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_122250_299267_51E0D22F 
X-CRM114-Status: UNSURE (   6.87  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 02:48:19AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] i3c: master: use-after-free in i3c_generic_ibi_free_pool() on
>   checked-out slot
> - [Medium] i3c: master: UAF on async IBI wq teardown in
>   __i3c_master_add_i3c_dev_locked()
> --

Please these two issue

Frank

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC67B606A336
	for <linux-i3c@archiver.kernel.org>; Sun, 13 Dec 2026 10:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fT5kVgc9;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=SsGe0fh2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q889t/d3ynJyw8WzojtTGYYg+7CDJlcNqgigJu8X1oI=; b=fT5kVgc9r6sffAEY0/20Ygys/N
	eCaVdji8KfDLMNS36jDk2gfLQzfPjELgazeBXk+LYipLKeR5uECfmqzw1aySion7ytA4SFK6DQJ60
	HUFe5Xkffw0M+LkZ37d8Wr3gJPVt5Cld2cWzNYKwar1/zSl6bQiIo93Tt6zz6Mb23FrkV30yY0UK9
	KXCLuTMhZ3cJZnxl3nswVfZ44GkMvoIDiDRMKinuBcwcyFGcMY5zMLfTIsKQmXqTGeeemyvb5v22L
	Qb0WMbTwgRP2BilLaDSI9rqgf2yjqEcJ7lCMCK2xq1H8Ockt3LymErKuxFDQlEgX4J4PI8UawCkyh
	1u6/pxrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgbM-00000004Z4O-2y6i;
	Sun, 13 Dec 2026 10:14:44 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgbJ-00000004Z3H-3pg0
	for linux-i3c@lists.infradead.org;
	Sun, 13 Dec 2026 10:14:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pptf9Ckz4QIadPrUUr3xCTJDDhzUEGcVY40mbgy5+4ua8AJb8lxigZqQVrHm0TNid6/3KhhaisnmbJMqPXDB9jAYRInquAGbJEox4Gbrnn0Xp2tNZUGlfPD9aal02kMPiVMaq01Rt/zHn7p+lOysZbau0L6kYTykm9DzjptmJFlkBkohhB4dG+NVGIcE7jDo0FIxikCR7OKZh6Hhf4ywBIK81dvrI7JFd4oBwGDEdojpzUWfB9/m+X1UGwLas6XGN0jzpP3UnIH6PFAGTKxuZv2ORn+GNpmU6/i+TpwyKUbZyeq3sxAG2ukfWPDX8weXb84CAb1S+pqdjDEHE+hgCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JvkI0QgBTANvjdZzPDWP87/DScq9uy0QMOTa/jI0PEM=;
 b=u1mJ0c+1iReKi4t53mXZ+uLAprvDGdGAqFZrC3Gc/sUCBW5h3lkcwFnAiCx3ahUfLrwT6OiWVVtSSFqTuVK2jiT+EHn8Fb5XAvUv5jfz/iFUKe7RqP5nbSoUsyj7fQnsSvIPkcdGx8DQBF3e8yigFiZlM6uHmsU/gzqFLK4LhnW8UAgRfHtavZHHME6Ku7DyWErALyMmsXSYyXfuYoMao8sQlC/PNSNbhIvy2l95zpaXctigNJKn1R6XKy14QSDo8RFRD2eLSTDH6OuIVIw5LLKuOSqeUwBaBjD0UTuQ2crIWZe4SCcAwbJMtbWFgUjREEaVafH0i60UglTTD3RrjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JvkI0QgBTANvjdZzPDWP87/DScq9uy0QMOTa/jI0PEM=;
 b=SsGe0fh2tWkCmS9q9IF49oJS7GncHY27Mz5DbeesobZFy8pCRaTLz7o+sjV8j8/Fe+jnNajQ0X+O2ilq92XD/XgpGLOoRc7i96PbC4z3GtOFi4CNxnlryoxSOaV+cwHAk0xJBAHn+Mo8nloAkYQapmxhtxIC3iVhWAc8ulzHs4I=
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com (2603:10a6:800:212::5)
 by WAWPR83MB992616.EURPRD83.prod.outlook.com with HTTP via P2P; Sun, 13 Dec
 2026 10:14:34 +0000
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81]) by VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81%4]) with mapi id 15.21.0731.000; Sun, 13 Dec 2026
 10:14:34 +0000
From: Felix Marti <felix.marti@microsoft.com>
To: Sam Agazaryan <samagazaryan@google.com>
CC: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>, Boris Brezillon <bbrezillon@kernel.org>, Adrian Hunter
	<adrian.hunter@intel.com>, Jeremy Kerr <jk@codeconstruct.com.au>, Matt
 Johnston <matt@codeconstruct.com.au>, Bart Van Assche <bvanassche@acm.org>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/4] i3c: fix IBI slot/workqueue locking, Runtime PM
 balance, and unregister races
Thread-Topic: [PATCH 0/4] i3c: fix IBI slot/workqueue locking, Runtime PM
 balance, and unregister races
Thread-Index: AQHdiuq/gDFfQmH5iEGxIXQQ3QjtyQ==
Date: Sun, 13 Dec 2026 10:14:33 +0000
Message-ID: <VI0PR83MB0590F200D10FA769CC1187DCF2512@VI0PR83MB0590.EURPRD83.prod.outlook.com>
References: <20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com>
 <20261213021558.3413924-1-samagazaryan@google.com>
In-Reply-To: <20261213021558.3413924-1-samagazaryan@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: VI0PR83MB0590:EE_|WAWPR83MB992616:EE_
x-ms-publictraffictype: Email
client-request-id: 3ca1299d-fd2d-446f-abbd-3bc8cdfc19d7
request-id: e75c7314-12ea-48a4-5ab9-08df5901e2d0
x-ms-office365-filtering-correlation-id: e75c7314-12ea-48a4-5ab9-08df5901e2d0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|38070700021|11063799006|4143699003|56012099006|22082099003|18002099003|7146999003|10067099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003;
x-microsoft-antispam-message-info: DAcTJnp2C4Aoev1HU8gJhVRGamSbvMnWls7JCXbjmMvDPjN+GSAjfLNuyod0W1hPhwnC39EVx4gQYTBQf8V3SSMQERjUnS1lo/akHyP6ZdIWpUBqvG0j2479gbaC56RSUs+nLjYQqt/yaU/PJYIfWSsEwNYgoQXwkYbrJAn6zT9NDYArQdUEYuNjcXrfF4IN8/x2bwIbW0+Uy5m6Y9MprGI4i6yxvIeDdbAlyg/25PdT/FjWknq02qdk0AY+f6ZayVrOQ6yjDOWrI96zZj3LaBEFNjGPjDGlfvvIqjzWFtnSZS/kUL+CCt7Mp45kmPb29f93Xho6sRqfROyno+1L2FRLY0yJMjwmV2/GsKDTwmXIqidJ4nxxn9PMT1CTMROoFU40XhXEaftp6WCqNO4nG0lm7iNSplY8AwMgWz9oBBXF1urj17sFjAoPs3r1ukYi/LJ3xfscEDOytmDRmccEtcCjm4ZbrHZUzUcRw/vXttdqyte3lPny5B135CxEEDXvztJb8tD5vX9F5It+NbSyR2aJp2ri/6+Bet1IAzWooEwGARjC2R8mkTJZyLPV3G57PL7pr/zcjQf6F61xHwKlzdvr7loKUOEeHz6mOQcxj3QtB2Qe7ulziNTqN18PRVMib4A4IRbCH50LKkyM6BDO455NUEnBItzov5AGH4jqrhpVxkSXT4LoXCKDvG+tWG47p2WbcgbeH8voxzUiTbBxweLahx5kxvl4E6JIdsdcZh0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(38070700021)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(7146999003)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?nbdhKFyZj4wLGmyjXftH0QwDQm5ITxg8SOu+nDMt/hlqA9A1stt5JiO9Wi1S?=
 =?us-ascii?Q?jTPhi27vvBPWSgecrRJIO/rokfbVXiy4lTfQfz4aULMI9gORusLXMbUZmOw7?=
 =?us-ascii?Q?SfEiX0Khm4uhS+G4xdENRQ8R7KUPrCRFRc4dYA1+OqEZbTuybbwAfYZc6RUP?=
 =?us-ascii?Q?aZcN2DOeipqmEqhIvvkGT3Hkd6GCHdWE14LRhYLhEbnUnxB9OrFXjPuboJQH?=
 =?us-ascii?Q?GMkr+A15S1BHUtLpVILFLdo1piKsG61iRo3fs3roKegQgqq6JP0yces3g9Ef?=
 =?us-ascii?Q?ZFnj/vYyTYYDx07XQ85tWhnGOpGElCB49sVPkr6wYTwnH6mCtaXLGlWop69F?=
 =?us-ascii?Q?lTLiaLhp8fwZmtwMbTiPpVKEWHDSn441nTnTc358jldJjqP0viHb5rtokbNg?=
 =?us-ascii?Q?/O97S5fLgBh5ea+l7L77Xu1BcpC4KnWUKscGea2Azl2RKmSDC9GMlrAM3/uC?=
 =?us-ascii?Q?lF3swRZNMS3hTSLSSzycEvWTho6bB0H7j9YYCQSz9O4EzRB2ZsLKqWvJihS/?=
 =?us-ascii?Q?uTSXeLKm3tesaoKTbyQTiYxlOiVsykoDVASv3DdvYjHnW5XxaaBfrgmhHfTg?=
 =?us-ascii?Q?Dlx8nwLeEVbMOJkHGeOVvf/u2SD0yvSzu5nGqxlon7hr7npNYFtKFh7MM/tI?=
 =?us-ascii?Q?I4iMgMtxzMyf9Wq6Gw0LFBLP6eMznsJ+GgQ2kIUMMe3RHsAyWzhIEqpRFGar?=
 =?us-ascii?Q?SMoxaWaCY+X5F0TavzGJef1PAmq+ETQEPGS3jZ0buUoZ8HjWwiVbN9p94UHW?=
 =?us-ascii?Q?F/7SM+yTWayaL4wTRqCrZNescqt6v2kxCN5sg4EOS7sa27qqSoow5SXEdPeJ?=
 =?us-ascii?Q?XgaJqQiOICUEX1YM08Qpkiy4kt3YaCUP6Bb0B90n3iTJxDVtqAnm/WIy4hM2?=
 =?us-ascii?Q?EDb/V5XClHe3nE1t4lxxpZBz8n2ZekZiRc7cTgb2G4rZIuWjH7Kt4dsvDVkT?=
 =?us-ascii?Q?y/j2VVK7Rx41UyEQc8nnRRusKLawCt9+PEmCGrxlEfgi5R0c0dWQcTn2Dcgx?=
 =?us-ascii?Q?g9bGKL9Vi8t65hhCSIJde5vgI2QOo+QXIMzGg3+tlgngvXBJbvH71beGx27L?=
 =?us-ascii?Q?SpJrL8EgOSr8+X24FUDBr9PSzFSGql1Dm6T4UNH/RcS1q//1QFEPY5kv+Wgb?=
 =?us-ascii?Q?sXh8jaJeaoLBrljIsiF9fv9kOEYwtvkmhtPlOyZ7ieX2YlR149nf3QA1ocQO?=
 =?us-ascii?Q?EsvdihWOHoFasEKoZBqfP8xx6Mo1MOBbefKeEf+QgW30lBiA/ybGaEv4/ywn?=
 =?us-ascii?Q?gugKZaEUn4xUbJp7izrFN1tPnDIdV3uLTI/hLkqgrn1T2FF2uhfIUfV1yW08?=
 =?us-ascii?Q?xzA9XquBfyXBoG9iRb/nl3TvbKCyFbB+L+mX/+fKdNXdjYhMEygAySKwEM2J?=
 =?us-ascii?Q?qAW0PDnJsP4GD/DwMUpdiYxBtPj9uHIWzoXDG3OQfyK1RWGoZE6X0NF6tXKK?=
 =?us-ascii?Q?7p/zcovo+M+8QRlDlioLyi1lvUAn1J67l3E7WhZQvVe1aE9DYPtweE877W9f?=
 =?us-ascii?Q?0TLDorZcV9WTEmya6qXvx33ND/2/cLYYQeSAo6GtjQc/iqjdVWvsqi4ua7MX?=
 =?us-ascii?Q?Inu1a15i2c7SStyuYARtL+db4VOAHimYvEoymlo4tSZfA/rp0T/1krBBcML3?=
 =?us-ascii?Q?ZVUTH1IarGGq9P6AtVq0i4ow7YiqGQMtp+VgRwVwyJLC?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VI0PR83MB0590.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e75c7314-12ea-48a4-5ab9-08df5901e2d0
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 10:14:33.6002
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kUfNH32JjKfI3M+pN4bEjfJicQZ3PcUOM6Fw5csMCV6QPcy3ZjzNP2b/eGHJ7OTtZhpI76+BVF9fOX38NxX1iXXDpxoFwjt3BNlw1fHcPwY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WAWPR83MB992616
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_021441_963782_FC428458 
X-CRM114-Status: UNSURE (   7.17  )
X-CRM114-Notice: Please train this message.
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 02:15:58AM +0000, Sam Agazaryan wrote:
> Just a heads-up that parts of patches 1/4 and 3/4 overlap with an IBI
> teardown series I currently have in review (v2 [1]):

Hi Sam,

Thanks for the pointer and the AST2700 traces. Your series addresses
the slot-pool lifetime and preserves the IBI workqueue across
duplicate-PID DAA. I missed that overlap.

I'm withdrawing this series, including the v2 I mentioned in my replies
on 1/4 and 3/4.

Once your changes settle, I'll recheck the runtime PM accounting,
handler waits during disable/free outside DAA, and descriptor and IBI
cleanup at unregister. If any still need fixing, I'll follow up
separately.

Thanks,
Felix

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

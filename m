Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAEA606A334
	for <linux-i3c@archiver.kernel.org>; Sun, 13 Dec 2026 10:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=loEFEdt/;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=ITUrA1Y/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ivoIGz9IDAYINWN9vpizx9FLytE5jW04/sYX5fVM0UU=; b=loEFEdt/w5LNeYmuDuNE0JpWdU
	CV1bO95wGZU9zkA4HJKqyVAc5hs0Z1OrHP8eFRB2sEqrMbCP1dE5A925NAn9pWXPfTHkK4RB2itHh
	Lpq7cURYkeRYmrECD5RIA/vOhthWUL3TumuBhlMOGtWkB1XW/NYw2geX/X9Unfl9k69MUzWXS8MEZ
	qKC83wbx2+O0g8dAW0D7H9Jkk8h2rbcGLkKSBzb6dTn3KyPNmhOQSysIqTA0KtB5iMgudjOJ49FTW
	R/13FQ/urOowqo1R2iQKNsoDXq5Hmo1j6SEywqNGRg3U1gB/jKUzyUg8mipr5ZMUxIPczyoy+p5D0
	Z2MhISVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgbO-00000004Z4j-0Yng;
	Sun, 13 Dec 2026 10:14:46 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgbL-00000004Z3O-0S5z
	for linux-i3c@lists.infradead.org;
	Sun, 13 Dec 2026 10:14:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XfNPjTFVY0H28bZj1FIHgcPJux8Iz+39XkMNkyyobP9AmWxYIbqd+yfZPG73qJWT5ppqWyV9Sn8HVZsTj0G4pr05jDQQOg/V0dZv9JEa6tUswTFwCtx0/MUzI8wBb4Amk8/6dahlbFWCScXFsSBT0b735KfY6UOtVMbJDDwbgbCip8/uAU9Kn38EC07z2cxkBJdI1+5ZL6+XnGkzlYKVhBKv3E2OKY774MAJGFy4UapTGOqqEnsvR8cNCUUV16LscBjbZNkKJ1NdsfqEr8bbgJJk0OkDu1Vw0hucxG03TJ+7q1dicj7AkZ32IQylmAwbJozj4g+aJC17zjahoF1TgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dyDDKuKic+2DN09zc+sGrJZz1oTyEJZY3JMOU913yFA=;
 b=YRydjzhPiTSzgvxOjCk7cD/yDaEGIMKMsaHs11p6AM0SNKMLg+vHkKlSt4vkuVImxnaTxJpSTJCTIGPmPwF4Dm8mV/baaiJix4nlfoFRsE47BnExxEvPVEk/yzbgG+DPnXkJIZxOE7du79iT7tTC7fIlGitS0zKfWlS2D7CbNI46TAcyaWZM+2nmdBNqrv8Grcz0sCe37Qh30IOXUcSoOf7NcLJbdwiljGhXDMJxWqb2TGrKSRfrHuA1BkkIlo7ap8AsV7Fi8KopMOUsy2PXUUR1xq/JvnJdsdg20ywKyZB/GiDe/mY6bPVUjr6jikD2VCWTTH0Lzzdk0lhWPIShYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dyDDKuKic+2DN09zc+sGrJZz1oTyEJZY3JMOU913yFA=;
 b=ITUrA1Y/29wlDyyv8bRCZ2CPPMiuc+ORj2G6p3ODQIGMbEaSby2dD8/Rndu/j8c4U5c8Qnowgb2PRvFmmmqwACOK3JtKSESTOeBF0wfpfCSt6i+yAzSoWcByAy80vqvOFirP49XwFD6FZGVPTNsPmsIm/wrZAm3BLUn4gM2bp9w=
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com (2603:10a6:800:212::5)
 by GVXPR83MB0656.EURPRD83.prod.outlook.com with HTTP via P2P; Sun, 13 Dec
 2026 10:14:35 +0000
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81]) by VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81%4]) with mapi id 15.21.0731.000; Sun, 13 Dec 2026
 10:14:34 +0000
From: Felix Marti <felix.marti@microsoft.com>
To: Sam Agazaryan <samagazaryan@google.com>
CC: Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston
	<matt@codeconstruct.com.au>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank
 Li <Frank.Li@nxp.com>, Leo Yang <leo.yang.sy0@gmail.com>, Bart Van Assche
	<bvanassche@acm.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net 0/4] net: mctp: i3c: fix locking deadlocks and
 device/bus teardown races
Thread-Topic: [PATCH net 0/4] net: mctp: i3c: fix locking deadlocks and
 device/bus teardown races
Thread-Index: AQHdiuq/xFA1OS//xkapKW1SPASgXw==
Date: Sun, 13 Dec 2026 10:14:33 +0000
Message-ID: <VI0PR83MB05901EE564980ED346E4DEA1F2512@VI0PR83MB0590.EURPRD83.prod.outlook.com>
References: <20261212-net-mctp-i3c-v1-0-f91e4d7962de@microsoft.com>
 <20261213021145.3409452-1-samagazaryan@google.com>
In-Reply-To: <20261213021145.3409452-1-samagazaryan@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: VI0PR83MB0590:EE_|GVXPR83MB0656:EE_
x-ms-publictraffictype: Email
client-request-id: c7cbd1cb-bf09-43e1-a6d5-c910b49c8a2e
request-id: 47c6bcd8-1a70-4381-2b81-08df5901e308
x-ms-office365-filtering-correlation-id: 47c6bcd8-1a70-4381-2b81-08df5901e308
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|56012099006|11063799006|4143699003|38070700021|18002099003|22082099003|7146999003|261028144727099003|261026140227099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: 9AO2nvLDH1OD7p3aM+7fPft6ZcbILJQSQ7C4X7hI7NRIDAQ4DA1xXNiCQOXbaME9+TJVaBHChsHLFHFZUCmp4sId356YkZ80lPzOGVPgGMqG917b5zHdDSvBOZP/TqrLq0MItrtmDuqee+wMWtyqhuJIZaq1814ld93i7HncX1II4uj575alneAfjcWjYDF3Lz+VjvGhbuAKPru7wVy2wzA8q2UxDU0lCOpLVDQRLIdOovLXfNRpnewKnrPxu1pPYpTs0fzxzCWQd4Wh/wEIJTXIyOCFwBLknhrRTqqoGV04V2p0BN/hFjFWHcaeGHqeqJU9+pdTnGgDEiDB0+IR3Fpmkn1vIHc7XT5F3AA89tE4CRFcMp+pz9ofwyZBRAFt5nM0P6ZaN/NzN13XX5qMoRlr1Gyo4BfrE9UwM9RcGanuezonoX0DgNPoGvE+ksqhCpeLwYRVM+7Kkb0UvAPOHeRpPkmS6EPotsi/ghfiAktZ9Xwr1fsNuoiUXmEDlkzNTGdnIfmVMlWPr1ngFLSfai2EKnM/o3ZsxhZq+0gTyiTkAv5pFYVHOcQmhwdGtMjCWFDCrWJQk6S52jnlTMxptuPiD/99CN5t5yFnB54nM+GFbhy56AdIkdGNOQytKDaLEdiAa+egpweQW5bECdfNXfJRUqfZ8awc33eiigEZygILgaCP5/ciu3liiR5eUUxKvYtd7lzo3Vsid37vvr7Vkj+GvpH8tzxy/q9Eg3MD0X4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(38070700021)(18002099003)(22082099003)(7146999003)(261028144727099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?6+6zKsVoECtMoPyu8BKx9OZ+D/zTMIFg6TCGqx7BaL8THDcvhnfBR8bbFJcf?=
 =?us-ascii?Q?Z3zGrXlEXL+SIclzNiTcHYjh3z96O2UqTuaFsLgEPtq479zW+3+H8FLMLk2+?=
 =?us-ascii?Q?WGIVwOIYVgBBB2zBKQCxJs0RCJhHAbcFc9MaO1pwb8NmKWPBiqHZSW7Ujqzl?=
 =?us-ascii?Q?+255GhgCtRKSlRy91VcaY9EhCcOxKKv2zmXJXD+hVH9E8B0AuiD+ZqNh4Q3r?=
 =?us-ascii?Q?2Sv23FfcvsyPdxonrJamIFA/eCNy+0HNXjJjZGf4+ThCy++5mHDan6R9SLWg?=
 =?us-ascii?Q?gJbPlduH7dUpZGOM/iXYjlQ0kNWjkmCrO13HMrqGkEuyNs1joox0nIiprFq5?=
 =?us-ascii?Q?iIepXQR4fXsot2GA9SlOqg2XpIrU5nzQA3y1YKMXefypHhffsuEcpt58gDRz?=
 =?us-ascii?Q?OpoVqZnT687DANPGvrK4dpfTNvk26HJifAHS7XvA/6D70ZkHczazmp1n39ih?=
 =?us-ascii?Q?jnYJ/UpQQ2XhrKP6C0LfYHLayswsl6C7zw3GGlljzZObdpu8VOqTBNHquBgk?=
 =?us-ascii?Q?dUB8gkIvbIP+cd9zs6+iQmgYooNf0GcJnvV8xMqZEY8Y0EGwrw/JMjKxsDXI?=
 =?us-ascii?Q?DWnzTfpiEfHNkPyJ0RUenZ8i+VyTt6b1typMQKCmZP1hlfkQq8SZADMomphf?=
 =?us-ascii?Q?PoSfwl3iS+ja63arAjxdjoiXe0FqnwvDWXg7CvGhHA4SdCzGVNZdwPyEznbb?=
 =?us-ascii?Q?eyQ6V5X12z/VCWpj4/l2F+6CSBjboJnqRsLo5U2AA4RB5sZofnW3IOkIdbIq?=
 =?us-ascii?Q?dI46I/fTNfeQfhYFWocURJWLtxUmplO0uXzE8HTzeMEJYuxe1R5i6XPb03Tn?=
 =?us-ascii?Q?jIybXwbMJ8yCNz5iMLzOFztquQBtJ/xN8D/aRs2ym4qR0kx02BE5UtVL+XLF?=
 =?us-ascii?Q?76rGLcpGoBol2mSLFyUpXpVokQYQU4WaAwC7S2bcwpOR/sVqnDhpoc8ZvpU/?=
 =?us-ascii?Q?P93i7yglEhbftRnxJgN2L/7c4COf2m92l9PoqONVtD2+OCiQZimSGFfYYl2R?=
 =?us-ascii?Q?RDF5l9P6P0hzyyvXF4VgHIQ/U64IDKi6NWLeMtIE1yNa8KwuRLkxBmIPVjBg?=
 =?us-ascii?Q?w0A7E8IZvgLdbBEWqoGq9lOy4DGeF2crBe8FRru8IbD7LNNw1gWXBExftffE?=
 =?us-ascii?Q?+BMRk5edV3ITCgqbzJXjCEiXAdgGlb44gAykvd6g6VSE8EH0iqUip7MnESQJ?=
 =?us-ascii?Q?FhHa+4eAhUoCFdkan5S3PSTZQdGXUhsK5WM4H7Be1sOW+7gEVEa7DKYjZVrL?=
 =?us-ascii?Q?sDpUM+tke0eYemFchiBuEvuPi7v2zmnb2gGqafuRjMIlHaJSaMEjFeUVI90U?=
 =?us-ascii?Q?r/JvyvPhH8B+IzRR+nEWO8FlMuadoRF46yxSCVgbIZIxbMpb8Kr9u3D75QAp?=
 =?us-ascii?Q?dAW+/TkfRvlh2uLyG9GbxX4jEgChfykKhrXR+JrT+Qxq6HplO28gL4zO0pvg?=
 =?us-ascii?Q?lS2tzsrQF/i1eNwXB4TPm7tWkkuYsBTlV0afxW2ZeHJwIhM+amlBMdbyeEbt?=
 =?us-ascii?Q?+R9pLGOPnmYhjQjOtSUsXeeoAm7SATjerX4McyEu7nkv4gPM6VjwPdQWbGSe?=
 =?us-ascii?Q?iCz6wiMwAXtmdxKkmAI6+aAne3LhCbrbGYfuqyLP+ixXOFB6ONplT7TsXEv2?=
 =?us-ascii?Q?nHplCCL67nvCI4h/cIcq9Gm3FNtCiZHlye3jlOHLtslW?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VI0PR83MB0590.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 47c6bcd8-1a70-4381-2b81-08df5901e308
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 10:14:33.6216
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rkgkLSmRh25zTRajqUsMrUgPNCO+z9ryAJQrgyTJJeKPTbaslduzk03t5EC/ZPF4RU0gt3dVczXa9hdlX4/nXxRxAifqAjibuN53Rq0ic6k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR83MB0656
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_021443_149821_B5AC2DA0 
X-CRM114-Status: UNSURE (   7.27  )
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

On Sun, Dec 13, 2026 at 02:11:45AM +0000, Sam Agazaryan wrote:
> Just a heads-up that patch 2/4 overlaps with a fix I sent earlier this
> week for the same mi->lock vs IBI drain deadlock [1]. It has
> Reviewed-by tags from Matt and Frank and is waiting in netdev's queue.

Hi Sam,

Thanks. Your fix is in net-next as 9e50f59f80d8, so I'll drop 2/4.
4/4 is also already covered there by 5a3f240e32b2 ("mctp: i3c: Fix
potential thread leak on registration failure"), so that goes too.

I'm withdrawing v1. I'll recheck the TX-thread stop and device-removal
locking from 1/4 and 3/4 against net-next, including the lifetime of
mi while the TX thread releases its lock, and follow up with whatever
I can validate.

Thanks,
Felix

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

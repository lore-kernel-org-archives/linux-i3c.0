Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBE2606A31A
	for <linux-i3c@archiver.kernel.org>; Thu, 24 Dec 2026 05:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=17wcvaj9;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Ahvb0PqJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fAymFuV0R19HZQ3wsinEB6luT8EjZEfShD2qFQFOJy8=; b=17wcvaj9QdVRjFVdqWFtaXN5tC
	iJkIQD5iaDaH5neqODlxnDHe9EktwL5Evl7NdezVvolDS4H6vjkYFTODwZbTkYrmksHv1kvcl7yz1
	J2vKO1FGdH9hNLlh08GRDfI9aoGNXrJ2NF7LWZ4YD70UOTnu9zalqJjqXEpxb6pDHCFjs5x+IAhYR
	a76Dult5f1km/JFiFgjqBSSo+oPl2ePPAo5+H78Jta5W7SnjMkAHrRW30xzDVOfStiy+IlHoNPh2b
	XoDqCPkDguqONs2o7Z4kdLnbgjZ+Yi7plOJ1QpnGCs3sWrEj7ncnTebcDI7fgF4IZxZjUsMGhWyeR
	cE+iShlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgb9a-0000000EW2O-3Zt9;
	Thu, 24 Dec 2026 05:14:14 +0000
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgb9X-0000000EW20-1IJH
	for linux-i3c@lists.infradead.org;
	Thu, 24 Dec 2026 05:14:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xhAaV5lH7YlmCxuEG2KdEwAr7juIs4gAS8VNoiBOB900LvFFV7nfsImh9eXvok9srGwbLtB1LiO4eByMKsTGXdl6BJwYoBr0jJ0kYk0CXV9ws/u35yz6Jbo97qhAtye6bf02mqpFrEWhdpXsf84GGResMT0T6zUg2PYAeuQgnN9BlvudFygwg+0S2SEVHeTBTl7xBgYyo5fgGjJYCWrDX/9Z5RV2/apWcBb4jEZc+fQMpInvH7S7T0DYXsCG6c1/r9/PxhmpaDuffWS32AtQ/SPYcbg+Wn+1PtY78mlj5CFjvAyHQbRFeqwCff9BGR5pIFdoJaff5OANjxbntwZPNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ar154wYtUGJ69nXfI6JOeNaq4v6NG2BKQDZpE0JdkNk=;
 b=KKqfGzpe1v8uwbcHXhYZg2KnIxp7+D8z+YXbfQYuFc1tk/VPHj0FwnPXD++vnJOyhgEA8gfXRx0/SAVuUgH2ucBoxUe+YDJGm/7YJlfSzgz8pYJ6LaOra4P76TQpXmaJXQNwtA+Q0C1VBxP5CK6fv6seHsuiapn12c4IkAup505uak8GGqrdDM4eupZ5j4A1pInWPlYL2BDh0X8MBhjKS04uT5Sx+ihS87AHvlN98U9lfxmHIm/U+zNyYFpiP5RMT5tVB0v+2YI5T7EupSlf3jWsTHwBheCpwx4UzOqSasUwz6oVjwM451dkAthy8i58fNrKpCu9xnSyynSMpog0eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ar154wYtUGJ69nXfI6JOeNaq4v6NG2BKQDZpE0JdkNk=;
 b=Ahvb0PqJEQlWK7idY6UmFZF9gcFuVrPZNK22kOFgwC487ysu808W9PicFuKGZ4pBfAFopvbh1PGan/m0wbNqSxXajIFaDkQo4aFWohf9gdY2EywWRMBKpFs2lu6/j5IIBiqOb2LT0JUW23FSDbf0epK80OS3AGUYZUypBwEgYXp95v46hy7Ie+CsVRUSGyiUorwd5jPEAq8tEtchHFNWuCV/ZO2t/RocyyT4TyaApyiIuS/ay0vvOYWbeRysVncZXgPY2FWlA54eE250FLlw+xf/jGutu3I0OobD7972YJP9p13/TFbk+Q9hd3TbojnPdch+MsejbatBhIlq1uC9SQ==
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com (2603:10a6:20b:4e7::9)
 by VI2PR04MB11146.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 05:14:05 +0000
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0]) by AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 05:14:05 +0000
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: "Frank Li (OSS)" <frank.li@oss.nxp.com>, "sashiko-reviews@lists.linux.dev"
	<sashiko-reviews@lists.linux.dev>
CC: "linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"mfd@lists.linux.dev" <mfd@lists.linux.dev>, "Frank.Li@kernel.org"
	<Frank.Li@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>,
	"lee@kernel.org" <lee@kernel.org>
Subject: RE: [PATCH v24 11/11] i3c: hub: p3h2x4x: Add SMBus slave mode support
Thread-Topic: [PATCH v24 11/11] i3c: hub: p3h2x4x: Add SMBus slave mode
 support
Thread-Index: AQHdjxAeIGPNbdGgPEWds0lMi3rksrdrrG0A
Date: Thu, 24 Dec 2026 05:14:05 +0000
Message-ID: <AS4PR04MB936213BC1C300696EABE8363FB26A@AS4PR04MB9362.eurprd04.prod.outlook.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-12-lakshay.piplani@nxp.com>
 <sashiko-outbox-276894@kernel.org>
 <ayVkskqgHugGkQF2@lizhi-Precision-Tower-5810>
In-Reply-To: <ayVkskqgHugGkQF2@lizhi-Precision-Tower-5810>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Enabled=True;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SetDate=2026-12-24T05:12:02.0000000Z;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Name=NXP
 Public;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_ContentBits=3;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9362:EE_|VI2PR04MB11146:EE_
x-ms-publictraffictype: Email
client-request-id: 4fb9a63c-b6e9-4f64-803f-69a36aec81e7
request-id: 692108aa-7c94-466b-32ab-08df617cbb10
x-ms-office365-filtering-correlation-id: 692108aa-7c94-466b-32ab-08df617cbb10
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|19092799006|1800799024|376014|261223233116899003|38070700021|4143699003|11063799006|18002099003|22082099003|10067099003|261009223027099003|261022115727099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|56012099006;
x-microsoft-antispam-message-info: E48UcXDH66L8W9mq+2L8zo+kLnCawOIZ54H6zVWwgYtB9/L4jdEa9zc0DtvoDgt6RJVx5+lmDEb2YwboJ9DYjhIhQKXeWNUhlncKuYxOs0znzLinsS7Vu2Hotah1bkO3Zp8YfHyPGBUWAQazZOiF+DdRydvS1UK0mXd65qtP8nXiRMj0wLkHOJRu08CA2Cvmn77jtAPu++Tk9kjvCzzlzFXSRosQdCSuMLt2TxV7imTD8NYzof+ZV61e8xnd55F3IOCmiOlatmmso3apAyDv0PCB+qppT/MaVGKiuxuyjLb4TpGJhCjVEEu2tmRYnlX+cvofB8abZ2X3DR7bKPYVgFEpXU5TcxBzBhrasJ2rl6jDXxqXNFvlQ8mPVTDvRtnUfGb6X57cBIxHuL7EhPP3I6lrvzIL8s3THuDoXupIfVB0+Ykmugj+UQjkJbQWltc/TJ/9cqjINVsmFa9BdgXuaX6Vij8FQh74175CSBSX6W4XBKCcdrh+aSQAuxYgvk2KGAs6gZP5SYK9dsS+hnhCFT/hkm7Q6y8vSWjMuQEBFDNLRb4l6QhDAgpcqVb3EE5Tzej0mDdQsx4oY3dsPXLQU/lZthX1IT4GTRfBVbqJaS5BO2Q8qX53qO/kqZCH4Cw+s2dT9akjrNlbNC99cy2KAH8teXkOuc+2mjbe4E/2khEVKX7Q4yET7iNFl5uKgrG1
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(19092799006)(1800799024)(376014)(261223233116899003)(38070700021)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(261009223027099003)(261022115727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?6lwwexMkouM+F9zZhLZLiw9p7bPZ7JZZnj80heFZfmzVxqzrfgbEJ1c+lgsZ?=
 =?us-ascii?Q?+0JwD+oPhdIFgQeRLa+Ku94t2HF+/DC4ie0vaEGQCTjAJ5U3S31Ci1P0eHWo?=
 =?us-ascii?Q?J9zCQnqalWuzG80spIXa5jaiEZwiacX6uq6Ra4iCmdusRFxy6/K/TP/mNZr0?=
 =?us-ascii?Q?1nQ/y850JzBoKHs16e6rQdpKLNqNVnZANxZYJ72OxezC3/EQ3CGAqdVP6m7Z?=
 =?us-ascii?Q?Nfw+SnpK334ta996/HzbsdtOV2PjIdvPwMx4XIwKBY415wI22mZXMNygY92q?=
 =?us-ascii?Q?PLa4rqvIdGULexMnRgredlEN1yumR1vrFOfJhpbA18bGpjQVZyzymcp9hlTp?=
 =?us-ascii?Q?rAGwGIVxhXrzw6zYHyq7Ooiqau+fb97UeT2UuVULqlZ8nNikmMXqnQnrXc+q?=
 =?us-ascii?Q?M2fWmfjaFqhH7jA5gSz2V4JMFkyDX3JcIyKnpLfrLtnQQ3UMDE2JNhKH8mwx?=
 =?us-ascii?Q?X89a2Qs3CaZETsCrOyYgJ/IwQNVk9L4NWrBD15xOcCZblPamjqog3e+9hMJv?=
 =?us-ascii?Q?S3hhQiVx2QV7dy0i39YhVwEAmP6vQpaFwxgWD/V2o357ApVUEAt3Joj53X2D?=
 =?us-ascii?Q?7ses7ppfVYkMGck+/k8WDgTaFHYai4VBsuZUhGR5mNakcH+oJXB+OngSsIrd?=
 =?us-ascii?Q?ZD7wl97mhg3gDKCuElvYBUK9vbQfRPNLqLiDuLyPnvic2LNXIzMvCZ+W0KE1?=
 =?us-ascii?Q?p+suy/valCs16GuIlDXbb0ecxGTUCaLZ+OD8LnaeAeuYAeB1o4R5XgUDOfo/?=
 =?us-ascii?Q?YVd++ZUfZxrCEGONdilhbEZiyjH/yFbrbPRIDxXwRs7uJpDZyskOt9uAP1+b?=
 =?us-ascii?Q?iAR40J4iCs+yXb88/pxfEUYCeZhEfdp5rH/JLEaIxvIPSTfDHhoHJ73bo8N+?=
 =?us-ascii?Q?dMtL6ICAcE6L38vUqCKBOfwbV4iVJ18bFbp3279MxsmXjP/QgW1wRMY1uUkx?=
 =?us-ascii?Q?xOAhkntgwTotUVYOBhsNcCs6Jzej7YDie8a6GXFixaS1wOHYc5OMfd8PswPj?=
 =?us-ascii?Q?Wld/91so/xenlEob+1GJ+ky540ZtKLQDbxsooWnRgVwUMPawMc7ix0Sz74eF?=
 =?us-ascii?Q?iCdBXVC/v5sCjoUEZPkyYCGcwKqEm3rkEykqwtu+UMzCCJf5XComybd94nHW?=
 =?us-ascii?Q?bONfDflKB0jsFeSYjhHzrouvwoac9MUyz9bJdEcpjLKVSbqgvdgoGfp9pBW0?=
 =?us-ascii?Q?0f21sy55CqENrfL1pgT0qUsFYiHsFS7rVxe6tVsYBQUWy4gRAedSbIoZn/Ox?=
 =?us-ascii?Q?QbkbQixc7ghZsgSF9jqGRA2o3lGjCjrF3wU+HXqelsBj6zQMCsmUr7AQUZ8M?=
 =?us-ascii?Q?2XoMJPVUlT99hIIOHnOcFeQdrsaX0v8yuer8RhfPXsXcK/bdhsNLPZZB5vLA?=
 =?us-ascii?Q?9SOTqgBv0NvpULXf2ibnX7Tw2+rhu8oL9ZMQ3HXxvfgJYgaccoP8k7CUrj55?=
 =?us-ascii?Q?E1sl6eCYSGvKzQ9m5/0hcQQgxiOncQ6bVAse9c84ODVJAjBslN7agRmJnH/Z?=
 =?us-ascii?Q?GnOsrJW0MSjqlXcfwh8mloAO6vB2hK1HDMNz1fuNtUXOV+aJWe3yjvCCPMk2?=
 =?us-ascii?Q?4Lvf1SdUdpH4Dt6Vuy/bBNljeRvIGxAQYAPTwHVwU1qM/E3vPYOdUOFvJIK1?=
 =?us-ascii?Q?Vm1jWb4mlK81gGtlBSrZHibCxP+gkqpSQrXdiq8+hH+Xu2Ox3ucYpxxQkYvP?=
 =?us-ascii?Q?7afugyR4NzG6fU57raKw3KUxQKCruRohlve1ERwlOVJr73z+CNesUhrEELfN?=
 =?us-ascii?Q?X19Es4IsNA=3D=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9362.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 692108aa-7c94-466b-32ab-08df617cbb10
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 05:14:05.1734
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vxn9A9oki0CFz6Rf4qVnKghd8AgTrbg+wqxYH2jjh6njH6Ms08gUAzPesGTpR6rVHlXQs3bR7AMtdng+jMfmhg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB11146
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_211411_369933_ADF9D1CC 
X-CRM114-Status: GOOD (  12.61  )
X-Spam-Score: -0.1 (/)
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > [Severity: High]
> > Can synchronous regmap I/O inside p3h2x4x_ibi_handler() deadlock on
> > the parent i3c_bus.lock?
> >
> > For an I3C-attached hub, regmap reads and writes go through
> > i3c_device_do_xfers(), which acquires down_read(&parent->bus.lock).
> > p3h2x4x_ibi_handler() runs on dev->ibi->wq, which the I3C core flushes
> > and destroys while holding parent->bus.lock:
> >
> > CPU0                              dev->ibi->wq
> > ----                              ----
> > __i3c_master_add_i3c_dev_locked()
> >   down_write(&parent->bus.lock)
> >                                   p3h2x4x_ibi_handler()
> >                                     regmap_read() -> i3c_device_do_xfers()
> >                                       down_read(&parent->bus.lock)
> >   i3c_dev_free_ibi_locked()
> >     destroy_workqueue(ibi->wq)    <-- deadlock
> >
> >  *** DEADLOCK ***
> >
> > The same lock inversion can wedge driver unbind in p3h2x4x_free_ibi(),
> > where i3c_device_disable_ibi() and i3c_device_free_ibi() wait on
> > dev->ibi->wq under down_read(&parent->bus.lock) while a concurrent
> > maintenance writer queues on down_write(&parent->bus.lock).  Deferring
> > the regmap I/O to a driver-owned workqueue cancelled before
> > p3h2x4x_free_ibi() would avoid taking parent->bus.lock from dev->ibi->wq.
> >
>
>
> Please check this deadlock problem

This appears to be an existing I3C core locking issue.

Sam's IBI teardown series addresses the same deadlock during
DAA rediscovery:

https://lore.kernel.org/all/20261221211120.3778774-1-samagazaryan@google.com/

The disable/free locking issue was also addressed in Felix's
series, which was withdrawn due to overlap with Sam's changes:

https://lkml.iu.edu/2612.1/14636.html

I think it would be preferable to address this in the I3C core, but since these
changes are still under discussion, I'm not sure whether we should handle
this independently in the hub driver for now.

What do you think?

Thanks,
Lakshay

NXP Public

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

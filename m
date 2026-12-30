Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48BD606A335
	for <linux-i3c@archiver.kernel.org>; Wed, 30 Dec 2026 07:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ijo35uUj;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=G5MotmRJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GjsRagxRlDdmtVSO4ilptC//oNzRE+fQ2rIM3i0bzKI=; b=Ijo35uUjwmauOI+Q6l8Gg7sfYn
	RbBcgLruqI2yxQ6XLLTtVBbYdmKt955gmvcWrwDvRlkb+iKk1rx4n9oZ2CQwHEz2MJOWtuKuENcah
	OmN0mLWLDLBCcQWN76fndruxwoBtyGa8vkIgwBIJb9Pg0wZY+JFcq+X2+bmoGCk7X7wxirK/Uqatp
	1jAlZDQt9QGxHwWEkBV0GoByu61HOIB1dpDzcOmjfA2RCpJRyWHreGht9TMBv26lRjYAJ1M80oNyg
	aNF9V6aMW5ysbxVGF2fmjQcFQB3KJ6GGGY+8TJAUFc2FVINp0WN94i6cotJ6AxOVkyQy7sfqMOfoV
	XU35mTkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xintx-000000058ez-1sAX;
	Wed, 30 Dec 2026 07:15:13 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xintv-000000058eZ-2pv8
	for linux-i3c@lists.infradead.org;
	Wed, 30 Dec 2026 07:15:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gEzpYHj7WzikkCleZxgF9MNmRhDpIZ8minRgv+3bgWpIJ5ad0Mh4AHaho6u1dA1K+8sU1aIU76naQP2wD7MptqcSub8EFg+9q3s9L5kcqsgE2BmZq5S67PKqoK7M3tKnkUBti+KTtAxmilFYMqnrLVKul/Z1Um/oaOmLWA2N0sBxb/f22Lvu6bzIapMkpSxd0a56S/Oh8dRWi02T58hETVujlElTAubjkN4TJ8tmlHeAkZgOG1V5cNClrBfE2RovHEliNizzDlTYoqZE8RnDAcF09Jj6ONNyXbp7W7GYqt7lSB/OQcbgtZ2AKztwjEk+CKO4Jh4L5tJ8hpDwPlJJ3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9BfcaF8r2tuxg9Jwck9KZK9G7yZ+STTAbEmcKzPOR+o=;
 b=wT14ZYBUVkg4DWAI4vnRJ2ycJH2SqyTaNRzrV5jftl686+wKjJI3Oj23W7kYu5DdKt4p/DnJN8WSRag0Qldgen0S3Mb9ZG131IH4sAX/LY2ztr0loMLqSg6HUWsrn01x3V+szWvpnNKbgqdl0vUtOFS8gWovTiCF6a87fxnnBHaZ/ianvObPZ1DdoacM5y01SOHyy6uxGNPfjUZTp2qMs2U9g3A/Vq3bNPzn1ODteB9RW2wEHcIFWAp+s4/xraUCv7d5p3yQU9hhEJ/rclpPapTW1w0lGNCvPpUx72lGmt3zjKfHCVIFTXYy7ZBd4IdjNzrOhGPMvhAUbct0/Yt7WA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9BfcaF8r2tuxg9Jwck9KZK9G7yZ+STTAbEmcKzPOR+o=;
 b=G5MotmRJF1aLz5VtCN+jyZ4oQTwVqCMjJk/VYmrEu37kMZa7DKwhpYjJ66HP3/L7/Cm6Jq62Of7F4tSGPWWOX9ptVMR9efPaCuEoEemypbVQGSQj1WkerXbuNrmYhtwd6mYgkRX/xfjHDX3vKYsxnIYsrUP+/CIZq/Nb7AFSlzZAqwGq8MvBD6dp6q1c+7/oJb+AtqqqN5R698ttYcJSBm1ZdhAdaDEzGJ+BKWZ8heZ+mJheqcm7WVKPKVJK2ZtJ1+rBHrbOhvHCmZ7WyTJJ1q4mIEaWyDU4Y9QSnx8sZWQ46sZy/pFrA+VO4tCyMzVCPKlqIHl9kVxs7CPgqdQ8Bg==
Received: from PAXPR04MB9350.eurprd04.prod.outlook.com (2603:10a6:102:2b7::10)
 by GV4PR04MB069501.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 30 Dec
 2026 07:15:04 +0000
Received: from PAXPR04MB9350.eurprd04.prod.outlook.com
 ([fe80::32e5:5c18:c725:c52]) by PAXPR04MB9350.eurprd04.prod.outlook.com
 ([fe80::32e5:5c18:c725:c52%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 07:15:04 +0000
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: Sam Agazaryan <samagazaryan@google.com>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, "linux-i3c@lists.infradead.org"
	<linux-i3c@lists.infradead.org>
CC: Frank Li <frank.li@nxp.com>, Bart Van Assche <bvanassche@acm.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [EXT] [PATCH 1/2] i3c: hub: Use i3c_master_set_info() in bus_init
Thread-Topic: [EXT] [PATCH 1/2] i3c: hub: Use i3c_master_set_info() in
 bus_init
Thread-Index: AQHdkYwHuq+EBzeMiEiRkHu8li7loLd1NzXQ
Date: Wed, 30 Dec 2026 07:15:04 +0000
Message-ID: <PAXPR04MB9350FB94A78DFCA4D5340105FB20A@PAXPR04MB9350.eurprd04.prod.outlook.com>
References: <20261221204400.3701054-1-samagazaryan@google.com>
 <20261221204400.3701054-2-samagazaryan@google.com>
In-Reply-To: <20261221204400.3701054-2-samagazaryan@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Enabled=True;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SetDate=2026-12-30T07:14:21.0000000Z;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Name=NXP
 Public;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_ContentBits=3;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: PAXPR04MB9350:EE_|GV4PR04MB069501:EE_
x-ms-publictraffictype: Email
client-request-id: eb7af7d8-ee76-4227-b430-c3b8575b8d90
request-id: 35577b12-d03a-4837-194c-08df6644a04e
x-ms-office365-filtering-correlation-id: 35577b12-d03a-4837-194c-08df6644a04e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|19092799006|366016|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261009223027099003|261026121527099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: DR68Jb51lSKBaJeUYHeFfe6ckrZOW8qULThyRojKVFlveZyyH9VTAawryyVgkroMc/3g/DtNOhTbRB2HnbcOt4pwRmTurb9WAqGpt09K41fm2efaED0RTs1+DLCSSow+oh5NUOlgTfzgsbvzeZgFok7OigR0nL8y+GB1uvsqGxxXGUeDdQLgP8bn6e8DYo69aH2Gxj67oQXYnr1aqfGFfZ5gnjgcix6RdHAF8AqSOKg0VbIlN5485BDEPcrqy3r9jA5KAlb+3ydGRak7EhjKk8esUY0Jvn6acsoubjaCSjYpqta5jXQah9IIgCf1CKB3IVzKwc+JZnkkbnP1VB0UgPMrHzExyjRbBIKhH6ndTvbjuYZFow9J3Ze3hpXarP0/mQTzdO3xZrrctSe3XMh8bb1zQUjYC+ma9PPmz/yQ2GBSINTVB/x1hY506Ad4ES6jDt/OicmTNNcD65Th+Z3ZYA7d6CxLg3Hn19B8v5/bP91shhWGd79SPZkJH4D4bd8z7HUZXteAzobXddgl82psQ8t2HcqRCrLjn7eiSPb4wmF6UVKcvGMZ6CrEyG4xj260jH3eNdM0fq5WjS9DCdsFiqhhfOXUzsRgH256axS/XXRxJKkkV0DaFhcItv0CBm+mx+yIiz1m4UlUNcex6vFSRM2dTiXJokbZnY6uRWFIzlqGzULfJVWLB+kBnnkSYFx4lXIcZumFb8108M23O6Fmu4ZO0BXkf4Dt+jIMuoW63Kk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(19092799006)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261009223027099003)(261026121527099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?5r9ddfJRMRbvUFbGatLaJCvYS9sspA8QXFVp2xzN9QE7FgUDlFjBtltQZRWX?=
 =?us-ascii?Q?SX6L7xJOQwcAEVbS+InEX1lkjq4A+FaXeHZny3lnCwiuMDiMr9w7a4/uIe74?=
 =?us-ascii?Q?a6D0TVIpVFRQJ8huSnt9RRjx3Cm4b8H+lo3XLkjdx3bkolEox1OgnyyPljD5?=
 =?us-ascii?Q?iYWCEO2RQhsrA7MlVszl64POWpGSp0Fkb4T1GLAPGpZtIZUorZuNymgiE5gP?=
 =?us-ascii?Q?KvP8DgjB9fY+OnGGWFsBrhTbcHO61S/ck7WYO0zdOTZB8eTMzqWYG0R6OCCs?=
 =?us-ascii?Q?ksgF5rd+H0nNh8y5ViL0Zwv+cCPZcnUQGdx+jagIw24dzl15lZN5i+1bclx3?=
 =?us-ascii?Q?GBMGmBjMGeB7ml176W0pUwSoaCN1wHRnToPFjoZSucc1u5HQAOrM9B9XxKs3?=
 =?us-ascii?Q?kcZ9Qt7M50KQybfY9RQgXmqstPmJm9SFyCjhHsM2nW6ibR4XE7ItU9gXas5B?=
 =?us-ascii?Q?Qzt5mIXrLnIKeyhSU8h8IFGtKeJtpN3O7XB/iUnOyD6Nzx/PCpakU88gyc9X?=
 =?us-ascii?Q?lhWZAu/88tJh86hHzOuWh+u/NmEALv/XdSIruOOAwnPL34PueyLr0RqAIo7h?=
 =?us-ascii?Q?9vc2g8+sAKH2YhKvZEan4qqFzcpFXgZa1oeFRth02nmzTeHc7BCQULx68+v6?=
 =?us-ascii?Q?tApOFyHC969xT+HWHNiOJe+Ji3UHDD4bGEaoZKatavqXLZz+Ru+lSG7aJFn8?=
 =?us-ascii?Q?j8bcctseqz7nYjHWFSeHlo31A7sFUpPb192gEj3R2J2czjh+JTDRS8JBi6Fn?=
 =?us-ascii?Q?jVyyOUxgLboMqThHKwwydlkVrDbvey/bXwjQZnlIJxxSTas9M7ircrSboTTS?=
 =?us-ascii?Q?bmXitLJxkAg8IXi2wwedbXiuo697ye9bhWtxgUGuPHLfHl2OayoPz2Guebl1?=
 =?us-ascii?Q?LY2/3F8eFExbbS8norMzRa+JcJILfPA1EZ0blRkAremjEre/IB7VI6Oa3Kxk?=
 =?us-ascii?Q?egZmUVAerJdeM1fufZU+l8+3txVj4Fy8QlXha6u9xtkIiovG4yPzdXkMt1vl?=
 =?us-ascii?Q?pnPEet52o3Irlv6FqszxDTKng19buPYxrR7ZpxOnxLVyW096VK3caGmUAxGW?=
 =?us-ascii?Q?QBxpGft04AcO3YcE71G4zPYmkrVz+Q0yifCQxb/vaXMJlKtr3i5elYvjpCG+?=
 =?us-ascii?Q?hAsY6+YfpOZjFtZKaEWikkgsQm1RsV3d5O+dYcN9HAlw7JPFExTjoA20E8i9?=
 =?us-ascii?Q?m/pi8DLaFP2wZtyN59beyL6ZjRLdXfEpcqTX4HjP4Lwd0tIVT0eopdu2yNio?=
 =?us-ascii?Q?LrN4BTifUKErIUX7nu9H0di8TH+QzKjna/SDe8LDS79sh/LgkQcoRpM1Jksm?=
 =?us-ascii?Q?Ny2kzv0TuXebCgVbkdkAbeqXlIFkYs9fB14leP1Kr6xbohU+Z9L+izVrptdh?=
 =?us-ascii?Q?SeUuqex3v5Hh0jUT/pJ8lx5BvgFp8tZu+JpcF7N8UNPunzqY7leh8ddQezRC?=
 =?us-ascii?Q?6pWSl4LQKlOYZwdhxgw7/QGP7cbA+SO0uuFHvSoHDaUwGDt/SE8mWuZVd4GY?=
 =?us-ascii?Q?gdJVL3JCokSLwAxdaKNxt/3RbcAFAOaG5ejeOjDpsQe8QCx9vmRB1hWzQ5Wf?=
 =?us-ascii?Q?Dr3dvzOldT7nCO85e0ic7eoYwEAZmsU2fySV3Pu9zTMIfdObwot/4cgFAfbX?=
 =?us-ascii?Q?EgS5NmKDmp3oCCzJsyQy1OWOq+lBXbzR1f+34BSFRzHrK8pSARlk43FU20da?=
 =?us-ascii?Q?aVtqsyLCa+gKVH4U9rOqbFX6os3JIidCSNzCKaFdWhKVU293JLRxdYPLYh0K?=
 =?us-ascii?Q?fgfRmwQ0VA=3D=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9350.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 35577b12-d03a-4837-194c-08df6644a04e
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 07:15:04.3116
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uxS+Pq0yp8wGY/ChZzraY0QHvhfDABrpjsyGtlpivH6CsjrmilnUSBQULcVayQ7iRp2H55gUx/OSaCwSw0nWVQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB069501
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_231511_750052_95265F9E 
X-CRM114-Status: UNSURE (   7.84  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Drop i3c_hub_master_bus_cleanup() as well. Clearing controller->this before
> i3c_master_detach_free_devs() would make the master->this != dev checks
> succeed for the virtual controller's own descriptor, calling
> i3c_hub_detach_i3c_dev() on an unattached descriptor and freeing
> master->this before i3c_masterdev_release().
>
> Fixes: b0cfe49a2e3b ("i3c: hub: Add support for the I3C interface in the I3C
> hub")
> Signed-off-by: Sam Agazaryan <samagazaryan@google.com>

Hi Sam,

I tested this on an FRDM-i.MX93 with a P3H2x4x I3C hub and a
downstream P3T1755 sensor, after adapting it to my v24 series.

The current_master and hotjoin sysfs attributes now work as expected.
Normal parent-bus DAA and 20 consecutive hub unbind/rebind cycles
also passed without kernel warnings.

Tested-by: Lakshay Piplani <lakshay.piplani@nxp.com>

Thanks,
Lakshay

NXP Public

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66589606A31A
	for <linux-i3c@archiver.kernel.org>; Thu, 24 Dec 2026 03:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qeETDzAs;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=g6MYHafA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bH604nlTyeer2NxRRKJ0chWyLWykmX3Twsw0Mpfrwbw=; b=qeETDzAsuaIqixATPnY1kDkmkF
	gK6OKnFF1Ad3WFdv1+phE3/qlcahKdLsTKBK4OKlsMKWqE7U1PuJi/okLoRC13vRkO+a5apN+B9MZ
	Tz0vTh/FAPvA0cL6MWJFBi3qvafCEPZdjzCZYzaOASf7stZUKvlzgXUn5Vrd3gYYVNVS6xom8xGon
	FMpMtZj4BZUFvfyIMWLAJOgMNGaUSO7l/qOuM0qbVvo0eAX8AH5CLN6y9ExLjqv/bddux0AA5sIb0
	50JhErx8/TabRKNLW3JTn14FnRty7WtXtfuxrHdTp9wpJ0ixqIHrOQZGhHSjTxqa6f5mHNO3ES/Gr
	e4oZ3OrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZRK-0000000EMsd-0c2t;
	Thu, 24 Dec 2026 03:24:26 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZRE-0000000EMqz-2q0I
	for linux-i3c@lists.infradead.org;
	Thu, 24 Dec 2026 03:24:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S8AuA7CtGg4p1D6+3p4/xXAeiuR4WFW8jZbsm/T9aEreHXVaymerfaO9OS+6mwfRdEXnBlsHAxEvWhsgegv5+42dATWY+J0vbSSWlxKz86ynL8elMkZQaPdbrjEWUZ8L1/EGzs0dJYEIsB5toy+DPjcomhR8J4j4fcC26jjIzsueOqIEZjWqIA0IF0DdB3Ytb3P4xVy7+woo3Tfdd+AZaod20Zdef8LurRPj/AKh7/gkO9yMfkPweQ50w2HWS1VcjuQbcaQfFzqAFIxj4GucWRys+q8vXbSZy5KxZcbXGM0diVHgTxV7m9hsAJz/H87TBZs/qMX/RYFj81CAHlRHpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LJWWk0A4GaR4F/JLtUiLLWG2rQYCQG67qvvb0q8Kgmg=;
 b=cyEFN6WH7yPxtdmqeuawWWPI3ODsa4DgRkinMPIz+/aT+pyuQBUgWoqE09FL8AGkY527O9ijS2CraHkTPKahBPTVssNySZ93hIwEUEZFV30/+/U9MxzwbdG+J3NFQN/S3gFAoXKQc9mJ495BP+xeIlvofHzNBJ2ut6Eu+PRVk3u0P6SSbxE45XCIQrXa0A25676OyrWs2qFP6jJhYxbwxWw/XQ67w+Ucn/fiXAUoXHyZfyEb0NU76iSkYsCrVwtueW6beRYtyr/VvPmA702fiqPPibtT0MeZq3BMhW8irBiTYSXVHOiAOwf4nMyqW8uU8/nyHIltvRcCWI93zgGVBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LJWWk0A4GaR4F/JLtUiLLWG2rQYCQG67qvvb0q8Kgmg=;
 b=g6MYHafAxdm98uyPNw1HTR3EEcOmWDk2HPRdPYq39NzdZ4U8AWsaU5x7se0L9VHkr1QnjyLmKKwXHnSHGAd00FH+VQiTq89Af67zz7kJCSId6pSXdk2XK6/TKquh9QzjStRB2VWhqIPluP37OFaKNwLxwASfxLWiZwp2pTChkOus6WLl+/7xbWTAv8bxw1tmYPWQGpo+i4OfnsKWxFblZI3H6IxBSDNmk2QpRkhK7b/FWxgvWkF/M5JwSvFSa2uVRvDwFL5kDBMdr0H46iw7ZpZIibguL1N1CXV7iHf1jxEQgM6NByHn2ilviDml1WGMq0NEDXi4+BArNNZRvf/uGA==
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com (2603:10a6:20b:4e7::9)
 by PAWPR04MB9864.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 03:24:13 +0000
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0]) by AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 03:24:13 +0000
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: "Frank Li (OSS)" <frank.li@oss.nxp.com>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"alexandre.belloni@bootlin.com" <alexandre.belloni@bootlin.com>,
	"broonie@kernel.org" <broonie@kernel.org>, "mfd@lists.linux.dev"
	<mfd@lists.linux.dev>, "lee@kernel.org" <lee@kernel.org>, Frank Li
	<frank.li@nxp.com>, "lgirdwood@gmail.com" <lgirdwood@gmail.com>, Vikash
 Bansal <vikash.bansal@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>, Aman
 Kumar Pandey <aman.kumarpandey@nxp.com>
Subject: RE: [PATCH v24 08/11] mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c
 hub and on-die regulator
Thread-Topic: [PATCH v24 08/11] mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c
 hub and on-die regulator
Thread-Index: AQHdjrwSa0qtnYINw0uXdEsv9ibPvrdjAR+AgAiM7xA=
Date: Thu, 24 Dec 2026 03:24:13 +0000
Message-ID: <AS4PR04MB9362669AB03537A5DF09A935FB26A@AS4PR04MB9362.eurprd04.prod.outlook.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-9-lakshay.piplani@nxp.com>
 <ayVjV-UmWT-yBPTR@lizhi-Precision-Tower-5810>
In-Reply-To: <ayVjV-UmWT-yBPTR@lizhi-Precision-Tower-5810>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Enabled=True;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SetDate=2026-12-24T03:20:48.0000000Z;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Name=NXP
 Public;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_ContentBits=3;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9362:EE_|PAWPR04MB9864:EE_
x-ms-publictraffictype: Email
client-request-id: a6d21d70-07c1-45e6-b695-5ba89c55e475
request-id: 23a45bb3-b0cb-4f98-d2ca-08df616d6204
x-ms-office365-filtering-correlation-id: 23a45bb3-b0cb-4f98-d2ca-08df616d6204
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|19092799006|18002099003|22082099003|38070700021|10067099003|261009223027099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: jvGxFJws88/0W1fJPudwr6PJIQ3FPvABGNwkanae2M+SrNYPilHLLZzu2te9JFpzfsCDajzG3uVrh8MJoY487RHn1URpYebQlkPJzTYaO+qbih2y/6Mlf6k0dtz2uMrWes9rQgOreY5sc0SlClT4Ev9+vE/aBekx1iGm569gRD7vB8Isx1rfcU5QTilUtaZX+wGrxcingoseCQn/59rCo9JqxYP+ff8/psE0SDM9dJexldBRLnGkOtFtETjPtNY3wxxktweift10vq0vYLFSyYLqDENSO37OpWRys2opuEuCYPBHfcSAAisIVR2TFoBMSH1AY7pBnjojnBUGCqzJT3TU+hU4pD1Qsz9U1SMNok001reWNirYbv3NgmTPekyx5Ryduzb1ai32gYe4dKPnXWd5EO75h9YZNlywxuoY1hxhXgCCPDdQB3tbx+7dYy1D4SRbm2/CRaHG8/OO3ezhUhmKjNyOp6780YgpiRLZ41ulYcmlBUe1BInG9s/ewsqOC0WSdWWtHl3c9i+4e3qPQB2Q1Tu6t/lQk6uu7ddrXgbzbQT8KYvkbhhm8Y1JmPX8tdSRFImPZotsX5XadCCc4Nw6CXHB/JnpXap59l3FgaD4D/C3uSSdIF4CqNkkuC1ew7DxzH/fKCjADNuPszeStwlPRHaBRGo2qRvgvwH1McG8Jl++xjgP2k05K3F+X3npz+SgKNfifHV02bzV62oBB/wAT+UAillL7SPKkeFzMzA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(19092799006)(18002099003)(22082099003)(38070700021)(10067099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Gzoyy4DiojzRza9SslTpEAuhLlpV5PGAYC0hiryTCvGThFBq2Zq6o6lYzivY?=
 =?us-ascii?Q?M8kD05AmPRerod4e3LGB6qUARgxLRcs866/cMcpQnEjRYXRjtpOCKswJTF4V?=
 =?us-ascii?Q?BSrO6wGBURIHpFm08cC1uiV+CR7TnokZSW9CT+OLRV4NTmaF4cI629qY9Rr+?=
 =?us-ascii?Q?io6m//ER+MV+YX/XRFzWS2cbX/kC+CPOomZHYA0iIVFG69Smw+S5Yjb2CpSS?=
 =?us-ascii?Q?w3aktYba7mzrEhTtL0xhmtnr4XB47qC8QFIJeRmcne6chfh8gSk6EL5vac+s?=
 =?us-ascii?Q?P73xy9WmurUmv4uIaxahotf9jceXK0H2L65ha/AEJupqs1Jnq5OU7mLUlLUy?=
 =?us-ascii?Q?q/u1Eqi2bRKt9N3wUfILAEoV+CE9b+O8sL4y+xhwmsWPxck0Dcxl9iphvI5/?=
 =?us-ascii?Q?8G1kpINx94Q4q+8m7CqnAHM/lcdLZJx7PaAIsywxXvt4EqZk1LMiOwUxCNUN?=
 =?us-ascii?Q?uygcDg0pPs519TyLoMo0tfyyC9dPXzbGHBzzh9daGZffxnsu55MBp4Vercet?=
 =?us-ascii?Q?ekX/+xd5FlmhJVFfZj/Vs0twv/R/vHJBywsxez2Dewgs9Qub7xHJpWkKxCPn?=
 =?us-ascii?Q?lQxbNWTwPsBh7W/YV278fh/nKI+O1sYGse5GoZP5mNDXceQTZF0It9I/0GzO?=
 =?us-ascii?Q?xP0kjy63gcNt92SyzwzVyfjgOow2WKOq0168nVa5E8njXafSa9F66M029E3p?=
 =?us-ascii?Q?al7c1WLwiB0UeHSCiAaUqs5jRxyC8t6YbT1jcYqgd6XJVVHHEYxOEWC/NCNH?=
 =?us-ascii?Q?MiWt5k07dM01AWfdqZJ80Ae7EzSAjEXLYFnX6LrwhKw/nkhSMFeIuZG92Dje?=
 =?us-ascii?Q?AgwovkzU9Ku445JYOOefLiIRQ2tyKmsIayUTxmFR5RiXYFLWV3Z1ZEqRIvvz?=
 =?us-ascii?Q?hEN1MYjVxvqY4IMjIs/BBU+btxFu++2+RVQiGiUrwsvnnGxlGkKgFI/Bl4uC?=
 =?us-ascii?Q?dklKo6vnJoaBVkixslw4jv9Gu+f0me+WE3xejdOFk85EIgElndlI6gwCCCWm?=
 =?us-ascii?Q?HFNK36iE5G+EKB0r7Ei0PYc/kFEbryBNvOoXJXtj06s9qo5aFKvIDF41InOd?=
 =?us-ascii?Q?hEwh5ymUyNyk9vam/GFoxX51CcnLz/3BU+bsuK+Vt9bbhBiFedAecuHnXLJW?=
 =?us-ascii?Q?Odezbpz0qZxXZALHSj1+LrtcfSwVZa1IzPQ8iuTronZs3x9aCXiRQQnG9EUC?=
 =?us-ascii?Q?dZlLFJTdloLZXeGLobQryOWWw1vIKJpJ5IeNIcMiYQQX6I1cho6+QxlhIp7s?=
 =?us-ascii?Q?VHmQMZ2qfuu7VHopgF06kxFcQbbvjzkGT6rwO6DfFvqpwMd1V5lHfCuPBm8G?=
 =?us-ascii?Q?RNGrk62L7Fm2IvGiDjIQNY/0bRE2TWjiq20rMX/7Ry6slopvYe6+aH/yPW4q?=
 =?us-ascii?Q?yLFBC2L2huPCj+4bJMyYUPh/LCMsQl+OwR/h9FQ9FPutIVbZtE+yDLb8np+3?=
 =?us-ascii?Q?rvDgmch1k7x9JldF1pbdO9PZgltDrvdDD0FtMcix2202St9NTS+DLYOMLluu?=
 =?us-ascii?Q?rhzpdzjpVd52rIpjguKQstOAQ7Lztpaay7EWxcs15EuMNRft/VFgx7eJShE+?=
 =?us-ascii?Q?lNkpsN9gVnluaTRjfNiqcZanjLvq56qLizltdHwK1ZUoLlk9IKvsE/x1psRf?=
 =?us-ascii?Q?4TP7gsB6Dlngqq80qx288Ee8D/p90kmh3DBAvzKiUq4mpTXdRNuApfG5RUUp?=
 =?us-ascii?Q?hvQ/E3rU/tMkk3nyGuHRLh1r+nTOG2vR7IudZuc81OQ/0pe73R9xzcp5fVvQ?=
 =?us-ascii?Q?jcOtnWygAQ=3D=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9362.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23a45bb3-b0cb-4f98-d2ca-08df616d6204
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 03:24:13.3367
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jPCDYhPqYwXqGV16E43Wg/5gKMGapCch4nUMSjXGmWwgriF5W9KJajt1vWBovUubFrkD1UgsLAYwEB8gvuVyOQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9864
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_192420_758371_C775C46A 
X-CRM114-Status: UNSURE (   8.05  )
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > +   I3C_DCR_HUB = 0xC2,
>
> This one only use p3h2x4x_i3c_ids, so you can direct use 0xc2 at there
> without touch this file.
>
> So Lee can pick this patch independently.

I'll use 0xc2 directly in the device ID table and drop the changes to
include/linux/i3c/device.h to make the MFD patch independent of the
I3C core changes.

Thanks,
Lakshay

NXP Public

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

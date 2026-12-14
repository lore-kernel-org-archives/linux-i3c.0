Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287D3606A31F
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 21:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3rKe8VWF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=cEkmsGPx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5QUqy8R7GLT15Arhe/LeLbtuQnXFkBN/HSBTCqFv/bE=; b=3rKe8VWF6E/Qx+8aoFWhhFzt9X
	6V/AAXDTkfI+ExRY3eIutER9k9tj2qPotfujLqZ35AsMdPEn9QpgDBpPGftMnPgP5VqhIqp0Q02M9
	g2pGgwYzsubwHAnSGdZfwCdqmG9HRIg8pGeZO2dTF+ZnA4+WfN2/P1RFtCcUW3gPj/gTwgEBQ9/qf
	M+IYN/JZRw/ZjNnUh1Ulxf5POi70dXm+PBZaB5Ltwd0O9Au9MOlGSzJTLpgGMWmqGU/aR2uYHq8xC
	r5HzAh8PZbMqhjT4+gk3lv0zUPZbXdwdbHxMmV1nIvrBxvFZSKKyh/eu35KrAw9TFKadYHp5hhiXL
	BGD89YUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDsa-00000008zqf-3nrk;
	Mon, 14 Dec 2026 21:46:44 +0000
Received: from mail-northeuropeazon11021094.outbound.protection.outlook.com ([52.101.65.94] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDsY-00000008zq4-16ku
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 21:46:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=itoZzczp3wV9t+ll4RCl4WmGnfFXA6kbKMG3wf5kwd3dta5vMx1YoOvGpsAUccnWzKKeHVdup83mYOKwAkfLe2bOuKxcmVnU9qrGi/gWg02qaHjIvGZsQnWiibJQpyVEta5WolDtjqeDvePEMapAYZg7TZVShIX/pUEhai9K0thbCrBngmYL82h9ulcSqKd6PvxCQCX2UMZaa37N6LYGs+9p8CwcvRDKRFLC//DblEHuLhs9CaYBI5hL6Vsz5kv1BEXfDtC3p+C5sX5Kn+mCqRjrR3wcAsR+mI2eys5EeaJGYOIilqdAxEoDGYM++bFVnzmx9dL0/cukit4RFTM7ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZEQ/4pyzP/NyAQlLMWXpMknQ+oeasXoXx/9Gb7kYcYs=;
 b=FVnfFI6bCieqach9mRPvnNkOP5RRL9sKgcLMez9zTy1t54kw6/1rF7CK2DeqqpUkOUCWEUmceQFQeKUhc8cRTqso0ZtR3U0gxrd+wylvwjjUjcWFwM8looeMRxGVHgOBG8/+ZUpevon2UcqE/2ogSUdIdZlU4fyJ68iVi3wOikg/sRpB65cEqUB2qmOG7o9jJiQEFfUIwl19/+A3XjKiBGkssrqYyozdHJAByfKM1Gli70jIjMREBP08JqJAF8MlM6Ud60iKBsarHIsQ75E5qiKPb2dfvDS91ZtVag9/2qHD3RbjbAEI7XGTvlfgTA0aRlKcgfyikwPn7FlsYf2ucQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZEQ/4pyzP/NyAQlLMWXpMknQ+oeasXoXx/9Gb7kYcYs=;
 b=cEkmsGPx6vbq0vmPKdV30zVE4mTVQpVJI8axmyRFd8XQyBZSnA1oeVbPvzBnRDvLzV5RtRHXtFMyBIXQ5lFqbR6idNy05gV1ND7uxMxepzPf9uDsyPevBtmV4d2Ngy+4Y98alaJkQxSXiebl7CJJy3+6P7QW0+ks2SWOL008PgQ=
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com (2603:10a6:800:212::5)
 by VI0PR83MB184113.EURPRD83.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 21:46:35 +0000
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81]) by VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81%4]) with mapi id 15.21.0731.000; Mon, 14 Dec 2026
 21:46:35 +0000
From: Felix Marti <felix.marti@microsoft.com>
To: Frank Li <Frank.li@oss.nxp.com>
CC: Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston
	<matt@codeconstruct.com.au>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Sam Agazaryan <samagazaryan@google.com>, Alexandre
 Belloni <alexandre.belloni@bootlin.com>, "linux-i3c@lists.infradead.org"
	<linux-i3c@lists.infradead.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v2 1/3] net: mctp: i3c: read drvdata under
 busdevs_lock in mctp_i3c_remove()
Thread-Topic: [PATCH net-next v2 1/3] net: mctp: i3c: read drvdata under
 busdevs_lock in mctp_i3c_remove()
Thread-Index: AQHdjBSW9C7+0vH/S06bBtP/PjjEjw==
Date: Mon, 14 Dec 2026 21:46:34 +0000
Message-ID: <VI0PR83MB0590DF9191CE6FD2042C2EBAF2502@VI0PR83MB0590.EURPRD83.prod.outlook.com>
References: <20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com>
 <20261213-net-mctp-i3c-v2-1-f9e8ad8b04b0@microsoft.com>
 <ayBMqSI2OVDZtQLo@lizhi-Precision-Tower-5810>
In-Reply-To: <ayBMqSI2OVDZtQLo@lizhi-Precision-Tower-5810>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: VI0PR83MB0590:EE_|VI0PR83MB184113:EE_
x-ms-publictraffictype: Email
client-request-id: 029c3fb0-1c6d-4ad3-abfa-a9889cf35225
request-id: 815263b7-7dc6-447a-7800-08df5a2bb965
x-ms-office365-filtering-correlation-id: 815263b7-7dc6-447a-7800-08df5a2bb965
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|7416014|366016|22082099003|18002099003|38070700021|10067099003|7146999003|261022105027099003|261028144727099003|261026140227099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: AnIttGyvdMbPw7cdWPsuw35rKVEhUYxR7gPlJq6e/5GnMfcpgCELb5aDynUyS6x3JR02qsSqeYo+vRXbpk5qZ9pG+e37qodsOvxNtUSJKBL9ifuD6bjthIpJJi4kbkP3sxOaCjDuYTGr044GFOMMhBCTPvNEq44I+Vj6W6MVbOEYd7YE365BXv6Wpj/pK0ubvO5T1fg0lM0iBNRRuVjH5F8m0+jMs5flCUBxhcUD0doxbH2OAthzMKenAA9kwUpzbCpNChNbsHEt/mMeNMUS4aAZN0PZvgQt4i2+zQ/s2tAKgW4Guqhi5V/ec5r1ShGuuOgB+niYSCRiXgUAzkT+rKhMfcRuwI5xDGayqrw2q45z4YXHFti6XK7XjHO2OeHHSv4RtpfKZl9XClSSoQFgUphtvQSqphv/3miJNxUFGFXLLwI8gHdxyOsT/fV/tj33UgX0pYmS8/wUJ9N59EXuidxIdsdGBEv9RiW1NNqTUPREGAQ1ZzY40N7o1oj8x6sxMqOB6fWD025Vjj4OJRSBHZSq2JoxUBkVFEBr74fHgOiJIyMJgoL3dLzGCh4kIpUUTFL0XStR4cVGtgsPw0o7hrTUIP/i5QZeXKsjy42gKSxEXWhZZi6y8E/Fx+nneeSHvqUAI1lEINYN1sAN6JU15v/OeZObjYXdsFbGu6I+7XR6MMI8Yj31dnZTdmXt+FAbOQKYXJIS2GgjGlhZxdJeP4j5OX50Ire5WpLWWJJjDG8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(7416014)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(7146999003)(261022105027099003)(261028144727099003)(261026140227099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?wl2GXNCxYC+pWV5jbTZ4LM8tT83XRRGYPxJ9glXX4Uw6Ezl1dEd77tUuTU8r?=
 =?us-ascii?Q?DrRvRxwO369WzdoANpxIJba0+gbqaUpE0SaULHWxbvgxmUGLf5WkUGTWQ1sa?=
 =?us-ascii?Q?fRnsVQoO6QU/Fpeg5wCSdO/oHuT6EA1nsb1YKvu9O4/O5xDQ9w3ljYizqZQO?=
 =?us-ascii?Q?iBdlTTAZjkBLtMTf2IdABp5doWWMcTgsbiz0MbWufZySZD3+IYxkXrTApTof?=
 =?us-ascii?Q?KDeROr/ifNjv8F+5OO5KlGKX8APF9fhG70SiBYYAUXUMW+/ITUgyQiVNkE4G?=
 =?us-ascii?Q?TBmB00xQr3QFcM/fF6uHsyRkf6/u7YPQLlSQjkk3C7eHom3S6GantlYFSdJ2?=
 =?us-ascii?Q?wpl+quSjoYmZmLFSNRz2kSdZD2MBVHerZP+m85/SoeV2LYBUn3WCgtr3okXE?=
 =?us-ascii?Q?M+hrHgeOF6dvquwsf3KdXblF6Q7klGEoLV3yLjSaEjN50apf/CC1gCWr6iXn?=
 =?us-ascii?Q?g1cE5uTt4faUuQIU93dbfs5MRpmJfW7xad40E9NzrHr84Qb5LwjM/h8hkJem?=
 =?us-ascii?Q?h35/0Kwhv+Ti273gQ8r+Hr2JGUh1c0JhjW6jVnSxCmlhpQ69rDpZRxc1amI9?=
 =?us-ascii?Q?bwzSg2WSqidLl/MlTVsV3z5eiuFtlCMntlJYt7a1BlTTh2SCJw0ihyBiClwx?=
 =?us-ascii?Q?f+GW/lLTPw40GktdWJJYyj4MxVuOiYgv+6+CMJ8emJIED6FhfzYtpcGqqX8/?=
 =?us-ascii?Q?+fOtSv/l2SuF3IQ0MbMv4r0/tDkS6zk+8WqyQhcoOeFmARPWhQGcA/cJhS0I?=
 =?us-ascii?Q?7tBbT+pG4lC1AvaTBXxcmuROskYrDBvezzcASTOKGW2ctbrsmFlGlAScKfP8?=
 =?us-ascii?Q?Zotf8cKOQ07jVine2B1qXKfa6PizySj8yvLCyD4P1jhwEHeS4ZvICrPzp5Lr?=
 =?us-ascii?Q?det/2UgNd8Z600FGvJtukIzN48UjAY9veI37Df2hUVzwncuBPatepmG/CKm6?=
 =?us-ascii?Q?Fqikj+X9NA3Go+mex5RcqJia97xve76r4kNsKYXUtMmTLzotm0zdMpNMJbem?=
 =?us-ascii?Q?eQ38P9Do6do2/Vpl1uWJ3t8j/NQQVf2RO6KhfUv/CdKrtt/xi0Oq9oLlgSC4?=
 =?us-ascii?Q?fBJEDNpuvHbbC+Yb1U8W3KxoKjyqLvTlH2rK7xcU3fGawC8qvf2AFUMAixCN?=
 =?us-ascii?Q?QPQ7aw/Q8xPkxRTXcQjrWjA03heaIvHQC3AqtTcT8J9Gd5udx480S8Zr8buJ?=
 =?us-ascii?Q?V056dLAhEtzzkiQ+EVlBIlQWV1GfEQo+/4GSS6bsZkQlqqeUuWXrqnUOlSAZ?=
 =?us-ascii?Q?aDE5TpAo6Eqdpa6KkToiiqNs81dwUKtAsahxscY3YXBrDVqXVb9N8WzTfUz8?=
 =?us-ascii?Q?K1w2P2ajCS2NVVAQMvpVZb4Fw051QKR/OfelsXymZgdE5ou14zunhX70EXpB?=
 =?us-ascii?Q?OW1neMf3KHq+lAz6GsAiYOAXX30Dt4iyYAMpmSJ9YOel+PwLoYhIlF+4rVe7?=
 =?us-ascii?Q?eKm34adVVsGglZZ4XFJz0SFC1RtEW3ZVRc8EH+6ckdvO/KKb9S6pH86guquX?=
 =?us-ascii?Q?XKo+LN2N1WYe0J7nclC2eMCv1xlz/gD9Z0QD/aU5jrqr0stxa7r5WrbdAah0?=
 =?us-ascii?Q?hc/fjBYJDeD9VPRnL7VjhbqYtoo0PBnWNFEAnYJIr7j1vYlX8t1/M4Ddrevd?=
 =?us-ascii?Q?nws5weIlMA3V3vlxe3x7WBizkQ+R73JJxI1bPoe4ENoep2wtEUhqzFZ43zU8?=
 =?us-ascii?Q?ASOahQ=3D=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VI0PR83MB0590.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 815263b7-7dc6-447a-7800-08df5a2bb965
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 21:46:34.9622
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SnHmGvESv36pLgYXmTwinEu9tiYaswEP3aKL8ETwY9L6yxMSlvyVGjsZPZJ9GrJjHvyTmS3Aj5W9dnzNbbrdFiNH9RBASfer+KpbybG2pzU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR83MB184113
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_134642_313883_CE0B7C02 
X-CRM114-Status: UNSURE (   4.65  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank,

Thanks for the review. I'll move the detailed audit note in 1/3 below
---, but keep one sentence on discovery and validation in the commit
message, since the netdev process asks for that. I'll keep the QEMU
example in 2/3, without the audit narrative, and add
mctp_i3c_device_get() in 3/3.

Thanks,
Felix

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDDC606A32F
	for <linux-i3c@archiver.kernel.org>; Wed,  9 Dec 2026 11:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SafV+DzG;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=d16IRRci
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aqa8B8HuhVUfFLq0xIwBlMETbMseL6JCy53ktibpAOk=; b=SafV+DzGsxFHHfTgvGm0QjumAf
	FwIsOBGxzSJYCE0iN6sO9o7MKsm6X9Nl0tDdOjut7obC88skh3QI62JCi7QaKPEdPcd2f2JV5Ylp8
	IUY4sqgWSUvlCGcsClqKMpcK9prvjJHg+625DH2/A6X7JeB9ktbyqLDpAGgfuvUi7nzvDToj3ZMUJ
	gqfsTrqDuYx8YZXoDqeyetYbU+QjX2EiD2cudiAh6ykzRnWzF7l8bEb3ruqCnfJ4VvnJRlyECE92m
	eqPZ04WJo1uDb6yP6DRgvuJg3iocucnpDYKtZL5eWZuvtu5+iybDnCByczb15iDpxs/rYEvT0YkWj
	vp5kQg8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFzD-0000000Bsf6-1XCJ;
	Wed, 09 Dec 2026 11:37:27 +0000
Received: from mail-japaneastazon11011055.outbound.protection.outlook.com ([52.101.125.55] helo=TYVP286CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFzA-0000000BsdO-1Ojl
	for linux-i3c@lists.infradead.org;
	Wed, 09 Dec 2026 11:37:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bY3MoBnnwkCaB04F4TIS5ipVC8TqHfqKfAyW5wFHAqPyPDM/YQOd6LtDIFyCX/1JsFdDx0zGBVMGZ9FGPDaUUww8xb35o0v3/jMo7y147Dt3XIkUvGt9g/ClG5jYPqneviaDjOU6bWQRRhrF7f2r9yqcGtTNGWEZBQtGUMgv6fetD2iMUWOhGjyu8rFpf1rtkVksm+O6jWhljyFciHQnONSeBela5XKMAZk85iiIs0ROjkS9NZktQ63CRNzLGxu8UMsnSSyJPEvFgjgmMA4/VeRHIspf6s8C5RkR8Ip5wq0oMfKr9CLtHKrSCSqI3wBB9oVHmg3csqNfwWd2D+AByA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9t36kT246349loCD5WzCRWe1OwHdtPa58oLVUXXb4qI=;
 b=wYzWtKCaDDNpOSxrtwpFsgbWqJ0DaH5bm6qSc171NzQopyCbgNztKlWr7lqu1eqUwcquV6CdEa1qrNQWWNz/cBEVgoBWejdluthMTcreeloQp0Dl4a73xTgq1usyCykR3et/Ljpi6KA5TvPmRVLAnp/oBDtbMke9IR2lDIw+kpoZZnlCQNVc0R9udua/7PdyY3AcZP4mq0CIp2hae9R7kd4Ezim7uNl7tooUV5ii+Q+ZI9dKG4MQmo91EFUZBe/oiZhwEiMAVwh7HeL8npEbqgRz6JyTRm4oQrL/tEJAOapqZVc9sbWC32jx/X6Gi5JwGjhGB2EYaLtzToFIibdhtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9t36kT246349loCD5WzCRWe1OwHdtPa58oLVUXXb4qI=;
 b=d16IRRciEXKEY3+X67qRoIWMMcDB4CMjJ9OklupSL98XVsgLNPiRq6jjq3hHsYm/UF8KHerSgdRGXbimIBTbZc5qIJETDe6PQRqNxuywEQIhVTrf3YYgmJXoL5I/y9B3+Mmg54xqKAgbvK8x9Brzf3ul2dq0ghbdmyHdshrGLmw=
Received: from OS7PR01CA0191.jpnprd01.prod.outlook.com (2603:1096:604:250::10)
 by TY4PR01MB13821.jpnprd01.prod.outlook.com (2603:1096:405:1fb::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 11:37:16 +0000
Received: from OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:250:cafe::5a) by OS7PR01CA0191.outlook.office365.com
 (2603:1096:604:250::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 11:37:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003D.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:37:16 +0000
Received: from [192.168.1.82] (DEU-5CG6192QFB.adwin.renesas.com [10.226.92.71])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 62D7F3000207;
	Wed,  9 Dec 2026 20:37:06 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Subject: [PATCH v4 0/6] i3c: renesas: Add RZ/G3L support
Date: Wed, 09 Dec 2026 11:36:58 +0000
Message-Id: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NzQrCMBAE4FeRnI2km5+2nnwP8dCkG41oW7IaF
 Om7m+pBRRCPAzPf3BhhDEhsObuxiClQ6Lsc1HzG3K7ptshDmzMDAaYQIHgbUs+JtvEwOIqOQ20
 MD9Jx65pKW1X5WkmW50NEHy4Per15ZjrbPbrT5E2NXaBTH6+P71RMvT9uUsEFl6JRpQeNutCri
 B1SQwvXH9l0lOCdMj8oyBRgaWxVgqit/abkiwKhflAyU14LcMabWpXtJzWO4x2pbpswagEAAA=
 =
X-Change-ID: 20261020-divo-ssgrlpcsrc-2966-i3c-bca85b48f943
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>, stable@vger.kernel.org, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816225; l=3798;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=0qbB+aZrgxqeT5IsZf/f6h/SXF9Qq9H59a6eIlWTJZM=;
 b=330Ns64cRjzwBza18Dw/bqyLUdDLu+q+Ewd7GmMuQ3IrYHqcKHGWlO0UPAGqJ/EdEWNyRFmLo
 2MxZunlcIfhBwXKjTF994Blnkg6nzAEnzTYyznAtRWpaW8JQ6R1w7yQ
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003D:EE_|TY4PR01MB13821:EE_
X-MS-Office365-Filtering-Correlation-Id: 379b171c-a4c0-4b0b-320e-08df55e8c68a
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|82310400026|376014|7416014|23010399003|6133799003|10067099003|18002099003|3023799007|13003099007|921020|261021123027099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261026140227099003|11063799006|56012099006|261102123227099003|261009221227099003;
X-Microsoft-Antispam-Message-Info: mVVOgcPeE3+OwB3mAScToWv8MORR7G3I2e6OsFoK+KhAbt17MtuUFzCxqcg4YoSEJypgqdCdv+Mz5MGa68QISpZSWO8touNRDBYWgUZSiPuNtn0u7Z5jtvwplADy1U7gX69DVq1pDS9bblI166BtrLhn3v/F40bfY7qlnoaI02bScFrkl5WI/jKx2AvUyorRy+9cjStprzgYaV+vFgDI9g7AyWPlYui1wE/qvYQPUBGpXQiIb3ZXC9vfjxRHlY9BnaKa8PJ1vX7e2AQT3hPEJoPIJ2M8qUCzmSRUVEbPlNLPuI1xv7CrC0+G8v60y5ocs/sS3bJw4chqOH+ohZde4fGi5blUkXkHtupNrsE6mFi0CkGnjHbpcAzZcdGm16J/FMmgCQlN3yqcT5BUIAgKQG/43f7ZIkGu5eQabTWZwXzT5SGkWYaMwzvglNXxTQVQjVtYCfuratHcZdWDMU1YeMIKCcAJSqluLMbSbuJHlJxmPTIUwJSVwBH9yKiYj1c6/yXJjuZpIr+lYElr6mv0hBV6p0Gtsdq2zycYfYUIxIssINK0v3W/qOhEahF9nec5Dz0eLk8ytgjty/OnhUSY/bHawjOlNuB3ha7g+W1fD6a5xW5xu+miCWCKt419t4ks+nWxW2rJNHl+yXFdpuPNnLz/8iSSeoSmUeSCYzqyQOGsVFsdhb4y6R94TUsbAJpR
X-Forefront-Antispam-Report: CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(7416014)(23010399003)(6133799003)(10067099003)(18002099003)(3023799007)(13003099007)(921020)(261021123027099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261026140227099003)(11063799006)(56012099006)(261102123227099003)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ra22r3i+dTuA4nX272/HfzPuC1SAwvdaGvRxso41xYn/2ueH6qeeMof78G78v0DLVooJQCI6+ObCHmcIAERyyE5qAWALh7nWfgZP14oy8kFPFC6MP/auJnVDAZhxJlO/jhGXX8SDSwqYF5eFA7FOqS93jrFryu2L8H5hZC7pZ4piqYMC2TmdbWxsUxve13TJNaihFJPXz0Xl/gBNf3XUUJGUeuBVu1C0LNoyZxSq/WCv6+MW6zMkgXV3K/dYY4Fh/zvGTCyYwg1zqm8GJPCUg1HEwSvq7RI4nNgGpyern1FZFOuhbg7aQ03ddZoVsKE8WVA3kxNiCPxdAfe4Jg3cYH77j8GvkJwj8V86Mrl8nrh5DYt/Q6ASqLdYkTrB8CDd1DZCX/IiQU/m0YH/JL3y1Q0d/F387te2AB0PXNf1zoo3t5gGNiqWFcmYSELiqcii
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:37:16.0977
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 379b171c-a4c0-4b0b-320e-08df55e8c68a
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB13821
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_033724_386359_41F7FC54 
X-CRM114-Status: GOOD (  15.79  )
X-Spam-Score: 0.4 (/)
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgp0aGlzIHNlcmllcyBhZGRzIEkzQyBzdXBwb3J0IGZvciB0aGUgUmVuZXNhcyBSWi9HM0wg
KFI5QTA4RzA0NikgU29DIGFuZAplbmFibGVzIHRoZSBjb250cm9sbGVyIG9uIHRoZSBSWi9HM0wg
U01BUkMgRVZLLgoKSXQgc3RhcnRzIHdpdGggYSBkcml2ZXIgZml4LCB3aGljaCBpcyBpbmRlcGVu
ZGVudGx5IGFwcGxpY2FibGUgYW5kCm1hcmtlZCBmb3Igc3RhYmxlOiBvbiBhIHB1cmUgSTNDIGJ1
cywgdGhlIEkzQyBjb3JlIGxlYXZlcyB0aGUgSTJDIFNDTApyYXRlIGF0IHplcm8sIGFuZCB0aGUg
ZHJpdmVyIHVzZWQgdG8gZGVyaXZlIGEgemVyby13aWR0aCBvcGVuLWRyYWluIFNDTApmcm9tIGl0
LiBJdCBub3cgZmFsbHMgYmFjayB0byBtaW4oMSBNSHogRk0rLCBzY2xfcmF0ZS5pM2MpIGxpbWl0
IGluc3RlYWQuClRoZXJlIGlzIGFsc28gYSBzbWFsbCBjb3NtZXRpYyBwYXRjaCByZW1vdmluZyBh
IGNvbW1hIGFmdGVyIHRoZSBzZW50aW5lbAppbiB0aGUgY29tcGF0aWJsZSB0YWJsZSwgZm9yIGNv
bnNpc3RlbmN5LgoKVGhlIHJlc3Qgb2YgdGhlIHNlcmllcyBhZGRzIHRoZSBEVCBiaW5kaW5ncyBh
bmQgdGhlIFNvQyBhbmQgYm9hcmQgZGV2aWNlCnRyZWUgc3VwcG9ydCBmb3IgUlovRzNMLiBUaGUg
ZHJpdmVyIG9ubHkgY29uc3VtZXMgcmVzb3VyY2VzIHRoYXQgYXJlIGNvbW1vbgp0byB0aGUgUlov
RzNMIGFuZCB0aGUgUlovRzNTIChSOUEwOEcwNDUpICh0aGUgdGNsayBjbG9jaywgdGhlIHByZXNl
dG4gYW5kCnRyZXNldG4gcmVzZXRzIGFuZCBzZXZlbiBuYW1lZCBpbnRlcnJ1cHRzKSwgc28gbm8g
ZHJpdmVyIGNoYW5nZXMgYXJlIG5lZWRlZDoKdGhlIFJaL0czTCBpcyBkZXNjcmliZWQgYnkgdGhl
IFNvQy1zcGVjaWZpYyByZW5lc2FzLHI5YTA4ZzA0Ni1pM2MgY29tcGF0aWJsZQp3aXRoIGEgYWxs
YmFjayB0byB0aGUgcmVuZXNhcyxyOWEwOGcwNDUtaTNjIGNvbXBhdGlibGUgb2YgdGhlIFJaL0cz
Uywgd2hpY2gKdGhlIGRyaXZlciBhbHJlYWR5IG1hdGNoZXMuCgpUaGUgYm9hcmQgZW5hYmxlbWVu
dCBpcyBndWFyZGVkIGJ5IHRoZSBTV19JM0NfRU4gc3dpdGNoLCBhcyB0aGUgcGlucwphcmUgc2hh
cmVkIHdpdGggUklJQzMgYW5kIHRoZSBhdWRpbyBjb2RlYyBiZWhpbmQgaXQuCgpUaGUgSTNDIEkv
TyB2b2x0YWdlIGNhbiBiZSBzZXQgdG8gMS4yViBvciAxLjhWIG9uIHRoZSBib2FyZCB0aHJvdWdo
CnRoZSBTWVMuMyAoSTNDX0lPVlMpIHN3aXRjaC4gQXMgc29mdHdhcmUgbmVlZHMgdG8gdGVsbCB0
aGUgcGluCmNvbnRyb2xsZXIgd2hpY2ggdm9sdGFnZSBpcyBpbiBlZmZlY3QsIHRoZSBzZXJpZXMg
YWxzbyBhZGRzIHBpbgpjb250cm9sbGVyIHN1cHBvcnQgZm9yIHRoZSBJM0MgcG93ZXIgc291cmNl
IG9uIFJaL0czTCB0b2dldGhlciB3aXRoIHRoZQptYXRjaGluZyBib2FyZCBkZXZpY2UgdHJlZSBj
b25maWd1cmF0aW9uLgoKUGF0Y2ggNiBkZXBlbmRzIG9uIHRoZSBiaW5kaW5nIGluIHBhdGNoIDMg
YW5kIHRoZSBwaW5jdHJsIHN1cHBvcnQgaW4KcGF0Y2hlcyA04oCTNS4KClNpZ25lZC1vZmYtYnk6
IERpb2dvIEl2byA8ZGlvZ28uaXZvLnN4QHJlbmVzYXMuY29tPgotLS0KQ2hhbmdlcyBpbiB2NDoK
LSBQYXRjaCAxOiBGYWxsYmFjayB0byBtaW4oc2NsX3JhdGUuaTNjLCBJM0NfQlVTX0kyQ19GTV9Q
TFVTX1NDTF9NQVhfUkFURSkKICB0byBhdm9pZCBydW5uaW5nIE9wZW4tRHJhaW4gZmFzdGVyIHRo
YW4gUHVzaC1QdWxsIG9uIHB1cmUgc2xvdyBJM0MgYnVzZXMuCi0gTGluayB0byB2MzogaHR0cHM6
Ly9wYXRjaC5tc2dpZC5saW5rLzIwMjYxMjA0LWRpdm8tc3NncmxwY3NyYy0yOTY2LWkzYy12My0w
LWY1MDJjNmY2OTQ3ZEByZW5lc2FzLmNvbQoKQ2hhbmdlcyBpbiB2MzoKLSBSZWJhc2Ugb24gdG9w
IG9mIG5leHQtMjAyNjExMjcKLSBEcm9wIG9sZCBwYXRjaCA0IGZyb20gdjIgYXMgaXQgd2FzIGFs
cmVhZHkgbWVyZ2VkCi0gRmxhdHRlbiBtYXNrIHN0cnVjdCBpbiBuZXcgcGF0Y2ggNAotIExpbmsg
dG8gdjI6IGh0dHBzOi8vcGF0Y2gubXNnaWQubGluay8yMDI2MTAyNi1kaXZvLXNzZ3JscGNzcmMt
Mjk2Ni1pM2MtdjItMC0yZTc2Yjg3MjA5YmJAcmVuZXNhcy5jb20KCkNoYW5nZXMgaW4gdjI6Ci0g
RHJvcCB0aGUgImkzYzogcmVuZXNhczogQWRkIFJaL0czTCBzdXBwb3J0IiBwYXRjaCBhbmQgZXhw
cmVzcyB0aGUKICBjb21wYXRpYmlsaXR5IG9mIHRoZSBSWi9HM0wgd2l0aCBhIGZhbGxiYWNrIHRv
IHRoZQogIHJlbmVzYXMscjlhMDhnMDQ1LWkzYyBjb21wYXRpYmxlIGluIHRoZSBiaW5kaW5ncyBh
bmQgaW4gdGhlIERUUywgYXMKICBzdWdnZXN0ZWQgYnkgS3J6eXN6dG9mLgotIFNwbGl0IHRoZSBj
bG9jayBhbmQgaW50ZXJydXB0IGNvbnN0cmFpbnRzIGluIHRoZSBiaW5kaW5ncyBpbnRvCiAgc2Vw
YXJhdGUgaWYvZWxzZSBibG9ja3MgdG8gaGFuZGxlIHRoZSBSWi9HM1MgZmFsbGJhY2sgb24gUlov
RzNMCiAgbm9kZXMuCi0gU29ydCB0aGUgJmkzYyBhbmQgaTNjX3BpbnMgbm9kZXMgYWxwaGFiZXRp
Y2FsbHkgaW4KICByOWEwOGcwNDZsNDgtc21hcmMuZHRzLgotIExpbmsgdG8gdjE6IGh0dHBzOi8v
cGF0Y2gubXNnaWQubGluay8yMDI2MTAyMC1kaXZvLXNzZ3JscGNzcmMtMjk2Ni1pM2MtdjEtMC0z
MGE0N2YyNWU1MTVAcmVuZXNhcy5jb20KCi0tLQpEaW9nbyBJdm8gKDYpOgogICAgICBpM2M6IHJl
bmVzYXM6IEZpeCB6ZXJvIEkyQyBTQ0wgcmF0ZSBvbiBwdXJlIEkzQyBidXNlcwogICAgICBpM2M6
IHJlbmVzYXM6IERyb3AgY29tbWEgYWZ0ZXIgT0YgbWF0Y2ggdGFibGUgc2VudGluZWwKICAgICAg
ZHQtYmluZGluZ3M6IGkzYzogcmVuZXNhcyxpM2M6IEFkZCBSWi9HM0wgc3VwcG9ydAogICAgICBw
aW5jdHJsOiByZW5lc2FzOiByemcybDogU3BsaXQgU29DLXNwZWNpZmljIG1hc2tzIGluIHN0cnVj
dCByemcybF9yZWdpc3Rlcl9tYXNrcwogICAgICBwaW5jdHJsOiByZW5lc2FzOiByemcybDogQWRk
IFJaL0czTCBzdXBwb3J0IGZvciBzZWxlY3RpbmcgSTNDIHBvd2VyIHNvdXJjZQogICAgICBhcm02
NDogZHRzOiByZW5lc2FzOiByOWEwOGcwNDY6IEFkZCBJM0Mgc3VwcG9ydAoKIC4uLi9kZXZpY2V0
cmVlL2JpbmRpbmdzL2kzYy9yZW5lc2FzLGkzYy55YW1sICAgICAgIHwgMjcgKysrKysrKysrKyst
LS0tLS0KIGFyY2gvYXJtNjQvYm9vdC9kdHMvcmVuZXNhcy9yOWEwOGcwNDYuZHRzaSAgICAgICAg
IHwgMzUgKysrKysrKysrKysrKysrKysrKysrKwogYXJjaC9hcm02NC9ib290L2R0cy9yZW5lc2Fz
L3I5YTA4ZzA0Nmw0OC1zbWFyYy5kdHMgfCAyMSArKysrKysrKysrKysrCiBhcmNoL2FybTY0L2Jv
b3QvZHRzL3JlbmVzYXMvcnpnM2wtc21hcmMtc29tLmR0c2kgICB8ICA0ICsrKwogZHJpdmVycy9p
M2MvbWFzdGVyL3JlbmVzYXMtaTNjLmMgICAgICAgICAgICAgICAgICAgfCAxNSArKysrKysrKy0t
CiBkcml2ZXJzL3BpbmN0cmwvcmVuZXNhcy9waW5jdHJsLXJ6ZzJsLmMgICAgICAgICAgICB8IDIy
ICsrKysrLS0tLS0tLS0tCiA2IGZpbGVzIGNoYW5nZWQsIDk5IGluc2VydGlvbnMoKyksIDI1IGRl
bGV0aW9ucygtKQotLS0KYmFzZS1jb21taXQ6IGU1YWFkMmJkYmJlZTc4MzYxMWQzMjU5OWY4OWNl
YTNmMTJmOTU5M2QKY2hhbmdlLWlkOiAyMDI2MTAyMC1kaXZvLXNzZ3JscGNzcmMtMjk2Ni1pM2Mt
YmNhODViNDhmOTQzCgpCZXN0IHJlZ2FyZHMsCi0tICAKRGlvZ28gSXZvIDxkaW9nby5pdm8uc3hA
cmVuZXNhcy5jb20+CgoKLS0gCmxpbnV4LWkzYyBtYWlsaW5nIGxpc3QKbGludXgtaTNjQGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1pM2MK

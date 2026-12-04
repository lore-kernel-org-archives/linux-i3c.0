Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC5B606A686
	for <linux-i3c@archiver.kernel.org>; Fri,  4 Dec 2026 13:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g9O0Pmnh;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=AwyGrBmF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gIMrX58zCiZSZY1Oljz4l4vNkKEiWCdehFW3gvZs5Gc=; b=g9O0PmnhHBDfadsVRZEB6dLAAq
	QCYyK9Nod3ryEIWxe9Z+9IWE37QEx26HIfa3sez03DdNuYZ35MfUaVvpWcCNmFQaEKgeaTs2BUwAi
	NiB88kSnbXk43K4wgkqXCATbTOaOFTjgM749sd8XNCVsxATfQk9sC7YJKdC1iBIcZ2XOuri1B6O5M
	r6aIh3WIOygovFmwFFBJS6I76n0ABmFZCuiO5j4NRKtNPu0oNPMgVtVZ2SC8BF0Dgbw7jhOKQD9Lt
	df6DP92Smteh64dTXxFHLw0znWMsgbGhcY9jv5GbDdNQwxtq7LzefCp1O4Tq9htOVdXTkTC6OIWNw
	7CuEOK7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTGF-00000000Ndz-161z;
	Fri, 04 Dec 2026 13:23:39 +0000
Received: from mail-japanwestazlp170110001.outbound.protection.outlook.com ([2a01:111:f403:c407::1] helo=OS0P286CU010.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTFp-00000000NYN-1zMh
	for linux-i3c@lists.infradead.org;
	Fri, 04 Dec 2026 13:23:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x/clm7Hbv06ee0SVhvBuT9uvDEgafGe56uSKk+grkaclG9AImQ6r/SF5migHbDJ9jbA2MA2sdlIBzLRQwlIZHOyFtnioSf1HwwbFFVVf8DqJ5Sk/Z46XZONALtbBU64oChFfhRP0uOA7lsZCViz0BJb2RecKEBa0iFw8bt9nP+JM0GOfqS7nVyOv6VjdqtWZtgsGUObxGyXA09agFOji6x9HETNd0+2fHvhxOgS3dWWsB34DaDJPSwlh+pjEq/3nTAGO26+XtOOlqkskZCbiK6M2Peu0zwSx18aU8KZOeTq73qfZiKXPY85rLc4v0zpJD6a6kQPPzp6D5Z0mVoXXPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C9hHnSel1xXxvqhpqiUjfdIIu9jhjMD0dMpbMzGcoH8=;
 b=lrf5moIf2sPgW28kJEPirawo3Th/RQAB9FKqxeRkKdtZ/0fcbuZMh5Ky5PH5HZgOkxVfa9JdfW4OpSG3UGxIloa13LMslZOtwEXGo3KUEaOKn6QTTYlw4rJQ4VX5ddsgOUmyiVUyyj0odL0DT0u3rmhZGU28XXFTdZ+mDLWESj2msMrJ7tLkAfUblbUVuKMwjWkhgIdTHH0LLhBA/zuNI8GReTXkllELtfdc8u/T/JjxzwDJ4Pf4DyUUdt8EXviC5/vnUzEKqhL8klM2HY/5EoqNmwJaqfNxyzqbe47zdIdJb2a3uPIahjUmC8bLkuvC2uEr1ixNYg7KE0OKlyMeNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C9hHnSel1xXxvqhpqiUjfdIIu9jhjMD0dMpbMzGcoH8=;
 b=AwyGrBmFpa0g3OfJdHMkZE0sTSFzmQre7oLRL0I+7E6YhAA7DHY0dLogVYenu4csln+98It3hKcI4SeFfYJLQW0v2T5Q7eZj1EQJpiMPgqhn2W/FIq1juQODb7y2/MxmoU2zRTtRon5mDfTK2N8V7W2U2Rq50sMiIGd0FiaLICY=
Received: from TYCP301CA0049.JPNP301.PROD.OUTLOOK.COM (2603:1096:400:384::13)
 by TYYPR01MB8181.jpnprd01.prod.outlook.com (2603:1096:400:114::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:23:01 +0000
Received: from TY1PEPF0000BAD8.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:384:cafe::50) by TYCP301CA0049.outlook.office365.com
 (2603:1096:400:384::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:23:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF0000BAD8.mail.protection.outlook.com (10.167.240.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 13:23:01 +0000
Received: from [192.168.1.82] (unknown [10.226.93.179])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id A0ED83000226;
	Fri,  4 Dec 2026 22:22:54 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Fri, 04 Dec 2026 13:22:04 +0000
Subject: [PATCH v3 4/6] pinctrl: renesas: rzg2l: Split SoC-specific masks
 in struct rzg2l_register_masks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-4-f502c6f6947d@renesas.com>
References: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-0-f502c6f6947d@renesas.com>
In-Reply-To: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-0-f502c6f6947d@renesas.com>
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
 Diogo Ivo <diogo.ivo.sx@renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796390540; l=1663;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=q7vSsnwRNfKw2J6nT65fEWZU2jte6SjhBcgTDZGESok=;
 b=mHlQmDvVKiwQ89QzSJLBSISv9Kx50AsdLWHwvEsvgnleLgGejDfcjLv1f6Wlr9+wFhhnZKQzK
 nw0P3G86RchA4Ened5TSDpCf9si60nFlpsgYxcX+0ieBDq234klsTDF
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY1PEPF0000BAD8:EE_|TYYPR01MB8181:EE_
X-MS-Office365-Filtering-Correlation-Id: d1b05c16-8941-44c4-6996-08df5209b877
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|7416014|11063799006|261009223027099003|3023799007|921020|18002099003|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261021135927099003|261021123027099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: RTslvQKUCBElwnpXwz0CqNuAXF+hIkMfCgSMt1ully756412Ui17RSITkD/SrvCyU2gU8KkM+8WF33z35gy5A01O23VSG1Z36yKa39OF3A+SmdIx2uEpeJYroelh1NUBGgWkhLnCUxQbgsALyAzmV0PpeLhZQIRJdU0S9mOb5J/VE7jYV5CHV35ThmFEzoz/IWPYkP1YfWYSb6nYLNqFPBzITwAlW6SdVJeOq2SG99lupHDRJKS9MD4eQJ/8Gq2eFMJYwqK8fF2kFrWcTAQOJCqIB20UGxxhwi2dHEAmMudxR9EVsL7G8wjnf4hjRigceU/+lXmH0B69lLdtZaL0v43KrzhVwtkvuP4CeO0lkiFu7y2D2gb/BDDB8R5ZfJSJL1VziOf/qtP68cxK7+nOul7ezOPbOe7bfHDgeAimluJGSlTuvlqmbiAaskX0Q8NNJLS0ZTyFKTFFnTTVw17o9hyWWhnbQPwIQk813GAF/JOW5v9phhLLLSXRaVeyxiLqnpVwcqRaDPVjgtEPe44B+Y2542y2ojzaV/6uDR+SbVih1ncJd3F17Ps6/Ecc/FcdbpbXd2zUYMOdT9xEA4h5C7B6X/4xP25NDLqX+R5rcmuHqO+O1tQfGSOrViAWoawoixRZg1rbeVSMOXDQirOwkIEcWuOcY4fw/fFKaDyVFXxC0Wknhhvu0qlctxO4tfBII5zr+7H0TGlXWh+Xl1apkGDN81gndqU52cP8iqP+IlYkI6C1eYrbFjwb+uTzAXt2
X-Forefront-Antispam-Report: CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(7416014)(11063799006)(261009223027099003)(3023799007)(921020)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261021135927099003)(261021123027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: rhhnlWrEP8kZasVtHqxl47msSvqft8+0ZQGKi2Ficw8henmSyBedAButiPEhSkwDphhXAmBJQao2yZSfHNPUZD5tG4HuOZeus4sZht+HNLTQvUFN8n3iMpmaqEKx5AGTlvaXOj7kZNtehuhiF0hgprWdNf4tYTwqhXM8kauyC0Ps/NY3yVUZ3DxPaM8kSAlgp2NsdN3kEXWkOn5B5GTGyIw1wxxQjkAFjj0uTbKSsNA7zFwpOnQ3X28MuQ5wbT4ELz7ljsD62jCOdZhepnj24YvZO0PLHDPREmRf943yU81oat82x816Ztr7xD3yIX9O5G1jz6g/s9GlOgk1CV18T1sMYi9n8xh25l5LszcI10rK8J17S8t1JN0yckT0IWp3CxexJ1oUpe+YMZjuYwJfNadFRBmFGCqRa7x6EKPUkUqLJ93yR3Pif6fC6CeLb+ap
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:23:01.2405
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d1b05c16-8941-44c4-6996-08df5209b877
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF0000BAD8.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB8181
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_052328_813925_CF6D652D 
X-CRM114-Status: GOOD (  12.37  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

struct rzg2l_register_masks declares the masks of the OTHER_POC register
of RZ/G3L and of the I3C_SET_POC register of RZ/G3S in two branches of an
anonymous union. As both branches share the same storage, initializing both
other_poc_pvdd1833_oth_awo_poc and i3c_set_poc on RZ/G3L would have the
designated initializers override each other, ending up with the I3C_SET_POC
value in the PVDD1833_OTH_AWO_POC mask.

Fix this by declaring all masks in a flat struct. While this technically
wastes a few bytes in SoCs that don't need all the masks it makes adding
new masks simpler, so the trade-off is worth it.

Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Changes in v3:
 - Flatten the layout to a single struct containing all masks
Changes in v2:
 - No changes
---
 drivers/pinctrl/renesas/pinctrl-rzg2l.c | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/drivers/pinctrl/renesas/pinctrl-rzg2l.c b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
index ca2f36c46c39..d8075671e803 100644
--- a/drivers/pinctrl/renesas/pinctrl-rzg2l.c
+++ b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
@@ -278,19 +278,10 @@ struct rzg2l_register_offsets {
  * @i3c_set_poc: I3C_SET_POC mask
  */
 struct rzg2l_register_masks {
-	union {
-		/* RZ/G3L masks */
-		struct {
-			u8 other_poc_pvdd1833_oth_awo_poc;
-			u8 other_poc_pvdd1833_oth_iso_poc;
-			u8 other_poc_wdtovf_n_poc;
-		};
-
-		/* RZ/G3S masks */
-		struct {
-			u8 i3c_set_poc;
-		};
-	};
+	u8 other_poc_pvdd1833_oth_awo_poc;
+	u8 other_poc_pvdd1833_oth_iso_poc;
+	u8 other_poc_wdtovf_n_poc;
+	u8 i3c_set_poc;
 };
 
 /**

-- 
2.56.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

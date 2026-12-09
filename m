Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE69606A31D
	for <linux-i3c@archiver.kernel.org>; Wed,  9 Dec 2026 11:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RallPeET;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=jUskkgdF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gIMrX58zCiZSZY1Oljz4l4vNkKEiWCdehFW3gvZs5Gc=; b=RallPeETpvJXEO/xGmcwFxRlvS
	JCz8SYUe59d12lZww3hA+tc5zixnffYluHtiH9AcAgWuyYQJxtmo5C0CaTFUItd7neY0i7eDAsnKa
	EBHq11pHoHAzQDXkDRCUpE9blP7f7J78dAKFlSI+QjqsOTxYrXjzCe8ktQYjk7WM3aSHOcfvRZuUP
	CsC8j+a1p2JkRZV+iS0QS2ROAyHXV8MCgMgBb6FT3B/CdMIA1HRraP7SCnlEK5DoHYm4zQfgCdYJ1
	7eK8+tMb/VPkiX4UGHphzvVKOiUqB0+pIzrCLzDF7UgAnfqCO84FHFUbJ8bEiCpOQEpoAAywhPTD2
	WeJxzoQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFzp-0000000BsoS-3bhW;
	Wed, 09 Dec 2026 11:38:05 +0000
Received: from mail-japanwestazlp170100003.outbound.protection.outlook.com ([2a01:111:f403:c407::3] helo=OS0P286CU011.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFzn-0000000Bsnk-0NaQ
	for linux-i3c@lists.infradead.org;
	Wed, 09 Dec 2026 11:38:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TL89hcB00I257tmby0nBIIfCwEy/aBDs5bjtQjBBFcHj13uSgQV34eY91GpYOZdQSku9W4XPEiqFyJUrenoaTPvlsJSmT4M2Ydt6KKQro31z8ae+18sFpZyudRh3eHWhSvYBeKiuB61nGpTmA+xDVjnLSXo+0t//5UcmpXlFg6krRnZsaGbhv6SdQhalmEkvH40dqGjsGb24AoidiAwrrSIjOdzxwoEq8HOt1Cvwtz6WF+WvRPTAveMMFc8oH9D+5okp+eJENmIqkiltDq4h/eIg6yXIrfP6v0yJ35ApaQi9HiYt6oxdjnAKoHb182gwtoW6RKlLvCSwEb6zpBYUUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C9hHnSel1xXxvqhpqiUjfdIIu9jhjMD0dMpbMzGcoH8=;
 b=sZBcuqOnrqZzvFr9LJgdUYz2s3AhSm3Lnu6qeDVexDTHg3KXu+Lsef7WuNzq0bM1aXHzekMwSRz1vifYHgcvKlMd7TxGfmxBp3rjo0JUIGPF14gcbXXDC0vrtMCa8Mbzi6H4/82OCwOrliBG1z08luGcCIwbMrdyInQXLn6Yd26riFQ0t3755j++fkRdrFAhVq1kEfg/IVvnEMhaqPMt053hGPwIyh8+ag6q1FyvtBt0NzK/FN/FanZ0CwYCYkE0gQBkbAUvNWqG1hycnPY6bIBRuIinKe9CtdjK3+qN5PKoADz/ynVkS0p95s+pFklW14N7VvkLIFtYrusz22yfYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C9hHnSel1xXxvqhpqiUjfdIIu9jhjMD0dMpbMzGcoH8=;
 b=jUskkgdF/65EO7nyHC3J3eSMmjxNAPaAaPCjx5ha/HflwhDb+8ysPJ+EfUxO7CWfXSAsPLWiRdf8drrIsPK4rHiNPUXZQtFYsZOTqyg4VkyGTuMlsQZinYPrWczMVSI+CjhpbgQfwAi0TcPWiQ7RbE7hBRLRCOdMd+RfKLfsV+8=
Received: from OS7PR01CA0192.jpnprd01.prod.outlook.com (2603:1096:604:250::7)
 by TYRPR01MB15632.jpnprd01.prod.outlook.com (2603:1096:405:285::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:37:54 +0000
Received: from OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:250:cafe::a3) by OS7PR01CA0192.outlook.office365.com
 (2603:1096:604:250::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 11:37:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003D.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:37:54 +0000
Received: from [192.168.1.82] (DEU-5CG6192QFB.adwin.renesas.com [10.226.92.71])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 97D703000207;
	Wed,  9 Dec 2026 20:37:45 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 09 Dec 2026 11:37:02 +0000
Subject: [PATCH v4 4/6] pinctrl: renesas: rzg2l: Split SoC-specific masks
 in struct rzg2l_register_masks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-4-6e3098ede5b7@renesas.com>
References: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
In-Reply-To: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816225; l=1663;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=q7vSsnwRNfKw2J6nT65fEWZU2jte6SjhBcgTDZGESok=;
 b=VMYbYHjd0sFWecfMWt1C44cXNw1tAm0XitHldYgvLEFmyk5KTZMXt68BpdWAnMwVzOSoBKGwk
 G0dv6Mc0AGNDQiKxwcbcvGVOwEFFuAqtbwWTgS7fG1VZVI+wJXxdA/j
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003D:EE_|TYRPR01MB15632:EE_
X-MS-Office365-Filtering-Correlation-Id: 83f9bc7f-d9c0-442c-f5ce-08df55e8dd2f
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|7416014|921020|10067099003|261102123227099003|56012099006|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261021135927099003|261009223027099003|11063799006|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info: x3FUOuzoGo9HhJlKYHg9RYu6AuXDPHKVw5qhNAbLSL5LZ7FpS9YSxWmbz9UVI6BtcISSECS54TQfQkT+lmvjnXbx6SMAtiWw/PxT5vLBHD3gzep9uHt4IhmKp3gWeHD+8AFDdRDkdg4XRgS2QonrW9KxOBdVMpi8iUtldXR6B2rcDkz4omEluIEwS2mBa9vNtxqcR8eJZ8gbeHKVLLnqUG9LObNcoLxazxeqxWtBvl0PgZyTUZiiBqMfOmxWWIoFXhf9yc4EYE/QDtXWsLTQ7cQsRyfiaDhUJK+pInY+OMGI9BsZDi2LB83byIgAJSaURPNd+XgdTPuSuGwpGUsguc/yCRsJmx9hI9lE0dd5as19PCBe/GCSliW+ZXbjDV+9NgVPkY9IRBLyp6ZTUvfpTf+ColwM8HXPs6VeiMI/iubGFu4mDZI85883oTnXvwWbQwwcjN90oGvIZRtapJ9n0Yj7z8c8HkAz6gd4qA95/XTSyB/2Pdh1L8nnRKCiD6MAXYnsehPiHpMxXcb7IneOkgB0rWrQkkGYpi0cZyYXhlXovULzdnkwivCe59iuNIlv3Fav+bEPlGO/QrK8zr307j29Lh+wSJo++AcoI++O9DumgmbKqYZQDx+CzJ0l7oO2r8nDdN2oPIDre+BuVS5InY+OMc/WAUgBzOVaOvUu+18LPI6ejc8vkLK6Uk8DplAo1TdzFEmtg0Pv7pZ5TIVihMWdClFc+i05Bx4UOZYUGJhzr4khYIVlg5I1TJmMEmpz
X-Forefront-Antispam-Report: CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(7416014)(921020)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261009223027099003)(11063799006)(18002099003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 335PrE20bohj22LEhaJFBpTAQhD6jGE7pIouv/2Ow9QaDf4ytIBC2bg/hfqfzJWY56dSKKpvyYJB6g3nHZchorbLVFy09aVqUrm6B7WMjMebT8//v1H61WwBJLtLYlaqZPA36F+zXq4ddI+vN1Mx6JfsC6M7+r3tSKfCb1gTxmGtW+j3OekDk6eKwRz4kQ8cPB1CzervE8opg6kzx6OBj3WOwdT/kqycQggD7azTEOBt8JcMrL8M2O25Id4DkVd0+SQENgLTeYLwk48uI0BUuLvXBaiunh8anLLd3JjgreuNg/CCAoCL38dN7m0VD40gvIvrjWQgp5+zH46DVhp1HNqN69ZK7PDSl8o6khUJuLNhyVTzIRH9DkWe1LRUW74sOfpZC2InlN9nEBbYtiTd6jymfZV4pi6nxi0p80RqgB2uCTkXfh/12uFaO7+FpgD6
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:37:54.0917
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 83f9bc7f-d9c0-442c-f5ce-08df55e8dd2f
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15632
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_033803_141368_956B40A8 
X-CRM114-Status: GOOD (  11.97  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

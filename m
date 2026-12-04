Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21988606A32C
	for <linux-i3c@archiver.kernel.org>; Fri,  4 Dec 2026 13:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jp6slcLf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=W8lnhsJ6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aVHAGoo9We2wcF0/+xcKMsUon49B+Iz2AYpsBVAfp5s=; b=Jp6slcLfeGVF4YYUU84AOWjjFh
	seyVJ6/1R+JDS5VEe3cox5dlsu2dg1L+2FUgt4++Fn+tHKtSZWXghV5Y4MQc6DadjSSz6iXE/Q+dx
	+gFWLZdlkGbYwRvZAy9HOSo9WTwrcuYfJrtejVLm7Kqa3rawab/XmQzj+CglFZtCtLXYEJmdLtiNs
	7sl8HA3Ax1yS0nHs3SPKkpAq5yIF9jQakfyV6W9XFQ2jBjbA8XMMOBCn7q0ASh93Nwuz+GhG3DC+W
	Xvtw/hbEJAT0Rchs6Hz8iOfTfpzDtwlW7NdK4eCju540GAZjTzUp934GWgZTHyJAUDmbsNhTG1VRq
	+oTiNdiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTFZ-00000000NTH-3fkj;
	Fri, 04 Dec 2026 13:22:57 +0000
Received: from mail-japanwestazlp170110001.outbound.protection.outlook.com ([2a01:111:f403:c407::1] helo=OS0P286CU010.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTFX-00000000NRS-00va
	for linux-i3c@lists.infradead.org;
	Fri, 04 Dec 2026 13:22:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ai6FD1rkWMqa0XeY8f+16DLZaiVopnnEw6G+Nu8b2namcF5PXjPC4XhVxd52/psO3In0AdsEWyH0W5gI4LuTX7VCR1JFHFpRGsKQy6EA4Xa1vQ+cEe1ldiEyvbgIy+9xJp40AUcbQW9Nk9Aln7y4O0sHdvHEn0Rp+UiRoKJgdQ642Rzq4ITNFnMdH9MHwrMa4i28kmm7iYRTgpY+Cccvzadmom+SU+aB/N3JxgthFpj9/lrGBWuyZagOAcTrdpv5ExKxIOmq+yWTukmYnd3hjCA5xXB8jnDlDpJiw39gscWAW76bOFYbO7nxfHzM1SC19R1D4hbc1sPiOncwV5XpGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l9S2kroxndzxX0C6vPQPxjwHP7jGQaLvAh29xrqazDA=;
 b=XaH3nxYD1CMEM4okfsg2PThQgxrxuVBBT4VO3EnA52vFsA5hEbwpIsn9/8LCfQUfHpRWx+GrF6W0WkF1gPWyUjHO2nyJ1FIayCVXE/2F3hyBpoo7XEmhd0k7KgqRTnJIUchSwnjFWVhrKBSwjqTu7ynJ1Xu1REhv82lXZUGEsvqoWcr4D+4pArrzucYayZ8D0DndTSlvADwBS13RZogroRzjqb3OocoN/beQweH+q80CQ5PPIWgRl/gxqOKEY5wOXrceuUj+Nu4fJVYJNv5LcUVM7HJJGnMEh+/g0W2g7JYojGdN/0fTi13gov1shhsUMXGRKlsoxDrDLa9k7cjRCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l9S2kroxndzxX0C6vPQPxjwHP7jGQaLvAh29xrqazDA=;
 b=W8lnhsJ6SvpdjZrfOIpj2XSIaJG5XgUJ7wPT81CbsrV9IlxYxOfUxz/TC8albZGYn4XeCegMx93zxRmwkVaMKf2VMh1AUv/YLT3MzCew3KvEGcHlJIi0KhI5XyJTtcJjG2P3VXEDIY9vwRGPtH1OxM5yYDskUo70ea5GIf4noEI=
Received: from OS7PR01CA0146.jpnprd01.prod.outlook.com (2603:1096:604:25c::16)
 by TY5PR01MB132297.jpnprd01.prod.outlook.com (2603:1096:403:52a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:22:46 +0000
Received: from OS1PEPF0000D20E.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:25c:cafe::76) by OS7PR01CA0146.outlook.office365.com
 (2603:1096:604:25c::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:22:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D20E.mail.protection.outlook.com (10.167.240.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 13:22:46 +0000
Received: from [192.168.1.82] (unknown [10.226.93.179])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 9489D300020C;
	Fri,  4 Dec 2026 22:22:39 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Fri, 04 Dec 2026 13:22:02 +0000
Subject: [PATCH v3 2/6] i3c: renesas: Drop comma after OF match table
 sentinel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-2-f502c6f6947d@renesas.com>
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
 Diogo Ivo <diogo.ivo.sx@renesas.com>, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796390540; l=1034;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=d9Bqbyh5N/aRJ3PUPyHccrNEw9EZwuZOybBXAwK76QY=;
 b=ysSEkhPS+kY9zTTxSGQ0gUxT7Av779sQSXbB3ZtTk/fsUToe4TLyo0mGHqEETJ5pEmucq5cd6
 TNGBEApkbmjAQM9BdVOgFyQLeDSyRsX1R7ZCGPeEea2lV3a6EgPbLVN
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D20E:EE_|TY5PR01MB132297:EE_
X-MS-Office365-Filtering-Correlation-Id: 3938f4dd-029f-4942-931e-08df5209afb2
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|7416014|82310400026|376014|921020|10067099003|56012099006|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009221227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: GoWyPPxRjvNSCU5yrc4fKffEfeiGyiCWTVEz1nFEJs5d228b3Sd8xmq/bV5DW6ohvGcVTLGZp/leUTShBHDJG2li96lMi26rwoKMTpNvJChhYBOsaAtGw+ZUTyy+8kcUdO9p71yw4dAyy0lnZcqhMZoC+omo9BDwyZOrGF7tnIwFBVrdH9OX6NSgEPa5Avu419o3Jx7EeiQE7EXGgCskyDlMaCD9GwdkSmMsTCkWnc9+uS4Cmr6FLchnTiiMJUr3vz2oMCxHixbRUAQLTGk+VyczQGC8ylWrKv7RY4tYZ76iq1ciCryMX9Gz85pGKe/D83Rc1yksKi6QEESOAor+kVnScu3HxvPGqucq6Z2oThq/7LHGuXFqn7MuZnmi6xDdxd80zaQSICNP3hkcK9YK+vPReejQIIcOoCgHkdEvlZK5cP5Sw+wl7cqcG7J4FXRz/2INpghwvFCIpZU2O4RZ6klcgiM7EYqYGTLB6GV2d/UlT1M7sy7t3FxQjlA9sHXPTaPMB/KKaQLd3lfvVrFRyPGlUoZKlexoLxz9AN+PNKxTBfn3RtH4yW6RuHtUDHTur6tIWzpWEdVQrVv8K4t8pnu+eYASu/++S2FggP1S+kDPVH935XkI3gfjG31Fpsh+pC4wqOvkotCij4fUNo68hdbCfdrdBI88TY4NtU4psq0YLYzemLqhpxiqaEvH4mW0wlaFQG82oMKTebGBW03mA0LfIw7HBygW4PRtVnaJ6PuKcC4pXrqxL97mnOKOCjbL
X-Forefront-Antispam-Report: CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(7416014)(82310400026)(376014)(921020)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009221227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vXJiEgEDgp7sNOj5PXs8qZ6+xFOtJlrrYRCwct4b9y2wdKy1m/GETN4BroegXwBW+NG29PbtDkQU6WcrL6qDZAKVfCHz3G/mZwsXLTw3m4kx8h90OxO85W7s2vlyGZDuJQu5Kr31xrNuNiFJse+AEAXi5GpZrBEmlbUb8oUt1ul00O5BIBIqB3D1jpAkXf1y24MTnxU0lHXWz5J9ywNN28QVLz7xB3XrPdOTqDDJku1bVERClAhgWGa7JeAE4iKclnJRfYiH3YZamPZkyLi1PTJhbBnoRs3mZQ2/gmv/9mkYSQ3B4ptrCVJfk/mhgGuk4OS/OhU2kOEjmDDxM/5QznvPbkOf84kRgDqqxPC/aKzXkRP8JgWD1XC3y1i/VbeRE+3ILaRfNUhDcc4f3JRlZyXRzDEIHhOyn8bl/nZ7rQVeBzOsCqkZOUvAhE//MpvC
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:22:46.5167
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3938f4dd-029f-4942-931e-08df5209afb2
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D20E.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB132297
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_052255_054237_BD77AE4B 
X-CRM114-Status: GOOD (  12.39  )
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

Drop the unnecessary terminator comma on the compatible table.
No functional changes intended.

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Changes in v2:
 - Picked up R-b from Wolfram Sang and Frank Li
---
 drivers/i3c/master/renesas-i3c.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
index 9ae901008c6c..61991092ede2 100644
--- a/drivers/i3c/master/renesas-i3c.c
+++ b/drivers/i3c/master/renesas-i3c.c
@@ -1623,7 +1623,7 @@ static const struct dev_pm_ops renesas_i3c_pm_ops = {
 static const struct of_device_id renesas_i3c_of_ids[] = {
 	{ .compatible = "renesas,r9a08g045-i3c" },
 	{ .compatible = "renesas,r9a09g047-i3c" },
-	{ /* sentinel */ },
+	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, renesas_i3c_of_ids);
 

-- 
2.56.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCFE606A68E
	for <linux-i3c@archiver.kernel.org>; Wed,  9 Dec 2026 11:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SSDwGBNX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=dxm2EovK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W7bNlZ23oo3bdwt6tDBw0B94psYmn9pLxQkFNGE6oYA=; b=SSDwGBNX14/xyBkzP8iiM0/RDO
	5tczy5lxq0cHysToSK4T2j2+jA265GDPkN0dSPkMtQM2TSTqdQVJXF9O6rsZM6eAPa0BQWqDbEGSi
	HHaVlGWuW7k/ZqLXkxqlSViSF/4dFGC8itbWMmV4tW9o+QHkrKhxiFpsycyCMcRKxM2WblvNQDc1U
	iMaiJM/EpYODwAmm+J/ywS8/bDI/qIZ3ZfmaQlOgstnZPOXLSzl62Da1pP5VtC+9bwu7VMYYSmImV
	l6pQFk4sU1MsLc4XVinZAQd8XoZAE8GTKthRTirqtaR+D9JiuHN9RvoAeoNUFWwFyZqvw7NDOvBsx
	nNIUn9tQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFzN-0000000Bsi1-272x;
	Wed, 09 Dec 2026 11:37:37 +0000
Received: from mail-japanwestazlp170100003.outbound.protection.outlook.com ([2a01:111:f403:c407::3] helo=OS0P286CU011.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFzL-0000000BsgW-08Q5
	for linux-i3c@lists.infradead.org;
	Wed, 09 Dec 2026 11:37:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LEbYbmRR9tpMELcDfvdrZ4043VxakllNyRGrMZFiw4gdzNU5amnpisPLSW0juCwhcZKPDGmkpqRXq88/D1Hor0KYTrV2ASxOj4pEGpQMSxxNQR53CimtFHY7NvZ+IdBeTQzxYd2N6RogzAm7dmgaKyfZ6Zdj4aykzkCOt70JSFHjjQ2YIky3tgK5XbDPGiOV7yhYaL/i1HfbFTyjYQXjPTYhxMS5oBAalSWrh5U6QtooyuW/fiZsmFiWD55VHK/r//SVwERaHW3eKSF7Ze00XaicsHgUqHeN0UFsl88QsxMEKKmY+6Z+DBKc5ltP0leUZxgPh0kfFkBNE0MAFPHiIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6miIfyLzlMaO+ahSHDw1d7eAeVJzb1MgdECli6cWJdY=;
 b=u4yWQpRnE+RQ0Hj9YsWyoNlJsiLMqXMoCK5tGQMX207v/YoZlweUf40Rg2VAD7OxOGOb8cYhoPCW0rGJ49rZokpmk8danJlfNrlNdEVPg43uKkLu3KV4eSk4jGtocqoz4lsc/RoOz2U+sBtpDFEoFxjHjB6107+efiR5IS+u7APe/PrD0Ze+CPXH7st38RdbUyfAOtC/b9F8YVtwxS3JFaPWBTEzfeoQWYSJ0aHQ3FqWJbQ4xNLmpdBG5xiiTUDktgVUYUPF8dugvsKj24fzvfzDzkglg6QN2XMOVl8N+hmfUmYYTQsXKcPoyd7dmWPBYp9gKyr7n/IESpSs4tLGsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6miIfyLzlMaO+ahSHDw1d7eAeVJzb1MgdECli6cWJdY=;
 b=dxm2EovKIMrSyKWNWZu/nL4B9CCHMai5A6IjBlA0c9DPVPHieyHQkUYWVRfUjRf1scc8LERCvV5l6eQxHJOcwOmHMPz9o/JeSGhsuaD7gGeDUNa7yMnmcRg/jsYaWf5a9WlNlQREvmWGV93iG5ELxnxd/jT1/In2+H4bkQ+1NyU=
Received: from OS7PR01CA0284.jpnprd01.prod.outlook.com (2603:1096:604:259::13)
 by TYCPR01MB11658.jpnprd01.prod.outlook.com (2603:1096:400:378::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:37:27 +0000
Received: from OS1PEPF0000D213.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:259:cafe::13) by OS7PR01CA0284.outlook.office365.com
 (2603:1096:604:259::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 11:37:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D213.mail.protection.outlook.com (10.167.240.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:37:25 +0000
Received: from [192.168.1.82] (DEU-5CG6192QFB.adwin.renesas.com [10.226.92.71])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id B66293000225;
	Wed,  9 Dec 2026 20:37:16 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 09 Dec 2026 11:36:59 +0000
Subject: [PATCH v4 1/6] i3c: renesas: Fix zero I2C SCL rate on pure I3C
 buses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-1-6e3098ede5b7@renesas.com>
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
 Diogo Ivo <diogo.ivo.sx@renesas.com>, stable@vger.kernel.org, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816225; l=2426;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=3sCfjPY+OEh/qdY+CFWEvOG385a3Kghsc2tPJsx+UEU=;
 b=wSHIDmAMd0qmwne1y6cZL1pPRzaH9hA60pKXj3VSO5QfS7/J9KlgX1IfyyIaOr9V6G0jA6leY
 zUYhh7WjOgsCtoOevrISpPiT28jlAfzGIPFjcz7lCSDjqrvrPT9Rdwv
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D213:EE_|TYCPR01MB11658:EE_
X-MS-Office365-Filtering-Correlation-Id: bc510c99-67b8-4c5a-fad5-08df55e8cc6e
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|7416014|376014|82310400026|23010399003|22082099003|18002099003|10067099003|921020|261102123227099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261009221227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: SslJTsTx93ZScbDEDR7ySmKn6cHwyLfZugHQpv/hey3Az69okgIr5/966sTkm13DfP6l+BEVYMuSG3RXPHSi6aQpXpLzfwvDHvQT4nCvXHHNTa8kcLVayQ2E5JKEqpRQhASIY6zmXakv49kTtHlVAs941UpwkoE7pxP9isIGIQWK4cMAyGHf6lWaImvkc9P4RPJKadPeWe5K23euVCKvmJYv8XIW0MWU8SqDcKJLoKcSR6LFzEWoBxBiZzGAApZWsktr0u8z5lCRKEwueXhEsP+wiHerQd42nz+Z3RG0bbrv/5GC2UH3hXpXW0B1o/QB9GZarBTsPnQjfaXXYPY2iRAMP0SWQYmRaF3WkgxEHwx6PqLRAgEEGbC8NPMv2R5n3dU2m2CH+MtSb7knYo7vejmg/EWDFAFYPWxD7lw3qMs4Ejq7P4XNYd0ycCJqza2GRC8MZuG0OBAvFhykbC3xLZWje4TQfqdakPfuHiR83jd32kWgILckxeXmS5RfSxMomSxg/M8Avvo0uZnq27llFqL3SzG/FVT759ZXPuKTEl1Qzx6kOS4zF77kj6VMO1NCRlLBss244A7FzR9pDFGg8UjcmimBdVEKObL4kpcPu+bPodNY9cTU+YcClewWmd1zZTaDPPEdU+BsLe+J8fODnrA+13G/aNbpPqIHKx/PX+lVk0tQG0wf588ZWKn2UGULkVfZ+w6ErqbU2ym4mV0WyUADZiJMXO3/WAPY4bL9Q89Ep8aVaBervARBPZ/80y7r
X-Forefront-Antispam-Report: CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(7416014)(376014)(82310400026)(23010399003)(22082099003)(18002099003)(10067099003)(921020)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009221227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CbQ7wHdlA5RH/bGEHUYBVaX7A7cslCdkJdfmf22SwqOoP9fF+Tw0bQQEL/HBaohZ8Cza06Ki3q1eHB9oxXs4g/SBoJUOvg+s2sLLC/0WYFxLlUw6erklCHg7haDT4sZWTFMj+hyKdQaFfA+9OxLGtCaW98+tZfFaKIAFUxxsyFgWpHnf3za96ofxmLMjgkKpV/tuHHQnsE+47xzOPmsLhx1i7vUZ4CALSBRulKB4YyUsTxjvqwI5P2s9iPKjyVifeyonJMchR8JKsyFIbfMru41w5fc9XNtVM/zcLtPtOpTPEtiCZsIi8h3yrBi0PfKlYGqLe9bHJB7yru8JAk/Dj9a//txSAg1scpkouYsN+K/pdiDBFCKLAgtN62Anory7WZFiWAqFicEx+Hzme39kWmsvbxzWwvNtySnu7FX8XFmTbuPXjS4CtavFKnBIqi8u
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:37:25.9865
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bc510c99-67b8-4c5a-fad5-08df55e8cc6e
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D213.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB11658
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_033735_083076_169A25C7 
X-CRM114-Status: GOOD (  14.66  )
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

On a pure I3C bus there are no I2C devices so the I3C core leaves
bus->scl_rate.i2c at zero if i2c-scl-hz is not specified in DT.
Deriving i2c_total_ticks from that zero rate programs a zero-width
open-drain SCL into the STDBR open-drain fields, which are still used
in pure I3C mode for example in DAA.

Fall back to min(1 MHz FM+, scl_rate.i3c) instead so that a sane
open-drain timing is programmed and to avoid running open-drain faster
than push-pull.

Fixes: d028219a9f14 ("i3c: master: Add basic driver for the Renesas I3C controller")
Cc: stable@vger.kernel.org
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Changes in v4:
 - Fallback to min(scl_rate.i3c, I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE) to
   avoid running Open-Drain faster than Push-Pull on pure slow I3C buses
   (Sashiko). Wolfram, Claudiu, Frank, I have kept your Reviewed-by as
   the core fix is still the same, but please let me know if you want
   me to drop it.

Changes in v2:
 - Substituted if/else with ternary operator
 - Picked up R-b from Wolfram Sang
---
 drivers/i3c/master/renesas-i3c.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
index 5719b78f0503..c92d6fb4a6fb 100644
--- a/drivers/i3c/master/renesas-i3c.c
+++ b/drivers/i3c/master/renesas-i3c.c
@@ -579,7 +579,18 @@ static int renesas_i3c_bus_init(struct i3c_master_controller *m)
 	if (!i3c->rate)
 		return -EINVAL;
 
-	i2c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i2c);
+	/*
+	 * On a pure I3C bus the I3C core leaves scl_rate.i2c at zero
+	 * if not explicitly defined in DT. As the open-drain SCL fields
+	 * of STDBR are derived from it fall back to min(scl_rate.i3c,
+	 * I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE) instead of programming a
+	 * zero-width clock. On slow I3C buses min() avoids running
+	 * open-drain faster than push-pull.
+	 */
+	i2c_total_ticks = DIV_ROUND_UP(i3c->rate,
+				       bus->scl_rate.i2c ?:
+				       min_t(unsigned long, bus->scl_rate.i3c,
+					     I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE));
 	i3c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i3c);
 
 	i2c_parse_fw_timings(&m->dev, &t, true);

-- 
2.56.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

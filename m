Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1950606A330
	for <linux-i3c@archiver.kernel.org>; Wed,  9 Dec 2026 11:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f5PhMw7R;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CyGWUjoh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4GWCeKTTjgYV9/Xmj7RsTza6x+ZVUtb/ohksNwQP69k=; b=f5PhMw7Rv+5+XYbxED8IVFjU/F
	djc5qmGUNVxGJG8p9NO0g3QxDFJwVPn5DlDxORS7RagXTYpigGtX9kUHAg+5hPjHU5E8uiXSEQuoO
	/78nafZdbsIC3qz4tXA7BxaiynTgGw7YWIsXimlVSoHqO4vyNWY3GWIzqfPoA1HE9hub/ffpJPBPz
	yrQ6yH7QwTSnefsvkaUR0MA2bpUp+ZHgZl/TMPdKhf+hSu6EzlkTw/jpK6Zhz3JMg5E6EGwFi69La
	iYywK/icTDMnuz1D5afLFCRRD+tDC5KuDoxjNnHcIOoK1l9kpp/mbXZnc3AvCzYiljT93hfwad9Nq
	AjGRM4vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFzU-0000000BsjU-2X7R;
	Wed, 09 Dec 2026 11:37:45 +0000
Received: from mail-japaneastazlp170110002.outbound.protection.outlook.com ([2a01:111:f403:c405::2] helo=TYVP286CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFzQ-0000000Bsij-2X99
	for linux-i3c@lists.infradead.org;
	Wed, 09 Dec 2026 11:37:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZR9JdvBBbknINKAf8ZqYSV/REEtYnbhu/zxXI3TnDD719iuPK9WbPDxVtogKQKnt+qIj+PBNLL3yTaH+P3IfstTRujQM7ObQ/LhrjEDvj68THEI4QKawgjebNYx1c80VbLcqVec7DsGnVYAOe3nkSLK7U3DzvOqy8VvGKnDs0yhekCLtnzOe7R1G58T9OhcPA7h1YWX013LaIaz0G02v/xBytqlkq7KDvmCe7ETtUkCgvVHYCeLGNBzJ2NyAAQ38jOHNXohpkrYwCVjR0oKVxeUcGcSqdxeTQdcmzigal858noc/1ZvjgvcYYEHiXZlo+i4So0Ok0m4l7Leb2jLGsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/o99lyCX1JdLwPxm9Kvs8x7wZQZ3UQZ+HF3UloA2/QU=;
 b=v5weh4PQw5w7huF69maNX+pMLvGxQW2BvPJpxlw5eOZqV++lcV1cSCdG2nNP1evHYJ2+3DdftLecHQrHXgZX2oRS3MKL2vNvvq+AZIX+U9RwC4qg+nHF3gL46ndvz9E6DkTVF4pVNgwwxe6pEQCmC/3c4ZKfSHgqgG8KM/kMs1VXRm5kr2nr1R8sw0VvIZvth5Tzbp9sDWd4K2xhnd4KAqkg9ovd1OOC2legNeP7yjXJx1K5nrBgUG3ivUZHbm1OdD9NeU38svz7Zt/22i4oi3NIIDY+rOSX3aQN1cr++GrGuQTWB49Dc36TdSVIAGXX1qWFNvs9pXqA3HaDepzkAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/o99lyCX1JdLwPxm9Kvs8x7wZQZ3UQZ+HF3UloA2/QU=;
 b=CyGWUjohJNKdSHR2obyMuEpwj8HZVwFs19mXOsWp3gK7VEjKMsAHPrSQpEngHuRJyp69p+vzlieAfK1mXRZIND67gU2VEk3M2hfY/GwjseUiLUhP0nC5IQPfQtqj5aHKQUzjjUeUxfAXNM8TPKuePbW2j60m0nlFumjw0I1wQxc=
Received: from OS3PR01CA0068.jpnprd01.prod.outlook.com (2603:1096:604:de::19)
 by TYYPR01MB12963.jpnprd01.prod.outlook.com (2603:1096:405:15b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 11:37:36 +0000
Received: from OS3PEPF0000003C.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:de:cafe::c) by OS3PR01CA0068.outlook.office365.com
 (2603:1096:604:de::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 11:37:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003C.mail.protection.outlook.com (10.167.240.5) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:37:35 +0000
Received: from [192.168.1.82] (DEU-5CG6192QFB.adwin.renesas.com [10.226.92.71])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id A574E3000224;
	Wed,  9 Dec 2026 20:37:26 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 09 Dec 2026 11:37:00 +0000
Subject: [PATCH v4 2/6] i3c: renesas: Drop comma after OF match table
 sentinel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-2-6e3098ede5b7@renesas.com>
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
 Diogo Ivo <diogo.ivo.sx@renesas.com>, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816225; l=1034;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=ATAH+vQdCxnq7LdGTCbbNvUka4h7G87AK1RFIAXwxgM=;
 b=ntY4w7svJPG1hQ0aKSYEwsHw53mb+aNNOrKg7Mxi/IY4aYu1iS9pxs8+Izx2FdB8pRkQeQWML
 djEPBmKQ3JPAQo8iJMh+qtJTHmF8LsrZTFIh281MeqEq8DawkfqPeIp
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003C:EE_|TYYPR01MB12963:EE_
X-MS-Office365-Filtering-Correlation-Id: fc9e9618-f028-4b42-752d-08df55e8d222
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|7416014|56012099006|11063799006|22082099003|18002099003|921020|10067099003|261022075727099003|261021121427099003|261021123027099003|261009221227099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: +uo7tnM34Lto/VBk/KDg8oLdT9IlcwVh+KGO0jORerjXrY49bqBVfVN+uJ6+Nm1eVNjsknQtCFQyR28TdqOjexL+2IwiuR1i0eTNHtrX3MCWxwxshonn47VgsbYNgbdLsJ1dE7fca56haVV/Kfh6/CzhHMFDb7f/UQJywTYPkPUgyGZr/25BwPgMduApcMPc7uuLDtnOAkqqTq3O5WcZA/9Sq7FYpaiKdeOe8WvfUqeTx67c9YYffsGDCyzI3ZG4hH5utAiGt3/f0ANdYUHDhJ3R42k+wjLUJtmnFjjctWJfO+r6vOGk1zGun/mu2xY5dNKexm/kS0fr+UQkykxgqTjLNKTFBdhQ7En06kNxMOyA1XBrgOSE81jezbsIOaST4+TNQWT87VCzhNYfwRryXpEQRxiDg2W52JKLBH8j7s88fDfhy6ReSbqCrRQV+Dt+V80b/N+ZwlwIKCmCu/sgunGimCWpVpPW5Jy3fPCc8BucZ0cEg5LeA+iYk2BjDYCU4xWO48Ecg6J6Nz+QNZBB9VDfEMvRyU4wnFpkcHNKM0B/bjaYnHjX6qxWm5JvJiCgCO3NZWxklNPiLckS8ZhkTBWB8JD3g6/orO/OuUFkB1RzWqqeUeTLk3jS0/fQgVHpdeH5nzBNwRVd+jAtI/9sdIt1IrXLG4nfy/6m84W8fAdtk4u7WbebkqYMY8FUs08dHelhrScvgaT4w+Zl3YWJWQx4mLIWNFz7yK9STb8h4K0VRGLXfDZpCmhPst/EEcSb
X-Forefront-Antispam-Report: CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(7416014)(56012099006)(11063799006)(22082099003)(18002099003)(921020)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009221227099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: duq1L4ZP10r616tme0UWoCcG2iBz6NO9rrpOQNUpeWzdr4APNUEzIxXGFxwMiXwlBIEJCx580xFHgNPrUMKYPC1Wtr5MA9GqsBjd7rsRf5IjWodURvRv8twAxpGk7zNg8g9kZBItNxIeJvEKakRJM7THY9JqBTitwqBPe8DX3vtPKGTmJ7qWUJJZjjV7HKXSgCbulPwqWE9JZbvqoDXjVTYYcZnVAASHFHWtHi0VQkr0zFVf0WoeJcjP3Aj7d0EnwW+eUejOGYRttpvRbLbT47JVOjSWYPY7dBK5X68uMHgRnobmzgyBIsoOezy0oGHEXyKFyHmMmciqB/LGazli+Zy2nzW3xTSCY5uTebXo5AF1yAV+m4fuuh3dkOh2aGaFIrjV74q5XnKjygSM/6yvA/fryWYUDpau/J03WvuBNttSCdgefHGweR3SYgGjPtLa
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:37:35.5508
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc9e9618-f028-4b42-752d-08df55e8d222
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003C.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB12963
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_033740_707692_A0D5D77B 
X-CRM114-Status: GOOD (  12.00  )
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
index c92d6fb4a6fb..6eaff56139c6 100644
--- a/drivers/i3c/master/renesas-i3c.c
+++ b/drivers/i3c/master/renesas-i3c.c
@@ -1626,7 +1626,7 @@ static const struct dev_pm_ops renesas_i3c_pm_ops = {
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

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37FB5606A33E
	for <linux-i3c@archiver.kernel.org>; Wed,  9 Dec 2026 11:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0eykvw/G;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=YkVsBENz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/NNMsppTTATiIC+bq2ADgqkjoJ7frGwNLQ5WkrrFTII=; b=0eykvw/G7bcR1NPe/WaO4JOx2K
	daQ2iNFrqKtYVpvMITtQHkRyZxIixoz/Xd4/+jiH9ZA9x6zkf6vzM+k0yxs7iT5F8kN/HKV7eG6mZ
	YVOymU/YS1p0q7KccwafqcDw//UbtEFjwLI9dGKaWYxnpiozgV6AxnaqgMnHMkNaMwSz60k0orCQi
	VK/2FmFMd6u41FNP88gMigZTT+HUaD3EAC6YOdWP9fLE9CxsPQqaH7Sm/c28qmKDX22C40egGPZR/
	EMaOFuSBgqZBx4Xq3eDIpMctpIeASCgzPCwOsGlwG2ESAXj/F8s39Jhdyari7Ad0NTf/QVvsXDo8G
	jCrcRw1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFzv-0000000Bsq2-41xA;
	Wed, 09 Dec 2026 11:38:11 +0000
Received: from mail-japaneastazlp170110002.outbound.protection.outlook.com ([2a01:111:f403:c405::2] helo=TYVP286CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFzs-0000000Bsp1-3WXh
	for linux-i3c@lists.infradead.org;
	Wed, 09 Dec 2026 11:38:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XmB4YI6MTiw7ZbwV5mJAcmvjepms3T7JT8EQs2FuNtw58adlEg1KUCeWsQKZNgGDOutB9alv670DE7UviPQ/YbKR+NNc/1sJs+M8teJWQB80JxwQvXL3XZFM3ORkoFAHNfCrTn5RHm5oOvJgjlD9+CKWGUBipODCWkRh/SSaLHvNtfywB1MsBiY5jTdBG943KHFvLgMt8+9IHMjpaadF944lKXJxQx8/dO+wdWBXfgGajmc6ypU0jlV5T4MIx2OBXrEQhWn27bb3rntbjucZKx5/asYYT7+rrSM6XRXMBn0oiPxDUKIxf6uGGQFTNxb5X+wc14N0JIy9G5vhefCO0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zS5u1YWrbekGGDE5D6bIHg4umiTIHWEzQ+bErmoiYf4=;
 b=Q+h/CkLVgIzmHYL4ld/IbTO83ubJ308Sl4flriq82hP2kcBALnr2Mb8Y/sDR8Pwjvrc48H2SeHajWfIqt9qZnaSKuvFjKig8djj2SyFbewV0NtKRcu1FvTYUpG7bsD8x1EAUouvbcnsL8vvabJg2X2C61nf2/r8nCIGApwfcl0pZNbchQ/L7psS7OuzF7niyYXGQ9BTdN/vNvkCW9qeThQlWBH+iJ/ntspl0fUV9Y78YLL8AMOyVgXuDSx0CJmTHvuQNlNxMzNLYdG0vkZyp0c+xFxR4rtXeKKxgUwu/2tlxlyDu5uoiub9ChIbbxbTgi8sbvM7tk6FtH3mbFGk/SQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zS5u1YWrbekGGDE5D6bIHg4umiTIHWEzQ+bErmoiYf4=;
 b=YkVsBENzD6Gnkq47+zN8P8keiKrlYpm1FD4YmMUikZl5clHWRNCKyoEzQI8Tq8EcBR7v2DvAcYAyE2+Mw3kafpELutvDBi/aVoTVLX/+5Bmg2w59BDae5E08rldPgNTgXFX7vt3NraPawzBx1ZX57EE4LOkYFm/XTC5GUPx0hUk=
Received: from OSTPR01CA0012.jpnprd01.prod.outlook.com (2603:1096:604:220::12)
 by TY7PR01MB13925.jpnprd01.prod.outlook.com (2603:1096:405:200::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:38:04 +0000
Received: from OS3PEPF0000003B.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:220:cafe::a7) by OSTPR01CA0012.outlook.office365.com
 (2603:1096:604:220::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed, 9
 Dec 2026 11:38:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003B.mail.protection.outlook.com (10.167.240.4) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:38:03 +0000
Received: from [192.168.1.82] (DEU-5CG6192QFB.adwin.renesas.com [10.226.92.71])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id B40CE3000224;
	Wed,  9 Dec 2026 20:37:54 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 09 Dec 2026 11:37:03 +0000
Subject: [PATCH v4 5/6] pinctrl: renesas: rzg2l: Add RZ/G3L support for
 selecting I3C power source
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-5-6e3098ede5b7@renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816225; l=1739;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=rfHlcmYRaQtPQTEndnqJAkqB/FLcRdG8/TNApitySGc=;
 b=of/5sp396rRmREfZ+6zBl4nRPMUKdiSmtCOppYE5ArZ1VZ13OtgYckfF99i8IOSXME20x0btt
 EzUjWMgUtboAm+Yoc2vryrTP7LAX2Naeju5lrutyrCImJe/mlCDr/II
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003B:EE_|TY7PR01MB13925:EE_
X-MS-Office365-Filtering-Correlation-Id: 52d37d1d-e236-4821-5da6-08df55e8e2ff
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|7416014|18002099003|22082099003|921020|56012099006|261102123227099003|261021121427099003|261021123027099003|10067099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: eh+JEMvYUAFFsPdTQLVFH2xHw4HLOBp100spqj7TgRZKU5paFYhq3hg32se/U3wKFExE2DGCk5FGz4Pur+u/mPiSMIydmRbX4hQwj/jOWMVhMZNd4M/d8WQUYYVcI9d+Xq0h60Tjd38bV4NViaJuEIyT4rxDspKoCxpZlhAL1bbm5YlwvfbKnmkB1GM8PxOoKawn4azAYd0R88HcLYDUg058bzjgfjs9ZoSVHcS/KjbmL2gX2t8Y+SzYxlG5tacCWVbENRHcBmWSMtFGPIQsVpJKU06n4a0iFBAL+Z5NptAticTyaMTapBqySvy5X2k4z0AQCfLYO1T+p0OyrMTsL1N0w3Wp+LqfXuDF1BpmlzI+nEtNS1YTvRtBdS4BWDyEnFDpMDF4gCWzADvjti64dcRjtnb4siNF/Qj9WnMBPuQjGaSDmQYf+3ou9qfQYD/6h4uxTwdcwc3SmkWWvOQqHxR/MQd7el7SVvJDH8MymzTYE1/vM2syX6DRMerUvdLkkJuiE+rRtYbyh/eNfDsUQuX6ovgKOBQLyclZEpPMJTJEPoHZFynQ1h1NmtlQWcsgMQBmkK29i5a7J2XUZoKPfbzW7aC5MiEL3fn4xFCh6LbBwQxZBpl4Z8IMGY03tbo23rvKXS/DM7aO3hgAG3GKyPPYY9X3Ds5/S5WJPFjKHfzzYLlGSSVx3G6+KwNJuSLebOhatmyFy2nycpwhZlVcvI+4QaQdWBUzpXxYMTph+fygwJH/xCyauNx2O6EGbAil
X-Forefront-Antispam-Report: CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(7416014)(18002099003)(22082099003)(921020)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: G97DsLhhthQ6ZCEuifBkb5Z4UsBm5GLZEKt6StdJleT1gIthB5y22Foudqi3fBbhoWBx+sIkQOFsjNTwG7epSJVGZb8xZddHRsn6cn6Oh3Qgz6obN7tNCK38dEDYka6OS/Arr65TtgdAwM1buS+PwD0bmOm/2AUPtTbasR0D9a8soUJG/hsZx6UtUl4fUAGtI5oT1D+wkCYANe0yjMV6kMU29E2cSaDF/OC2IUSJzdYxxBD/QHO/sIdDvuWFkfUmnVigXU+nDPdoKovoUrWmDk2l9Qf1KWi2dN4y0BLtS+jlOryrXI7UIGd0qdNG2mJB+l0zYImcN5710iywUY3uWbrGciFT+Qi+7AwDp3lfxuYu0MqkxZr+IStZUu1VRi9+gmHcLvdGqyeDjpgwHZipqOP5YZfni+KlP3PUA6bxFxNNxWUkk6LD/DUB5P3DjMA9
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:38:03.8428
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 52d37d1d-e236-4821-5da6-08df55e8e2ff
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003B.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB13925
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_033808_888830_D226608D 
X-CRM114-Status: GOOD (  13.63  )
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

The Renesas RZ/G3L I3C pins can be powered at either 1.8V or 1.2V.  The
pin controller provides a register to select between these two options.
On RZ/G3L the I3C signals are multiplexed on the P2 port pins.  Update
the Renesas RZ/G2L pin controller driver to allow selecting the I3C
power source on RZ/G3L SoC.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Changes in v2:
 - No changes
---
 drivers/pinctrl/renesas/pinctrl-rzg2l.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/renesas/pinctrl-rzg2l.c b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
index d8075671e803..e7369527f995 100644
--- a/drivers/pinctrl/renesas/pinctrl-rzg2l.c
+++ b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
@@ -2425,7 +2425,8 @@ static const char * const rzg3l_gpio_names[] = {
 static const u64 r9a08g046_gpio_configs[] = {
 	0x0,
 	0x0,
-	RZG2L_GPIO_PORT_PACK(2, 0x22, PIN_CFG_NF | PIN_CFG_IEN),	/* P2 */
+	RZG2L_GPIO_PORT_PACK(2, 0x22, PIN_CFG_NF | PIN_CFG_IEN |
+				      PIN_CFG_IO_VMC_I3C),		/* P2 */
 	RZG2L_GPIO_PORT_PACK(7, 0x23, RZG3L_MPXED_PIN_FUNCS_POC(A, AWO)), /* P3 */
 	0x0,
 	RZG2L_GPIO_PORT_PACK(7, 0x25, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO)), /* P5 */
@@ -3926,10 +3927,12 @@ static const struct rzg2l_hwcfg rzg3l_hwcfg = {
 		.sd_ch = 0x3004,
 		.sd_ch2 = 0x3024,
 		.eth_poc = 0x3010,
+		.i3c_set = 0x301c,
 		.oen = 0x3018,
 		.other_poc = 0x3028,
 	},
 	.masks = {
+		.i3c_set_poc = BIT(2),
 		.other_poc_pvdd1833_oth_awo_poc = BIT(0),
 		.other_poc_pvdd1833_oth_iso_poc = BIT(1),
 		.other_poc_wdtovf_n_poc = BIT(2),

-- 
2.56.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

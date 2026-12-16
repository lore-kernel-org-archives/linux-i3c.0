Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6179E606A333
	for <linux-i3c@archiver.kernel.org>; Wed, 16 Dec 2026 09:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lren8ROp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=sy8gF8nh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wmmt5VgjUNqSYHil9VGFjPkTnBOCk3GuO1RQ4kATFFI=; b=lren8ROpZ4hC7qk/qRfMLEq/jF
	kGD4rS4uj8PfvAem94u29SEdaRxpYRcEMdRIcmCWBg9M8utVRNamm4IorlXax3A6ymJCf/NQSqCPd
	hQJ3BOsA2WwqkUw7abbPRSnJDShKBYbKKx4QRPkCsR/MR6Pzn0Ypj3xXd709qpt21Wvp649ZxTTV/
	HHfHzTHzh6CZLUR6vxMu1ePaHKEU9KGLmNLkt3d7qYYV5DREKR45VIdTNBvq4zDYbVcGoR9iAjNSk
	NPJwVWVY7IN7D6zjO7zxmEXqsBoyDtVHTbtyVqaENusH7x32PmeMaktRI5WPNU0LoWFgTNZSFzMuc
	ZW0NtE2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlGC-0000000D8Hi-0X4z;
	Wed, 16 Dec 2026 09:25:20 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlG9-0000000D8GY-497j
	for linux-i3c@lists.infradead.org;
	Wed, 16 Dec 2026 09:25:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797413126; x=1828949126;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=mx8CS81vS1BByxlQTOTRpVfIgoe7m03tsFDcumyd4kE=;
  b=sy8gF8nhjzL6q6J47abi23bxMpTE0A7aauuj22errLOTv2cSQxTQWhUp
   FDXpDS3/Jp1PIeVaixSmHQWWYuBjvNyEb9FkOC44ppugPEOPMGxeJ60A2
   GuiYpPn4yjZI7d35/Ng5McdSL8BhlF6pePrSPdv9sy6MfMqXqK7/G2IhL
   rWt3mlkGPIwKAV4e+VVkWlMWMt9yI3Vq7qyCwaJT1si+109lZ3OmxNjpo
   G5gUb3EQYLYrcsZmheV4iqk8jGHCIVupVUW5VJSHg9JfryDF33Bw1O6aM
   +WFhPq+Tq0BPVc7sElEqxwGPCUK8nc+EyJwnwFgt/CBL1A6e/bfWnEBTL
   A==;
X-CSE-ConnectionGUID: pafJJVhkSlC01w/1tU30Lw==
X-CSE-MsgGUID: +IAZkmsHS9eG34GLD5CtFg==
X-IronPort-AV: E=Sophos;i="6.29,106,1794898800"; 
   d="scan'208";a="66974564"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 16 Dec 2026 02:25:26 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 16 Dec 2026 02:25:16 -0700
Received: from che-ll-i67131.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 16 Dec 2026 02:25:12 -0700
From: Manikandan Muralidharan <manikandan.m@microchip.com>
To: <alexandre.belloni@bootlin.com>, <Frank.Li@nxp.com>,
	<adrian.hunter@intel.com>, <Jm_Liao@asmedia.com.tw>,
	<Patrick_Yen@asmedia.com.tw>, <linux-kernel@vger.kernel.org>,
	<linux-i3c@lists.infradead.org>
CC: <Guruvendra.Punugupati@amd.com>, <krishnamoorthi.m@amd.com>,
	<Shyam-sundar.S-k@amd.com>, Manikandan Muralidharan
	<manikandan.m@microchip.com>
Subject: [PATCH v2 2/4] i3c: mipi-i3c-hci: convert match data to a structure
Date: Wed, 16 Dec 2026 14:54:53 +0530
Message-ID: <20261216092455.954446-3-manikandan.m@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216092455.954446-1-manikandan.m@microchip.com>
References: <20261216092455.954446-1-manikandan.m@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012518_110664_44029298 
X-CRM114-Status: GOOD (  20.12  )
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce struct i3c_hci_drvdata to carry the per platform quirks and
the QUEUE_THLD_CTRL response buffer threshold in the match data, instead
of a bare quirk mask. Use it for the OF, ACPI and platform device ID
tables, and fall back to a default with the threshold set to 1 for
entries without match data.

hci->quirks is still kept as a separate field since HCI_QUIRK_RAW_CCC is
set at runtime from the extended capabilities.

No functional change.

Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
---
 drivers/i3c/master/mipi-i3c-hci/core.c | 57 +++++++++++++++++++-------
 drivers/i3c/master/mipi-i3c-hci/hci.h  |  7 ++++
 drivers/i3c/master/mipi-i3c-hci/pio.c  |  2 +-
 3 files changed, 50 insertions(+), 16 deletions(-)

diff --git a/drivers/i3c/master/mipi-i3c-hci/core.c b/drivers/i3c/master/mipi-i3c-hci/core.c
index 23853ca134fb..a6da3e283f6d 100644
--- a/drivers/i3c/master/mipi-i3c-hci/core.c
+++ b/drivers/i3c/master/mipi-i3c-hci/core.c
@@ -1183,9 +1183,39 @@ static int i3c_hci_init(struct i3c_hci *hci)
 	return i3c_hci_reset_and_init(hci);
 }
 
+static const struct i3c_hci_drvdata i3c_hci_default_drvdata = {
+	.resp_buf_thld = 1,
+};
+
+static const struct i3c_hci_drvdata mchp_sama7d65_drvdata = {
+	.quirks = HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING |
+		  HCI_QUIRK_RESP_BUF_THLD,
+	.resp_buf_thld = 1,
+};
+
+static const struct i3c_hci_drvdata amd_i3c_drvdata = {
+	.quirks = HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING |
+		  HCI_QUIRK_RESP_BUF_THLD,
+	.resp_buf_thld = 1,
+};
+
+static const struct i3c_hci_drvdata intel_lpss_drvdata = {
+	.quirks = HCI_QUIRK_RPM_ALLOWED | HCI_QUIRK_RPM_IBI_ALLOWED |
+		  HCI_QUIRK_RPM_PARENT_MANAGED |
+		  HCI_QUIRK_DMA_ABORT_REQUIRES_PIO_RESET |
+		  HCI_QUIRK_DMA_REQUIRES_HC_ABORT,
+	.resp_buf_thld = 1,
+};
+
+static const struct i3c_hci_drvdata amd_pt_drvdata = {
+	.quirks = HCI_QUIRK_RPM_ALLOWED,
+	.resp_buf_thld = 1,
+};
+
 static int i3c_hci_probe(struct platform_device *pdev)
 {
 	const struct mipi_i3c_hci_platform_data *pdata = pdev->dev.platform_data;
+	const struct i3c_hci_drvdata *drvdata;
 	struct clk_bulk_data *clks;
 	struct i3c_hci *hci;
 	int irq, ret;
@@ -1218,9 +1248,14 @@ static int i3c_hci_probe(struct platform_device *pdev)
 	/* temporary for dev_printk's, to be replaced in i3c_master_register */
 	hci->master.dev.init_name = dev_name(&pdev->dev);
 
-	hci->quirks = (unsigned long)device_get_match_data(&pdev->dev);
-	if (!hci->quirks && platform_get_device_id(pdev))
-		hci->quirks = platform_get_device_id(pdev)->driver_data;
+	drvdata = device_get_match_data(&pdev->dev);
+	if (!drvdata && platform_get_device_id(pdev))
+		drvdata = (const void *)platform_get_device_id(pdev)->driver_data;
+	if (!drvdata)
+		drvdata = &i3c_hci_default_drvdata;
+
+	hci->quirks = drvdata->quirks;
+	hci->resp_buf_thld = drvdata->resp_buf_thld;
 
 	ret = devm_clk_bulk_get_all_enabled(&pdev->dev, &clks);
 	if (ret < 0)
@@ -1267,17 +1302,13 @@ static void i3c_hci_remove(struct platform_device *pdev)
 
 static const __maybe_unused struct of_device_id i3c_hci_of_match[] = {
 	{ .compatible = "mipi-i3c-hci", },
-	{ .compatible = "microchip,sama7d65-i3c-hci",
-	  .data = (void *)(ulong)(HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING |
-				  HCI_QUIRK_RESP_BUF_THLD) },
+	{ .compatible = "microchip,sama7d65-i3c-hci", .data = &mchp_sama7d65_drvdata },
 	{},
 };
 MODULE_DEVICE_TABLE(of, i3c_hci_of_match);
 
 static const struct acpi_device_id i3c_hci_acpi_match[] = {
-	{ .id = "AMDI5017",
-	  .driver_data = HCI_QUIRK_PIO_MODE | HCI_QUIRK_OD_PP_TIMING |
-					 HCI_QUIRK_RESP_BUF_THLD },
+	{ .id = "AMDI5017", .driver_data = (kernel_ulong_t)&amd_i3c_drvdata },
 	{ }
 };
 MODULE_DEVICE_TABLE(acpi, i3c_hci_acpi_match);
@@ -1285,15 +1316,11 @@ MODULE_DEVICE_TABLE(acpi, i3c_hci_acpi_match);
 static const struct platform_device_id i3c_hci_driver_ids[] = {
 	{
 		.name = "intel-lpss-i3c",
-		.driver_data = HCI_QUIRK_RPM_ALLOWED |
-			HCI_QUIRK_RPM_IBI_ALLOWED |
-			HCI_QUIRK_RPM_PARENT_MANAGED |
-			HCI_QUIRK_DMA_ABORT_REQUIRES_PIO_RESET |
-			HCI_QUIRK_DMA_REQUIRES_HC_ABORT,
+		.driver_data = (kernel_ulong_t)&intel_lpss_drvdata,
 	},
 	{
 		.name = "amd-pt-i3c-hci",
-		.driver_data = HCI_QUIRK_RPM_ALLOWED,
+		.driver_data = (kernel_ulong_t)&amd_pt_drvdata,
 	},
 	{ /* sentinel */ }
 };
diff --git a/drivers/i3c/master/mipi-i3c-hci/hci.h b/drivers/i3c/master/mipi-i3c-hci/hci.h
index 6a5b1f9875e1..177918631fbf 100644
--- a/drivers/i3c/master/mipi-i3c-hci/hci.h
+++ b/drivers/i3c/master/mipi-i3c-hci/hci.h
@@ -77,6 +77,7 @@ struct i3c_hci {
 	u8 version_minor;
 	u8 revision;
 	u8 dyn_addr;
+	u8 resp_buf_thld;
 	u32 vendor_mipi_id;
 	u32 vendor_version_id;
 	u32 vendor_product_id;
@@ -168,6 +169,12 @@ struct i3c_hci_dev_data {
 	void *ibi_data;
 };
 
+/* Per compatible match data */
+struct i3c_hci_drvdata {
+	u32 quirks;		/* initial value of i3c_hci.quirks */
+	u8 resp_buf_thld;	/* QUEUE_THLD_CTRL.RESP_BUF_THLD set by the PIO init */
+};
+
 /* list of quirks */
 #define HCI_QUIRK_RAW_CCC	BIT(1)	/* CCC framing must be explicit */
 #define HCI_QUIRK_PIO_MODE	BIT(2)  /* Set PIO mode for AMD platforms */
diff --git a/drivers/i3c/master/mipi-i3c-hci/pio.c b/drivers/i3c/master/mipi-i3c-hci/pio.c
index 439578a6eb54..c0452883acc1 100644
--- a/drivers/i3c/master/mipi-i3c-hci/pio.c
+++ b/drivers/i3c/master/mipi-i3c-hci/pio.c
@@ -194,7 +194,7 @@ static void __hci_pio_init(struct i3c_hci *hci, u32 *size_val_ptr)
 	pio->max_ibi_thresh = clamp_val(ibi_val/2, 1, 63);
 	val = FIELD_PREP(QUEUE_IBI_STATUS_THLD, 1) |
 	      FIELD_PREP(QUEUE_IBI_DATA_THLD, pio->max_ibi_thresh) |
-	      FIELD_PREP(QUEUE_RESP_BUF_THLD, 1) |
+	      FIELD_PREP(QUEUE_RESP_BUF_THLD, hci->resp_buf_thld) |
 	      FIELD_PREP(QUEUE_CMD_EMPTY_BUF_THLD, 1);
 	pio_reg_write(QUEUE_THLD_CTRL, val);
 	pio->reg_queue_thresh = val;
-- 
2.43.0


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D27606A682
	for <linux-i3c@archiver.kernel.org>; Mon, 28 Dec 2026 07:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bkyt4zJy;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GgUKmH55
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oDe13Uoe1JydYiW/YmIE5XUYKFvu4zTdt6aMvR58DS0=; b=Bkyt4zJyspwojXJSedCBskNaFl
	xCfenWB48A5ytioP2FFSvCPqubh7uXqudiUd58xN5467zHVGbBxB+4Ib+yAYqfukN+zYS9yTzaFV7
	k2jKUQwmuMR224Hu1kvoS/qC797iJEzyeuJfdnwlxQsR4MdrGMVjzcS2QNKvfViWJoK8w5RAaaXFW
	Bs+9ZSNaxLjl+N5Xh2/Py2vybvijjgjyTHHe0LtqoQcZeArnZPsgGrvYUjUuJp5xAQ+zs6fBHG7Nr
	6qnxOf+aFHhzxEmptcgPMDyfnC+oCCxOu3bffvisXL8hqgxnL7xvFECqFQs5D5rESCxOYDproKJJa
	CJRBNguQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4t0-00000001kfI-0ZEE;
	Mon, 28 Dec 2026 07:11:14 +0000
Received: from mail-westus2azlp170100005.outbound.protection.outlook.com ([2a01:111:f403:c005::5] helo=CO1PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4sw-00000001ke1-09Ja
	for linux-i3c@lists.infradead.org;
	Mon, 28 Dec 2026 07:11:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jm4FPrCIe1SV0S7n0mtlY8eVrN95uHNSjuNhrJ9Anx34Nqe1ncS1LR2rw9jx0FQXwv+Pj3pWE5aOIFRSrfM/1C9bofnU2TvGVsbird8bPilKsXqhKxtCYK8sUbqo+GRrIPe5/E+/jXAqu1Ze3PqSeBuS3aAeLmO00IzEcGCkpcL3D5d/8EANSqhninQG0wkll6cjFqw5urfE3bUHsDmECj1h6OfbWFQqxZl89pxMvNHGvtrAYMo80FcZJPg3AsKuGHvSPvLlcTJhDIVUlnfFtZvFld50wwbZp3EdibV3PwQXoOxLFE4QBd0OzKfdRCQm+YOuQCgKNpTQTbzPqKth0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eLd8j0BY9AFi8yp2hSqGLkDBga9e2cD8FpBtGgQoocQ=;
 b=W+61LUQIFbt5ZIEg0vXv61dwBmMO8yKIv+rr+UnuubvGKfIpEqsS8kQwIG4PYyfIsYYDJbov/5hfFZQNgV2GG/P7g/ci011xLIyCe+cBZCKcZekF08emfhMT90S54iScgtE5wNLBt9cIoSETfHyi70G9zFXR1V/rAIa31WkAwS2ad2HBYeq8aw4Y7mcuUETOxqLhy+fD1+8duoQW4SvKSMnVZbfy3+O2m+QjDsGmUEeq9cdVrNPiJpR4D7Qvm9wKmd4KSq/jqqol1x5Hv/SwQ2+PKGocXx8ereSFpy9KIuEyEQ6t4be7Y21n7QZRvquSltpTrlTg7tHl4yEAUrfrDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eLd8j0BY9AFi8yp2hSqGLkDBga9e2cD8FpBtGgQoocQ=;
 b=GgUKmH55Ufry/RW6BXzFy2EiHpyuyXLq51DY7q4r1qO4YjsE8cjYpQVawiYGHC6QuCRrmQbEqhOPcOIH59ZbCZXz7oUInGhquEvPjdavNWNPZ51GblMM/q6Njr3nFhmEZeuxw9XjRCvmV7TdLdrZZiVXoJrgfEYsbckbYR8dCW8=
Received: from PH5P220CA0001.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:34a::8)
 by PH6PR12MB338919.namprd12.prod.outlook.com (2603:10b6:510:3dc::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 07:11:04 +0000
Received: from BY1PEPF0001AE19.namprd04.prod.outlook.com
 (2603:10b6:510:34a:cafe::ac) by PH5P220CA0001.outlook.office365.com
 (2603:10b6:510:34a::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 07:11:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BY1PEPF0001AE19.mail.protection.outlook.com (10.167.242.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 07:11:02 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 01:11:02 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 23:11:01 -0800
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 01:10:59 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>
CC: <linux-i3c@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<michal.simek@amd.com>, <git@amd.com>, Shubham Patil
	<shubhamsanjay.patil@amd.com>
Subject: [PATCH v7 3/3] i3c: master: amd: Add hot-join support
Date: Mon, 28 Dec 2026 12:40:43 +0530
Message-ID: <20261228071043.864331-4-shubhamsanjay.patil@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228071043.864331-1-shubhamsanjay.patil@amd.com>
References: <20261228071043.864331-1-shubhamsanjay.patil@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE19:EE_|PH6PR12MB338919:EE_
X-MS-Office365-Filtering-Correlation-Id: ccd03556-81bc-4506-6968-08df64b1bbb4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|261223233116899003|36860700016|1800799024|23010399003|5023799004|11063799006|56012099006|261009221227099003|261009223027099003|6133799003|3023799007|18002099003|22082099003|261102123227099003|261022075727099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3Um1LFCFB4rH/yfPVyWT+KDedhYgeQUIRkouxW/4r/yRzkHLqbHxx5XF5rdT1MS7TDF5vuDVluJCXFjGsxqxeBaPEwN5RLrO8dFOEoJmQquvDZmcUkgFDRV99cHOGp6JrokWpvXCzJLSA8wjsm70KRH6fM9MlH00vap0PaM7vyCa5gztsFL19eTOP6nwGeWDpQSXbmhwxLMFlrqUcKwxXjnKu6dM21GyhGOUdk6ElQYIqwcC+uk79sa863tRPEtd7B6NgQ2j7j+F970et8HGLPkPfXxVlN9o/pNdWd2eULlo7YKzZFoJaZGGlR1cPPzuz51P3UuAWUXF9AM94Fp0SQVYS4p4kv7/squp2BCtlq+ylVKX/7xEmMXAsmKLvr07bYBq4k293ovVIczQiXIS1Hc7ZXWjZS6+X7Rqqa5XuIAv+h2cwj9Ro8eONbllpSRlSrAMmUK7UjN+kGGW1DYrDbc+KwKPoZoclZ9zVcCDqbfqiQrKSpOa5rI2RBiZ9CjF3UdwlxxGb0jm42AZm8D7QWMAdeDKn/YAFDXz9jo8TG0IlEz/VWsBdx3xNLrxsHmbzGqkOAey+2tm1VvnJ1/t5MKtl9PC1ySa2JCqdUf+ObXDhU+EKGOYm0ShVyNgj3hx1V2fwkPewxgLkj8jPejN6rk+Q5ZvWdPACiREZ9uZ7G5U3O2n+9/UGVVv+VYjBt2RySbKmb5a74DftTFB88qqAg==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(261223233116899003)(36860700016)(1800799024)(23010399003)(5023799004)(11063799006)(56012099006)(261009221227099003)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261022075727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GcvYyItkgeilTeS8bdWpwzKq0PomppT54bCYlS8TKY5+qEGciONKvso0jsH9EAFutZUgDCcz1g1U1TioRBOUjMqhoimt05lF1HfHO5N9v3qa58W9JN0Oe1hY/k5AmdQaSQyIbvuFt9Tg/ot9mm92M3maR4gSvaqCw1OsF2C2jkBYC8e6A4YJHnSxr6O93caDEzcGmxVyhGuCtng/Wal4iwYoqtAO88WKjYaUjeYW90LWBYWuE32pXLLFrY4TZXn4EF6ZRhwlIKf6wMPq+/OJaFbkmyWpBOcj/SUc+wE5X5AWIRwYScyWdkxedoalc5WcRVLaanQoFJ+H0uCMTSRKmG3uuSHp9GTTEYVyga866f/V91Au1a0nFU6UjW62EmqPzJ68MKsyl3yYb6HajkQVcG9SOdRKoFAi/DlMYIsEJgzDaQsnhuMZ54va3526Hfkj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 07:11:02.9772
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ccd03556-81bc-4506-6968-08df64b1bbb4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0001AE19.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH6PR12MB338919
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_231111_571069_C96D6B36 
X-CRM114-Status: GOOD (  25.11  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add hot-join support for the AMD AXI I3C master controller.
By default, the hot-join acknowledgment is disabled. Users can use the
sysfs entry to enable it. A hot-join event is handed to the i3c core
with i3c_master_queue_hotjoin(), which runs DAA from the core workqueue
so the new device is enumerated.

Register Hot-Join callbacks only when a controller interrupt is
available and the Hot-Join ACK-enable bit reads back as set.
Runtime enable/disable stays on the controller ops / sysfs.

Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
---
Changes in v7:
- Include Hot-Join in the capability check before requesting the
  optional controller IRQ.
- Broadcast ENEC(HJ) after enabling local Hot-Join reception so
  targets whose requests were NACKed can retry. Tolerate an M2
  response and roll back local Hot-Join enable on other errors.
- Clear stale Hot-Join status on enable and disable. Check the
  Hot-Join interrupt enable and queue DAA under reg_lock so the IRQ
  handler cannot queue work from a masked or stale event.
- Clear Hot-Join ACK under reg_lock during bus cleanup.

Changes in V6:
- Unmask the Hot-Join interrupt before enabling Hot-Join ACK. Disable
  ACK before masking the interrupt, so the controller only accepts
  requests while the interrupt is unmasked.

Changes in V5:
- Detect Hot-Join support by writing the Hot-Join ACK-enable bit and
  reading it back. Register Hot-Join callbacks only when an IRQ is
  available and the bit reads back as 1.
- Update the commit desciption accordingly.

Changes in V4:
- Probe "xlnx,hot-join-capable" again, matching the restored v2 binding.
- Update the commit desciption accordingly.

Changes in V3:
- Probe "hot-join-capable" instead of the xlnx, property.
- Update the commit description accordingly.

Changes in V2:
- Use the core's i3c_master_queue_hotjoin() instead of a private work
  item, and only queue when hj_capable is set; the core owns the work
  and cancels it on unregister.
- Update the commit description accordingly.
---
 drivers/i3c/master/amd-i3c-master.c | 81 ++++++++++++++++++++++++-----
 1 file changed, 69 insertions(+), 12 deletions(-)

diff --git a/drivers/i3c/master/amd-i3c-master.c b/drivers/i3c/master/amd-i3c-master.c
index c8df49acd5ac..c5ee738f5888 100644
--- a/drivers/i3c/master/amd-i3c-master.c
+++ b/drivers/i3c/master/amd-i3c-master.c
@@ -55,10 +55,12 @@
 #define XI3C_CR_EN_MASK				BIT(0)	/* Core Enable */
 #define XI3C_CR_RESUME_MASK			BIT(2)	/* Core Resume */
 #define XI3C_CR_IBI_MASK			BIT(3)	/* IBI ACK enable */
+#define XI3C_CR_HJ_MASK				BIT(4)	/* Hot-Join ACK enable */
 #define XI3C_SR_RESP_NOT_EMPTY_MASK		BIT(4)	/* Resp Fifo not empty status mask */
 #define XI3C_SR_IBI_STS_MASK			BIT(7)	/* IBI in progress */
 #define XI3C_RD_FIFO_NOT_EMPTY_MASK		BIT(15)	/* Read Fifo not empty status mask */
 #define XI3C_INTR_IBI_MASK			BIT(7)	/* IBI event (INTR status/enable) */
+#define XI3C_INTR_HJ_MASK			BIT(8)	/* Hot-Join event */
 
 #define XI3C_BCR_MASK				GENMASK(23, 16)
 #define XI3C_DCR_MASK				GENMASK(31, 24)
@@ -191,10 +193,11 @@ struct xi3c_xfer {
  *		     been taken from the shared response FIFO. Guarded by @lock.
  * @xfer_resp: Response word claimed for the transfer in flight; valid while
  *	       @xfer_resp_valid is set. Guarded by @lock.
- * @irq: Controller interrupt line, used for IBI events; 0 when the controller
- *	 has none and runs in polling mode only.
+ * @irq: Controller interrupt line, used for IBI/Hot-Join events; 0 when the
+ *	 controller has none and runs in polling mode only.
  * @ops: Controller ops handed to the framework, assembled at probe time from
- *	 the base ops plus, when @irq is available, the IBI callbacks.
+ *	 the base ops plus the supported IBI and Hot-Join callbacks when
+ *	 @irq is available.
  * @ibi: In-Band Interrupt slot tracking.
  * @ibi.lock: Protects @ibi.slots against the IBI handler.
  * @ibi.slots: Per-device IBI registration, indexed by slot.
@@ -1301,7 +1304,7 @@ static void xi3c_master_bus_cleanup(struct i3c_master_controller *m)
 	guard(spinlock_irqsave)(&master->reg_lock);
 
 	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) &
-		  ~(XI3C_CR_EN_MASK | XI3C_CR_IBI_MASK),
+		  ~(XI3C_CR_EN_MASK | XI3C_CR_IBI_MASK | XI3C_CR_HJ_MASK),
 		  master->membase + XI3C_CR_OFFSET);
 	xi3c_master_mask_and_clear_irqs(master);
 	master->ibi.enabled_count = 0;
@@ -1604,17 +1607,67 @@ static void xi3c_master_handle_ibi(struct xi3c_master *master)
 	xi3c_master_process_ibi(master, resp, da);
 }
 
+static int xi3c_master_disable_hotjoin(struct i3c_master_controller *m)
+{
+	struct xi3c_master *master = to_xi3c_master(m);
+
+	guard(spinlock_irqsave)(&master->reg_lock);
+	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) & ~XI3C_CR_HJ_MASK,
+		  master->membase + XI3C_CR_OFFSET);
+	iowrite32(ioread32(master->membase + XI3C_INTR_RE_OFFSET) &
+		  ~XI3C_INTR_HJ_MASK, master->membase + XI3C_INTR_RE_OFFSET);
+	iowrite32(XI3C_INTR_HJ_MASK, master->membase + XI3C_INTR_STATUS_OFFSET);
+
+	return 0;
+}
+
+static int xi3c_master_enable_hotjoin(struct i3c_master_controller *m)
+{
+	struct xi3c_master *master = to_xi3c_master(m);
+	int ret;
+
+	if (m->hotjoin)
+		return 0;
+
+	scoped_guard(spinlock_irqsave, &master->reg_lock) {
+		iowrite32(XI3C_INTR_HJ_MASK,
+			  master->membase + XI3C_INTR_STATUS_OFFSET);
+		iowrite32(ioread32(master->membase + XI3C_INTR_RE_OFFSET) |
+			  XI3C_INTR_HJ_MASK, master->membase + XI3C_INTR_RE_OFFSET);
+		iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) | XI3C_CR_HJ_MASK,
+			  master->membase + XI3C_CR_OFFSET);
+	}
+
+	/* Tell targets whose Hot-Join requests were NACKed to retry. */
+	ret = i3c_master_enec_disec_locked(m, I3C_BROADCAST_ADDR, true,
+					   I3C_CCC_EVENT_HJ, true);
+	if (ret) {
+		xi3c_master_disable_hotjoin(m);
+		dev_err(master->dev, "Hot-Join ENEC CCC failed: %d\n", ret);
+	}
+
+	return ret;
+}
+
 static irqreturn_t xi3c_master_irq_handler(int irq, void *dev_id)
 {
 	struct xi3c_master *master = dev_id;
 	u32 status;
 
-	status = ioread32(master->membase + XI3C_INTR_STATUS_OFFSET);
-	if (!status)
-		return IRQ_NONE;
+	/* Serialize Hot-Join status and queueing with enable and disable. */
+	scoped_guard(spinlock_irqsave, &master->reg_lock) {
+		status = ioread32(master->membase + XI3C_INTR_STATUS_OFFSET);
+		if (!status)
+			return IRQ_NONE;
 
-	/* Write-1-to-clear the latched events before servicing them. */
-	iowrite32(status, master->membase + XI3C_INTR_STATUS_OFFSET);
+		/* Write-1-to-clear the latched events before servicing them. */
+		iowrite32(status, master->membase + XI3C_INTR_STATUS_OFFSET);
+
+		if ((status & XI3C_INTR_HJ_MASK) &&
+		    (ioread32(master->membase + XI3C_INTR_RE_OFFSET) &
+		     XI3C_INTR_HJ_MASK))
+			i3c_master_queue_hotjoin(&master->base);
+	}
 
 	/* Event latches once; drain the queued IBI responses (TID checked per entry). */
 	if (status & XI3C_INTR_IBI_MASK) {
@@ -1646,6 +1699,10 @@ static void xi3c_master_init_event_ops(struct xi3c_master *master, u32 caps)
 		master->ops.disable_ibi = xi3c_master_disable_ibi;
 		master->ops.recycle_ibi_slot = xi3c_master_recycle_ibi_slot;
 	}
+	if (caps & XI3C_CR_HJ_MASK) {
+		master->ops.enable_hotjoin = xi3c_master_enable_hotjoin;
+		master->ops.disable_hotjoin = xi3c_master_disable_hotjoin;
+	}
 }
 
 static int xi3c_master_probe(struct platform_device *pdev)
@@ -1694,14 +1751,14 @@ static int xi3c_master_probe(struct platform_device *pdev)
 		xi3c_master_mask_and_clear_irqs(master);
 
 		/* With the core disabled, read back which ACK bits exist. */
-		iowrite32(XI3C_CR_IBI_MASK,
+		iowrite32(XI3C_CR_HJ_MASK | XI3C_CR_IBI_MASK,
 			  master->membase + XI3C_CR_OFFSET);
 		caps = ioread32(master->membase + XI3C_CR_OFFSET);
 		iowrite32(0, master->membase + XI3C_CR_OFFSET);
 
 		dev_dbg(master->dev, "Event capabilities: CR=%08x\n", caps);
-		if (!(caps & XI3C_CR_IBI_MASK)) {
-			dev_warn(master->dev, "IRQ provided without IBI support\n");
+		if (!(caps & (XI3C_CR_IBI_MASK | XI3C_CR_HJ_MASK))) {
+			dev_warn(master->dev, "IRQ provided without IBI or Hot-Join support\n");
 			master->irq = 0;
 		} else {
 			ret = devm_request_irq(master->dev, master->irq,
-- 
2.34.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

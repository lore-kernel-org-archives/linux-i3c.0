Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20291606A329
	for <linux-i3c@archiver.kernel.org>; Thu, 17 Dec 2026 11:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0RvNlWxe;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=E+/uB02t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jF3i5eUXQ1NpTaLW6IdC/7bsk+coU4HxgN44DRd5dnA=; b=0RvNlWxeR4pxB9oWZ/+lQDqURr
	pLbhLNpVGBfPcbJeaFrlLRxGnAAHUie814MCM1BRU4iyOFMvTzbQV0aUbnD5RtVTpVUy636yFSmYq
	pxHsWg/UWXDC/R+38vFOhwsBa0ukuXmaqGybWKBU6msSp32VjXgHdg7tGXLsLN5rFSqhjYeeXon4e
	hyq2xxXh/AemGfCZZbZoeJa0eWxjlPmGbvV/0K3HrTLz4o6gFKpOYDDlXOwNYV0fh0sHY9o+BuFos
	iYOWVHLnZuuMm1lZPa0uOH/rRBkNTRWvAqKkoi4HPKOvmNPD1cHAEPiOizjuvUlEPfJSsi8WWFKv5
	46NpDTiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9yc-0000000GeGU-3WZp;
	Thu, 17 Dec 2026 11:48:50 +0000
Received: from mail-westusazlp170120002.outbound.protection.outlook.com ([2a01:111:f403:c001::2] helo=SJ2PR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9yZ-0000000GeF0-2eDK
	for linux-i3c@lists.infradead.org;
	Thu, 17 Dec 2026 11:48:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LPPmOq4N/Kd37NXETj331p21v/PZ8JbJTm21defMqMmw33/wUpOB6a/ZGe/DhsvSUQcIAZ1R75t3rGfQMKxX4cuCIY1/HaSRmp0hOACZbwyQfaao3pXv3h1IuhYlesYK0JPHZ/eeDTUQifY85Fa4ZPcNhWmqLs7elXRSfZ/fFDgsIjF5QFL56nS3Xg+B5m7HwlGnUV+E83yow1CGbLKH54NnjYFewV7B7NreCQ/47CcYSVYbc+wUvsIrfh0rc3auIA/fI/OVyInfDjmPGkOWWbqOYUIKdBmG+ovfodOlVKTA1h/5gVCEvtXegww2e8IrfJK7mlEgdUBcKzqiWLvzAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2OZFMRDRD4h6sd9hl7UEQ5h2IgWu+O/ykZpF8RR4wFo=;
 b=gNfCXdw0ulZShs6bzXaWfBSZ7iyc93LYPp5i+A2Q14Ta1yDmT4xuYi0C0Iu/zECrYnU2IQw7Aekkd069wzCIcZN72dVfHXmWADjvQq50lkiy7s49OZ/zDlOzGt9EoV18Fv+Sz4bQKXgOV0S0FgjerPQ/PrJNI0/cjhwA25d7PmUh92tBOxG0+LIzusdRGCkh240njBkB43QEJixaU57pnAM9uYsVqVgYePl+CHBEBJVv7YqycInzwzGmtI4mmqJhWwCkeFNAeHbFK4VtUSD00l0GkLyTRBZMmhtqkciS36RxUj8h3L7OdA7SDzblkicaCZTp5FbQgekAD36ke03qFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2OZFMRDRD4h6sd9hl7UEQ5h2IgWu+O/ykZpF8RR4wFo=;
 b=E+/uB02t+IrHdqenGbDLMW72UgHlwR80TX1vt5tjkxMTte4syjMYlHv5/GxJmWziXEhD+uY9e4fnx2rYI6/6u2kMQa2XzbCVGOMbtbE24vPSAztLLtWqYbnxK32pOQ/uYa0q8dFO5p/r4Nng5Frm9aR43p1mTV+yzqwnkM1ySbE=
Received: from BN9PR03CA0897.namprd03.prod.outlook.com (2603:10b6:408:13c::32)
 by SJ1PR12MB6146.namprd12.prod.outlook.com (2603:10b6:a03:45b::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 11:48:40 +0000
Received: from BN2PEPF0000A88E.namprd04.prod.outlook.com
 (2603:10b6:408:13c:cafe::72) by BN9PR03CA0897.outlook.office365.com
 (2603:10b6:408:13c::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:48:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN2PEPF0000A88E.mail.protection.outlook.com (10.167.248.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:48:39 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 05:48:38 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 05:48:36 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>
CC: <linux-i3c@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<michal.simek@amd.com>, <git@amd.com>, Shubham Patil
	<shubhamsanjay.patil@amd.com>
Subject: [PATCH v6 2/2] i3c: master: amd: Add hot-join support
Date: Thu, 17 Dec 2026 17:18:18 +0530
Message-ID: <20261217114818.3323126-3-shubhamsanjay.patil@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217114818.3323126-1-shubhamsanjay.patil@amd.com>
References: <20261217114818.3323126-1-shubhamsanjay.patil@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A88E:EE_|SJ1PR12MB6146:EE_
X-MS-Office365-Filtering-Correlation-Id: a4b8c8c2-c9cb-42fd-9c90-08df5c33b0e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261102123227099003|261009221227099003|261009223027099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|6133799003|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: SnKq8pddVax3rzjJ95fH8qQVg2Y4fe2IFHOit+yVBxehtsbeIXCcwpen+9w+z4S7rSlcUTceM063fQtPjxHgwowdmyMr679S1+ARk/1L0/39rUAQLqO79rzzertbkimpzZtaiB1HitZt1xiDiXd3Cc5mvLqsAiCHEvtnB8Z7p77n4GUdT/RIq6+Ej7Qn7x4/RAgPPXMm8F+yNcCgT34YjaBVj7qUF+8V++5RQCq0r6a+Ml+5IC/K95QIRzPMCf0kdYeDl2+J6XsnKJVrl8WnkAbzeXnCUofK/+mqzQTNKyqi29zYmZSqIN1TRRaPhvI3jh02HGsmagUCojyBr2i6WX27c3lJWhlVxpaTl5riTR34JXjno8twf5x+JJVBUbvuyfvfANNXHaVhygPpqOX1vQVX7PavgbbaXjT/BcvcmAMtc60TLpmY885LvkQi3dFprrO0JidWx5WgSAUKrTBOKnFVDOxxU9dgfuvZWCQTdCmxb/qQnH0jnjD5b6cVvxG8Zuiug1GaEmsrNV8dH3UgsG1YVC1Eixmta9IuuBmKcJyK6lB6q9sDGkVItYGTcMphCwLSmWbYSYrURjwE7QBtnjKHeRXyo2cCkvuKgP+B3QrvHZRwvHCg3JzTnMZcOzP9aeBPaO06d0Cxi0uSXp9t6z30/d2nfQ3q68LdNE4iH9JbgMHpq3L8OZwjoH33lxxZpL834/TwuKb986Ll2kZMjA==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261009221227099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(6133799003)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: SMecp/WKt5es9grrDOrG9QPYlUdd+Mr4GTP0Cfpk2S5DrIMo+MtYKbm4Q0/sE9KC9k3CS0mmWcfmXMqQHtGYmpiQjel6wKPl+AfbcdDnwNM1z9nOiFTpPSYGaCXqBDUQOfCDgJfmcjPR6/TRCyDO9u7NwjpQ/oo0EhS/JOFMBldyFPNp57CofGza31Yqch2AnbNUe5b6o6ZCnmvKaJOD+W6+nO4cw+SJqq2RgotHGZQHLmEsbRrF7PBrlcJRzcyhf1ewBp0k2/VkizA7nA8PUk+rLv8BlUqutJfyxe+rtKVn/4R9SW6Wm8XY8rO2zJeneDaiPlko14UEoA4aBxdA2nXPOcmSKo/5c0a2FCLRkSfLfH8bwCy/GbAgGkxRQvO1iTLsaHqeRl0fucGhxx/vfdWVN5JBp3i+mIQ8cg+oDqOKaUtmm4z0NxLAWTt9NLFg
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:48:39.0393
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a4b8c8c2-c9cb-42fd-9c90-08df5c33b0e5
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A88E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6146
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_034847_673493_26FA581F 
X-CRM114-Status: GOOD (  24.33  )
X-Spam-Score: -3.1 (---)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/i3c/master/amd-i3c-master.c | 51 +++++++++++++++++++++++++----
 1 file changed, 44 insertions(+), 7 deletions(-)

diff --git a/drivers/i3c/master/amd-i3c-master.c b/drivers/i3c/master/amd-i3c-master.c
index 6ae28f9740e7..3c769a67dc8a 100644
--- a/drivers/i3c/master/amd-i3c-master.c
+++ b/drivers/i3c/master/amd-i3c-master.c
@@ -56,10 +56,12 @@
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
@@ -190,10 +192,11 @@ struct xi3c_xfer {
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
@@ -1268,14 +1271,15 @@ static void xi3c_master_bus_cleanup(struct i3c_master_controller *m)
 	struct xi3c_master *master = to_xi3c_master(m);
 
 	/*
-	 * Disarm all interrupt sources and the IBI ACK so the controller can't
-	 * assert once disabled; reset the refcount that tracks them.
+	 * Disarm the interrupts and the IBI/Hot-Join ACKs so nothing is left
+	 * armed for a later bus_init(); reset the refcount that tracks them.
 	 */
 	scoped_guard(spinlock_irqsave, &master->reg_lock) {
 		iowrite32(0, master->membase + XI3C_INTR_FE_OFFSET);
 		iowrite32(0, master->membase + XI3C_INTR_RE_OFFSET);
 		iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) &
-			  ~XI3C_CR_IBI_MASK, master->membase + XI3C_CR_OFFSET);
+			  ~(XI3C_CR_IBI_MASK | XI3C_CR_HJ_MASK),
+			  master->membase + XI3C_CR_OFFSET);
 		master->ibi.enabled_count = 0;
 	}
 
@@ -1590,6 +1594,32 @@ static void xi3c_master_process_ibi(struct xi3c_master *master, u32 resp, u8 da)
 		xi3c_master_resume(master);
 }
 
+static int xi3c_master_enable_hotjoin(struct i3c_master_controller *m)
+{
+	struct xi3c_master *master = to_xi3c_master(m);
+
+	guard(spinlock_irqsave)(&master->reg_lock);
+	iowrite32(ioread32(master->membase + XI3C_INTR_RE_OFFSET) |
+		  XI3C_INTR_HJ_MASK, master->membase + XI3C_INTR_RE_OFFSET);
+	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) | XI3C_CR_HJ_MASK,
+		  master->membase + XI3C_CR_OFFSET);
+
+	return 0;
+}
+
+static int xi3c_master_disable_hotjoin(struct i3c_master_controller *m)
+{
+	struct xi3c_master *master = to_xi3c_master(m);
+
+	guard(spinlock_irqsave)(&master->reg_lock);
+	iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) & ~XI3C_CR_HJ_MASK,
+		  master->membase + XI3C_CR_OFFSET);
+	iowrite32(ioread32(master->membase + XI3C_INTR_RE_OFFSET) &
+		  ~XI3C_INTR_HJ_MASK, master->membase + XI3C_INTR_RE_OFFSET);
+
+	return 0;
+}
+
 static irqreturn_t xi3c_master_irq_handler(int irq, void *dev_id)
 {
 	struct xi3c_master *master = dev_id;
@@ -1610,6 +1640,9 @@ static irqreturn_t xi3c_master_irq_handler(int irq, void *dev_id)
 			xi3c_master_handle_ibi(master);
 	}
 
+	if (status & XI3C_INTR_HJ_MASK)
+		i3c_master_queue_hotjoin(&master->base);
+
 	return IRQ_HANDLED;
 }
 
@@ -1632,6 +1665,10 @@ static void xi3c_master_init_event_ops(struct xi3c_master *master, u32 caps)
 		master->ops.disable_ibi = xi3c_master_disable_ibi;
 		master->ops.recycle_ibi_slot = xi3c_master_recycle_ibi_slot;
 	}
+	if (caps & XI3C_CR_HJ_MASK) {
+		master->ops.enable_hotjoin = xi3c_master_enable_hotjoin;
+		master->ops.disable_hotjoin = xi3c_master_disable_hotjoin;
+	}
 }
 
 static int xi3c_master_probe(struct platform_device *pdev)
@@ -1690,7 +1727,7 @@ static int xi3c_master_probe(struct platform_device *pdev)
 					     "Failed to request IRQ\n");
 
 		/* With the core disabled, read back which ACK bits exist. */
-		iowrite32(XI3C_CR_IBI_MASK,
+		iowrite32(XI3C_CR_HJ_MASK | XI3C_CR_IBI_MASK,
 			  master->membase + XI3C_CR_OFFSET);
 		caps = ioread32(master->membase + XI3C_CR_OFFSET);
 		iowrite32(0, master->membase + XI3C_CR_OFFSET);
-- 
2.34.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

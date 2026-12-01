Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B070606A33C
	for <linux-i3c@archiver.kernel.org>; Tue,  1 Dec 2026 09:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=shHHhn1W;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=iy6WIVT7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SFiEQChPVv2VQhvNM1FHgh63p17dgh+XnSfm1uth66M=; b=shHHhn1WCRBa4+XWCwAE/Y0OwI
	1dTpApTX7rKJWeXsDfiukI36Z+Y8iWCy+uuGvRsx+3soOlr+VB5hjMlJ3j4y7em+o+H+fa5uxmBOd
	LL1TQC2TUtwgy1puC0nkYD3Axlpb5KPKeAAAZV+4aqrnM9LPoA9Wxe3Yzp7t55d6jDlU3cFuodmdx
	qJnSAcXC+o9hutlX901nARv2SrwH1qBecQM9ZJaPRQKJ6MyHQfnrq88drLF6VX34gUyL1ZVelFPWb
	0bGVU+QFi50wZ+i9IuuKiJnVpduCX/tVuaWdo4jb3vvtQuOUDhVQ3wxRTKenAJsNvXxL3UoatmgRB
	AULOVHng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKYE-00000007Gwg-1AcA;
	Tue, 01 Dec 2026 09:53:30 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKY8-00000007Gv0-2aAI
	for linux-i3c@lists.infradead.org;
	Tue, 01 Dec 2026 09:53:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=bxwnvnI6zV0d7fqBqJJ310BeHd5A/Dh1Z1dC9i9OST8=; b=iy6WIV
	T7Yc0UdIqrB7SS9rXm7o37a1SqPyxMotvfLHHKCrmQtiZ3LLXldnFBKkx8YQnlxa
	J1QgTKuVODWMrE00fRUWO57Zu6l4KjM+jVbFRF13KzuXfSc1MYOBR5fI/CzX8t7X
	uchOCADn7sxzQ1HzaDutUh8M0DnHOfhU3tcIgOJkhWS3i2ZO13fHaukpTvfuDKgA
	h1mmlfDNMc6EaQGHqs5j0JmBO1sJC2hnhcwVY8UItagp8+LI/JCG7LAfrDN5mdSy
	AW6B5Vl8koaQzkvdv47GGpva9xhv45wzrd1MTrNCEgiZy2WrAcQB+XJUA2tPgsrO
	lYQ0NIlfxvCY6mdw==
Received: (qmail 218425 invoked from network); 1 Dec 2026 10:53:18 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 1 Dec 2026 10:53:18 +0100
X-UD-Smtp-Session: l3s3148p1@dmnsfo9hZrEujnuD
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-i3c@lists.infradead.org
Subject: [PATCH 2/2] i3c: renesas: add R-Car Gen5 support
Date: Tue,  1 Dec 2026 10:52:59 +0100
Message-ID: <20261201095257.4446-6-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
References: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_015325_123389_8E38C760 
X-CRM114-Status: GOOD (  19.28  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

R-Car Gen5 uses only a single interrupt. So, add a central interrupt
handler which calls into the existing ones depending on interrupt status
registers (one is new). In probe(), the proper handling is based on the
number of interrupts provided. It may look inconsistent that 'ntst' is
using a set of if-blocks, whereas 'bst' uses if/else-blocks. But this
actually matches the state machine of the driver to the best of our
knowledge.

Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---

Tested with an Ironhide board (R-Car X5H) and the attached temp sensor
on bus I3C0. Also no regressions seen with a RZ/G3S based board.

 drivers/i3c/master/renesas-i3c.c | 84 +++++++++++++++++++++++++++++---
 1 file changed, 77 insertions(+), 7 deletions(-)

diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
index 5719b78f0503..e11107454004 100644
--- a/drivers/i3c/master/renesas-i3c.c
+++ b/drivers/i3c/master/renesas-i3c.c
@@ -21,6 +21,7 @@
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/of_irq.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
@@ -197,6 +198,19 @@
 #define NDBSTLV0		0x398
 #define  NDBSTLV0_RDBLV(x)	FIELD_GET(GENMASK(15, 8), x)
 
+#define INTCLR			0x400
+#define INTCLR_INTRESP		BIT(0)
+#define INTCLR_INTCMD		BIT(1)
+#define INTCLR_INTIBI		BIT(2)
+#define INTCLR_INTRX0		BIT(3)
+#define INTCLR_INTTX0		BIT(4)
+#define INTCLR_INTRCV		BIT(5)
+#define INTCLR_INTHRESP		BIT(6)
+#define INTCLR_INTHCMD		BIT(7)
+#define INTCLR_INTHRX		BIT(8)
+#define INTCLR_INTHTX		BIT(9)
+#define INTCLR_ALL		GENMASK(9, 0)
+
 #define RENESAS_I3C_MAX_DEVS	8
 #define I2C_INIT_MSG		-1
 
@@ -1427,6 +1441,52 @@ static irqreturn_t renesas_i3c_start_isr(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+static irqreturn_t renesas_i3c_main_isr(int irq, void *data)
+{
+	struct renesas_i3c *i3c = data;
+
+	u32 ntst, bst, ntst_filterd, bst_filterd;
+	irqreturn_t ret = IRQ_NONE;
+
+	ntst = renesas_readl(i3c->regs, NTST);
+	ntst_filterd = ntst & renesas_readl(i3c->regs, NTIE);
+	bst = renesas_readl(i3c->regs, BST);
+	bst_filterd = bst & renesas_readl(i3c->regs, BIE);
+
+	if (ntst_filterd & NTST_TDBEF0) {
+		ret |= renesas_i3c_tx_isr(irq, data);
+		renesas_set_bit(i3c->regs, INTCLR, INTCLR_INTTX0);
+	}
+
+	if (ntst_filterd & NTST_RDBFF0) {
+		ret |= renesas_i3c_rx_isr(irq, data);
+		renesas_set_bit(i3c->regs, INTCLR, INTCLR_INTRX0);
+	}
+
+	if (ntst_filterd & NTST_RSPQFF) {
+		ret |= renesas_i3c_resp_isr(irq, data);
+		renesas_set_bit(i3c->regs, INTCLR, INTCLR_INTRESP);
+	}
+
+	if (ntst_filterd & ~(NTST_RSPQFF | NTST_RDBFF0 | NTST_TDBEF0)) {
+		renesas_writel(i3c->regs, INTCLR, INTCLR_ALL);
+		ret |= IRQ_HANDLED;
+	}
+
+	if (bst_filterd & BST_STCNDDF) {
+		ret |= renesas_i3c_start_isr(irq, data);
+	} else if (bst_filterd & BST_SPCNDDF) {
+		ret |= renesas_i3c_stop_isr(irq, data);
+	} else if (bst_filterd & BST_TENDF || bst_filterd & BST_NACKDF) {
+		ret |= renesas_i3c_tend_isr(irq, data);
+	} else {
+		renesas_clear_bit(i3c->regs, BST, bst);
+		ret |= IRQ_HANDLED;
+	}
+
+	return ret;
+}
+
 static const struct i3c_master_controller_ops renesas_i3c_ops = {
 	.bus_init = renesas_i3c_bus_init,
 	.bus_cleanup = renesas_i3c_bus_cleanup,
@@ -1442,7 +1502,7 @@ static const struct i3c_master_controller_ops renesas_i3c_ops = {
 	.i2c_xfers = renesas_i3c_i2c_xfers,
 };
 
-static const struct renesas_i3c_irq_desc renesas_i3c_irqs[] = {
+static const struct renesas_i3c_irq_desc renesas_i3c_multiple_irqs[] = {
 	{ .name = "resp", .isr = renesas_i3c_resp_isr, .desc = "i3c-resp" },
 	{ .name = "rx", .isr = renesas_i3c_rx_isr, .desc = "i3c-rx" },
 	{ .name = "tx", .isr = renesas_i3c_tx_isr, .desc = "i3c-tx" },
@@ -1450,12 +1510,19 @@ static const struct renesas_i3c_irq_desc renesas_i3c_irqs[] = {
 	{ .name = "sp", .isr = renesas_i3c_stop_isr, .desc = "i3c-stop" },
 	{ .name = "tend", .isr = renesas_i3c_tend_isr, .desc = "i3c-tend" },
 	{ .name = "nack", .isr = renesas_i3c_tend_isr, .desc = "i3c-nack" },
+	{ /* sentinel */ }
+};
+
+static const struct renesas_i3c_irq_desc renesas_i3c_single_irq[] = {
+	{ .name = "main", .isr = renesas_i3c_main_isr, .desc = "i3c-main" },
+	{ /* sentinel */ }
 };
 
 static int renesas_i3c_probe(struct platform_device *pdev)
 {
+	const struct renesas_i3c_irq_desc *irq_desc;
 	struct renesas_i3c *i3c;
-	int ret, i;
+	int ret, i, num_irqs;
 
 	i3c = devm_kzalloc_obj(&pdev->dev, *i3c);
 	if (!i3c)
@@ -1493,20 +1560,22 @@ static int renesas_i3c_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	for (i = 0; i < ARRAY_SIZE(renesas_i3c_irqs); i++) {
+	num_irqs = of_irq_count(pdev->dev.of_node);
+	irq_desc = num_irqs == 1 ? renesas_i3c_single_irq : renesas_i3c_multiple_irqs;
+
+	for (i = 0; irq_desc[i].name; i++) {
 		const char *irqname;
 
-		ret = platform_get_irq_byname(pdev, renesas_i3c_irqs[i].name);
+		ret = platform_get_irq_byname(pdev, irq_desc[i].name);
 		if (ret < 0)
 			return ret;
 
 		irqname = devm_kasprintf(&pdev->dev, GFP_KERNEL, "%s:%s", dev_name(&pdev->dev),
-					 renesas_i3c_irqs[i].desc);
+					 irq_desc[i].desc);
 		if (!irqname)
 			return -ENOMEM;
 
-		ret = devm_request_irq(&pdev->dev, ret, renesas_i3c_irqs[i].isr,
-				       0, irqname, i3c);
+		ret = devm_request_irq(&pdev->dev, ret, irq_desc[i].isr, 0, irqname, i3c);
 		if (ret)
 			return ret;
 	}
@@ -1615,6 +1684,7 @@ static const struct dev_pm_ops renesas_i3c_pm_ops = {
 static const struct of_device_id renesas_i3c_of_ids[] = {
 	{ .compatible = "renesas,r9a08g045-i3c" },
 	{ .compatible = "renesas,r9a09g047-i3c" },
+	{ .compatible = "renesas,rcar-gen5-i3c" },
 	{ /* sentinel */ },
 };
 MODULE_DEVICE_TABLE(of, renesas_i3c_of_ids);
-- 
2.53.0


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

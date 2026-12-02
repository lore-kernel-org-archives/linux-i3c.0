Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 349B3606A32F
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 22:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=flRvLWHR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=KSBJgl4b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KpxlL+m/2RINjMpLxys1GfXABi7F1q7ym0xuKhA4/K4=; b=flRvLWHRuieVW7u+Z1uQNnJC/a
	ME2Lhdl9qKD3YAo87WBzAOf0DhIng35t/fEZYNBk4DW1HG2MXRubykkauE6WtE3PuatfF7+9umLQe
	usMr3QNo3vPbBBdxo1RFPWeV08w0mWX+wdG6VxmgDVqua/XGmXCxAlq8Wv3eXFzKTzEozheOtSHfc
	FDAzco8mbZwgi2VtE6xFuHtyoW41tlruhCama67E/RSRl3rwFkVEL41LUCAF3vJEyB0qEsdkswW/Q
	rWXvfKtykh18FW78I4LgVgd+k8SohY5FUsuc+Yv/Ig/m6Cq2cymGhso+s9m7aYV6I4oMdUPKoRrOn
	AWps/Ehg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsqP-0000000Cvvz-41vE;
	Wed, 02 Dec 2026 22:30:33 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsqM-0000000Cvus-1CDI
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 22:30:33 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C48384E41850
	for <linux-i3c@lists.infradead.org>; Wed,  2 Dec 2026 22:30:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9A8CC6075F;
	Wed,  2 Dec 2026 22:30:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 409DB11EA05CD;
	Wed, 02 Dec 2026 23:30:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796250624; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=3Drvh+p1qyc+NN2GJOFIJVgp1A8DcODe2xFBzNomi+U=;
	b=KSBJgl4bECGZdrskpueTYtDc9anb6/THiG2Jr0zlJ7Pupj2GChadogw+T7IjyfwuL7rjVB
	4EVzu7JR5ffsjfOQ8hCOP2JklOAlS301tLSIrT5u8FfGW/pAJbAzPvxfjKs1sJvi0R7/u8
	Y34M9Dw7647uAsB4rT93l2jaT+iVZvaanhFUiQjUtus3FSPNZUo2SQU7MHer2ohi73G0yi
	8Oi0HtmKCfTdCPT9NLceXLlqoG4SinmPDLX7SQiS801vGQpPjx12rf9GxNLTmuSBzx6+Sq
	RF55f4e0jfNBZDptn5LPyMaAXlAUNFLCTI321aR9tzguuLOHPtUSAsTRX2G16A==
From: alexandre.belloni@bootlin.com
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] i3c: master: Give I3C devices their own fwnode reference
Date: Wed,  2 Dec 2026 23:30:13 +0100
Message-ID: <20261202223014.696672-2-alexandre.belloni@bootlin.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202223014.696672-1-alexandre.belloni@bootlin.com>
References: <20261202223014.696672-1-alexandre.belloni@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_143031_909465_02A46FE6 
X-CRM114-Status: GOOD (  16.04  )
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

From: Alexandre Belloni <alexandre.belloni@bootlin.com>

i3c_dev_boardinfo entries take a reference on their fwnode, which is
transferred to the I3C device created from the boardinfo by a plain
pointer assignment in i3c_master_register_new_i3c_devs().  This leaks a
reference for boardinfo entries that never match a device on the bus
(the boardinfo is devm-freed with the master without dropping it), and
if two device descriptors ever match the same boardinfo, both devices
would release the single transferred reference, underflowing the fwnode
refcount.

Let each holder own its own reference: devices take a fresh reference
in i3c_master_register_new_i3c_devs(), balanced by the existing
fwnode_handle_put() in i3c_device_release(), while the boardinfo drops
its own reference through a devm action when it is released.  Devices
are unregistered before the devm resources are released at master
unregistration, but each reference is independent so the order does not
matter.

Fixes: 3a379bbcea0a ("i3c: Add core I3C infrastructure")
Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>
---
 drivers/i3c/master.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 677d547bc12f..409545a6eda3 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -2242,8 +2242,13 @@ i3c_master_register_new_i3c_devs(struct i3c_master_controller *master)
 			dev_set_name(&desc->dev->dev, "%d-%02x", master->bus.id,
 				     desc->info.static_addr);
 
+		/*
+		 * The device takes its own reference on the fwnode, which
+		 * is dropped by i3c_device_release().
+		 */
 		if (desc->boardinfo)
-			device_set_node(&desc->dev->dev, desc->boardinfo->fwnode);
+			device_set_node(&desc->dev->dev,
+					fwnode_handle_get(desc->boardinfo->fwnode));
 
 		/* If the device has IBI capability, set as wakeup capable */
 		if (master->ibi_wakeup && (desc->info.bcr & I3C_BCR_IBI_REQ_CAP))
@@ -3197,6 +3202,13 @@ i3c_master_add_i2c_boardinfo(struct i3c_master_controller *master,
 	return 0;
 }
 
+static void i3c_master_i3c_boardinfo_fwnode_put(void *data)
+{
+	struct i3c_dev_boardinfo *boardinfo = data;
+
+	fwnode_handle_put(boardinfo->fwnode);
+}
+
 static int
 i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
 			     struct fwnode_handle *fwnode, u32 *reg)
@@ -3205,6 +3217,7 @@ i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
 	struct device *dev = &master->dev;
 	enum i3c_addr_slot_status addrstatus;
 	u32 init_dyn_addr = 0, static_addr_method = 0;
+	int ret;
 
 	boardinfo = devm_kzalloc(dev, sizeof(*boardinfo), GFP_KERNEL);
 	if (!boardinfo)
@@ -3266,7 +3279,13 @@ i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
 	}
 
 	boardinfo->init_dyn_addr = init_dyn_addr;
+
 	boardinfo->fwnode = fwnode_handle_get(fwnode);
+	ret = devm_add_action_or_reset(dev, i3c_master_i3c_boardinfo_fwnode_put,
+				       boardinfo);
+	if (ret)
+		return ret;
+
 	list_add_tail(&boardinfo->node, &master->boardinfo.i3c);
 
 	return 0;
-- 
2.56.0


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

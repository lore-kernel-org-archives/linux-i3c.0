Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF70606A334
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 22:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AKVWFPVL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=omPKO89O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xcVQnCMkKgAPKW3Yf3l3hLF17sCfNrl2lDp1ejXgm+U=; b=AKVWFPVLVla2nv0cQOUMYrlO/S
	nH08ZCC6WBkH4uYVURckg5xrsEU0G83QUXooncsarf0uwPXmkWYdNjxoe4yhcyvt/iWBOaMUgZyEm
	O5H/lXY0HXBU9FdygBwL+cEcyJkcRRG+FOJRxuL530Jmzc5IbtwxEe1/uiMavBlgaqehmIfbFN3QF
	W8uP/W+o78KQ6ZwTVayf2rFTl4tBz+SS9LVxwueno0ICcpcZ3J2xv1nHn3c8f/4deq9GkyNtpN6IL
	W+/CRazWPLGbn4Z5QL9HwDlYf6msOuyGJPc4zXaPslNGnd8Ykun0OGwd/RFfegXltvw2RjerBgKJC
	KLKMl9KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsqJ-0000000CvuY-3pS4;
	Wed, 02 Dec 2026 22:30:27 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsqH-0000000Cvty-1T1q
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 22:30:26 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6A56C4E41850;
	Wed,  2 Dec 2026 22:30:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1CA166075F;
	Wed,  2 Dec 2026 22:30:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8596611EA1E0E;
	Wed, 02 Dec 2026 23:30:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796250618; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=Z1F6wWgeOeHzW2iF0oYcjeFN4UheUVCW/ZaOKKqKGao=;
	b=omPKO89OJW4JPVRVYV2G1L4OL9oLeerBjW9EUh5EGrLvlVapHpF45gWOdg1bka39ThIxJw
	K/WRR2eAb43Wdp9+M60Isr/eHK8amxmHllSFrZXQ8lF/4mpb4q8MYCMWb+i6nLYlZw/5ib
	Q1l1sG2Lld3wGFY2HudQW+coLQ8zb+pBy0tbUtreJICacZjDe+uctAcUDxyOt/ArvYcJBR
	if4o8nMBAWVx55ZxSaCo/CEYRig6BjVzZiIN/WZ7p5dg2By7KL+tkdZgQ0cZbj1Sz+9tFy
	OaE2VJs1NBO92fEybLLo7OgrocVznO30QvzbeTx5UYVQfDCObdggV6v0O49gJg==
From: alexandre.belloni@bootlin.com
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Boris Brezillon <bbrezillon@kernel.org>
Cc: linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] i3c: master: Release fwnode reference of I2C boardinfo at unregistration
Date: Wed,  2 Dec 2026 23:30:12 +0100
Message-ID: <20261202223014.696672-1-alexandre.belloni@bootlin.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_143025_540811_8A1EA33B 
X-CRM114-Status: GOOD (  15.14  )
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

i3c_master_add_i2c_boardinfo() takes a reference on the fwnode of each
I2C device described on the bus to keep it alive while the boardinfo
stores a pointer to it: the bus enumeration loop only holds the child
node while it iterates.  However, the reference is never released: the
boardinfo entries are devm-allocated and freed with the master device,
so one device node reference is leaked per I2C device when the master
controller goes away.

Drop the reference through a devm action, which runs when the devm
resources of the master device are released, that is at master
unregistration or when i3c_master_register_fwnode() fails.  The
reference cannot be dropped from the master device release callback
because device_release() frees the devm resources before calling it,
which would make the boardinfo list a use-after-free.

fwnode_handle_get()/fwnode_handle_put() are no-ops on ACPI nodes, so
the ACPI enumeration path is unaffected.

Fixes: 3a379bbcea0a ("i3c: Add core I3C infrastructure")
Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>
---
 drivers/i3c/master.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 2bd1bd25c674..677d547bc12f 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -3140,6 +3140,13 @@ static inline int i3c_acpi_add_i2c_boardinfo(struct i2c_dev_boardinfo *boardinfo
 }
 #endif
 
+static void i3c_master_i2c_boardinfo_fwnode_put(void *data)
+{
+	struct i2c_dev_boardinfo *boardinfo = data;
+
+	fwnode_handle_put(boardinfo->base.fwnode);
+}
+
 static int
 i3c_master_add_i2c_boardinfo(struct i3c_master_controller *master,
 			     struct fwnode_handle *fwnode, u32 *reg)
@@ -3179,8 +3186,13 @@ i3c_master_add_i2c_boardinfo(struct i3c_master_controller *master,
 		return -EOPNOTSUPP;
 	}
 
-	list_add_tail(&boardinfo->node, &master->boardinfo.i2c);
 	fwnode_handle_get(fwnode);
+	ret = devm_add_action_or_reset(dev, i3c_master_i2c_boardinfo_fwnode_put,
+				       boardinfo);
+	if (ret)
+		return ret;
+
+	list_add_tail(&boardinfo->node, &master->boardinfo.i2c);
 
 	return 0;
 }
-- 
2.56.0


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD50760A261A
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 08:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P17LQWKA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=NvIQj72R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2DShKCQx4RyofEec8/k2igEFGlL6IFo90yNJfh3Oi9w=; b=P17LQWKA1XdG6zfCsJRZwlWp0E
	MKihytarI0BTNHsMJtYB4S//jpeDF+pnArjRyEOqFzK+tI66GVJ5VUqh7RQLKTL7HqFsctIAaLM5t
	L2M5LQQOHvN7XK4v86XLtjv5R3mw2WwEUiX7oaA6VbcAad5oCU8IuzJX+9nAVm3DohjciZImcEIo8
	Dw8WuGvlGrIIGDpwbg/D/tdiIE1E02xmhssPjL4z01ghm5Ihs1rmpU2VMR+ulBx8JT8vhWTNNaISm
	EvdkxpoBWyj6Zzi/tJzezmeZiEqoniPoYY6h5hlEjl1R3Q2OXzZsBZ+LuEp4VT20hie7tRd263Ydv
	jkrSUlyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1RJ-00000006gxh-2cY0;
	Mon, 14 Dec 2026 08:29:45 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1RD-00000006gqD-2EgX
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 08:29:43 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d389d97;
	Mon, 14 Dec 2026 16:29:36 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>,
	linux-i3c@lists.infradead.org
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] i3c: master: svc: initialize locks before requesting the IRQ
Date: Mon, 14 Dec 2026 16:29:36 +0800
Message-ID: <20261214082936.2497467-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-HM-Tid: 0aa273abeb6703a1kunm4f4ec4db1902cf
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSk0eVkIdTUpISk5KSBlPT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=NvIQj72R8dEAEQVFhNSF2kACdzKzxXRseb/ojMP9HzVHEe/Mwt/MaX8t8m7lShaC0WlRBFXqrtIfcDbTP2OOCUncT7B5w6rwmuWvl4LQ7f/k8K4SlaWzsINmWOAYoZS+RYaW8NarqH6KWXziJSmoQSbPFqXG3UXq7xR/H2V+iIY=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Y8BtHnxrv5D/Ah4LIcb+heaurlx2zIwTnaWrWJYq+2U=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_002939_772718_D8F71D51 
X-CRM114-Status: UNSURE (   9.62  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

svc_i3c_master_probe() requests the controller interrupt before it
initializes master->xferqueue.lock and the IBI slot bookkeeping.  A
leftover SLVSTART interrupt from the bootloader, or an IBI from a slave,
delivered in that window reaches svc_i3c_master_ibi_isr(), which locks
the zeroed xferqueue spinlock (the IBI bookkeeping is initialized later
as well).

Initialize the queue, locks and IBI slots before devm_request_irq().

Fixes: dd3c52846d59 ("i3c: master: svc: Add Silvaco I3C master driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Compile-tested on v7.3 (c03c1a14507d) with the default and W=1
configurations: no new warnings.  The patch applies cleanly to
v7.4-rc6 (292ac9b693fa).  Not runtime-tested: reaching the interrupt
window needs a Silvaco I3C controller described in a device tree, which
this x86 test environment does not have.

 drivers/i3c/master/svc-i3c-master.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/i3c/master/svc-i3c-master.c b/drivers/i3c/master/svc-i3c-master.c
index e700392f0801..659332bf7d39 100644
--- a/drivers/i3c/master/svc-i3c-master.c
+++ b/drivers/i3c/master/svc-i3c-master.c
@@ -2043,11 +2043,6 @@ static int svc_i3c_master_probe(struct platform_device *pdev)
 
 	mutex_init(&master->lock);
 
-	ret = devm_request_irq(dev, master->irq, svc_i3c_master_irq_handler,
-			       IRQF_NO_SUSPEND, "svc-i3c-irq", master);
-	if (ret)
-		goto err_disable_clks;
-
 	master->free_slots = GENMASK(SVC_I3C_MAX_DEVS - 1, 0);
 
 	spin_lock_init(&master->xferqueue.lock);
@@ -2063,6 +2058,11 @@ static int svc_i3c_master_probe(struct platform_device *pdev)
 		goto err_disable_clks;
 	}
 
+	ret = devm_request_irq(dev, master->irq, svc_i3c_master_irq_handler,
+			       IRQF_NO_SUSPEND, "svc-i3c-irq", master);
+	if (ret)
+		goto err_disable_clks;
+
 	platform_set_drvdata(pdev, master);
 
 	pm_runtime_set_autosuspend_delay(&pdev->dev, SVC_I3C_PM_TIMEOUT_MS);
-- 
2.43.0


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

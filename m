Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A41F606A33B
	for <linux-i3c@archiver.kernel.org>; Mon,  7 Dec 2026 09:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z/zrz6s3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ST604nPv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version
	:Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Nw4UZc4Y9Yn1n8ntZMsGeXqJ1vo7L7xyrCUIY1XjkL8=; b=Z/zrz6s3lV2wxpeAxvVWzT0ehJ
	EaUc+k0ab4lvX4wWvydXzgATud3SbGNuv8IOBbknrZOIOJCobXbysvsDvaHTB0o42i7kG+qatk1Is
	DWJxHIFc5mePTORxpzsJ6cX5Vq0cms54BrnR3zHXNWV7ZAtbpDe4nP3pKqZe6XPsFG+kGVzclRZte
	07+0lsUGb+hhXPidOUeauYw2/LScJaC+eAzzpO7KzPgzQwWZbvC3kDaS2XgDv95DGQKK8+YMuJM+1
	g6I2uviWaLWnzG9sr1EjQWSHc4RPwwpRsfHknNDmJFI0XEqllWlGPsKlhXuOxn0NbBwiaJlv7RTqb
	AmQHNEoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUwm-000000054UK-1TIy;
	Mon, 07 Dec 2026 09:23:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUwl-000000054Tr-0Cxn
	for linux-i3c@lists.infradead.org;
	Mon, 07 Dec 2026 09:23:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4E4016123D;
	Mon,  7 Dec 2026 09:23:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796635426;
	b=Vjih4OSP/dCYbLBVKna/+4jA33T2V+MYWwOhUOVhP+aRNV/MuS0exUGWE0cpNNmuF+jZ
	 PWB+zFj3yeTrYHcHsoQVteF5l4+vPelleegLaqWzDYP3x6CFvBiFcfICjTUWkElLOKoyT
	 acZZgjV0YIX71ZyYNHb03fbqYKtCYZ9b767SDdrxAloXb6ugwrs9FgNUA/LsHg8qql8dg
	 3JqQdTJ8VCu9zsduVb4f+nxq0AbcyTER0Wj+9QiKdI7/X2xjQMFxZ06skkGMUX7/883B4
	 wtAF/8K7TZVpbNg5tjag1m8MBJXkB+d712F95roAvNtiYvlJ0dRbhlacRtPi/USLibg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796635426;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DWV9vIsi+5CFC+mw0WwMGwwKEoYTWVUeu72iR8VwftQ=;
	b=IyMhEPDj55fG/KqekB6JhpLe+Nu3Tr1lTju/yXbHxJBGlV3kQY1JH2w+LoIBC7E9EfXa
	 qVhCwmfOQTtx8jHO5iuIi4pID+LJHlHAUtBEOgqN/ebb3DZazokP7ECj9Gn3kslwywhgU
	 ghudVAVdK0uXVRjywvtl5GTI0BiNB2T1oo7B2ejKXH6WyQ1JrTKDV0kCM8YUVrtgdJqgk
	 wX4hdm3UyAZnDwhP81darpbktE1kIEcbbd4ClnsZbxNtSKjkMtJWJGFcBbjWVYMHKnWuB
	 3ngDNJbfO6JZSB+K8qDLYmzm51r6dzXqK15Fdp6/SC0l+7HdtXagABRRQWuBzkqBggQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8FAC91F00936;
	Mon,  7 Dec 2026 09:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635426;
	bh=DWV9vIsi+5CFC+mw0WwMGwwKEoYTWVUeu72iR8VwftQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ST604nPv0JOpZCdUE8I1MrCUE2fiDB8GREfDgNERsdnHUedBcVhr2RP0kpsVpRy7m
	 lZbxGTtMN0kdDhX8XD4tGK/pvP7+5dvTi9N9qX+ATFNmqllmNVGedP07M2p85aseWy
	 BHPn/8FwLsAKNMEwAtjX2buQNwP6LZcw0EIvO1EcWrTLAEsiyOEybCcmq0xVHwUGAS
	 YBAuzFIubSAFoYMHA0HghkODXJXvP0c4/yaZybTUcig14hS+fmE5ovN6STWR7OHJoI
	 OrMTUdmysYWFVUX7tJqP0RRV+lTL5li4WQa2gfJFQSi8flqfzjb1EQlmRn9cQp7PyQ
	 iXJKcEzOYXI+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2060050BDA;
	Mon,  7 Dec 2026 09:23:45 +0000 (UTC)
From: Junyi Zhao via B4 Relay <devnull+junyi.zhao.amlogic.com@kernel.org>
Date: Mon, 07 Dec 2026 17:23:44 +0800
Subject: [PATCH] i3c: master: svc: fix clock balance when runtime PM is
 enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-i3c-bug-fix-v1-1-01a303d92417@amlogic.com>
X-B4-Tracking: v=1; b=H4sIAB97FmsC/yXMyw5AMBCF4VeRWZuEatxeRSx0TBkLpEUk4t0Vy
 +8k57/AsxP2UEcXOD7EyzIHpHEENHbzwCh9MKhE5alKCpSM0OwDWjmxIk2q16azJUF4rI7D/NW
 a9rffzcS0vQm47wfugqy1bwAAAA==
X-Change-ID: 20261207-i3c-bug-fix-9c4c2d4baf8c
To: Miquel Raynal <miquel.raynal@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Clark Wang <xiaoning.wang@nxp.com>, Jun Li <jun.li@nxp.com>
Cc: linux-i3c@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Junyi Zhao <junyi.zhao@amlogic.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796635424; l=1605;
 i=junyi.zhao@amlogic.com; s=20260924; h=from:subject:message-id;
 bh=8KdUPN/kDHrCyQAEtqrs7AtoZ3cY9msJDRKqntTlam8=;
 b=kWda/v8OnBMOLLLvV/UOH+TiBFvAm3dtBXCIugwn+mSGo/Er5BpYrp+HMYz8YlRSvzXKFw2ef
 YirZYsmU9sUBCE1yAgqwkjuAS+Gy+NTdMXv0ovJhQZoytGPxxQ9c6lq
X-Developer-Key: i=junyi.zhao@amlogic.com; a=ed25519;
 pk=hiL5PjGIksGFiWvEx9J3MhQqU/ro6vNbj72NIw4bbvA=
X-Endpoint-Received: by B4 Relay for junyi.zhao@amlogic.com/20260924 with
 auth_id=1054
X-Original-From: Junyi Zhao <junyi.zhao@amlogic.com>
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Reply-To: junyi.zhao@amlogic.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Junyi Zhao <junyi.zhao@amlogic.com>

The clocks are enabled by clk_bulk_prepare_enable() in probe() and are
only released by the runtime PM suspend callback. However, the runtime
PM callbacks may never have run before the driver is removed, e.g. when
CONFIG_PM is disabled or runtime PM is forbidden via sysfs, leaving the
clocks prepared and enabled after the driver is gone.

Check the runtime PM status in the remove path: if the device is still
active, disable and unprepare the clocks.

Fixes: 05be23ef78f7 ("i3c: master: svc: add runtime pm support")
Signed-off-by: Junyi Zhao <junyi.zhao@amlogic.com>
---
 drivers/i3c/master/svc-i3c-master.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/i3c/master/svc-i3c-master.c b/drivers/i3c/master/svc-i3c-master.c
index 365969fbbd92..5994e5a43015 100644
--- a/drivers/i3c/master/svc-i3c-master.c
+++ b/drivers/i3c/master/svc-i3c-master.c
@@ -2167,6 +2167,13 @@ static void svc_i3c_master_remove(struct platform_device *pdev)
 	i3c_master_unregister(&master->base);
 
 	pm_runtime_disable(&pdev->dev);
+	/*
+	 * Runtime suspend may never have run before remove (e.g. CONFIG_PM
+	 * disabled or runtime PM forbidden via sysfs), so balance the
+	 * clk_bulk_prepare_enable() from probe here.
+	 */
+	if (!pm_runtime_status_suspended(&pdev->dev))
+		clk_bulk_disable_unprepare(master->num_clks, master->clks);
 }
 
 static void svc_i3c_save_regs(struct svc_i3c_master *master)

---
base-commit: 7e0cef0dcbe0c561f09e8bbb950617ac36fb7dcb
change-id: 20261207-i3c-bug-fix-9c4c2d4baf8c

Best regards,
--  
Junyi Zhao <junyi.zhao@amlogic.com>



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

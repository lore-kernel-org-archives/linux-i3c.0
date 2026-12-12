Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5986F606A31A
	for <linux-i3c@archiver.kernel.org>; Sat, 12 Dec 2026 09:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zar8lzCG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZ54n5PD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=msbW3sgTbOHIhIwLDec5dhK+TcY5DHNGrt/rbyDzXKs=; b=zar8lzCGU7v4TXXQbqfSi2rSHb
	55Cs8lnj9XpcMPx5CstspcrEIDu+RqGKvRydzyFsYgFNRus2fOEqxPcwgBNnn3vjySWbAR4To7K9B
	CU/SmvS8S2G2j3IjGN2aEDCfOqkxL/xYV9YR7iYxBB4PUrg66gyxQ0yq2Iac2LwlnS8KjF5jT1wdP
	MrXvVluG+i5mf3GRR92hwTTqgA9qAMCXxG6+XPv9fWVqTzaU1NKuI7nImYuCRAQRZUd08+38cEUMr
	EL++lOrdzREUwkTk27TJnYwisIzcYoHOMkc+Vpyc3YKfY7lpz6PVVbUlIKNRxeIIZE8zLAehur+Ga
	I2RBqAUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJSN-00000002m5w-3VaP;
	Sat, 12 Dec 2026 09:31:56 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJSJ-00000002m46-2OcJ
	for linux-i3c@lists.infradead.org;
	Sat, 12 Dec 2026 09:31:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 090E961D3C;
	Sat, 12 Dec 2026 09:31:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067910;
	b=JT3CwYE1WFI5vEiGldjLvHs1HgdgUjmTwpvNflIbrEMh5n2ihCWHdR8mymvbL+RC4Ukc
	 dnAVAqxLvVb57c4hNoAXWRw+kb4+4g3jK7BLJ8JcVnyZXZSekHcKj7+SJzMERIjeeCCpA
	 TgQto79Z0MmmhX5lV4oDLEz9b/utD9ss7Dek9wBrrdKaPv4pxCNgHzhOGFp3SaAkfo5l5
	 K3w0w+4ViWzA4quLKFldOWo96ycDeizhjPmO363QlmtMGBUtcn6SQ2Cb28xQu6r09zoGv
	 Oh52s37WnitU3BnKTfEdlxSZUDZXzXCvkJVfjzIzOoKK/PpY1CbLkJhyIbvLoJyZYVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067910;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6ghi1dgcYOR1D/jGAB344bYGGrHLBf1YfWdTSOJ86wk=;
	b=pzNzk5YT4staBRENzGLdfwV1oYkQYGU3bN0Q7tBLNcVT75LfuW68E8NlRrKF087lGyK4
	 uKHhTNbX5f3yIaGXY3935yid7ogV90B4fbXc30KmlW0KiuF/EUcfA/COuSJjpQnrZqPzR
	 uldPVJNB70sq/4Kl6Uor1pQ52AqMDlEmiEcgtSNEM/qWsOv1dLltfTXoc6FTkU4PiEzXJ
	 8VRtbxgo2wzulm884Yz/dhcYyhSPiEIlECNYHL4osID2GX0lk9IbF5aH2GDAX4fNgq0du
	 0hLWwV5n+6zSckDdM/VBcNil4yoKhkirAS++IqNPG1gGh0Bx8rbQgXbVj9DJGGJQa6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AEE891F01569;
	Sat, 12 Dec 2026 09:31:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067910;
	bh=6ghi1dgcYOR1D/jGAB344bYGGrHLBf1YfWdTSOJ86wk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WZ54n5PDO4PU+e83EtFKprlrUw/8mBzK2le4DhEcpGE0gCJ0NEbjLbdkeDIcPyiMu
	 xSFU2VouM2NiE0rotgovsBKWjO7YlfSrIOISN2zOpRLZ1nxxH6N6ZZU2WIZ535r8oK
	 8oECjrEkQ65fSSf7vJ0KVFrKXsEilxh+3Qn/+Msu/PZwj6JtXLZuQ6monBYUWcuAYo
	 XirCF4X4ycunyw3T5wA6fy/S3p9ig988zeEvRg4ddl2Ld/ID4tvS5CXF1r8lK1lN3H
	 BcE/oCWphEmWzLm2WIcNd8aYouBj2kRwWo/bd+F0NpkfKEu3tjbX3LdjegKx+O8oAI
	 psMNHu2G853dw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D60A752D85;
	Sat, 12 Dec 2026 09:31:48 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:31:48 +0100
Subject: [PATCH 4/4] i3c: serialize dev->desc clear and free leaked IBIs on
 unregister
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261212-i3c-core-v1-4-3a2b9a91ae74@microsoft.com>
References: <20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com>
In-Reply-To: <20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Frank Li <Frank.Li@nxp.com>
Cc: Boris Brezillon <bbrezillon@kernel.org>, 
 Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, linux-i3c@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 Felix Marti <felixmarti@microsoft.com>, stable+noautosel@kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067906; l=5246;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=Z49qQExPDBLFDRprouu5kEOld4hG677r6l2f14AYdd0=;
 b=t9S8sYfSkGy2GYMPQ182JoopVzqKn0mB+TChBkQxvkOAIkDIcjFd50Z/dlZ9+8SK4KHBaMtBV
 GO1xXa3JOSdDYV9m57BIFUHMdmNlykidGcGquYVN9ZJ2/0Fap+xqk7i
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Reply-To: felixmarti@microsoft.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Felix Marti <felixmarti@microsoft.com>

Fix two teardown bugs in i3c_master_unregister_i3c_devs():

1. i3cdev->dev->desc is cleared without holding master->bus.lock, racing
   with concurrent holders of struct i3c_device calling
   i3c_device_do_xfers(), i3c_device_get_info(), or
   i3c_device_get_supported_xfer_mode() under i3c_bus_normaluse_lock()
   before i3c_master_detach_free_devs() frees the descriptor, and both
   i3c_device_get_info() and i3c_device_get_supported_xfer_mode()
   dereference dev->desc without a NULL check after teardown.
2. During controller unregistration, after device_unregister() has run
   both bus_type.remove() and any driver devm cleanup actions (preserved
   by commit 5b9481a41571 ("i3c: master: Remove i3c_device_free_ibi from
   i3c_device_remove")), any remaining i3cdev->ibi left behind by a
   driver without IBI teardown leaks its workqueue and controller IBI
   pool when the descriptor is freed.

Hold i3cdev->dev->ibi_mutex across tearing down any remaining IBI and
clearing i3cdev->dev->desc under i3c_bus_maintenance_lock(&master->bus),
flush any pending IBI reaper work before releasing struct i3c_device,
and guard dev->desc in i3c_device_get_info() (zero-filling *info when
detached) and i3c_device_get_supported_xfer_mode().

Discovered by an AI code review agent and drafted with assistance from
GitHub Copilot (Claude Opus 5.5) while auditing I3C controller unbind
teardown; the concurrent dev->desc clear race was not triggered
directly, and the patch was compile-tested (W=1) on i3c/next and
regression-tested on an integration kernel under 2-SMP qemu-system-arm
(-M ast2600-evb, CONFIG_PROVE_LOCKING=y; no physical I3C hardware
attached).

Fixes: 3a379bbcea0a ("i3c: Add core I3C infrastructure")
Fixes: 5b9481a41571 ("i3c: master: Remove i3c_device_free_ibi from i3c_device_remove")
Cc: <stable+noautosel@kernel.org> # depends on core IBI slot refactoring
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/i3c/device.c    | 18 ++++++++++++++----
 drivers/i3c/internals.h |  1 +
 drivers/i3c/master.c    |  8 +++++++-
 3 files changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/i3c/device.c b/drivers/i3c/device.c
index 3c288df2741c..6a024e4cfb63 100644
--- a/drivers/i3c/device.c
+++ b/drivers/i3c/device.c
@@ -102,7 +102,10 @@ void i3c_device_get_info(const struct i3c_device *dev,
 		return;
 
 	i3c_bus_normaluse_lock(dev->bus);
-	*info = dev->desc->info;
+	if (dev->desc)
+		*info = dev->desc->info;
+	else
+		memset(info, 0, sizeof(*info));
 	i3c_bus_normaluse_unlock(dev->bus);
 }
 EXPORT_SYMBOL_GPL(i3c_device_get_info);
@@ -325,7 +328,14 @@ int i3c_device_request_ibi(struct i3c_device *dev,
 }
 EXPORT_SYMBOL_GPL(i3c_device_request_ibi);
 
-static void i3c_device_free_ibi_locked(struct i3c_device *dev)
+/**
+ * i3c_device_teardown_ibi_locked() - Tear down device IBI under ibi_mutex
+ * @dev: I3C device whose IBI resources should be released
+ *
+ * Context: Process context with @dev->ibi_mutex held and outside
+ *          &i3c_bus.lock.
+ */
+void i3c_device_teardown_ibi_locked(struct i3c_device *dev)
 {
 	struct i3c_master_controller *master = i3c_bus_to_i3c_master(dev->bus);
 	bool rpm_ibi_allowed = i3c_bus_rpm_ibi_allowed(dev->bus);
@@ -390,7 +400,7 @@ static void i3c_device_free_ibi_locked(struct i3c_device *dev)
 void i3c_device_free_ibi(struct i3c_device *dev)
 {
 	mutex_lock(&dev->ibi_mutex);
-	i3c_device_free_ibi_locked(dev);
+	i3c_device_teardown_ibi_locked(dev);
 	mutex_unlock(&dev->ibi_mutex);
 
 	flush_work(&dev->reap_ibi_work);
@@ -470,7 +480,7 @@ u32 i3c_device_get_supported_xfer_mode(struct i3c_device *dev)
 	u32 modes;
 
 	i3c_bus_normaluse_lock(dev->bus);
-	modes = i3c_dev_supported_xfer_modes_locked(dev->desc);
+	modes = dev->desc ? i3c_dev_supported_xfer_modes_locked(dev->desc) : 0;
 	i3c_bus_normaluse_unlock(dev->bus);
 
 	return modes;
diff --git a/drivers/i3c/internals.h b/drivers/i3c/internals.h
index e599ae87a420..605d5130b1ea 100644
--- a/drivers/i3c/internals.h
+++ b/drivers/i3c/internals.h
@@ -43,6 +43,7 @@ int i3c_dev_request_ibi_locked(struct i3c_dev_desc *dev,
 			       const struct i3c_ibi_setup *req);
 void i3c_free_ibi_info(struct i3c_device_ibi_info *ibi);
 void i3c_device_drain_reap_ibis_locked(struct i3c_device *i3cdev);
+void i3c_device_teardown_ibi_locked(struct i3c_device *dev);
 
 /**
  * i3c_writel_fifo - Write data buffer to 32bit FIFO
diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 21ea97f1bf4d..47f50f02e653 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -3712,8 +3712,14 @@ static void i3c_master_unregister_i3c_devs(struct i3c_master_controller *master)
 			get_device(&i3cdev->dev->dev);
 			device_unregister(&i3cdev->dev->dev);
 		}
-		flush_work(&i3cdev->dev->reap_ibi_work);
+		mutex_lock(&i3cdev->dev->ibi_mutex);
+		i3c_device_teardown_ibi_locked(i3cdev->dev);
+		i3c_bus_maintenance_lock(&master->bus);
 		i3cdev->dev->desc = NULL;
+		i3c_bus_maintenance_unlock(&master->bus);
+		mutex_unlock(&i3cdev->dev->ibi_mutex);
+
+		flush_work(&i3cdev->dev->reap_ibi_work);
 		put_device(&i3cdev->dev->dev);
 		i3cdev->dev = NULL;
 	}

-- 
Git-157)



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

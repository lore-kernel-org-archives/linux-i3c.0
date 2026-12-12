Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F17C606A339
	for <linux-i3c@archiver.kernel.org>; Sat, 12 Dec 2026 09:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qrKlV5So;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbdeYLub
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GCkf0b8lBlIV/uybO1Ac1q0gaMhUAAZROqRBPVT8QY4=; b=qrKlV5SowwwPA16mXvaZEBGJ1p
	Q/2LfBW/B/2lw+dRpD54miq1quzGKYvmVKMnhc1ALrWCGfJxFXJxEXLxTOgWS96WDktPO+SJXcnCA
	Ll+gxP6W3GglUssnx8q+15dPmcOtNoW2/Fkb7qrHkCSHhX1TGxjLno2a0uXlwZ00xOnyTS3TbiCc6
	yjymoQP6OZdO3SBrLf5zF5BuzlRyu/QZH1i1oV3bAtDvZlkYIEGhLmqvzhTOMzol4rGrNULDKzSwJ
	LMRAH5BsBHg+0SkW63jL3XNfkR6gAMwPO3SIGojUxAitsFpYCBBfFyEMbpIYqSCN2fPtX+dzF9M/T
	itzjZO9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJSP-00000002m6X-1POj;
	Sat, 12 Dec 2026 09:31:57 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJSJ-00000002m42-1VSl
	for linux-i3c@lists.infradead.org;
	Sat, 12 Dec 2026 09:31:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C9C4261D1D;
	Sat, 12 Dec 2026 09:31:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067910;
	b=MmOBPelwruL/SaD/4SvYh2t8iRQERaNIbvlQr7BfW6bhio1Hl72Pkas0xs0QzMn5G6bW
	 I2tfEaECzNIfp3IOPP9oPwzZ8Sg4eCVdeeCJg479i6o0RK++Ua1fo3uSfyzsxKPslYJ7Y
	 9x502MxrR6hTd9SXkMNseBXroCKYOlsDTzTkutJQ2RKBRCGnFbwUk6w3z3m1slsBAccOE
	 XxllGdPkiadVwzLTW1Xx+wTy/zUfYqL4HQTzZ1Ocvi7OwBP8nz5WvyQ8wiCUJrNAwhv+1
	 uwQpEHE1oVZuBrHvDXGojflJZmT94a6BHVT9a/97OHonTHFlD7H+qgnH5MiVt4GbXUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067910;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YkYoHL4Xt3Ir/Qc0NlQgxgNZVcadp4e/FDjqTi/XV8w=;
	b=h+EQWwbUEZKLn553V3h/umeq+I680DNrngPOTU0KX4kivBmK+65kJYUTK1owwEB6DIPu
	 BtK8+5RtAnEUzx8NWJFYppZMyyhCUXEbNjXD2DsSiEytnnXjeA/3kkUhQ5xdpi0cQzcEy
	 z02ifKSFRn1Am6gWpqzg6fsG0eVKhTSKt/YtiNY4GWRYoJeu1zWgVu+wIg8ENruWuE0zd
	 1zvNG/inMbdh2McCmKhxFmc+Uz+XgJyK3u8Pcnq/2q67/D265j0DbEyy4QnePmtycd/bj
	 Ik0S1u7/8yx2Yyga81iwaImgsV5AWynmzMbbluHkM9An663Nuoz4GGyiqW+Lgyr4kyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F32A71F01567;
	Sat, 12 Dec 2026 09:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067910;
	bh=YkYoHL4Xt3Ir/Qc0NlQgxgNZVcadp4e/FDjqTi/XV8w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EbdeYLubQGOMMqlRYMiwyzzCDs+mwGZ06Xg8CebTdqXE7U6Xl2H03JxCuOChqoGim
	 u0mgPZKh9VXZxhuyJLrkvGjGC3VtKa6s9s9dmGxPvu1Wydo3BtKobXKmNxoYRaqD5f
	 Mhohw7Dy+GbGHaPCVowdmrVJLy1ZXVZFr5+dTqI5IvT2LX6NlINRtvWLA0tbA3aYbB
	 zvOzL52j9THrasI5O5/d8mCCOEYX6eTq8HNBgSW4dl3NOVf1mJx+r0i05+S8oyrRH8
	 gbyOKXJ5gGAnlp9trzCJDjpQwNvTG82LETlTfE6WtXLrDIRgBsaeBVgrXDxZH3bXYJ
	 YzDQMDu642P5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7500F52D7D;
	Sat, 12 Dec 2026 09:31:48 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:31:46 +0100
Subject: [PATCH 2/4] i3c: fix Runtime PM refcount imbalances across IBI
 lifecycle
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261212-i3c-core-v1-2-3a2b9a91ae74@microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067906; l=6546;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=XT/FiaOFKtikUXUqpriNUSqnL90W9J6fAFe5N4RoNGo=;
 b=dhBDIH+ICGTV0YjzpXC04dB4In/SMR5Al7VpbRSCxpIr4EhTFzmPuvgMIIIRXydKkO+nVxvcr
 HPm1fo+R+BCA63e4fYWKBx9HyPB4qPJ7ewU6mQqAIXMR/4PzlZFz+hx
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

When !i3c_bus_rpm_ibi_allowed(bus), i3c_device_enable_ibi() holds an
active Runtime PM reference on the controller until IBIs are disabled.
Several paths leak, underflow, or invert locking on Runtime PM:

1. Calling i3c_dev_free_ibi_locked() while dev->ibi->enabled is still
   true (for example after i3c_device_disable_ibi() failed because an
   unplugged target NACKed DISEC) frees dev->ibi without dropping the
   active-IBI Runtime PM reference, keeping the controller permanently
   RPM_ACTIVE. In addition, i3c_device_free_ibi() must acquire any
   rpm_ibi_allowed Runtime PM reference before i3c_bus_normaluse_lock()
   rather than inside bus.lock.
2. During duplicate-PID DAA reattachment in
   __i3c_master_add_i3c_dev_locked(), olddev->ibi->enabled is cleared so
   its active-IBI Runtime PM reference transfers to newdev, but if
   i3c_dev_request_ibi_locked() or i3c_dev_enable_ibi_locked() fails on
   newdev, that reference is leaked.
3. Calling i3c_device_enable_ibi() on an already-enabled IBI leaks an
   extra Runtime PM reference, while calling i3c_device_disable_ibi() on
   an already-disabled IBI drops a reference that is not held.

Pair the active-IBI Runtime PM reference strictly with transitions of
dev->ibi->enabled between false and true, and acquire rpm_ibi_allowed
Runtime PM outside bus.lock in i3c_device_free_ibi().

Discovered by an AI code review agent and drafted with assistance from
GitHub Copilot (Claude Opus 5.5) while auditing I3C IBI teardown and
Runtime PM handling; Runtime PM autosuspend was not active in the mock
QEMU controller, and the patch was compile-tested (W=1) on i3c/next and
regression-tested on an integration kernel under 2-SMP qemu-system-arm
(-M ast2600-evb, CONFIG_PROVE_LOCKING=y; no physical I3C hardware
attached).

Fixes: 990c149c61ee ("i3c: master: Introduce optional Runtime PM support")
Cc: <stable+noautosel@kernel.org> # depends on core IBI slot refactoring
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/i3c/device.c | 30 ++++++++++++++++++++++++++----
 drivers/i3c/master.c | 17 ++++++++++++++++-
 2 files changed, 42 insertions(+), 5 deletions(-)

diff --git a/drivers/i3c/device.c b/drivers/i3c/device.c
index 93adf4c74004..ed9c8a05a1a4 100644
--- a/drivers/i3c/device.c
+++ b/drivers/i3c/device.c
@@ -166,9 +166,11 @@ EXPORT_SYMBOL_GPL(i3c_device_get_max_write_xfer_bytes);
  */
 int i3c_device_disable_ibi(struct i3c_device *dev)
 {
+	bool rpm_ibi_allowed = i3c_bus_rpm_ibi_allowed(dev->bus);
+	bool was_enabled = false;
 	int ret;
 
-	if (i3c_bus_rpm_ibi_allowed(dev->bus)) {
+	if (rpm_ibi_allowed) {
 		ret = i3c_bus_rpm_get(dev->bus);
 		if (ret)
 			return ret;
@@ -177,14 +179,23 @@ int i3c_device_disable_ibi(struct i3c_device *dev)
 	i3c_bus_normaluse_lock(dev->bus);
 	if (dev->desc) {
 		mutex_lock(&dev->desc->ibi_lock);
-		ret = i3c_dev_disable_ibi_locked(dev->desc);
+		if (!dev->desc->ibi) {
+			ret = -EINVAL;
+		} else if (!dev->desc->ibi->enabled) {
+			ret = 0;
+		} else {
+			was_enabled = true;
+			ret = i3c_dev_disable_ibi_locked(dev->desc);
+		}
 		mutex_unlock(&dev->desc->ibi_lock);
 	} else {
 		ret = -ENOENT;
 	}
 	i3c_bus_normaluse_unlock(dev->bus);
 
-	if (!ret || i3c_bus_rpm_ibi_allowed(dev->bus))
+	if (rpm_ibi_allowed)
+		i3c_bus_rpm_put(dev->bus);
+	else if (!ret && was_enabled)
 		i3c_bus_rpm_put(dev->bus);
 
 	return ret;
@@ -206,6 +217,7 @@ EXPORT_SYMBOL_GPL(i3c_device_disable_ibi);
  */
 int i3c_device_enable_ibi(struct i3c_device *dev)
 {
+	bool was_enabled = false;
 	int ret;
 
 	ret = i3c_bus_rpm_get(dev->bus);
@@ -215,6 +227,7 @@ int i3c_device_enable_ibi(struct i3c_device *dev)
 	i3c_bus_normaluse_lock(dev->bus);
 	if (dev->desc) {
 		mutex_lock(&dev->desc->ibi_lock);
+		was_enabled = dev->desc->ibi && dev->desc->ibi->enabled;
 		ret = i3c_dev_enable_ibi_locked(dev->desc);
 		mutex_unlock(&dev->desc->ibi_lock);
 	} else {
@@ -222,7 +235,7 @@ int i3c_device_enable_ibi(struct i3c_device *dev)
 	}
 	i3c_bus_normaluse_unlock(dev->bus);
 
-	if (ret || i3c_bus_rpm_ibi_allowed(dev->bus))
+	if (ret || was_enabled || i3c_bus_rpm_ibi_allowed(dev->bus))
 		i3c_bus_rpm_put(dev->bus);
 
 	return ret;
@@ -280,6 +293,12 @@ EXPORT_SYMBOL_GPL(i3c_device_request_ibi);
  */
 void i3c_device_free_ibi(struct i3c_device *dev)
 {
+	bool rpm_ibi_allowed = i3c_bus_rpm_ibi_allowed(dev->bus);
+	int rpm_ret = 0;
+
+	if (rpm_ibi_allowed)
+		rpm_ret = i3c_bus_rpm_get(dev->bus);
+
 	i3c_bus_normaluse_lock(dev->bus);
 	if (dev->desc) {
 		mutex_lock(&dev->desc->ibi_lock);
@@ -287,6 +306,9 @@ void i3c_device_free_ibi(struct i3c_device *dev)
 		mutex_unlock(&dev->desc->ibi_lock);
 	}
 	i3c_bus_normaluse_unlock(dev->bus);
+
+	if (rpm_ibi_allowed && !rpm_ret)
+		i3c_bus_rpm_put(dev->bus);
 }
 EXPORT_SYMBOL_GPL(i3c_device_free_ibi);
 
diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index ee4430b6a3fc..5d3bcc36ccd9 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -2889,6 +2889,8 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 	 * him.
 	 */
 	if (ibireq.handler) {
+		bool ibi_reenabled = false;
+
 		mutex_lock(&newdev->ibi_lock);
 		ret = i3c_dev_request_ibi_locked(newdev, &ibireq);
 		if (ret) {
@@ -2901,8 +2903,14 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 				dev_err(&master->dev,
 					"Failed to re-enable IBI on device %d-%llx",
 					master->bus.id, newdev->info.pid);
+			else
+				ibi_reenabled = true;
 		}
 		mutex_unlock(&newdev->ibi_lock);
+
+		if (enable_ibi && !ibi_reenabled &&
+		    !i3c_bus_rpm_ibi_allowed(&master->bus))
+			i3c_master_rpm_put(master);
 	}
 
 	return;
@@ -4501,6 +4509,7 @@ void i3c_dev_free_ibi_locked(struct i3c_dev_desc *dev)
 		return;
 
 	if (dev->ibi->enabled) {
+		unsigned long flags;
 		int ret;
 
 		dev_err(&master->dev, "Freeing IBI that is still enabled\n");
@@ -4509,8 +4518,14 @@ void i3c_dev_free_ibi_locked(struct i3c_dev_desc *dev)
 			ret = i3c_dev_disable_ibi_locked(dev);
 			i3c_master_rpm_put(master);
 		}
-		if (ret)
+		if (ret) {
 			dev_err(&master->dev, "Failed to disable IBI before freeing\n");
+			spin_lock_irqsave(&dev->ibi->queue_lock, flags);
+			dev->ibi->enabled = false;
+			spin_unlock_irqrestore(&dev->ibi->queue_lock, flags);
+		}
+		if (!i3c_bus_rpm_ibi_allowed(&master->bus))
+			i3c_master_rpm_put(master);
 	}
 
 	{

-- 
Git-157)



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9709A606A336
	for <linux-i3c@archiver.kernel.org>; Mon, 21 Dec 2026 21:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xcb4k3hl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j+yj5tDZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=q+6XMebq4w31IOKAAP3BfAw1AFWfQ+29ldGPgD83YTU=; b=Xcb4k3hl2CqNAIb376OF7qCGBV
	mZenmFbRf1CjfpVaGa/qW54eAoDdydT61yEA2/rfEEYWv+cfMHQ2uo0jspFBAUI67oDcQSDHyQLtK
	qO0JPX56vClmEzuBVOyY8IJOTZL4oXtzF67cVFlZoxdbbvQIIxrAdPMfpcxsxihQEyr+B88+ap1tB
	GmQFa+4KcQPZeTvMyZCqyNNXxMT1/JhfiGD/BBRD1UCIoOWHPgwzA+fxWyY2lHvVJ6hD41usrQJE4
	qFiEiK4MT7JmK/qY2J4CaOhYJor7aQ170MRzxye6YOY9QkWlXc5tA4moqPAWSi543b3dxFkIr50mc
	fuFSLMWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkfL-00000009DpV-1YN5;
	Mon, 21 Dec 2026 21:11:31 +0000
Received: from mail-dy1-x1348.google.com ([2607:f8b0:4864:20::1348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkfI-00000009DnF-1kwn
	for linux-i3c@lists.infradead.org;
	Mon, 21 Dec 2026 21:11:29 +0000
Received: by mail-dy1-x1348.google.com with SMTP id 5a478bee46e88-38abcd4209eso190557eec.0
        for <linux-i3c@lists.infradead.org>; Mon, 21 Dec 2026 13:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797887486; x=1798492286; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYzmliE7MFfcqnkDhGgOMhiRtA3DfrW9kQNSKhTlRsE=;
        b=j+yj5tDZ7mkcBhvvBuRsBiSZLGkvujWEERIjWcO/NJqaWPvAeV4tZ1aiLOtvR2W8ZC
         deAp+gaoxSPVBpyXcIrIYa99AwkBg4UWjyHQ/ZxryPQTH7iXMAI/tRKB23UnRWhW8sae
         OcYsR3sqUXtWIEngY9l+JESOmMH7/hK818j6YnavY2G86E70U14KHTZdfykcTOe0Retj
         yV9fANLtcoUJZ8N7euK6uzLAJ3FoHr6seGrwp4IWQJCpR5CeRW1k85eSYcU8IXBQu2jG
         1tGYPnCx+6N7MRMN3oeERfX9tSRla/D8O6u3vo7rag/Jgdm9r4RLMXAsSbDI54knyyyQ
         uEAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887486; x=1798492286;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FYzmliE7MFfcqnkDhGgOMhiRtA3DfrW9kQNSKhTlRsE=;
        b=0qyPyxKRd0V2sL0Nl2fT2jjF/jlHP1mqnx17UWSB0bz448q6V/PEVwxzutH9cmf8Ts
         0/VGm108gcuI28rUSW8tYX4MaV9JibCXlEkcBcp68YWZQj6+VE4PYUFnRd46+aWpsuny
         nTJBddZUoTcfvTVu9bR817Y0GLZVrYXBXNAQytSmBIi9+IM2V5S/LYhQDceZMs2KqMoX
         JXd7xJp45UtTIFCdOwcSZQDHYv8GVG1f+tM4fieLf8AM2q0C0fFC6r0J4opHnDzL/zkW
         9VnexIYcEPrXM1VESvpJKWGT2IPN9bL1ZwcMCXjsZ0AjkKVNOrN31gNDPQIzHP4Kb8uA
         S2OQ==
X-Forwarded-Encrypted: i=1; AL+hErFqa+Nml2BIyZGvyp/WBoWnSZNRlbyLqnZLOGG2VvwpWfPtZ2UY92y5/dXHFK3nvstnJGHTXxNnhuY=@lists.infradead.org
X-Gm-Message-State: AB4q+uFjlswgTFjasANfeQ1RhupgT+I7hJIdeDS3jZfkm0D5OFoTmgJ4
	CwCjMROp3mFez+mb5pZBWihqLz6rxCvu6miPwQphC0TarlipI5d1VSuvLIV7QLNSTyiIolY7EuC
	uOnR0/+xA8oysfo+LnwHbHU4Ags2NuA==
X-Received: from dlgu13-n1.prod.google.com ([2002:a05:701a:cc0d:10b0:1c4:f7b8:8e9e])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:8157:10b0:1b7:7922:68b6 with SMTP id a92af1059eb24-1c1be237316mr7218975c88.2.1797887486328;
 Mon, 21 Dec 2026 13:11:26 -0800 (PST)
Date: Mon, 21 Dec 2026 21:11:20 +0000
In-Reply-To: <20261221211120.3778774-1-samagazaryan@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261221211120.3778774-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221211120.3778774-5-samagazaryan@google.com>
Subject: [PATCH v3 4/4] i3c: master: Preserve IBI workqueue across DAA
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Felix Marti <felixmarti@microsoft.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_131128_465706_4D362268 
X-CRM114-Status: GOOD (  24.92  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When DAA re-adds a device that is already known,
__i3c_master_add_i3c_dev_locked() runs with the bus maintenance lock
held and calls i3c_dev_free_ibi_locked() on the old descriptor. That
destroys its IBI workqueue, which waits for any handler still running.
If that handler starts a private transfer, as mctp_i3c_ibi_handler()
does, it blocks on the bus lock and the two deadlock:

  INFO: task i3c-hub-detecto:895 blocked for more than 120 seconds.
  Call trace:
   __flush_workqueue+0x104/0x3a8
   drain_workqueue+0xb4/0x158
   destroy_workqueue+0x5c/0x2c8
   i3c_dev_free_ibi_locked+0x50/0x88
   i3c_master_add_i3c_dev_locked+0x248/0x3b8
   hci_cmd_v1_daa+0x214/0x448
   i3c_hci_daa+0x1c/0x30
   i3c_master_do_daa+0x58/0x130

  INFO: task kworker/u16:1:141099 blocked for more than 121 seconds.
  Workqueue: 10-20a0168000f i3c_master_handle_ibi
  Call trace:
   rwsem_down_read_slowpath+0x21c/0x528
   down_read+0x48/0xd0
   i3c_bus_normaluse_lock+0x18/0x28
   i3c_device_do_priv_xfers+0x7c/0xb8
   mctp_i3c_ibi_handler+0x170/0x308
   i3c_master_handle_ibi+0x60/0xe0

Free only the controller IBI resources of the old descriptor and move
its IBI info, workqueue included, to the new one.

If requesting controller IBI resources for the new descriptor fails,
keep the IBI info on it anyway, marked as having no controller
resources. A handler may still be running on its workqueue, and keeping
it there means i3c_device_free_ibi() still waits for that handler when
the driver unbinds. Enabling IBIs on such a device fails with -ENODEV,
and disabling or freeing them skips the controller.

This depends on the previous patch, since the controller now frees the
old IBI pool while a handler may still be running. IBIs queued for the
old descriptor that have not started are dropped, and a handler that is
already running completes against the new one.

Fixes: 9fd00df05e81 ("i3c: master: handle IBIs in order they came")
Fixes: 36faa04ce3d9 ("i3c: master: Remove i3c_dev_disable_ibi_locked(olddev) on device hotjoin")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---

Notes:
    Changes in v3:
    - No code changes; rebased on i3c/next.
    
    Changes in v2:
    - If requesting controller IBI resources for the new descriptor fails,
      keep the IBI info on it, marked as having no controller resources,
      instead of destroying its workqueue from a system workqueue. Driver
      teardown then still waits for a running handler.
    - Drop the destroy_work member this made unnecessary.

 drivers/i3c/master.c       | 52 ++++++++++++++++++++++++++++++--------
 include/linux/i3c/master.h |  5 ++++
 2 files changed, 46 insertions(+), 11 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index bfc55a74f396..c497e9cddd28 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -2773,6 +2773,7 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 					    u8 addr, bool probe)
 {
 	struct i3c_device_info info = { .dyn_addr = addr };
+	struct i3c_device_ibi_info *old_ibi = NULL;
 	struct i3c_dev_desc *newdev, *olddev;
 	u8 old_dyn_addr = addr, expected_dyn_addr;
 	struct i3c_ibi_setup ibireq = { };
@@ -2815,10 +2816,9 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 			newdev->dev->desc = newdev;
 
 		/*
-		 * We need to restore the IBI state too, so let's save the
-		 * IBI information and try to restore them after olddev has
-		 * been detached+released and its IBI has been stopped and
-		 * the associated resources have been freed.
+		 * We need to restore the IBI state too, so save the IBI
+		 * information and move it to newdev once olddev has been
+		 * detached and released.
 		 */
 		mutex_lock(&olddev->ibi_lock);
 		if (olddev->ibi) {
@@ -2834,9 +2834,21 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 			 * a new address. This will result in NACK or timeout.
 			 * So, update the olddev->ibi->enabled flag to false
 			 * to avoid DISEC with OldAddr.
+			 *
+			 * Free only the controller IBI resources and hand
+			 * olddev->ibi, workqueue included, over to newdev.
+			 * Destroying the workqueue here would wait for any
+			 * running IBI handler while we hold the bus
+			 * maintenance lock, and the handler may be waiting
+			 * for that lock.
 			 */
 			olddev->ibi->enabled = false;
-			i3c_dev_free_ibi_locked(olddev);
+			if (olddev->ibi->has_controller_resources) {
+				i3c_dev_free_ibi_controller_locked(olddev);
+				olddev->ibi->has_controller_resources = false;
+			}
+			old_ibi = olddev->ibi;
+			olddev->ibi = NULL;
 		}
 		mutex_unlock(&olddev->ibi_lock);
 
@@ -2890,9 +2902,16 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 	 * should request the IBI again instead of trying to hide that from
 	 * him.
 	 */
-	if (ibireq.handler) {
+	if (old_ibi) {
 		mutex_lock(&newdev->ibi_lock);
-		ret = i3c_dev_request_ibi_locked(newdev, &ibireq);
+		/*
+		 * Keep the IBI info on newdev even if the controller request
+		 * fails. A handler may still be running on its workqueue, and
+		 * the driver's i3c_device_free_ibi() must wait for it.
+		 */
+		newdev->ibi = old_ibi;
+		ret = i3c_dev_request_ibi_controller_locked(newdev, &ibireq);
+		newdev->ibi->has_controller_resources = !ret;
 		if (ret) {
 			dev_err(&master->dev,
 				"Failed to request IBI on device %d-%llx",
@@ -4322,9 +4341,14 @@ int i3c_dev_disable_ibi_locked(struct i3c_dev_desc *dev)
 {
 	int ret;
 
-	ret = i3c_dev_disable_ibi_controller_locked(dev);
-	if (ret)
-		return ret;
+	if (!dev->ibi)
+		return -EINVAL;
+
+	if (dev->ibi->has_controller_resources) {
+		ret = i3c_dev_disable_ibi_controller_locked(dev);
+		if (ret)
+			return ret;
+	}
 
 	reinit_completion(&dev->ibi->all_ibis_handled);
 	if (atomic_read(&dev->ibi->pending_ibis))
@@ -4380,6 +4404,9 @@ int i3c_dev_enable_ibi_locked(struct i3c_dev_desc *dev)
 {
 	int ret;
 
+	if (dev->ibi && !dev->ibi->has_controller_resources)
+		return -ENODEV;
+
 	ret = i3c_dev_enable_ibi_controller_locked(dev);
 	if (!ret)
 		dev->ibi->enabled = true;
@@ -4471,6 +4498,8 @@ int i3c_dev_request_ibi_locked(struct i3c_dev_desc *dev,
 		destroy_workqueue(ibi->wq);
 		kfree(ibi);
 		dev->ibi = NULL;
+	} else {
+		ibi->has_controller_resources = true;
 	}
 
 	return ret;
@@ -4528,7 +4557,8 @@ void i3c_dev_free_ibi_locked(struct i3c_dev_desc *dev)
 			dev_err(&master->dev, "Failed to disable IBI before freeing\n");
 	}
 
-	i3c_dev_free_ibi_controller_locked(dev);
+	if (dev->ibi->has_controller_resources)
+		i3c_dev_free_ibi_controller_locked(dev);
 
 	if (dev->ibi->wq) {
 		destroy_workqueue(dev->ibi->wq);
diff --git a/include/linux/i3c/master.h b/include/linux/i3c/master.h
index f0b8fe89a3cc..fb1384149d63 100644
--- a/include/linux/i3c/master.h
+++ b/include/linux/i3c/master.h
@@ -136,6 +136,10 @@ struct i3c_ibi_slot {
  *		     rejected by the master
  * @num_slots: number of IBI slots reserved for this device
  * @enabled: reflect the IBI status
+ * @has_controller_resources: the controller holds IBI resources for this
+ *			      device, set up by its ->request_ibi() hook. Only
+ *			      false after DAA re-added the device and the
+ *			      controller failed to set them up again
  * @wq: workqueue used to execute IBI handlers.
  * @handler: IBI handler specified at i3c_device_request_ibi() call time. This
  *	     handler will be called from the controller workqueue, and as such
@@ -159,6 +163,7 @@ struct i3c_device_ibi_info {
 	unsigned int max_payload_len;
 	unsigned int num_slots;
 	unsigned int enabled;
+	bool has_controller_resources;
 	struct workqueue_struct *wq;
 	void (*handler)(struct i3c_device *dev,
 			const struct i3c_ibi_payload *payload);
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

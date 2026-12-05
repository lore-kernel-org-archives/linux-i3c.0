Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6968606A68D
	for <linux-i3c@archiver.kernel.org>; Sat,  5 Dec 2026 06:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bI/V6qqA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DxXh4Q90
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=6YUtjB88A3mveaSH1k9rVy8PXUk8svW3AITn9f1TOKs=; b=bI/V6qqA1jrZraV2LYhSL4Hm96
	J6cr2j4K1jVVNpxgeKVsR4bkG6Xon/C3jA/FNV1TOHTapfxlT0ToV67Ki46cI83VdocEUuqXetzjE
	GGHzG8RACbRLfTUv6Ayfeg5QBFLuEJHlcl+R0WE59pyCxYbV/v8qs+j+aej20Xryv6X2rJ9dsv1S7
	imPAK7stHX2tSVXcakLgQ1/a/P/F8hOn4mjMAufigks+WIive0Wh8OjdvzIET9Yqsnt98PMWuBCuU
	faLSnb6zigFRTkokSUidwvXLyE7Fc84IozM5kgshbdfT7kpMHjrTShaTdve+7MXqTyLS1x/ISrqIu
	JSyJIfkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjgi-000000026CA-2dGq;
	Sat, 05 Dec 2026 06:56:04 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjgf-000000026B4-1Eqv
	for linux-i3c@lists.infradead.org;
	Sat, 05 Dec 2026 06:56:02 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-3846d5f54c1so2162987eec.1
        for <linux-i3c@lists.infradead.org>; Fri, 04 Dec 2026 22:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796453760; x=1797058560; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m7NrKX1zHYktimo+apD19Q32F4W+HITNVHjcOYeZrk0=;
        b=DxXh4Q90FrL9dZIBWldPJlAAw6kMJxy+hGMcpoIZ1m05r7E0IHSsBR44xaQQm4Zpm/
         d1Dd0vD1U1lizfoyx9fIg1s1zgHH4f6kwCMUnckNzZ0ne2770H2gyFOEq+l7yDfXSboh
         sukyzQ2UnGSz5BKzUEohp+SJOmqbgveyKl7ILfUFVNK9QIeSu3aRqXvWOovY1rtuOdrD
         /Ekk1hyrTqY6NulADX6XfV05GC90M/Vv9tKnrBcyOV+g2pffPuTCPQzpDZQfeENnneHn
         QqyDqTn1vIIKhsR1uZg05JzhKEXEy/OU8Cgqks9wrBpD5FNPF/9fwD0ULG9c05UwjO9/
         y6ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453760; x=1797058560;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7NrKX1zHYktimo+apD19Q32F4W+HITNVHjcOYeZrk0=;
        b=bLUtFRIgndQtISFSnwk52e+4cw6cX7MrGykfoKheQ77JMxHVsxyb22SnVNi0v9uLZ9
         BWh32fmQG9vxZQGOLZ0+YdlZL+NMHpRGGdZEte+FQP6hth3zPNLkiKYQcsLB9tAr/owF
         kaxq8XeWHxoxiWR3KTrPJmfJIuXa1QEPKLEphwJvwtqwXAqJ11+L1ESZCXD7XQNuTg9Q
         QyFzqbsYaIqr+y5m41HsbBLQxd3yFtH9YFMYE9D+kWjXGXlqPy6fpH31EUS2ReIKYqjT
         EJHnvUF7lwnD/Lw5zK9jNOQEtqvZ4pK/6gJffbAo+Z2ShaA+9CcZQ4OuSeiaTyzKZchm
         BiKw==
X-Forwarded-Encrypted: i=1; AL+hErF/E1xwCM5UVCB9Hk25fQUQ5Ga5Ba9qrVlJi5BKiP5Cj071hz+er/W/c5bOzXUDH1LrWvzKScgw8F4=@lists.infradead.org
X-Gm-Message-State: AB4q+uF5207aT+ILHV/hyWrfIrauDhvdrwiy2yxF95eb7d4VvX3WU+0N
	q8aG6o6Eg5RNbsfrhsnNv/K/hHDxa7TVf7jQ6thmP2/bUOH0glNpZieIC3edeyWZgHckFlEZpD1
	g4o8n3G7FTOOOKYNla/G6PbHvW6ZCOg==
X-Received: from dybmt11.prod.google.com ([2002:a05:7300:d58b:b0:378:1191:3e95])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:d214:b0:387:422c:fe14 with SMTP id 5a478bee46e88-387521e34b4mr4012973eec.40.1796453760231;
 Fri, 04 Dec 2026 22:56:00 -0800 (PST)
Date: Sat,  5 Dec 2026 06:55:52 +0000
In-Reply-To: <20261205065552.2594113-1-samagazaryan@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261205065552.2594113-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205065552.2594113-5-samagazaryan@google.com>
Subject: [PATCH v2 4/4] i3c: master: Preserve IBI workqueue across DAA
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Bart Van Assche <bvanassche@acm.org>, 
	linux-kernel@vger.kernel.org, Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_225601_340486_F63531C2 
X-CRM114-Status: GOOD (  24.49  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
    Changes in v2:
    - If requesting controller IBI resources for the new descriptor fails,
      keep the IBI info on it, marked as having no controller resources,
      instead of destroying its workqueue from a system workqueue. Driver
      teardown then still waits for a running handler (Sashiko).
    - Drop the destroy_work member this made unnecessary.

 drivers/i3c/master.c       | 52 ++++++++++++++++++++++++++++++--------
 include/linux/i3c/master.h |  5 ++++
 2 files changed, 46 insertions(+), 11 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index e52254f65145..58112c0dd5fd 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -2768,6 +2768,7 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 					    u8 addr, bool probe)
 {
 	struct i3c_device_info info = { .dyn_addr = addr };
+	struct i3c_device_ibi_info *old_ibi = NULL;
 	struct i3c_dev_desc *newdev, *olddev;
 	u8 old_dyn_addr = addr, expected_dyn_addr;
 	struct i3c_ibi_setup ibireq = { };
@@ -2810,10 +2811,9 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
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
@@ -2829,9 +2829,21 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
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
 
@@ -2885,9 +2897,16 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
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
@@ -4291,9 +4310,14 @@ int i3c_dev_disable_ibi_locked(struct i3c_dev_desc *dev)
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
@@ -4349,6 +4373,9 @@ int i3c_dev_enable_ibi_locked(struct i3c_dev_desc *dev)
 {
 	int ret;
 
+	if (dev->ibi && !dev->ibi->has_controller_resources)
+		return -ENODEV;
+
 	ret = i3c_dev_enable_ibi_controller_locked(dev);
 	if (!ret)
 		dev->ibi->enabled = true;
@@ -4440,6 +4467,8 @@ int i3c_dev_request_ibi_locked(struct i3c_dev_desc *dev,
 		destroy_workqueue(ibi->wq);
 		kfree(ibi);
 		dev->ibi = NULL;
+	} else {
+		ibi->has_controller_resources = true;
 	}
 
 	return ret;
@@ -4497,7 +4526,8 @@ void i3c_dev_free_ibi_locked(struct i3c_dev_desc *dev)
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
2.56.1.915.g69d5ec7298-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C7A606A338
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 02:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HR2YTwPj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W7rAwQvj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=xrRfcbPftR9pvGaHadc1+NYOpg8HShGxQsbk0gxUWdM=; b=HR2YTwPj85678eriATaAAuMdiS
	FqB1VvSQGHSuNkll8yP7XaQxJe9bo1fun2U/uSQtOOcry8nux6+IdOxtoMpxu+QubN28ApGBzAfR6
	07SZvp1lMbjXM/4C4cKMk9QsiDdceLwFGDFPm/NCyTw3QlPPm61cYyNxUjWtJod8XT7dP0fj00w0m
	UiBZBTxbHgTi09S5Wn+ty7b3hPml1mp2O83AssNfBXy6eDuFvi6JoppnSCCTE6MTSU2qJxvOf3wPB
	B7MvsidrvxVN4Rpa5ZAtR4vjP/vewR0j8wyz3uUfQjPqFk8Xs3VvmtYa0xqoBJ3HW9QpVQ8xKUvjL
	Opv5r9GA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYa23-00000009xLB-01mv;
	Wed, 02 Dec 2026 02:25:19 +0000
Received: from mail-dl1-x1247.google.com ([2607:f8b0:4864:20::1247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYa20-00000009xJm-2GtT
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 02:25:17 +0000
Received: by mail-dl1-x1247.google.com with SMTP id a92af1059eb24-1b592e9841bso12123822c88.1
        for <linux-i3c@lists.infradead.org>; Tue, 01 Dec 2026 18:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796178315; x=1796783115; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=alXZ11dc47TIFhXQ/Vnhz4PtJfFufUaQYAwALNQIUNA=;
        b=W7rAwQvjnLAoGV9KCU4j+JtzSk4ZQkBBkbnj/I5OdTGbXkzk8c/7uYXaPghClc1RzD
         f6VtC3YjgW15GjmT4NF8lBpdPCDKd8vmNQhheVu2g8DpAMlSq8dEHzjaJ4sZ+sBERpoe
         gE2c3i/sLurr5e2SaWE/j/RGORR7+xksSD0xKijnXuRwyXwzAF2N2WFfMpVNTd0pZQ4o
         Y9rHB6RG5eHlo3u5OoUviZWTYvoWdTSyEjUS5WHg7W6dd5PrLYXPghyNwcW5Pbg5YSTI
         MYwIKf8PUUyl8vW6eDg3co4SM+lTUEvsDMuEzFP8ofQPiG81mSL3K4CN97kik/HeDJx5
         6yJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796178315; x=1796783115;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=alXZ11dc47TIFhXQ/Vnhz4PtJfFufUaQYAwALNQIUNA=;
        b=Tl1G/hZE1ANU1eFEdfAvX54lAjqDDtuA8rD8qeT5SIxnESIhvPePPRChL9jXzyM6Ya
         TDNLK0/cn4wT4iY4QDTJNSu0txAhpNZ6F5UAOBfRdsWKDoELCj4ck8seL6GAcO/BHRcx
         JwRSVw62Obky+Sfl0o/u72iy4eBSw51qmcWSD0xdinIcx9a9uQ7X6emuQVGLYNLR1hfm
         VdCA5jGPmZf9K8ulHvMCLTwVHzPJscxXJYxTnIkgh4Q4YPTXarvuMa17nVt1lKDsj6/G
         ZQzQA/zR6ldmsVU/GK6kFcKgMypNDt9pkq4c+ehj6SsbjTTgGe5WqPoKjo0Nu5ZO03cS
         4lSQ==
X-Forwarded-Encrypted: i=1; AL+hErFBZRuT01TANKfp0Wa9ezukYG4iAGzZZuTrnlMmGyEG6CyJS2C9A5naf2pkYz/iGpEbcrLt/pP2Di0=@lists.infradead.org
X-Gm-Message-State: APuU4Z+0dd7uUVE9B4QE7f8qu8se+eQdfl1t/u7v9kcMBEfKnEeTiJyk
	85TDrLlhmd1ETa7pplgn00C8scwWu512+WJ6Z4D9lhT2AUNhZyJga6g65ySIgD0X3PxX3F/09aB
	S6bUohtaLqwgDVyXeEOq/f6Rx6nhWUg==
X-Received: from dybqo16.prod.google.com ([2002:a05:7301:6790:b0:386:a9a2:8073])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:418a:b0:381:3b6:6c3d with SMTP id 5a478bee46e88-38571417ca8mr58078697eec.35.1796178314786;
 Tue, 01 Dec 2026 18:25:14 -0800 (PST)
Date: Wed,  2 Dec 2026 02:25:02 +0000
In-Reply-To: <20261202022502.3661797-1-samagazaryan@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202022502.3661797-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202022502.3661797-3-samagazaryan@google.com>
Subject: [PATCH RFC 2/2] i3c: master: Preserve IBI workqueue across DAA
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_182516_588561_22D368C9 
X-CRM114-Status: GOOD (  21.75  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
its IBI info, workqueue included, to the new one. If requesting
controller IBI resources for the new descriptor fails, destroy the
workqueue from a system workqueue so that never happens under the bus
lock.

This depends on the previous patch, since the controller now frees the
old IBI pool while a handler may still be running. IBIs queued for the
old descriptor that have not started are dropped, and a handler that is
already running completes against the new one.

Fixes: 9fd00df05e81 ("i3c: master: handle IBIs in order they came")
Fixes: 36faa04ce3d9 ("i3c: master: Remove i3c_dev_disable_ibi_locked(olddev) on device hotjoin")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---
 drivers/i3c/master.c       | 39 +++++++++++++++++++++++++++++++-------
 include/linux/i3c/master.h |  2 ++
 2 files changed, 34 insertions(+), 7 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 75c44c45bd08..22fe970ce3ac 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -2728,6 +2728,17 @@ i3c_master_search_i3c_dev_duplicate(struct i3c_dev_desc *refdev)
 	return NULL;
 }
 
+static void i3c_dev_free_ibi_work(struct work_struct *work)
+{
+	struct i3c_device_ibi_info *ibi = container_of(work,
+						       struct i3c_device_ibi_info,
+						       destroy_work);
+
+	if (ibi->wq)
+		destroy_workqueue(ibi->wq);
+	kfree(ibi);
+}
+
 /**
  * __i3c_master_add_i3c_dev_locked() - add an I3C slave to the bus
  * @master: master used to send frames on the bus
@@ -2743,6 +2754,7 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 					    u8 addr, bool probe)
 {
 	struct i3c_device_info info = { .dyn_addr = addr };
+	struct i3c_device_ibi_info *old_ibi = NULL;
 	struct i3c_dev_desc *newdev, *olddev;
 	u8 old_dyn_addr = addr, expected_dyn_addr;
 	struct i3c_ibi_setup ibireq = { };
@@ -2785,10 +2797,9 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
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
@@ -2804,9 +2815,18 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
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
+			i3c_dev_free_ibi_controller_locked(olddev);
+			old_ibi = olddev->ibi;
+			olddev->ibi = NULL;
 		}
 		mutex_unlock(&olddev->ibi_lock);
 
@@ -2860,13 +2880,17 @@ static void __i3c_master_add_i3c_dev_locked(struct i3c_master_controller *master
 	 * should request the IBI again instead of trying to hide that from
 	 * him.
 	 */
-	if (ibireq.handler) {
+	if (old_ibi) {
 		mutex_lock(&newdev->ibi_lock);
-		ret = i3c_dev_request_ibi_locked(newdev, &ibireq);
+		newdev->ibi = old_ibi;
+		ret = i3c_dev_request_ibi_controller_locked(newdev, &ibireq);
 		if (ret) {
 			dev_err(&master->dev,
 				"Failed to request IBI on device %d-%llx",
 				master->bus.id, newdev->info.pid);
+			newdev->ibi = NULL;
+			/* destroy_workqueue() waits, so not under the bus lock */
+			queue_work(system_dfl_wq, &old_ibi->destroy_work);
 		} else if (enable_ibi) {
 			ret = i3c_dev_enable_ibi_locked(newdev);
 			if (ret)
@@ -4354,6 +4378,7 @@ int i3c_dev_request_ibi_locked(struct i3c_dev_desc *dev,
 
 	atomic_set(&ibi->pending_ibis, 0);
 	init_completion(&ibi->all_ibis_handled);
+	INIT_WORK(&ibi->destroy_work, i3c_dev_free_ibi_work);
 	ibi->handler = req->handler;
 	ibi->max_payload_len = req->max_payload_len;
 	ibi->num_slots = req->num_slots;
diff --git a/include/linux/i3c/master.h b/include/linux/i3c/master.h
index d58070a72a49..55f3309ca42b 100644
--- a/include/linux/i3c/master.h
+++ b/include/linux/i3c/master.h
@@ -136,6 +136,7 @@ struct i3c_ibi_slot {
  * @num_slots: number of IBI slots reserved for this device
  * @enabled: reflect the IBI status
  * @wq: workqueue used to execute IBI handlers.
+ * @destroy_work: frees @wq and this structure from a system workqueue
  * @handler: IBI handler specified at i3c_device_request_ibi() call time. This
  *	     handler will be called from the controller workqueue, and as such
  *	     is allowed to sleep (though it is recommended to process the IBI
@@ -159,6 +160,7 @@ struct i3c_device_ibi_info {
 	unsigned int num_slots;
 	unsigned int enabled;
 	struct workqueue_struct *wq;
+	struct work_struct destroy_work;
 	void (*handler)(struct i3c_device *dev,
 			const struct i3c_ibi_payload *payload);
 };
-- 
2.56.1.911.g883d8bcb20-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9426F606A31F
	for <linux-i3c@archiver.kernel.org>; Wed, 30 Dec 2026 20:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jFAloSv2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OnKW0NIy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	Mime-Version:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=Xegg9YX3CwEYVCL66K4vhg5Zq7RgHHUY416CPy2+boc=; b=jFAloSv2PHc28eMikCWIvUczdm
	v17OeJTx6QJS/6mr9RmBRh0nRF6Uw7EP1blSNocqXInmORGHQ0XyvUZN1ML8rKaT+outShM3r1aLp
	ms0CvYVQc9RH56lqo4hND8XbULHgZcYoEywNJPwpKraFBzLMpVlEpovEu+bfoJSkB56kTGTuk1UeF
	4rXLdODR152rup0GJszB+9bpU+J+UTVjs9xgE6lfeRZu6w4YTkDMTubg4aR4RjVSKFFrAjqkvwvG5
	XokrlDcbqm+8//RkQ2muqp3CIyHIsTbNzI8HyN+CqxVZbvWZILtd6HnfYyhfgQ92Q/blsvvDeAs8v
	k1xTFROg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj0BB-00000006MUv-1F9a;
	Wed, 30 Dec 2026 20:21:49 +0000
Received: from mail-dy1-x1347.google.com ([2607:f8b0:4864:20::1347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj0B8-00000006MUW-2x9g
	for linux-i3c@lists.infradead.org;
	Wed, 30 Dec 2026 20:21:48 +0000
Received: by mail-dy1-x1347.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso8130965eec.0
        for <linux-i3c@lists.infradead.org>; Wed, 30 Dec 2026 12:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798662105; x=1799266905; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K6mxkA9CYIfcyV5lmf0uV0HkHqnmJCFCWXRgpsiW3EA=;
        b=OnKW0NIyxWrRGp0ENvM9ZOHkoB/hlM9meG0f9Fdb74fq9UPqsbAJCn+nVZIAr2IE3i
         7KByTHF6EB+zWl3wx2q1jHmupLvDxoTAGfQEoWXz1+rBcqh6qcxrscFS1KqFaYWqdH93
         y7X06yc5VV2L/0QHWOSUhvzl+Ysp9lKcP95NTY5Ky02Xm4qGG/QBEUeOGzjQNjCjXe7x
         mkxzBnK/UVfT0Obkik0efMo8IDYdc4kh5VYTxFQHdRygrTC4OXR1bVOXNwsrwv7ECSR7
         2DYfyqbBoMLM97u04oDt6ACliVe9h4e7bsVXEe8RrnpG/Bi5gUwMSe9Q+GceQsZQky3D
         I9Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798662105; x=1799266905;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K6mxkA9CYIfcyV5lmf0uV0HkHqnmJCFCWXRgpsiW3EA=;
        b=2e7dyTUYaWoU/743H7KUVq332so724sLWQRMwRvjNc1mWLDDpJ+M2f1PPY7FTmxYYq
         09DoAcJpgF7g/FY7rm0+H7GTptI7C1Ly7KNxlt+ti3F/Whcp0KbLme1srZWPnmhhUCuO
         ptjxJX8ZCpsg+WfYLigpCHQ6EwppcUKA1PnpZQXvtY0UZqsvMhct/eUXZrGu+b7YPsk0
         38jGGBhOEbqmJ/A2VlyaRANwaf5HvInlMUEpjgIS2U7DWlVzJLsMHSXbJ11te1zVdXEQ
         b6MnzKS0hvY+Q4TT1wubC7pBwu3wR6CXbipJrARu2Y+E/8yKNILF5tpcyy4ljOlTwPjW
         AN5w==
X-Forwarded-Encrypted: i=1; AL+hErFI8QESnPA0RiT/gbZC1+c+zEqaufhvFXoXyMWJnE34QriIdWhIS90/6+KDKPwNvkXrTZt0ERxTfNQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uH2Kllok4KomRGZ1+PoRPyW+4vBcOVrbU6/Rx4dPDV8s/7oDd31
	qBR4xV/UZTnr5gu3juoHcWAz15fFsQXBpoy7P9+o9S1zWH53zgmalnjfWp9xh0HUJdKxK1yyJJA
	qauD8eERUGO3nMPV6VPzxXqH3jWSEUg==
X-Received: from dybsq14.prod.google.com ([2002:a05:7301:710e:b0:381:e4bb:7fb7])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:cb87:b0:38d:675e:4dab with SMTP id 5a478bee46e88-38d675e4e36mr10103404eec.27.1798662104699;
 Wed, 30 Dec 2026 12:21:44 -0800 (PST)
Date: Wed, 30 Dec 2026 20:21:42 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230202142.2953011-1-samagazaryan@google.com>
Subject: [PATCH v2] i3c: hub: Use i3c_master_set_info() in bus_init
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Lakshay Piplani <lakshay.piplani@nxp.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_122146_779400_FB1CB7F0 
X-CRM114-Status: GOOD (  17.51  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i3c_hub_master_bus_init() assigns controller->this directly to
hub->hub_dev->desc instead of calling i3c_master_set_info(), and
i3c_hub_master_bus_cleanup() clears controller->this back to NULL.

This causes several lifetime and NULL-pointer bugs:

1. controller->bus.cur_master is never initialized, so reading the
   current_master or hotjoin sysfs attributes of a virtual hub
   controller immediately dereferences a NULL pointer.

2. controller->this aliases the hub's descriptor on the parent bus.
   When a parent-bus DAA re-adds the hub, the core frees olddev and
   updates hub->hub_dev->desc to newdev, leaving every virtual
   controller's controller->this dangling. Reading the virtual
   controller's bcr, dcr, pid, dynamic_address, or hdrcap sysfs
   attributes then results in a use-after-free.

3. i3c_hub_master_bus_cleanup() runs in i3c_master_unregister() before
   device_unregister(&master->dev) tears down sysfs, so clearing
   controller->this = NULL exposes a NULL pointer to concurrent sysfs
   readers. If i3c_master_rpm_get() fails and bus_cleanup() is skipped,
   i3c_masterdev_release() frees master->this, which still points to
   the parent bus's descriptor.

Copy the hub's device info via i3c_device_get_info() and bail out with
-ENODEV if the hub has no dynamic address. Pick a free address on the
virtual bus, preferring the hub's own dynamic address so sysfs matches
and skipping any address claimed by downstream I3C boardinfo entries
since i3c_master_bus_init() reserves DT-requested init_dyn_addr slots
only after ->bus_init() returns and fails with -EBUSY on collision.
Register a dedicated descriptor with the core via i3c_master_set_info(),
isolating the virtual controller's descriptor from parent-bus DAA churn
while leaving transfer, CCC, DAA, and IBI forwarding through
hub->hub_dev untouched.

Drop i3c_hub_master_bus_cleanup() as well. Clearing controller->this
before i3c_master_detach_free_devs() would make the master->this != dev
checks succeed for the virtual controller's own descriptor, calling
i3c_hub_detach_i3c_dev() on an unattached descriptor and freeing
master->this before i3c_masterdev_release().

Fixes: b0cfe49a2e3b ("i3c: hub: Add support for the I3C interface in the I3C hub")
Tested-by: Lakshay Piplani <lakshay.piplani@nxp.com>
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---
Changes in v2:
- Split out as a standalone patch and dropped v1 patch 2/2. Lakshay
  Piplani's v24 patch 01/11 already guards current_master_show() and
  hotjoin_show() against a NULL cur_master, so the remaining
  hotjoin_store() locking and i3c_master_bus_init() cur_master check
  will be sent separately once that patch lands.
- Carried Tested-by from Lakshay Piplani on FRDM-i.MX93 with a P3H2x4x
  I3C hub and downstream P3T1755 sensor.
- Rebased onto i3c/next commit 8704e453a745.
- Link to v1: https://lore.kernel.org/all/20261221204400.3701054-1-samagazaryan@google.com/

 drivers/i3c/hub.c | 82 +++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 72 insertions(+), 10 deletions(-)

diff --git a/drivers/i3c/hub.c b/drivers/i3c/hub.c
index 539028768084..474b76120bf0 100644
--- a/drivers/i3c/hub.c
+++ b/drivers/i3c/hub.c
@@ -84,18 +84,73 @@ i3c_hub_controller_depth(struct i3c_master_controller *controller)
 	return depth;
 }
 
+static bool
+i3c_hub_addr_reserved_by_boardinfo(struct i3c_master_controller *controller,
+				   u8 addr)
+{
+	struct i3c_dev_boardinfo *boardinfo;
+
+	list_for_each_entry(boardinfo, &controller->boardinfo.i3c, node) {
+		if (boardinfo->init_dyn_addr == addr ||
+		    boardinfo->static_addr == addr)
+			return true;
+	}
+
+	return false;
+}
+
+static int
+i3c_hub_alloc_controller_addr(struct i3c_master_controller *controller,
+			      u8 preferred_addr)
+{
+	int addr, start;
+
+	/*
+	 * i3c_master_bus_init() reserves DT-requested I3C addresses only after
+	 * ops->bus_init() returns and fails with -EBUSY if an init_dyn_addr
+	 * slot is already occupied. Prefer the hub's own dynamic address and
+	 * skip any address claimed by downstream I3C boardinfo entries.
+	 */
+	start = preferred_addr;
+	while (start < I3C_MAX_ADDR) {
+		addr = i3c_master_get_free_addr(controller, start);
+		if (addr < 0)
+			break;
+		if (!i3c_hub_addr_reserved_by_boardinfo(controller, addr))
+			return addr;
+		start = addr + 1;
+	}
+
+	start = 0;
+	while (start < preferred_addr) {
+		addr = i3c_master_get_free_addr(controller, start);
+		if (addr < 0 || addr >= preferred_addr)
+			break;
+		if (!i3c_hub_addr_reserved_by_boardinfo(controller, addr))
+			return addr;
+		start = addr + 1;
+	}
+
+	return -ENOMEM;
+}
+
 /**
- * i3c_hub_master_bus_init() - Bind controller to hub device
+ * i3c_hub_master_bus_init() - Initialize the virtual controller info
  * @controller: Virtual controller for a hub port
  *
- * Associates the virtual controller with the hub device descriptor so that
- * transfers are executed through the hub on the parent bus.
+ * Sets up the lockdep class for the virtual bus lock and registers the
+ * virtual controller's own device descriptor with the I3C core via
+ * i3c_master_set_info().
+ *
+ * Return: 0 on success, or a negative error code.
  */
 static int i3c_hub_master_bus_init(struct i3c_master_controller *controller)
 {
 	struct i3c_hub_controller *hub_controller;
+	struct i3c_device_info hub_info, info = { };
 	struct i3c_hub *hub;
 	unsigned int depth;
+	int ret;
 
 	hub_controller = dev_get_drvdata(&controller->dev);
 	if (!hub_controller || !hub_controller->hub)
@@ -123,13 +178,21 @@ static int i3c_hub_master_bus_init(struct i3c_master_controller *controller)
 		WARN_ONCE(1, "i3c-hub: nesting depth %u exceeds lockdep support\n",
 			  depth);
 
-	controller->this = hub->hub_dev->desc;
-	return 0;
-}
+	i3c_device_get_info(hub->hub_dev, &hub_info);
+	if (!hub_info.dyn_addr)
+		return -ENODEV;
 
-static void i3c_hub_master_bus_cleanup(struct i3c_master_controller *controller)
-{
-	controller->this = NULL;
+	ret = i3c_hub_alloc_controller_addr(controller, hub_info.dyn_addr);
+	if (ret < 0)
+		return ret;
+
+	info.dyn_addr = ret;
+	info.pid = hub_info.pid;
+	info.bcr = hub_info.bcr;
+	info.dcr = hub_info.dcr;
+	info.hdr_cap = hub_info.hdr_cap;
+
+	return i3c_master_set_info(controller, &info);
 }
 
 static int i3c_hub_attach_i3c_dev(struct i3c_dev_desc *dev)
@@ -682,7 +745,6 @@ static void i3c_hub_recycle_ibi_slot(struct i3c_dev_desc *desc,
 
 const struct i3c_master_controller_ops i3c_hub_master_ops = {
 	.bus_init = i3c_hub_master_bus_init,
-	.bus_cleanup = i3c_hub_master_bus_cleanup,
 	.attach_i3c_dev = i3c_hub_attach_i3c_dev,
 	.reattach_i3c_dev = i3c_hub_reattach_i3c_dev,
 	.detach_i3c_dev = i3c_hub_detach_i3c_dev,

base-commit: 8704e453a7451fd290345f9f3e0f53cfbf638718
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

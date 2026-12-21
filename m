Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91881606A33C
	for <linux-i3c@archiver.kernel.org>; Mon, 21 Dec 2026 20:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e8ufEi1E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f4SAkJae
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=aUh7HDXTYRkWgWXj1Od6aQH/CDpXwsQN/4i3+K0Zyao=; b=e8ufEi1E0LNfMyaoEKNFHrVkcT
	5YUrsT0t9tPIypfhbUsNYNvTvBS2zB3bTOYT6uA14efQgT92UKCcOrQeV3CkUXCoRqN2I6ilGquM3
	RfY/Svv2cWY9mVqIopTrke5WPlRBWHYgkAEA2ocEXLUhGjUawZ3Cuv43uS6woBNp4Gt1uDqX6/ufz
	6JFHCdS8o9hzGQuSUNxnz9ZvTZqCk7Qd9rQ7wnV5AS7WNTZGmAlj6Q6MKWUaxe3MgSDtd1BJqxGwA
	vYxlOkKaGC7f5tyFknPVbgd5S/N74ENxlQA/XYXGkjAHtuCNO7iCVLOAW/1Qrh7sgfWiJCbAom3Z8
	LZ600wuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkEr-00000009CqS-1OvS;
	Mon, 21 Dec 2026 20:44:09 +0000
Received: from mail-dy1-x1348.google.com ([2607:f8b0:4864:20::1348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkEo-00000009CpK-0w3a
	for linux-i3c@lists.infradead.org;
	Mon, 21 Dec 2026 20:44:07 +0000
Received: by mail-dy1-x1348.google.com with SMTP id 5a478bee46e88-38aac41160eso239851eec.1
        for <linux-i3c@lists.infradead.org>; Mon, 21 Dec 2026 12:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797885845; x=1798490645; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tDyuO68yJV0xdcRCyuFEnvnM1PbiDikPsrRT1XzPrmY=;
        b=f4SAkJaeOtr1MJn0gpA8aIpMHULis6oz3/aU/cmEDq04R98ODEAbI2FXl4/Q48J8xs
         hPlObkOXPe2fqAqrKJGMSXtx9s3eKQrxZSReEKsSKyktjxpC871w2otbvLDRett66Iyy
         ctjYIVuXHcWdcvfVouBMeADfUyOG9uuUhLCaykD9UvI6GmNiWp5Iuf9ZkAOpetaRrRhq
         8N+HMMFXfVbgpz1FXYQphnnRwYgDxEdBmjf0KZG30TFgnVfnBsgLft7vapkrAH60NNg8
         wtpICfHAb1N48T3R7MJjnoUNmwE6H6KPq/6me3v6An0V8O/bXx92KUSbcChHfTTGRuak
         sTow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885845; x=1798490645;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tDyuO68yJV0xdcRCyuFEnvnM1PbiDikPsrRT1XzPrmY=;
        b=qCOLcPuizmZIoBs3XqqfNHjFPuic/qhk9yQBSqiwPtAD1Tu+8tuPw1zNsDlI5WmfJL
         oYD6dFPln/aGvtsLGamMs8qIFO+psVeU7BsYnnKBzcog1fg50BUVcpBZ6LaLevBqjne0
         735cOx79ShBQL4XLNQnDX8TCI3whO9GcTQxW5Koq2iMRHOpboV5opUTTBXtCv24elQ9v
         SjChDcM3ELZzlvqgd8EvoslYPlsTQr5GbDDaC0X205sMwXWWmKfkWzbDbWmlvsWXMiwe
         sb1NAq2aV4bTax8cGASwHggjI7Ethwe/7z3xhHpogdBqAjwsB58PMSKLpjrLdOqoyq4V
         qJqw==
X-Forwarded-Encrypted: i=1; AL+hErG1WPQ0fWoHwKbzV3Os9B6OD+KhTPZ+hX/0ICLDYMkRccuVTEvIEObI/jMRtjOZpdfcbxLFInpkw7M=@lists.infradead.org
X-Gm-Message-State: AB4q+uEBUJzhCZkEcDRJK460b3MdPwZajW3MBuNG6alVNqt/4yjXiKjY
	atmeAR+IZP2jrTdln3e3WDrqgWBBdpLEhw3yqNvzze4HD446ic7g69pj9WmXFxjhqpb5HSfSZhs
	26YIV1kAKWnUC5ePFGXPPuujfPOm4KQ==
X-Received: from dybph1.prod.google.com ([2002:a05:7301:4181:b0:385:e49a:dd09])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:30c8:b0:38a:68b2:729 with SMTP id 5a478bee46e88-38a9a0a6880mr11305871eec.25.1797885844383;
 Mon, 21 Dec 2026 12:44:04 -0800 (PST)
Date: Mon, 21 Dec 2026 20:43:59 +0000
In-Reply-To: <20261221204400.3701054-1-samagazaryan@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261221204400.3701054-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221204400.3701054-2-samagazaryan@google.com>
Subject: [PATCH 1/2] i3c: hub: Use i3c_master_set_info() in bus_init
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Lakshay Piplani <lakshay.piplani@nxp.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_124406_264963_6A22503D 
X-CRM114-Status: GOOD (  16.68  )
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
Register a dedicated descriptor with the core via i3c_master_set_info().

Drop i3c_hub_master_bus_cleanup() as well. Clearing controller->this
before i3c_master_detach_free_devs() would make the master->this != dev
checks succeed for the virtual controller's own descriptor, calling
i3c_hub_detach_i3c_dev() on an unattached descriptor and freeing
master->this before i3c_masterdev_release().

Fixes: b0cfe49a2e3b ("i3c: hub: Add support for the I3C interface in the I3C hub")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---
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
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

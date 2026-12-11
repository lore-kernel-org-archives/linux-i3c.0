Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158B4606A334
	for <linux-i3c@archiver.kernel.org>; Fri, 11 Dec 2026 11:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n51xaeAa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cYlzd4QA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fhHgJpIhol+tkDt7ber+LYCVqVxyi4n5ZP51N9uh+UY=; b=n51xaeAaorU1oDK/0li7pu9Qju
	aR23YhPHiJGiVAmWoAELQxi44x4dlL9Y0gtQSSW5KXYwyQWVveEp/kcO1yvmLjgBp6KvFbU1md9F/
	VVPgx88k9fEJvJItboEJ6Bi+EQpIpdaFkgiB0LTY5ymLaV7QraYbz85AlfFUXYmXrzpIXCkZmz4r8
	pE0hjPxRIYtAcF3GMB4z95AqMmad6IvrVqb/Uu7jYR00VrIjH4bFU3Xe0CRA2+ZZFVU6Q14s4MCQg
	yUkCu1GjC0FowOuX5uOnWtQNfEkqMVHJL/L29+nvDlIRqQ8qxvTTkLUJXIjEEZXQpzVmwTHX0q5nk
	UxMYBJtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbz5u-00000000bNQ-3XdX;
	Fri, 11 Dec 2026 11:47:22 +0000
Received: from mgamail.intel.com ([198.175.65.19])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbz5r-00000000bLA-3Mh7
	for linux-i3c@lists.infradead.org;
	Fri, 11 Dec 2026 11:47:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796989640; x=1828525640;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3wrru3sLUmCeMEmUCrC2sf5dGsssCVqvRug5cctUaIE=;
  b=cYlzd4QArKbUOFq1gDXOFdjj1dC5uA8WeakJ0W0Dlfyi1n4rMMxFXuti
   72lNoTrGZ4MyGwy3X2t6ha1I3d166hpduJ+O+AKFzNXjzLqUjIGtiJrk5
   aLp0DTFa/U7eOYEmZJj4mKuEP2c5K+70l4H+EkIFn2MlDfMMi188f9dTI
   YUbuIQ3owHiF/cCk8zKj0DaL9Q9sjA/bLCo8yKmxN6N8EMvolKCmcN9uN
   F/p0ttkZQ1mb1RzhU7JJCNGnPfm/z83o8jLK2/Lpg2TCe8KO1mx6fKowi
   PDhq/jqSYIwHngqlBNyq8KxbDks04cmfBIxUGZF7dktYUdBEgV+nrDR5t
   w==;
X-CSE-ConnectionGUID: k/eIzQSPRxarvsQ7dUPFHA==
X-CSE-MsgGUID: mkSA5+UsRTahaD0sHjUMTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6081000"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6081000"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:47:19 -0800
X-CSE-ConnectionGUID: rpZcWd75R0SC+/i/zA5Gow==
X-CSE-MsgGUID: nNcY+7ldSUOKb4gT8qUEog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17542133"
Received: from jsowinsk-dev.igk.intel.com ([10.91.49.233])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:47:17 -0800
From: Oleksandr Shulzhenko <oleksandr.shulzhenko@linux.intel.com>
To: alexandre.belloni@bootlin.com
Cc: Frank.Li@nxp.com,
	linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org,
	dawid.glazik@linux.intel.com,
	maciej.lawniczak@intel.com,
	iwona.winiarska@intel.com,
	Oleksandr Shulzhenko <oleksandr.shulzhenko@linux.intel.com>,
	Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>
Subject: [PATCH 2/2] i3c: master: Expose GETSTATUS CCC via sysfs
Date: Fri, 11 Dec 2026 12:56:02 +0100
Message-Id: <20261211115602.3334952-3-oleksandr.shulzhenko@linux.intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211115602.3334952-1-oleksandr.shulzhenko@linux.intel.com>
References: <20261211115602.3334952-1-oleksandr.shulzhenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_034719_881546_9DE45831 
X-CRM114-Status: GOOD (  13.43  )
X-Spam-Score: -5.0 (-----)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>

Userspace may need to know whether a target device is still available
on the bus. Add a read-only "status" attribute to I3C target devices,
which sends a GETSTATUS CCC to the device and reports the returned
Device Status. The read fails if a response to the CCC could not be
obtained.

Signed-off-by: Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>
---
 Documentation/ABI/testing/sysfs-bus-i3c | 18 ++++++++++++++++++
 drivers/i3c/master.c                    | 16 ++++++++++++++++
 2 files changed, 34 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-i3c b/Documentation/ABI/testing/sysfs-bus-i3c
index 19f5cf8b1b11..90ef1fe4a6cf 100644
--- a/Documentation/ABI/testing/sysfs-bus-i3c
+++ b/Documentation/ABI/testing/sysfs-bus-i3c
@@ -155,6 +155,24 @@ Description:
 		See the I3C specification for more details about these HDR
 		modes.
 
+What:		/sys/bus/i3c/devices/i3c-<bus-id>/<bus-id>-<device-pid>/status
+KernelVersion:  7.4
+Contact:	linux-i3c@vger.kernel.org
+Description:
+		Read-only attribute that exposes the Device Status of device
+		<bus-id>-<device-pid>. Each read sends a GETSTATUS (Get Device
+		Status) Common Command Code (CCC) to the device and returns the
+		16-bit Device Status it replied with, as a hexadecimal value.
+		The value is not cached, and the read fails if a response to
+		the CCC could not be obtained.
+
+		The Device Status reports the pending interrupt, protocol
+		error, activity mode and vendor reserved fields. See the I3C
+		specification for more details.
+
+		This is useful for checking whether a device is still present
+		and responding on the bus.
+
 What:		/sys/bus/i3c/devices/<bus-id>-<device-pid>
 KernelVersion:  5.0
 Contact:	linux-i3c@vger.kernel.org
diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index ec171c41f7f3..6ddbeadd0384 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -304,6 +304,21 @@ static ssize_t modalias_show(struct device *dev,
 }
 static DEVICE_ATTR_RO(modalias);
 
+static ssize_t status_show(struct device *dev,
+			   struct device_attribute *da,
+			   char *buf)
+{
+	u16 status;
+	int ret;
+
+	ret = i3c_device_getstatus(dev_to_i3cdev(dev), &status);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "0x%04x\n", status);
+}
+static DEVICE_ATTR_RO(status);
+
 static struct attribute *i3c_device_attrs[] = {
 	&dev_attr_bcr.attr,
 	&dev_attr_dcr.attr,
@@ -311,6 +326,7 @@ static struct attribute *i3c_device_attrs[] = {
 	&dev_attr_dynamic_address.attr,
 	&dev_attr_hdrcap.attr,
 	&dev_attr_modalias.attr,
+	&dev_attr_status.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(i3c_device);
-- 
2.34.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

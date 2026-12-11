Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D48E606A31A
	for <linux-i3c@archiver.kernel.org>; Fri, 11 Dec 2026 11:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Thbl0pKw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f3RFj7mR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3rBEusabrL0f+nzTEtWL0UFV8d6nZyz4CR3owdSCB2w=; b=Thbl0pKwc6rNobYWB+rOmBuCll
	N/nOmOX4AGPk0MdVy8JQTW2HWeiMl/l+ff3WgmyRHyIEmtkD2EUZzRrJzNs4v/22UZLh66hoSOBIU
	5ei7PFdGBUKct8x0i+CgVRDcYmIwZ67TUBwHD8VhRE4II7dCkbsao3WoX9MbemBB4hqRK0EGyGrDN
	82h5mM65kD8JljLSxOrrs1hKDOmYqfQjF2VyX7z5sd5iT2SdXnokZNme7I9jV3Bx+iN7wInQ14Eed
	9SKNC9bU4VU1uHPQA30WByvb+4QQrAoFtAjO1EpBlTNj9Tzk1Sf+//W1J0F977Q2fHYWlvCxxpEfR
	JWnCFmAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbz5o-00000000bLn-3K7n;
	Fri, 11 Dec 2026 11:47:16 +0000
Received: from mgamail.intel.com ([198.175.65.19])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbz5m-00000000bLA-0UeD
	for linux-i3c@lists.infradead.org;
	Fri, 11 Dec 2026 11:47:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796989634; x=1828525634;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=jQXt0nV+W7HupXD3EEcAXaYB4DdPsHuKklzk1s1nfmE=;
  b=f3RFj7mRfEb+dCVqwQ4Ae0FNNDDSrUyaaEmPdpBBv7ymTW8KOwmg1eBn
   inSKlb01A3/ClCZoO91jLwUDoNb7uSWM/sCDKrD6sRCvMxYTQd6LnYVMD
   /KkBP83jSodHow89SiEUdi0ruU+Ivn/JKFWHtHzQbX+k9OqVRB9MuK3MI
   D1MVvd4Np2/9MVes89aZWwBdwjJjf56uD/Dl1x+2qZRUTij0I5FSGu5Ld
   qni1z1xIULc+u+OZY/GHng4c77U3NijrZpdgEwXaOOabZo7576tmFlkZ2
   MyK3Zaow1oeZsuXsxSydxm0eIFRmbjn7snwcpbl/rht/pQl8IvfrNXYBk
   g==;
X-CSE-ConnectionGUID: g7DaB7RxSFSl2uCxhZVGgw==
X-CSE-MsgGUID: cDpTGtGZTX2lyMrJMazPxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6080962"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6080962"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:47:12 -0800
X-CSE-ConnectionGUID: 3wFw+DnoTbSjzU1VXKPnzA==
X-CSE-MsgGUID: LqwDTMzwR027qundzHR3Tg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17542105"
Received: from jsowinsk-dev.igk.intel.com ([10.91.49.233])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:47:10 -0800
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
Subject: [PATCH 1/2] i3c: Add i3c_device_getstatus()
Date: Fri, 11 Dec 2026 12:56:01 +0100
Message-Id: <20261211115602.3334952-2-oleksandr.shulzhenko@linux.intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211115602.3334952-1-oleksandr.shulzhenko@linux.intel.com>
References: <20261211115602.3334952-1-oleksandr.shulzhenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_034714_203540_90237338 
X-CRM114-Status: GOOD (  11.24  )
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

From: Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>

i3c_master_getstatus_locked() is private to master.c and requires the
caller to hold the bus lock and keep the controller runtime resumed.

Expose GETSTATUS for external usage, such as a sysfs attribute to check
the device status, with a pair of helpers: i3c_dev_getstatus_locked()
sends the CCC to a device descriptor, and i3c_device_getstatus() wraps
it with the bus lock in normal use mode and a runtime PM reference on
the controller.

Signed-off-by: Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>
---
 drivers/i3c/device.c    | 27 +++++++++++++++++++++++++++
 drivers/i3c/internals.h |  2 ++
 drivers/i3c/master.c    |  7 +++++++
 3 files changed, 36 insertions(+)

diff --git a/drivers/i3c/device.c b/drivers/i3c/device.c
index 93adf4c74004..c11d9fbcd0ad 100644
--- a/drivers/i3c/device.c
+++ b/drivers/i3c/device.c
@@ -87,6 +87,33 @@ int i3c_device_do_setdasa(struct i3c_device *dev)
 }
 EXPORT_SYMBOL_GPL(i3c_device_do_setdasa);
 
+/**
+ * i3c_device_getstatus() - get the status of an I3C device
+ *
+ * @dev: device to get the status of
+ * @status: where to store the Device Status
+ *
+ * Send a GETSTATUS CCC to @dev.
+ *
+ * Return: 0 in case of success, a negative error code otherwise.
+ */
+int i3c_device_getstatus(struct i3c_device *dev, u16 *status)
+{
+	int ret;
+
+	ret = i3c_bus_rpm_get(dev->bus);
+	if (ret)
+		return ret;
+
+	i3c_bus_normaluse_lock(dev->bus);
+	ret = i3c_dev_getstatus_locked(dev->desc, status);
+	i3c_bus_normaluse_unlock(dev->bus);
+
+	i3c_bus_rpm_put(dev->bus);
+
+	return ret;
+}
+
 /**
  * i3c_device_get_info() - get I3C device information
  *
diff --git a/drivers/i3c/internals.h b/drivers/i3c/internals.h
index 24f67fef65bd..26c918abd9c7 100644
--- a/drivers/i3c/internals.h
+++ b/drivers/i3c/internals.h
@@ -21,6 +21,8 @@ void i3c_bus_normaluse_unlock(struct i3c_bus *bus);
 u32 i3c_dev_supported_xfer_modes_locked(struct i3c_dev_desc *dev);
 
 int i3c_dev_setdasa_locked(struct i3c_dev_desc *dev);
+int i3c_dev_getstatus_locked(struct i3c_dev_desc *dev, u16 *status);
+int i3c_device_getstatus(struct i3c_device *dev, u16 *status);
 int i3c_dev_do_xfers_locked(struct i3c_dev_desc *dev,
 			    struct i3c_xfer *xfers,
 			    int nxfers, enum i3c_xfer_mode mode);
diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 2bd1bd25c674..ec171c41f7f3 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -4124,6 +4124,13 @@ int i3c_dev_setdasa_locked(struct i3c_dev_desc *dev)
 						dev->boardinfo->init_dyn_addr);
 }
 
+int i3c_dev_getstatus_locked(struct i3c_dev_desc *dev, u16 *status)
+{
+	struct i3c_master_controller *master = i3c_dev_get_master(dev);
+
+	return i3c_master_getstatus_locked(master, dev->info.dyn_addr, status);
+}
+
 int i3c_dev_do_xfers_locked(struct i3c_dev_desc *dev, struct i3c_xfer *xfers,
 			    int nxfers, enum i3c_xfer_mode mode)
 {
-- 
2.34.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

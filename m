Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B06F606A331
	for <linux-i3c@archiver.kernel.org>; Fri, 18 Dec 2026 06:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nflbQevZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=M4MXzRX9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=s38j++j83OY7Xuzo6BUKo35nlT6/eSmnb205khfzCNk=; b=nflbQevZTOWzUM+0xWbFIsL7lo
	L9P7uwlcZH03eOHT4VHMzEsporIKCNZepJfwiAVwac1+TmOpiW+OFw8wFNKcScuxQr7b1LCNSRCFL
	IsCP9CnUhaAXDjmWVhFrz1k5jBrAuT4t4WG48y9Udp+MMISAy88sjA+KAEY4wj3LxWP59gDHemrGY
	iBEgaSv8AxW9/wvzC62HlX7sfK0y/rSyE6qaILybv45nTz9aYkx2OcMnxz+zVV++J6P+5ilKqK834
	oFNxLGq2g91vRVjPeXcFPhhUyYn8xhvgw0X2QStMrX5U9jf5C61An3Gzn/IFDlJrYI7Po8T3hjgdd
	44hYnUSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRou-00000001Npg-0MaE;
	Fri, 18 Dec 2026 06:52:00 +0000
Received: from inva129.nxp.com ([92.121.32.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRnM-00000001Ncn-2XAK
	for linux-i3c@lists.infradead.org;
	Fri, 18 Dec 2026 06:50:58 +0000
Received: from localhost (localhost [127.0.0.1])
	by inva129.nxp.com (Postfix) with ESMTP id 4033260000B6;
	Fri, 18 Dec 2026 07:50:23 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JqxrHw6BXMaJ; Fri, 18 Dec 2026 07:50:22 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva129.nxp.com (Postfix) with ESMTP id 8505660000B3;
	Fri, 18 Dec 2026 07:50:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 8505660000B3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797576622;
	bh=A+piVTaxv2rauSCgz4Ov3e6nSjVDTiTesKRdvGabF1U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=M4MXzRX9NqhNP+W1io5MFBbJV7mgsAJt9s+A8kRgi+i+RaYlNZTck01PssYh2XgMK
	 NzIQSvmoulzvKt5JbrvolXI8P+Vgfurmi4RwXi7zCdf26zHkHM+k4/Od1D1tyLbc6o
	 ob4nY55JThLUrjB5qSPZ3deRqv0cJWliYLehImzGGWOvpctTgY0pvz0i+hP8LAd2rR
	 csCpuicfGw9apMGL5zsdm9lgT5SzI6atA0zAk+/p1aoGZk+WDTzC15ZaK3eqim5K5s
	 ucfvMRAgwNhKWgIwJJnuFhZPpyd1mvF4+7PoY2KcwUfrPdcz2cu4fRoRTn2k7LFojz
	 /ds1Yt0owqJxQ==
Received: from lsv03900.swis.in-blr01.nxp.com (lsv03900.swis.in-blr01.nxp.com [10.12.177.15])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 56C5118000AC;
	Fri, 18 Dec 2026 14:50:21 +0800 (+08)
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: linux-kernel@vger.kernel.org,
	linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com,
	broonie@kernel.org,
	mfd@lists.linux.dev,
	lee@kernel.org,
	Frank.Li@nxp.com,
	lgirdwood@gmail.com
Cc: vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com,
	Lakshay Piplani <lakshay.piplani@nxp.com>
Subject: [PATCH v24 07/11] i3c: hub: Describe downstream ENTDAA devices to the parent
Date: Fri, 18 Dec 2026 12:20:00 +0530
Message-Id: <20261218065004.3915317-8-lakshay.piplani@nxp.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225036_631313_D1DA1D54 
X-CRM114-Status: GOOD (  18.77  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An ENTDAA device behind a hub is discovered and registered by the physical
parent controller, because i3c_hub_do_daa() forwards discovery there. Its
firmware node, however, is a child of a target-port bus, not of the parent
controller, so the parent never parses it. The parent therefore cannot
match the PID it reads during discovery, cannot apply the requested
"assigned-address" with SETNEWDA when that address is available, and
cannot associate the firmware node with the device it creates.

Describe those devices to the parent with
i3c_master_add_entdaa_boardinfo_locked(), from the same Device Tree scan
that reserves the other downstream addresses, so the parent recognizes the
device it is about to discover.

The description belongs to the parent and is kept for its whole lifetime.
It survives a later node in the scan failing and the hub being unbound, and
a subsequent probe of the same topology finds it by firmware node and
reuses it, which makes a partially failed scan and a rebind safe to retry.

A device the parent discovered before the hub was probed is already
registered without this description. Rediscovering it restores PID matching
and the preferred address, but not the firmware node, since only
i3c_master_register_new_i3c_devs() associates one, when it creates the
device. Probing the hub before the downstream buses are reachable, the
normal case, avoids this.

Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
---
 drivers/i3c/hub.c | 34 ++++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/drivers/i3c/hub.c b/drivers/i3c/hub.c
index d7b88ef8b654..dbed88456624 100644
--- a/drivers/i3c/hub.c
+++ b/drivers/i3c/hub.c
@@ -1350,6 +1350,23 @@ static int i3c_hub_reserve_dt_addr(struct i3c_hub *hub,
  * controller is registered, so a node accepted here can still be rejected
  * later, after earlier ports have been registered.
  *
+ * ENTDAA devices are also described to the parent controller so it can
+ * recognize the PID, associate the firmware node, and apply any requested
+ * "assigned-address" with SETNEWDA once the device has shown up, when that
+ * address is still available and the command succeeds
+ * (see i3c_master_add_entdaa_boardinfo_locked()).
+ * That description belongs to the parent and is kept for its whole lifetime:
+ * it survives a later node in this scan failing and the hub being unbound, and
+ * a subsequent probe of the same topology finds it by firmware node and reuses
+ * it, which makes a partially failed scan and a rebind safe to retry.
+ *
+ * Limitation: a device the parent discovered before the hub was probed is
+ * already registered without this description. Rediscovering it restores PID
+ * matching and the preferred address, but not the firmware node, since only
+ * i3c_master_register_new_i3c_devs() associates one, when it creates the
+ * device. Probing the hub before the downstream buses are reachable, the
+ * normal case, avoids this.
+ *
  * Only the addresses firmware describes are protected.
  *
  * Return: 0 on success, or a negative error code.
@@ -1401,10 +1418,23 @@ int i3c_hub_reserve_parent_addrslots_from_dt(struct i3c_hub_controller *hubc,
 
 		/*
 		 * ENTDAA: the address is a preference, not a commitment, so
-		 * the slot stays free and nothing is reserved here.
+		 * the slot stays free. Hand the parent the description it
+		 * needs to recognize the device it will discover.
 		 */
-		if (dt_dev.mode == I3C_HUB_DT_ENTDAA)
+		if (dt_dev.mode == I3C_HUB_DT_ENTDAA) {
+			struct fwnode_handle *fwnode = of_fwnode_handle(child);
+
+			ret = i3c_master_add_entdaa_boardinfo_locked(parent,
+								     fwnode);
+			if (ret) {
+				dev_err(&parent->dev,
+					"%pOF: cannot describe downstream ENTDAA device (%d)\n",
+					child, ret);
+				break;
+			}
+
 			continue;
+		}
 
 		ret = i3c_hub_reserve_dt_addr(hub, parent, child,
 					      dt_dev.init_dyn_addr);
-- 
2.25.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

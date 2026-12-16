Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FFD606A327
	for <linux-i3c@archiver.kernel.org>; Wed, 16 Dec 2026 09:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tqMe7gKq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=kxs8E6mR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V9usAyUTXCHFEW0o9AHiDgeiuqrs5reMj/Dl8d28EX0=; b=tqMe7gKq9FPrNky8FRH3Pb3grB
	3/MFVM5uOYi/jWoJ3gFOc4U8AxcHFhyoyNH/kdJCkYPir+Ct31PbTVeiZ7WhfR12F4LQ029RxollZ
	yEQ34BQNpFWKuS4bnFrleDtabcV4pPr/LASYtXM8DJtBqfKZznvrEhU2nnGcfLrSzPvsZNP+vuYrV
	SfX/zYjvt/OoUqrEHMPdiyIBG8984/yX0v4fYxT1e6CXgoBjHohSIgeKbjZsQj068NILY7MbZ85Eq
	1CQ5zYb/RY4oze+80db+KWQGUJFjnnXpaqkj+sQxuNloulD4bLbSye4rHa8L0BN+AOxdeDBC0KIbo
	RwzkNCvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlG8-0000000D8Fq-0A9B;
	Wed, 16 Dec 2026 09:25:16 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlG5-0000000D8Ej-2ZOm
	for linux-i3c@lists.infradead.org;
	Wed, 16 Dec 2026 09:25:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797413112; x=1828949112;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=i9cn/IRkTtb7ahTVJsywEn14ixUnoDJoXjvqe5xoS4A=;
  b=kxs8E6mRM0K7kwSeAN/qJO1AWG+Pq5I/1iyxwOOQIRfVsraJGgQdTqpH
   jlZIUm/QvhDVjQ0JQeC9mZyQ7sI/Mk2RLGZnA1n5eZtWKZ8ALgdcEBsPx
   4nQJpMLYaP5ubM3axjukeiA4tfRhEZXoiMIDE9CZLP4arXDhhO/jNfkTA
   VOJYt99FRXbXMak9tBnFKsEX6BaWCIALmgqCu8a2RJ0WXnQoM/NiYVVhp
   4to2KqrLfdVJjeuYLU7BgRXjVMRPZzfvEtJfqC07QtDyioeuzVRLy6uSg
   5O9TpVFu2Wz8YrwJ8DnnykqoyOmWz1UIFXYZT+5BmfLHNo6M6KjxaXiTf
   w==;
X-CSE-ConnectionGUID: XGfjerNETeWbThDlTj0qYA==
X-CSE-MsgGUID: GVXauMRZQraFARFrVlK3oA==
X-IronPort-AV: E=Sophos;i="6.29,106,1794898800"; 
   d="scan'208";a="67982780"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:25:11 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 16 Dec 2026 02:25:12 -0700
Received: from che-ll-i67131.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 16 Dec 2026 02:25:08 -0700
From: Manikandan Muralidharan <manikandan.m@microchip.com>
To: <alexandre.belloni@bootlin.com>, <Frank.Li@nxp.com>,
	<adrian.hunter@intel.com>, <Jm_Liao@asmedia.com.tw>,
	<Patrick_Yen@asmedia.com.tw>, <linux-kernel@vger.kernel.org>,
	<linux-i3c@lists.infradead.org>
CC: <Guruvendra.Punugupati@amd.com>, <krishnamoorthi.m@amd.com>,
	<Shyam-sundar.S-k@amd.com>, Manikandan Muralidharan
	<manikandan.m@microchip.com>
Subject: [PATCH v2 1/4] i3c: mipi-i3c-hci: move shared SCL timing register offsets to hci.h
Date: Wed, 16 Dec 2026 14:54:52 +0530
Message-ID: <20261216092455.954446-2-manikandan.m@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216092455.954446-1-manikandan.m@microchip.com>
References: <20261216092455.954446-1-manikandan.m@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012513_696674_05485415 
X-CRM114-Status: GOOD (  11.17  )
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HCI_SCL_I3C_OD_TIMING and HCI_SCL_I3C_PP_TIMING are vendor-specific
registers that will be programmed by both the AMD and Microchip quirk
code. Move them from hci_quirks.c to hci.h to avoid duplicate
definitions.

No functional change.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
---
 drivers/i3c/master/mipi-i3c-hci/hci.h        | 4 ++++
 drivers/i3c/master/mipi-i3c-hci/hci_quirks.c | 3 ---
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/i3c/master/mipi-i3c-hci/hci.h b/drivers/i3c/master/mipi-i3c-hci/hci.h
index 4288a1b5b491..6a5b1f9875e1 100644
--- a/drivers/i3c/master/mipi-i3c-hci/hci.h
+++ b/drivers/i3c/master/mipi-i3c-hci/hci.h
@@ -179,6 +179,10 @@ struct i3c_hci_dev_data {
 #define HCI_QUIRK_DMA_ABORT_REQUIRES_PIO_RESET	BIT(8)  /* Do PIO queue SW resets after DMA abort */
 #define HCI_QUIRK_DMA_REQUIRES_HC_ABORT		BIT(9)  /* Use HC_CONTROL ABORT to abort DMA */
 
+/* Vendor-specific SCL timing registers shared by the quirk files */
+#define HCI_SCL_I3C_OD_TIMING		0x214
+#define HCI_SCL_I3C_PP_TIMING		0x218
+
 /* global functions */
 void mipi_i3c_hci_resume(struct i3c_hci *hci);
 void mipi_i3c_hci_abort(struct i3c_hci *hci);
diff --git a/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c b/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c
index 3b9c6e76c536..646de0d9f5c5 100644
--- a/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c
+++ b/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c
@@ -11,9 +11,6 @@
 #include <linux/i3c/master.h>
 #include "hci.h"
 
-/* Timing registers */
-#define HCI_SCL_I3C_OD_TIMING          0x214
-#define HCI_SCL_I3C_PP_TIMING          0x218
 #define HCI_SDA_HOLD_SWITCH_DLY_TIMING 0x230
 
 /* Timing values to configure 9MHz frequency */
-- 
2.43.0


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDDA606A31F
	for <linux-i3c@archiver.kernel.org>; Wed, 16 Dec 2026 09:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B6/FDRkx;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=OZOzBNlx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:CC
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PNrRiwtYz3JihoqRsm6iMgEsw3IyM9BCs5JsOi3U3Ro=; b=B6/FDRkxWKy+EUWlKVrH2P+HGH
	xOcRvskiTlwxAt4pq3e6bYTBZULeTk1vswS96fW/UhLWO2IbG4mM+E7yEyiY/0DmMCMwhOSE7oM9d
	xA7mal/FV+VgThUIYp0jkzN0+cs9U1DbTVO5oD/KMYvrZqao0dvBiJoOZt3Ul9y9Pb4sHH0lLCnaY
	KWmNgtCqUtjpeTMIiM5dsZ3UFrd94apG1u/0FQ0Cg1ZnWQWI2JKr1RX38to0Aypp7QlfjQA6je6qy
	NnYBqdzyRyHUFHqU1rZLt3KDwuiP4ffZq0TlC8YRWiJGc6poopvRe4yzfAR7nht4oQVdXl7M8oYHr
	sAfjfK8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlG5-0000000D8F4-3HeI;
	Wed, 16 Dec 2026 09:25:13 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlG2-0000000D8Dk-1qqL
	for linux-i3c@lists.infradead.org;
	Wed, 16 Dec 2026 09:25:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797413119; x=1828949119;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=XluYDilhFsHMem8OPEV6dmKocSVY4gxY0reiWaSJAdg=;
  b=OZOzBNlxF121ol4YLJ+KMjHCuX04EGTlluMCD5xmy/TBZsWDzyQi8AQr
   70vwP+zUiVNIbqMgfOgfORtYJNKKI5QccFHf94FnKpUUwWt1eSQcm9q7x
   1rDu8jUfQxFTizLVXLqeME7S+x9+vKHNrS7459x1ket4YkDChqM92iOKq
   0ICE1dECY5OxjuEaLYQT6IwFcG09wZZk5C3lPqbZvuFKc4FU4WWG4cKZg
   /eJNA+Jyt42rwBkIDHX/plG5eHJMz1vi3aZYGDBMOOPqs8tpnu2LODIKm
   W6GFtWIH3AIJZsLFBq3KFe3XdnZVXUe2mrznmETc21mbC7EqGpNT0biRm
   g==;
X-CSE-ConnectionGUID: vMJ0LExETbylH1f5UIFzBw==
X-CSE-MsgGUID: 9lTcGM2ISlWT3Q4eDk11mg==
X-IronPort-AV: E=Sophos;i="6.29,106,1794898800"; 
   d="scan'208";a="66974558"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 16 Dec 2026 02:25:17 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 16 Dec 2026 02:25:07 -0700
Received: from che-ll-i67131.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 16 Dec 2026 02:25:04 -0700
From: Manikandan Muralidharan <manikandan.m@microchip.com>
To: <alexandre.belloni@bootlin.com>, <Frank.Li@nxp.com>,
	<adrian.hunter@intel.com>, <Jm_Liao@asmedia.com.tw>,
	<Patrick_Yen@asmedia.com.tw>, <linux-kernel@vger.kernel.org>,
	<linux-i3c@lists.infradead.org>
CC: <Guruvendra.Punugupati@amd.com>, <krishnamoorthi.m@amd.com>,
	<Shyam-sundar.S-k@amd.com>, Manikandan Muralidharan
	<manikandan.m@microchip.com>
Subject: [PATCH v2 0/4] i3c: mipi-i3c-hci: derive SAMA7D65 SCL timings from gclk
Date: Wed, 16 Dec 2026 14:54:51 +0530
Message-ID: <20261216092455.954446-1-manikandan.m@microchip.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012510_736010_C1F7291B 
X-CRM114-Status: GOOD (  13.70  )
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Microchip SAMA7D65 I3C controller support merged in v7.2 relies on
two AMD quirks: HCI_QUIRK_OD_PP_TIMING, which programs fixed OD/PP
timing values tuned for the AMD core clock, and HCI_QUIRK_RESP_BUF_THLD,
which clears the response buffer threshold once after the PIO init.

This series replaces both:

- Patch 1 moves the OD/PP timing register offsets to hci.h so that both
  vendor quirk files can use them.

- Patch 2 converts the match data from a bare quirk mask to a structure
  holding the quirks and the response buffer threshold, with no
  functional change.

- Patch 3 adds hci_quirks_mchp.c, which derives the push-pull,
  open-drain, SDR1..SDR4 extended low count and bus free timings from
  the gclk rate and the configured I3C/I2C SCL rates. The gclk is the
  second clock of the existing binding, so the device tree ABI is
  unchanged.

- Patch 4 sets the response buffer threshold to 0 in the match data of
  the AMD AMDI5017 and Microchip SAMA7D65 controllers, programs it from
  __hci_pio_init() and removes HCI_QUIRK_RESP_BUF_THLD. This keeps the
  register and its cached copy in the PIO code in sync, and drops an
  absolute register offset that assumes the PIO section starts at 0xC0.

This series targets a pure I3C bus. Support for legacy I2C devices on
the bus (I2C Fast-mode/Fast-mode Plus timing, I2C_DEV_PRESENT, mixed
slow bus timing) will follow as a separate series.

Tested on the SAMA7D65 Curiosity board with an LSM6DSV IMU on the I3C
bus. Patches 2 and 4 also change the AMDI5017 match data and have not
been tested on AMD hardware.

Changes in v2:
- Patch 1: add Reviewed-by from Frank Li.
- New patch 2: convert the match data to a structure.
- Patch 3 (v1 patch 2): list the EXT_LCNT fields in descending bit
  order, use min() and clamp() instead of min_t() and clamp_t().
- Patch 3: program the timings before hci->io->init() so a failure in
  bus_init() leaves nothing to clean up.
- Patch 3: derive the bus free time from the bus mode, using the I2C
  minimum on a mixed bus.
- Patch 4 (replaces v1 patch 3): set the response buffer threshold from
  the match data for both AMD and Microchip instead of adding a new
  Microchip quirk, and remove HCI_QUIRK_RESP_BUF_THLD.
- Rebased on i3c/next.
- Link to v1: https://lore.kernel.org/linux-i3c/20261204083449.933526-1-manikandan.m@microchip.com/

Manikandan Muralidharan (4):
  i3c: mipi-i3c-hci: move shared SCL timing register offsets to hci.h
  i3c: mipi-i3c-hci: convert match data to a structure
  i3c: mipi-i3c-hci: add Microchip quirk to derive SCL timings from gclk
  i3c: mipi-i3c-hci: set the response buffer threshold from match data

 drivers/i3c/master/mipi-i3c-hci/Makefile      |   2 +-
 drivers/i3c/master/mipi-i3c-hci/core.c        |  78 ++++++---
 drivers/i3c/master/mipi-i3c-hci/hci.h         |  17 +-
 drivers/i3c/master/mipi-i3c-hci/hci_quirks.c  |  14 --
 .../i3c/master/mipi-i3c-hci/hci_quirks_mchp.c | 153 ++++++++++++++++++
 drivers/i3c/master/mipi-i3c-hci/pio.c         |   2 +-
 6 files changed, 227 insertions(+), 39 deletions(-)
 create mode 100644 drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c


base-commit: 7e0cef0dcbe0c561f09e8bbb950617ac36fb7dcb
-- 
2.43.0


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

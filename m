Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD9F606A322
	for <linux-i3c@archiver.kernel.org>; Fri,  4 Dec 2026 08:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FFEa9OrP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=TUTdL3xY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:CC
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wbm+h8C8SED+dRgBvwV171OepVmgJN0FjPDA8beewhA=; b=FFEa9OrPBbj1PbasWpp983Acaq
	QXVCmauN+1XzoAK65EorSVonpYVWKsUuLA16vI9n1ow27heP5Yn6tVISjIH++AXNXvlIV5G9dkPKR
	ee1lHsZvzBvmUI7d2UeUUQW5eHN2n0ryhaWtAcbEngIQm6n2sLNd5XrvEbdH0RDXYWyGACsLX+Az5
	Sj+OuxfXY0hgmKwbB50MJyGZWQf8KgBIboqeIOTCbFlQU4teIUXk3NhF9MEA0WE7Bj4gpWCTKOIpG
	IzFX8I4kz2CfQzUqv51NwKEZjGMPtzvGmyDjTeYZiJfa2qHsw2ydE3I7CHsFlCokxD+Hm+29ku87g
	lpQs9qGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOl2-0000000H9Uf-0g8V;
	Fri, 04 Dec 2026 08:35:08 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOky-0000000H9Td-28Eg
	for linux-i3c@lists.infradead.org;
	Fri, 04 Dec 2026 08:35:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796373304; x=1827909304;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=o2F/QS1pKPcsZ5Vw9CAZ93uhO2iU7Xl8PhdL05DR8HY=;
  b=TUTdL3xYVO/Wl8PhlndDDx9BZAYBoP8Xw4MW5NP3E2CdUETfsvShBjb9
   yIwjTbvGCtqKBWKbV1hbxHB7KnzFnzc6sVC54zXNhMbZT0ThfCkwtdXyF
   uxDz3MnA2EAPxEIgxGh2ap3QtBEgn48pWr7zhDjYXS1J45MCLI4St7SPT
   8b5cx16RO+stVsWMpfgdQM5DawCIJMwn8BT9ZkXxEp9uwhNGF08jBKBUJ
   c9LTt/vO11kggaic2jlKJZGMGGN5Y6Ara+Q397z+6I34k83dwUYX79RGk
   sw3aE1Zfh6Cqc+fgbgSj/YluKRI+0YRtkwamFHuaIWTNll6pHlagUiHnp
   g==;
X-CSE-ConnectionGUID: N2b4oZA1QPWfz+R8wmZU6g==
X-CSE-MsgGUID: uL/YE770Qqih/3j+k44T/Q==
X-IronPort-AV: E=Sophos;i="6.29,78,1794898800"; 
   d="scan'208";a="66461653"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:35:03 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 4 Dec 2026 01:35:02 -0700
Received: from che-ll-i67131.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 4 Dec 2026 01:34:59 -0700
From: Manikandan Muralidharan <manikandan.m@microchip.com>
To: <alexandre.belloni@bootlin.com>, <Frank.Li@nxp.com>,
	<adrian.hunter@intel.com>, <Jm_Liao@asmedia.com.tw>,
	<Patrick_Yen@asmedia.com.tw>, <linux-kernel@vger.kernel.org>,
	<linux-i3c@lists.infradead.org>
CC: <manikandan.m@microchip.com>
Subject: [PATCH 0/3] i3c: mipi-i3c-hci: derive SAMA7D65 SCL timings from gclk
Date: Fri, 4 Dec 2026 14:04:46 +0530
Message-ID: <20261204083449.933526-1-manikandan.m@microchip.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_003504_836952_7F20CD0D 
X-CRM114-Status: GOOD (  11.01  )
X-Spam-Score: -4.6 (----)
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Microchip SAMA7D65 I3C controller support merged in v7.2 [1] relies
on two AMD quirks: HCI_QUIRK_OD_PP_TIMING, which programs fixed OD/PP
timing values tuned for the AMD core clock, and HCI_QUIRK_RESP_BUF_THLD,
which clears the response buffer threshold once after the PIO init.

This series replaces both with Microchip specific handling:

- Patch 1 moves the OD/PP timing register offsets to hci.h so that both
  vendor quirk files can use them. No functional change.

- Patch 2 adds hci_quirks_mchp.c, which derives the push-pull,
  open-drain, SDR1..SDR4 extended low count and bus free timings from
  the gclk rate and the configured I3C/I2C SCL rates. The gclk is the
  second clock of the existing binding, taken from the clocks already
  acquired in probe, so the device tree ABI is unchanged. The timings
  are programmed in bus_init() and restored whenever the controller is
  reset.

- Patch 3 selects the response buffer threshold in __hci_pio_init(), so
  that it stays in sync with the cached QUEUE_THLD_CTRL value and is not
  reverted by IBI threshold updates or a controller reset and restore.

Tested on the SAMA7D65 Curiosity board with an LSM6DSV IMU on the I3C
bus (SETDASA, private transfers through the IIO driver). With the
125 MHz gclk, the controller runs push-pull at 12.5 MHz and open-drain
at 1 MHz, and the bus keeps working after standby and suspend-to-RAM.

[1] https://lore.kernel.org/all/20260525092405.1514213-1-manikandan.m@microchip.com/

Manikandan Muralidharan (3):
  i3c: mipi-i3c-hci: move shared SCL timing register offsets to hci.h
  i3c: mipi-i3c-hci: add Microchip quirk to derive SCL timings from gclk
  i3c: mipi-i3c-hci: add Microchip quirk to set response buffer
    threshold

 drivers/i3c/master/mipi-i3c-hci/Makefile      |   2 +-
 drivers/i3c/master/mipi-i3c-hci/core.c        |  23 +++-
 drivers/i3c/master/mipi-i3c-hci/hci.h         |   9 ++
 drivers/i3c/master/mipi-i3c-hci/hci_quirks.c  |   3 -
 .../i3c/master/mipi-i3c-hci/hci_quirks_mchp.c | 124 ++++++++++++++++++
 drivers/i3c/master/mipi-i3c-hci/pio.c         |   8 +-
 6 files changed, 159 insertions(+), 10 deletions(-)
 create mode 100644 drivers/i3c/master/mipi-i3c-hci/hci_quirks_mchp.c


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.43.0


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

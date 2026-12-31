Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C784606A684
	for <linux-i3c@archiver.kernel.org>; Thu, 31 Dec 2026 18:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y+x1De6G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=A7gi6pSa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=154fZ99lNt1ovYbkjy/tlPqDn8JbkfUxZQZHWiz78Po=; b=y+x1De6GBrRJDkCIiaY+/LQ+Gd
	9ftIZK4u+qIMHppHmV8i98vM+cORSdu1XzOIGhQKIBzINjRcSnK4qd6aMq0pZnjiZj63GQy+pBIkv
	AdoFJoVKT867c8i7yrASmHWbEq+yIQKmBwNhmVEnNe1nRbOiHL8JAx0u55E4DpcENLjCol3UOrNbZ
	ISP+GROBkjp3g2UfLb3kA7h/WoWITAqsyfLEcrlAekPpcZC/+NSH5pcfJy2PTpZKOYTOGyvrZuIcz
	KSqdHF58El42Mw6FutnRVGkFG7s7nPH1eN8IVsNnJomQ397AAjwHD6cirnbtTwi6Yf6dLINXBJGiU
	upzzn0GQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKxM-00000000PnH-3GXM;
	Thu, 31 Dec 2026 18:32:56 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjKxJ-00000000Pmt-1jRI
	for linux-i3c@lists.infradead.org;
	Thu, 31 Dec 2026 18:32:55 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 73D601A021F;
	Thu, 31 Dec 2026 18:32:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3AC5F608A6;
	Thu, 31 Dec 2026 18:32:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4606F11550051;
	Thu, 31 Dec 2026 19:32:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798741964; h=from:subject:date:message-id:to:cc:mime-version:content-type;
	bh=9sOKNALeA3jOmq598usMqqzCFT/oImRd5QWPrAQ68+I=;
	b=A7gi6pSaOliP4pa1X1abHOgVoXhI0bqhVJMU2gb40kW1sw8R4Cr44wrtleECXxCSq1qbKG
	C1V7zbmFXycob6h2cQQZMXAWKfFZzMvdhZA4bqItJ+dh2VJzmM9jCAWVk2+3fo0rHoUU5k
	zewfIUT/LsuTJpDZRd1Iu6ZxPC60KdvVe+IUd7+3e+8CFB6lkRahT2StLq5BzWLLuKZn5K
	Ic9xCLEqC4SSycOpPgZuigu3Bcw8SLnQEsfHg8oOlaTBxoeWz2cE6ieI9/04nhM4KEZAdE
	A20vMKr2QyGsLqjaZzedvBD1VW6jJ1D0ePGMxGBQZbHwBCZntp47IF1QlrBWhQ==
Date: Thu, 31 Dec 2026 19:32:42 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] I3C changes for 7.5
Message-ID: <202612311832425cafce36@mail.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_103253_593794_61626C75 
X-CRM114-Status: GOOD (  10.73  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Linus,

Here is the i3c subsystem pull request for 7.5. On top of that usual
fixes, we get support for two controllers in existing drivers.


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/i3c/linux.git tags/i3c/for-7.5

for you to fetch changes up to 8704e453a7451fd290345f9f3e0f53cfbf638718:

  i3c: Make bus rate constants unsigned long (2026-12-26 17:28:15 +0100)

----------------------------------------------------------------
I3C for 7.5

Subsystem:
 - Add helpers to get the maximum transfer size for a device so controllers
   can report their transfer limits.

Drivers:
 - dw: limit the DAT depth to DW_I3C_MAX_DEVS, fixes
 - renesas: RZ/G3L support, fixes
 - mipi-i3c-hci-pci: skip Intel bus instance whose SCL is not muxed
 - svc: Amlogic A9 support

----------------------------------------------------------------
Adrian Hunter (1):
      i3c: mipi-i3c-hci-pci: Skip Intel bus instance whose SCL is not muxed

Alexandre Belloni (2):
      i3c: master: Release fwnode reference of I2C boardinfo at unregistration
      i3c: master: Give I3C devices their own fwnode reference

Billy Tsai (1):
      i3c: master: mark OF bus child nodes OF_POPULATED to avoid legacy I2C rescan

Defa Li (2):
      i3c: master: Set I2C client for dynamically attached devices
      i3c: master: Disable slave events before RSTDAA

Diogo Ivo (4):
      i3c: renesas: Fix MDYAD(x) field length
      i3c: renesas: Fix zero I2C SCL rate on pure I3C buses
      i3c: renesas: Drop comma after OF match table sentinel
      dt-bindings: i3c: renesas,i3c: Add RZ/G3L support

Geert Uytterhoeven (1):
      i3c: Make bus rate constants unsigned long

Joshua Crofts (2):
      i3c: dw: remove redundant pm_runtime_dont_use_autosuspend() calls
      i3c: master: svc: remove redundant pm_runtime_dont_use_autosuspend() calls

Junyi Zhao (2):
      dt-bindings: i3c: silvaco,i3c-master: Add Amlogic A9 support
      i3c: master: svc: Add amlogic a9 support

Karl Mehltretter (1):
      i3c: master: Fix i2c_dev_get_master_data() reference in kernel-doc

Maoyi Xie (3):
      i3c: dw: check the response TID against the command count
      i3c: dw: check the response data length against the receive buffer
      i3c: dw: limit the DAT depth to DW_I3C_MAX_DEVS

Rui Wang (1):
      i3c: dw: Prevent premature transfer completion on IBI

Shubham Patil (3):
      i3c: Add helpers to get the maximum transfer size for a device
      i3c: dw: Track the transmit and receive buffer depths separately
      net: mctp i3c: clamp transfer lengths to the controller limits

Wolfram Sang (1):
      MAINTAINERS: add renesas-soc list for the Renesas I3C driver

Zhang Yuwei (1):
      i3c: master: Skip IDR cleanup if bus ID allocation fails

 .../devicetree/bindings/i3c/renesas,i3c.yaml       |  31 ++-
 .../bindings/i3c/silvaco,i3c-master.yaml           |  26 +-
 MAINTAINERS                                        |   1 +
 drivers/i3c/device.c                               |  49 ++++
 drivers/i3c/master.c                               | 118 ++++++--
 drivers/i3c/master/Kconfig                         |   1 +
 drivers/i3c/master/dw-i3c-master.c                 |  60 ++--
 drivers/i3c/master/dw-i3c-master.h                 |   3 +-
 drivers/i3c/master/mipi-i3c-hci/mipi-i3c-hci-pci.c |  32 ++-
 drivers/i3c/master/renesas-i3c.c                   |  17 +-
 drivers/i3c/master/svc-i3c-master.c                | 309 +++++++++++++++++++--
 drivers/net/mctp/mctp-i3c.c                        |   8 +-
 include/linux/i3c/device.h                         |   3 +
 include/linux/i3c/master.h                         |  23 +-
 14 files changed, 593 insertions(+), 88 deletions(-)

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

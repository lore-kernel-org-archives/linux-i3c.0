Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3175606A327
	for <linux-i3c@archiver.kernel.org>; Fri, 11 Dec 2026 11:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=af/qtccr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LChO+6Bx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qquH6A6J5c6J+feND/Fif0k1RmcRlfICLbcf5jOP2vk=; b=af/qtccrxVza4uFNh3+dHV0yCs
	bRmg9780l2AiQ1nT8TZJFhE1pXdV/0r0/uCINbChFuR83Mc5Mv9Ks3LfRew9QTvw6kgYjcMQE2H5M
	Mif/MOzOngTA6f1uAHofyn3+2Ogga4NYoXFz+iWkK0eOg9ppaIaa35qMvsQQ+QvprK63nlx41PSpD
	cRXH1Wg42Nn3T/GCgvA/XuBdOkxKmWU0x3sTuHLscPTe9le2VzFGeMW8TevRxb7y5BNteVZz2YhST
	zy6VaCdyhLDmOTE20xIxr6AXmz4ali/N4a+ehu6Ikp7PjGhlXcGnuRneu4TUgSmWIqLMzo7hSrAdp
	xirH6h+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbz5d-00000000bJy-31NI;
	Fri, 11 Dec 2026 11:47:05 +0000
Received: from mgamail.intel.com ([198.175.65.19])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbz5a-00000000bJa-2Mnz
	for linux-i3c@lists.infradead.org;
	Fri, 11 Dec 2026 11:47:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796989622; x=1828525622;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ffisaq3QOAZElY+G0/JM9Vr2hGyCkQULN1CvzY6/Wc0=;
  b=LChO+6Bx+0owDbPwcwwnKo80Y8PsBRvct7QRSZCn+I/G1LwzPVK/vOZg
   V1eF0Je7USYEHPjSVa0hlmf/E+MRUhuoacQgH9OorluphgyLEALr2Sl31
   zmWIaU98seUtAmaC18Sb1Zd99LB4vC5yZ8hrZM7Q9eeBR2bnSN3WaXEWN
   M3McWeIaR4hpdKpwH0muRKl+RH7nZsFpqhXs9kyH0aPCxdH/975UZojMO
   LPEoP6FpiWA16P8/fI6byJrCREq437OqhcvnU2P8SJrf7f+MauNnO5Y80
   9CyU2jBOewc3oRE+nVK31Al6VPFxc/IMhFrQ/9XzD/LzvGKzISTiws1ZO
   w==;
X-CSE-ConnectionGUID: Evsn7XNET4+sSNMF8VBG0g==
X-CSE-MsgGUID: xnVf25DPRXSfEPDUZEHd8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6080924"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6080924"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:47:01 -0800
X-CSE-ConnectionGUID: XCZC9UHyRg29nUGEF1mUCA==
X-CSE-MsgGUID: +QfVKTqsRpamQSSURRPoMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17542063"
Received: from jsowinsk-dev.igk.intel.com ([10.91.49.233])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:46:58 -0800
From: Oleksandr Shulzhenko <oleksandr.shulzhenko@linux.intel.com>
To: alexandre.belloni@bootlin.com
Cc: Frank.Li@nxp.com,
	linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org,
	dawid.glazik@linux.intel.com,
	maciej.lawniczak@intel.com,
	iwona.winiarska@intel.com,
	Oleksandr Shulzhenko <oleksandr.shulzhenko@linux.intel.com>
Subject: [PATCH 0/2] i3c: Expose GETSTATUS through sysfs
Date: Fri, 11 Dec 2026 12:56:00 +0100
Message-Id: <20261211115602.3334952-1-oleksandr.shulzhenko@linux.intel.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_034702_687462_91B8E8AE 
X-CRM114-Status: UNSURE (   6.14  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series exposes the I3C GETSTATUS CCC through a read-only sysfs
attribute, allowing userspace to check whether a target responds.

Together with the existing do_daa attribute, this helps userspace
manage discovery of I3C devices that do not support Hot-Join.

The first patch adds GETSTATUS helpers; the second adds the sysfs
attribute.

Tested on the Intel JNCRP BMC platform with an Intel host CPU and an
ASPEED AST2600 BMC. Reading the attribute returned a status value
when the target was available.

Oleksandr Shulzhenko (2):
  i3c: Add i3c_device_getstatus()
  i3c: master: Expose GETSTATUS CCC via sysfs

 Documentation/ABI/testing/sysfs-bus-i3c | 18 +++++++++++++++++
 drivers/i3c/device.c                    | 27 +++++++++++++++++++++++++
 drivers/i3c/internals.h                 |  2 ++
 drivers/i3c/master.c                    | 23 +++++++++++++++++++++
 4 files changed, 70 insertions(+)

-- 
2.34.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

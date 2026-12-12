Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FD5606A6A1
	for <linux-i3c@archiver.kernel.org>; Sat, 12 Dec 2026 09:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QfCIL1Eu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAZ4g00Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pvMc0WxoEIMH6TaxmlNpgcQo75qXKfRPG7DPwDYMfAA=; b=QfCIL1EuhbiesUKJlIzlfCBN5h
	IWgDW3d03Fz0y29meqDA+VIrvCSwA0+xjAG4foVWk5Xeox9e/LQqr+y0RwN/cKj30IZCfkh9r/MbI
	Tc1gK2rhUafebCKUSXZQVRvEAXmXOoQeZlqO6zF6jKo3mRI7c2qWzEFVnkuSE1INlWwfM7PmFy9Bb
	saqVzISIDjh0LdQzQb87xUd6cnBhrtdnY9OdxyQrhIxzF2TZSoVhFBgj41nVyHqGmy3h2oia6ZM4C
	72+LrFfGmAQmlPZ658B28W9OXJQTIPQBCoT3Vs01GlJIq6peFQedpNqAFG3XFlooP4uWODil6mhw3
	hCn1WWBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJSK-00000002m4e-1Uos;
	Sat, 12 Dec 2026 09:31:52 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJSI-00000002m3l-2H7p
	for linux-i3c@lists.infradead.org;
	Sat, 12 Dec 2026 09:31:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AAE6D61D00;
	Sat, 12 Dec 2026 09:31:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067909;
	b=vYNwOOC2KtkjGrauBAXuc+ts4ZoV5J/jLFJlAShMcZ4xfjlZq760kT5IDdf2cP6+WHFV
	 HStoIOJ47uJiDFvc6Zb11zCe3ezkeYXvysvUVlZDurZLBooSM633cfWfhcPySmoww5Gnr
	 /utFJpcAvOK4NVYaW1ObINT6onV5MFlIL2plCtzO+nLrWDBR4SzQ1UZj6mbubKunn7owX
	 gY8tEIcvfaSm4ePFwD3pwJj0jzrPRze/vqzKtT4X7Y3Yl9wg4qc79xyY7V0tlhhF55p9g
	 bHaddQ+Oud9A+rI7l8pXA8syfeJo48MbY6zBM477Rts+96WHv657UDkNRXl6XswKYFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067909;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WfhFNHIeWw6t8tZt/B4697JcapzR85L2hxsNS749fEk=;
	b=gThwdj7dZYolFE11olNdGT+YK1GBWNpt2gKH/r61xE30zooCqk9mCOs1vhhOXe76Zkll
	 nNmVu3a2f0JiT9NsaHGb5+BJyumOW2FVGJFR0N6L2wWkiUWbb/GeDYAOB++3KUZ910JEb
	 RXmHGOfGPMi2/3TyKIpYPDhH1vbopzymDLf5M55yU2SELaIeHKMKYoYO1zPabteALZPev
	 PHZ2mobq719ny4+sOjSOhrbRMMv0trIhr03SiP+kRxj2T75e6/xzaucly6NISsh0eBFnY
	 j76T6kCtKf2CMX7rwauoh9vgd0rBCDf5J4P5/wB/GEhWAvXn45/ceoDMSu9u2YJmF7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C9511F01564;
	Sat, 12 Dec 2026 09:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067909;
	bh=WfhFNHIeWw6t8tZt/B4697JcapzR85L2hxsNS749fEk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=QAZ4g00QAXqHI7IbR9M508Q5AOxEhdtH2KtQU4m7eqX2OYl9BbVleu2vr7QcvKKX4
	 IuJ7c6B86znBOnfwr8pCtBEd5nN5jr1CCyRIjnsAVlld6loXetPH/GVgWtCjeeYpP7
	 0o3LoKPETLZ5RapCDYYIojMsr7G40/yMky/MAyZ2QcfN5DtZTnPbr4g5h65ch2/VaB
	 DGNVeTq1/7Uc6AaBn4Ud+zJvkYCAdSpcCzYQWKia2birUBzYdrACBBXj9tFRA2a9ln
	 AtYhkDTRSmlA87tVmP5PYbBQgQ+IDw6a3lSzyC/GIxQuTEjekrLUSl20X3NCvyNzbn
	 +mA9kKH9RSvXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 995E652D78;
	Sat, 12 Dec 2026 09:31:47 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Subject: [PATCH 0/4] i3c: fix IBI slot/workqueue locking, Runtime PM
 balance, and unregister races
Date: Sat, 12 Dec 2026 10:31:44 +0100
Message-Id: <20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQ5AMBCF4avIrDXRIYqriAXtlLFAWkTSuLti+
 SX/ewE8OSYPTRLA0cme1yVCpgnoqV9GEmyiATMsJUoUnGuhV0fC2KIyqFRdDBXEfHNk+fqu2u6
 3P4aZ9P7u4b4fM48gC2wAAAA=
X-Change-ID: 20261212-i3c-core-df48d27794b8
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Frank Li <Frank.Li@nxp.com>
Cc: Boris Brezillon <bbrezillon@kernel.org>, 
 Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, linux-i3c@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 Felix Marti <felixmarti@microsoft.com>, stable+noautosel@kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067906; l=3344;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=erdd6wmCUMYrKZvFI0IIFAYotoiH80DKD2f6dq80tU8=;
 b=Ci1CRnv2MP7aaPWsK/2rIx9xdlkbOR/lr46/ZnNkt1d3haOv9rESwSE8VjDF0FCkdt1S2FgCo
 b27ERg8MAIsBzwXRD0o8ihvJ2HImYuzdDdlgRgPSxJBNISjgIEnPKGu
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Reply-To: felixmarti@microsoft.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series targets i3c/next (carrying Fixes tags paired with
stable+noautosel given the core IBI slot refactoring in patch 1) and
fixes IBI slot lifetime, Runtime PM accounting, lockdep / deadlock
inversions across IBI workqueue draining and DAA reattachment, and
controller unregistration races in the I3C core:

1. Pre-allocate core IBI work items on struct i3c_device_ibi_info so
   i3c_master_queue_ibi() copies the bounded IBI payload under
   rcu_read_lock() + ibi->queue_lock and recycles the controller slot
   synchronously before returning, defer kfree(ibi) via kfree_rcu(), and
   set dev->ibi->enabled = true under queue_lock prior to ->enable_ibi()
   so legitimate early IBIs are not dropped.
2. Balance !i3c_bus_rpm_ibi_allowed() Runtime PM references across
   forced IBI teardown, failed duplicate-PID DAA IBI restore, and
   repeated enable/disable calls.
3. Drain and destroy per-device IBI workqueues outside bus->lock and
   desc->ibi_lock across disable_ibi(), free_ibi(), and failed
   enable_ibi() rollback, and transfer olddev->ibi (preserving its
   ordered workqueue) directly to newdev across duplicate-PID DAA
   reattachment (deferring cleanup to reap_ibi_work outside bus->lock if
   controller re-request fails).
4. Hold dev->ibi_mutex across tearing down any leaked IBI and clearing
   dev->desc under i3c_bus_maintenance_lock() during controller
   unregistration, and guard dev->desc == NULL in i3c_device_get_info()
   and i3c_device_get_supported_xfer_mode().

Note on cross-tree interaction (MCTP maintainers Cc'd):
A companion series for netdev ("net: mctp: i3c: fix locking deadlocks
and device/bus teardown races") resolves the driver-side mi->lock vs IBI
drain deadlock in drivers/net/mctp/mctp-i3c.c.

Tooling disclosure (Documentation/process/generated-content.rst):
GitHub Copilot (Claude Opus 5.5) was prompted to audit I3C core IBI/DAA
locking and controller unbind paths, draft fixes and a loadable mock
i3c_master_controller stress harness, and perform iterative cold code
reviews; all changes were reviewed and validated by the author.

Validation:
- Compile-tested (GCC W=1 per-commit bisect and Clang W=1) across
  drivers/i3c/ on i3c/next.
- Pre-fix i3c_generic_ibi_free_pool() WARN_ON and lockdep
  (wq_completion) -> &i3cbus->lock -> &dev->ibi_lock splat reproduced (1
  run), and post-fix verified across 5 rounds on an integration kernel
  under 2-SMP qemu-system-arm (-M ast2600-evb, CONFIG_PROVE_LOCKING=y;
  no physical I3C hardware attached).

Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
Felix Marti (4):
      i3c: master: decouple IBI work items from controller slot pools
      i3c: fix Runtime PM refcount imbalances across IBI lifecycle
      i3c: drain IBI workqueues outside bus.lock and ibi_lock
      i3c: serialize dev->desc clear and free leaked IBIs on unregister

 drivers/i3c/device.c       | 149 ++++++++++++++++--
 drivers/i3c/internals.h    |   5 +-
 drivers/i3c/master.c       | 372 +++++++++++++++++++++++++++++----------------
 include/linux/i3c/master.h |  51 +++++--
 4 files changed, 414 insertions(+), 163 deletions(-)
---
base-commit: 7e0cef0dcbe0c561f09e8bbb950617ac36fb7dcb
change-id: 20261212-i3c-core-df48d27794b8

Best regards,
--  
Felix Marti <felixmarti@microsoft.com>



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

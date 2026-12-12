Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FA6606A68E
	for <linux-i3c@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=33RdlHG1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+Rij8tu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jica7Mhhi5yK/Fyyea05g9X+PfCJ6zq6pB+VWoyGh/w=; b=33RdlHG1J3GBucEFB/CNQKqjOQ
	TY4sOrz0f8FaLpY6cufEPF2sRQEY99ZB45XMMSsr+mashuNoz66r3ieR1b6SmSH3RtbfzZV9lVNYh
	U0xrfvqrhOe07lfM5naLCChe6yvX/vs79L+iDwG6WLZBxUjJ0MAVAaSMGx1YANsF+OTSA9NMS/x/6
	HBht33zAmRLpkhhjEtpVOGONfq3lHAXCYRtRoORBxL8YK5pMDdYITYhFgmJvYQ/MJ+/vKACpzSUCc
	sg9tN4wm2/FsGbMltm9CHp7AQWQeOP3Bgjz+5HbzTkMV6qRqt2W6N6aaTfxz2chab1Br4snaSVZ90
	WJc6EWMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJT9-00000002mTe-3IyI;
	Sat, 12 Dec 2026 09:32:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJT6-00000002mRP-2CGK
	for linux-i3c@lists.infradead.org;
	Sat, 12 Dec 2026 09:32:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F4198414EC;
	Sat, 12 Dec 2026 09:32:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067959;
	b=zmS31ASJDY+lqG+BS0D5xMFRNzWgbqY/b3rsRtVtkA1D3sULQ91fZRSeTp8VkXBAJdy9
	 7sFbbxM5VnlcxoRQbj51UnAR6bhTHu4y1LVBcn7CCmtUNQNHRGzeEkuOr7NyFurz7faSN
	 6HwVvhDdDQA0VkwZloIXF9KLGgyVuzz1ZEKCbKlS7m02RmOta9lwgAIx6deMLC/w1QQ4N
	 Yi74qr2FON3KYAzM4W1WwSHlBFiZ13F4hYj1drO8wYPZPLc+KPC3XbcWZ17YRHkbsRUzj
	 zQJT6dSxqD2C/2adWaRPVjSZlqlk8S18kbLsq/HyxSfe136zueXAGbXPJ8+Q+1Gyj9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067959;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0Y6NvSECAbrSfeQSQZJLQgVAXX51oObhwdBFqqyqKqc=;
	b=RhoE37Cx60l7ZjvVe1socdfT4yG0ZwZAnn7jJN4xR4vi8xJnd4ybbzkf1CmeR0K3xrvN
	 kLLC7+73l9jsNnHrolTAxnGeBy2cVZO4iTlOXhwyU+nDM9joeWlHilarEpl12OfDiv+O9
	 rwaNOUTl+ymbF1P62LgweJq571gf/fBG9y0QnbvLIAsYCKxLD/jKvM7uHVmQIYAAfL4U3
	 qdNZUkpAUrImyS4NpcjFifCJm6yhND3b2+qaM5Y4TbQF9JPaDs3GeyKHzXGtX13EtXYu7
	 lUtafY+BoTW8lURbLE5jD/Efg1RRy5ZIqh84h4EXKUu7gMSMl2BZPQuzC2s3z8m3A6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BD4531F0156A;
	Sat, 12 Dec 2026 09:32:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067959;
	bh=0Y6NvSECAbrSfeQSQZJLQgVAXX51oObhwdBFqqyqKqc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y+Rij8tuU9XmBax+C7AafJ2GC59+NPobF80EXJBNinTYpnsQXBcG7B0T8eB9MhiIK
	 NsHt2ay7qEvuGevA63qzsFO/dMTZu2JUXSyx9jiavb/jt/zAQvQPD0tMcgALR6JSZC
	 bZHt7Tu5FG3k5ZEdoWvP1CNcxWNEd6K/XZEdElWEea/3w0lgICTInEismql5/bglEG
	 EQoAXts9N2U3aWgf6coVaUET9BfH5koDiCoIn7vzp9FuzDFXZzeKIlD0rL8oq5Ufk8
	 NgySbaWInsplKeLcAXgQZ5xBl+aOBp6eMtxERy4nyvNkJjId/8COOgHbhqjSkqGXoU
	 aaHR2prhm/yaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 46D6E52D9E;
	Sat, 12 Dec 2026 09:32:38 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:32:37 +0100
Subject: [PATCH net 3/4] net: mctp: i3c: serialize mctp_i3c_remove()
 against bus removal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261212-net-mctp-i3c-v1-3-f91e4d7962de@microsoft.com>
References: <20261212-net-mctp-i3c-v1-0-f91e4d7962de@microsoft.com>
In-Reply-To: <20261212-net-mctp-i3c-v1-0-f91e4d7962de@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Frank Li <Frank.Li@nxp.com>, Leo Yang <leo.yang.sy0@gmail.com>, 
 linux-i3c@lists.infradead.org, Felix Marti <felixmarti@microsoft.com>, 
 Simon Horman <horms@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067956; l=2404;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=2hVRBMZwVxJCHn1Y83EykDrGQG3INpWuVZSMbXAPar4=;
 b=ciYsOWc085TBQ1K4gDSfJkWod/VYkyj/WB9Nz1JF8YGQPamBuqb68wb7kz6v0JPyD1sgJH9o+
 Z+l7u//WAAIBzomQSheSmCdTtGh4P6M83hnrnB3KWejBFvOu6Ol+hJd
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

From: Felix Marti <felixmarti@microsoft.com>

mctp_i3c_remove() reads i3cdev_get_drvdata(i3c) before acquiring
busdevs_lock. A concurrent I3C_NOTIFY_BUS_REMOVE running under
busdevs_lock can call mctp_i3c_remove_device() and kfree(mi) after
mctp_i3c_remove() observed a non-NULL pointer, causing a use-after-free
when mctp_i3c_remove() subsequently dereferences mi->mbus and mi.

Acquire busdevs_lock before reading i3cdev_get_drvdata(i3c) so a
concurrent bus removal either completes first (clearing drvdata to NULL)
or waits until device removal finishes.

Discovered by an AI code review agent and drafted with assistance from
GitHub Copilot (Claude Opus 5.5); this narrow race window was not
triggered directly, and the patch was compile-tested (W=1) and tested
against net/mctp KUnit tests (CONFIG_MCTP_TEST=y) on net/main and
regression-tested on an integration kernel across repeated mock I3C
bus/device registration and unregistration cycles under 2-SMP
qemu-system-arm (-M ast2600-evb, CONFIG_PROVE_LOCKING=y; no physical I3C
hardware attached).

Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/net/mctp/mctp-i3c.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
index 5334b79320af..fe4100e4cf09 100644
--- a/drivers/net/mctp/mctp-i3c.c
+++ b/drivers/net/mctp/mctp-i3c.c
@@ -337,20 +337,20 @@ __must_hold(&mbus->devs_lock)
 
 static void mctp_i3c_remove(struct i3c_device *i3c)
 {
-	struct mctp_i3c_device *mi = i3cdev_get_drvdata(i3c);
-	struct mctp_i3c_bus *mbus;
+	struct mctp_i3c_device *mi;
 
-	/* We my have received a Bus Remove notify prior to device remove,
-	 * so mi will already be removed.
+	/* Read drvdata under busdevs_lock so a concurrent I3C_NOTIFY_BUS_REMOVE
+	 * cannot free mi between the NULL check and mctp_i3c_remove_device().
 	 */
-	if (!mi)
-		return;
-
-	mbus = mi->mbus;
 	mutex_lock(&busdevs_lock);
-	mutex_lock(&mbus->devs_lock);
-	mctp_i3c_remove_device(mbus, mi);
-	mutex_unlock(&mbus->devs_lock);
+	mi = i3cdev_get_drvdata(i3c);
+	if (mi) {
+		struct mctp_i3c_bus *mbus = mi->mbus;
+
+		mutex_lock(&mbus->devs_lock);
+		mctp_i3c_remove_device(mbus, mi);
+		mutex_unlock(&mbus->devs_lock);
+	}
 	mutex_unlock(&busdevs_lock);
 }
 

-- 
Git-157)



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

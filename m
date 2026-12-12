Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B60E606A334
	for <linux-i3c@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WEqj9nGn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VhDQ0/+u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d3qZRbxOizMTrnzHFc+WicEq4VZRGqKrsTa4oqS7OuM=; b=WEqj9nGnVNV6gMqwl87x9gHCUL
	JUgG3azKopoEFh96Y70D7dN7ks3ImXqReO2Z9w1mmkz2R4H8TQIPZ2KM/a5GYCMMkv4XprMQgWnus
	NvEOWHDqvgf8XLiaBoJoblINSXL0NYnm3w3t0reIa0cvdilco30FTAQ9qceYXc+gGG8TpXSdjYRKF
	FeXbwV3sjo4OGNoGOlbwt3mVgN91Aau9FRKzc9Vopbxnvk7nO+ZOp3And4TRDKnKOsjdseq8/w3UA
	5khCpzW3JFsZoPPqaMJy0rdZL0Dh6WWxi5Uvew36l49MFfqHR6H1z41RoJI8DBWrPhdh6oNZstY7O
	IHRftK8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJTA-00000002mU8-0ZQg;
	Sat, 12 Dec 2026 09:32:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJT6-00000002mRZ-3Qag
	for linux-i3c@lists.infradead.org;
	Sat, 12 Dec 2026 09:32:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4520B61D1A;
	Sat, 12 Dec 2026 09:32:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067960;
	b=HOXqUIRQ8IvQCGByI15mX4R1Cxc0WzjYmDLOU4FGsDC1rb/b1nEIEmMuq9I/I7wF+Znn
	 QKSFjFYUbG9MngVk49f7OGmwch5JW7lzaScwrkm123FNHKqRCLfL2Aa16wAxaA061Q/IJ
	 fXGdPklNDN1AWhVtJOYBvRvL0/d8wC/D40YRvs/YxxYo9oR2PAFlSzBEmbk/OyDzmPnwH
	 vKsWXuQffaWMfilMFGP4kQsHhWAQtafA6d2eU7A1W8mwz+6wkwcZbeYVpMCxctteAH8YY
	 kCH4ORdi/HPgeWAp3WyPpj4rVqBWZg/XDHFqME+TTGOgc4Hn27cNAA0B7rFSrVo741w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067960;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gRj2aPhhvH2zOCg2H+vHyUPK1ImkkrR77skgWdMMY2I=;
	b=2qiDQP52ErIqLXfrkoJDecJkhexrTA5BB9DLd5MLXI0SbDDvlm9SVAOgrCmayfFPxkwa
	 i3aV4iW8Da7EoauMPAROJkXAIoOzYETK+c/6SAMqXPKp6yOPDfwwK4MZOlDm2IgG0quWf
	 07eTo5pvjeHE2xxsXRIcsG3gbvHFn+QNdX4TN8uTjaQrUA44yUktY9hwcgBtW/u7+Zqlm
	 YklhtsRtoktuPcG/k0QBANoX/8aa8sFHKV/owIajQtkJsyRFoAUhn1cVvIStSqk3UAs0H
	 Tj8RD5tbFQrBfSy7PJcu13CFW4ELnwbvneRwYcN0CD4/uY7UWwzbKP/lI6AOKvisdiA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87F5B1F01569;
	Sat, 12 Dec 2026 09:32:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067959;
	bh=gRj2aPhhvH2zOCg2H+vHyUPK1ImkkrR77skgWdMMY2I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VhDQ0/+uINYmwfcZw86Fwy/ANEbyyitACyv4XAsNrdWbLJjSe50MDeU9f24CRkk9c
	 /NJXjaFXEuT2qxcFQQlg0Wwu5Y39WDWXvwqsQeW6XJNrPtNhkhSPkymCHHZf/cYIHc
	 1fNTKmA9EteFGZo40HcvI5ocEbrtI7Z1/O7TukH5XhIYCFHcCrbTGOCqiDndc8IRns
	 /zILjN+YxMjYiOFH8iDDJ7jJG61HFhhcVUYBezazJmq5Bb6OkLjYbYKQt4M61lWtoJ
	 Fh5/i3DEqo9c+xvQIiwASZpXL7kmEeNSdFunGH435SOmqjXX6VWotSXx9C0YOFrbz3
	 w304kgdhnP98A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1108F52D93;
	Sat, 12 Dec 2026 09:32:38 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:32:36 +0100
Subject: [PATCH net 2/4] net: mctp: i3c: release mi->lock before draining
 IBIs on removal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261212-net-mctp-i3c-v1-2-f91e4d7962de@microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067956; l=2965;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=D8pY+SKMRsxSdyeMV5dmDPPuSmmZm+T9sIQOEnB5T4E=;
 b=J/DT7YCR+hOuVYLzQ0Sku/I43UKhPF6q1qsIC33KppDa+UyELpqHLKwCfu52S5DLxAJyZB8UT
 IpYVdhKzj0rCIxggS3k0oKc+LaSesz6JNELYKAjevXEMsnmOfu1XYNt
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

Commit 2d2d4f60ed26 ("mctp i3c: fix MCTP I3C driver multi-thread issue")
added mutex_lock(&mi->lock) in mctp_i3c_read(), which runs on the
per-device IBI workqueue. During device or bus removal,
mctp_i3c_remove_device() acquires mi->lock first and holds it across
i3c_device_disable_ibi() and i3c_device_free_ibi(), which flush and
destroy that same IBI workqueue. If an IBI arrives before IBIs are
disabled, mctp_i3c_read() blocks on mi->lock while
mctp_i3c_remove_device() waits for mctp_i3c_read() to finish, causing an
AB-BA deadlock.

Because the caller of mctp_i3c_remove_device() holds mbus->devs_lock,
unlink mi->list first so mctp_i3c_lookup() can no longer find mi,
acquire and release mi->lock to wait for any already-running
mctp_i3c_xmit() transfer to complete, and then call
i3c_device_disable_ibi() and i3c_device_free_ibi() without holding
mi->lock while preserving mi->lock serialization in mctp_i3c_read().

Discovered by an AI code review agent and drafted with assistance from
GitHub Copilot (Claude Opus 5.5) during OpenBMC AST2600 MCTP-over-I3C
teardown debugging; this driver-side AB-BA window was not isolated
standalone prior to the companion I3C core workqueue-drain fix, and the
patch was compile-tested (W=1) and tested against net/mctp KUnit tests
(CONFIG_MCTP_TEST=y) on net/main and regression-tested on an integration
kernel under 2-SMP qemu-system-arm (-M ast2600-evb,
CONFIG_PROVE_LOCKING=y; no physical I3C hardware attached) using a
loadable mock i3c_master_controller module queuing IBIs concurrently
with i3c_master_unregister().

Fixes: 2d2d4f60ed26 ("mctp i3c: fix MCTP I3C driver multi-thread issue")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/net/mctp/mctp-i3c.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
index a82baa4315b6..5334b79320af 100644
--- a/drivers/net/mctp/mctp-i3c.c
+++ b/drivers/net/mctp/mctp-i3c.c
@@ -316,8 +316,15 @@ static void mctp_i3c_remove_device(struct mctp_i3c_bus *mbus,
 				   struct mctp_i3c_device *mi)
 __must_hold(&mbus->devs_lock)
 {
-	/* Ensure the tx thread isn't using the device */
+	/* Unlink under mbus->devs_lock first so mctp_i3c_lookup() cannot
+	 * acquire a new reference, then wait for any in-flight tx_thread
+	 * user and release mi->lock before draining IBIs (mctp_i3c_read()
+	 * acquires mi->lock on the ordered IBI workqueue).
+	 */
+	list_del(&mi->list);
+
 	mutex_lock(&mi->lock);
+	mutex_unlock(&mi->lock);
 
 	/* Counterpart of mctp_i3c_setup */
 	i3c_device_disable_ibi(mi->i3c);
@@ -325,10 +332,6 @@ __must_hold(&mbus->devs_lock)
 
 	/* Counterpart of mctp_i3c_add_device */
 	i3cdev_set_drvdata(mi->i3c, NULL);
-	list_del(&mi->list);
-
-	/* Safe to unlock after removing from the list */
-	mutex_unlock(&mi->lock);
 	kfree(mi);
 }
 

-- 
Git-157)



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

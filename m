Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C0B606A695
	for <linux-i3c@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JmlSYoVK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/pDK4ZG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6ckSh65mz+52CKG17Lisocd82o0r5nRXAV1S6lLvoAI=; b=JmlSYoVKLyAHPrdx8HgbDXNkvB
	BujXE6ea/5eEABahXtwXJhgKCQuCqd2/pzD2fXHktgg+dSW9UU9Xl+o0Pf3i0B/GIB39liFGV5Lpd
	6/wriwrzu2CSNZ1BRyRQT0q5F922E2AknorMlui5gqkZQwQHlym17HoFZiRgP1N5/GkXczAyBI/gA
	pj9yoRkNqKJy+SxTnA+8cCBc2w0HssnXnbK+s3XxDhBxzHmN7UpfNpfSqtpuXmbtgkIDIP2rRqK+v
	vOmg2aiRT1kdFPSBclS3fxp+OIUd6nb8aO60y7hjkjG3aS+92vknZcEidYIv297eoM1J85cbsqJZp
	xlHRvNCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJT9-00000002mTE-2NEg;
	Sat, 12 Dec 2026 09:32:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJT6-00000002mRY-2CJK
	for linux-i3c@lists.infradead.org;
	Sat, 12 Dec 2026 09:32:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2F58440112;
	Sat, 12 Dec 2026 09:32:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067960;
	b=fbEx6U+ogWRkF4PvvDdvGYTRFRSI/p/x/GhNlcOpoWDUoX8jXJ9hQ/42BsxeG2iNOqb+
	 RUjM9oX/+awmrzLhibvCTq/LfeZWEh4TC9AgaWoql4gGVrT13mJzX+v5ZBXmeWa5Wehzx
	 Vx5CrNhB6mE2GY1u+nd+xeJtPOuFd6cjdljilcem9iQh4eaaMC3DvGi1K1ToAZdRoPXD8
	 3n/ydpKjpTtrf3oLtABYy+IVlkzoaVc3KIP915aKBwZDiUjUhFkbmkTDhw6lcorRSNer2
	 F0XBp8xdJMh7HW+TqDgQigsudi2AZQHFVZfr9i0ve6pT/nwdd7+WyTep7nQ0lwm52iw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067960;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IczqhT/ngYzulqw+NtG7pfX1MzAhuXzIEp/QuDf63gc=;
	b=iP/TleTbVYh4AJu1NU1H89ZmIAJsBBkQ4EYbDsYxdjKQLCw0JHbAny61064R1ZFt+guL
	 3K+hNIX98DdpYvflVZ5eixduAs6HZ63g1gnNGVSthY477g6LWjlauGgcYN3x1Xtxtvui3
	 GVxVf82cozui+vIZXiQLBsHS1eCskltLC746tCru4xbmZ9PasN0tYAYZsl4klm3Svetgq
	 ZAazeaNHKQcx2ez+Z7y34/qwNPQB4OZL3rLfJ9HWMhDIY81FbZYhRqt+CpWzL303YJ6XW
	 ysoRN9TPSokryPBeSxefG0v1w9+N2XpFpUKfSVhqZzyf1iXojl52nuF9PeFYoG9LgmQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0A84B1F01564;
	Sat, 12 Dec 2026 09:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067960;
	bh=IczqhT/ngYzulqw+NtG7pfX1MzAhuXzIEp/QuDf63gc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n/pDK4ZGK6B8+29a7KUyNwIJuokxkXWRzpKKW1EFkEfW1YzZsk1o4pNoQUT1VDosQ
	 PULbucgrlcPwMk7ki8J3BKGnTnbaye1Fp6HjHn4eADT3pb4DbmWpJBUSe9CItUF9eF
	 eez46Y81aHsTY6zH67V4oRm85TdL1LNCAZE7a21QePUnjRTFhJY6DWQ336KuzBLStG
	 e4I1XV6bTK4Zqpd9cFMYVYMZrbSfD8KxWpHC9CmNSEcWC9X3IQ2D5CQE/gToYvYbyK
	 cxnARNOSJBKu91ZDHVYxuRDAHzkTFPSZVrSJFHkYzOEADqfHX2Dk8HEwitGRHKBGKs
	 I152olE2drC2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 81A7D52DA2;
	Sat, 12 Dec 2026 09:32:38 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:32:38 +0100
Subject: [PATCH net 4/4] net: mctp: i3c: clean up bus resources when netdev
 register fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261212-net-mctp-i3c-v1-4-f91e4d7962de@microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067957; l=2548;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=QAdSgFO/9YY7ZkmVevDLTp8wfrUHaPuaUwmemHm3EzM=;
 b=mF7SRBQf5fi4eNLS8ZMv8isXcx5c/rjo6lx2LrJtMWlKOvS35f2cPE3BI/4DMUzGS9MIwQziM
 gGXHagl3wB9D22O5QW5/l8lERCNeYve9mTpUoODWlL04GQ3gDAhjfYI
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

In mctp_i3c_bus_add(), if mctp_register_netdev() fails before
register_netdevice() reaches ndo_uninit (for example in mctp_add_dev()
or when register_netdevice() fails an early name collision check with
-EEXIST), jumping directly to err_free_netdev frees ndev while
mbus->tx_thread is still running and mbus->list remains linked on the
global busdevs list.

Make mctp_i3c_bus_free() idempotent (mbus->tx_thread is already cleared
after kthread_stop(), clear mbus->tx_skb, and use list_del_init() on
mbus->list) so err_free_uninit can safely clean up whether or not
ndo_uninit already ran.

Discovered by an AI code review agent and drafted with assistance from
GitHub Copilot (Claude Opus 5.5). Compile-tested (W=1) and tested
against net/mctp KUnit tests (CONFIG_MCTP_TEST=y) on net/main, and
reproduced on an unpatched baseline and verified on an integration
kernel under 2-SMP qemu-system-arm (-M ast2600-evb,
CONFIG_PROVE_LOCKING=y; no physical I3C hardware attached) using a
loadable mock i3c_master_controller module that pre-registers a dummy
netdev named mctpi3c0 before i3c_master_register() and then calls
i3c_master_unregister() (panicking in mctp_i3c_notifier_call() ->
free_netdev() on the unpatched baseline).

Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/net/mctp/mctp-i3c.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
index fe4100e4cf09..1beb018fa069 100644
--- a/drivers/net/mctp/mctp-i3c.c
+++ b/drivers/net/mctp/mctp-i3c.c
@@ -505,7 +505,8 @@ __must_hold(&busdevs_lock)
 	mutex_unlock(&mbus->devs_lock);
 
 	kfree_skb(mbus->tx_skb);
-	list_del(&mbus->list);
+	mbus->tx_skb = NULL;
+	list_del_init(&mbus->list);
 }
 
 static void mctp_i3c_ndo_uninit(struct net_device *ndev)
@@ -638,17 +639,15 @@ __must_hold(&busdevs_lock)
 	rc = mctp_register_netdev(ndev, NULL, MCTP_PHYS_BINDING_I3C);
 	if (rc < 0) {
 		dev_warn(&ndev->dev, "netdev register failed: %d\n", rc);
-		goto err_free_netdev;
+		goto err_free_uninit;
 	}
 	return mbus;
 
 err_free_uninit:
-	/* uninit will not get called if a netdev has not been registered,
-	 * so we perform the same mbus cleanup manually.
+	/* uninit may not have run if registration failed early;
+	 * mctp_i3c_bus_free() is idempotent.
 	 */
 	mctp_i3c_bus_free(mbus);
-
-err_free_netdev:
 	free_netdev(ndev);
 
 err:

-- 
Git-157)



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

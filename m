Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F36606A687
	for <linux-i3c@archiver.kernel.org>; Sun, 13 Dec 2026 12:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MueZUCM1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yrm5HCK7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WI3RdwAj4mMC/R0pIuPfrjkno90FLjWedXU7OgyuNcs=; b=MueZUCM1v+dVK17pN1iaGxYOie
	f59qR15aKnqVA+dwYH8LefnXtPL7MZAyhvv65XHvugqBBZNxzedk4T4m0CEeWmr+Wkce6UsDKoneN
	/mcjnVTTSjdUZqgnipwiBxk7w3zE0eN+dqUQG9G2fcLO9nMUZQdA5MPr/3JCuU9CCEIhc8OVJA2VB
	XO/fbfsHy5AkeM6QTJJ0+bFTUTxobew7LUg6m65jnHv+FNlRk09tMRsjQarjxN9W5dcIyeT5A1c7M
	KvKj2Pt9vi3vriR+pKvjrKvTC862OKMB10b+TBVjusk2OJZUFfv/uiRvp3l3Ur/RVMpnQee2Ptks5
	OCOqfNcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcia1-00000004nye-2tJe;
	Sun, 13 Dec 2026 12:21:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcia1-00000004nyS-0Hxc
	for linux-i3c@lists.infradead.org;
	Sun, 13 Dec 2026 12:21:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BCDA244783;
	Sun, 13 Dec 2026 12:21:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797164488;
	b=LpYNjkFQ6FwFU/PAB2gzdmsMJYKYqNOzWjBYKvW0fLBNrI3Ih7fa7SFybj8yKwhnzmp1
	 5wNUgD/fT8ONtl3zVm3oo0ZPhp//1jhxX1zsQfHX+xKdQ6ZCZOpkaF+LKOHX0j0WmnpCE
	 79P/ZeakHKQtJGVmWHKgaxbJq/aBLdNNb8YtaPaSlwNXQGvzgn+ZKB3KTTHEcsfOxs/1e
	 LjQXaaBj2B9yq2HKA5fqpxcaVXh3P6KifAUdESWAFwBSHY4RRh5AuLF1l5OTt3Z09oYUc
	 viaMhBmcAALUH4+F6+zkpAEIwHvNBVjDPqpleJ4KrJ4dm0LxYdsjCla/0yv8eiUPFBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797164488;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5dMW/0+zVEsXHFpmlWZ1B95eDVjK/Nd5SumYYlY3Zhw=;
	b=Mcvm1Gr37RKdBabPc1KsFExeFIvNv17g+m2BY8euFwHuQ19FrqAJD/+yDu2nV9dGj2PI
	 qSK3AQ9FPNpLh8nBggFJUrwUHqS9oqazSfkIlbDr7GbjYE37jPw0HYchjBZcLEcQbAJJO
	 WKxBtISgYOp6Sy2J7BN1ZbPwWJfKr62rDpqAEUFPONf/HViNS2u+rp/PmMlMUy3XygM+f
	 mqtaS2K9zQgE3WLGFTumTXV6G5KTn43RfIo28dEqeRkoSdJ2JXHkJEcXDykb1dOzh6Id9
	 a9PacRE3ax41v+4RRScoM3u2PiMgF7bxa9Jh27wYRaUn33uRhdQ4iBP2E7/nfDJTTcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 14BCA1F01562;
	Sun, 13 Dec 2026 12:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164488;
	bh=5dMW/0+zVEsXHFpmlWZ1B95eDVjK/Nd5SumYYlY3Zhw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Yrm5HCK7zYkUUrPuI2Dx70BkYWHIaY2kddB9CEN79eJfDbavFtsGfghvlQDal94rK
	 VDuHhxL1ygK7t3FuWBX5ErHRgBZtebQk8MwYIfoLASTgtgRB7FX4M+k6FcPRjJdzgy
	 lPiN1/+E8XD4QaPimYdDBmqqprNzKaWHKPbKReCLNkMgxQ2bSAgK8lzFmxDVzKZG9+
	 /30nofBhBCIuQml31/7+LdDqxLxBPLReoaRjoc1sO++4naP8yywTrI7dm2b3C55SRH
	 CaUgFISsAnmjSv9EsMyPD14a/GKCZGHMhlLX7pvCL0HUKb9JvtmBZrcUff732SzQvv
	 ZYK29l7OoRPkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9CFA053497;
	Sun, 13 Dec 2026 12:21:27 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sun, 13 Dec 2026 13:21:25 +0100
Subject: [PATCH net-next v2 1/3] net: mctp: i3c: read drvdata under
 busdevs_lock in mctp_i3c_remove()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-net-mctp-i3c-v2-1-f9e8ad8b04b0@microsoft.com>
References: <20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com>
In-Reply-To: <20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, 
 Sam Agazaryan <samagazaryan@google.com>, Frank Li <Frank.Li@nxp.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 linux-i3c@lists.infradead.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Felix Marti <felixmarti@microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797164486; l=2123;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=6q7ANlPfYHjHrZRl9cqUmJ9IKtnBOT/sSRZlmIcg03M=;
 b=R7mEyewdWfhtCGYzYfnNvdQk7vjTaYLRUKmwZ/UMO123kE1iiWZK80JkeacoIMf160ZfMKRG/
 +EqSJUiFCt+AXsXG4FmHjnfgiY+2RM3SPc2VkjH/Ua1WWECQS4bMgCr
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

mctp_i3c_remove() reads the drvdata before taking busdevs_lock. An
I3C_NOTIFY_BUS_REMOVE for the same bus also removes the device, under
busdevs_lock: mctp_i3c_remove_device() clears the drvdata and frees mi.
If that runs between the read and mutex_lock(), mctp_i3c_remove() uses
the freed mi.

The I3C core sends the bus remove notify before it unregisters the
devices, from the same thread, so the two only overlap when the driver
is unbound from the device at the same time. One example is unloading
mctp-i3c: i3c_driver_unregister() runs mctp_i3c_remove() while the bus
notifier is still registered, so the controller can be removed
concurrently.

Read the drvdata after taking busdevs_lock. The notify path clears it
under the same lock, so it is either still valid or already NULL.

Found during an AI-assisted code audit (GitHub Copilot), which also
drafted the fix. I checked the ordering by inspection and compile-tested
the change with W=1. I have not reproduced the concurrent unbind and
have not tested on hardware.

Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/net/mctp/mctp-i3c.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
index 978238434c0d..f21ef8d82c30 100644
--- a/drivers/net/mctp/mctp-i3c.c
+++ b/drivers/net/mctp/mctp-i3c.c
@@ -332,16 +332,15 @@ __must_hold(&busdevs_lock)
 
 static void mctp_i3c_remove(struct i3c_device *i3c)
 {
-	struct mctp_i3c_device *mi = i3cdev_get_drvdata(i3c);
+	struct mctp_i3c_device *mi;
 
-	/* We my have received a Bus Remove notify prior to device remove,
-	 * so mi will already be removed.
+	/* A Bus Remove notify may have already removed and freed mi. Read
+	 * drvdata under busdevs_lock so that cannot happen after the check.
 	 */
-	if (!mi)
-		return;
-
 	mutex_lock(&busdevs_lock);
-	mctp_i3c_remove_device(mi);
+	mi = i3cdev_get_drvdata(i3c);
+	if (mi)
+		mctp_i3c_remove_device(mi);
 	mutex_unlock(&busdevs_lock);
 }
 

-- 
Git-157)



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

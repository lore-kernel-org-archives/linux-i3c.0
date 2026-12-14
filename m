Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FA8606A6A5
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 21:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z8idFFqJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S795uNXU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F465MmHV0aMOsVzEEceRzghgd3lwSJAqzuJltIogGpg=; b=Z8idFFqJPuhF5ulBDbXsiXtmH5
	MFgT3narsivY1uJgdcfr/PWvTtHZf6qzQMFaLvfHTPvN/SyBzYY9FvTYeQeYd2F63NgG+2szwAJod
	uSngq7rtDxoYoUIO+QnF/PrKPmgHA6xT5OFwUVuUZEO/R9pWj6d+MUgvzJpZSo0bNpwwbwApP1O+f
	LdlJ5UM1D7apKGHZnvRvLUBf+UFbsuyuaadHbSiYrpaH/ps/O+3bZPfjvbIt47qEU6WFsU8xRs5Ou
	rFea5yW9hP1Hk+COz8jLA560bzKXHeNS6UV93NrJYseD23YwOca8ZFPLVKg9IInwLUvMbgMA4/D7n
	rrklHLSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdE20-000000090tm-1CsR;
	Mon, 14 Dec 2026 21:56:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdE1y-000000090sq-3ZAW
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 21:56:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E77C761D4F;
	Mon, 14 Dec 2026 21:56:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797285385;
	b=PQlkjxy2nai5rIBl6JdlCqIsscic4cTLU1klPE1mzONCNVU8iCZ9XKg0FvvlRJNeHo17
	 zUCbVK686Ba1vaDV4ASut2tIng3LqWH/7PhZ2ZjacbmrEH6DbIcUXI6/6EsVkjqBKm5VA
	 7bsvhxc7UyOMAU79p2gq1CcCIVo9dNpj0clPlCxht+tIPm1T1msYROhkatoS5vqKr8s5z
	 DXQlp0nkVooS3TRcaFP6Kz4agHQi8GaZGkOkqjpVDfuwhFS+G383Mnjv++AlWWCx68oko
	 K1St0v63gzCBlKprmPC2Q5HBuN7IlZScg8uTC+8pqGaNW1/t2UVX5Y7my9DeQdlNwbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797285385;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PiwsbO6x65gStvkq+ENNaXsGmVwC+scGofGhL574q5E=;
	b=to1sOf+rHA9OziXUcbOGj5ACWMjA9xMfyB5OxW932xpFkW6fQfjQ8GNxrq+Toh1nZm3Z
	 fHpgI0hAd/oKec1SU44iGpQGEkR99IrKOLzUg2KYmUvBJ+0ZfVIlhnBNN8jM5xSveOdeJ
	 PHL11+m29KdvY9VVhY7iVJW6u48t/dDJYkhq1WeSleY7R4QhwQ7JUh9O7EE9gVI5o3fis
	 QUapS4FNqa+hxbpeKNjCESa03nP00W1gE0dFM4PTT4rKKWnePHFVvLilzKWlJGl3KJPAv
	 HMiHr0GSwyJzqahV3s9ii5dk1/ob6SZtHhDddiGhl2Cu8nEB8vHhCd1uDpxlU2Xo3AA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B9A51F01565;
	Mon, 14 Dec 2026 21:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285385;
	bh=PiwsbO6x65gStvkq+ENNaXsGmVwC+scGofGhL574q5E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S795uNXUZ3vNlfCss5R6DhRIdqTom4b28UfB5ylwXKkEPFJs47xhWMc/F72Aj9ak+
	 5eugBGZ1ZRN8GEwXt5AOxFRa7cQ9WsiMcfiGGJu0KuJqG0Zw2UpE0EZEQwnhUyDfYR
	 apZOIA7YlHqsV2LTP6HSrtbx/LhFpgD2zYzx2dBHliB/FR4Chl2/MTg9DKhn9kqeDu
	 YJ51OpbgDaqE5qLskB9Do315utfTGdv7ewbgcpjTiE5VVzIlR9LTbvcPTGgCt/91H/
	 FY2crKSprVQO7mtfF+gF7uVLtk5R2YnB7BJM4VbSgm+DorLPU94XfKMJZWd1emoWis
	 MX3s28YjAQrKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C9F953D6B;
	Mon, 14 Dec 2026 21:56:24 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Mon, 14 Dec 2026 22:56:21 +0100
Subject: [PATCH net-next v3 1/3] net: mctp: i3c: read drvdata under
 busdevs_lock in mctp_i3c_remove()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-net-mctp-i3c-v3-1-1a2e037c7a35@microsoft.com>
References: <20261214-net-mctp-i3c-v3-0-1a2e037c7a35@microsoft.com>
In-Reply-To: <20261214-net-mctp-i3c-v3-0-1a2e037c7a35@microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797285383; l=2338;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=7jvEV3/aDd7Cn9AX3tHd1jsGfwnw961RwDB0e94v6yE=;
 b=4jK5t54IjRGK2XTVidygZQNhlEi5o88rP4QQ6Rxx5IJJHEZp1NDDUy/DB8bNGGLplcgIkQFEp
 OuVXW7PWtOcAwDHWeetyE+zw4X4vygA+gBTyVyZjIhLU7RdNdkX6EEN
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

A GitHub Copilot audit identified the race. The locking was checked by
inspection and the fix was compile-tested with W=1; the concurrent
unbind was not reproduced or tested on hardware.

Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
Notes: the audit that found this was AI-assisted (GitHub Copilot),
and Copilot also drafted the fix. I checked the ordering by reading the
code and compile-tested the change with W=1 using GCC and Clang.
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

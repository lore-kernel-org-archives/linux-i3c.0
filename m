Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E49606A68C
	for <linux-i3c@archiver.kernel.org>; Sun, 13 Dec 2026 12:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HL3e4Fsq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXqlOVsH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E7ftzuNGfFVeUb7zpSJX0UhCY1kv4t/fS9LUvA+5GcY=; b=HL3e4FsqlN4peAOgE9tqJGqBky
	++Fw8x9TZ/fRtBiNT5DBxN/Mn5hXKHGYXXasxiHj4covv1kcacVwQ4OF50Oik7IavtzUasQ5f4cYP
	UohZr3uw4BC1OR5Bd97mnsGm1ub0/pVNDJ8jG+vFHghHL2naGSTsBk+htc7ntQrLvIYVzg+z9V0+y
	yfvDS82osvA9Ws9d+OBQYi/nOCuxax1cpFy9mRR5/OBbVpBPyJT+YFAc2YuU6HpKOl2dL0S3yLhcw
	HALt7n6MwxQQQWthNHlkdZmlbIgt+HniOj9p8++XQOrCiBORRl8UANAf6kBBMGJa7MsQXCv3372Ur
	FugIZbbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcia2-00000004nz1-3DiU;
	Sun, 13 Dec 2026 12:21:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcia1-00000004nyT-305i
	for linux-i3c@lists.infradead.org;
	Sun, 13 Dec 2026 12:21:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0207F42E2D;
	Sun, 13 Dec 2026 12:21:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797164488;
	b=HtdN3kkZpW4dI0krhgnne95nd5Td19gVRSRFLEqDxmUHh/nGSuAYEJAsxY3aoBqFzAn1
	 8jAiI+jAnrSifZqKnZvZ4zV1o3GTf9crJrIbTlRPIHJY66UI+S840cOn4XUcREa5ZMA6i
	 h+TAcT5IM+xCVWLH22lMvsoq26EzxCutmReJCDJJdiZDXmN/sRX+BsjHnIdDN51zMDaGU
	 +B0omL70CFuqS75YNhraCpefNe5ItZezCLQXfjMPFcWBNJvW8uFey93NlWWVo9p/3iwOW
	 9Rdl34WFJ8P7M2zKDHEKS7QFoSlzNO0pBQw9FzNnRAu9WF7vwj0cLF3SQt14GA3Tkqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797164488;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V2letmWujW5l19gDeuQISQrm5ZTUMYoSTX5C+QXb1ow=;
	b=fRpi8XXV6qudXx0pTQBq8Q816ahhS7gDH/JT4rq6Wap2rR70lDLvodE7lqeNAqxjtv1i
	 INcTwqZXcngqGQ0xJMvpNWFVk4Y0LP0sn13DYhWm/T1XeG77ZXRvG7LXggcF5p3e1jSXY
	 NwpWMMIp8bfnqILWHWUeNO4Wvjr8a3vx2HrTMN752Qg3e3WTn7yyglG171B/J89PBFmBu
	 unRqS1futMHugthEQvhBikpFbS+rwBOiXZL5LEpmZafrTR5GhtxGab87yH6Ua5rFYyICj
	 yW2+ayCLFbnf1WnD0cBNllAEf1GoncafFRYk+H/4kgcT04e47iH6EBrAry0PXTxTYdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4687C1F01563;
	Sun, 13 Dec 2026 12:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164488;
	bh=V2letmWujW5l19gDeuQISQrm5ZTUMYoSTX5C+QXb1ow=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cXqlOVsHjq7l92NV8GWS4ZPOQgj4ISlQ1zORRtwvLSv586sMc9lF9d4WCeQL32RSx
	 fQuqJvPjRbSv3yJH0q7j/IYLg+mjEmoDHKc+SckvyvVA1KAOXdel3W9P5kLwzUhOGl
	 H8cbcfYhPGjCVlXrZ7VYvAMVAdOojQ8o5fONhtYThyECzSY5GF3BSLtaJGtusZd5fQ
	 DICMADio/gbpCib2z9miiIIfJ67/YmkjTdGmfCeZg/F5N43je6GcwP1a5sox9zKUKG
	 ng+s2iMEVETKtMaqZs5FkyHKM8+hoeI0DRR722PY6XRuCNAuFPeS1PQmImUJlUIV1Q
	 Yv1S0DiG2MNPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CEC3253498;
	Sun, 13 Dec 2026 12:21:27 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sun, 13 Dec 2026 13:21:26 +0100
Subject: [PATCH net-next v2 2/3] net: mctp: i3c: don't deadlock bus removal
 against a pending TX
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-net-mctp-i3c-v2-2-f9e8ad8b04b0@microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797164486; l=2939;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=sUm3M/6S7hl7xTXF5T5A5eDATmKnRTk3tob/gI++DFQ=;
 b=mF9ZsKMThKJEHHmE1POREbFE3d+6BjHaLhC5BOpaDcbvtKE0IPmL59f7VIsD/KNctBSG2U3eh
 zLwGBzCxFHjCeJfn8GPMvJYZXU1TSa0rllwXYmrPL/XJh8hjCcXDR9Q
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

Bus removal holds busdevs_lock while it unregisters the netdev:

  mctp_i3c_notify_bus_remove()            /* takes busdevs_lock */
    mctp_i3c_bus_remove()
      mctp_unregister_netdev()
        mctp_i3c_ndo_uninit()
          mctp_i3c_bus_free()
            kthread_stop(mbus->tx_thread)

If the TX thread has just taken an skb, it calls mctp_i3c_lookup(),
which waits for busdevs_lock. kthread_stop() then waits for the TX
thread forever, and bus removal hangs. Module unload, which goes
through mctp_i3c_bus_remove_all(), has the same problem.

Since commit a7c01fa93aeb ("signal: break out of wait loops on
kthread_stop()"), kthread_stop() makes signal_pending() true for the
thread being stopped. Take busdevs_lock in mctp_i3c_lookup() with
mutex_lock_interruptible() and return NULL when interrupted. The caller
already drops the packet when the lookup fails, and the TX loop then
sees kthread_should_stop() and exits.

busdevs_lock is shared by all buses, so a TX thread can still wait
while another bus is being added or removed. Cross-bus serialization
and the locking around IBI draining are unchanged by this patch.

The hang was found during an AI-assisted code audit (GitHub Copilot),
which also drafted this fix and the test module used below. I
reproduced it in QEMU (ast2600-evb, PROVE_LOCKING) with an out-of-tree
module that registers a mock I3C controller. The module holds RTNL so
that bus removal waits with busdevs_lock held, queues a packet, and
then releases RTNL. Without this patch, the hung task dump shows the TX
thread waiting for busdevs_lock and the remover waiting in
kthread_stop() while holding that mutex and RTNL. With it, all 25
removals completed; the module did not count how many lookups were
interrupted.

Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/net/mctp/mctp-i3c.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
index f21ef8d82c30..f2ba4217c877 100644
--- a/drivers/net/mctp/mctp-i3c.c
+++ b/drivers/net/mctp/mctp-i3c.c
@@ -344,13 +344,18 @@ static void mctp_i3c_remove(struct i3c_device *i3c)
 	mutex_unlock(&busdevs_lock);
 }
 
-/* Returns the device for an address, with mi->lock held */
+/* Returns the device for an address, with mi->lock held.
+ * Returns NULL if no device matches, or if kthread_stop() interrupts the
+ * wait for busdevs_lock. The bus removal path holds busdevs_lock while it
+ * stops this thread.
+ */
 static struct mctp_i3c_device *
 mctp_i3c_lookup(struct mctp_i3c_bus *mbus, u64 pid)
 {
 	struct mctp_i3c_device *mi = NULL, *ret = NULL;
 
-	mutex_lock(&busdevs_lock);
+	if (mutex_lock_interruptible(&busdevs_lock))
+		return NULL;
 	list_for_each_entry(mi, &mbus->devs, list)
 		if (mi->pid == pid) {
 			ret = mi;

-- 
Git-157)



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

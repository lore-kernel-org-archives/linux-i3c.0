Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8372E606A69D
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 21:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Wh9KBag;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZSF0o3t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PglkNyAXidLRANp9sDVM/ZNdGB6EB4DgyrDFynkMVi4=; b=2Wh9KBagimsDwHEtYaaB70K4YV
	dKIKqI6RCUAOwB1IeKj6LSXV9NovmaHhctCkZxG72/Ni6lswQVbh18PdbTq35VGNu/hZr1C3y2hhq
	xXv7X/xhWDJGsyAhVEDay8dEMWZ6woh1W9cHJUcdAXj+LYFYmDULM+/VZZ2zI3SxmnzkAlpo4NVc8
	vXnpbQnyBYwwqAhEqXzaqZ1O14gl8oyBeS0ohq7eDNXGTLkgg93LpGf+APsgl3nRF2nRczkTJu63o
	tBtaji2I+QDaa1Wrw8R55kqaatzBU6ASrMuJdjAWO7IijK8DgbcjWUeNlfHQglqiK/Sfq0tdPQPBM
	TkJ7O8RQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdE1z-000000090tA-0n99;
	Mon, 14 Dec 2026 21:56:27 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdE1y-000000090sr-2IsC
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 21:56:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 46285454C9;
	Mon, 14 Dec 2026 21:56:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797285386;
	b=ugPWZIi7QtCdevlAWBoafZLnp2KuXRBzZ8KlTdiqluAgPNOL7+isS5Vqsdesz/jPfJpe
	 qAPXRwdzH/xbBoOoQLyvh2xebZ1jNqXvXKhEpMAltDFKpAaWAw5IOOmsxxRw1kKdIi8lP
	 BnADyqKn7Vrdi5DSXN76IfK3DOwPGltkJHU5aKCt5eyYjrh/FoXP2TH88hK01DAmh+MMm
	 6Kc0u0sNQXDnaqSXY1nqPZLQrTLX+k6vW8yqc9jZDxph9nV1tPEpiBQgVpvGzxNDufsn+
	 pmBpUsgU5WakrE7NK40+DK+GxM8Q7bSrOEbHyf3JYtHIkQlTUoW06gM66K71TfM4nyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797285386;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4P/xT6+WW93lYO31u+IhsTfAaUAixoXWeV1u/CJwZBE=;
	b=I0MAgsSo+vP/2QxCCGJMkSYnr8AmAzXISUgyea75eH95dJvqaJh3efPPlaTw5Atoxj4x
	 rgo+QP+l4cPKWMMwI5RqmGKKCEGAY6sA4e7JPaa3V9tbmthafQt0+8bmYDmWpU5dgzlNS
	 1IecB3Ufpj0zLP1mawtCPYuL52bL6vsG1sW+2RPoLSQQGeN13RSSs5DNZNKAHbNV+AyCJ
	 xQC726xCpbY2sJXx3hQJ9yLCGirvNAA+nrGI7zGuO1Br9xZeLTlzZVV2baABPapU+Dmxd
	 Mml3JDiMhxmRRx7K79k0Eo0X3P8/jdQPUKbUzzKbbAKPGKSRc3a23ilFzpYE40Modhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 708201F01567;
	Mon, 14 Dec 2026 21:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285386;
	bh=4P/xT6+WW93lYO31u+IhsTfAaUAixoXWeV1u/CJwZBE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dZSF0o3tQLy/2CmGNSTHkiqaj7rgPpQHqh5aadCk6zAvWrQ6aHgrW5uvSO/tzoMEQ
	 s9eUq8SNJVUOqb+kLk6uMywN7cXJKPnrznSvaRR4eZG+uNxS5yFHUs47S5Vn6S+qGl
	 n+rQcV8HSjPelm2fYIbjnAF/BhVQinW8DBaNOvqPF2xc2i3b+d3vkcD1OQBLblIuj8
	 8Q6Beo/5V1auqNad2AkbMI102CVMam6ocxceCx1tuxU76virEtP1i31o4LIZYpH/Sp
	 hjOI4nbws+9rcu9TLrfBZTn6Qbm5fXIBVmTfNMMGdlLPy3V6PeOBZHQ6nKh8+Z7Dx0
	 vWqFUOoQjuXEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F25BD53D71;
	Mon, 14 Dec 2026 21:56:24 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Mon, 14 Dec 2026 22:56:23 +0100
Subject: [PATCH net-next v3 3/3] net: mctp: i3c: don't free mi while the TX
 thread is still unlocking it
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-net-mctp-i3c-v3-3-1a2e037c7a35@microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797285383; l=4645;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=Gebn6HnwdsR7EryQbF8alQK47H3VUjSqH7C5UM4ufQc=;
 b=ATc4KbnVBNXFhilJCAcKpVmSQZF+lB0KFYjy8MA49YYiTy9jNAZEnHu6Iy0UC4J6J1MfUGfL5
 qKpxOthI8JjDHP8t5DdZncRFcg3gkoOlkjY2QtP2+fCDwRD4TwkHO5H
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

mctp_i3c_remove_device() waits for the TX thread by taking and
releasing mi->lock, and then frees mi. That is not enough. In the
contended, non-handoff case, the unlocking TX thread clears the owner
and then still uses the mutex: it takes lock->wait_lock to wake the
waiter. Disabling preemption on the unlocking CPU does not stop a
remover on another CPU from acquiring the mutex and freeing mi in that
window. Documentation/locking/mutex-design.rst says that callers of
mutex_unlock() must keep the mutex alive until mutex_unlock() has
returned.

Bus removal is not affected, since mctp_i3c_bus_free() stops the TX
thread before it removes the devices. Driver unbind is affected:
mctp_i3c_remove() runs while the TX thread is still active, both for
an unbind of one device and for module unload, which unregisters the
driver before it removes the buses.

Give mctp_i3c_device a reference count. The bus device list owns one
reference. mctp_i3c_lookup() takes another under busdevs_lock, and
mctp_i3c_xmit() drops it after mutex_unlock() has returned.
mctp_i3c_remove_device() keeps the lock handshake that waits for an
in-flight transfer, but drops the list reference instead of freeing mi
directly.

Sashiko pointed this out on v1 of this series. The fix was drafted with
GitHub Copilot and reviewed by me. I tested it in QEMU (ast2600-evb, not
physical hardware) with an out-of-tree module that starts an endpoint
unbind after a TX transfer has reached a mock I3C controller. Across
five boots, 100 unbinds and 25 bus removals completed with KASAN and
lockdep enabled and no errors reported. The test did not determine
which thread dropped the last reference, and the original
use-after-free was not reproduced.

Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/net/mctp/mctp-i3c.c | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
index f2ba4217c877..37e5d2213e85 100644
--- a/drivers/net/mctp/mctp-i3c.c
+++ b/drivers/net/mctp/mctp-i3c.c
@@ -10,6 +10,7 @@
 
 #include <linux/module.h>
 #include <linux/netdevice.h>
+#include <linux/refcount.h>
 #include <linux/i3c/device.h>
 #include <linux/i3c/master.h>
 #include <linux/if_arp.h>
@@ -76,6 +77,8 @@ struct mctp_i3c_device {
 
 	/* Held while tx_thread is using this device */
 	struct mutex lock;
+	/* One ref for the list, one held by TX until mutex_unlock() returns */
+	refcount_t refs;
 
 	/* Whether BCR indicates MDB is present in IBI */
 	bool have_mdb;
@@ -266,6 +269,7 @@ __must_hold(&busdevs_lock)
 	mi->mbus = mbus;
 	mi->i3c = i3c;
 	mutex_init(&mi->lock);
+	refcount_set(&mi->refs, 1);
 	list_add(&mi->list, &mbus->devs);
 
 	i3cdev_set_drvdata(i3c, mi);
@@ -308,6 +312,17 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
 	return rc;
 }
 
+static void mctp_i3c_device_get(struct mctp_i3c_device *mi)
+{
+	refcount_inc(&mi->refs);
+}
+
+static void mctp_i3c_device_put(struct mctp_i3c_device *mi)
+{
+	if (refcount_dec_and_test(&mi->refs))
+		kfree(mi);
+}
+
 static void mctp_i3c_remove_device(struct mctp_i3c_device *mi)
 __must_hold(&busdevs_lock)
 {
@@ -327,7 +342,8 @@ __must_hold(&busdevs_lock)
 
 	/* Safe to unlock after removing from the list */
 	mutex_unlock(&mi->lock);
-	kfree(mi);
+	/* tx_thread may still be returning from mutex_unlock(&mi->lock) */
+	mctp_i3c_device_put(mi);
 }
 
 static void mctp_i3c_remove(struct i3c_device *i3c)
@@ -344,7 +360,8 @@ static void mctp_i3c_remove(struct i3c_device *i3c)
 	mutex_unlock(&busdevs_lock);
 }
 
-/* Returns the device for an address, with mi->lock held.
+/* Returns the device for an address, with mi->lock held and a reference
+ * that the caller drops with mctp_i3c_device_put() after unlocking.
  * Returns NULL if no device matches, or if kthread_stop() interrupts the
  * wait for busdevs_lock. The bus removal path holds busdevs_lock while it
  * stops this thread.
@@ -359,6 +376,7 @@ mctp_i3c_lookup(struct mctp_i3c_bus *mbus, u64 pid)
 	list_for_each_entry(mi, &mbus->devs, list)
 		if (mi->pid == pid) {
 			ret = mi;
+			mctp_i3c_device_get(mi);
 			mutex_lock(&mi->lock);
 			break;
 		}
@@ -427,8 +445,10 @@ static void mctp_i3c_xmit(struct mctp_i3c_bus *mbus, struct sk_buff *skb)
 	}
 
 out:
-	if (mi)
+	if (mi) {
 		mutex_unlock(&mi->lock);
+		mctp_i3c_device_put(mi);
+	}
 }
 
 static int mctp_i3c_tx_thread(void *data)

-- 
Git-157)



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ADA606A329
	for <linux-i3c@archiver.kernel.org>; Sun, 13 Dec 2026 12:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bpnTdqYg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LirpVIKb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fZLzS9Dx9f/KmCWmSrCug+o8VcNIbtSxfOs1A25lj9E=; b=bpnTdqYgHY08l30Dh1O99ng7xi
	hSwit7D1+EtMepwRu/UPngs6ZBpq5X2VFRJCJJxv6AV/IJdv7Dzu27dyq1Xfm+M0BwiJoSKhHsAJG
	b/cmB7zG5bTP05hZvPijd/W211R5kQ+FdPC0GZ2SBqI2bSFM55zZ/+fuGlvFH6oYdB1X1nnqtFcqM
	Pe5NKrbBKYY5wELVtM1z243HLfqRd7ZP9+ZefosmCNPIbQtqepaZZ6mlcezM738FnR1cb5dr+Nr60
	90a9bnvVZSMrUtThCNoNTH/XKtmhPVdyQjI8UcCuOkUAOQ/LBrKEENlKKZ6OrnRTQvCxvu3MEW7ny
	yEqhmxEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcia4-00000004nzs-3bi5;
	Sun, 13 Dec 2026 12:21:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcia3-00000004nyu-1mJl
	for linux-i3c@lists.infradead.org;
	Sun, 13 Dec 2026 12:21:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7321D612B8;
	Sun, 13 Dec 2026 12:21:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797164489;
	b=AjBRo6FQK4QNmsSmclKldIX/WNFCo0oGfrsYUxy5b4mOdgbYLL2OOfSeLFJeHZUFREUq
	 qoMpTq7qBvNY9iYl9qWp4+MdUJh8ZXOt4TEgR9LlvFGE6zvJ4Pp7pNIA49rj6UIJFJrZA
	 SSLwQbeW9g+FnJpAf93JUP219NehVCNOsPNAjh/YKnV7Ubxg6o4AaGqk0heXYMysfp76Y
	 HVFkniJgUyS+4l3kYnl3fqBCdf0xI6UGOdzHBYux2xzYy8h3rn7Ij8CS11KiXBw5IlU/R
	 COYWVRRNrRiIh90TRsJYjf+m4FE9CtzOjXtt34Wy9pMIUOBtkItk0FUz5SmRqgviXdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797164489;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YxUi2Sg+4v53lbK0H/a5uuXj0qCDPuXp+4zjZAEIByo=;
	b=AN8ykO+1lt2fWRnAs/7uGtwiahSRbEEug8ukflrlRHNhs3qgP765Z8DTza2ORsXgS+M4
	 dllS8tLfDYf8NGlkCeNXLLDG0zz7a81l5GfaRai3hJ9tZc7pnghBjbNjsu2XOBkcuXpvj
	 92A1n9+QTpTvNFNKintVcEn3Kq3uC1KZ7pvD8qMhu4rrjeOeSc4GVFC99u0bGQU27+KQN
	 X8A/idti7xwIQaJkzGYCcHUAbDHid0OvIj8zXVNmuLeystbh2IDjxgO5tK2RxaPfRLXAA
	 m9rBIsKIKEutySLVx4QWk2gXovA0B9mXmEvEUdEdOy32JD0epQYO4ytyKlenyfkaU5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D3D91F01565;
	Sun, 13 Dec 2026 12:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164489;
	bh=YxUi2Sg+4v53lbK0H/a5uuXj0qCDPuXp+4zjZAEIByo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LirpVIKbEhHd43FhWNrvJrUSlUphClnYyv6/knpQeZSwXjtQtgG+wgGj0Ej+PJDQy
	 FxCBEWSDXEPmMXKSGneJCodIqh2W39TtaW3qbbqfNsSMIOs18dcym0o9dA7zA1Kwgy
	 fyL5Qj1jApMphYs60lx6+3iUNa0VqeFW953WFGAWjuZbAn0xbz7Hid09N8tgWYeKLK
	 CWpJOUZ9gLmClK7lLVHikExIG6iN/JwA05n7HZY+hTcHpARHOGnanG/AInzCMyhQdg
	 5bpDnHBY4qVNmthh5q7qQ0hoFUYuqMvAAnxjFn5FIOGmsP3erOE8pCm2LDe25Go2tw
	 HcLKMkwDtC7jg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A3FA5349C;
	Sun, 13 Dec 2026 12:21:28 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sun, 13 Dec 2026 13:21:27 +0100
Subject: [PATCH net-next v2 3/3] net: mctp: i3c: don't free mi while the TX
 thread is still unlocking it
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-net-mctp-i3c-v2-3-f9e8ad8b04b0@microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797164486; l=4483;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=NKIX6tF18XUclyPqxamFmTwYQcripZSs2l56uByaSRA=;
 b=m3X9nKS7r1HTxBXxa0AIsVoZrFlICved5FWwQndHtylT+mkS84YEXWGq8lL82bLCi7yP35Hds
 SfIZ8vkSxnKCUbCvwQCvMhUPo8As2Cr79uIa6tGKPHPm9vQqxcufEo4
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
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/net/mctp/mctp-i3c.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
index f2ba4217c877..ee05117d51f2 100644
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
@@ -308,6 +312,12 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
 	return rc;
 }
 
+static void mctp_i3c_device_put(struct mctp_i3c_device *mi)
+{
+	if (refcount_dec_and_test(&mi->refs))
+		kfree(mi);
+}
+
 static void mctp_i3c_remove_device(struct mctp_i3c_device *mi)
 __must_hold(&busdevs_lock)
 {
@@ -327,7 +337,8 @@ __must_hold(&busdevs_lock)
 
 	/* Safe to unlock after removing from the list */
 	mutex_unlock(&mi->lock);
-	kfree(mi);
+	/* tx_thread may still be returning from mutex_unlock(&mi->lock) */
+	mctp_i3c_device_put(mi);
 }
 
 static void mctp_i3c_remove(struct i3c_device *i3c)
@@ -344,7 +355,8 @@ static void mctp_i3c_remove(struct i3c_device *i3c)
 	mutex_unlock(&busdevs_lock);
 }
 
-/* Returns the device for an address, with mi->lock held.
+/* Returns the device for an address, with mi->lock held and a reference
+ * that the caller drops with mctp_i3c_device_put() after unlocking.
  * Returns NULL if no device matches, or if kthread_stop() interrupts the
  * wait for busdevs_lock. The bus removal path holds busdevs_lock while it
  * stops this thread.
@@ -359,6 +371,7 @@ mctp_i3c_lookup(struct mctp_i3c_bus *mbus, u64 pid)
 	list_for_each_entry(mi, &mbus->devs, list)
 		if (mi->pid == pid) {
 			ret = mi;
+			refcount_inc(&mi->refs);
 			mutex_lock(&mi->lock);
 			break;
 		}
@@ -427,8 +440,10 @@ static void mctp_i3c_xmit(struct mctp_i3c_bus *mbus, struct sk_buff *skb)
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

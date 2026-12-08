Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A152B606A31D
	for <linux-i3c@archiver.kernel.org>; Tue,  8 Dec 2026 07:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JYsJeBZB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O3SsjWB7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	Mime-Version:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=3/xKuVyXtlkFxVz0AII6MrwpJg2716iCfe5dI7X61eI=; b=JYsJeBZBRYvLNNsPzEm72h7yCx
	Cg8yTFqXqW53qKAZpw3BVBxsDqbI3Av36825d0jIJcv6GW6XMsKptYBktcwpjTfMH4I6Usyl9Aqto
	nhbRgUz1cX2t7MndWizFNulfrhgLG9Kj/+a6OJVHhVh7TZnywb+z+KPvD+B5Jnu729ZsjWs0oqXnL
	RU357eFTSuJBNnl9+U7wHdLBwKHkL1YG72lQixw9P8tYScNovwgA6wZ55VZuqQnExBUmaeQR7nkez
	Uj6eOtVmDCMm2GYiRdrxINvi0+meHgk1Fv9Qj4TJb8S3Hy5Jn6JbTVc6ELihiJboc9ENncD0cpEX9
	AtdsduVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaq2M-00000008R2b-1Biu;
	Tue, 08 Dec 2026 07:54:58 +0000
Received: from mail-oi1-x246.google.com ([2607:f8b0:4864:20::246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaq2I-00000008R2B-2QI2
	for linux-i3c@lists.infradead.org;
	Tue, 08 Dec 2026 07:54:56 +0000
Received: by mail-oi1-x246.google.com with SMTP id 5614622812f47-4cbf700ddccso2856619b6e.0
        for <linux-i3c@lists.infradead.org>; Mon, 07 Dec 2026 23:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796716492; x=1797321292; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w8dtBzm4BYN2buJcs2uOXjyHFhC5WVcwF3J9w1isCeE=;
        b=O3SsjWB74Q4UrzccxBZD3GFS/ECzenGXH7AAqVBt0ycMJ1KYtkv7o1QJZBBtqbTeOG
         Q9wD79Yx1jdW+UulKI/q6ACmQUa0b7TxETZw74mDNPJ9dnL6RU+dhWvqjDrytClt+tmH
         EDv8gScJ8B+MPIBWrBoyzV+M+5BWx++OnKasJrt23sxirUxjq0/edoIuEuLVjohX/Io+
         s6AscWVaLH5PMohhOHqHsSqqlhWL8+/DBt3cDFFxF7LatqpvgM0vcqH65Y3oMmtVLNZG
         gnl0uIdno7p4OY2akbZPr5x2eXGWqVcLexdMfBBFkPcYVyoUpM3t5U/E4w15qmOIOVEX
         KPrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716492; x=1797321292;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8dtBzm4BYN2buJcs2uOXjyHFhC5WVcwF3J9w1isCeE=;
        b=VRHd6uCgk1z7ZlL8bOYgd4QV/bDABPP8c9ixqXPI8rDmraRb0OBsOpg3JyvhYpG3t9
         B8L5nbpL6xBE2/mR+2GSrXaAAa9eJCTGN5UnOkPOPc2QH+ZdQEnNwvZbiP/z/DOBRoHX
         zIUj4mmNqpc4HyjSYeAYghX3dgHuxoEC/HZthReuP+FpAqjVjenSkSvKXJ6eAqO7cH8H
         prjj/9mSUrEqphWZ7Vo2iz2a9KGxZGxl75tFwSk4vlyZBHvzeSXESH5tb0+PhdOq3n2D
         UKOo75IEmdzPeQuL6QQyvtXQxCj0RBgz7xpRzpqrLtQWkyvJDid1IDbr7jgAfJoWDrWx
         j1pg==
X-Forwarded-Encrypted: i=1; AL+hErFI4ZGDjY3cUexPrgTm6EgP3CLuayR0kbspP6X8cqQowd3rah09Xe3cgGjOsEXhEYkO6nkcO9tg0fk=@lists.infradead.org
X-Gm-Message-State: AB4q+uHp5x3yHcUqX2o8ses7tKF/qonHDEjtw/5EDvTbTQ4ZnynxeyfF
	T1RD3UWMha/Q+WggygzX/mO00vVdUvqeGXc2GnmqoDE+DrsMiNTd6fHdwaKGhsxE5eIoqsa/lWf
	5zzeoHquVo3RE11lZEUI8kb7SRjUbfQ==
X-Received: from oadxh24-n2.prod.google.com ([2002:a05:6871:ed18:20b0:494:aed6:35aa])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:6126:b0:4a6:f34b:deb9 with SMTP id 586e51a60fabf-4e3d85b8f96mr11095874fac.60.1796716492431;
 Mon, 07 Dec 2026 23:54:52 -0800 (PST)
Date: Tue,  8 Dec 2026 07:54:50 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208075450.3594767-1-samagazaryan@google.com>
Subject: [PATCH net] net: mctp: i3c: fix deadlock on device removal
From: Sam Agazaryan <samagazaryan@google.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Leo Yang <Leo-Yang@quantatw.com>, Bart Van Assche <bvanassche@acm.org>, netdev@vger.kernel.org, 
	linux-i3c@lists.infradead.org, Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_235454_660592_0BA1621C 
X-CRM114-Status: GOOD (  12.79  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mctp_i3c_remove_device() takes mi->lock and then disables and frees the
device's IBI. Both wait for an IBI handler that is already running:
i3c_device_disable_ibi() waits for pending IBIs to be handled, and
i3c_device_free_ibi() destroys the IBI workqueue. Since commit
2d2d4f60ed26 ("mctp i3c: fix MCTP I3C driver multi-thread issue"), the
IBI handler takes mi->lock in mctp_i3c_read(), so removing a device
while one of its IBIs is being handled deadlocks:

  INFO: task kworker/u16:0:510200 blocked for more than 31 seconds.
  Workqueue: 10-20a0168000f i3c_master_handle_ibi
  Call trace:
   mutex_lock+0x3c/0x50
   mctp_i3c_ibi_handler+0x124/0x2e0
   i3c_master_handle_ibi+0xc0/0x150
   process_one_work+0x178/0x3f0

  INFO: task sh:526818 blocked for more than 31 seconds.
  Call trace:
   wait_for_completion+0x80/0x160
   i3c_dev_disable_ibi_locked+0x7c/0xa0
   i3c_device_disable_ibi+0x38/0x70
   mctp_i3c_remove_device+0x2c/0x90
   mctp_i3c_remove+0x34/0x50
   i3c_device_remove+0x28/0x58

mctp_i3c_remove() also holds busdevs_lock, so the tx threads of all
mctp-i3c buses block behind it, and MCTP over I3C stops on every bus.

Disable and free the IBI before taking mi->lock. The lock only needs to
keep the tx thread away while the device is taken off the bus list.

Fixes: 2d2d4f60ed26 ("mctp i3c: fix MCTP I3C driver multi-thread issue")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---

Notes:
    Tested on an AST2700 BMC, with a test-only delay at the start of
    i3c_master_handle_ibi() so that IBI handlers are still queued when
    mctp-i3c is unbound. Without this patch the first unbind hung, with the
    report above. With it, 16 unbinds on two buses completed while handlers
    were queued, and MCTP traffic resumed after each rebind.

 drivers/net/mctp/mctp-i3c.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
index 5f225999d715..15a2d670cec8 100644
--- a/drivers/net/mctp/mctp-i3c.c
+++ b/drivers/net/mctp/mctp-i3c.c
@@ -311,13 +311,16 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
 static void mctp_i3c_remove_device(struct mctp_i3c_device *mi)
 __must_hold(&busdevs_lock)
 {
-	/* Ensure the tx thread isn't using the device */
-	mutex_lock(&mi->lock);
-
-	/* Counterpart of mctp_i3c_setup */
+	/* Counterpart of mctp_i3c_setup. Stop IBIs before taking mi->lock:
+	 * the IBI handler takes mi->lock in mctp_i3c_read(), and disabling
+	 * or freeing the IBI waits for a running handler to finish.
+	 */
 	i3c_device_disable_ibi(mi->i3c);
 	i3c_device_free_ibi(mi->i3c);
 
+	/* Ensure the tx thread isn't using the device */
+	mutex_lock(&mi->lock);
+
 	/* Counterpart of mctp_i3c_add_device */
 	i3cdev_set_drvdata(mi->i3c, NULL);
 	list_del(&mi->list);
-- 
2.56.1.987.g2ec0ab4260-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2726606A32C
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 06:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1l05c1wq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=eIi7488W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WOMHYuBkF7X3PrN8mSSY3lPS58c98zaNQpVVnTDk1sk=; b=1l05c1wqhbqH0NUf1vpFU/Sv6R
	5otmDhDZQ+bjnIygjg+yrgTKZx2dox8v1nyRwheA0xT2rOvXkewwc3FyFiBvofcWnBVTeMmsgJSW/
	oNBJ3xdJVMo9D+7Ngxw5ijFup1kTS5V77VKFOePOE7HpTo2SSPUKUd/Y2DoEQnDsQZOTEaTy9IN8A
	PGL5h6AohP98Obd+lm7r2iOT/4pseFY7Kc3gJYkpJ5mLP3IahR06uZ3gDLps39B6Ea2UhB5R2XvKm
	zw/U27vjvV7bSvEc+l8y9wXOn/3XBde1BSmHwsKs4O6sFEAVUQ92yQmOnt6LlIBYKmPIyjSQIAEkw
	D50YShKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczH4-00000006IU6-1cId;
	Mon, 14 Dec 2026 06:11:02 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczH2-00000006ITm-1SjB
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 06:11:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797228657;
	bh=ienE5ZWUhr1y5DkwLCm6GrlkiafzG74v/QnbZA5sr3M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eIi7488WaFw6/g8Er/dsxCqrDVAgzGjim+uezcri6XFkCjlPtLqqVnJ1debYnPr2w
	 npghXzxmEdIA6kynsLLuWdMkl3SC4v8MjBVNZvwPKrChw9oqjN5qwY/jqh89Sx+HGb
	 3Fn2XMm0cJrVzc0gAZo4oDVZSx0pGgdA1hAaheo9LMxt+Nrm7SsyvrQIVdlXMebnx6
	 H9IJNrFmKz0kIES2SwdKe5Z+ywpX94eQCYKdY7RTuC8pntXYgr3v68rLuUydAgrcez
	 sEQ/iKNvJktMM3MwLcv4qacYuu0TP/yJvTOWDaGh0Sq74pLO4gnLPYUpMxWa77NVc/
	 ptRhTwdi1CsGA==
Received: from [192.168.12.105] (unknown [159.196.139.42])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 00BF161A53;
	Mon, 14 Dec 2026 14:10:56 +0800 (AWST)
Message-ID: <b71721a6f2df05c4e99b7812dff091c58426d9a1.camel@codeconstruct.com.au>
Subject: Re: [PATCH net-next v2 3/3] net: mctp: i3c: don't free mi while the
 TX thread is still unlocking it
From: Matt Johnston <matt@codeconstruct.com.au>
To: felixmarti@microsoft.com, Jeremy Kerr <jk@codeconstruct.com.au>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet	 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni	 <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, Sam Agazaryan
 <samagazaryan@google.com>,  Frank Li <Frank.Li@nxp.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, 	linux-i3c@lists.infradead.org,
 netdev@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 14:10:56 +0800
In-Reply-To: <20261213-net-mctp-i3c-v2-3-f9e8ad8b04b0@microsoft.com>
References: <20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com>
	 <20261213-net-mctp-i3c-v2-3-f9e8ad8b04b0@microsoft.com>
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_221100_599990_3041E578 
X-CRM114-Status: GOOD (  31.74  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 2026-12-13 at 13:21 +0100, Felix Marti via B4 Relay wrote:
> From: Felix Marti <felixmarti@microsoft.com>
> 
> mctp_i3c_remove_device() waits for the TX thread by taking and
> releasing mi->lock, and then frees mi. That is not enough. In the
> contended, non-handoff case, the unlocking TX thread clears the owner
> and then still uses the mutex: it takes lock->wait_lock to wake the
> waiter. Disabling preemption on the unlocking CPU does not stop a
> remover on another CPU from acquiring the mutex and freeing mi in that
> window. Documentation/locking/mutex-design.rst says that callers of
> mutex_unlock() must keep the mutex alive until mutex_unlock() has
> returned.
> 
> Bus removal is not affected, since mctp_i3c_bus_free() stops the TX
> thread before it removes the devices. Driver unbind is affected:
> mctp_i3c_remove() runs while the TX thread is still active, both for
> an unbind of one device and for module unload, which unregisters the
> driver before it removes the buses.
> 
> Give mctp_i3c_device a reference count. The bus device list owns one
> reference. mctp_i3c_lookup() takes another under busdevs_lock, and
> mctp_i3c_xmit() drops it after mutex_unlock() has returned.
> mctp_i3c_remove_device() keeps the lock handshake that waits for an
> in-flight transfer, but drops the list reference instead of freeing mi
> directly.
> 
> Sashiko pointed this out on v1 of this series. The fix was drafted with
> GitHub Copilot and reviewed by me. I tested it in QEMU (ast2600-evb, not
> physical hardware) with an out-of-tree module that starts an endpoint
> unbind after a TX transfer has reached a mock I3C controller. Across
> five boots, 100 unbinds and 25 bus removals completed with KASAN and
> lockdep enabled and no errors reported. The test did not determine
> which thread dropped the last reference, and the original
> use-after-free was not reproduced.
> 
> Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
> Signed-off-by: Felix Marti <felixmarti@microsoft.com>

Thanks, I guess that's the simplest fix.

Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>

Cheers,
Matt

> ---
>  drivers/net/mctp/mctp-i3c.c | 21 ++++++++++++++++++---
>  1 file changed, 18 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
> index f2ba4217c877..ee05117d51f2 100644
> --- a/drivers/net/mctp/mctp-i3c.c
> +++ b/drivers/net/mctp/mctp-i3c.c
> @@ -10,6 +10,7 @@
>  
>  #include <linux/module.h>
>  #include <linux/netdevice.h>
> +#include <linux/refcount.h>
>  #include <linux/i3c/device.h>
>  #include <linux/i3c/master.h>
>  #include <linux/if_arp.h>
> @@ -76,6 +77,8 @@ struct mctp_i3c_device {
>  
>  	/* Held while tx_thread is using this device */
>  	struct mutex lock;
> +	/* One ref for the list, one held by TX until mutex_unlock() returns */
> +	refcount_t refs;
>  
>  	/* Whether BCR indicates MDB is present in IBI */
>  	bool have_mdb;
> @@ -266,6 +269,7 @@ __must_hold(&busdevs_lock)
>  	mi->mbus = mbus;
>  	mi->i3c = i3c;
>  	mutex_init(&mi->lock);
> +	refcount_set(&mi->refs, 1);
>  	list_add(&mi->list, &mbus->devs);
>  
>  	i3cdev_set_drvdata(i3c, mi);
> @@ -308,6 +312,12 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
>  	return rc;
>  }
>  
> +static void mctp_i3c_device_put(struct mctp_i3c_device *mi)
> +{
> +	if (refcount_dec_and_test(&mi->refs))
> +		kfree(mi);
> +}
> +
>  static void mctp_i3c_remove_device(struct mctp_i3c_device *mi)
>  __must_hold(&busdevs_lock)
>  {
> @@ -327,7 +337,8 @@ __must_hold(&busdevs_lock)
>  
>  	/* Safe to unlock after removing from the list */
>  	mutex_unlock(&mi->lock);
> -	kfree(mi);
> +	/* tx_thread may still be returning from mutex_unlock(&mi->lock) */
> +	mctp_i3c_device_put(mi);
>  }
>  
>  static void mctp_i3c_remove(struct i3c_device *i3c)
> @@ -344,7 +355,8 @@ static void mctp_i3c_remove(struct i3c_device *i3c)
>  	mutex_unlock(&busdevs_lock);
>  }
>  
> -/* Returns the device for an address, with mi->lock held.
> +/* Returns the device for an address, with mi->lock held and a reference
> + * that the caller drops with mctp_i3c_device_put() after unlocking.
>   * Returns NULL if no device matches, or if kthread_stop() interrupts the
>   * wait for busdevs_lock. The bus removal path holds busdevs_lock while it
>   * stops this thread.
> @@ -359,6 +371,7 @@ mctp_i3c_lookup(struct mctp_i3c_bus *mbus, u64 pid)
>  	list_for_each_entry(mi, &mbus->devs, list)
>  		if (mi->pid == pid) {
>  			ret = mi;
> +			refcount_inc(&mi->refs);
>  			mutex_lock(&mi->lock);
>  			break;
>  		}
> @@ -427,8 +440,10 @@ static void mctp_i3c_xmit(struct mctp_i3c_bus *mbus, struct sk_buff *skb)
>  	}
>  
>  out:
> -	if (mi)
> +	if (mi) {
>  		mutex_unlock(&mi->lock);
> +		mctp_i3c_device_put(mi);
> +	}
>  }
>  
>  static int mctp_i3c_tx_thread(void *data)

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

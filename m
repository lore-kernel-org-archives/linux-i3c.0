Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB7B606A330
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 05:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O6tcRSta;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=k9+B13mH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dSV7pqRRZsYSNrSmsFh6UNKJld0oXpIUx7n9ClIBfiM=; b=O6tcRStas8iQ7ihUaULenSTY0f
	lXn/yL8gMOQqaOFAinOgoGaXVE3UsaaOhAikO7sOjnVAGnJEdo04FfzSjBHqmzgEqTuUZtfbhvJLX
	0a02Uv9mEUdI3oDccdSn3LRW3SLt6WAX0MQwFganIWzqzu6VDg5W6AUzTc7vBRWc3tjSXt+b9zyav
	m1xDXVYqpHykPQ4ywgXsV+7tf+qUneJw0Qer6UjryJu7+E4F0SNrzNHLydP4EKIGCTG6pfW5ojgS5
	1YjLP9WteO7NAlgmGaAZoLAoST+UmCe9na3KWg48tUc83v1h00/3yJUcy4hUAmkqV5qu1vEqIO3q5
	ODyJ2iqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcz1H-00000006HxZ-3rCq;
	Mon, 14 Dec 2026 05:54:44 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcz1F-00000006Hx9-1Yg1
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 05:54:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797227672;
	bh=cl1ACdSGz7hTFzbqOoxqqbA4lN2KknwcXJ+nrD9/inQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=k9+B13mHBuaN4fey7EEKzJ16D14WRPGlcJgsBBNQmXnhYmKS+mraYCt9wJD5siQKK
	 /lG58XrHid2cPPwog1x9UqhRmu4Jo0PYQZpYE8Z6XHuvCQ7hd3xiEmPk5cz51sJ+ZD
	 BWizy9rVEnmOhSlKjh0w3wlgdRi+2QNnAyfTTHGCb33cHvJslQeO3Q77IsIj5ZbYLx
	 xIkdYcirtzkNI0G1A+V5lf8jWFn4Gp5ous6agTd8rk0rLzmLqc3auKbgreaiWDJLZm
	 e8T3oWfVA3dD0+pHZ3kzAyJpQSvJJ4yN/cYzpctun3C0zkWla6ACKh0B1KwMMjdCZX
	 rEjVPhPdg3psQ==
Received: from [192.168.12.105] (unknown [159.196.139.42])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 9708E61A53;
	Mon, 14 Dec 2026 13:54:30 +0800 (AWST)
Message-ID: <7252c983dea8c893481aeba8e6ab3bcd49e3852c.camel@codeconstruct.com.au>
Subject: Re: [PATCH net-next v2 1/3] net: mctp: i3c: read drvdata under
 busdevs_lock in mctp_i3c_remove()
From: Matt Johnston <matt@codeconstruct.com.au>
To: felixmarti@microsoft.com, Jeremy Kerr <jk@codeconstruct.com.au>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet	 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni	 <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, Sam Agazaryan
 <samagazaryan@google.com>,  Frank Li <Frank.Li@nxp.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, 	linux-i3c@lists.infradead.org,
 netdev@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 13:54:30 +0800
In-Reply-To: <20261213-net-mctp-i3c-v2-1-f9e8ad8b04b0@microsoft.com>
References: <20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com>
	 <20261213-net-mctp-i3c-v2-1-f9e8ad8b04b0@microsoft.com>
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_215441_632681_A33E82C0 
X-CRM114-Status: GOOD (  21.25  )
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
> mctp_i3c_remove() reads the drvdata before taking busdevs_lock. An
> I3C_NOTIFY_BUS_REMOVE for the same bus also removes the device, under
> busdevs_lock: mctp_i3c_remove_device() clears the drvdata and frees mi.
> If that runs between the read and mutex_lock(), mctp_i3c_remove() uses
> the freed mi.
> 
> The I3C core sends the bus remove notify before it unregisters the
> devices, from the same thread, so the two only overlap when the driver
> is unbound from the device at the same time. One example is unloading
> mctp-i3c: i3c_driver_unregister() runs mctp_i3c_remove() while the bus
> notifier is still registered, so the controller can be removed
> concurrently.
> 
> Read the drvdata after taking busdevs_lock. The notify path clears it
> under the same lock, so it is either still valid or already NULL.
> 
> Found during an AI-assisted code audit (GitHub Copilot), which also
> drafted the fix. I checked the ordering by inspection and compile-tested
> the change with W=1. I have not reproduced the concurrent unbind and
> have not tested on hardware.
> 
> Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
> Signed-off-by: Felix Marti <felixmarti@microsoft.com>

Thanks.
Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>

> ---
>  drivers/net/mctp/mctp-i3c.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
> index 978238434c0d..f21ef8d82c30 100644
> --- a/drivers/net/mctp/mctp-i3c.c
> +++ b/drivers/net/mctp/mctp-i3c.c
> @@ -332,16 +332,15 @@ __must_hold(&busdevs_lock)
>  
>  static void mctp_i3c_remove(struct i3c_device *i3c)
>  {
> -	struct mctp_i3c_device *mi = i3cdev_get_drvdata(i3c);
> +	struct mctp_i3c_device *mi;
>  
> -	/* We my have received a Bus Remove notify prior to device remove,
> -	 * so mi will already be removed.
> +	/* A Bus Remove notify may have already removed and freed mi. Read
> +	 * drvdata under busdevs_lock so that cannot happen after the check.
>  	 */
> -	if (!mi)
> -		return;
> -
>  	mutex_lock(&busdevs_lock);
> -	mctp_i3c_remove_device(mi);
> +	mi = i3cdev_get_drvdata(i3c);
> +	if (mi)
> +		mctp_i3c_remove_device(mi);
>  	mutex_unlock(&busdevs_lock);
>  }
>  

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

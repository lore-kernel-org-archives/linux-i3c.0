Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630AB606A327
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 05:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RebySDTE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=K/AR7Gsd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nt6eRz7McUw2UGY9BQt8AKq8CwwL1Q+vv90re0ofttI=; b=RebySDTEep4XnXkuwiYLz8hCOE
	wTufb00Q/CDy5RHb9Ofuos/8KYrqM4+HdJ3zPgBgCAXbjzSmAX+Ltes4GMsJJ2JygscMpTfzHhwPm
	mhYB7Z9BQxoTnsZnkTuWOgqorb1YguaTYP2z97KJDqnDbffKEpFM9DF8zmyTV4Wj3b3ImFH1i3dB+
	lucQ0CAM7j/etx7CDsIs8l+mI7UIjlf+SZGWHF1qxNHzfUFOoUNKKnsAZebM0KHWo60gfxaV2qTr0
	iW4mYOoYm4312wJAt4F9NBuzg+nVydftJYVgsqOiSAIoTvDmsRaCdXa/or5suqDV9+7NRhdrjK4FN
	7Iu0nSvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcz2H-00000006I1n-0aWG;
	Mon, 14 Dec 2026 05:55:45 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcz2E-00000006I1N-0GqT
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 05:55:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797227740;
	bh=PBKC/61Guvl9MMvixRCHCXYyabdVoVHWUdDkvFrr0gI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=K/AR7Gsdh36lrhr+YFNrNT66Fm1cUw71vZglYqo15ja50NKCDgQtrRtIsjeCdD2Yg
	 MPLxZzeZ48DRP0j2ONNOqUKQK1LQY/0U6ny/zPfARZCQwjjOq5NnxId0TXcqXMMo18
	 FWblIWQfs1g+szwJSdPUTW2LpvNJE80eDNX4/U0rq4wnXOLseuE0IjBA58Ir6nL3M2
	 q+qZx1xLyCXVo6KJEWYDydJOR3hxJhm2RpLjypP+YTzS97gDI9rlA7aVUDQv//ry4B
	 Y+CRN0czUAeK6+qtoxfdoveQstamY3TJ+tGqKIR64euD5ye2+4AZnsYtk/jzz60Gic
	 Mzrsg1RUsmIrA==
Received: from [192.168.12.105] (unknown [159.196.139.42])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id E378361A53;
	Mon, 14 Dec 2026 13:55:39 +0800 (AWST)
Message-ID: <70436a93978b83d12c450e6c2c01bf4a8eda7bf3.camel@codeconstruct.com.au>
Subject: Re: [PATCH net-next v2 2/3] net: mctp: i3c: don't deadlock bus
 removal against a pending TX
From: Matt Johnston <matt@codeconstruct.com.au>
To: felixmarti@microsoft.com, Jeremy Kerr <jk@codeconstruct.com.au>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet	 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni	 <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, Sam Agazaryan
 <samagazaryan@google.com>,  Frank Li <Frank.Li@nxp.com>, Alexandre Belloni
 <alexandre.belloni@bootlin.com>, 	linux-i3c@lists.infradead.org,
 netdev@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 13:55:39 +0800
In-Reply-To: <20261213-net-mctp-i3c-v2-2-f9e8ad8b04b0@microsoft.com>
References: <20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com>
	 <20261213-net-mctp-i3c-v2-2-f9e8ad8b04b0@microsoft.com>
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_215542_309324_1433CF45 
X-CRM114-Status: GOOD (  24.48  )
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
> Bus removal holds busdevs_lock while it unregisters the netdev:
> 
>   mctp_i3c_notify_bus_remove()            /* takes busdevs_lock */
>     mctp_i3c_bus_remove()
>       mctp_unregister_netdev()
>         mctp_i3c_ndo_uninit()
>           mctp_i3c_bus_free()
>             kthread_stop(mbus->tx_thread)
> 
> If the TX thread has just taken an skb, it calls mctp_i3c_lookup(),
> which waits for busdevs_lock. kthread_stop() then waits for the TX
> thread forever, and bus removal hangs. Module unload, which goes
> through mctp_i3c_bus_remove_all(), has the same problem.
> 
> Since commit a7c01fa93aeb ("signal: break out of wait loops on
> kthread_stop()"), kthread_stop() makes signal_pending() true for the
> thread being stopped. Take busdevs_lock in mctp_i3c_lookup() with
> mutex_lock_interruptible() and return NULL when interrupted. The caller
> already drops the packet when the lookup fails, and the TX loop then
> sees kthread_should_stop() and exits.
> 
> busdevs_lock is shared by all buses, so a TX thread can still wait
> while another bus is being added or removed. Cross-bus serialization
> and the locking around IBI draining are unchanged by this patch.
> 
> The hang was found during an AI-assisted code audit (GitHub Copilot),
> which also drafted this fix and the test module used below. I
> reproduced it in QEMU (ast2600-evb, PROVE_LOCKING) with an out-of-tree
> module that registers a mock I3C controller. The module holds RTNL so
> that bus removal waits with busdevs_lock held, queues a packet, and
> then releases RTNL. Without this patch, the hung task dump shows the TX
> thread waiting for busdevs_lock and the remover waiting in
> kthread_stop() while holding that mutex and RTNL. With it, all 25
> removals completed; the module did not count how many lookups were
> interrupted.
> 
> Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
> Signed-off-by: Felix Marti <felixmarti@microsoft.com>

Thanks.
Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>

> ---
>  drivers/net/mctp/mctp-i3c.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
> index f21ef8d82c30..f2ba4217c877 100644
> --- a/drivers/net/mctp/mctp-i3c.c
> +++ b/drivers/net/mctp/mctp-i3c.c
> @@ -344,13 +344,18 @@ static void mctp_i3c_remove(struct i3c_device *i3c)
>  	mutex_unlock(&busdevs_lock);
>  }
>  
> -/* Returns the device for an address, with mi->lock held */
> +/* Returns the device for an address, with mi->lock held.
> + * Returns NULL if no device matches, or if kthread_stop() interrupts the
> + * wait for busdevs_lock. The bus removal path holds busdevs_lock while it
> + * stops this thread.
> + */
>  static struct mctp_i3c_device *
>  mctp_i3c_lookup(struct mctp_i3c_bus *mbus, u64 pid)
>  {
>  	struct mctp_i3c_device *mi = NULL, *ret = NULL;
>  
> -	mutex_lock(&busdevs_lock);
> +	if (mutex_lock_interruptible(&busdevs_lock))
> +		return NULL;
>  	list_for_each_entry(mi, &mbus->devs, list)
>  		if (mi->pid == pid) {
>  			ret = mi;

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

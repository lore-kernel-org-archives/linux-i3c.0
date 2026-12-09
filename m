Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FAE606A31D
	for <linux-i3c@archiver.kernel.org>; Wed,  9 Dec 2026 07:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rlMBnwSr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=F+f++GC8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ClEsp0Li+P/iCs+e2HmiPKSSKBxf94FZFdV5EGduCEs=; b=rlMBnwSrWCM/eRjifXR36mBQEg
	bRkWyr7Me3kljfj46bb/mQh0sC2KOTOQzLYBtRcE6v424qdwxrZ0wTxiVWGFOdbKL9y2zCdFlatK+
	/ot+9ANkkvKptwQReBCzvaMDfue7F4ypB2LgQztobYdAoMBSh3ScuFKAWiKraEgpb7UX2Xc9+YVyQ
	EFZm5PFmbit2e3uwZV4oNKhnMCvpBGVP0eeMNK8ZczaaHZZV3Li8M5wZKYasak580pLRbUSlqJod0
	ROpZrCw2+rnRPYt3MJyKbHAi7JdQfU/SIAhZ+26kDnmCIWFfSep1YoyQ5s6urrWc37k9nfncOGS24
	4hGFKLJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbC8n-0000000B59L-3gjo;
	Wed, 09 Dec 2026 07:31:05 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbC8c-0000000B56a-3sNd
	for linux-i3c@lists.infradead.org;
	Wed, 09 Dec 2026 07:31:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796801446;
	bh=+n6Tet0gK8bAVqBYsQK2di56rVzJ+y/n4Hy7M9XAxgU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=F+f++GC8/J3W6m7oKwuvXG44zzGW2AoRjNbslkTn/KJ7ynr1wexIhqKRWMDNc5DkD
	 SW/SWiny+j/nCG3naTBPB0btbc9Or/mQFohTLZIxtelYgKCZwy8XITMIhIE3trnedS
	 fY3Go7ELbRlaBT23SDq2X4ZGW0XFVRv2+v+rUCXEkTwCjmrp/OeAd0WMUnmNX5/Oru
	 Ux4eeL9tVuimjemKVAprty2fDSdFfdCSayCdqPpPCxsD+dzdCyoefZBPZLCe7+3xWl
	 vwScIMqf1w+xsLFEkMXA2S8Qs5DIv0rlUTZp0nAkuHM5CLwVZFWQzcC+FCIIG6SFIm
	 oYo9vr5WMntlA==
Received: from [192.168.14.220] (unknown [159.196.139.42])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id D972E6062B;
	Wed,  9 Dec 2026 15:30:45 +0800 (AWST)
Message-ID: <a01db2494ad1aa8a87be910e8e5245f0457cfbab.camel@codeconstruct.com.au>
Subject: Re: [PATCH net] net: mctp: i3c: fix deadlock on device removal
From: Matt Johnston <matt@codeconstruct.com.au>
To: Sam Agazaryan <samagazaryan@google.com>, Jeremy Kerr
	 <jk@codeconstruct.com.au>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>,  Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Leo Yang
 <Leo-Yang@quantatw.com>, Bart Van Assche <bvanassche@acm.org>,
 netdev@vger.kernel.org, 	linux-i3c@lists.infradead.org
Date: Wed, 09 Dec 2026 15:30:45 +0800
In-Reply-To: <20261208075450.3594767-1-samagazaryan@google.com>
References: <20261208075450.3594767-1-samagazaryan@google.com>
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_233057_379222_212A35AB 
X-CRM114-Status: GOOD (  20.71  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-08 at 07:54 +0000, Sam Agazaryan wrote:
> mctp_i3c_remove_device() takes mi->lock and then disables and frees the
> device's IBI. Both wait for an IBI handler that is already running:
> i3c_device_disable_ibi() waits for pending IBIs to be handled, and
> i3c_device_free_ibi() destroys the IBI workqueue. Since commit
> 2d2d4f60ed26 ("mctp i3c: fix MCTP I3C driver multi-thread issue"), the
> IBI handler takes mi->lock in mctp_i3c_read(), so removing a device
> while one of its IBIs is being handled deadlocks:

Thanks for this fix.

Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>

Cheers,
Matt

> 
>   INFO: task kworker/u16:0:510200 blocked for more than 31 seconds.
>   Workqueue: 10-20a0168000f i3c_master_handle_ibi
>   Call trace:
>    mutex_lock+0x3c/0x50
>    mctp_i3c_ibi_handler+0x124/0x2e0
>    i3c_master_handle_ibi+0xc0/0x150
>    process_one_work+0x178/0x3f0
> 
>   INFO: task sh:526818 blocked for more than 31 seconds.
>   Call trace:
>    wait_for_completion+0x80/0x160
>    i3c_dev_disable_ibi_locked+0x7c/0xa0
>    i3c_device_disable_ibi+0x38/0x70
>    mctp_i3c_remove_device+0x2c/0x90
>    mctp_i3c_remove+0x34/0x50
>    i3c_device_remove+0x28/0x58
> 
> mctp_i3c_remove() also holds busdevs_lock, so the tx threads of all
> mctp-i3c buses block behind it, and MCTP over I3C stops on every bus.
> 
> Disable and free the IBI before taking mi->lock. The lock only needs to
> keep the tx thread away while the device is taken off the bus list.
> 
> Fixes: 2d2d4f60ed26 ("mctp i3c: fix MCTP I3C driver multi-thread issue")
> Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
> ---
> 
> Notes:
>     Tested on an AST2700 BMC, with a test-only delay at the start of
>     i3c_master_handle_ibi() so that IBI handlers are still queued when
>     mctp-i3c is unbound. Without this patch the first unbind hung, with the
>     report above. With it, 16 unbinds on two buses completed while handlers
>     were queued, and MCTP traffic resumed after each rebind.
> 
>  drivers/net/mctp/mctp-i3c.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
> index 5f225999d715..15a2d670cec8 100644
> --- a/drivers/net/mctp/mctp-i3c.c
> +++ b/drivers/net/mctp/mctp-i3c.c
> @@ -311,13 +311,16 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
>  static void mctp_i3c_remove_device(struct mctp_i3c_device *mi)
>  __must_hold(&busdevs_lock)
>  {
> -	/* Ensure the tx thread isn't using the device */
> -	mutex_lock(&mi->lock);
> -
> -	/* Counterpart of mctp_i3c_setup */
> +	/* Counterpart of mctp_i3c_setup. Stop IBIs before taking mi->lock:
> +	 * the IBI handler takes mi->lock in mctp_i3c_read(), and disabling
> +	 * or freeing the IBI waits for a running handler to finish.
> +	 */
>  	i3c_device_disable_ibi(mi->i3c);
>  	i3c_device_free_ibi(mi->i3c);
>  
> +	/* Ensure the tx thread isn't using the device */
> +	mutex_lock(&mi->lock);
> +
>  	/* Counterpart of mctp_i3c_add_device */
>  	i3cdev_set_drvdata(mi->i3c, NULL);
>  	list_del(&mi->list);

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

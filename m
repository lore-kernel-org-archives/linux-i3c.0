Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03331606A68D
	for <linux-i3c@archiver.kernel.org>; Sun, 13 Dec 2026 04:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eMQfzekK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aAux1Z3h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j3h6JcbxS1KbFE/xC99MOvyu0vWFdNEK7zkHtNor8g4=; b=eMQfzekKifAIWZS/LgN0FlfBrI
	BY6lBIJ6urcnllNn8ZDxvO0msX+0TNDs75zu1JDr5vaOujudtF2hIFw/LTDqZI7HoNYSxttT4n6R3
	GKtEmRrNcNzhO6jjAL+oxD7ZOOxEHCBFmEAOEGOlN0Bq+NpPZ2QHlhMeiFN076Pr69laFLQ70+noR
	X6gKJIjBsuikFHWVvHZu7s7Gg48ZINHXIT/0sNsX/PuQJornVZx6S/e/AbumdORxlPsuWm/BGnGV8
	PUBMUAoaRB7x3mANFghvoBiWfXhPNHBb87drxK2DMFKAPSw5zVxkWFRDBB9cngs4I8CAS4xDtLc69
	y2WGFcCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcbNb-00000003xiK-2QsW;
	Sun, 13 Dec 2026 04:40:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcbNa-00000003xiB-081C
	for linux-i3c@lists.infradead.org;
	Sun, 13 Dec 2026 04:40:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ECDBD60DED;
	Sun, 13 Dec 2026 04:40:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07961F01562;
	Sun, 13 Dec 2026 04:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136808;
	bh=hVJMOjWOT8LP0tcMVvC1W9Y7hEC1H2HShW0HhhjngXI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=aAux1Z3hnTov1gY9BwOJTq2W4CSqRsLzfZf1Sj+R9wxXGanTZfw4HyyvadNs8rh+u
	 F+WPtjmrASc38WT+OmBsCtqfmXIOAiLkRB5IbKzj3GLARzW7GYu8PPn40lnrCC1tk8
	 PaSha1FIh9cZRUFyBderJ1NUEw1zyUvQ6QQMGlNRBbD8qvenH5+EqrpDSpGpcM+p/Z
	 SFsJgsN1S0X/yldf1rol4l+zBNWR1JeJHGPHRE4rJe3RzFCrr81PnEut5my9+EpFMX
	 8LcRxb8N9Tb1kADTcwhuXj+dfJdvO9Xps0wDRnFMc6nC7Q24ypCZIwJdLwysMdyt+i
	 3HegqbaSfJA4Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B7E3808236;
	Sun, 13 Dec 2026 04:40:08 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH net] net: mctp: i3c: fix deadlock on device removal
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179713680740.1630761.9305439403284225086.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 04:40:07 +0000
References: <20261208075450.3594767-1-samagazaryan@google.com>
In-Reply-To: <20261208075450.3594767-1-samagazaryan@google.com>
To: Sam Agazaryan <samagazaryan@google.com>
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 Leo-Yang@quantatw.com, bvanassche@acm.org, netdev@vger.kernel.org,
 linux-i3c@lists.infradead.org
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  8 Dec 2026 07:54:50 +0000 you wrote:
> mctp_i3c_remove_device() takes mi->lock and then disables and frees the
> device's IBI. Both wait for an IBI handler that is already running:
> i3c_device_disable_ibi() waits for pending IBIs to be handled, and
> i3c_device_free_ibi() destroys the IBI workqueue. Since commit
> 2d2d4f60ed26 ("mctp i3c: fix MCTP I3C driver multi-thread issue"), the
> IBI handler takes mi->lock in mctp_i3c_read(), so removing a device
> while one of its IBIs is being handled deadlocks:
> 
> [...]

Here is the summary with links:
  - [net] net: mctp: i3c: fix deadlock on device removal
    https://git.kernel.org/netdev/net-next/c/9e50f59f80d8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88244606A332
	for <linux-i3c@archiver.kernel.org>; Sat, 19 Dec 2026 16:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WnNc4NMM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LS7QVoPX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2c70tgbmzc36TfmehfZYYm6fPgkpDv2fkZ1ca8Cn8mw=; b=WnNc4NMMXUbiKf2SqoZtkAYq05
	BO3KBsWd1mgkcl64rQaeZoAXZKCbtlevcGIefGzj2HX3iu71K1TzFa9HCDlrGixXeK1lX7rH7ixMv
	bQH0HCB7z71P/C5oO489ERswEkzesrq4sv0Ue+8a8ZDUMMvVbKMFf0bRD7CdAbLPepXL8OrictjPN
	Tc2e31xYi1iAdQGWDOO0HDglbtIt9uyGWaL9tqKFberWJfCzehRstuTvqXCBqDTvqhojI+LJWwcSy
	tK3VLBorsUea3JcTGdAicoljaxtcFeo1KMlXV0N0p5zZGisdPpvDXGXkpyVZaQ6BQjVeWUltkt2OB
	x1zGsoGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexUb-000000058wJ-0Bhd;
	Sat, 19 Dec 2026 16:41:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexUE-000000058qX-2CVj
	for linux-i3c@lists.infradead.org;
	Sat, 19 Dec 2026 16:40:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1F47443BAF;
	Sat, 19 Dec 2026 16:40:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2BD31F000DE;
	Sat, 19 Dec 2026 16:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698445;
	bh=SiD0x0c3mtxx7aQYPbZA3aEkrW4nLN43/6EFcbLkhmc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LS7QVoPX+FJWafyI9InBlTjyzGQJ+XERgPIudEG65zh4wY9Wh7A+60V0dB7Df4N7o
	 WsIB1bS7Hn8FHJc53KpIPhB0Tamro4a7wmAub925+YTN5qMDTgtf04cwzA7D6kZBmL
	 3dpoaaB2ISenLyn67qRKE3kdMj+qfspPNNHAeUo6jmqGBdNjavlr14cbOXCTVHI5oY
	 4b6nyVpEnTHp4q3bUHq8YgnSFyGcELijUD4YESBzHPrFPdn86oKNHVsQKL7Yg3K4Kl
	 qFwdSBEX+Rm3Gkxt5Qzl2SOkbvb2QW2/5mtYADXI7tFB34z3maz2f6Jd0lqCvB5y6c
	 4qLwZCJQFuZYw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C6339D0C2D;
	Sat, 19 Dec 2026 16:40:44 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH net-next v3 0/3] net: mctp: i3c: fix bus removal and
 driver
 unbind races
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179769844339.2390732.6189941665168970593.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 16:40:43 +0000
References: <20261214-net-mctp-i3c-v3-0-1a2e037c7a35@microsoft.com>
In-Reply-To: <20261214-net-mctp-i3c-v3-0-1a2e037c7a35@microsoft.com>
To: Felix Marti <felixmarti@microsoft.com>
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, samagazaryan@google.com, Frank.Li@nxp.com,
 alexandre.belloni@bootlin.com, linux-i3c@lists.infradead.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 14 Dec 2026 22:56:20 +0100 you wrote:
> Three fixes for mctp-i3c device and bus removal, on top of Sam
> Agazaryan's 9e50f59f80d8 ("net: mctp: i3c: fix deadlock on device
> removal") and Guangshuo Li's 5a3f240e32b2 ("mctp: i3c: Fix potential
> thread leak on registration failure") in net-next.
> 
> Patch 1 reads the i3c drvdata in mctp_i3c_remove() under busdevs_lock,
> so a concurrent bus remove notify cannot free mi between the check and
> its use.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/3] net: mctp: i3c: read drvdata under busdevs_lock in mctp_i3c_remove()
    https://git.kernel.org/netdev/net-next/c/3282dbe6cac4
  - [net-next,v3,2/3] net: mctp: i3c: don't deadlock bus removal against a pending TX
    https://git.kernel.org/netdev/net-next/c/e28d07dad861
  - [net-next,v3,3/3] net: mctp: i3c: don't free mi while the TX thread is still unlocking it
    https://git.kernel.org/netdev/net-next/c/3843051fbfc0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

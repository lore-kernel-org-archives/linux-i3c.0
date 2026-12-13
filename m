Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9136E606A31A
	for <linux-i3c@archiver.kernel.org>; Sun, 13 Dec 2026 02:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QqJjUVX1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aEy1S+RF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=mi2UAVX3sv3mo0jyt+pGukqv1tXDCWXR8tN64Q4KlTE=; b=QqJjUVX13gdh5/W8ZYC1NwUWu5
	9HpL4OL814quph5NCZyWnxtuSs8ZU6loyGwYIGB87rG4lq2azXMG3LQegTidxU93chZSKdfwoK18G
	erstfVmlzJobgwBlsF+NyylV+99wjhT/YpQyXGpjJVjsrSh3EJrBYzPR6BpMHp+QZdm/o70lZUdvo
	VBTuTUJ45pk03IwIRnKnhng+SejF6fx2dOz3AJ9KzSkyhjSPKm2ljBEJmxwkwlH1EQ+Og1yKmWPPA
	zKdzQ0pQIlD6X6dg9gityrqb0y9XysPGygU4H9lcKZ8hypnqkIfd7peJ8FJ7l4wzwkDjsc4fYi4zT
	DuVceaHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcZ47-00000003sZU-1OSw;
	Sun, 13 Dec 2026 02:11:55 +0000
Received: from mail-dl1-x1245.google.com ([2607:f8b0:4864:20::1245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcZ44-00000003sZ9-1MMt
	for linux-i3c@lists.infradead.org;
	Sun, 13 Dec 2026 02:11:53 +0000
Received: by mail-dl1-x1245.google.com with SMTP id a92af1059eb24-1b6202bd000so3333752c88.0
        for <linux-i3c@lists.infradead.org>; Sat, 12 Dec 2026 18:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797127910; x=1797732710; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rYkawVBC7Gg1A2NpHhQ4GYrYgPo2Oaex1zRAH/J51Nc=;
        b=aEy1S+RFG12cVuy9Kj8AzBqygNNc9MPTnLwTG8dxI5CfjUhsbD95JjHD1vU5nLzkkO
         l9MDZXXRI+apB6QbLXyBj5WmkunieDP2dXslyEag2/K0656UfN/xrpMso3lH2atoEM9I
         BgNNtJIP7VCtOqBuPpTzOszxuUE5/FTsR3CWreb9PFQnNceU84XN0e0W3Mhwx8ghaq1e
         q9d1GbKXlKIX2lcZqDa1Ah4VbQ/QxbNzeayWpRcNQShcFYQTAFN8jkXs3tik/i4u11zn
         8APFNied71gUNIELhEz6/solp8BBAYh37gJoRjJrSzFR0eacY87pdmYCEKButL4W0TI4
         cECg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797127910; x=1797732710;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rYkawVBC7Gg1A2NpHhQ4GYrYgPo2Oaex1zRAH/J51Nc=;
        b=fLbWpyz3nmpOqQ4bRjpIMQdWbD+iVXK0gT6rzzXB/dhqYMgXHHq4JJbIUsozHoPwcc
         Da+gD2k/amw3W9Tb2yPeKmP7poe8TAWVkaPVN6XN6oB/+fxdJSgrCgemWMlzfDq48lXK
         uCSqasFVHUnxwojAHkkD/Ff1dxsq2RCFOFmZVHpH0ZD6GnR9xMtX/Txm1v/SfQ9/wzYr
         kSENvhSXAa7k5Aw62uL4YpGMuG/Zh0iOxG4V/Qt9F7loFI/KNXRheji0v9GhlEm9nZNd
         ngieKK7KkFMAh53r2m1e3lJJQ064Pa8EMqDztES+Z726rE0RNhSvqCfnt1QW9d35BmJu
         WRlA==
X-Forwarded-Encrypted: i=1; AL+hErE17scJI+DJYbtYv7LxbZXNstA/OtKIPvAEsIZ5SjX2cYqBMVebSAFUkjDwjXy1vraQ5ByIg5k6HpQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z8YS5B5gFReeVJsa7+ZYkMpAFjEq4QQjygXqg+WZl5YqCPRWwrx
	3Subx5ZCJImO6IagyJ9pwW3KuqBYXN4O+/OujiWBRomAJzT48wesWru9Fz5NhIH0nGlpn2jIluf
	lxuNQwQIMm/sFTslymdnHLwUzKnrFCQ==
X-Received: from dlgt33-n1.prod.google.com ([2002:a05:701a:cbe1:10b0:1b5:df10:111c])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b053:10b0:1b2:649d:dc23 with SMTP id a92af1059eb24-1b625341cd0mr1669257c88.35.1797127910264;
 Sat, 12 Dec 2026 18:11:50 -0800 (PST)
Date: Sun, 13 Dec 2026 02:11:45 +0000
In-Reply-To: <20261212-net-mctp-i3c-v1-0-f91e4d7962de@microsoft.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212-net-mctp-i3c-v1-0-f91e4d7962de@microsoft.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261213021145.3409452-1-samagazaryan@google.com>
Subject: Re: [PATCH net 0/4] net: mctp: i3c: fix locking deadlocks and
 device/bus teardown races
From: Sam Agazaryan <samagazaryan@google.com>
To: Felix Marti <felixmarti@microsoft.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Frank Li <Frank.Li@nxp.com>, Leo Yang <leo.yang.sy0@gmail.com>, 
	Bart Van Assche <bvanassche@acm.org>, netdev@vger.kernel.org, linux-i3c@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_181152_361741_135DD225 
X-CRM114-Status: UNSURE (   6.10  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Felix,

Just a heads-up that patch 2/4 overlaps with a fix I sent earlier this
week for the same mi->lock vs IBI drain deadlock [1]. It has
Reviewed-by tags from Matt and Frank and is waiting in netdev's queue.

Patches 1/4, 3/4, and 4/4 address separate issues, so if that patch
lands first it should be straightforward to drop 2/4 and rebase the
rest on top (or follow whichever sequencing the maintainers prefer).

Thanks,
Sam

[1] https://lore.kernel.org/all/20261208075450.3594767-1-samagazaryan@google.com/

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

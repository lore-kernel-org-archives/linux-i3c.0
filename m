Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BED5606A683
	for <linux-i3c@archiver.kernel.org>; Thu, 31 Dec 2026 20:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hsxlg3Sn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYWuAAQ+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Date:Message-Id:
	References:In-Reply-To:From:Subject:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Bs5ynfkJNVWpurUxRNc15WQdCv9UEQGiBu/7eSaOThY=; b=Hsxlg3Sn+oq0EeF2/Lv+0H8SL0
	YVs8Er4CwRuQ8K//vItMiTKCHdKx7EDyNrRf4bFNn/f98PfZO7IXjE/6UbU721+3clXLkWfw6tZ13
	QILnAzBwLsNJRBRnmugKqsqmq9bis2sS+vhD7/Ueb/BvogHXHujrnXYYC8P/T203M9hRKAaywuuku
	4Ls7Tbc54Awci8rfJQzo/btpV8RZepNZbMVt1hjFlr6/9riOoy6ixGZuNZGwfX++z0nXlhBeXSFT3
	kKAvy5bE8EhCFvnNxZd+Iljyp059kYvP0DKjFriYkjLxRFr/t54PQ6ULlgLQF15m0JWcEJqYA2LBF
	vrOOB6Dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMii-00000000VJo-0HMp;
	Thu, 31 Dec 2026 20:25:56 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMif-00000000VJO-3yiF
	for linux-i3c@lists.infradead.org;
	Thu, 31 Dec 2026 20:25:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1B5CC601EB;
	Thu, 31 Dec 2026 20:25:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5F561F000CA;
	Thu, 31 Dec 2026 20:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798748752;
	bh=Wdqnj/WXH+PmoiXYHqcNEaKQe4Pi94AiFdel/YQkxf0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=kYWuAAQ+W+QKNhKijLRKdCoegpVbj68iSodvfmPJsqQdT/ye1oUQSoit7wLLjqc/Y
	 q7U9pChI+amll8HFnKp6MgGsLQ61p8V2WhSWNAK320cqd2uw9MDre5m0NJydD1HC+F
	 0y9d9YRPpX7ATN91Q3QiAZN4TTzeZiaD+XLCHgguv5VKgbLJBjR/QuApIEcD26NucD
	 J70kwJ6eOZnJli8HH1vjvgZe/JwdtzYCHuIrFgSa8tOO93mVr+kY5pxQsKDy9+a9sW
	 ZkmnoajHBBcRKpBAsLAhhc2Wj57IZClzsxpOii6t3s5vrj3Tz2iY/g6jcVUK4FHNns
	 Si+hUhxG+oqKw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id BBFED3808211;
	Thu, 31 Dec 2026 20:25:52 +0000 (UTC)
Subject: Re: [GIT PULL] I3C changes for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <202612311832425cafce36@mail.local>
References: <202612311832425cafce36@mail.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <202612311832425cafce36@mail.local>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/i3c/linux.git tags/i3c/for-7.5
X-PR-Tracked-Commit-Id: 8704e453a7451fd290345f9f3e0f53cfbf638718
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c821b8b3686e732f8211c0edbc1a110b5397066d
Message-Id: <179874875164.4172569.990373375146560003.pr-tracker-bot@kernel.org>
Date: Thu, 31 Dec 2026 20:25:51 +0000
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pull request you sent on Thu, 31 Dec 2026 19:32:42 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/i3c/linux.git tags/i3c/for-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c821b8b3686e732f8211c0edbc1a110b5397066d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

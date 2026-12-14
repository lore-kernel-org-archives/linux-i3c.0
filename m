Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4A660A3814
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xeWo9gQW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrfN/8Cg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+C09HOqUiQX0GFKYX8K5i2Vu2r4FJD5fqLquwLpE664=; b=xeWo9gQWh1wvEDMsgr+hpNoSXK
	0gRTuVEk7uuntCskgYPRZilMA8dWaepDZEGYEBq9j1xwJIY6Ou5pkPqjRtYMEC+Iiy/3ok2rT3d2L
	/4e1kn5EwZkanPeuiT4ANCGpSgdWksnn0ayO2+cRiZD9T1t1zUOZIG+UL0LtTNDrVAoCTqP49gfAe
	B7WM+1eM5M1tM5yvpwlUZtlWWF+8Wyp5HgQA6voOwYqN5shG6e5CzQ64sWK3oGDe3o2J6qTQD09Jq
	YHm6SW3YaZvTP1KJJ/gc+XbbRNL7c8tfOTIba4UNmKL0wULWs82IosQ+ABwaPB+FsGvvWphH0od6n
	+szpKW2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22D-00000006nko-0dwc;
	Mon, 14 Dec 2026 09:07:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22B-00000006nkG-2Qdf
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 09:07:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 092A8421EF;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9BF1F01563;
	Mon, 14 Dec 2026 09:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239270;
	bh=RXVFsMRzvMLcWsxFKlxUzFhCf36cj3MzBCpdJAaDWLc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WrfN/8CgYppMnEo+RfUatVFU2ZzGBTgY/n9FbjzLnqpx7Xm8xurKdcOrt6NqLrBSA
	 9LNd6I9b8/+wtHEeL3DqQHOVVZ6VohO1qSi9xQlyfFqqXZh1u7IZc0pWdjMBlEGKgZ
	 nhD8LzP1C2GUVZS0Fo0qZy95vdtC5etPwGfYFvZfZm6sqXrP04a9+E6CHV0NvXR0u6
	 KAvUrB4lZ+IG0l14E4i04dyOygawmvjQ4tAGXPyjK4/QhqoIaLILCLUQIx/dKcnee4
	 2C+xKo7f/fNi7W1NQcFLuvXlLZ+9M6d3+mCksBGQUU6qBI3XMTa7o0o2JruXtzz8Hk
	 grzcR7hCO342Q==
Date: Mon, 14 Dec 2026 10:07:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Subject: Re: [PATCH] i3c: master: svc: initialize locks before requesting the
 IRQ
Message-ID: <20261214-psychedelic-serious-vicugna-586738@quoll>
References: <20261214082936.2497467-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214082936.2497467-1-yuanfuxie@stu.pku.edu.cn>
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


On Mon, 14 Dec 2026 16:29:36 +0800, Yuanfu Xie wrote:
> svc_i3c_master_probe() requests the controller interrupt before it
> initializes master->xferqueue.lock and the IBI slot bookkeeping.  A
> leftover SLVSTART interrupt from the bootloader, or an IBI from a slave,
> delivered in that window reaches svc_i3c_master_ibi_isr(), which locks
> the zeroed xferqueue spinlock (the IBI bookkeeping is initialized later
> as well).
> 
> Initialize the queue, locks and IBI slots before devm_request_irq().
> 
> Fixes: dd3c52846d59 ("i3c: master: svc: Add Silvaco I3C master driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Compile-tested on v7.3 (c03c1a14507d) with the default and W=1
> configurations: no new warnings.  The patch applies cleanly to
> v7.4-rc6 (292ac9b693fa).  Not runtime-tested: reaching the interrupt
> window needs a Silvaco I3C controller described in a device tree, which
> this x86 test environment does not have.
> 
>  drivers/i3c/master/svc-i3c-master.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

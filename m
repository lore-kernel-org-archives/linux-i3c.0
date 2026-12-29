Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E387606A685
	for <linux-i3c@archiver.kernel.org>; Tue, 29 Dec 2026 23:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hhi9gGjb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KH0uXZBd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=GkuJk5lfAiCCAiJ8pvQWU7y3NJyM6/sUPhfOvjrcu98=; b=hhi9gGjbZ+9rEi7JTBoBysUwHa
	4pw0aI8p9TPlJ4Slgdxf5bacMQ4yteyOgsLDaSbEK2wHUGAyMMKo+f3yi7ZOeF2EQ9yeua+YZUkGK
	2TBJTg4ABK8neO6GyBRmN52LaUYUI9waIIVfFucRYOuZqGxRC3xDBaWJCmqBdQ4BU9v7uSeZk8kNd
	J7ywcVBlAl8oGWNaPxQfd3j6pevaQIDywd/Qt9tDeawZi8MOAoG8UMQjhqgZXJWHNj/7sWfjyiARv
	q6yRgn0P8jodga/f+N5qbAaMtUgNJZbim8a4KDCbIW1eSbIFKdf9ryCt4DfwfORO3LOM7sKPrbxNl
	vrcxwdzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigUN-00000004l28-3LcC;
	Tue, 29 Dec 2026 23:20:19 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xigUL-00000004l1T-1LYe
	for linux-i3c@lists.infradead.org;
	Tue, 29 Dec 2026 23:20:18 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-38aae88a7b5so21457138eec.1
        for <linux-i3c@lists.infradead.org>; Tue, 29 Dec 2026 15:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798586416; x=1799191216; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OZ5qdSUlQW1i9jmBbfHqo8IhtX+/msu9OBuB3p68cEo=;
        b=KH0uXZBdfP23r3/nUYTpV7Q2EssXD8jlZuuVzwJfNY9XcunZ4kFw72z7/zgQJRkSaN
         0M2k639ik93NhzwTBArO6Ru0y9wCINLI70sOQfPUizFzBWXgwwwCdqCnGNP4zpxm31LC
         XWLJV0WEezEghx1jg0UUzSYnXunTnV/DehShGrN98PMoAmDJdp1LngxFENTfWmzcxl3T
         2uY/RDV7umaYGOlQ4BOf8IiGR2QQZZKcafE3d/zhi2D8QBDOPQTsPNORO54rjB4oDnPI
         +qUR/dPIxTYNLduw5sNWejBwvXXHmH945ChmDsX9NnR/5dRdCOQpGfdjtln50ynu5fY7
         unOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586416; x=1799191216;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZ5qdSUlQW1i9jmBbfHqo8IhtX+/msu9OBuB3p68cEo=;
        b=qvMLl4NTvQd6Vj+bNuIJcb1WqikI24X1WWL78WXZM+iyjUohQjF6Kbm3gcwNsl3+rY
         zNcaItj3J+bIIpwDlp2E8My08nuD7IDxW/zyg/iIUcDHyfmTMXP2qDpDMAKgrgqYqNoM
         AmBB+8fy60Fh8PLblTIyqF89niVKNe2goTd6QhIFQs9Q8Ptb9NiIjBzPc1u9dos4Bcrm
         +UWFVeVrT3z/eV8zMJ4jTvjKqKKiyh0FbpVX+aBU8zgEuAiO/1Wtz123OlC/34iK2385
         8soogflue9eFb48Mxq2/p/GT8ICpDsKyGz66MO9g/tCUSLUDnvHXlHP2UdOfD/LVCA+K
         L5jw==
X-Forwarded-Encrypted: i=1; AL+hErE4hj6X6JKLs9PnR+kq8QRKjh6SA/bllvZ+7N7MlBy8bytpGsEK5hzLjp/iqYEYAdOt4KHbBDH4wT0=@lists.infradead.org
X-Gm-Message-State: AB4q+uFd4wIvn9syxaEz1iuLm3lWFewnalYkX6gLQX7cKjc02mLl4Gsr
	2/hfS0sC/UaI59blGgY5OIVME7x/gwsLpJI9QpYeUGM2OBYJIXm3/rFVToMq7PFbhMrrx9hMUCb
	OgwSM/n7wl4vrmAIVp/XVE4NHfI3YNQ==
X-Received: from dycrm8.prod.google.com ([2002:a05:693c:2a08:b0:383:9b3f:7909])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:3c04:b0:38d:5778:aa58 with SMTP id 5a478bee46e88-38d5778b581mr9817704eec.18.1798586415696;
 Tue, 29 Dec 2026 15:20:15 -0800 (PST)
Date: Tue, 29 Dec 2026 23:20:14 +0000
In-Reply-To: <d7025dad-33d1-4fc1-ad1c-70c2c1156f3a@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261221211120.3778774-1-samagazaryan@google.com> <d7025dad-33d1-4fc1-ad1c-70c2c1156f3a@intel.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229232014.1873647-1-samagazaryan@google.com>
Subject: Re: [PATCH v3 0/4] i3c: master: Fix IBI teardown when DAA re-adds a device
From: Sam Agazaryan <samagazaryan@google.com>
To: Adrian Hunter <adrian.hunter@intel.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Jeremy Kerr <jk@codeconstruct.com.au>, Joel Stanley <joel@jms.id.au>, 
	Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Felix Marti <felixmarti@microsoft.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_152017_399314_A300B01D 
X-CRM114-Status: GOOD (  20.35  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 07:56:38PM +0200, Adrian Hunter wrote:
> Hi Sam
>
> Thanks for working on this. Rather than making the teardown safe, could
> we avoid it altogether by keeping olddev?
>
> The idea is to keep olddev and free newdev instead. SETNEWDA moves the
> device back to its old address as it does now, and then newdev is
> detached and freed. olddev's i3c_device, IBI info, workqueue, pool and
> controller state are never touched. If SETNEWDA fails, olddev is
> reattached at the DAA-assigned address instead.

Hi Adrian,

Agreed on keeping olddev and discarding newdev avoids the teardown, at
least this way we don't need to worry about stale device pointers, and
all the other overhead.

I think patches 1 through 3 still stand on their own alongside this
change. Patch 1 fixes an independent slot leak in dw-i3c-master on
oversized payloads, and patches 2 and 3 still protect
i3c_dev_free_ibi_locked() on driver unbind when a target is unresponsive
and i3c_dev_disable_ibi_locked() fails, leaving queued IBI work holding
slots when ops->free_ibi() frees the pool. So for v4, keeping patches 1
through 3 and replacing patch 4 with the keep-olddev approach looks like
a good combination.

For the keep-olddev patch itself:

- On the normal SETNEWDA success path, detach and free newdev and send
  ENEC again if olddev has IBIs enabled so controllers that auto-DISEC
  at the temporary address re-enable target events.
- On the rare SETNEWDA failure path, disable IBIs at the controller
  level before reattaching olddev at the DAA-assigned address and
  re-enable them afterwards, with a small fix in dw-i3c-master to keep
  devs[].ibi_dev aligned when data->index moves.

Thinking about the future too, what about taking this a step further
along the lines of your point 6 and having controllers pass PID, BCR,
and DCR straight up from DAA so the core could identify an existing
device without allocating a temporary newdev at all?

Looking at the drivers the DAT-based controllers like mipi-i3c-hci and
dw-i3c-master still need a DAT entry for the DAA-assigned address to
issue directed SETNEWDA and extending the DAA-to-core interface would
touch every controller driver.

Keeping the current do_daa() interface for v4 and leaving PID/BCR/DCR
reporting as a separate follow-up seems cleaner to me, and that way we
can eventually do away with allocating a new device altogether if simply
reattaching.

Does this plan for v4 sound reasonable to you and Frank?

Thanks,
Sam

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

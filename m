Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A8F606A31A
	for <linux-i3c@archiver.kernel.org>; Tue, 22 Dec 2026 19:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YVtzbxsU;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HKMLkgmG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=rgg8ckhKedxBOQgAxaO57BUtBryYHA7U5CLTxyAz8OU=; b=YVtzbxsU5QxwgKZI+yS8W43MUK
	oOsAln7e6qBu0ufoIGYtRPJ/vs/9nIYKwssWCgFfD3yQ+PPpXfISJNc97PPu2oI3WFB/l01Caheei
	12HyHfH21I06XZDxCdPb8L/fIEiWawrDNjfZy+SOMjvFpNR5N8bkAy0+36uVOnJ7ESaQbGqem/UeL
	OsuNbP88pHDLWhYw/hJ6UMKGaDE2uh72Z5Bhyeyrv+mhhJ0wJf/5lZFWJa69yrJ0UGpGKlN2+EyC/
	ql20ttOYPadNkOQ8ZEas9jAvZhr24AU/qLLrKW+VuFLScKEVBA7XYcyACQIuFHrDCXm6JgwN35hZu
	VeOfofqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5cH-0000000BNaO-2AGy;
	Tue, 22 Dec 2026 19:33:45 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5cE-0000000BNZh-2Hfp
	for linux-i3c@lists.infradead.org;
	Tue, 22 Dec 2026 19:33:43 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-38aac41160eso2571184eec.1
        for <linux-i3c@lists.infradead.org>; Tue, 22 Dec 2026 11:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797968021; x=1798572821; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irEGnltH+ayZBDwjTDP71/PzbPBEjqXLCKb6X1sx7Gk=;
        b=HKMLkgmG/bYDz7Un4xCveHAiDkFT+0no0rI6am2ocY5c7tExRy8BM5Q/TDinLVVF3r
         gh2t9u0XZDK9XJvKe0tlRPJBO1+NFSiQRwJrothFP3hJ4M6xfc38MXFOpqdnwkCY+wZb
         mG8MojoviXQb79740TS9scrkeXfdDB+kYPLxTEOMitHCz+QVXzqpOke17JtY9uAxlovw
         kWL11ZEG51Doz44NPiEuPCOHHA8Zu/pGMQKcryCW3mXSkuGfiQnChmC3OHcqbIz5PMBy
         Euq+beHQzPGfvjqJSOx2PlzDK/Cv5PUkHl/hawMpyoHPNuGezDLFa50A4d36xvR6x6fq
         qdMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797968021; x=1798572821;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=irEGnltH+ayZBDwjTDP71/PzbPBEjqXLCKb6X1sx7Gk=;
        b=VeGwArQphfgHzAsPgZO3Xrvl2hmaz66UFZxMKvVOVc6Y0vIhF77MEH+B627s052945
         2DFaYO/9yPSnaDN7Uo/exjIrwVUIlALGpJhvaSvzAMLPJc2B5INURDFrA/JYo6FNYh0A
         FKsfnW92iWsfnTJ+lIgHHVT4m2FXyJz7wmK1EXGJ5UtodOGCttSdRng+9F2AkOC1WC5U
         qi1oXFIBzgy0sy+oMtgI84HoY2u6/mCImhRoV36OPuolTVhrwUw2ehCiITP6hMamQxxh
         qjMghutHoWTO3pa4gPSyiZZcheSqULlxRPelo3OLGY9ABsz7gzuWdYHns8xjeXtzRIIc
         Wq0g==
X-Forwarded-Encrypted: i=1; AL+hErGiIspdPYDrB2qlN5N41q+QXtJBsER79xO6/sFEx+RDWjtbzEIqflIyOXQSGCgcLepAXUTHdwvP92o=@lists.infradead.org
X-Gm-Message-State: AB4q+uGNdxIG9VmJZEHrWseZOPZst9+3qeWlBVLv86zerGAP0KD1dm7S
	621nr/Z0zg4ZXq1gxfP4Z/82Z213Lo/x8yV2mXz/d1bXHYQtPS6NLicFAvP0x9+/HJwFNBqj0Ef
	zw73XjHxGX8EVSkMN4AI4M9y1t3TxoQ==
X-Received: from dyay28.prod.google.com ([2002:a05:693c:62dc:b0:38a:cb0d:7265])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:e686:b0:382:61d0:f375 with SMTP id 5a478bee46e88-38b18205cbfmr4461064eec.7.1797968020341;
 Tue, 22 Dec 2026 11:33:40 -0800 (PST)
Date: Tue, 22 Dec 2026 19:33:36 +0000
In-Reply-To: <ea70ce08-d80c-4aea-ad95-74d2b4e448d5@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261221213552.3823273-1-samagazaryan@google.com> <ea70ce08-d80c-4aea-ad95-74d2b4e448d5@intel.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222193336.3070284-1-samagazaryan@google.com>
Subject: Re: i3c: IBI handlers and system suspend
From: Sam Agazaryan <samagazaryan@google.com>
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-i3c@lists.infradead.org, 
	Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_113342_616563_D26348BA 
X-CRM114-Status: GOOD (  20.66  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 09:32:41AM +0200, Adrian Hunter wrote:
> Hot-Join WQ was made freezable to avoid creating devices while
> suspending.  It is an issue I3C core has to deal with.
>
> IBIs are a bit different.  I3C device suspend/resume is also
> handled by the I3C device driver.  I do not have enough information
> about what I3C device drivers might actually need.
>
> Perhaps an I3C device driver needs to receive IBIs up until
> its suspend callback.  It then puts the I3C device into a
> low power state that no longer permits IBIs.  So then there
> is no problem.
>
> Alternatively, there could be drivers that would like IBIs
> to be disabled.
>
> Or drivers that would be fine with a freezable workqueue.
>
> Is there a one-size-fits-all solution?  Or perhaps I3C
> device drivers should tell the I3C core what they want?
> Or the I3C core just provides helpers, and it is up to
> I3C device drivers to use what they want?

That makes sense, thanks for the context. I guess in that case I don't
see a one size fits all solution either, since each option conflicts
with at least one of those driver needs:

- WQ_FREEZABLE freezes IBI handlers before client suspend callbacks run,
  so a driver cannot keep handling IBIs up until .suspend() or call
  i3c_device_disable_ibi() there. Using .prepare() avoids the deadlock,
  but runs before userspace is frozen and is an easy trap for drivers
  following the usual .suspend() pattern.
- A core helper called from controller suspend to stop and flush IBIs
  would send DISEC to targets whose client driver may have already put
  them into a low-power state, and still does not hold early-resume
  wakeup IBIs until devices have resumed.
- Rejecting transfers in a suspended controller protects the hardware,
  but does not stop an IBI handler from running at an unexpected point
  during suspend or early resume.

That being said, I guess leaving the IBI workqueues non-freezable for
now and letting client drivers own their suspend policy makes the most
sense. If an in-tree I3C device driver later needs wakeup IBIs held
across suspend or another opt-in policy, we can add a flag or core
helper with a real user in mind.

Thanks,
Sam

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

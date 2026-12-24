Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E60606A31F
	for <linux-i3c@archiver.kernel.org>; Thu, 24 Dec 2026 01:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C4TwyUwt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AZgIgfgt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=CY50bNiKL2wOKNX32CZGYjtk4F/LRlWe+1yCdkghBrA=; b=C4TwyUwtaDks1z9E/ATqrOqoWm
	ghkJcop+CMZthsX8iY+19r5Q67B9ZjETWza2EcFar7hyZGGqi8278WcEW31H5aNV5u7bqfjYYoSjT
	6WPQ4KTfafz5gSoBn4JNEsE8sIx8BQli0WMApJYDebfcNmbu3Ww/IMF7PBs9LaZm/hh432gv0AS75
	0R0X5lHEt+AuurWhtstnVRwBCwF5hUk89SWMD8nPajDvGPUsP/E/0qKcTo+2IKalQ1HcLztwki9Ri
	t0hvwcbqDw7oOWcAK6rPzjUKEhIcxzNu7HYoYIPmGpLkV3rvatC7lM6hQekucuRLNqQhkqMrv9IX+
	xerB4OUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXJb-0000000EFon-1E7B;
	Thu, 24 Dec 2026 01:08:19 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXJZ-0000000EFoP-0O5V
	for linux-i3c@lists.infradead.org;
	Thu, 24 Dec 2026 01:08:18 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-38aad61c18cso7912654eec.0
        for <linux-i3c@lists.infradead.org>; Wed, 23 Dec 2026 17:08:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798074495; x=1798679295; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmnYEY6hntGW0AK6/HW5r/upAR6szGdyEjCfigAVXOw=;
        b=AZgIgfgtpesSo7bEFkRPIAx+iTNtgHHoSRsTf595x4L1qpNKODo59X5taXFwBde1vq
         0U0e+tMaQa1+28BEOtamQqOEcVTWb7ShbUwfLHYimHmEAbKWjjRLD89VmTyeqOBNF6p5
         4TiHURLWGw17/IWaHXJ4992ohYrvRE+hyPng19BWrt+L74Nuk4fniumBpq8K+guNAxEb
         53NOpBwh7IjMe6ujj3E9viGgcwMkuucBncabChRUN8IgszwSUnL9yl17mwf+dnavQgOa
         sOl5ifwxrDr6JR5vn+BlJXzLCA1PRbRZgTbnjgpg2zHfnhxwB+/ndk8EUBL0BDGn+DRl
         UL5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074495; x=1798679295;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmnYEY6hntGW0AK6/HW5r/upAR6szGdyEjCfigAVXOw=;
        b=Zo4SiOKJx34GhnmszIbaNB5lcOMhj9Lw1ix9KcrCYS1YsgvjlwI2Of2TlM6XxJCNgZ
         toFVgW/rqS80QX0e65L+LVWYeQVsmrkzpSa5e1JDuENi8uXcLvlihPWnURcyqQuJm6Io
         tb+CKdIxN2BS2cLByfwVZfb5frYjhDwuKfHqtHr0VUbZjU+odUEsSQc9BD0HT3jDY9AO
         kT2Si4/WM0vQTyGf/j7jYx+b+GUOIOsErKJ8RL57FldcbdTSxLGPZUvNBGDJMNJAxUeV
         5aHvu9NrKvsAfL2LdZ2e60RWf5jfu0N2VHAWXMYKGrZZrLXASiUWXnBmTZv/tjjA44P1
         YMVQ==
X-Forwarded-Encrypted: i=1; AL+hErGwWXIPewXEXSNKijzu35VDP6aI7ESS3jxIGZJKoOOFvjwGSLpujrjSD8Fi00q4gm9KMLixC/EFpVA=@lists.infradead.org
X-Gm-Message-State: AB4q+uGkM7zA+52Tg3pCh4/hjhYj7K9mGtEdkHk1lV9Li8uQlWjnQ6rs
	dNLuErB1nHUTLpaiO2gwbYOU6R7CAact+YGZPQlg15T8IdDx8c/a4umJdrHAOwWPtF7wF4JAmg6
	AcSpd/0phjJMvnxwn1nNoTijNL4TuKA==
X-Received: from dyjh33.prod.google.com ([2002:a05:7300:5621:b0:389:abb2:79e9])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6c2b:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38b27aa668cmr10278154eec.26.1798074494699;
 Wed, 23 Dec 2026 17:08:14 -0800 (PST)
Date: Thu, 24 Dec 2026 01:08:12 +0000
In-Reply-To: <1683226e-43ff-49b0-b93e-0c44a45c3b3d@acm.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261221213552.3823273-1-samagazaryan@google.com>
 <ea70ce08-d80c-4aea-ad95-74d2b4e448d5@intel.com> <20261222193336.3070284-1-samagazaryan@google.com>
 <1683226e-43ff-49b0-b93e-0c44a45c3b3d@acm.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224010812.2222559-1-samagazaryan@google.com>
Subject: Re: i3c: IBI handlers and system suspend
From: Sam Agazaryan <samagazaryan@google.com>
To: Bart Van Assche <bvanassche@acm.org>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	linux-i3c@lists.infradead.org, Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_170817_135504_F0CF2360 
X-CRM114-Status: GOOD (  10.84  )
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
X-Spam-Status: No, score=-8.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 06:35:31AM -0800, Bart Van Assche wrote:
> Recommendation
> --------------
>
> Even if Part A waits for your v3 series, I think B1
> (i3c_mark_master_suspended() / i3c_mark_master_resumed()) is worth doing
> either way, along with fixing svc_i3c_master_enqueue_xfer()'s early
> return and dw_i3c_master_runtime_suspend()'s missing synchronize_irq().
> That closes the real suspended-hardware-access bug for all callers.
>
> For Part A, once v3 lands:
> - If everyone is comfortable forbidding i3c_device_disable_ibi() in
>   dev_pm_ops callbacks (no in-tree driver does it today), A1 is by far
>   the simplest -- with an opt-out flag (A2) only if a real driver later
>   needs IBIs during .suspend(), plus checking the 100 ms wakeup hold.
> - If i3c_device_disable_ibi() should remain allowed in .suspend() while
>   still supporting wakeup IBIs, A3 (pause/defer) is the only option that
>   covers all cases cleanly, at the cost of extra core/PM-domain
>   complexity.

Thanks for the corrections, Bart, especially on the
pm_runtime_force_suspend() RPM_ACTIVE bypass and dpm_prepare() running
after freeze_workqueues_begin().

Splitting this into B1 for controller protection and Part A for IBI
handler execution makes sense. Adrian, how does Bart's split look to
you? In particular, does B1 look like the right common piece on the
controller side, and for Part A do you lean toward A1, A3, or still
leaving IBI suspend handling to client drivers and helpers?

Happy to work on B1 and the svc and dw fixes, and follow up on Part A
once v3 lands and we align on direction.

Thanks,
Sam

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

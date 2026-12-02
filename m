Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A7C606A33C
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 02:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wbX0Xj3E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cQ9PB3tA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	Mime-Version:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=K4H+fRGVLrhwkMp6GnE053Uscb07JCgsWqNcmKGXI4c=; b=wbX0Xj3EimV2VvUttzg0EnHY/i
	lgFGMrmXQ2ypZQMhruMHWaCJeBBA6mRygQ7wmz3J5Ps5tDANlsEGYY1l0VpXaphLfKkYWaYt3bKcN
	VHsddNEsuVbomT5MYQdltDE5xUu3CGs18iINyA51LIQKIPVqfmHadiqs9gcd0OSWO3x7R9JazRl3L
	+5I/ps0FRdA/p3Hsd9WBLG9LOp6pwHKJSYmkJqVD3ySCjinpkp3KFdE4MVr6g7qN8p7iKlnTF38iQ
	uZRPP9NLCRiy8zKbLYGUyi50QIDxqEujqLi6JDHooTsmGj1Wd9fZGJC5MTsvbzZo10QtlWwfGx3Xu
	+3s8ryVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYa1x-00000009xJC-3bpe;
	Wed, 02 Dec 2026 02:25:13 +0000
Received: from mail-dl1-x1247.google.com ([2607:f8b0:4864:20::1247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYa1v-00000009xIh-2U4m
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 02:25:13 +0000
Received: by mail-dl1-x1247.google.com with SMTP id a92af1059eb24-1b5bbce6a34so1616072c88.1
        for <linux-i3c@lists.infradead.org>; Tue, 01 Dec 2026 18:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796178310; x=1796783110; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXAtIdKWRWifFz5CZd5Lwca0KJFLSLOLyAaaBzpPhLU=;
        b=cQ9PB3tASu+PW90qzEPu8YUH0StCupBIS7Kf3FVKCNPpubL74VLuO2ZxX07tEeW1Rp
         RvgRKFUWmQK9jGyQ4c6FlmXVM7IT94qmH9NwNLMNVtLJ5aTvwC1X5VKcvA/bhK69bCfY
         tZdQnsi9fDY2tq78q/7Obv9xOW2eo+H4LMwHZoL3lu6LMQHSHCl+G49trhmlVawXuFje
         wMZrB/CSTOsePW21RTBClFg5QDN7D1OpZllSO9zPyyNvgUsUc95whn9yYbh+R9ETlrL1
         pp2lkVoHmsd8Y8A9sA3owFgrsi54Je/wcKxBtd44hTp8w7SpzGs6CJ36Pz4Kv+qSPbEI
         17yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796178310; x=1796783110;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jXAtIdKWRWifFz5CZd5Lwca0KJFLSLOLyAaaBzpPhLU=;
        b=xZtx1rt4Cg4Oz2S0Amdhtge15tt3xV8lijrYaJk05iCdfMFwjh8uvpWiG3KlnRGVJZ
         if+BqiE84H0M7Bv+jZBC0f1Ia6QIzQ/M8wUWIm1FwBdGdUsHD+dVysZAmNsNWk4c294M
         2xewm4Y+TGffTj4rM8EoUG+IpL2mvIIZBXgqeirNkd3tIcdqx9LKwrC9dMgVxw1iVUW0
         nliBj0KHH/M4DaljFmlJ1zETE/PGHB5JQr/+uJp/rbUFOFg/tNxiSD+tcDLo/HlZZjUW
         kejsbtR4p4e8bv6xb9m4PH516mwMMarB2jX2bW5+hT9XUeSVY79kA4KSQJ7Y1x1LFV0w
         HwXw==
X-Forwarded-Encrypted: i=1; AL+hErEXYZ/aY4Q0EkuYHHl9zVsTikFt0LEmANVVBC2ku7eOl5kiCYVWc9Y2SS/mmdBMC+nKxJ8HOVFDYu4=@lists.infradead.org
X-Gm-Message-State: APuU4Z+q+hr88x12jRZubzK2rFrKl9v4vFSfJOOVAwpc3xp/oKKkAvl7
	t89YKlUTKu54pEuDNPedm6gbIX9nRB7kmZyzsjovj89B/4CDdgTiuPo9p8bBbON5zjFGMhb9Rqq
	iXxuDUhN0CaqrhTzirkPJMhzvUujLmw==
X-Received: from dleb8-n1.prod.google.com ([2002:a05:701b:4248:10b0:1a4:c892:b166])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:1503:b0:190:da74:2c89 with SMTP id a92af1059eb24-1b5c3039cf3mr2551301c88.21.1796178309832;
 Tue, 01 Dec 2026 18:25:09 -0800 (PST)
Date: Wed,  2 Dec 2026 02:25:00 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202022502.3661797-1-samagazaryan@google.com>
Subject: [PATCH RFC 0/2] i3c: master: Fix IBI teardown when DAA re-adds a device
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_182511_636694_D0A1CDC0 
X-CRM114-Status: GOOD (  16.28  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When DAA re-adds a device that is already on the bus, as on a Hot-Join
after a target reset, __i3c_master_add_i3c_dev_locked() frees the old
descriptor's IBI resources with the bus maintenance lock held. On an
AST2700 BMC with MCTP over I3C this caused two bugs.

The controller frees its IBI slot pool while IBI work is still queued or
running, and the handler then recycles its slot through the controller,
which has already freed that device's IBI data. Patch 1 makes the pool
safe to free with slots in flight.

destroy_workqueue() on the old IBI workqueue waits for a handler that is
blocked on the bus lock DAA holds. Patch 2 moves the workqueue to the
new descriptor instead of destroying it.

Two points I would like feedback on.

Patch 1 returns slots straight to their pool instead of through
->recycle_ibi_slot(), so the core now assumes every slot passed to
i3c_master_queue_ibi() comes from a generic IBI pool. That holds for
all in-tree drivers. If you would rather the core own the pool, or
->recycle_ibi_slot() go away, I can rework it.

Patch 2 hands the old descriptor's IBI state to the new one. IBIs
queued for the old descriptor that have not started are dropped, and
a handler that is already running finishes against the new one.
Deferring the old teardown until DAA drops the lock looked harder,
since the controller has to release its per-device IBI resources
before the old descriptor is detached inside DAA.

Both failures first showed up in host reset loops, in fewer than 1 in 10
resets. The series was tested on a 6.18-based kernel with equivalent
changes. That kernel has a sysfs attribute that runs RSTDAA and DAA on a
bus, which userspace uses after a host reset. I looped it on the bus
with the host CPU's MCTP endpoint, with 100 to 200 MCTP packets per
second, each announced by an IBI, and a test-only 5 ms sleep at the
start of i3c_master_handle_ibi() so a handler is still running when DAA
re-adds the device. Without the sleep, 30 rescans on the unpatched
kernel did not hit the race.

Without the series, the first or second rescan hit the WARN in
i3c_generic_ibi_free_pool() and then the NULL dereference shown in
patch 1. With patch 1 alone, the second rescan deadlocked as shown in
patch 2. With both patches, 250 rescans on two buses with 0, 5 and
20 ms delays ran clean, and MCTP recovered after every one.

On the unpatched kernel, lockdep also flags the problem on the first
rescan, with no test sleep: a possible circular locking dependency at
destroy_workqueue() in the DAA path, through the MCTP IBI handler and
the bus lock.

On this base the series is build-tested for arm64 with all I3C drivers
enabled.

Sam Agazaryan (2):
  i3c: master: Drain IBI slot pool before freeing
  i3c: master: Preserve IBI workqueue across DAA

 drivers/i3c/master.c       | 188 +++++++++++++++++++++++++++++--------
 include/linux/i3c/master.h |   2 +
 2 files changed, 150 insertions(+), 40 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.56.1.911.g883d8bcb20-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

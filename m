Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED39606A332
	for <linux-i3c@archiver.kernel.org>; Sat,  5 Dec 2026 06:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gldyY8Q1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MdGn3hXg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	Mime-Version:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=mQjTf+plqEbfGgbUXjCduFUQZb3tbBNsVP8EpRBmd6U=; b=gldyY8Q1jMz2/5bvVU68epSZLp
	yEpVGcqwRC/rEpYbllX/UkyzMSGFkgv/NSzkG9ZZ45HKEgsUcabcLIJtU+WE51PX2iSKri6eX3qXa
	+1TtvZfxC+5Fw7ZW5mkwQUeaE0sFWlg0lG3tUgc+aIqQ/RyTPJfhOzGnTRpUHCjbaUwjCx44kNL8t
	j+SMMt6qOINx0ou6JUybWQ4qr4XzFMS2lBQTDFmNwiQ11H1/2j6zYYLocyotTb2SGzp5trvBphrur
	EY2ljIWg75z4ydos/RR4hcyNPgX1JbHPx2AfONzZFcPtTcHN2vrGZkWPx5lQgi+1FF8S5mzKSl6mv
	rtuRctog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjgg-000000026Bk-3wkb;
	Sat, 05 Dec 2026 06:56:03 +0000
Received: from mail-dy1-x1348.google.com ([2607:f8b0:4864:20::1348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjge-000000026A5-0E8x
	for linux-i3c@lists.infradead.org;
	Sat, 05 Dec 2026 06:56:01 +0000
Received: by mail-dy1-x1348.google.com with SMTP id 5a478bee46e88-382af5cfc58so4800878eec.0
        for <linux-i3c@lists.infradead.org>; Fri, 04 Dec 2026 22:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796453756; x=1797058556; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZCZXRjSiTfTgxXcY28RCzj3UHj15UQrSmNQyPmfFFAY=;
        b=MdGn3hXgYsRrAu0u7cOHG7/UJjbIz3ACsfq5l/OAymBwzmNrYUIiMchMZGmNj02fqu
         7PI7nMISsXBtT0Nlg0kvJ0FEhsIcQCyTOOGeYeezPZJrn5tFvM3i1l7B3QbzP3WI6YNc
         pBCK0FPIx0FrMxlhhU3w3OUeb68a/Mz+TfvgtH6WHRW1AHFfc4VqiAvKCzFBV3johrrW
         WOA9Sh/xiUjgcBkbcTS18LUpKfSMY0Vu9wYCnjJkhokkyZQpzIkYj+lq84JwHwxLdoLU
         V2mbPmnVwAu1fu3vWfYX/df583CuUPJoiu1rbwPvbFPNwTbnuYoBG2z8q+5CEcVu9I3Z
         +QfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453756; x=1797058556;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCZXRjSiTfTgxXcY28RCzj3UHj15UQrSmNQyPmfFFAY=;
        b=gl6EPnOmortdUls8aeJ0TTYI+KgQHoRPVS/0JGoDeA0PXZk6W1P7YborQ4wb0TzGTd
         NFXJzFhonETTijOdQajTYhaYTimhA7B//dRa7Rcan/ty6YqHoCpQYU+SQOUiaTT25umI
         4rWFkbrlv2CWMZyyBbLFOMiuniC38t1qEmcfrrVH6xPsQumlHrxCVPNnqTtG0BdqSOSy
         HczT6baH7BDpEX8Z7/oVeZySxXchsoxi9WUMPfpJ1OcCbe5fQ32+pQWXmbchE5/KjqFB
         TCfSAEQLU2j+jATiDpT/DYRe1v5kuzUYatGpklOuCCtDeBOEw480RkAul49VWDQqD9k0
         2K7w==
X-Forwarded-Encrypted: i=1; AL+hErE9GEA0XkBDTaVaqtrbvqC+rh5UjpA70wZZi/veG9Cd3k9hr6K87mTSUM6KfIPRCDum6vlQFPF3GLA=@lists.infradead.org
X-Gm-Message-State: APuU4Z+shjZHSe8OATFmSv6rIMlG2GxMxpa2hX+clhOmSEsUr0TGUjNS
	/ym7fUDtY0ugvHPiCBQ4tRtWr288JH+3UskkEyX4bZHv24/uE8iJMrU5LWASWuOQDJUP7FOWLK+
	f2uDdDTFdjmFu+p18vFP44ar9EmZ9VQ==
X-Received: from dlgp21-n1.prod.google.com ([2002:a05:7022:b155:10b0:1b2:6c20:7e86])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:1585:b0:1b5:3aca:8116 with SMTP id a92af1059eb24-1b5d7107d15mr4071964c88.33.1796453756052;
 Fri, 04 Dec 2026 22:55:56 -0800 (PST)
Date: Sat,  5 Dec 2026 06:55:48 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205065552.2594113-1-samagazaryan@google.com>
Subject: [PATCH v2 0/4] i3c: master: Fix IBI teardown when DAA re-adds a device
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Bart Van Assche <bvanassche@acm.org>, 
	linux-kernel@vger.kernel.org, Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_225600_110494_448F1CE9 
X-CRM114-Status: GOOD (  21.78  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
which has already freed that device's IBI data. Patch 3 makes the pool
safe to free while slots are in use. Patch 2 moves the pool structures
it needs.

destroy_workqueue() on the old IBI workqueue waits for a handler that is
blocked on the bus lock DAA holds. Patch 4 moves the workqueue to the
new descriptor instead of destroying it.

With patch 3, a pool is freed only once all its slots are back, so a
slot that a controller never returns keeps the pool allocated, where
i3c_generic_ibi_free_pool() used to warn and free it anyway.
dw-i3c-master leaks a slot when an IBI payload is too long, and patch 1
fixes that.

Patch 3 also makes the core return IBI slots to their generic pool
itself, so it no longer calls ->recycle_ibi_slot(). Every in-tree
controller driver that supports IBIs uses the generic pool, and its
->recycle_ibi_slot() just wraps i3c_generic_ibi_recycle_slot(). If you
agree, a follow-up can remove ->recycle_ibi_slot() from those drivers
and the hub, along with i3c_dev_recycle_ibi_slot_controller().

Changes in v2:
- Drop RFC (Frank).
- New patch 1: return the IBI slot dw-i3c-master leaks on an oversized
  payload. With patch 3, that slot would keep the whole pool allocated.
- Move the generic IBI pool structures in a separate patch (Frank).
- Use guard() and scoped_guard() for the pool lock (Frank).
- Patch 3: count slots in use and free the pool when the last one comes
  back, so a slot the controller has taken but not queued yet keeps the
  pool alive (Sashiko).
- Patch 3: update the IBI slot API documentation to match (Sashiko).
- Patch 4: if requesting controller IBI resources for the new descriptor
  fails, keep the IBI info on it so driver teardown still waits for a
  running handler (Sashiko).
- Rebase on i3c/next.
- v1: https://lore.kernel.org/all/20261202022502.3661797-1-samagazaryan@google.com/

Both failures first showed up in host reset loops, in fewer than 1 in 10
resets. I tested on a 6.18-based kernel with equivalent changes. That
kernel has a sysfs attribute that runs RSTDAA and DAA on a bus, which
userspace uses after a host reset. I looped it on the bus with the host
CPU's MCTP endpoint, with 100 to 200 MCTP packets per second, each
announced by an IBI, and a test-only sleep at the start of
i3c_master_handle_ibi() so a handler is still running when DAA re-adds
the device. Without the sleep, 30 rescans on the unpatched kernel did
not hit the race.

Without the series, the first or second rescan with a 5 ms sleep hit
the WARN in i3c_generic_ibi_free_pool() and then the NULL dereference
shown in patch 3. With only v1's pool change, the second rescan
deadlocked as shown in patch 4.

With v2, 250 rescans on two buses with 0, 5 and 20 ms sleeps ran clean,
and MCTP recovered after every one. Unbinding mctp-i3c with the host
powered off, so that DISEC is NACKed, gave no warnings. To cover the
error path in patch 4, a test-only switch made the controller IBI
request after DAA fail: the device stopped receiving IBIs, and the next
unbind, rebind and DAA all completed cleanly.

On the unpatched kernel, lockdep also flags the problem on the first
rescan, with no test sleep: a possible circular locking dependency at
destroy_workqueue() in the DAA path, through the MCTP IBI handler and
the bus lock.

Sashiko also pointed out two older problems that this series does not
change:
- Since 9fd00df05e81, IBI handlers run on a per-device workqueue that is
  not freezable, so a queued handler can run during system suspend after
  its controller has suspended.
- i3c_dev_free_ibi_locked() frees the IBI even when disabling it failed.
  mipi-i3c-hci copes because its ->free_ibi() removes the device from
  its IBI lookup table, but svc-i3c-master can still pass such a
  target's IBI to its handler, which then uses the freed slot pool and
  the NULL dev->ibi.
I can follow up on both separately.

v2 is build-tested on this base for arm64 with all I3C drivers enabled,
with W=1 and sparse. I have not tested patch 1 on hardware.

Sam Agazaryan (4):
  i3c: dw: Fix IBI slot leak on oversized payload
  i3c: master: Move generic IBI pool definitions
  i3c: master: Drain IBI slot pool before freeing
  i3c: master: Preserve IBI workqueue across DAA

 drivers/i3c/master.c               | 258 ++++++++++++++++++++++-------
 drivers/i3c/master/dw-i3c-master.c |   1 +
 include/linux/i3c/master.h         |  17 +-
 3 files changed, 210 insertions(+), 66 deletions(-)


base-commit: 7e0cef0dcbe0c561f09e8bbb950617ac36fb7dcb
-- 
2.56.1.915.g69d5ec7298-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

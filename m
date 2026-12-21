Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3D8606A698
	for <linux-i3c@archiver.kernel.org>; Mon, 21 Dec 2026 21:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P+uEfhnt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kr2LeEvv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	Mime-Version:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=oxXoTgsYCtp/LwvYKXyrnPTV3hgEW0dVMxUIQQyzGpk=; b=P+uEfhntyougFGV1K7tG/pkNXk
	cgjZpxuQlDVOeYf6TXliTX35PJZkX4YyLtBngtcxqHBoJY17Mc1zWGvu+vLgI/L7sOEdBXEsRlpyl
	loUKYrJzhjx552JuADqtfCKY3U4DTjN0Nob8YsZbuRB2YJiNvNluhJA/6Q6iN41YkH3QYwlBgHqQ0
	0mT5fNiwsFB/3OdR4UqJt/A4XlU4a7cl482kT2X6mvzidZSqV2Q+lD6Zw53Y+l2dL5W7PsPdqoI+b
	PMA2oIIaS5QhW8K0DskVsB1dUY9TieXQdjO7Oy2MOYNHRde7opJgJa0Dk2motLFSvQD8tj8C89oDh
	n8UNKo5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkfH-00000009DnC-0N8t;
	Mon, 21 Dec 2026 21:11:27 +0000
Received: from mail-dy1-x1347.google.com ([2607:f8b0:4864:20::1347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkfE-00000009Dlz-0NF6
	for linux-i3c@lists.infradead.org;
	Mon, 21 Dec 2026 21:11:25 +0000
Received: by mail-dy1-x1347.google.com with SMTP id 5a478bee46e88-38ab915dc72so160525eec.0
        for <linux-i3c@lists.infradead.org>; Mon, 21 Dec 2026 13:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797887482; x=1798492282; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bpHrCnissbnTt4TB0xcZ9TrmJORAi+heSaTwmpFvoSo=;
        b=kr2LeEvvLIWlj7jXZ45PK4YzcJGU9mFCj4EAnOevigNHiAFRzwZAPIawm234d57Rn6
         YyQumBshh7+DbMMrgqNW9+SEyJJEASXEnEb8nCAKT+G+lpL21oOyEUbbUBXO1fJxhNGs
         JsU6nD7UUhseauy3IcIj+ZTFv6FJzfjY+hWIsG9jCDh/sewJd/IOmn11SAAjoNmeQaK6
         RX4CY5UjSiPuydYNy+vAet8bFxdHSCPdwhg50B/VOXCIKp/AoCFjiHHKZJwMGkOCGaU7
         IdhfxIymz8kz60dPSiQXaGtL6bQ23bCWjLll3BJUZNN4/pX/xsv7eIMqOzcc2AR4NTK4
         VIRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887482; x=1798492282;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpHrCnissbnTt4TB0xcZ9TrmJORAi+heSaTwmpFvoSo=;
        b=biGEuhT/pgfEzzB0r0UXwrCME+K/eMHk+VX7AC7YiMgDBZ4bXY6L+HnKXGcO07/Yo+
         kPkgAQvrvlWvTCxaeGz161X4Jva+7f7b9nmSEDPvfSLGOsixmmFAY0OROct44+kFlLpN
         jhcRgawrDPM1xo1pTSlArJCavQdqGELtNpvIeY+nmqCsDUDJOMRmk3CS1YQXyW2/yoG3
         zQj4UDIdfpss/AHY6N1NGTLl5hcG12RyWhNIetuwq6JNF8EeBBSLo38nuXAzkIH4AGJ4
         WGC5BA7e4QmD5t4qHQgX0VU10jWgwDHW8HOSNX7EKMJPJY7ezgi2us6xLD01QLnzRV6v
         Ixew==
X-Forwarded-Encrypted: i=1; AL+hErHqWdfmw5NWt8lAxWzis4HMsRWln3lH0JvWTNu754Px+dOGRfT92P3ZlqEh9sQrJc9hxPyCuiKclUI=@lists.infradead.org
X-Gm-Message-State: AB4q+uFnTeI8sPdf88vLXMn3olkRcoMPZQQ/NanYqkhxSSlVQRXmP42H
	erjuKN5Or3CQKFJACa5We8k/uIihKFaDT/zMOTjTtleYHyBwQ7dfTyUurnBP+83BeutA7vPXOW1
	kkO4ZiB5SJEGInAYHn4DxaC1rCyBi6w==
X-Received: from dybrt1.prod.google.com ([2002:a05:7301:4701:b0:38a:4753:749d])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:2f86:b0:385:3595:5e87 with SMTP id 5a478bee46e88-38a9a36239emr10777387eec.16.1797887482055;
 Mon, 21 Dec 2026 13:11:22 -0800 (PST)
Date: Mon, 21 Dec 2026 21:11:16 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221211120.3778774-1-samagazaryan@google.com>
Subject: [PATCH v3 0/4] i3c: master: Fix IBI teardown when DAA re-adds a device
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Felix Marti <felixmarti@microsoft.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_131124_134628_E1453451 
X-CRM114-Status: GOOD (  20.60  )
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
->recycle_ibi_slot() just wraps i3c_generic_ibi_recycle_slot(). Removing
->recycle_ibi_slot(), i3c_dev_recycle_ibi_slot_controller(), and the
check_ops() requirement will follow in a separate cleanup series once
this series lands.

Changes in v3:
- Patch 1: check the payload length before taking the slot instead of
  returning the slot afterwards, addressing feedback from Sashiko and
  Frank.
- Patches 2 and 3: collected Frank Li's Reviewed-by tags.
- Patch 4: kept has_controller_resources as discussed on v2; happy to
  switch to an owner pointer if preferred.
- Rebased on i3c/next.
- v2: https://lore.kernel.org/all/20261205065552.2594113-1-samagazaryan@google.com/

Changes in v2:
- Dropped RFC per Frank's review.
- Added patch 1 to fix the oversized-payload IBI slot leak in
  dw-i3c-master.
- Split moving the generic IBI pool structures into patch 2.
- Used guard() and scoped_guard() for the pool lock.
- Patch 3: counted slots in use and freed the pool when the last one
  returns, and updated the IBI slot API documentation.
- Patch 4: kept the IBI info on the new descriptor when re-requesting
  controller IBI resources fails, so driver teardown still waits for a
  running handler.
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

With v2, which has identical code in patches 2 through 4, 250 rescans on
two buses with 0, 5 and 20 ms sleeps ran clean, and MCTP recovered after
every one. Unbinding mctp-i3c with the host powered off, so that DISEC
is NACKed, gave no warnings. To cover the error path in patch 4, a
test-only switch made the controller IBI request after DAA fail: the
device stopped receiving IBIs, and the next unbind, rebind and DAA all
completed cleanly.

On the unpatched kernel, lockdep also flags the problem on the first
rescan, with no test sleep: a possible circular locking dependency at
destroy_workqueue() in the DAA path, through the MCTP IBI handler and
the bus lock.

Sashiko also pointed out two older problems that this series does not
change:
- IBI handlers run on a per-device workqueue that is not freezable, so a
  queued handler can run during system suspend after its controller has
  suspended.
- i3c_dev_free_ibi_locked() frees the IBI even when disabling it failed.
  mipi-i3c-hci copes because its ->free_ibi() removes the device from
  its IBI lookup table, but svc-i3c-master can still pass such a
  target's IBI to its handler, which then uses the freed slot pool and
  the NULL dev->ibi.
I will follow up on both separately.

v3 is build-tested per commit on this base for arm64 with all I3C
drivers enabled, with W=1 and sparse. I have not tested patch 1 on
hardware.

Sam Agazaryan (4):
  i3c: dw: Fix IBI slot leak on oversized payload
  i3c: master: Move generic IBI pool definitions
  i3c: master: Drain IBI slot pool before freeing
  i3c: master: Preserve IBI workqueue across DAA

 drivers/i3c/master.c               | 258 ++++++++++++++++++++++-------
 drivers/i3c/master/dw-i3c-master.c |  14 +-
 include/linux/i3c/master.h         |  17 +-
 3 files changed, 216 insertions(+), 73 deletions(-)


base-commit: 4fdd9e7d00509d3916f005f1d465763627a60ec2
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E22606A336
	for <linux-i3c@archiver.kernel.org>; Wed, 23 Dec 2026 14:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YyasI3rE;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Z0svYp2z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Et3PZAN3MZMMS5pWuAMnKwP+tWcjfhCFa/qMtyfmP18=; b=YyasI3rEftJFL2gliCcljn0Dzg
	wdSOOr8/+CyEB4oufs7JOBxiMLkHFtBbRC3SRW2Sn3hZOcreLYQtkDCYO4dvBi4tec6MBdK0znWBn
	HaqGb6YPQB8AIJZzIb8kEOb8vYHZb6v1f67h1d+f9dKBBbciie+NARempC0W4g/2j75S6EKKu76sm
	dYM0vzPkouXrbdRb66nEgH+se4K/QfSO4hwaemvD+ew9tD6hDw1/5ddDrttyCsdFn/WmK63ITpSct
	/LTrHDU+EVk6jDJmAPMeEkAmtGOWLHv4VjtK/M0b1w+EhCsZBI5LTqGGCdORRUk61KpUGabv1le/0
	dNWSQ+uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNRW-0000000DeQA-2SsS;
	Wed, 23 Dec 2026 14:35:50 +0000
Received: from 011.lax.mailroute.net ([199.89.1.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNRT-0000000DeNy-1CUW
	for linux-i3c@lists.infradead.org;
	Wed, 23 Dec 2026 14:35:49 +0000
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jvZKs0h0Nz1XLyhr;
	Wed, 23 Dec 2026 14:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798036533; x=1800628534; bh=4mJ9/JPBGqXHnh+7WjXH9zMx
	g+hVE2ukMvrzsiXT0Ds=; b=Z0svYp2zXeP/UFElKF1hLv1CiTlB7WmT9h09cTeT
	PBQhrJVjqncaRbtozbG8yLAXcCAis/l4FsdVHfNaz5LWZHSjnAC8yK7kvVjTERUu
	BdtMiqfH9qIsudFSNTLn3VrZNYDQMdtrV/R5keMvbDKocgJgIaB7xz5yDt+YUpKV
	nALG7i3fUjBUmA8jurKkXABN7NgFObFKpRn5uo+BgGTmpzQ40Gu3Au+UuCErFr0q
	TS7Ytqr2z98oVYUa5vLr0ukJGsrQhifII1eavCDfr550yRNvrFrPnO6C1jtLa9Rv
	gR0UStjEAKdVWy2J+r2QILlxUti5Vr+eUahMBRyB2M2O+w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id mY62z6uNH4oQ; Wed, 23 Dec 2026 14:35:33 +0000 (UTC)
Received: from [172.16.36.126] (unknown [128.92.140.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jvZKd1bZKz1XLyhd;
	Wed, 23 Dec 2026 14:35:33 +0000 (UTC)
Message-ID: <1683226e-43ff-49b0-b93e-0c44a45c3b3d@acm.org>
Date: Wed, 23 Dec 2026 06:35:31 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: i3c: IBI handlers and system suspend
To: Sam Agazaryan <samagazaryan@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org
References: <20261221213552.3823273-1-samagazaryan@google.com>
 <ea70ce08-d80c-4aea-ad95-74d2b4e448d5@intel.com>
 <20261222193336.3070284-1-samagazaryan@google.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261222193336.3070284-1-samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_063547_392912_9075B7F6 
X-CRM114-Status: GOOD (  27.58  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 11:33 AM, Sam Agazaryan wrote:
> That makes sense, thanks for the context. I guess in that case I don't
> see a one size fits all solution either, since each option conflicts
> with at least one of those driver needs:
> 
> - WQ_FREEZABLE freezes IBI handlers before client suspend callbacks run,
>    so a driver cannot keep handling IBIs up until .suspend() or call
>    i3c_device_disable_ibi() there. Using .prepare() avoids the deadlock,
>    but runs before userspace is frozen and is an easy trap for drivers
>    following the usual .suspend() pattern.
> - A core helper called from controller suspend to stop and flush IBIs
>    would send DISEC to targets whose client driver may have already put
>    them into a low-power state, and still does not hold early-resume
>    wakeup IBIs until devices have resumed.
> - Rejecting transfers in a suspended controller protects the hardware,
>    but does not stop an IBI handler from running at an unexpected point
>    during suspend or early resume.
> 
> That being said, I guess leaving the IBI workqueues non-freezable for
> now and letting client drivers own their suspend policy makes the most
> sense. If an in-tree I3C device driver later needs wakeup IBIs held
> across suspend or another opt-in policy, we can add a flag or core
> helper with a real user in mind.
Hi Sam,

Thanks for raising this and for keeping it separate from your v3 DAA
teardown series. Your reasoning about the v3 series looks right -- with
patch 3, cancel_work() cleanly removes WORK_STRUCT_INACTIVE items from a
frozen workqueue without hanging, so DAA on resume won't deadlock in
destroy_workqueue() once that series lands.

Before settling on doing nothing, a few details in the thread are worth
correcting because they change the risk assessment:

1. Runtime PM does not make suspended-controller transfers fail

In your first message you noted that with runtime PM in the controller
driver, a transfer started during suspend probably just fails. When an
IBI is enabled, that is not the case today:

- device_prepare() calls pm_runtime_get_noresume(), bumping usage_count.
- Controllers that hold a runtime PM reference while an IBI is enabled
   (dw-i3c-master, svc-i3c-master, and mipi-i3c-hci for amd-pt-i3c-hci,
   which sets HCI_QUIRK_RPM_ALLOWED without HCI_QUIRK_RPM_IBI_ALLOWED)
   therefore enter pm_runtime_force_suspend() with usage_count >= 2.
- pm_runtime_force_suspend() calls pm_runtime_disable() (snapshotting
   last_status = RPM_ACTIVE), runs the driver's runtime_suspend callback
   (gating clocks, asserting reset, or stopping rings), sees that
   pm_runtime_need_not_resume() is false, and sets
   needs_force_resume = true without calling pm_runtime_set_suspended().
- rpm_resume() returns 1 whenever disable_depth > 0 and both
   runtime_status and last_status are RPM_ACTIVE, so
   pm_runtime_resume_and_get() returns 0 and the transfer proceeds to
   touch the suspended controller.

Even intel-lpss-i3c (which normally drops to RPM_SUSPENDED and returns
-EACCES because it sets HCI_QUIRK_RPM_IBI_ALLOWED) hits the same path if
usage_count >= 2 (for instance with power/control=on or an in-flight
transfer). Those three drivers are also the only in-tree I3C masters
that implement both .request_ibi and dev_pm_ops (adi-i3c-master,
i3c-master-cdns, and ast2600-i3c-master have no dev_pm_ops; renesas-i3c
has dev_pm_ops and also calls i3c_master_do_daa_ext() on resume, but
does not implement .request_ibi).

As a side note, in svc-i3c-master, even when pm_runtime_resume_and_get()
does fail, svc_i3c_master_enqueue_xfer() returns early before calling
init_completion(&xfer->comp), so svc_i3c_master_i3c_xfers() then waits
on an uninitialized completion.

2. dev_pm_ops.prepare() ordering

On Tue, Dec 22, 2026 at 07:33:36PM +0000, Sam Agazaryan wrote:
 > - WQ_FREEZABLE freezes IBI handlers before client suspend callbacks
 >   run, so a driver cannot keep handling IBIs up until .suspend() or
 >   call i3c_device_disable_ibi() there. Using .prepare() avoids the
 >   deadlock, but runs before userspace is frozen and is an easy trap
 >   for drivers following the usual .suspend() pattern.

It is actually the other way around: enter_state() runs
suspend_prepare() -- which invokes PM_SUSPEND_PREPARE notifiers and then
suspend_freeze_processes() (both freeze_processes() for userspace and
freeze_kernel_threads() -> freeze_workqueues_begin() for freezable
workqueues) -- before dpm_suspend_start() calls dpm_prepare() and
dpm_suspend(). Hibernation likewise calls freeze_kernel_threads() before
dpm_prepare(). So dev_pm_ops.prepare() runs after both userspace and
WQ_FREEZABLE workqueues are already frozen and would still deadlock on
i3c_device_disable_ibi(); only a PM_SUSPEND_PREPARE notifier runs before
freezing.

3. Controller-suspend helper and DISEC

 > - A core helper called from controller suspend to stop and flush IBIs
 >   would send DISEC to targets whose client driver may have already put
 >   them into a low-power state, and still does not hold early-resume
 >   wakeup IBIs until devices have resumed.

Such a helper wouldn't have to send DISEC over the bus: masking IBI
delivery in the controller, calling synchronize_irq() (which
i3c_hci_sync_irq_inactive() already does, unlike
dw_i3c_master_runtime_suspend()), and draining ibi->wq requires no bus
traffic. Your second point still holds, though -- it doesn't hold
early-resume IBIs, and it wouldn't stop a target from pulling SDA low.

4. Other edge cases with "leave it to client drivers"

 > That being said, I guess leaving the IBI workqueues non-freezable for
 > now and letting client drivers own their suspend policy makes the most
 > sense. If an in-tree I3C device driver later needs wakeup IBIs held
 > across suspend or another opt-in policy, we can add a flag or core
 > helper with a real user in mind.

- Silencing a target in .suspend() prevents new IBIs, not an IBI that is
   already queued on ibi->wq or in flight in the controller IRQ handler.
   ad4062 already illustrates this: ad4062_runtime_suspend() (wired to
   system sleep via DEFINE_RUNTIME_DEV_PM_OPS) puts the ADC into
   low-power mode without disabling or flushing IBIs, and its IBI handler
   can also schedule st->trig_conv on the non-freezable system_dfl_wq to
   call i3c_device_do_xfers().
- For wakeup-enabled devices, i3c_master_register_new_i3c_devs() marks
   every IBI-capable device wakeup-capable when master->ibi_wakeup is
   set, and i3c_master_has_wakeup_enabled_devs() requires
   desc->ibi->enabled to stay true. A client driver supporting wakeup
   therefore cannot simply disable IBIs in .suspend() when
   device_may_wakeup() is true.
- On mipi-i3c-hci-pci, hci_dma_suspend() calls hci_dma_drain_ibi_ring(),
   which can enqueue new IBIs via i3c_master_queue_ibi() during suspend.
   On resume, mipi_i3c_hci_pci_resume() re-enables the controller and
   IRQs before i3c_hci_resume() runs pm_runtime_force_resume() and
   i3c_master_do_daa_ext().
- Also note that commit 527756cb9ebb froze master->wq not only to avoid
   registering devices mid-suspend, but also to stop do_daa() from
   issuing bus transactions on a powered-down controller; the latter
   applies to ibi->wq as well.

Possible solutions
------------------

It helps to split this into two orthogonal problems: (A) when IBI
handlers may run across system sleep, and (B) preventing any transfer
from reaching a suspended controller.

Part A: Controlling IBI handler execution

A1. Make ibi->wq unconditionally WQ_FREEZABLE (optionally cancelling
     queued-but-unstarted work in i3c_dev_disable_ibi_locked() when
     frozen instead of waiting for all_ibis_handled).
   Pros:
   - Minimal core change; works uniformly across all controllers without
     touching client drivers.
   - Guarantees no IBI handler is running during any dpm_* phase or
     s2idle.
   - Automatically defers wakeup IBIs (including ones queued from
     hci_dma_drain_ibi_ring()) until after dpm_resume_end(), when
     thaw_workqueues() runs.
   - No bus traffic (no DISEC to sleeping targets) and preserves
     desc->ibi->enabled for wakeup checks.
   Cons:
   - Deadlocks if a driver calls i3c_device_disable_ibi() or
     i3c_device_free_ibi() from any dev_pm_ops callback (including
     .prepare()) while an IBI is queued.
   - Freezes handlers before client .suspend(), so a driver waiting on an
     IBI to complete its own suspend will hang/time out.
   - Depends on your v3 series for DAA-on-resume.
   - The cancel-instead-of-wait variant would silently drop pending IBIs
     and needs a way to detect that workqueues are frozen
     (workqueue_freezing is currently static in kernel/workqueue.c), plus
     care before destroy_workqueue() in i3c_device_free_ibi().
   - i3c_master_queue_ibi()'s fixed 100 ms pm_wakeup_event() expires
     while frozen if resume + thaw takes longer than 100 ms (would need
     pm_stay_awake()/pm_relax() around queue-to-handle if that matters).
   - Does not stop a non-wakeup target from pulling SDA low, and does not
     prevent v3 patch 3 from dropping an IBI queued between
     mipi_i3c_hci_pci_resume() and i3c_hci_resume() if DAA re-adds the
     device.

A2. Per-device WQ_FREEZABLE flag in struct i3c_ibi_setup (either opt-in,
     or freezable-by-default with an opt-out flag).
   Pros:
   - Supports both drivers that need IBIs in .suspend() and those that
     prefer deferral, with little core code.
   - Freezable-by-default protects drivers without PM ops automatically.
   Cons:
   - Two different IBI suspend lifecycles to document and test; all of
     A1's caveats apply whenever WQ_FREEZABLE is enabled.
   - If opt-in, the default stays unsafe for mctp-i3c, ad4062, and any
     device whose power/wakeup attribute userspace enables without the
     driver opting in.

A3. Core-managed pause/defer across client suspend and resume. Keep
     ibi->wq non-freezable, add a paused flag and deferred slot list in
     i3c_master_queue_ibi() (workqueue_set_max_active() cannot be used
     because it rejects __WQ_ORDERED workqueues with WARN_ON). Pause sets
     the flag and calls flush_workqueue(ibi->wq) after client .suspend();
     resume clears the flag and re-queues parked slots after client
     .resume(). This can be wired into i3c_device_type.pm (or
     i3c_bus_type.pm) or exposed as explicit pause/resume helpers.
   Pros:
   - Exact boundary: clients keep getting IBIs through .suspend() and can
     safely call i3c_device_disable_ibi() there without deadlocking.
   - Drains already-queued IBIs for drivers that silence their target in
     .suspend().
   - Preserves wakeup IBIs across mipi_i3c_hci_pci_resume() ->
     i3c_hci_resume() -> client .resume() without sending DISEC or
     clearing desc->ibi->enabled, and can refresh the wakeup event on
     dispatch.
   Cons:
   - Most complex core state machine (locking, interaction with DAA on
     resume and pool teardown, hibernation phases, and suspend-failure
     rollback).
   - If hooked into i3c_device_type.pm, __device_suspend() skips
     dev->driver->pm once dev->type->pm is set (so all sleep phases must
     delegate via pm_generic_*()), and an attached dev->pm_domain (such
     as ACPI/genpd) takes precedence over dev->type->pm and can bypass
     it. direct_complete also needs care.
   - If exposed only as explicit helpers, every client driver must call
     them.
   - Adds suspend latency while flushing in-flight handlers, and parked
     IBIs consume the fixed num_slots pool (e.g. 1 slot in ad4062).

A4. Controller-suspend helper that masks IBIs, calls synchronize_irq(),
     and drains (or cancels) each device's ibi->wq.
   Pros:
   - No client-driver changes; i3c_device_disable_ibi() still works in
     client .suspend().
   - Avoids sending DISEC to sleeping targets and keeps
     desc->ibi->enabled set for wakeup.
   Cons:
   - Leaves both the client-to-controller suspend window and the early
     resume window unprotected.
   - Must be wired into every suspending controller (including
     mipi-i3c-hci-pci and i3c-hub child buses).
   - Cannot safely drain from suspend_noirq() on svc-i3c-master because
     suspend_device_irqs() has already run; it would need a .suspend()
     callback.
   - Cannot hold i3c_bus_maintenance_lock() across flush_workqueue()
     (deadlocks with handlers taking i3c_bus_normaluse_lock()).
   - Does not prevent targets from pulling SDA low.

A5. Client-driver discipline: call i3c_device_disable_ibi() in
     .suspend() and i3c_device_enable_ibi() in .resume() (plus an
     optional flush helper for drivers that silence the target directly).
   Pros:
   - Minimal core change; matches disable_irq()/enable_irq() in I2C/SPI.
   - Sending DISEC stops non-wakeup targets from pulling SDA low and
     drops the held RPM reference on dw, svc, and amd-pt-i3c-hci.
   Cons:
   - Breaks down for wakeup-enabled devices (disabling IBI breaks
     i3c_master_has_wakeup_enabled_devs(); skipping it keeps the race).
   - Needs synchronize_irq() in controller disable_ibi paths so a racing
     IRQ cannot queue an IBI right after pending_ibis reads 0.
   - Easy to miss in clients (both mctp-i3c and ad4062 need updates;
     dw_i3c_master_disable_ibi() also aborts if DISEC fails, and note
     that mctp_i3c_remove_device() currently holds mi->lock across
     i3c_device_disable_ibi(), which would deadlock with mctp_i3c_read()
     if repeated in .suspend()).

Part B: Protecting suspended controllers from transfers

B1. Add i3c_mark_master_suspended() / i3c_mark_master_resumed(),
     mirroring i2c_mark_adapter_suspended() (which renesas-i3c already
     calls) and the existing master->shutting_down flag. Set it under
     i3c_bus_maintenance_lock() before powering down the controller,
     clear it after restoring hardware and before
     i3c_master_do_daa_ext(), and reject transfers/CCCs/IBI enable-
     disable with -ESHUTDOWN (and a one-time dev_WARN).
   Pros:
   - Closes the pm_runtime_force_suspend() RPM_ACTIVE bypass across dw,
     svc, and mipi-i3c-hci.
   - Also catches non-IBI callers (such as ad4062's st->trig_conv and
     i3c-hub-forwarded traffic).
   - Taking i3c_bus_maintenance_lock() drains in-flight transfers before
     the hardware goes down.
   - Small, idiomatic, and orthogonal to Part A.
   Cons:
   - Does not stop IBI handlers from running at an unexpected time; it
     only fails their transfers with -ESHUTDOWN (losing wakeup reads
     unless paired with Part A).
   - Must be called by each suspending controller driver; mipi-i3c-hci-
     pci needs separate SYSTEM_SLEEP_PM_OPS and RUNTIME_PM_OPS so runtime
     suspend does not block runtime resume, and svc-i3c-master needs to
     mark suspended in .suspend() rather than suspend_noirq() to avoid
     waiting out a 1 s transfer timeout after suspend_device_irqs().
   - Must not run concurrently with i3c_device_disable_ibi() (which holds
     the read lock i3c_bus_normaluse_lock() while waiting for a handler
     that may also take the read lock, risking an rwsem deadlock if a
     writer queues in between). Normal child-before-parent DPM suspend
     ordering avoids this, though i3c-hub ordering should be verified.

B2. Make runtime PM report RPM_SUSPENDED across system suspend (drop the
     held IBI RPM ref on suspend per controller, or change
     pm_runtime_force_suspend() globally).
   Pros:
   - Lets pm_runtime_resume_and_get() return -EACCES without a new core
     flag.
   Cons:
   - Weaker than B1: still bypassed whenever usage_count > 1 for other
     reasons (power/control=on, DW_I3C_DISABLE_RUNTIME_PM_QUIRK), does
     not drain in-flight transfers, does not cover non-RPM controllers,
     duplicates code across drivers, and exposes the svc-i3c-master
     uninitialized-completion bug. Changing pm_runtime_force_suspend()
     globally has wide blast radius.

Recommendation
--------------

Even if Part A waits for your v3 series, I think B1
(i3c_mark_master_suspended() / i3c_mark_master_resumed()) is worth doing
either way, along with fixing svc_i3c_master_enqueue_xfer()'s early
return and dw_i3c_master_runtime_suspend()'s missing synchronize_irq().
That closes the real suspended-hardware-access bug for all callers.

For Part A, once v3 lands:
- If everyone is comfortable forbidding i3c_device_disable_ibi() in
   dev_pm_ops callbacks (no in-tree driver does it today), A1 is by far
   the simplest -- with an opt-out flag (A2) only if a real driver later
   needs IBIs during .suspend(), plus checking the 100 ms wakeup hold.
- If i3c_device_disable_ibi() should remain allowed in .suspend() while
   still supporting wakeup IBIs, A3 (pause/defer) is the only option that
   covers all cases cleanly, at the cost of extra core/PM-domain
   complexity.

Thanks,

Bart.

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

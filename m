Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DC960A2602
	for <linux-i3c@archiver.kernel.org>; Mon, 21 Dec 2026 21:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KTWLfGDt;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cFdsb8Z3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	Mime-Version:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=r1wLnDSVv/vb6dCJLGrKlMzZ7gtW8UlQpsVdSMD4QA8=; b=KTWLfGDte3fmcYOfXPlPDlaKm6
	j1A4DWUbT3S5gyw/oKILCy2rPjCANqOLK+e5Hw0WE/uaAFQ9dfc9Hg8X+CZHmp6bFxZem+xePwfQO
	hsDAaiDtpOIb593NOvjpRQ9olFoUjaoYIfEymNf08FplLb3Trj+zPogl8Plec8Olu+jCrp6NrG2UW
	ecEO3I3FYtxcP06KZu7wkDSfL+grd/XdWSdABTB8GGpOPKG+qM6DTGa35J7Lv0SzXpKl2IZZdLkGp
	kx8Dxw659Sw6CtpeBEz0wJUH7mWtijt0hHTnO+hlwkl/VlXSNugtzXH1W0jSNoRu0dShIUZw3fRK2
	PHReGulA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfl32-00000009FUk-1l0V;
	Mon, 21 Dec 2026 21:36:00 +0000
Received: from mail-dl1-x1245.google.com ([2607:f8b0:4864:20::1245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfl2z-00000009FTw-44Q4
	for linux-i3c@lists.infradead.org;
	Mon, 21 Dec 2026 21:35:59 +0000
Received: by mail-dl1-x1245.google.com with SMTP id a92af1059eb24-1b608b74904so131666c88.0
        for <linux-i3c@lists.infradead.org>; Mon, 21 Dec 2026 13:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797888956; x=1798493756; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v8BWAdFkhG04R4Vx4ozZzcxBq2eG/8q1TTY7BNbuyfY=;
        b=cFdsb8Z3hzR5ComutKyj9GYsSJVsFbGeI88NAyj2Ln/1S5t/WMeqy9GQDARDmQEtTT
         chz+v/YNZwPQOaRp9tTGB78i4xHkO5qARJlxnndJKDunWYKHfA4ToDkQlu0wERMgdMHo
         h5jhazDTDM6Die1dqnaBN/ktoXnU6oLCuufW7Hua2FDpSbUNWkIOV9mXqw9KVAhayONX
         RvMgAoQvrroM/DlOj897Z/Saj/g63CE8UJLLlPFt318hl+wvRrV+G7la2n9zaLomNZrL
         H+dGEqBfXFhk0UD8iQ7h/yV7wy3WoUwL4pklAjwO4QHMITs0sqvFBIHPe0X4VjsMkgxo
         al2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888956; x=1798493756;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8BWAdFkhG04R4Vx4ozZzcxBq2eG/8q1TTY7BNbuyfY=;
        b=t7pIBcMi5MpoebF9vRaLd3kH+B20uwJslnj044BM1PJTfCMhaKdWmR/QvE90bOVqsO
         2fKCWyMwUvDadeYElZ2HbL46PvQuYKhCW2RkRrYLzwvHGOvR/n6KIuCSlWrDogbKYPxO
         MYW2MSC3iHBPeEPDGFoFmD/LJeo2rK/OZDrNnHtbWxg4ZpKPBEP/8Iug6900ZrC6tARj
         BhgIM5g9Zj47oim2VT/Xc6lRU0zhIndwXVoWvg8Bmj2+1IdTSYn6hIvj7pSEOzU9BaCQ
         OxwuWberLGfexRc0JfxzCj6+TrhWM//fFVPCPPi37YeH6mKg5yM7gFdyVJtCEzLWakus
         k2SQ==
X-Forwarded-Encrypted: i=1; AL+hErFz0iWZgOjDXojFid5+a5Xvv9e9Mr+ICscAcoFhZNpMSXcnsruMMqCrYiwmbZkbPmpzPi8PJCRDDOU=@lists.infradead.org
X-Gm-Message-State: AB4q+uEcnOLdCMwZNC/AcYT/Nqzq1dYtDgCPmVxXTuPVqK/4gyfhVy3X
	FD0GU8d29GUCzHaFvmSWNSkcyyKZVnzvMUEA5BlrTQ17Fp5OrPl7xMh9JLzAyHFqCqJR0c5M87s
	THOncOcUkwiJd5R1gr5Fcg4fZ5MgcbQ==
X-Received: from dlgn31-n2.prod.google.com ([2002:a05:7022:b19f:20b0:1b5:9bda:4c97])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7023:e41:20b0:1c4:35ab:565 with SMTP id a92af1059eb24-1c435ab0b88mr4686492c88.16.1797888956003;
 Mon, 21 Dec 2026 13:35:56 -0800 (PST)
Date: Mon, 21 Dec 2026 21:35:52 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221213552.3823273-1-samagazaryan@google.com>
Subject: i3c: IBI handlers and system suspend
From: Sam Agazaryan <samagazaryan@google.com>
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-i3c@lists.infradead.org, 
	Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_133558_014486_5AAD89AB 
X-CRM114-Status: GOOD (  10.18  )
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Adrian,

While reviewing my IBI teardown series [1], Sashiko pointed out that
IBI handlers run on a per-device workqueue that is not freezable, so a
handler queued just before system suspend can still run after its
controller has suspended. Before I write anything, I'd like your view,
since you made master->wq freezable for Hot-Join in commit 527756cb9ebb
("i3c: master: Make hot-join workqueue freezable to block hot-join
during suspend").

What can go wrong: a target raises an IBI while the system suspends.
The controller queues it on the device's IBI workqueue, and the handler
runs while devices are suspending, or on resume before its controller
has resumed. If the handler starts a transfer, as mctp-i3c does, the
transfer reaches a suspended controller. With runtime PM in the
controller driver that probably just fails, but a controller without
it may touch powered-down hardware.

Making the IBI workqueues WQ_FREEZABLE, like master->wq, would hold
queued handlers until the system has resumed, which also seems right
for wakeup IBIs on mipi-i3c-hci-pci. Two things worry me:

- i3c_dev_disable_ibi_locked() waits for queued IBIs to be handled. A
  driver that disables IBIs from a system PM callback would wait
  forever on a frozen workqueue. No in-tree driver does that today, as
  far as I can see, but nothing prevents it.
- Without my series, DAA on resume, which mipi-i3c-hci does, destroys
  the IBI workqueue of a re-added device, and that would hang on a
  frozen workqueue with queued work. With the series, DAA moves the
  workqueue to the new descriptor and cancels queued work instead.

The options I can see:

1. WQ_FREEZABLE, and document that IBIs must not be disabled or freed
   from system PM callbacks.
2. A core helper that controller drivers call from their suspend
   callback to stop IBI delivery and flush the IBI workqueues before
   the hardware goes down.
3. Keep the workqueues as they are and have controller drivers reject
   transfers while suspended.

Do you have a preference, or was there a reason to leave the IBI
workqueues out of 527756cb9ebb? I'm happy to send a follow-up patch once
we agree on the approach.

Thanks,
Sam

[1] https://lore.kernel.org/all/20261221211120.3778774-1-samagazaryan@google.com/

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDEC606A31A
	for <linux-i3c@archiver.kernel.org>; Sun, 13 Dec 2026 01:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lSQu2yr/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k0pPvjot
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	Mime-Version:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=GB7Om8L1fTtQ2WemPEZ/JRNIPnDuxFsegbG0vD9gaIc=; b=lSQu2yr/JZRbQloKrlRKrjRRoG
	oldtWhP1AnqDycKTQ7GDpxa1eXeCD2XFr6WNngunV896LalMZyEyKxi6//Cvo+hpSjlm2fEgK6Gxz
	9xdH2P7T7CaoQIp2IaKob5qFLD7ylPStDrfU9m9e1Y5JXfaEqrLAm7+0+vPySjmGfAIu/buZxSY6k
	1ETlkce8cK4RxNrDlZtl6XltZdgcLG205gUvT2/G/+Q0om1P3JHQqYGFcqcHd/Vs7O+lvpsdq4DQK
	0N1inTyFFZo7tMoolghskgLYSF6e+0bD/GFMZYuLSCpPGDGLalkrpD74HH6Cw90oimh3MCKGPg5Bf
	UAk6YFGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYpX-00000003sDZ-3HK5;
	Sun, 13 Dec 2026 01:56:51 +0000
Received: from mail-dy1-x1348.google.com ([2607:f8b0:4864:20::1348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYpU-00000003sDE-1sDs
	for linux-i3c@lists.infradead.org;
	Sun, 13 Dec 2026 01:56:50 +0000
Received: by mail-dy1-x1348.google.com with SMTP id 5a478bee46e88-33713e5e6daso2805245eec.0
        for <linux-i3c@lists.infradead.org>; Sat, 12 Dec 2026 17:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797127007; x=1797731807; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvR2ax/HNmM7mvUM+euwhnw8ZgY+BtbW0oAz2h3wbd8=;
        b=k0pPvjotLHmRdAfjuEwa6awAGK5a/je3ODXRQEYnwESHz4kYRBk5Qs1LOvNq1aRQ5h
         IAC6uR6HspXDPtpDqPCMbg9gRQAb9oyhIgc79rK6LfEQMzC0rIa7T6aCl4Kj5x7abC/V
         a5aJQj7fNkCxGidS/I4f6TE+lp0j+QpeFDplDsm3oVQFSnBSRr5QYOUmSaVbXsfzG4No
         3L/0DrfdAaqLQnEshbzF2NGZ78ck/kW+AhPj9/YCl3KeueFMz33SWVoZ/Y7YuSLwDK1N
         LwTS7jUsERblb7bdLmgAIPu3k4w4h9fkKOpebxTrshYGQX1KqkeyqhN22p9iZbWkr6qR
         4sDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797127007; x=1797731807;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvR2ax/HNmM7mvUM+euwhnw8ZgY+BtbW0oAz2h3wbd8=;
        b=Vd3jCe5g+wJBK9dF1PppHTzT04/l/RXtVoTXYk23TjhO/0ulMTb3pbjl97mTg0LVYZ
         jLNWKssJVDl00jqhIZLbbaTV6ixBgDoYCAlSSh6ENIMmP1yL5T5L6gA6Bw4/xGmwKZwf
         FFhllt98xVlqyE7r4FCdUC3p+2U24QJuf5vjJt0NwopaG1/fQyyqmkOtp1hjmCwfv8A+
         lfKIRzE3mxfOuZp+IhZxNihUindo3rp7TqJ9r7ZjkXE10T4Nxqh8jbx/Uqk6abGr6d7Q
         SPvSW/FpqbhDYeYWF5NTTn4vN5E44GYFlg7+jIrmqUPoWtr9UQJsQp8UvK1Ql/d3gZZN
         vCfQ==
X-Forwarded-Encrypted: i=1; AL+hErHUwg1qstzbYmTRq+YxkOgiOZnVyaPrFgyL74YDiT7ajTeUxeImzLJ6uezgl50oEsLISBwGAFeYlfI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEQ6aXhBtOl9J3XCaxYTesL6YAprcJrMWGUev+LhpFxJ3XDi+hP
	9kbJ32YexlYm2ew+v0tUxBuHqBWVVdtm6g79vrX39WDTUl1aN4Ij6qydJaNeHlAOIixgUidz8tu
	IzZRHBSLrBlJ9qBeuhMs//niNpZ11qQ==
X-Received: from dyvs23.prod.google.com ([2002:a05:693c:42d7:b0:387:30ef:f784])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6c20:b0:387:43db:4d9 with SMTP id 5a478bee46e88-389f63c7a6emr3870293eec.16.1797127006778;
 Sat, 12 Dec 2026 17:56:46 -0800 (PST)
Date: Sun, 13 Dec 2026 01:56:43 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261213015643.3390400-1-samagazaryan@google.com>
Subject: [PATCH] i3c: mipi-i3c-hci: Fix PIO IBI slot recycling
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Nicolas Pitre <npitre@baylibre.com>, Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_175648_494693_CBED0409 
X-CRM114-Status: GOOD (  16.50  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a PIO IBI has to be dropped part way through, because the target
address changed between segments or the payload grew past the maximum
length, hci_pio_free_ibi_slot() returns the slot to its pool. It looks
the pool up through ibi->slot->dev->common.master_priv, which holds the
device's struct i3c_hci_dev_data, but reads it as a struct
hci_pio_dev_ibi_data. The "pool" it passes to
i3c_generic_ibi_recycle_slot() is really the device's DAT index, so the
interrupt handler dereferences a near-NULL pointer when it takes the
pool lock.

Correcting the cast is not enough. The slot is taken when the first
segment arrives and dropped while a later one is handled, possibly in a
later interrupt. In between, the device's IBI can be freed, or freed
and requested again with a new pool, and a DAA that re-adds the device
frees the descriptor the slot points to. A lookup through the device at
that point can find no pool, the wrong pool, or freed memory.

Remember the pool when the slot is taken, and return the slot to that
pool.

Fixes: 9ad9a52cce28 ("i3c/master: introduce the mipi-i3c-hci driver")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---

Notes:
    i3c_generic_ibi_free_pool() can still free the pool while the slot is
    out. That is fixed separately by "i3c: master: Drain IBI slot pool
    before freeing":
    https://lore.kernel.org/all/20261205065552.2594113-4-samagazaryan@google.com/
    
    Tested on an AST2700 BMC running a 6.18-based kernel with this patch
    backported and one controller forced into PIO mode. The targets there
    only send one-byte, single-segment IBIs, so a test hook dropped complete
    IBIs through hci_pio_free_ibi_slot(). With the old lookup, the first
    drop oopsed on "pool" 0xa, the device's DAT index:
    
      Unable to handle kernel NULL pointer dereference at virtual address 000000000000000a
      pc : _raw_spin_lock_irqsave+0x2c/0x80
      lr : i3c_generic_ibi_recycle_slot.part.0+0x2c/0xe8
      Call trace:
       _raw_spin_lock_irqsave+0x2c/0x80 (P)
       i3c_generic_ibi_recycle_slot+0x18/0x30
       hci_pio_free_ibi_slot+0x50/0x78
       hci_pio_irq_handler+0x6f0/0x848
    
    With this patch, 60 drops against an 8-slot pool returned every slot,
    and IBIs and MCTP traffic kept flowing.

 drivers/i3c/master/mipi-i3c-hci/pio.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/i3c/master/mipi-i3c-hci/pio.c b/drivers/i3c/master/mipi-i3c-hci/pio.c
index 439578a6eb54..94760f99958e 100644
--- a/drivers/i3c/master/mipi-i3c-hci/pio.c
+++ b/drivers/i3c/master/mipi-i3c-hci/pio.c
@@ -125,6 +125,7 @@ struct hci_pio_dev_ibi_data {
 
 struct hci_pio_ibi_data {
 	struct i3c_ibi_slot *slot;
+	struct i3c_generic_ibi_pool *pool;
 	void *data_ptr;
 	unsigned int addr;
 	unsigned int seg_len, seg_cnt;
@@ -953,6 +954,7 @@ static bool hci_pio_prep_new_ibi(struct i3c_hci *hci, struct hci_pio_data *pio)
 	if (!ibi->slot) {
 		dev_err(&hci->master.dev, "no free slot for IBI\n");
 	} else {
+		ibi->pool = dev_ibi->pool;
 		ibi->slot->len = 0;
 		ibi->data_ptr = ibi->slot->data;
 	}
@@ -962,11 +964,9 @@ static bool hci_pio_prep_new_ibi(struct i3c_hci *hci, struct hci_pio_data *pio)
 static void hci_pio_free_ibi_slot(struct i3c_hci *hci, struct hci_pio_data *pio)
 {
 	struct hci_pio_ibi_data *ibi = &pio->ibi;
-	struct hci_pio_dev_ibi_data *dev_ibi;
 
 	if (ibi->slot) {
-		dev_ibi = ibi->slot->dev->common.master_priv;
-		i3c_generic_ibi_recycle_slot(dev_ibi->pool, ibi->slot);
+		i3c_generic_ibi_recycle_slot(ibi->pool, ibi->slot);
 		ibi->slot = NULL;
 	}
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831F4606A69D
	for <linux-i3c@archiver.kernel.org>; Mon, 21 Dec 2026 21:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U6iwD5Xg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LsEmZg7x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=weWomXQ5qq771GmBoNkuStAFS06kJB5wgh3zOOxMANk=; b=U6iwD5Xge2eEpJL8IAqt05zn40
	mwnf8U1gMtvT72LLWdnakMn3ZeyhM/8pUd2E5CDeNfAjWz0O7rAcCVgYDcO5NVFPtHIHmF8FmYJMk
	3Fj1JLR3co9ObPm8Qm4vVVEuw1vimdYpit44ARCqQjoREUXUzMYNUoZZOmd/S0wiopM+incF6gl/G
	BmpR8Yy14tHKi1bt003gwjqOnD0WGQYkG9rRSO1tGrQGHNcAqXIG5w3UoHhaUO9qUtHlxCWv3ECED
	mo/FIyeAbo8TJ5W72Zld5t2rL0MiVEwpTBXyyaWBC+QY03nSHQ/HTZP3ADRn/ODnxNdP2RqjhpEWH
	fDIE3WjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkfI-00000009Dnp-194u;
	Mon, 21 Dec 2026 21:11:28 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkfG-00000009DmU-0Hap
	for linux-i3c@lists.infradead.org;
	Mon, 21 Dec 2026 21:11:27 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-38ab915dc72so160538eec.0
        for <linux-i3c@lists.infradead.org>; Mon, 21 Dec 2026 13:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797887484; x=1798492284; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yk0k/riixTt9VsFW3C8ShCVPON7RoltJQoEcRxe/Kd0=;
        b=LsEmZg7xmMLS+fb+mbk5wRz0WXEWghrEJO4qMfk9FVgHaZvbA4Z3lp7eiKH2tH3LXt
         OQk2VUtkvtxY7NOtsjyd9/ym2GWy7Nn15C0qol5sLmOkYVL/C3XbTY2kCIP6TnaWBM3G
         5kJeTSr7XHe0v/ZDmgpvqX4SMHrPSSuoSRAP3yrggBiedl9v/pvxIfMAfmgPlC+Hn5K6
         cVhBGa7YST3TY83K8Z4FhhS0QSgOe4ESK/BGPi3bVErwH+ACdgFkj7gyiY3/GLhe8ufF
         M54WrB8SBaDl93hoX1fQM6VxYvBPJe502NWJArqlyRm5ci9IXHVabadJXuXpEcyKxt56
         5Rsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887484; x=1798492284;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yk0k/riixTt9VsFW3C8ShCVPON7RoltJQoEcRxe/Kd0=;
        b=qL0ER4PhDOHNJI6lNJBJBGLKDgAv77lM/mawyRs1wyWB6ubWHnpA4KtRdJmkON2UzZ
         NAtAR+CPTnPKwGB0qQsSU/9anQL5IxVcAveC2iChxnyhEptCG0mgZMkB1LLhhcEdsb7C
         +nmKvH/onMQzn1GnTZ/cQFkuPQss0pQvzOx+GUFOtcxTc2K/G3fC2dwUIEqMKG98Bh/K
         NIXpBWhG69JkVFyaBOGC6tuR8YI20iB1YLpVWHQ2q9w5RwghJ4VFL1butj3PGnVt5Bxg
         y91GJmInrs8QfoH8SOFPySPdOL8iIJ5XaVVADwVJJcJNvycOuv/h8HLhBSMsmv5FR+M1
         vkxQ==
X-Forwarded-Encrypted: i=1; AL+hErFL0IlvzQpowypCNoNR4hV+9f/8dZLAoR6CsnMooG7/hKoAZQ7lDSOSB2GjmrI1VBJ0GpsTgWEi21U=@lists.infradead.org
X-Gm-Message-State: AB4q+uEsdti/6jh9pWF0txXhiZwV+dyeIydIHZgY+nY13/q3n/knYZ/s
	h9wWriI18FWzxYUXvw8jQ+nj/AU7FPV/9cx2qnNqK0LR+fNdtqfyDwXWxCLQWfc02LyAOTLQ8Oo
	JjZKgq1NHEOdQAKC4UbWYSFMjNPjzMg==
X-Received: from dycnh22.prod.google.com ([2002:a05:7300:ce96:b0:38a:a6b3:8d38])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:7244:b0:386:c960:278 with SMTP id 5a478bee46e88-38a9a3621b1mr12293245eec.17.1797887484179;
 Mon, 21 Dec 2026 13:11:24 -0800 (PST)
Date: Mon, 21 Dec 2026 21:11:18 +0000
In-Reply-To: <20261221211120.3778774-1-samagazaryan@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261221211120.3778774-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221211120.3778774-3-samagazaryan@google.com>
Subject: [PATCH v3 2/4] i3c: master: Move generic IBI pool definitions
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Felix Marti <felixmarti@microsoft.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_131126_107433_AEC4D5BC 
X-CRM114-Status: GOOD (  10.54  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The next patch uses struct i3c_generic_ibi_slot and struct
i3c_generic_ibi_pool in i3c_master_queue_ibi() and
i3c_master_handle_ibi(). Move both definitions above those functions.

No functional change.

Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---

Notes:
    Changes in v3:
    - No code changes; collected Frank's Reviewed-by.
    
    New in v2, split out of the next patch per Frank's review.

 drivers/i3c/master.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 409545a6eda3..458063798acc 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -3691,6 +3691,20 @@ static void i3c_master_unregister_i3c_devs(struct i3c_master_controller *master)
 /* Approximate time for IBI handler to run */
 #define I3C_WAKEUP_PROCESSING_TIME_MS 100
 
+struct i3c_generic_ibi_slot {
+	struct list_head node;
+	struct i3c_ibi_slot base;
+};
+
+struct i3c_generic_ibi_pool {
+	spinlock_t lock;
+	unsigned int num_slots;
+	void *payload_buf;
+	struct list_head free_slots;
+	struct list_head pending;
+	struct i3c_generic_ibi_slot slots[] __counted_by(num_slots);
+};
+
 /**
  * i3c_master_queue_ibi() - Queue an IBI
  * @dev: the device this IBI is coming from
@@ -3737,20 +3751,6 @@ static void i3c_master_init_ibi_slot(struct i3c_dev_desc *dev,
 	INIT_WORK(&slot->work, i3c_master_handle_ibi);
 }
 
-struct i3c_generic_ibi_slot {
-	struct list_head node;
-	struct i3c_ibi_slot base;
-};
-
-struct i3c_generic_ibi_pool {
-	spinlock_t lock;
-	unsigned int num_slots;
-	void *payload_buf;
-	struct list_head free_slots;
-	struct list_head pending;
-	struct i3c_generic_ibi_slot slots[] __counted_by(num_slots);
-};
-
 /**
  * i3c_generic_ibi_free_pool() - Free a generic IBI pool
  * @pool: the IBI pool to free
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

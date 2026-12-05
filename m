Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83D6606A33A
	for <linux-i3c@archiver.kernel.org>; Sat,  5 Dec 2026 06:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BDWYZoty;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kwNRNFw9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=nC7sl9wIBWNe858TioUypA3cmmtaPzmcoveYkegSf9g=; b=BDWYZotyoVzEE0HEf+xCacvebo
	55lk30bZTzptn8fBgdhgdAMdKx0CoNoydB1dlPYrgRQz2LbFTb4uxLlY2mqINxiX4zxzoV1shL3zW
	tVcRUPlrNOUWIrYz80knxjJJQqkMWWAttPI6qkZriyJ/nse1D9oqcVJH1ebPrGAqWTGM3yiK+dQI2
	FcpmjzssWJqCxJPAWDO5lX8k38m8SzORt7XlgunCImANxOdVE/SC1iVs8vEij1ibgPksCDrB0f+uU
	l21p6X6U4mClNgBf8PLQ0k4zgCtadRbS/vq8AoPCyOaVAyWsOnw5t96VncgRLsenKq2Tfp7CdlnVW
	mFNmUgCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjgi-000000026C2-0UuM;
	Sat, 05 Dec 2026 06:56:04 +0000
Received: from mail-pg1-x547.google.com ([2607:f8b0:4864:20::547])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjge-000000026A8-2J53
	for linux-i3c@lists.infradead.org;
	Sat, 05 Dec 2026 06:56:01 +0000
Received: by mail-pg1-x547.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso913742a12.0
        for <linux-i3c@lists.infradead.org>; Fri, 04 Dec 2026 22:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796453758; x=1797058558; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LlCsVaEdJK2qY9uJavIiMF8SoU7N66N3cXkU0SYFEYY=;
        b=kwNRNFw9jizM0O9AX55D9wShaZYLAp0TOUEExaaYaaYNgsVMea/OlSmWAQvjV83dgq
         Io6fCq2pvxe6dvPatvXX4ViC6BEFtuUoRTbCmDMZ6QiN2wsrZ2opznUsh52ycuc5zIUD
         ihs90AF6HnnZ//aWjNo10OW2vIEptq8av1CPGWbIPx+YO92PViQU2RhbWvKiiAQ16buL
         aXFtsw6tZqjdmxI+MLTPobpb43PD4AW2hn0eXMLuvnorrJJbruOn2yF9X+yZM2hxipQC
         13JxwyDCLhw67dnrEjpeRhmBUvoXOzLMotXRg7Vd1qqw4WKDdYiQrqWdL8KS2PH4EvF5
         loDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453758; x=1797058558;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LlCsVaEdJK2qY9uJavIiMF8SoU7N66N3cXkU0SYFEYY=;
        b=oH9WPYX1MiDkk9WGMQBUQV3b3FG3UCa5sWJuxLImiTT/nSV8E9eLK7ly2GMtYPdQr2
         Q//I2ZxmS5Oq59CIXINoMxhQJD9PtFu3hi0TDM8dquuNkw3Bic7d5tLETgsrLKN9OLec
         yO6q+dMHSzOFy3K6hBgkWRi4MPe3zTgpsTohpHobK5VB+pgg2VITtfme6JpE6g9u2QwD
         rIpdKoTgCrdfjth8JEEmZ9F0/tJ4v2CwQvsoH7FTZtNfb/6Ks5S4tei+FTjQ5t2UuNzo
         i0yoT7TRBFiTJLH9rJ20Bu377fFybuUaG+TV8yLwnh0NuLSnxrAYi/WAAt1g6ZXMD/l6
         K8vw==
X-Forwarded-Encrypted: i=1; AL+hErEG7r2nXFy+E0kYQwd3T49+j9PfssVS1aF4iczhuYOOXOuJHicSMr9U+RbeZrFFhS1nqN7wD2wHqcw=@lists.infradead.org
X-Gm-Message-State: APuU4Z/qJW2dvo2miU44ZftWxMD+gNcc6z8ENA9fjwdXjv+i925km0JD
	+UY5VI0vesGbS0mV2xwoJt3fF5uMDPU9Bw3MiAVCEw9BFbeEFyydaaH3zlGH021NJWq/Frza4RW
	kBXBgAGyurbne3xHd2tZfDJ+zbZ8v6w==
X-Received: from pgfd22-n2.prod.google.com ([2002:a05:6a02:6556:20b0:cd8:c6e9:7c0a])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6300:8811:b0:3e2:799:f2dc with SMTP id adf61e73a8af0-41561d360c9mr4410518637.40.1796453758168;
 Fri, 04 Dec 2026 22:55:58 -0800 (PST)
Date: Sat,  5 Dec 2026 06:55:50 +0000
In-Reply-To: <20261205065552.2594113-1-samagazaryan@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261205065552.2594113-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205065552.2594113-3-samagazaryan@google.com>
Subject: [PATCH v2 2/4] i3c: master: Move generic IBI pool definitions
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Bart Van Assche <bvanassche@acm.org>, 
	linux-kernel@vger.kernel.org, Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_225600_592660_62707908 
X-CRM114-Status: GOOD (  10.35  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
---

Notes:
    New in v2, split out of the next patch (Frank).

 drivers/i3c/master.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 2bd1bd25c674..17f9e8025e49 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -3660,6 +3660,20 @@ static void i3c_master_unregister_i3c_devs(struct i3c_master_controller *master)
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
@@ -3706,20 +3720,6 @@ static void i3c_master_init_ibi_slot(struct i3c_dev_desc *dev,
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
2.56.1.915.g69d5ec7298-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154B7606A683
	for <linux-i3c@archiver.kernel.org>; Sat,  5 Dec 2026 06:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tvpeT5WT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A9tjkp/v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=1BgZElOPSE4WEr73qCJlXPnDoduqYFx4T9qajByIc6w=; b=tvpeT5WTGHubQzTKcHZoRgxsrf
	FLlTWXoOuxVTWBPVZ5KidLwS1KdOZ6j2rk6eUwpiL21hyULXVMaAi+FPw5TlvE2Bk6sK2WeBjnNfG
	CjOk5tdCvd95P2eKHSjImSLUloFesIhx32sn5z18yKzfeeSCtK8BqrKTJzvfX/Em4YPGsqspMZELJ
	Ct201Vh7F1/ialwquKqmXWpCbdig+YvAXXVNckU3PA/YMaE5/RMpDLC2yoJXOy5XCekO85yro23As
	BP+zm7+iZ4N8lAE4D1D1PVRNFjFt9TXdba6m8CdojkhRpv6yWcdxb7/UFBXLE/H1QNzZf7wuzjVkI
	+v9Ewsuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjgi-000000026CK-35Dn;
	Sat, 05 Dec 2026 06:56:04 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjge-000000026A6-2yp0
	for linux-i3c@lists.infradead.org;
	Sat, 05 Dec 2026 06:56:02 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-386c3309469so3080112eec.0
        for <linux-i3c@lists.infradead.org>; Fri, 04 Dec 2026 22:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796453757; x=1797058557; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tk9i2CLAzSg2UUu+xETPUZ2C/Xact7oPrQVZDIGDX68=;
        b=A9tjkp/vgZ+qEW0i1e0pU1/Y7APLGX4NDljCllZ+oypbKHNfrWC5+XClplVLkfTWyt
         rMsEFgRLFxOVL6Uj4vVf5jaG5V3NFB1TUwa1gKOygfoSVXVHcEcsrlPqR6fmOZ14xKht
         A9z0rWq58NJ3s3SGmyFXVOstADfKuyWQlWin5/sndZ9Ec0H9Spen19tR4MAcBN2Fs7dU
         gu4/BcOrXvViezyWC8l1NG9wbhmRw69tHwA0CjhEzL6nUvtQVPhpKCgcI1LY0XsPy7Xi
         cDfgimgwVygI6HmbY2g5p+32HejHeLAzEyy2rwYaJRM5xCOEVAJ9KZVdHdHMqzjGXfk6
         P0UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453757; x=1797058557;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tk9i2CLAzSg2UUu+xETPUZ2C/Xact7oPrQVZDIGDX68=;
        b=Sq8RJ7cwaEXgwkl/9PfkG3xVLFt7hXsp2hBrF8EbruVLdwhoh5YbjCsbce9z2quZlu
         aN3Vu4SEH7k39GIQRlpyOrfplujhElGMS8vSncCmGZJIe4/dc5nY1o78kOzLY3wGsc33
         z0wfHWHYum7/jUeDz78Yn+Jmv3qulJgbPZVhbGctRhwyb67ZAzMeZqd20pd/9IPIrzDv
         9kSzU5p4di1vPlOkq7CgHVbeD+WIsoTGl3sLS+GK/RF4dZ2NwXBjwusUGRUZlDQ3Pdhe
         rsgG0/QF1bVh9COcQxMJuNugXR2DnlHXyldviIH1+kWTLQCXQNoBIkSQMGcbvC0oN+6z
         kxZA==
X-Forwarded-Encrypted: i=1; AL+hErETRs2qJSSiBio9OtGnEBpKWThuYKVUnweqWC8tdy5PVmrvWOkOyLMDtl19AXgHvmSR5t1F6HLcvRw=@lists.infradead.org
X-Gm-Message-State: APuU4Z+glmCAlTZnuS+H5SOQvpGVTv4ZZMZmmmAI0xMPfwHd7nMxcXYU
	DlT4vYkqyo0UBWJPH7N6lUQ+PqyX84zfRX3x6BEobknozA6fuQM2yFxdzE2rcdpek5umi80Tlyz
	YhD/GQXUC0kuKrcWTuEXiRDLpzSMCFw==
X-Received: from dlbps10.prod.google.com ([2002:a05:7023:88a:b0:1a4:c892:b166])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b184:10b0:1b5:514:6a23 with SMTP id a92af1059eb24-1b5d70fb6b8mr4030224c88.13.1796453757131;
 Fri, 04 Dec 2026 22:55:57 -0800 (PST)
Date: Sat,  5 Dec 2026 06:55:49 +0000
In-Reply-To: <20261205065552.2594113-1-samagazaryan@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261205065552.2594113-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205065552.2594113-2-samagazaryan@google.com>
Subject: [PATCH v2 1/4] i3c: dw: Fix IBI slot leak on oversized payload
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Bart Van Assche <bvanassche@acm.org>, 
	linux-kernel@vger.kernel.org, Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_225600_796599_A32F4DED 
X-CRM114-Status: UNSURE (   9.61  )
X-CRM114-Notice: Please train this message.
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

dw_i3c_master_handle_ibi_sir() takes a slot from the generic IBI pool
before it checks the payload length. When the payload is longer than
the device driver asked for, it drains the IBI and returns without
giving the slot back. Each such IBI leaks a slot. Once the pool is
empty, every later IBI from that device is dropped, and freeing the
IBI makes i3c_generic_ibi_free_pool() warn about the missing slots.

Return the slot to the pool before draining.

Fixes: e389b1d72a62 ("i3c: dw: Add support for in-band interrupts")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---

Notes:
    New in v2. Patch 3 frees a pool only once all its slots are back, so
    without this fix the leaked slot would keep the pool allocated.

 drivers/i3c/master/dw-i3c-master.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
index 76875301b5ce..9434d1383033 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -1486,6 +1486,7 @@ static void dw_i3c_master_handle_ibi_sir(struct dw_i3c_master *master,
 		dev_dbg_ratelimited(&master->base.dev,
 				    "IBI payload len %d greater than max %d\n",
 				    len, dev->ibi->max_payload_len);
+		i3c_generic_ibi_recycle_slot(data->ibi_pool, slot);
 		goto err_drain;
 	}
 
-- 
2.56.1.915.g69d5ec7298-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

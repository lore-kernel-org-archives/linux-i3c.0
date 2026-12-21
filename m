Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70797606A699
	for <linux-i3c@archiver.kernel.org>; Mon, 21 Dec 2026 21:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Avv+9dCo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LpRGen3b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=2Y8DEYRT30HEtAh74Wi7K3GN1qF6jiXheIs02yurIk4=; b=Avv+9dCo86++VvM6oeUgvW6hvu
	zzR8eW//JjjcYVhbfWA2UugvoP2LSzHoIvPj2xaxzaf6QKsRggP1zoXkhHP5m4b1unCGB7PTlQsjM
	BMljkl4P6bfQa66Nl54Wllsxt8piFfBs8CEsYKbec4llBF/o8vCH58olHF2CSLHssiKkO4CHkIxTj
	y/OWz4qUpD4ngIgPSsV68Zg0g3WvppeNBgAmaI7WFQWC2a3Um+bgimseCTYpkZ2//9SSQo3c6SXuO
	9vS0ZeJp2isxNq2vZy0ccr+gANNTaIOL4MoQXD25F1I/X7pXvy2HkYLpExbDUPa4dw+LMIGQchm41
	W1PmV03Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkfH-00000009DnM-0oaa;
	Mon, 21 Dec 2026 21:11:27 +0000
Received: from mail-dy1-x1345.google.com ([2607:f8b0:4864:20::1345])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkfE-00000009Dm1-4842
	for linux-i3c@lists.infradead.org;
	Mon, 21 Dec 2026 21:11:26 +0000
Received: by mail-dy1-x1345.google.com with SMTP id 5a478bee46e88-383ec96a7deso202596eec.1
        for <linux-i3c@lists.infradead.org>; Mon, 21 Dec 2026 13:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797887483; x=1798492283; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fVHHo5aFoV/R9u1GDIAYhVvwaAdNBqcee6jVWXUxvZg=;
        b=LpRGen3bdhb1KEJsN0wyjs058U9yNUWziKVV+vsila2AEwvaiCJAsL2FhPxwGPvtu1
         0iwI7QfEOm4WdygZIxsSWX2xY5Y1m+9CsE4olPSiYrFoVHLZbtQQF4WOWkzA5n+5Syw8
         PVt0oa4hmVYE4Ni96ibwpGfcLuMnfCO4/sHN4Hh+T5OnWLZJt2lYot+/uX7mmPoNg1c3
         LXsfHwA1SotQDdQnFQyIkcY4ddSVpw/H0ImL/8kcvWlFAikJOV55b1ZDnMZcMXgnBdUJ
         HP3GzUGzNzyBKNYp8I+6QKEuaLCBFb05WQIuI561m6cYASnPOwvm2x8mVG60pHMHsPX4
         xYKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797887483; x=1798492283;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fVHHo5aFoV/R9u1GDIAYhVvwaAdNBqcee6jVWXUxvZg=;
        b=F9fmGZR3gR2/AmAS2EaOcn+SChDbBAgUDPfklHKrnR5FicLX+FDpXv1FAr2WEg5Id0
         +oMdgesU4sl4DVnRvfqljIok2Q/hkPTROjAnpQa39ccBjAg7V5MElGNo0Zf0/spWocVW
         U9tcVbmJDTJkTsGohiCY6wNUrhAjCaGeO3vqB2uCtsa12fHSPhiIigy0Y860TCDIPLE7
         HZ9FAQOmaq0SIP+ZyQckHNWRPW+jU+fPDC2/RABw53cjjen0sYNRixM7lsK24yNg2ItS
         259heCjPNUPuT8QTZR2HHhW2O3QPTEzR+FmTNwuk8u2HlS7Ab9ukADlnstxfdTd825kA
         lWSQ==
X-Forwarded-Encrypted: i=1; AL+hErGJ611fkf/u+YN/uemKzABt0xIcq0bQo5MM30bb3M9rXgTehJCu/KsD+BvaqvQtFteIhuKxUVl2cZg=@lists.infradead.org
X-Gm-Message-State: AB4q+uEwksWCpdH0sd2z6UlsjxMCj9X05Y8jD5ZvxHTw67vwOBYZtlah
	jUSapYyvKPuEl+e504Wmv1TM88Gr6VtboA4WIax5jqnNhs91BwXyZ6bgmO4knZRa9zUZhXtq5rS
	W1PEugUIw6Yi3sMCI6jFKvqsb7rAX8A==
X-Received: from dybtr3.prod.google.com ([2002:a05:7300:f543:b0:387:6d09:a4ae])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6145:b0:386:959c:11ac with SMTP id 5a478bee46e88-38a9cf5b122mr12404963eec.6.1797887483108;
 Mon, 21 Dec 2026 13:11:23 -0800 (PST)
Date: Mon, 21 Dec 2026 21:11:17 +0000
In-Reply-To: <20261221211120.3778774-1-samagazaryan@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261221211120.3778774-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221211120.3778774-2-samagazaryan@google.com>
Subject: [PATCH v3 1/4] i3c: dw: Fix IBI slot leak on oversized payload
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Felix Marti <felixmarti@microsoft.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_131125_020708_2C74E417 
X-CRM114-Status: GOOD (  12.52  )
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

dw_i3c_master_handle_ibi_sir() takes a slot from the generic IBI pool
before it checks the payload length. When the payload is longer than
the device driver asked for, it drains the IBI and returns without
giving the slot back. Each such IBI leaks a slot. Once the pool is
empty, every later IBI from that device is dropped, and freeing the
IBI makes i3c_generic_ibi_free_pool() warn about the missing slots.

Check the payload length before taking a slot, so this path never holds
one. An oversized IBI is then also reported as such when the pool is
empty, instead of as "No IBI slots available".

Fixes: e389b1d72a62 ("i3c: dw: Add support for in-band interrupts")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---

Notes:
    Changes in v3:
    - Check the payload length before taking the slot instead of returning
      the slot afterwards, as suggested by Sashiko and Frank.
    
    New in v2. Patch 3 frees a pool only once all its slots are back, so
    without this fix the leaked slot would keep the pool allocated.

 drivers/i3c/master/dw-i3c-master.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
index 9e65268948af..835cd36422a2 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -1474,18 +1474,18 @@ static void dw_i3c_master_handle_ibi_sir(struct dw_i3c_master *master,
 		goto err_drain;
 	}
 
-	data = i3c_dev_get_master_data(dev);
-	slot = i3c_generic_ibi_get_free_slot(data->ibi_pool);
-	if (!slot) {
+	if (dev->ibi->max_payload_len < len) {
 		dev_dbg_ratelimited(&master->base.dev,
-				    "No IBI slots available\n");
+				    "IBI payload len %d greater than max %d\n",
+				    len, dev->ibi->max_payload_len);
 		goto err_drain;
 	}
 
-	if (dev->ibi->max_payload_len < len) {
+	data = i3c_dev_get_master_data(dev);
+	slot = i3c_generic_ibi_get_free_slot(data->ibi_pool);
+	if (!slot) {
 		dev_dbg_ratelimited(&master->base.dev,
-				    "IBI payload len %d greater than max %d\n",
-				    len, dev->ibi->max_payload_len);
+				    "No IBI slots available\n");
 		goto err_drain;
 	}
 
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

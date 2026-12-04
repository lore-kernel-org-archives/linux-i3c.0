Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5E9606A32C
	for <linux-i3c@archiver.kernel.org>; Fri,  4 Dec 2026 08:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M0XtvtLe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vaK8NUpY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Z7um62j31Qef4+C+FJA2jhkZycWKvYVuH7gnLiSC8DM=; b=M0XtvtLeTG9gmfaw1ZzQng5xjG
	Z0g6Mokc2jsnuKP2wO+tEsHn8kdfliu2UMRPyWaQCsfei9Q2yLqGQMms6OfhT1SM9WsdhelwKjxmL
	NTNhD3ltm0fpIDY9TnrDekcDnewlmoDaM4DqmSMblCrzYhQNQd0gIdhY5G5dxVhXLY548SXouEDtG
	n3saICYop7Wuwg9VMkk7UiY1Npl/AaCr7qZTpskEn6WjRH2rqTaB119e8uCzxsgPsrDb5OnzN8C4v
	6aojWxIIAhBs9k+NgbEUnAMoJUYEvyvU+OHDyncNid13qHc2XkeCg2TMXgzBPIXfiAevmDhotFcd6
	bBo3zCog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOXt-0000000H6Cu-1lRV;
	Fri, 04 Dec 2026 08:21:33 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOXl-0000000H66g-3UYH
	for linux-i3c@lists.infradead.org;
	Fri, 04 Dec 2026 08:21:32 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so488813b3a.0
        for <linux-i3c@lists.infradead.org>; Fri, 04 Dec 2026 00:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372484; x=1796977284; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3o2iTF7pzlejWh/C7+HBYVZtGE/L3cCveCC4oJXOk8=;
        b=vaK8NUpY9MQkSlnAODKV5tNHR44+/AgdYraQkf9m68tq9ZqANwmXW6wnkWPCgueG7W
         /m8KMCAJEGdDumnU5O7gBRFJ8O1KdkouDswOI/YhoQHFWKCLtHEnbaOyPgp95DyA+lnI
         rbEAVU1khFK1cZxJ2RyVKhGZbeZbi2Heuq8f8JO/AG6seFXHGp3CsaGYd5U4WoC6vxAU
         gS//WfHD3IvB6EmR5tCi8k2w6TrNQuBlsUPXzZGN412CKbDYStC3OJZ7VTH/rd0e1pir
         d/yGjnl3VXic+1rQ65s0IVaZ/HmpM2c2O9O9E7m9OfAX5qLat++F8Gq/oqX8NFePq/Ui
         s2rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372484; x=1796977284;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3o2iTF7pzlejWh/C7+HBYVZtGE/L3cCveCC4oJXOk8=;
        b=u4NGTsAUwIkdZZfZCyuGtizBOSRMWT1WieohhCobtk5w2jQqEIhU/HnIc3eG2THmvv
         cCpdB70bIdiIXI3HFpsS7XeF1jpuv0lrWDol+yZK/Jg5J/3zAM+ogGZaP9bZ3NmV+cvS
         2ZBsKBJxjhy4AW6+TX+jfxTQQScAI2G6NZIMYQyZTdHwsUQ316h/KsA66G/JYp0eSPAO
         yzhL5THA0g0s7Ha9IVeeUX3i8WOgigHHhrTud8cL3hh7ikxLtmglVTerQHcPkp2rROng
         MOKEEpP+MPhcokKqsu5ZCMfBLIq6O5Plc63hzHVpYDMxg/7gAhTW/zEMcTP5QIQAoxTP
         Eljw==
X-Forwarded-Encrypted: i=1; AL+hErHCko9jFKTrm9LSgzBT3KRWPVpp9UvutrxovH2Y7d5riC0vriENWkY9UufEb93DOkoJT57XBC89fN4=@lists.infradead.org
X-Gm-Message-State: APuU4Z/fobebV5133iO+3jHWgUbHiy0hmL7oL+ZkwE4BVGnK4yNp7SRX
	OMRfO49XnWfcDopWAtRxzPMUTncNTIcp0tg7Z5aKNqY//2Uz0JaazR2s
X-Gm-Gg: AZFdTZdBq+EqoABNcc4u6dyqfoG6D26dlcNsE85Nsjqp06SFhtgSP/I7nYbr4kqMxDJ
	i96MTtMVGlkRDnsp6Qrb5L0mmJ3gEFOXC3rXHmcNtTIloCHraZoZUTSST1y4OXlp+ZN6HSSoc+W
	wN8/Zh9mTuvunOGGow/ZD8JcxK8L7FYHAfqbuzseT6u4/PpQpYGN3V4cZ6zQT/xy0mR3Zdd7aT6
	FXksw2LDM6FnRgaxc3x/O3WoKF36WlsCgogampcC++rCqaGpKERJ0FOu3Y+qKBCwn5k7xzzH0+T
	Iqk/oP2KQX0hsT18Y+rFFAl8A1Q6OqubY8AdOnhH6fuouezVdEWdYR2LnOzqY2kDJHj5bI1WEd2
	jLKrO5igGPCjaknGuPTATCcV5XZ/vhqKq/vBI2nZJo4RRDhm3B1qvQkYaFW9jJjjoVYCkmtdZPf
	rxxsfGcu9HGp87V7JlW83uVz5NNs9ALo4vRJaDJEArEAJvbLfyW0Iy0z5npKnuHUD5ZB7fvnFoe
	A00Z3DSfG1YHJOjUwCagPjc3ov82hrGzdbVBdL52KQBBxjb+f5QpOjQ8yO3YhygNI3JdGZlK4fG
	Gig+70FbjVK+RDBR/FW75YfaYUdSD75grz36BlaNHwKBqCFBOZItZA==
X-Received: by 2002:a17:90b:4b8f:b0:3b4:1714:5bfc with SMTP id 98e67ed59e1d1-3b5e06aae54mr1133036a91.61.1796372484526;
        Fri, 04 Dec 2026 00:21:24 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfd3c477sm1098624a91.4.2026.12.04.00.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:21:24 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Louis Sautier <louis.sautier@ovhcloud.com>,
	linux-i3c@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] i3c: dw: limit the DAT depth to DW_I3C_MAX_DEVS
Date: Fri,  4 Dec 2026 16:21:19 +0800
Message-Id: <20261204082119.2977813-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_002125_904892_13D6BA8F 
X-CRM114-Status: GOOD (  10.38  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dw_i3c_common_probe() takes maxdevs from the upper 16 bits of
DEVICE_ADDR_TABLE_POINTER, so it can be up to 65535. devs[] has
DW_I3C_MAX_DEVS (32) entries. The DAA writes devs[pos].addr for each
free position below maxdevs. dw_i3c_master_restore_addrs() and
dw_i3c_master_get_addr_pos() read devs[pos] up to maxdevs. With a depth
above 32, these accesses go past devs[].

A controller whose registers read as all ones reports a depth of
65535. GENMASK() in probe then shifts out of bounds, as reported on an
AMD server.

Limit maxdevs to DW_I3C_MAX_DEVS.

Found with a CodeQL-based static analysis tool and compile-tested only
with W=1.

Fixes: 1dd728f5d4d4 ("i3c: master: Add driver for Synopsys DesignWare IP")
Reported-by: Louis Sautier <louis.sautier@ovhcloud.com>
Link: https://lore.kernel.org/r/55935d9e-a647-4cd0-86a0-915c4aebc302@ovhcloud.com/
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/i3c/master/dw-i3c-master.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
index 76875301b5ce..fd0b7be34e7f 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -1772,7 +1772,7 @@ int dw_i3c_common_probe(struct dw_i3c_master *master,
 
 	ret = readl(master->regs + DEVICE_ADDR_TABLE_POINTER);
 	master->datstartaddr = ret;
-	master->maxdevs = ret >> 16;
+	master->maxdevs = min_t(u16, ret >> 16, DW_I3C_MAX_DEVS);
 	master->free_pos = GENMASK(master->maxdevs - 1, 0);
 
 	/*
-- 
2.34.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7DB606A31D
	for <linux-i3c@archiver.kernel.org>; Thu, 10 Dec 2026 08:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=05D/j5tP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cVj8tx9v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=65YfN9pmXE6vRBbeuAC46pFqwQTfU09339T1d21IK9U=; b=05D/j5tP4xnAdF24p/W12tKklt
	xRBdF8XouOYBcc0XzkaVIP5+rrZbdBPH6LI7diZajC6iTvELdpBfAX8eTW2E+p+KxBgH14D7XZNbj
	m+OgK6/iAV92dcqi9oXPa2thv4+K51bCedc3EN6eTkHL6TUjz+XcOCoYGTy+TrIE0dsZ0qePvgbMN
	2jDwgEdg68E8DZdBmcecLTg9bJQ/514zIj/xAGM3JT5PWxldIchHjkmgPubEFEWETtrxLwOC9H/8G
	ZvIQQdy2sCzwYKho4t7vBKHdxGTO4r0LsA8Vw5Y5V2z20epQNg8hgOG9ouoj+PoHtknK8a99Que2p
	odBA5mRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZNn-0000000E7hj-3FgK;
	Thu, 10 Dec 2026 08:20:07 +0000
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZNk-0000000E7hM-4Aix
	for linux-i3c@lists.infradead.org;
	Thu, 10 Dec 2026 08:20:06 +0000
Received: by mail-yx1-xb12e.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso439951d50.0
        for <linux-i3c@lists.infradead.org>; Thu, 10 Dec 2026 00:20:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796890802; cv=none;
        d=google.com; s=arc-20260327;
        b=mRB2AuBXxT3tgQnK3gptz6VxABcZJ1pCqaxylwzzB6eTvJiKNf1lQy0fRlgXUYKwXr
         6rnFnF+EnsXPS9S7/dVo13wMX6QgAzlHS9BIcqxUJAXhJPhXggqX8OnpffqqzUVf2gDm
         zxSnnvn3FiDQdMp/onNr5I5yQ6jGPI2wK9oopI90ZBjDVDOIpAyLvn2beG1jC2YYQ/7f
         7TZRSuflQ0fe/i9rGMhndwDuu2kIdHmgO/a6pZTwJo0wpZX1onx2umna56bUG1mkhcVF
         CP8fM0DWEL8ahcX+8MfxEjNxRI1EAKQwIacW4DKvSKssgiaoQhhZPNwYf4ztLq7FmtNp
         vSnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zq+wGUoOOnqfVkpq/ezE/D4g6SpRnloR5EU6F40lq80=;
        fh=m68M4ln2bzNQECTTE8Don/1WuN0z64qRANC65/dJmsw=;
        b=OvD5H482VkN84UTpNrxijTNBTN6zMW7JcTMf4R2O9+832RZkDL6lYBpjinLj8L4ksD
         AjAOflbxMFCa0uZQWs/xxbNMKD9HsLboV25axlIVrLialNw14o1BwqELtQ0UlypajyPo
         56bVa/pkF9ikP6owb3X7fwe1jYTfygF3swcQqdIPnxK3m5aHEoUNdyXjSWz/iOdGnrNr
         qQjQwFDG0Mqm8hbgdSuwDlpf8Uk7irFY+MXDGApIdm2HNnpwyVrbiYLBuca6aSJdIMRt
         upO9W9EsBbIE99bKcZNIK0yzccx4sFXnv0XcoojhnLQ9n9POnKiweBgFxWTpLhsbtf4l
         c0JQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796890802; x=1797495602; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zq+wGUoOOnqfVkpq/ezE/D4g6SpRnloR5EU6F40lq80=;
        b=cVj8tx9vtcOmHO5Ofsuudem1MufY1fGjCDOfYEun10o8REDbenG1FwJpLFLKTc1v48
         19XBo83RIro8Q/Q3HIP29RfRuoRbUjsgmA9L4LOXwNDHxFcog+9XWm5zmAbj86VfWML0
         IXaugmRN9NclRNgQJK1asRowVicR+7AYipkqNF0i35k/oyzPhTMp+JA5xfY3weB1ob9T
         txOaI35dQNfoc4Ts7BPYnZLZZoTwqNuUDYP+A0txJWxmEQCyEg5nv+0Ys/oLYs7Z93Dx
         BbjfGR/Os5zS/IDr1oGWFrrPfzpCNqu+pqGRwFuF80PrqgSqWP0FhCB93PuhA2+nxgWz
         aWxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890802; x=1797495602;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zq+wGUoOOnqfVkpq/ezE/D4g6SpRnloR5EU6F40lq80=;
        b=lqSgBomiupUhp3Rlwx2pWb/9Rh4KqyMnA1S2OgdO4BxMhr1YnvBMjtCBUbCG4FWNIM
         dcWHBj9FXcrNyyEEqygnjTHdrUpp95mSFTjDidTdo4FSHNHsFmTYF5fOGgVGtGVa3IlK
         Z6j5t+xhXIsfU6ncwiD61IUHF8bKUe6anVWIV8Bh+U9A1wrD92TgqFwMwT66QU7PMFeN
         fP0wZvAiNLry7iQFWWjqW1bXAhWMu2W5a5D8q/JIMp3NJ8ZyfjeritY+CFUmXxgcbT3J
         bS8yfCvaOVbjuYY/79PMO8b7vBzcn6ZPs/sliJA5c7vlcBSr5qlZvhZQNGyA6uSFER/v
         ezfw==
X-Forwarded-Encrypted: i=1; AL+hErHxzdybdyReCrCvh1WeWqKGeOktAkWIam6G3Y4BxXZCFnfVyTL12qdhUXx1BLIqq9Y74/9HcT1rccA=@lists.infradead.org
X-Gm-Message-State: APuU4Z9/FaNDqRKe2zpRNgqeDjorFLaXDeEHHqDFfbJvvJg7eVVCa3PA
	hzb9wedmz5M7186/yCMAsFw4rd+8U33EkTYjqHR/n9ICsawCcveUYYaai2RKVCPfETWGaYgVXRA
	U53Mcg5oRCAtGyMKE009N8iwzCZYSllGTvf8kKPC6pwgVOIY9Q5By7aWIqxo=
X-Gm-Gg: AZFdTZev75b2UO57ayR2TxxdI76QIBCR8ngVpRFIhxjKdtdRnLLluJot3NvsaNb4Ady
	HlXFjGr+PtQ6QzZYnxcmigeiTxanCGzulaNSWRnQ0OZP3TyBKI/VRQ2NY5DaVmfqtQ6sQD9Ehla
	Gb+IQZnTGZnWmGKNDwg4fWfjlh2jdtXgX3h86ulZMWYSbznZBmiP2CG8gx3ddsbQOCM+ab36fiE
	Y8R7qs9Wou5tuJslTCDTJTXOCxv+LIk8EiFrmmqU0k6zDCeNUq+euxllTt4CKHtjQXLZbPEZL7y
	ACS/LFsS+PF/SbJlfVgymUEoUnPJxSOt3S+NA65lzoU3pGHtekaBgmoEsiLoyhd1dvOgNw7WAW7
	W/Wjuz/2t7xxTjz/zM1/xK+OTakzFwh8WDgS94Yb8ucYEK6NNyDpaTB1tZPCz+03usZIeHeTujs
	+FT4xm4fQKHMY9uX8=
X-Received: by 2002:a05:690e:169d:b0:67d:ba83:cd29 with SMTP id
 956f58d0204a3-6802da58581mr2072522d50.23.1796890801414; Thu, 10 Dec 2026
 00:20:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205065552.2594113-1-samagazaryan@google.com>
 <20261205065552.2594113-2-samagazaryan@google.com> <axmQX-x57jlcRsc4@lizhi-Precision-Tower-5810>
In-Reply-To: <axmQX-x57jlcRsc4@lizhi-Precision-Tower-5810>
From: Sam Agazaryan <samagazaryan@google.com>
Date: Thu, 10 Dec 2026 00:19:49 -0800
X-Gm-Features: Aa3M54pgw65SCI0wf0-7DSNJIGLNpUhHpQQhjKjKm5qcNgveR5o_573iZF04OHM
Message-ID: <CAHreonGeqhh_C1406j-+tB5Z-mc09UCaa6eY9n-SqFVKOxaiTQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] i3c: dw: Fix IBI slot leak on oversized payload
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org, 
	Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Bart Van Assche <bvanassche@acm.org>, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_002005_100939_3E45BFF6 
X-CRM114-Status: UNSURE (   5.98  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko suggested checking the payload length before taking the slot.
Then this path has nothing to clean up and needs no new label, and an
oversized IBI is reported as such even when the pool is empty. I'll do
that in v3, unless you'd rather keep the order and add the label.

Thanks,
Sam

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F21606A327
	for <linux-i3c@archiver.kernel.org>; Sat, 12 Dec 2026 21:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jpNn+SZt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MdILSl9M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UU/v9goYOECOD9riDybJMpPXQVEbYIZVWWWxGnBnL7E=; b=jpNn+SZty4wDFwiUzK9ik3LfF2
	x2ICAjHuWB7d952h0Y3nWH/4r6ZBT84CW0AzYCJu/tZ++RVbMRULfefNqUZf2VrBpxZYUGKQbbU9h
	rR3hnq5R0BmCy39VYLIzxh35MB1IxV/Nq0Eup10TplST7PVO5fMZMpnwUiFZyf52usvRJKOXbE8dK
	F/M+wfaJCDHYahvXMsXGE2byIzDBX+Qvz8I4GONfO+vm3uKUGkHQoKg0e457HiWMliEo67Yz2arYE
	LlcWlp2Cs3mPq9UzFh3J4M8//DXKoo2/ceUsg5Xi63gNsm3Qb2YKss7a+KW2xBl3S7mikQkYkuMl/
	ro02EH1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcUxT-00000003gwy-0qQu;
	Sat, 12 Dec 2026 21:48:47 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcUxQ-00000003gwa-3KTg
	for linux-i3c@lists.infradead.org;
	Sat, 12 Dec 2026 21:48:46 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8b595601695so18865527b3.3
        for <linux-i3c@lists.infradead.org>; Sat, 12 Dec 2026 13:48:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797112122; cv=none;
        d=google.com; s=arc-20260327;
        b=e1pvaTPuWk+TWeknu9An7Kpbh1e9nz6xFGp5yGHeukC9HtJZrs4jLibPdeCorw4EUw
         xmsR5lCyYMDfM74atl4FuMAq3BBSeCh1W9qPYreFNAxk2RnzhTUW5xMB8NDueBuc66g0
         RqDL9T5OdoQpyDfZs+UcFJC2uqHjwB1l/DF8PAtPKQWoL5Xt6K8fPUiYuQR440R+ia33
         dY2iWyvJJ3CEPFUsLx7FU0Rakmih72vo6/7ImpVSchAbNdbIZFMPY2qtGTtoNI3O8T3W
         wJ52I2C3Ta4e/8+wZ92EckAk4TSdxJ/O4t9DpQNWRJPcPE3sHdsTz7XKOOOZpqwCpCoT
         9NbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0Wb1lscg1oWD5cQ2AhsN+rkhA4A/5cSE8aw54IQUfCI=;
        fh=91qxClHoXujhJarotOJUsh3rKqvh5PNl4Ko62pv5Jeg=;
        b=Z7ptRjNv80cy+2zqROaTsejZGGFD5wchrEzLRBG/jyMbEAh22Hcz205Xe7N0YldoYl
         2ZZqcFfq3lmU0pUwWZdrBuDcuNc9JdtM/qKOuifhYHUFV/t3ew42/uV5H2q6+HUZbX5P
         bJkMzTbrLFBaQKk6d2QtgWMukiX1mmh4NNVtHblRpz7w5JKp1cLhkHh2Xh8YBggeI+xY
         Y/cCnToRthtv1uqENjNCVJCUlOsSV6mHEOUjsZqZ9FR5/Cx2TDxAXNjHsh0qLb9Vrp/V
         lWNXfAAq1Ywt6lSJkc/RSLBebT83JhyqpLK5aNTQZBk80INsfoZ3vsDUX4UG7H5dgLWZ
         s1MQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797112122; x=1797716922; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Wb1lscg1oWD5cQ2AhsN+rkhA4A/5cSE8aw54IQUfCI=;
        b=MdILSl9MtIxTEjOOMmQTYJ/ZPdLY9a+e/eIpQKoxSM5w2LdFibNWlQM3IhEjVRuxyG
         Dqd2K0R+WVpYI4SJkrqXBBI/aSsFBDkj7N0XQQqMRJnlk3Ii8uk68T3i0NraF6UB7Dr6
         ZCjC/1KjBeXG0e/LWgybT3YLIsa2ZjjnuPDD/Bzthv3stOUf6K14XebHynCfwsbTcMK2
         XdqTlpGKtpRoPJKQoGhiXZrggynVWmlDPtEw1mKIcNa2+yU4CeEe86Cv/eo3xQcQVURe
         jSwKag1Ft0SPa7h6K1UaezRJ6/5F/ln8DB8BVAgE+Qhksc1tHBoFqIAk2Tg2rf441BJs
         xv/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112122; x=1797716922;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0Wb1lscg1oWD5cQ2AhsN+rkhA4A/5cSE8aw54IQUfCI=;
        b=Fka+g7+nUhIFPXon/zOFzOmwzk6dwzomj5UtmorgT/8Zt9ZqYSrOb9dYPPyntov5Av
         iBNn39szM+8exXPyMTMRsJaoeBmHkvHxy/7JhpaHDnXVs8AapEFi/MM1eHrQW4UTnru5
         nFKq1J3lyi7a8yjyOUoB+i++KdxVA1oJfIVwXxx4lVSmvUpQEnL26hEvmpuEYvaqzztQ
         b1lZXotWdJ2Y0o/yQrM1rjpUZDfanPyo0n0qexSVBPnTVnRnfeGIYG+k1ykxByMD7AAX
         wgqH6OPdTzuiscTqaiJGXAR+oe6vqvIu417Eqc5mIYdDSB/KVRASnJKmTFN1+gMG7Ok/
         ALuQ==
X-Forwarded-Encrypted: i=1; AL+hErEFUAz/a7rLSYViPkb32trlpbfp2HpQakaLImAsD630N8EG2hYm1Yuggkna5jkUZRB9gvkuAiYGkOQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uHgDKjKV15lLo1RLaMr2MgirqY9quRgBDCQYlYA8Oigdzw6sQEO
	5rUVV+VTa2+o13jmygS5jEFQWXrVwExnDgeVgL2CfW2FawCGACPtiiNgKGtifFy5Cy2xnMDtVvD
	l45vEr9syJchLNuXySxDwwe2a/V6DK0xZf7qMkzPh
X-Gm-Gg: AZFdTZcrQ8VtZ5nNKMVZJXeAD3TNz+ILEnEUnfAWVV4Ldd4Dya9pl9ogirqzHGi+Gc7
	oioFSsLVF/QVH1cHliiXeGsg7XVHE6nS2gikhixuiichuv6ugsA7YZTsBXotP3X0gjuPPtZ1Anm
	zXNgIXZAS+xxauh5OJNGXfbPJQFgsEp3WkW8nbRaTZ4TMI8sqwkLjZeWXtrFZQCG1Oew6a2rnjj
	qkTCvjh48r0n0UU2i9Rn2nD4cV13IvKGTzwBkHeqXP01cFzHTiVHzBM/kIjtZ0of93sV0f/O//w
	90pl8zjd0Y73I7VETf7Om61fBUX/lJQSmJVVPOcPtDgbxUX+/dy1pByaO+4EK8ouLhX1TGXDjJW
	8o8bbJVXVNsgamrvhFYB+s87h3cCTTUcMSZ9Y8KxAQ1wxQRZuO6eEKZDVR+ydBk1K3/Fl6K7cTv
	JFpwkaevDfr1Su
X-Received: by 2002:a05:690c:9518:b0:8b3:3fcb:2c15 with SMTP id
 00721157ae682-8b777666546mr3107117b3.49.1797112122092; Sat, 12 Dec 2026
 13:48:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205065552.2594113-1-samagazaryan@google.com>
 <20261205065552.2594113-5-samagazaryan@google.com> <axmU8M14-09ijKdH@lizhi-Precision-Tower-5810>
In-Reply-To: <axmU8M14-09ijKdH@lizhi-Precision-Tower-5810>
From: Sam Agazaryan <samagazaryan@google.com>
Date: Sat, 12 Dec 2026 13:48:30 -0800
X-Gm-Features: Aa3M54qdD4kvTA8_LRn3ORrcX0tNicQu93A28t_6RzzT3ppPDWJsqeuAIMPoAD0
Message-ID: <CAHreonHyYD6qSVOwh2OOqbOh=nbiuCmQdOMbvJLK=eVmpNirPw@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] i3c: master: Preserve IBI workqueue across DAA
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org, 
	Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Joel Stanley <joel@jms.id.au>, Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>, Bart Van Assche <bvanassche@acm.org>, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_134844_871347_8499615E 
X-CRM114-Status: GOOD (  12.47  )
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

On Wed, Dec 09, 2026 at 12:50:40PM -0500, Frank Li wrote:
> I remember you add dev information in ibi. Can you check if (olddev == ibi->dev)
> instead of adding new has_controller_resources?

There is no dev pointer in struct i3c_device_ibi_info. Patch 3 added
ibi and i3cdev pointers to struct i3c_generic_ibi_slot, not to
i3c_device_ibi_info, so there is nothing to compare olddev against.

The flag is for the failure case. Before this series, if the IBI
request for newdev failed after DAA, newdev->ibi stayed NULL, and the
later enable, disable and free returned early on that NULL. With this
patch, newdev->ibi is never NULL there: it holds the IBI info moved
over from olddev, workqueue included. So the code needs another way to
know that the controller has nothing set up for newdev, and that is
what has_controller_resources records.

If you prefer, I can replace the flag with a pointer, say ibi->owner,
set to newdev when the controller request succeeds and to NULL when it
fails or is freed. The checks then become ibi->owner == dev. I went with
the bool so the IBI info never points at olddev, which DAA frees. Either
way works for me.

Sam

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

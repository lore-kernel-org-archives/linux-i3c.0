Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4606E606A31D
	for <linux-i3c@archiver.kernel.org>; Thu, 17 Dec 2026 11:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bBflQxR1;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=UFyRVyM8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lZJQktTPyzZLmRThiQ5vVwdJVFlbgYL2g0FnsykVb7k=; b=bBflQxR1aP585C9xtrFZmvOVhL
	mQ0x9URZTvM+6UYDLLzbpBvLECV9EPZnEsS8xuNBnRZq0BiQmDbpYZwd4HXlVD82Vozvluixdn36w
	zwF7qZHus37HqdnnsvYHrqOqtXxH20IJT77BXpK0NNw+YOgFCb7w35Gzyhq0LPHA60p2qgoRWZRBn
	SKYeF0+z0vQmDWfQjQSAG15fkczCRQb2ugqXNzhEPEmi/cQXG1uiFzUhjogrwzgXanJa7aqEy+nEi
	FgYW2Vovls5E7DXU1ZW+PcoVr8PJFIC3H4hHZZtPjQ5ES7rgHjXIo3qLyRwz468M8bWI9v1Qw1ReS
	wDPFRqDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeA7H-0000000Gf0K-0GHS;
	Thu, 17 Dec 2026 11:57:51 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeA7C-0000000Gezk-2BUO
	for linux-i3c@lists.infradead.org;
	Thu, 17 Dec 2026 11:57:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=J93H
	4pcc7q1G/Ge3Wy/UBPIXTRSA2MJW406m2ev0Cvg=; b=UFyRVyM8Qup9zbxCgWiv
	JfVJ3qSp1otzfd7bCcdxkQCW5b0SCvrl2XDb4TnFyo43EtGEbr2w9VQHjwkr/4uY
	YmiXHZeKbtGEXk5SMPnkkGQaq1WKk5ybLq0Gwt0Xga0WTp7HNYpLO/9H34xJCyyt
	QepU/JcI5FjO7A2k+WMHe7s5tRTTNGcU45bPVPy9GAHVyLEWduFniQDVvRghbGwW
	aoOSHWMzpFGqQESpLhv9iQKNnJzi85M/x/TfCoD0DeMDrGgURCb+MMUwBvQsE7yf
	Qp9MTrRZJIgtpwBiM2ZQmKbA64aZ5oI7mSMMqBt2D9/lX8yhxxDfh7bKBav+w5mm
	9Q==
Received: (qmail 1999366 invoked from network); 17 Dec 2026 12:57:37 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 17 Dec 2026 12:57:37 +0100
X-UD-Smtp-Session: l3s3148p1@8Gn6GNNibNEujnuN
Date: Thu, 17 Dec 2026 12:57:36 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Shubham Patil <shubhamsanjay.patil@amd.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org, michal.simek@amd.com, git@amd.com
Subject: Re: [PATCH v6 0/2] i3c: master: amd: Add IBI and hot-join support
Message-ID: <ayPOMDc0P65UKvj0@ninjato>
References: <20261217114818.3323126-1-shubhamsanjay.patil@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261217114818.3323126-1-shubhamsanjay.patil@amd.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_035743_458616_FBD3E99E 
X-CRM114-Status: UNSURE (   6.17  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> Patch 2 adds Hot-Join support through i3c_master_queue_hotjoin().
> Hot-Join acknowledgment is disabled by default and can be enabled through
> the I3C core's sysfs interface.

Out of curiosity: can you share with what target you tested HotJoin?
I could only find one and would happily extend the list.


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

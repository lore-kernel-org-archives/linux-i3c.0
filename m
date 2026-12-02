Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65166606A322
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 22:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y5VzRzxd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VAr8JcdR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wz4XrAEqxdn1CCLqFCdgyaQcH2n6HLrHgRtB3bC+fmk=; b=y5VzRzxd/8E4L0QHoA9tkOcQld
	Qi9Qblr99947AhQF0qUldym7xxiNouad3svE6ToGT3TovsybKwC6SeUtATys4PTMxA6FRiXGHUqaD
	YWE8XMGE3sJ4A7cb9n6lq2ZAAt9s8hc0dp25ev8qVWeg6+PPW9Xya5f9+xj0gA9O1zrkLyO/nbS/A
	qD8gUhnVWfBPSeMkdcm5eJHaCWE7mZN3vLE33Ub+uwUUsWqzPIP/1L6tRYK2oeEPX2oTDIzV0tfXt
	xgNgNWRpkep/0qvYmB/I/yiFyVWS3uDHFlXtbW4HFYO12Smm3p+zMv2Sp9w/AkxGqcgCl4Qx77E3J
	DrO+ha8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsV4-0000000CuWL-0ULc;
	Wed, 02 Dec 2026 22:08:30 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsUc-0000000CuVP-0N4e
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 22:08:28 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5B177C01339;
	Wed,  2 Dec 2026 22:08:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 258FF6075F;
	Wed,  2 Dec 2026 22:08:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3D61A11EA1DFA;
	Wed, 02 Dec 2026 23:07:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796249275; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=TK7qGYEVNB7/iGUF8lnHXw5mY4GVOuzdAJimJz2f9Xk=;
	b=VAr8JcdRKaJFMKctkeZ/alIlzIuCcoWHXsX+rcTFU0Cu64VS5llXlyWL+7sYIVhpz1rQRM
	v5TgZknLVsfIlESUPFBDcGREd9FEM+NM1tmONIk7xeKabhbIz6AVNdKhQwxM0g2yL2uSFV
	19shO7BIFY3pFTSp5I460hDTkWi090rZfwMDndntRzXQk6R3+b4NcCyaWsUNH2QHShE5Y0
	xerdY7StOFr6M1YzQE0LR8THGnFGbEBRW5SDczM5bj8SOMDD3o/58BHczKsYKCQKpd3MGz
	9aWQoIHch2L1PtcDOdx/SO3zsb8iiosLYvUHa/9Y15C6Vzx0MDauvdpfsqvoAA==
Date: Wed, 2 Dec 2026 23:07:54 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: linux-renesas-soc@vger.kernel.org,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-i3c@lists.infradead.org
Subject: Re: [PATCH] MAINTAINERS: add renesas-soc list for the Renesas I3C
 driver
Message-ID: <179624926393.689030.12836112419577786980.b4-ty@b4>
References: <20261125105037.29830-3-wsa+renesas@sang-engineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261125105037.29830-3-wsa+renesas@sang-engineering.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_140802_290551_A314B3AF 
X-CRM114-Status: UNSURE (   6.46  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 11:49:53 +0100, Wolfram Sang wrote:
> To make them show up in our patchwork instance.

Applied, thanks!

[1/1] MAINTAINERS: add renesas-soc list for the Renesas I3C driver
      https://git.kernel.org/i3c/c/e7e67a740646

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

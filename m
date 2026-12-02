Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E979606A680
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 21:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wwhEB+j4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UP77uiNu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=37GTfQJy589aav9YqxZuv9eb7JGwrIPT11OAp8HKzDU=; b=wwhEB+j4z/nXas6UuvNkIkxUXP
	Th+MM0bs6OsU/FUtwyNz4aqpUzoG04P8sPWVGEM7C7zKaExN0QmVHORP4umnZlTW8+kdsCy7vnURy
	gIwOkvRk5QfyH47ndBs24FIHq/iyltPSI1+LpU1dkdorqmfgXsWHXdBV9FQ6V8SG8Z/qm1l0xbRNg
	x//JF3Eeokm8k2Gh6LRmT+y78BhhE5WjE66UyZ3YGBB71dMiG67eAd66NR7cX2XulRdaOPwbKLcaz
	MlcIXTOnjAiuElfl7n9ce6WXiYiT5Hp1hqF8L8btqP1OHxSDdciMQajcXvSohQ+2oHN8YdhL5jQaA
	frN7EtIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsB5-0000000Crum-46ZU;
	Wed, 02 Dec 2026 21:47:51 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsB1-0000000Crt3-2t0M
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 21:47:50 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CB1841A18F6;
	Wed,  2 Dec 2026 21:47:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8FC3B6075F;
	Wed,  2 Dec 2026 21:47:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E90C011EA1C0D;
	Wed, 02 Dec 2026 22:47:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796248060; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=0g9G6ee0XMc3eMt6MjaqQAHBKJPxGwzF9cwdXRsfyQU=;
	b=UP77uiNu/fd0LBQ5c/PsbuZ5KeoorptFcmweZ6pU+W6FITfkKiiDfAfql3pwEooqpygUEv
	DHoi6BI9YNS0txrxpFlCMS6sjruRnYGkYoQeNcBOuFzEWevAhr7fltqxR5a8P/GyCFbkXV
	2puLcpMFeyX+bcVbUlyTqarxac7a8rIpUU64xXhEPkp6BEvi9+GGuUOSkQaRHYrfeEbDcj
	YHVyZnQlq0TpabmLUAb5AvCwfEFA4koU+ioG0TxPTdIBCNq8syROi4ccBimNKJcrXWAvL2
	FM59l78DF1VKwcOlgb7k0fRSl4wHXDGkDXHZcQRak4wUnGaudfuCbkSvc0M4bw==
Date: Wed, 2 Dec 2026 22:47:36 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Defa Li <defa.li@mediatek.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, wsd_upstream@mediatek.com,
	mingchang.jia@mediatek.com, yuhan.wei@mediatek.com,
	hao.lin@mediatek.com
Subject: Re: [PATCH] i3c: master: Disable slave events before RSTDAA
Message-ID: <179624804545.682275.2979161056608462752.b4-ty@b4>
References: <20261106062236.564607-1-defa.li@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261106062236.564607-1-defa.li@mediatek.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_134747_867034_FF23CDB4 
X-CRM114-Status: UNSURE (   7.11  )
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

On Fri, 06 Nov 2026 14:22:10 +0800, Defa Li wrote:
> Bus initialization sends RSTDAA before disabling slave events. A hot-join
> or other slave event may occur after RSTDAA and interfere with the
> following DISEC command or the remaining initialization.
> 
> Send broadcast DISEC before RSTDAA to disable SIR, master request, and
> hot-join events before resetting dynamic addresses. This prevents slave
> events from disrupting bus initialization.
> 
> [...]

Applied, thanks!

[1/1] i3c: master: Disable slave events before RSTDAA
      https://git.kernel.org/i3c/c/32fb252ec333

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

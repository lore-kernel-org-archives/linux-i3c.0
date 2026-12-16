Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9D9606A32C
	for <linux-i3c@archiver.kernel.org>; Wed, 16 Dec 2026 14:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SXOnQshE;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=HgHjcbhI;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bVcARdWd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:References:In-Reply-To:
	Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=pBhURksozoUYUQSlAMGXUyhIcQuoyEI0Q7XnwPczyF0=; b=SXOnQshESHmp5EPvvjAkB8Klh7
	IMccx3oxGnH7jxP3jobjtveck+0clGmqWaVay8tMbWukUc5+iWwVXTQOXSpEmoIkJK5Z5B3KVMKZb
	6XbMU80oCfEBsPH4FJAZvDg1qQUassP4l6+CWORpLbM1Im1VfN3dyWbiBqry+Oq7SYrDA9bWHMNhz
	zrJXnCrrY/T45iBq9UvzgXCypThvxz9tKnpsMaHkubFAK8Y+VCKABFhWSm07qGJ7fnStviaEwQo6B
	XlOvM4HdI8NOkh/Ry7f7asJbgK+9Kawe5/nb707PIkukRTi5cHih5PLhuwbooQAvOguBjUpNnDhMX
	H/zGb8XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpiy-0000000E0Rg-1ZrX;
	Wed, 16 Dec 2026 14:11:20 +0000
Received: from flow-a5-smtp.messagingengine.com ([103.168.172.140])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpiv-0000000E0Qz-0pY7
	for linux-i3c@lists.infradead.org;
	Wed, 16 Dec 2026 14:11:18 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 33E86138030B
	for <linux-i3c@lists.infradead.org>; Wed, 16 Dec 2026 09:11:16 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 09:11:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797430271;
	 x=1797433871; bh=xGpZ85MedhoULFqQ2TaX+GQSuqXbVwbr30b8uHr1G8w=; b=
	HgHjcbhIH8Zj0LTgRVCbPGSUBHAUUg03S2DgFdD2cz6VuV8KpOl1/33cL4lnmUB1
	jHVw3QibMW+PCP5jAVP6xYhDNAdEJCWxa+A3IgHaPGaa4hsJXWUVr/IcO5QDK7dQ
	NXCKM4jROQPD1eQrSpV5ei2I3XyIC2TN000bRKlIXmFg0SCehPCmnbrPACeIwK+j
	cdcYdiHLKNJOhgHXZOPsmmRO0AnwOn6ABJF31ydgUNjLjjB06gtimS/mrJpkxAOn
	hjtU4Bw7T/q1RCB7KbE9L6GCaRUpBmYkM11JChqcyEZA8H28yV+oWOIWoypB2FbG
	9sKP12iCstSS4XUCvzAowg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797430271; x=
	1797433871; bh=xGpZ85MedhoULFqQ2TaX+GQSuqXbVwbr30b8uHr1G8w=; b=b
	VcARdWda/rU9J3ZdBYO6EB1MWXtucE1UI42KijRSUUdLFe3Izirn1RByHqZKow01
	8+7SYbzMWVlRDEMQOsxlv4obw0CXY506KWBz3QCF+LcPZjGgBi228Uyxzc5c7d6K
	RKFBs1GziV2rmBdj/2uKuZ5JVw5sOViDjdAcnz86deBHEb15XKav5QSNXEz4YZEw
	eQF7rthQcpT8gfBxXu0ZY3S7TrcUjZxQyy3YnvZwMosr0JBIBjuz066Md3WShvbh
	jlXzC8xQ9aE6ZXj4zjGIKZ/c9PS1HEB+7pBfzZvsS3WCwdTqmIyJtVTafSdDZhci
	gCtiWVKLFD3E+1ldHXZVw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797430271; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWkzY0BsaXN0cy5pbmZyYWRlYWQub3JnPg==;
	s=fm1:rsa-sha256:Z1IvPCR3zfa6CBfYUdtnr6c/nmQ1f3jze0dPELetGezvki2
	xPL9unEjw6oHiYaPhfsZpyr77ojPMkJcZ1y6esjJC9HTU+XdXFlQugO5M/m5uRiK
	ht7Of32dhTVObcYAUByyk1ZSkZpkrGFlNEsWSS9Q8MI0otiSn2yZaa+n+pLJFP0+
	Je5PJWcFFk2nEcejhh3xk/au79uI342uhvw5Dg0R5VpgT+Mg8E6fKvOH9X4r54GE
	XBxIwG4ZaZgDT5H5X5MtbGxe1YDLIwpofQT0AUcGOgTRCUBJq5IAeuUCSzZI/fid
	uNec9HA3sEWG/3nMyFeWCx7q8FZbNizSg31jJLQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:XzlZWuDS99kAMJtNhZV1LTgkG6HZzJuklxT3JIbqjN0=:H/wt0tSezwaVj4iaVpzvFLKcKzr9OiyqFPZxK3lZR1g=;
X-ME-Sender: <xms:-Jsia050tqjhBvfxSBZPmiNSI51aNRxjVqv58J83eb2JY0qCXQ2jXw>
    <xme:-JsiawttpHn44uYvcKzHA39FoaxkCU8BBIYhs4JAxoEBieTMACxibx1pBM9tRsbtv
    BclxnDY30f1BdUP1pSrA8dyNvFUhbvJDbyU2lC2APi2p5O_bypTea1w>
X-ME-Proxy-Cause: dmFkZTGVQYcIjs9dCsnTM3QqA0choRzoHH7WkpEX5wmI8o6ypRgxuymT7fpG2IUcJRKI/x
    eEzYd2iibFUcBfAKf4h41Hm878inLtMLn3BwFB3mNeVZTUlU5DlKSBUJ5ltHZRPU+6dfkg
    skvTqbJOPH2MpMED/Y+7S/Wf6MhJaZGWQlQw2k0k2BdNqyyS6N0jyZBquq11BFt9oebU7D
    1LSKFPxTHAlFnuQwX+HVINcsZyLO1uQk6lPMN5oDhMTq9Gys6QZgAVQmNRxCVGsDCyEyr2
    AbnOzEDZCY/i+ckoLdC24CWauybbFJj/JbaffqurOCUZCnYv4TVv+B28wcwxFvsbGltQAw
    6XU6mKxq1d2RHHQCR5pT6+YY11DjtZ0SKxgLBDSMIfwx7dj2FnsN5IA/6UZOwTVrNySNut
    Z3HRIwVKTc1wqmdv9ZHokPe2a8zFdj0z/0sTJFC1Vq+unye2dVerzVrhkWG7ONesegqyyA
    NSEYO7iQrAWMKG0EfHni4FQO/PA2XHIftCDlJV7DzTEhmwWdQCs6Lw44DquUkqmDPwYE0I
    u22gC23WpKFXKtsUH6mrwetSEiCC2roCv//yTPe7C1DKi/oJhwL4DDqTn1bbEJXCvm+njW
    ZXuBLQyt1ByRuRk3Bac6oNR6V4+FASLvSQHDnsIL5adW5Hkot6T7Z1G+2Nzw
X-ME-Proxy: <xmx:-5siaxIQKvSAAvDTw0X_7CpuodW7ZlWD7cPE9-DR1B72LuatwzHJ2Q>
    <xmx:-5sia3qrrNeFc2IEiVmqajHE56ubFPnYL6jHmQ2lLuY9OdkuVvOUXA>
    <xmx:-5sia2o8Mh0DGuu39quX5otD0DqceI6iluZFZ2M2dDPgrY1Nl7nb8Q>
    <xmx:-5sia1G8z0krRHnR0E15VwWj7k_cImmHV1ryuRxmZGBDYWyW7IuEVg>
    <xmx:_psiazudlotQvOIsJwzgESnFkyD7e-dzpCtIacbmrFmqG6rBlHyB69c9>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 01F89F8009C; Wed, 16 Dec 2026 09:11:03 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AcUxM5qHoIiJ
Date: Wed, 16 Dec 2026 15:10:43 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Diogo Ivo" <diogo.ivo.sx@renesas.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org,
 "Claudiu Beznea" <claudiu.beznea.uj@bp.renesas.com>,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>,
 "Frank Li" <Frank.Li@nxp.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Linus Walleij" <linusw@kernel.org>
Message-Id: <3f390580-6a10-4128-a4ba-5af2aa2860e1@app.fastmail.com>
In-Reply-To: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-5-6e3098ede5b7@renesas.com>
References: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
 <20261209-divo-ssgrlpcsrc-2966-i3c-v4-5-6e3098ede5b7@renesas.com>
Subject: Re: [PATCH v4 5/6] pinctrl: renesas: rzg2l: Add RZ/G3L support for selecting
 I3C power source
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_061117_510014_0EDF8CD0 
X-CRM114-Status: GOOD (  16.08  )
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026, at 12:37, Diogo Ivo wrote:
> The Renesas RZ/G3L I3C pins can be powered at either 1.8V or 1.2V.  The
> pin controller provides a register to select between these two options.
> On RZ/G3L the I3C signals are multiplexed on the P2 port pins.  Update
> the Renesas RZ/G2L pin controller driver to allow selecting the I3C
> power source on RZ/G3L SoC.
>
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>

Thanks, will queue in renesas-pinctrl for v7.6.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

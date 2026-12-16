Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E1D606A680
	for <linux-i3c@archiver.kernel.org>; Wed, 16 Dec 2026 14:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3YYaj37p;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=EmX8TNLy;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QLm5Ejc5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:References:In-Reply-To:
	Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=iIAXwDoB9+yvN+vsxoMO2o9VSNWJYH0F4GqFIkSk09o=; b=3YYaj37ppCFq4r8/fm3/00UM+1
	NkL/gu+cOGne/afWbhEal6yfra3k3IaeAsRIN05jm7MwkTFHe5WCxDZLBQpgTm94DYe5IVbt+Y+Zw
	C6k3Wl10veGHEzqreBH6CbObnZWfYhVIgDzOa87HSd4MYYnk6wCCbmhexm/lbrUoSPeTJfoQgw8M6
	u+LcEZ4gAB3PKX+84rgGm1P3VVOr+wAfjZBTZw6CQ9Yc3ywRGMgBVKLB+72OSGo78Nc30CKfkCW1f
	0cgtvvCNshFX6EYpN4FktzVm+DMSqDnf30kjL0bPdu3666nSMK3WP+bauLC/D9KVdk5Qi0PhBGQNF
	zLn5EDMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpkI-0000000E0g0-3aS4;
	Wed, 16 Dec 2026 14:12:42 +0000
Received: from flow-a5-smtp.messagingengine.com ([103.168.172.140])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpkD-0000000E0ee-3LfU
	for linux-i3c@lists.infradead.org;
	Wed, 16 Dec 2026 14:12:40 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id D09A51380304
	for <linux-i3c@lists.infradead.org>; Wed, 16 Dec 2026 09:12:36 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 09:12:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797430351;
	 x=1797433951; bh=LQPkFtbp9Aku9dijIcIZFVOQOr/6w7EWRHPs0r7/hMk=; b=
	EmX8TNLykCecOLE88LnP+i852ao0VD8XfaCLtVy/hSv7JXMHOhTxqlUUPXhg0Gcu
	B8quZxOB7sVZtFmZUBGkI0rvh0ZLEN95hSiMHoTIYEIRqm30vcF8YNE+axopH8DF
	/X9uEgwL52uVqO+uPiMw2xYX0lh3CBmCpNM5d3M7Quso1Gl4vZjYT/2uPpk7uhUO
	WMWKTvXvw7eB37TSYHCGEcpB/xn9rNjxWf2CxhW4oEqxpFT3HkC3GMLGvpbq5r4S
	lawoxw12+MK2Kp2Pq06KryId9qMrTYx58ySwKloppyClkHhH9yN3QzjwpMb5sMM3
	A0Ht6Yy9tgXXiPcGYYTMCQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797430351; x=
	1797433951; bh=LQPkFtbp9Aku9dijIcIZFVOQOr/6w7EWRHPs0r7/hMk=; b=Q
	Lm5Ejc5kYff+wonhn73Ko2+37lFCo6awqf5yhsPYWjXAHytfqOkOLariCpV8NkCE
	Z2jvAAA9EGXk0UYURm9RNMrFLmgr1BE20OVMDbU8+crOh54Iu/5xuEpkaw9rODu6
	56MZQ6uHMkNh+7ryDni4WlAg1o5U29E1jJnF7QGfF1LcSHfDjXbpGLI/8t8Yd8BK
	+hsUC/rwd0pCbuutrCH2O5w7zDvP6RnUqynsA8Ym75iB6qF5NtLcnt2errC6nH3y
	XNUUtznzGG3gERAf1xlEhvTFvTgjg/WtMeecXx04c9QYa47x60mw3trnd3voftma
	8cj2Wrl2+msEDAZ5kif/w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797430351; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWkzY0BsaXN0cy5pbmZyYWRlYWQub3JnPg==;
	s=fm1:rsa-sha256:FcXC1UgjwHHrikybK+7voZxwahL2KUtk/PP7iMaYPSUErY4
	zZ86izZyDd3CubXkBIUMqIlB9iAQwIVb5hMtaUlM3oLzXrAmFU3qkrig0/2KXR85
	2DPfhMdFyf6KVHXHSaE2EF45J9j1SLvqbY5Pda/WmN7UkdEWHhttZVjhLlcvhqEg
	21je/mWoSxKZX8pUIWg/SdDxyzrb2C5zcbs4ea4bp29jherv7t77Rh9gV52Jx6KM
	hCet6iyJpmjw0ppp+Xuj8GtGBGNU7SozlCmSIULRTMhoOWGpDipchfsuKoxtJFF2
	U/gAQfbz2PCkShDlmTt2baZxxsbh4G28fW61NMQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:COdLlV3g1jzeLEu6eOsqOGiukuIKLF5j8uW3ROyuZkw=:8T5fgKzgyDiIuWCo+8iErSoKVvjb1hR6Dms54GzNF/8=;
X-ME-Sender: <xms:SpwiayJbyTyqhzPmqaR2-FFscjawB205Gt87Id_F3zWDxekZESD9iA>
    <xme:Spwia08tgyQs6GwvUtHD-xJaoZjPVq3X6r57dmuVJx0exmIDwcCzOz1Zb2mIGMOMo
    TNI6xaey0IwMLr_ga5uPMOyqSvAp63-91gKVK3fzFzFFEHPsgT0HRfh>
X-ME-Proxy-Cause: dmFkZTEfC75Me4VVb4lKocf4sABRjwooTrXsJcrqFeMSvR4oPzcoAiU5WbMG7KO5KSTGJZ
    xYvrIQe+5WV1ePgrIwKHF8CRFEyN7VuUF86IUveU2Ka8CZ4jVFxzbE4uhE/zPADP7mS+sL
    tGVHdMtgcuQNBIlOGZoj3hNgFLPSZT4sS1I9+qkzMdPCTNYOeO62IyZlINHK1Lu0LvMRpQ
    mqE36LHMOPZr/A/3RQQcl3ZVwUDtHpgsdm22Vkfnry32pkI2YhbPHNHRyiDUkHSPPYpNvA
    GLU2DToGZuMgRYRsqiTdmeWHtc34UT/eth7oAVXXe4+TPLU6sOl6a4k9ZmIqJhc9kpoEf1
    CbkGL5YVYfLUVtDEkRsPMX138e+q0LpQRERoWn/mGUm+gRolQ+QgX3wf+ut2gvNfZz9kH0
    H5a+Fcicmml1XI/8VpOeLZr+QRBVi4ESQYiFxekhC/M8w1GtD7EcyI/lFme3QN2GprbsLF
    Suro3RVl7LP3P2iqtKvWK8PBKKbmnvA8PlhPMKE0pJPGcIL7W99WhLmBnwkmEACQfywr3e
    RpEOYupOy6cr8nv/SVpDO3fjcKou8jtVbMciVdHIbZZfvXvFxnyoINveg/fR7yYTVZFtdw
    2IoocXYCGugbH6SI/PHg3YdleGvVToef1pvOSV6TtUNKWned1wHEDiqYgHQg
X-ME-Proxy: <xmx:TZwia7vgt-qADD2jxRRRpUJVkB_lvEsZXFUJ95yO1ofrcG6EFA6NSQ>
    <xmx:TZwia62bCc79H2P_YSkpPaWN07mloY79IVKPqkD7NvT3bJzfMIUhxA>
    <xmx:TZwia6xv3GA4nOUORVYA7d23gT01Be0m3bZs2x-D4Qelp3-GA1tHrQ>
    <xmx:TZwia9WqGyUcN4mSF4Pi1-lZTTKxCtIumwrCP0nOYP--iW0N-VA33A>
    <xmx:T5wia8fP9ROPxLJCgbKAL1vR_ODyRVZCAXhgnkNOlgKbz9WSsCCoVNr3>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 31FD5F8009C; Wed, 16 Dec 2026 09:12:26 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AuayKE0_oREN
Date: Wed, 16 Dec 2026 15:12:05 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Diogo Ivo" <diogo.ivo.sx@renesas.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>,
 "Frank Li" <Frank.Li@nxp.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Linus Walleij" <linusw@kernel.org>
Message-Id: <6b88f406-3ef1-4ed8-8161-b1aa0123c331@app.fastmail.com>
In-Reply-To: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-6-6e3098ede5b7@renesas.com>
References: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
 <20261209-divo-ssgrlpcsrc-2966-i3c-v4-6-6e3098ede5b7@renesas.com>
Subject: Re: [PATCH v4 6/6] arm64: dts: renesas: r9a08g046: Add I3C support
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_061238_137466_406C7CB1 
X-CRM114-Status: GOOD (  20.79  )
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
> Add the I3C Bus Interface node to the RZ/G3L (R9A08G046) SoC DTSI and
> enable it on the RZ/G3L SMARC EVK, together with the required pin
> control.
>
> The driver only consumes resources that are common to the RZ/G3L and
> the RZ/G3S (R9A08G045), so the node uses the SoC-specific
> renesas,r9a08g046-i3c compatible with a fallback to the
> renesas,r9a08g045-i3c compatible of the RZ/G3S, following the bindings.
>
> The I3C pins are shared with RIIC3, so the controller is only enabled
> when the SW_I3C_EN switch is on.
>
> The I3C I/O voltage can be set to 1.2V or 1.8V on the board through
> the SYS.3 (I3C_IOVS) switch, so configure the pin controller for the
> selected voltage through the power-source property.
>
> Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
> Changes in v2:
>  - Declare compatible with G3S fallback
>  - Sort the &i3c and i3c_pins nodes alphabetically in
>    r9a08g046l48-smarc.dts

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.6.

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

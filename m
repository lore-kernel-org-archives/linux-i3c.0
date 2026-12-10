Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43032606A686
	for <linux-i3c@archiver.kernel.org>; Thu, 10 Dec 2026 14:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mk/Ft0Z9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CStF3OYD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ziZ4eRRhKD//uzfLWvJnz9ysTa6WLNYAw7Q4OH7a0wI=; b=Mk/Ft0Z9ky1hcfLkjm2S43hhtR
	dNBVhIz3WJ8n8pgTmQT4ofWBfs9xT5h73Hkj4q8TwmfgUr7a5kNbb3dn3jQVerdDJXNJ6glfmbQr/
	43zKCBmue/L7HyyC95B4tEsINidrysKB1WLsvyrdCcmYfpr8SMl6TjGozdDdaYySEspIUOvbalZmv
	1fKgxlFP1jD/kF3TV9df/QAQXBdSBhEyjp/oPLF6fnThtgk4WJdlsObSoxsZ1WD16SZ1tUnCnQrvi
	6lcg4Og6TsvlN1ajwLUeeL5TGlmXOhNTpNDdzHSWeL0s4TW99piSpKgrAfzVUTfk4DEFvdcRox+Zl
	j+Mv+6ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbejI-0000000FMyt-48ov;
	Thu, 10 Dec 2026 14:02:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbejH-0000000FMy6-2e17
	for linux-i3c@lists.infradead.org;
	Thu, 10 Dec 2026 14:02:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0BA0C459DB
	for <linux-i3c@lists.infradead.org>; Thu, 10 Dec 2026 14:02:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5CFF1F00A1F
	for <linux-i3c@lists.infradead.org>; Thu, 10 Dec 2026 14:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911358;
	bh=cn2AKSHNIb2VECaTDnxfWp+KVoM4XmokVvQ56GeIbj8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CStF3OYDAitKqoE9TsspWLsFkFCNcGnXWyZyRgCgPB5Mblo3+lc8E9bdF21XST2Xo
	 +HCzDJuL+fuWGlbm1XXCoCiAUpgrkSu5g6BA4a8ojd/YzjK6vfSLrc2BydWM8a6UD9
	 D4nCWFV9SUTD/xG/6P2p8zFcJTcDTH8Uf16Ca+4gt9BaZ2N0RRCcKn1tGbEYw5uEQG
	 ouMA83seG8FbvyNWMaGgyjg1vgyA2xzWzibvIgh++1J8g6zYEKdSdZbBrWIltiGgtc
	 MDLFfOYdRM02B0bHzMlWoHZCeytWXk6J7Y7HOKDc5VOTdSnytVOwKDwn8LnVFGQx/k
	 EcAUZDmg6tmrA==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so1739931e87.1
        for <linux-i3c@lists.infradead.org>; Thu, 10 Dec 2026 06:02:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH6KG7zWu4pLZRDNKMcXy05tQB7uy6ep/M/hO5l2pFKSnBbKsJ9TaSaLtR0CBMslRM/4XmLoVOabEM=@lists.infradead.org
X-Gm-Message-State: AB4q+uGSJbInhJTEq3PM3mSQMZSeLhO1WgAxSAxDSUo0xAzfJxAmC+CK
	LXIlb06STs0CuZtC1Gnq8M5cB9ppbVNZWIZi+6c1jlhsBtrCmrrRx1dkjvq5D8IO1JOZcbAZdqI
	HzTx0NxTXZdgu+ZFLEMx5FGsAy6qQNlk=
X-Received: by 2002:a05:6512:3a8b:b0:5c3:a2dc:172f with SMTP id
 2adb3069b0e04-5c3b4b2c94bmr1521458e87.14.1796911357681; Thu, 10 Dec 2026
 06:02:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com> <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
In-Reply-To: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:02:24 +0100
X-Gmail-Original-Message-ID: <CAD++jLkKUitToh5x2aiWL=JHZVfdHDJ10XzDDw0bVKd=acER+w@mail.gmail.com>
X-Gm-Features: Aa3M54rd61j3slgSDC6dTSS9j9rlG3x1ZREnrrt0YlR02dYGz9Az0XaepC6fni0
Message-ID: <CAD++jLkKUitToh5x2aiWL=JHZVfdHDJ10XzDDw0bVKd=acER+w@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] pinctrl: renesas: rzg2l: Add RZ/G3L support for
 selecting I3C power source
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-i3c@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBPY3QgMjYsIDIwMjYgYXQgMTI6MzbigK9QTSBEaW9nbyBJdm8gPGRpb2dvLml2by5z
eEByZW5lc2FzLmNvbT4gd3JvdGU6Cgo+IFRoZSBSZW5lc2FzIFJaL0czTCBJM0MgcGlucyBjYW4g
YmUgcG93ZXJlZCBhdCBlaXRoZXIgMS44ViBvciAxLjJWLiAgVGhlCj4gcGluIGNvbnRyb2xsZXIg
cHJvdmlkZXMgYSByZWdpc3RlciB0byBzZWxlY3QgYmV0d2VlbiB0aGVzZSB0d28gb3B0aW9ucy4K
PiBPbiBSWi9HM0wgdGhlIEkzQyBzaWduYWxzIGFyZSBtdWx0aXBsZXhlZCBvbiB0aGUgUDIgcG9y
dCBwaW5zLiAgVXBkYXRlCj4gdGhlIFJlbmVzYXMgUlovRzJMIHBpbiBjb250cm9sbGVyIGRyaXZl
ciB0byBhbGxvdyBzZWxlY3RpbmcgdGhlIEkzQwo+IHBvd2VyIHNvdXJjZSBvbiBSWi9HM0wgU29D
Lgo+Cj4gU2lnbmVkLW9mZi1ieTogRGlvZ28gSXZvIDxkaW9nby5pdm8uc3hAcmVuZXNhcy5jb20+
CgpJIHN1cHBvc2UgR2VlcnQgd2lsbCBtZXJnZSB0aGlzPwoKT3IgZG9lcyBpdCBuZWVkIHRvIGFi
c29sdXRlbHkgZ28gaW4gd2l0aCB0aGUgcmVzdCBvZiB0aGUgc2VyaWVzPwoKWW91cnMsCkxpbnVz
IFdhbGxlaWoKCi0tIApsaW51eC1pM2MgbWFpbGluZyBsaXN0CmxpbnV4LWkzY0BsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtaTNjCg==

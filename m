Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E904606A31D
	for <linux-i3c@archiver.kernel.org>; Tue,  8 Dec 2026 16:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wosWLXpk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXCR3AwO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gzWcmK1oHttFbGfYcQ6qnwvKKELpTD0ew2PTgXrjfzQ=; b=wosWLXpkaJn1ByFxL6fSAWwx0r
	OCLAuUBM2umqI+oBJyPr6FjUBX21TK/oQLxL8dTwihTfj0PeKF+isbsB0NrhvatErdEWFHfWRgPeO
	hTDGvxuaHFkIQZYOxoDdj9VsWcsWIBqy7AI/w2FbdECzszRndw3Tni51y/PNfZ4PDDk6nRZMtLKFx
	57FP/LQDlnaO7ZIk4LHe/DgrV9R/1ccE7WNTi+yCJZa4Y68Gvnekh3KJJJRCOinzd80hNtJOoIDve
	Ez4+wNZY/EQpZGKg9CYZ1IWZvybvK8dI5nYnq5Nyx0f+lC1blQJeHF3G0CJl3R+jWK52rk+38XYaY
	EH/LEH7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxjd-00000009Xik-2ut5;
	Tue, 08 Dec 2026 16:08:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxjc-00000009XiY-1CVa
	for linux-i3c@lists.infradead.org;
	Tue, 08 Dec 2026 16:08:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4E51360E66;
	Tue,  8 Dec 2026 16:08:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4C3E1F0092B;
	Tue,  8 Dec 2026 16:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746087;
	bh=ld7MNrKpOrLrmJLP/kxMOWdKW8KvnmskR9l2z2QAxsI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iXCR3AwOzEt79XXJCHubvwowg7oZaPvhkRvizYwNzCy9e+gvZ+Py7l2KEjUf/WzS6
	 V6L7/jV8iJNw0i5wWMbZg2y7jsM6HHotwM/SWVmemBnCycbylwPILm2/FhIVBCq05Y
	 7luiOPOX+CEQxaBA6o1FT5dJKLX/bhM4Zk9KEf4B4zFUbPMu7YBwp5rgmNHky70t/Z
	 XkPz3HAZ2nVGv0rVN++NCr5R0Hp4hZ8gyZa4ZASF4ctADF1xWm9VD6R42kD10Y2QNG
	 gGJFh/ufhVEmmSXItE7ui/6+QjZpQiloJ+gQWydHzm7bnV0MWU7VyF0+/OIExOOZic
	 nAuWeXBGv1E+g==
Date: Tue, 8 Dec 2026 10:08:04 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	devicetree@vger.kernel.org, Frank Li <Frank.Li@nxp.com>,
	linux-renesas-soc@vger.kernel.org, linux-i3c@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>
Subject: Re: [PATCH 1/2] dt-bindings: i3c: renesas,i3c: add R-Car Gen5 support
Message-ID: <179674608448.437614.3692127689926540307.robh@kernel.org>
References: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
 <20261201095257.4446-5-wsa+renesas@sang-engineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201095257.4446-5-wsa+renesas@sang-engineering.com>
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 01 Dec 2026 10:52:58 +0100, Wolfram Sang wrote:
> X5H is the first member of the R-Car Gen5 family. The biggest change is
> that only one interrupt is used instead of many. Also, only one reset is
> needed.
> 
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> ---
> 
> Passed 'dt_binding_check' and 'dtbs_check' for all users of this I3C
> controller here.
> 
>  .../devicetree/bindings/i3c/renesas,i3c.yaml  | 108 ++++++++++++------
>  1 file changed, 70 insertions(+), 38 deletions(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

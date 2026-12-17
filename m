Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14748606A32C
	for <linux-i3c@archiver.kernel.org>; Thu, 17 Dec 2026 15:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eEyr0JNz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlGkDw+9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NxbaO4F8S5CSS7PMeiPqZpjWgIemx2RpUrXeEExXyhM=; b=eEyr0JNzWgWbUarl1RsdvDkiTq
	0XwjzRzn0cV9IPLUso0asuifgO0VjlqDJzBcT4oSLnS+qX2P4bow5b9Pwzd/77S8ucmtruIusdYj3
	WXHCym3trfWYGcjcvQxwChCdfzK16qsrLqqxoHhCCIDYWZBOs5xNRQtBXz+YA6JBSh/1ay9jRICqK
	7JA7l1GGEFqntuToJaVHVYgu3MCMyC7Vo/oHHo9PuGGjHew3HFiIZq7D3/y1V/NuGjsXKHdH6j3Ni
	pgkgo3KYVZVPgIfxjHUtXPWmCTEKs2ZsGH1X7y8fRSNKTQnEgWXcw2+kE7woF3mmILvlJXqI4QOFI
	dnDY3HUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDX2-0000000HDjj-27ZH;
	Thu, 17 Dec 2026 15:36:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDX0-0000000HDjX-1rQb
	for linux-i3c@lists.infradead.org;
	Thu, 17 Dec 2026 15:36:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8F38660E4F;
	Thu, 17 Dec 2026 15:36:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3EB11F000D9;
	Thu, 17 Dec 2026 15:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521793;
	bh=hzM2ls6vLRPD2RKR1iXRWmpyhxVKzny5TfiYOQvPFdI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nlGkDw+9z520q21W/o2wiCUOnqTKJcbZ3PcSiZ4BiQ/uodZ8rV7nF4fxIbJcdMUvu
	 PHoG/w6SYQFk/WLb8M8XWcpyWIGJJRUIWMPFIK4GfQ9Hmr9eSVnMNXxrC/9lX9yqIp
	 TM4TctdkG2HHMVeQQAx68UpI/x6pFSR3ZpXg7cpAdMs4PXWa1I6DaxofLFUkBTXUIC
	 5rXq11rMxtE28y8KjOWFFoEtlEo11fuAGV01MvzGWMpUESuYlIKK/8qqX/0dZnqaQP
	 kb30caZ0aijUZWZOZNv1FdMIfDBtvfi88Q2dN/pAaEiKtLjM/JL8Jm+A6Rmd3P4ZZ1
	 dsgWePjO8wU9g==
Date: Thu, 17 Dec 2026 09:36:31 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Billy Tsai <billy_tsai@aspeedtech.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	linux-i3c@lists.infradead.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	devicetree@vger.kernel.org,
	"Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>
Subject: Re: [PATCH v4] dt-bindings: i3c: Document generic bus timing
 properties
Message-ID: <179752179095.334814.13470096058777937695.robh@kernel.org>
References: <20261211-i3c-bus-timing-binding-v4-1-28f730952557@aspeedtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211-i3c-bus-timing-binding-v4-1-28f730952557@aspeedtech.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 11 Dec 2026 18:54:10 +0800, Billy Tsai wrote:
> The push-pull SCL period is normally derived from i3c-scl-hz, and the
> tCAS/tCBP periods around START and STOP conditions from the SCL low
> period of the applicable bus context. The open-drain SCL period, the
> push-pull SDA output hold time and the clock-stalling SCL low period
> come from controller defaults. Board-level trace length, pull-up
> strength and capacitive loading can require different values than
> these produce for a given board.
> 
> Document properties to override these, naming them after the MIPI I3C
> Basic Specification v1.1.1 timing parameters they adjust:
> 
>  - i3c-pp-scl-high-period-ns, i3c-pp-scl-low-period-ns
>    tHIGH, tLOW: Table 87 (I3C Push-Pull Timing Parameters)
> 
>  - i3c-od-scl-high-period-ns, i3c-od-scl-low-period-ns
>    tHIGH, tLOW_OD: Table 86 (I3C Open Drain Timing Parameters)
> 
>  - i3c-pp-sda-hold-ns
>    tHD_PP: Table 87 (I3C Push-Pull Timing Parameters)
> 
>  - i3c-cas-period-ns, i3c-cbp-period-ns
>    tCAS, tCBP: Table 86, Figures 144/145 (I3C Open Drain Timing
>    Parameters). These carry the protocol minima as constraints.
> 
>  - i3c-sr-p-scl-low-period-ns
>    The SCL low period held while a Controller stalls the clock in
>    the T-Bit phase before a STOP or repeated START, per Section
>    5.1.2.5 "Controller Clock Stalling" (Figures 19 and 20). The
>    specification describes this requirement qualitatively and does
>    not assign it a dedicated timing symbol, unlike the other
>    properties above.
> 
> The SCL high and low periods together define the SCL period and duty
> cycle, so each push-pull or open-drain pair is overridden as a whole:
> setting one property of a pair requires the other. Any property left
> out keeps its default.
> 
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
> ---
> These board-level I3C timing overrides were posted as part of the
> AST2700 I3C HCI series. The DesignWare I3C master driver needs the same
> properties [1], so the binding is posted on its own here and the
> AST2700 series will be resent on top of it.
> 
> [1] https://lore.kernel.org/r/c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com
> 
> Changes in v4:
> - Post separately from the AST2700 I3C HCI series
> - Use folded block scalars for the new property descriptions
> - State in the commit message where each default comes from and that
>   the SCL high and low period overrides are set in pairs
> - Collect Frank's Reviewed-by
> - Link to v3: https://lore.kernel.org/r/20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com
> ---
>  Documentation/devicetree/bindings/i3c/i3c.yaml | 89 ++++++++++++++++++++++++++
>  1 file changed, 89 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

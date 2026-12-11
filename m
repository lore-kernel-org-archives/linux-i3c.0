Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF533606A32D
	for <linux-i3c@archiver.kernel.org>; Fri, 11 Dec 2026 09:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Oinf11vk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Qeq+6dia;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YjJn9lxp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UmFYEjgCZi0P0ZlY0xopoa+dQ5aCZSV7R4wPFO6RvLE=; b=Oinf11vkLV7svKoY/cl8qiaTZg
	36CFP95/VVMSGeU+h2EDLKgMVasqd3WDeQg9JM8HflIS/xU5V0TXq049RtFuxzN0DfVD1zZr4YdZp
	Dd4l4s/Ul+xr+wluFiYz52Lf1lp1EnevxWkyQUKqFjaCCh2oHw1zrqWCcyhYfnQ6qsJwngzG+jcW/
	IGt5FXnkDBaIHa7YHd81lhiZ2+CIuLn0tgsxvOzdmLdlo0QHOxIEz4BzTYBnDMpfxRmvEKcnHZD/N
	gCuHNKbv+Iii1cFSpE+o8oGU86yaxc27kodQv9WvjomyR3gt8BmO3dIDgcQwUugIeb260bUrGR1/E
	5jcYXTdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxAA-00000000J8J-22U6;
	Fri, 11 Dec 2026 09:43:38 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxA8-00000000J6c-1dgs;
	Fri, 11 Dec 2026 09:43:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=8WGEZtMjVSGQyYuIxjK8Pnd9YN1IOJbdPexo4pqn2D8=; b=Qeq+6diaPbiOFGjFsKXvxT+fdR
	4y4mudb6i9OY6tI9spdqUNhVKj/kn3vyCvUNuhcQQHZw+zWYDqwSYCQQl/afJ6xrX8b0pXkJ2FmzB
	Ema5w3oKqwlXpoghdRsOiCKAXZZFdwW7xsJWR8DggttnL55o9JroWUNc7QQWQjW2dIEDUEiz8Nmva
	zexHMlRAS4y2qHlQmNUc+HB550AcWMjFWcQ6GiQegrwIPULajh1x7lekOInrK/eQKtlYXoWA1MK61
	y0erIGV43BS8iDIgda+R8DQTLsGF4J0n+a8Dc4Ew8gCoK/xOYKVu55cisESeNn+64+bxFX18dyAAk
	CqQheKIA==;
Received: from mgamail.intel.com ([192.198.163.12])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbx9r-00000002Ugb-41xb;
	Fri, 11 Dec 2026 09:43:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796982200; x=1828518200;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=8WGEZtMjVSGQyYuIxjK8Pnd9YN1IOJbdPexo4pqn2D8=;
  b=YjJn9lxpglZnsrlYSbADJ6DBSE/Y+/cOwl527ooYq4FNGJ0oQZR1b6lt
   CAZzCoqBO871PxX+j3nlo0c2tJvLGM8+d+C/WrRNmXEKhR0m9N8YLBKEq
   VSMITu7APPecwgZSziM7Upvy1vg0bFmCdWAchF0qw9YVAr5Nj+avb5IPl
   TEdr3h1zuOdCN/5zro9Mvk0DVk6asWkBn+Mdpqbz2g0FbKxUC4P/2xAWC
   4dTmXdrXzhHIRnqNzkwZBConKMRWybZHMMMle1uwssjk0X0WTg/7VjXp8
   vYqUj1Lzc+KOZHTl/zb2j2NYKz7u5plo66dSrDYL6/c9/xQPJSQ3PHOjm
   A==;
X-CSE-ConnectionGUID: wAeJ+m/OTH61UyIGVF5x4w==
X-CSE-MsgGUID: 4E7DfIk/RGqm8dF8/Uvz3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5902326"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5902326"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:43:11 -0800
X-CSE-ConnectionGUID: boB8XSEhS3awSJE921u3sg==
X-CSE-MsgGUID: YmL6KvS2QSiIgLBI3bWyyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17468449"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:43:11 -0800
Received: from [10.94.251.118] (unknown [10.94.251.118])
	by linux.intel.com (Postfix) with ESMTP id 4EDFB20B8CD1;
	Fri, 11 Dec 2026 01:43:07 -0800 (PST)
Message-ID: <c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com>
Date: Fri, 11 Dec 2026 10:43:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/10] dt-bindings: i3c: Document generic bus timing
 properties
To: Billy Tsai <billy_tsai@aspeedtech.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>
Cc: tbevis@amazon.com, linux-i3c@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
Content-Language: en-US
From: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>
In-Reply-To: <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094332_053710_8A28A17A 
X-CRM114-Status: GOOD (  23.45  )
X-Spam-Score: -3.1 (---)
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/2026 4:07 AM, Billy Tsai wrote:
> The push-pull and open-drain SCL periods, push-pull SDA output hold
> time, and the tCAS/tCBP periods around START and STOP conditions are
> normally derived from i3c-scl-hz, but board-level trace length,
> pull-up strength and capacitive loading can require different values
> than what that derivation produces for a given board.
>
> Document properties to override each of these independently, naming
> them after the MIPI I3C Basic Specification v1.1.1 timing parameters
> they adjust:
>
>   - i3c-pp-scl-high-period-ns, i3c-pp-scl-low-period-ns
>     tHIGH, tLOW: Table 87 (I3C Push-Pull Timing Parameters)
>
>   - i3c-od-scl-high-period-ns, i3c-od-scl-low-period-ns
>     tHIGH, tLOW_OD: Table 86 (I3C Open Drain Timing Parameters)
>
>   - i3c-pp-sda-hold-ns
>     tHD_PP: Table 87 (I3C Push-Pull Timing Parameters)
>
>   - i3c-cas-period-ns, i3c-cbp-period-ns
>     tCAS, tCBP: Table 86, Figures 144/145 (I3C Open Drain Timing
>     Parameters). These carry the protocol minima as constraints.
>
>   - i3c-sr-p-scl-low-period-ns
>     The SCL low period held while a Controller stalls the clock in
>     the T-Bit phase before a STOP or repeated START, per Section
>     5.1.2.5 "Controller Clock Stalling" (Figures 19 and 20). The
>     specification describes this requirement qualitatively and does
>     not assign it a dedicated timing symbol, unlike the other
>     properties above.
>
> Any property left out keeps the derived default.
>
> Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
> ---
>   Documentation/devicetree/bindings/i3c/i3c.yaml | 89 ++++++++++++++++++++++++++
>   1 file changed, 89 insertions(+)
Hi, would you mind submitting this binding separately? It seems to have 
no objections from the community, so we may expect it appearing in the 
tree and I want to re-use it to configure the properties in the another 
I3C master driver (i.e. DW).
> diff --git a/Documentation/devicetree/bindings/i3c/i3c.yaml b/Documentation/devicetree/bindings/i3c/i3c.yaml
> index 5603f2e7807d..7bbc6a66cf88 100644
> --- a/Documentation/devicetree/bindings/i3c/i3c.yaml
> +++ b/Documentation/devicetree/bindings/i3c/i3c.yaml
> @@ -57,6 +57,85 @@ properties:
>   
>         May not be supported by all controllers.
>   
> +  i3c-pp-scl-high-period-ns:
> +    minimum: 24
> +    description: |
> +      Push-pull SCL high period override, in nanoseconds (tHIGH, MIPI
> +      I3C Basic Specification v1.1.1 Table 87). When undefined, the
> +      value is derived from i3c-scl-hz.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-pp-scl-low-period-ns:
> +    minimum: 24
> +    description: |
> +      Push-pull SCL low period override, in nanoseconds (tLOW, MIPI I3C
> +      Basic Specification v1.1.1 Table 87). When undefined, the value is
> +      derived from i3c-scl-hz.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-od-scl-high-period-ns:
> +    description: |
> +      Open-drain SCL high period override, in nanoseconds (tHIGH, MIPI
> +      I3C Basic Specification v1.1.1 Table 86). Open-drain timing is not
> +      a function of i3c-scl-hz; when undefined, the controller uses its
> +      own default.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-od-scl-low-period-ns:
> +    minimum: 200
> +    description: |
> +      Open-drain SCL low period override, in nanoseconds (tLOW_OD, MIPI
> +      I3C Basic Specification v1.1.1 Table 86). Open-drain timing is not
> +      a function of i3c-scl-hz; when undefined, the controller uses its
> +      own default.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-pp-sda-hold-ns:
> +    description: |
> +      Push-pull SDA output hold time override relative to the SCL edge,
> +      in nanoseconds (tHD_PP, MIPI I3C Basic Specification v1.1.1 Table
> +      87). When undefined, the controller uses its own default.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-cas-period-ns:
> +    minimum: 39
> +    description: |
> +      Clock-after-start (tCAS) period override driven after a START
> +      condition, in nanoseconds (MIPI I3C Basic Specification v1.1.1
> +      Table 86, Figure 144). When absent it is derived from the SCL low
> +      period of the applicable bus context, clamped to the protocol
> +      minimum.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-cbp-period-ns:
> +    minimum: 20
> +    description: |
> +      Clock-before-stop (tCBP) period override driven before a STOP
> +      condition, in nanoseconds (MIPI I3C Basic Specification v1.1.1
> +      Table 86, Figure 145). When absent it is derived from the SCL low
> +      period of the applicable bus context, clamped to the protocol
> +      minimum.
> +
> +      May not be supported by all controllers.
> +
> +  i3c-sr-p-scl-low-period-ns:
> +    description: |
> +      SCL low period override used while extending (stalling) the clock
> +      in the T-Bit phase before a STOP or repeated START condition, in
> +      nanoseconds (MIPI I3C Basic Specification v1.1.1 Section 5.1.2.5
> +      "Controller Clock Stalling", Figures 19 and 20; no dedicated
> +      timing symbol is defined there). Kept separate from the push-pull
> +      SCL low period to satisfy that requirement. When undefined, the
> +      controller uses its own default.
> +
> +      May not be supported by all controllers.
> +
>     mctp-controller:
>       type: boolean
>       description: |
> @@ -67,6 +146,16 @@ required:
>     - "#address-cells"
>     - "#size-cells"
>   
> +dependencies:
> +  i3c-pp-scl-high-period-ns:
> +    - i3c-pp-scl-low-period-ns
> +  i3c-pp-scl-low-period-ns:
> +    - i3c-pp-scl-high-period-ns
> +  i3c-od-scl-high-period-ns:
> +    - i3c-od-scl-low-period-ns
> +  i3c-od-scl-low-period-ns:
> +    - i3c-od-scl-high-period-ns
> +
>   patternProperties:
>     "@[0-9a-f]+$":
>       type: object
>


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1020D606A329
	for <linux-i3c@archiver.kernel.org>; Fri, 11 Dec 2026 10:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bgg5WRNU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=SpdKqxwz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:Message-ID:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zbjkmWwxdWfr2GMokv4hkr26Sbq5JUqpCc4SopRnlRU=; b=bgg5WRNUsPddCB2qXtC3l2qQ04
	hMRN0OFJP/D6npusos7hglODQYR9w214mA9M2bAXCgDaM9jRVE3bCTqjiNgiJDArCzScpwNSfG0nJ
	9z73Q3U7r1HslukseB0v4oYk6X70t79pmBL4UrOYseanvd9NZkAODBf9NSOaPBp/tc23GZFUFIFe6
	ve5pEJxc7QnM/PevtIH7LDNONn4YK/L8yhHwl20uBXIHotHG6wcTN1hpL+pwddRe6vahjkx1oiCIr
	7ZSLxJ13riJgqxSrvYAB3/isQnVZ55v5wVfQznfcPhT6+UtkFhYUN6ucqjRbNFdkfPcf8xxlAm67B
	gg97PMLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyHO-00000000V37-3AwK;
	Fri, 11 Dec 2026 10:55:10 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyHM-00000000V2i-3o0d
	for linux-i3c@bombadil.infradead.org;
	Fri, 11 Dec 2026 10:55:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=CC:To:Message-ID:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:In-Reply-To:References;
	bh=7cJudCf5TG6BGsfrxt2CwVBkbd/b3W57JxSVZys/tRs=; b=SpdKqxwzg9hHNuhllD2tEs95SP
	TL4LRVaPQSpanfKG9hpW+SXxofAmMc6aFKAdVyoRjo6Ioi0RDRUQZQ0i0BHBJ8OZKHZCw6ok5dXGe
	dgCGNO/NJrIwapx7CEEp4qxB3USex7MgbsNQWBpstcQji1p32VObCfy/j2fdUoumFRjTaM+wlAzox
	r4JEUr1e9mDxLFpz+vm5gy4DvnEB5tZIh+b+4WzsWOXLZ4zShRlnkvASdRpjvj3q5vs2YRdXVKLhz
	cThiuHaDH62oEPutEtYVqthLeWIiAxiikQlJTCbVOPn8bNckiP2PCAPip1mRDC3F0p/Av6+47dyTj
	3KnP3mkQ==;
Received: from [211.20.114.72] (helo=twmbx01.aspeedtech.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyH7-00000002YQj-3GUF
	for linux-i3c@lists.infradead.org;
	Fri, 11 Dec 2026 10:55:07 +0000
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 11 Dec
 2026 18:54:19 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 11 Dec 2026 18:54:19 +0800
From: Billy Tsai <billy_tsai@aspeedtech.com>
Date: Fri, 11 Dec 2026 18:54:10 +0800
Subject: [PATCH v4] dt-bindings: i3c: Document generic bus timing
 properties
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <20261211-i3c-bus-timing-binding-v4-1-28f730952557@aspeedtech.com>
X-B4-Tracking: v=1; b=H4sIAFHWG2sC/x2MQQ5AMBQFryJ/7SdagriKWFR9vIWSFpGIuyury
 SxmbgriIYGa5CYvJwJWF6VIE7KzcZMwhuikM10qrRQjt9wfgXcscBP3cMPH2pRSWCNZXlcU483
 LiOsft93zvEWtCi5oAAAA
X-Change-ID: 20261211-i3c-bus-timing-binding-8a6e4cae0387
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Miquel Raynal
	<miquel.raynal@bootlin.com>
CC: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>,
	<linux-i3c@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Billy Tsai <billy_tsai@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986459; l=6717;
 i=billy_tsai@aspeedtech.com; s=20251118; h=from:subject:message-id;
 bh=UrBP9CBOyBJT167BH/H64et8pLJApwrPndz0cac4QYw=;
 b=0mEXo9S7GhhEUeCzn777Lz9LP6QhVv8EfeubQWojAXodywpbyncIaklBqU5kwpKNib3boIxih
 lUK8oFO821oD+egla9zIG7eDGr0c45Je4cRZvvqbBgqe70jnfCJt6cf
X-Developer-Key: i=billy_tsai@aspeedtech.com; a=ed25519;
 pk=/A8qvgZ6CPfnwKgT6/+k+nvXOkN477MshEGJvVdzeeQ=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_105454_372112_649D8017 
X-CRM114-Status: GOOD (  11.84  )
X-Spam-Score: 1.3 (+)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The push-pull SCL period is normally derived from i3c-scl-hz, and the
tCAS/tCBP periods around START and STOP conditions from the SCL low
period of the applicable bus context. The open-drain SCL period, the
push-pull SDA output hold time and the clock-stalling SCL low period
come from controller defaults. Board-level trace length, pull-up
strength and capacitive loading can require different values than
these produce for a given board.

Document properties to override these, naming them after the MIPI I3C
Basic Specification v1.1.1 timing parameters they adjust:

 - i3c-pp-scl-high-period-ns, i3c-pp-scl-low-period-ns
   tHIGH, tLOW: Table 87 (I3C Push-Pull Timing Parameters)

 - i3c-od-scl-high-period-ns, i3c-od-scl-low-period-ns
   tHIGH, tLOW_OD: Table 86 (I3C Open Drain Timing Parameters)

 - i3c-pp-sda-hold-ns
   tHD_PP: Table 87 (I3C Push-Pull Timing Parameters)

 - i3c-cas-period-ns, i3c-cbp-period-ns
   tCAS, tCBP: Table 86, Figures 144/145 (I3C Open Drain Timing
   Parameters). These carry the protocol minima as constraints.

 - i3c-sr-p-scl-low-period-ns
   The SCL low period held while a Controller stalls the clock in
   the T-Bit phase before a STOP or repeated START, per Section
   5.1.2.5 "Controller Clock Stalling" (Figures 19 and 20). The
   specification describes this requirement qualitatively and does
   not assign it a dedicated timing symbol, unlike the other
   properties above.

The SCL high and low periods together define the SCL period and duty
cycle, so each push-pull or open-drain pair is overridden as a whole:
setting one property of a pair requires the other. Any property left
out keeps its default.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
---
These board-level I3C timing overrides were posted as part of the
AST2700 I3C HCI series. The DesignWare I3C master driver needs the same
properties [1], so the binding is posted on its own here and the
AST2700 series will be resent on top of it.

[1] https://lore.kernel.org/r/c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com

Changes in v4:
- Post separately from the AST2700 I3C HCI series
- Use folded block scalars for the new property descriptions
- State in the commit message where each default comes from and that
  the SCL high and low period overrides are set in pairs
- Collect Frank's Reviewed-by
- Link to v3: https://lore.kernel.org/r/20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com
---
 Documentation/devicetree/bindings/i3c/i3c.yaml | 89 ++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/Documentation/devicetree/bindings/i3c/i3c.yaml b/Documentation/devicetree/bindings/i3c/i3c.yaml
index 5603f2e7807d..fb758f18e44d 100644
--- a/Documentation/devicetree/bindings/i3c/i3c.yaml
+++ b/Documentation/devicetree/bindings/i3c/i3c.yaml
@@ -57,6 +57,85 @@ properties:
 
       May not be supported by all controllers.
 
+  i3c-pp-scl-high-period-ns:
+    minimum: 24
+    description: >
+      Push-pull SCL high period override, in nanoseconds (tHIGH, MIPI
+      I3C Basic Specification v1.1.1 Table 87). When undefined, the
+      value is derived from i3c-scl-hz.
+
+      May not be supported by all controllers.
+
+  i3c-pp-scl-low-period-ns:
+    minimum: 24
+    description: >
+      Push-pull SCL low period override, in nanoseconds (tLOW, MIPI I3C
+      Basic Specification v1.1.1 Table 87). When undefined, the value is
+      derived from i3c-scl-hz.
+
+      May not be supported by all controllers.
+
+  i3c-od-scl-high-period-ns:
+    description: >
+      Open-drain SCL high period override, in nanoseconds (tHIGH, MIPI
+      I3C Basic Specification v1.1.1 Table 86). Open-drain timing is not
+      a function of i3c-scl-hz; when undefined, the controller uses its
+      own default.
+
+      May not be supported by all controllers.
+
+  i3c-od-scl-low-period-ns:
+    minimum: 200
+    description: >
+      Open-drain SCL low period override, in nanoseconds (tLOW_OD, MIPI
+      I3C Basic Specification v1.1.1 Table 86). Open-drain timing is not
+      a function of i3c-scl-hz; when undefined, the controller uses its
+      own default.
+
+      May not be supported by all controllers.
+
+  i3c-pp-sda-hold-ns:
+    description: >
+      Push-pull SDA output hold time override relative to the SCL edge,
+      in nanoseconds (tHD_PP, MIPI I3C Basic Specification v1.1.1 Table
+      87). When undefined, the controller uses its own default.
+
+      May not be supported by all controllers.
+
+  i3c-cas-period-ns:
+    minimum: 39
+    description: >
+      Clock-after-start (tCAS) period override driven after a START
+      condition, in nanoseconds (MIPI I3C Basic Specification v1.1.1
+      Table 86, Figure 144). When absent it is derived from the SCL low
+      period of the applicable bus context, clamped to the protocol
+      minimum.
+
+      May not be supported by all controllers.
+
+  i3c-cbp-period-ns:
+    minimum: 20
+    description: >
+      Clock-before-stop (tCBP) period override driven before a STOP
+      condition, in nanoseconds (MIPI I3C Basic Specification v1.1.1
+      Table 86, Figure 145). When absent it is derived from the SCL low
+      period of the applicable bus context, clamped to the protocol
+      minimum.
+
+      May not be supported by all controllers.
+
+  i3c-sr-p-scl-low-period-ns:
+    description: >
+      SCL low period override used while extending (stalling) the clock
+      in the T-Bit phase before a STOP or repeated START condition, in
+      nanoseconds (MIPI I3C Basic Specification v1.1.1 Section 5.1.2.5
+      "Controller Clock Stalling", Figures 19 and 20; no dedicated
+      timing symbol is defined there). Kept separate from the push-pull
+      SCL low period to satisfy that requirement. When undefined, the
+      controller uses its own default.
+
+      May not be supported by all controllers.
+
   mctp-controller:
     type: boolean
     description: |
@@ -67,6 +146,16 @@ required:
   - "#address-cells"
   - "#size-cells"
 
+dependencies:
+  i3c-pp-scl-high-period-ns:
+    - i3c-pp-scl-low-period-ns
+  i3c-pp-scl-low-period-ns:
+    - i3c-pp-scl-high-period-ns
+  i3c-od-scl-high-period-ns:
+    - i3c-od-scl-low-period-ns
+  i3c-od-scl-low-period-ns:
+    - i3c-od-scl-high-period-ns
+
 patternProperties:
   "@[0-9a-f]+$":
     type: object

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261211-i3c-bus-timing-binding-8a6e4cae0387

Best regards,
-- 
Billy Tsai <billy_tsai@aspeedtech.com>


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

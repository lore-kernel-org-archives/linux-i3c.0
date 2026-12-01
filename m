Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA15606A683
	for <linux-i3c@archiver.kernel.org>; Tue,  1 Dec 2026 09:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PsxRGYA4;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=O1cRIex1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2zPryJKSAvLQEEpSVcoSjXgklNgHsscqtJHXepWfW1M=; b=PsxRGYA4CEvgr2V8Oc6Q8uTBf4
	xzREIgV+nnWMWdr6oF+njVpmIKFfOzXswb6Pmq+m7e0X4i+8YMj4cA+A1fsAYhMPYo7h+AESZGCjf
	XVZsbDEOjo5jyEBIyV5ePTxHYDdPa7R+i+/XbjGH4byCRQkbd/xzQpGoCuWC3bwsesw/SlDE/JM9V
	GIaMxNThoWVEQ78wW9jSuLWCj6JRodeHWdN+Aq1kt48xJLJBvKwly3KeUtRNrgs8xloCeVtADvHWr
	yo/SMyWB4Db9oPtTXw/RaklRkmFaStePtfkHHBehS6Y4wGal9YbHfc9u0Aa64k1djSGOp20+Vi8hs
	1l6dNU0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKYC-00000007GwN-2BWp;
	Tue, 01 Dec 2026 09:53:30 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKY8-00000007GuT-2a8G
	for linux-i3c@lists.infradead.org;
	Tue, 01 Dec 2026 09:53:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:in-reply-to:references:mime-version:content-transfer-encoding;
	 s=k1; bh=K3H5Ow2ZFzhD6XI8W/vf4dkP0CrNNnw04Fp4tXeYrnc=; b=O1cRIe
	x1P8XzAosce9YoJFWupQlqXnW/X6wzZoJ1W5UMTx167y3U7v/y28/+I8mEbWNPRR
	5eHQpUo3Qk7Z5GLZEcywSCIUFrClfhaTY0dLqx6of37l3JlnYxAJKva8E1fi6YcT
	GtYksDHwQzc1jBRdH46w0h/9LA1gDna+8Ax04K+UzyuOc+cPbTSxY4ahsspmWhQp
	rpvwBEa+cvOcIkrPZxP0+lfnSvml2QPFcp1Ii8W0pN6ixyG6NQZUNdVhTRCcVsEZ
	cRDLhgoiZofP+fsfSYB4Dwyrj/Lq+fRHFHXQh+FMeRLmwsEXO5/sdMZXnv1QPzGR
	6oN86oAbBDEsRP9A==
Received: (qmail 218376 invoked from network); 1 Dec 2026 10:53:17 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 1 Dec 2026 10:53:17 +0100
X-UD-Smtp-Session: l3s3148p1@ThPafo9hYrEujnuD
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-i3c@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: i3c: renesas,i3c: add R-Car Gen5 support
Date: Tue,  1 Dec 2026 10:52:58 +0100
Message-ID: <20261201095257.4446-5-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
References: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_015325_137694_C55BEFC4 
X-CRM114-Status: UNSURE (   8.63  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

X5H is the first member of the R-Car Gen5 family. The biggest change is
that only one interrupt is used instead of many. Also, only one reset is
needed.

Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---

Passed 'dt_binding_check' and 'dtbs_check' for all users of this I3C
controller here.

 .../devicetree/bindings/i3c/renesas,i3c.yaml  | 108 ++++++++++++------
 1 file changed, 70 insertions(+), 38 deletions(-)

diff --git a/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml b/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml
index a20d875086d4..ceff97a5ddf7 100644
--- a/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml
+++ b/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml
@@ -22,51 +22,59 @@ properties:
               - renesas,r9a09g056-i3c # RZ/V2N
               - renesas,r9a09g057-i3c # RZ/V2H(P)
           - const: renesas,r9a09g047-i3c
+      - items:
+          - enum:
+              - renesas,r8a78000-i3c # R-Car X5H
+          - const: renesas,rcar-gen5-i3c
 
   reg:
     maxItems: 1
 
   interrupts:
-    items:
-      - description: Non-recoverable internal error interrupt
-      - description: Normal transfer error interrupt
-      - description: Normal transfer abort interrupt
-      - description: Normal response status buffer full interrupt
-      - description: Normal command buffer empty interrupt
-      - description: Normal IBI status buffer full interrupt
-      - description: Normal Rx data buffer full interrupt
-      - description: Normal Tx data buffer empty interrupt
-      - description: Normal receive status buffer full interrupt
-      - description: START condition detection interrupt
-      - description: STOP condition detection interrupt
-      - description: Transmit end interrupt
-      - description: NACK detection interrupt
-      - description: Arbitration lost interrupt
-      - description: Timeout detection interrupt
-      - description: Wake-up condition detection interrupt
-      - description: HDR Exit Pattern detection interrupt
-    minItems: 16
+    oneOf:
+      - items:
+          - description: Non-recoverable internal error interrupt
+          - description: Normal transfer error interrupt
+          - description: Normal transfer abort interrupt
+          - description: Normal response status buffer full interrupt
+          - description: Normal command buffer empty interrupt
+          - description: Normal IBI status buffer full interrupt
+          - description: Normal Rx data buffer full interrupt
+          - description: Normal Tx data buffer empty interrupt
+          - description: Normal receive status buffer full interrupt
+          - description: START condition detection interrupt
+          - description: STOP condition detection interrupt
+          - description: Transmit end interrupt
+          - description: NACK detection interrupt
+          - description: Arbitration lost interrupt
+          - description: Timeout detection interrupt
+          - description: Wake-up condition detection interrupt
+          - description: HDR Exit Pattern detection interrupt
+      - items:
+          - description: Main interrupt
 
   interrupt-names:
-    items:
-      - const: ierr
-      - const: terr
-      - const: abort
-      - const: resp
-      - const: cmd
-      - const: ibi
-      - const: rx
-      - const: tx
-      - const: rcv
-      - const: st
-      - const: sp
-      - const: tend
-      - const: nack
-      - const: al
-      - const: tmo
-      - const: wu
-      - const: exit
-    minItems: 16
+    oneOf:
+      - items:
+          - const: ierr
+          - const: terr
+          - const: abort
+          - const: resp
+          - const: cmd
+          - const: ibi
+          - const: rx
+          - const: tx
+          - const: rcv
+          - const: st
+          - const: sp
+          - const: tend
+          - const: nack
+          - const: al
+          - const: tmo
+          - const: wu
+          - const: exit
+      - items:
+          - const: main
 
   clocks:
     items:
@@ -89,11 +97,13 @@ properties:
     items:
       - description: Reset signal
       - description: APB interface reset signal/SCAN reset signal
+    minItems: 1
 
   reset-names:
     items:
       - const: presetn
       - const: tresetn
+    minItems: 1
 
 required:
   - compatible
@@ -137,10 +147,32 @@ allOf:
         clock-names:
           minItems: 3
         interrupts:
+          minItems: 16
           maxItems: 16
         interrupt-names:
+          minItems: 16
           maxItems: 16
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: renesas,rcar-gen5-i3c
+    then:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+        interrupts:
+          maxItems: 1
+        interrupt-names:
+          maxItems: 1
+
 unevaluatedProperties: false
 
 examples:
-- 
2.53.0


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

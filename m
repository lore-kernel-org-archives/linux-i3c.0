Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7100F606A33F
	for <linux-i3c@archiver.kernel.org>; Mon, 21 Dec 2026 13:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JwGisQrz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QW8HT8Bl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FU8fOHi8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gw6ZdI95vbmIpO38Xh59SkOxdus3f3FEqwS11r5XTG8=; b=JwGisQrzVKnImnRjNefnIXrTMF
	k0QH8gZcW2LDSLsRKx0ZjkFUfnyvP/HBWtR1VMhbFMayyyM4tccxaDXnmORApOBoEnZ8FB73LK/jO
	/pzqfQFQXQbdlWxK9PzbwwqjzWUkA+sDQbiiGX5bHma4UvImqUhPIIACJnaZiBkF0+vZ7vdISeuOc
	b1RVhsNFocDZPYOs3FuKrBQgXa5NIyomM32XEpVwF4nixCCh+NhK6uQ0+sRebQUUFgy4qjlk3NGmg
	C2mL792oI1AabuiNSqDi3XdrGZb5Qrcj0NQuqenuJn+hco/sy3TpImnYEiF5PsXT8mGFRQhptPETs
	drnekswA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdJ4-000000085Ph-0gyV;
	Mon, 21 Dec 2026 13:20:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdIt-000000085Hi-1osx
	for linux-i3c@lists.infradead.org;
	Mon, 21 Dec 2026 13:19:59 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUvHF095557
	for <linux-i3c@lists.infradead.org>; Mon, 21 Dec 2026 13:19:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vDbms9YZLdhykBwyZQdXXhdSdrN9VLiSkhS99R6pcZs=; b=QW8HT8Blc2t606SU
	YxmJpNWmwPJcuvOVHGS/NNkkxayqEPk4JLMnLFa8BCG27q4lDeQnhSUpYvSQ0/bO
	kPhXPKIQK4Bi2updYm7bCkvK4/QD56U2tpyTG7kAe9u5v+1/FYgVMNgSGFZQIpYA
	v7/mkmeJqxPLuZegrM9NebB9eRSZFmwiTfhXYGlqdhvs6mDJRpBrwsorq56vOxc4
	k/FCmPH6cz7vNErYEHzm6ccPVazE+EWoTkOPKZ08yw6eaaplvt70SvVlBBLrsLAI
	6T2ngRUHMHg063MhwEzWavQ9DYIvZGFDJcZB89t+MY/GVvTE6jzmeV1vwdqCQDKt
	BNI8og==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ahb52-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i3c@lists.infradead.org>; Mon, 21 Dec 2026 13:19:50 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb9ad93808so110826a91.1
        for <linux-i3c@lists.infradead.org>; Mon, 21 Dec 2026 05:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797859189; x=1798463989; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vDbms9YZLdhykBwyZQdXXhdSdrN9VLiSkhS99R6pcZs=;
        b=FU8fOHi8AzzKZdnkORQ6H6JWlkg9k80P16w2jcgpKaEwTGouXINXnq1VazQlYG0iOk
         NUFzNjtP0hz+4n3IS0mgMekEhYaOuT4o6AHlufqIaa+fu1qL8D51G0JVZpCLsiZu8qC8
         ZxdczVusX6lbG/2MOZz2W4LHMb916X80J2SN22McrboYrY7EK+BA76T+Lr/WnnjojRkl
         5rTDJi1GvnGEsNoXqPgLxVmhEJDaqy3Te5JBKLIqW7cOusagRkuWDTPR9G+A/3GBq6VH
         4G8r2hyfCrPCCga5lmw2c1dcwMyTm8/lpor/4WL6p2tLdnFx99vY71exFvL3I+Ezxe34
         4txg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859189; x=1798463989;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vDbms9YZLdhykBwyZQdXXhdSdrN9VLiSkhS99R6pcZs=;
        b=Av36a0DGx1pUBtGV0TtHh2KsA7M6lxpTY3TU5jBqEHCOxsO4X4amP+Sb8fFXvMeTym
         iaNHaeELgZgoIA9Zw9bTxYhqF3UCj2lsPKiiXFsZ8PgYH7rHtxwXRF/2bYRbTLMU3m8I
         VGwZsGhXj/B2B2+H27AMbH80YcW4lg/ilvI/OSjgRAgZ6bSzTlAR8mRxvGxiyPHD/kME
         D7xWQHjL5bvTXsKd4FYfGCVfZge1Xf9QaPQuTA1oqxlWmDpheKXefuR5YV0EO929vSz0
         w6/VqUh8qH+27JsY+lLzMxY68YXcswPEj5fL22bOqrRt4cdcU1pn38+NavmykI4JS152
         10uA==
X-Forwarded-Encrypted: i=1; AL+hErEvez6cX7mDGjVM+1ZbW86WFMGOY7NGoUW2dEPsTyjS0A7uOMX2il0cV21bxoFxuBxOJJn2anKrkhA=@lists.infradead.org
X-Gm-Message-State: AB4q+uF9IgQaD95WkvCKQ+BMLvOOGm4CuQKuu00wE/on6dbX5mQJdApy
	r74gbGC1lj5HjG81H/2C9enevxlxLXX9aW6kTyofn7pr9jC2Hx4+jEW8NJUo+vzvRFuguxy9NKP
	nll31udpD446/JS3Jj3bt+a8BIOhvRKu1nd71adSoZZoIXHHneVhREr/awHv6VPQnM0p1
X-Gm-Gg: AZFdTZc9uAPHOihcXRr9DwHojHadrBejI5GN1ruHPR5euP/wEPstKKwnV3mk1jIVGbh
	3AQbaDfhGdmzAOKPcNjX1fhwArrjlTrAdcgelASF/KQn/TPf1AY2m7R81/Oe1kTyN+RVHAtzrhs
	wFDq9/gbBok8QCKdbZG9mYdsp61XM5OkjjmGAKPuGq/2zxR1hod3YyC+UcF4WSNlngxo3+XHVrv
	Fbre4sLJD97nfbrdblRPsG7ZeqqzOCM8E93iVc3EyeCGplhK7tMenCFpWdeTdPYKVZrFSCOKrMH
	zAsxwl6GjEFq3crD7WEHEN6GbtrSfPK6T4uI9reD0oPvp6v93Rrp5ar0JDdG0oCDDRWs4CisC45
	7MRQwzEHFX6TFK/dLf9V43MfTD4R3KHyizLkgqG1cP3RfalGTjdfOwUg3seJx+C864YA+ulA/Ot
	DFaeKVIW+TzsEDuvQ+BW/h
X-Received: by 2002:a17:90b:5650:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b9b4234bbbmr3722068a91.39.1797859189370;
        Mon, 21 Dec 2026 05:19:49 -0800 (PST)
X-Received: by 2002:a17:90b:5650:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b9b4234bbbmr3722044a91.39.1797859188838;
        Mon, 21 Dec 2026 05:19:48 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm11905064a91.6.2026.12.21.05.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:19:48 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 18:49:29 +0530
Subject: [PATCH v8 1/3] dt-bindings: i3c: Add support for Qualcomm I3C
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-i3c-qcom-geni-sdr-mode-support-v8-1-592e26a7bb26@oss.qualcomm.com>
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
In-Reply-To: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>,
        Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-i3c@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859179; l=5779;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=k5M/ERyEoIcK4CejweUQ0H2SZWqLcC7QywqoZlpBGsg=;
 b=eexXhnOHonih+7y6GxE/KBwuuHBNFzHckuraNfGwAhTX3AJdhcmVE+jyDch9mUJsgFmY1UjQ2
 z7EmkCIG7xcAGKWP+QAmwaqEnF7yOKVw3mPC6QO94c8skK3RpMBAJPw
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX7fiHQKdt+xIk
 Lmrt6CQoHv2EoVnUGV02JPB5LMzGSRNJUz6O/J63UJ77BiUDC7dLqNwfLLmWOxxOGV00Jk0M7yw
 Mx+J/axFKPjHaK6nj1Q4hoZ97thB4UY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX7QCDDlO917oM
 z2KQHSog31V2EyWtEPulOfZFaclZuQI/u0hlIBv+gijTdVZmXlq073bCWtnpK28p90/ekM9tfkn
 2mWn8dEWJptQgX1Lsnm32hE4cuL7gSJ9j6FjcypSD4gFdVmbAajmJXTuGKnitFxMvbl7yIwaQKX
 u8ipsdjz5gNS1MNDOToevzfokjvxL58avCLmvMP3bWjvckHEBpAGeifDKHSFO478TOHo9LAALFB
 Mo3HnScdwrPPrvUFaE0qzlNwJbPm9p8lqplhJ7Jv6ZPSZ2/NSft2N2nLL/5nmXH3BW7lm9bLmyu
 SDuWtfwYxo4pApfLcLvJctwvIXHOSibmpnHeXJA+uI8m1lYKbLEn1m9HZ5PdR7J2d84Oa6YfgGP
 ba3HA0kZQxHXCHrgWO1F8tAeX3a8JMSVyCqmrfIw8TkcgB4DoqMN8SnjP08/lqgmJZV7fq8A6yw
 z0pN022JxIJQNVa7SVQ==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b292776 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=9dqj09EbuVqxlStf4QwA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: WMIFhlQ5sMckjuFjsT3eIPaDLLUTWqop
X-Proofpoint-ORIG-GUID: WMIFhlQ5sMckjuFjsT3eIPaDLLUTWqop
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1011 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_051951_607110_77FA7830 
X-CRM114-Status: GOOD (  15.58  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>

Add device tree bindings for the Qualcomm GENI-based I3C controller.

The controller supports I3C SDR transfers in mixed-bus mode with both I2C
and I3C target devices present on the same bus. The binding describes the
I3C controller instance along with its associated In-Band Interrupt (IBI)
controller used for handling I3C target IBI events.

Document the required resources, interrupts, clocks, and dependencies
needed to represent the hardware in device tree.

Signed-off-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 .../devicetree/bindings/i3c/qcom,geni-i3c.yaml     | 120 +++++++++++++++++++++
 .../devicetree/bindings/soc/qcom/qcom,geni-se.yaml |   6 ++
 2 files changed, 126 insertions(+)

diff --git a/Documentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml b/Documentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml
new file mode 100644
index 000000000000..70716ef11d69
--- /dev/null
+++ b/Documentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml
@@ -0,0 +1,120 @@
+# SPDX-License-Identifier: GPL-2.0 OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i3c/qcom,geni-i3c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Geni based QUP I3C Controller
+
+maintainers:
+  - Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
+
+description:
+  Qualcomm GENI-based I3C controller implementing an MIPI I3C bus master.
+  The controller supports SDR transfers in mixed bus mode with both I2C and
+  I3C target devices present on the same bus.
+
+  The controller consists of a GENI Serial Engine (SE) responsible for I3C
+  bus transactions and an associated dedicated IBI controller (IBI_C) block.
+  The IBI_C block is required for the firmware-defined I3C address phase. Its
+  manager interrupt is required; the optional GPII interrupt is reserved for
+  future In-Band Interrupt (IBI) and Hot-Join support.
+
+  I3C controller nodes must be child nodes of a GENI-based Qualcomm Universal
+  Peripheral(QUP) wrapper. Refer to the GENI QUP wrapper binding described in
+  Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml.
+
+allOf:
+  - $ref: i3c.yaml#
+  - $ref: /schemas/soc/qcom/qcom,se-common-props.yaml#
+
+properties:
+  compatible:
+    const: qcom,geni-i3c
+
+  reg:
+    items:
+      - description: SE (Serial Engine) register address space
+      - description: IBI controller (IBI_C) register address space
+
+  clocks:
+    maxItems: 1
+
+  interrupts-extended:
+    minItems: 2
+    items:
+      - description: Core Serial Engine (SE) IRQ
+      - description: IBI controller (IBI_C) manager IRQ
+      - description: Optional IBI controller (IBI_C) GPII IRQ
+
+  interconnects:
+    minItems: 2
+    maxItems: 3
+
+  interconnect-names:
+    minItems: 2
+    items:
+      - const: qup-core
+      - const: qup-config
+      - const: qup-memory
+
+  operating-points-v2: true
+
+  power-domains:
+    maxItems: 1
+
+  dmas:
+    maxItems: 2
+
+  dma-names:
+    items:
+      - const: tx
+      - const: rx
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts-extended
+  - interconnects
+  - interconnect-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/qcom,kaanapali-gcc.h>
+    #include <dt-bindings/interconnect/qcom,kaanapali-rpmh.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        geniqup@8c0000 {
+            compatible = "qcom,geni-se-qup";
+            reg = <0x0 0x008c0000 0x0 0x2000>;
+            clocks = <&gcc GCC_QUPV3_WRAP_2_M_AHB_CLK>,
+                     <&gcc GCC_QUPV3_WRAP_2_S_AHB_CLK>;
+            clock-names = "m-ahb", "s-ahb";
+            #address-cells = <2>;
+            #size-cells = <2>;
+            ranges;
+
+            i3c@880000 {
+                compatible = "qcom,geni-i3c";
+                reg = <0x0 0x00880000 0x0 0x4000>,
+                      <0x0 0x0ecb0000 0x0 0x10000>;
+                clocks = <&gcc GCC_QUPV3_WRAP2_S0_CLK>;
+                interrupts-extended = <&intc GIC_SPI 353 IRQ_TYPE_LEVEL_HIGH>,
+                                      <&pdc 63 IRQ_TYPE_LEVEL_HIGH>;
+                interconnects = <&clk_virt MASTER_QUP_CORE_2 &clk_virt SLAVE_QUP_CORE_2>,
+                                <&gem_noc MASTER_APPSS_PROC &config_noc SLAVE_QUP_2>,
+                                <&aggre_noc MASTER_QUP_2 &mc_virt SLAVE_EBI1>;
+                interconnect-names = "qup-core", "qup-config", "qup-memory";
+                #address-cells = <3>;
+                #size-cells = <0>;
+            };
+        };
+    };
+...
diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml
index c01ad421a122..422e4fa82f44 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml
@@ -81,6 +81,11 @@ patternProperties:
     description: GENI serial engine based I2C controller.
     $ref: /schemas/i2c/qcom,i2c-geni-qcom.yaml#
 
+  "i3c@[0-9a-f]+$":
+    type: object
+    description: GENI serial engine based I3C controller.
+    $ref: /schemas/i3c/qcom,geni-i3c.yaml#
+
   "serial@[0-9a-f]+$":
     type: object
     description: GENI Serial Engine based UART Controller.
@@ -106,6 +111,7 @@ allOf:
 
       patternProperties:
         "spi@[0-9a-f]+$": false
+        "i3c@[0-9a-f]+$": false
         "serial@[0-9a-f]+$": false
     else:
       properties:

-- 
2.34.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

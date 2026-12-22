Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B021A606A682
	for <linux-i3c@archiver.kernel.org>; Tue, 22 Dec 2026 08:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JNKxTSnB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2PxTLrf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vusk5IU8liaA8WL2c1CoOaAmoOMuduBJ3po6RPxNu0U=; b=JNKxTSnBmrpB0i1FwQMtZUXAVX
	/A/aL5Mm1vZcCRWmbuQnaKRHMYggZB4pHwvPPqJ0IIw8iF/loXvDkqYCkp7Wcprf14S1s1z4w88HT
	o8fXIYdw+vHpKQUQk7LOYpH++K/qzXnftDZHNuhvxRlCgrybE/TVeS3/Qq4k4h/vpFEe8y1OOLtvl
	fBm0qmzArp40rRQQJRpOaX7t6q/4U44wssPx3SUar9/IG1tH6SxqNwxJV5QC3duiHkeLCdHoZ6rmB
	dMq91IpJdO3Z/b0VLeNivxH+HC2RqNYIGIPT49Qvq2VmCtTvVKDxE6fsZQVob9eoYrXyIH7/8itkw
	pjQiY8pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfutP-0000000A1R0-1g82;
	Tue, 22 Dec 2026 08:06:43 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfutO-0000000A1Qj-1l8q
	for linux-i3c@lists.infradead.org;
	Tue, 22 Dec 2026 08:06:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DFF3440181;
	Tue, 22 Dec 2026 08:06:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DAF01F000D9;
	Tue, 22 Dec 2026 08:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926801;
	bh=P3S6Uu56TEC3wHuCeDSdyqjWUF/25tctlkhAVu/zzwo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q2PxTLrfMiBEI4tAfl8UufY2xDEXuePrqtSaHPPvEwucopzZ3RG0YNweAmr0iiNVS
	 U79SGQrlGE1qYFNZrk2spJGXvqef42CSwUvhXkYBEMr+H2hmVFMLRK5cehRait3Cfk
	 qmznVHQKPMr3dfzYy3u0LFL7AWFCtr5LaHeHl2s/RVYjOXa5aWgyC+1otQKdc+UDpZ
	 qVelMTuptcNbtTxDkhMzyUQR0zIWiMaFVwzmgzHM1US6Qx4C5jMGyisb+xt3LvHX2e
	 QtYtCimKSp18BGd6cYZrPv77P6M09z6He5qoILzrTTXlUIWROdG9dKgKLkr9WHFk6d
	 A9HHKRtZEw4AA==
Date: Tue, 22 Dec 2026 09:06:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, mukesh.savaliya@oss.qualcomm.com, linux-i3c@lists.infradead.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 1/3] dt-bindings: i3c: Add support for Qualcomm I3C
 controller
Message-ID: <20261222-glittering-chinchilla-from-eldorado-6e5c27@quoll>
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
 <20261221-i3c-qcom-geni-sdr-mode-support-v8-1-592e26a7bb26@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261221-i3c-qcom-geni-sdr-mode-support-v8-1-592e26a7bb26@oss.qualcomm.com>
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 06:49:29PM +0530, Viken Dadhaniya wrote:
> +properties:
> +  compatible:
> +    const: qcom,geni-i3c
> +
> +  reg:
> +    items:
> +      - description: SE (Serial Engine) register address space
> +      - description: IBI controller (IBI_C) register address space
> +
> +  clocks:
> +    maxItems: 1
> +
> +  interrupts-extended:

I don't get why correct binding is being changed that way.

Best regards,
Krzysztof


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

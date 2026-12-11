Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B51B606A31A
	for <linux-i3c@archiver.kernel.org>; Fri, 11 Dec 2026 12:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0f2xgwgr;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=ljW24SFZ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cH0Qcl3I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EiphpRTdM7FGZlfhoMWieVWGf2GtZH8DSqWXXMIvgFw=; b=0f2xgwgrHyWFYr8mOoRq/QgMsT
	bz2t6Avwy7y7X0ThliJ1z1BVW2TOJ3Ekl6mi8wyDmzr1eSKAclHJ9zFSywjOqSrMHJPzqWlBJeM5f
	X8xOfvBX75Po0YBsCD1Ubnk6nhyp+SdBTM1KeVOrkjCH0tKGqebhGudXu7aJ1MTqjmRSXnbA0g3o6
	DqMYKmDouFK9zgncofkjhG6qONGBWa/PCW1QFZQVCgC6GvvKZL+iaETd33zGcuipJ2g3OBZ3LjUXp
	qyGRbqYaWvaY9azzmvuiePUCZABW83GIqzvEJlqvsn/bYkiqLMSX9f8S5jBQZIPE1phu+Wg3b9B9x
	231e+KjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc01g-00000000ipw-3LUv;
	Fri, 11 Dec 2026 12:47:04 +0000
Received: from fout-b7-smtp.messagingengine.com ([202.12.124.150])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc01e-00000000ioY-0PvX
	for linux-i3c@lists.infradead.org;
	Fri, 11 Dec 2026 12:47:03 +0000
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.stl.internal (Postfix) with ESMTP id 7D3831D002CF
	for <linux-i3c@lists.infradead.org>; Fri, 11 Dec 2026 07:46:57 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Fri, 11 Dec 2026 07:46:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796993216; x=1797079616; bh=Iqd4wA5DA2
	gxy35L+xkJ79Q8SoabhhaYApPe/KVJ+qI=; b=ljW24SFZIjqxRqRIBMA5bKIIeP
	rciEXevPAl0v5s/RPBMEpmw4E670yVxCLe+bPqsi3DSlVKNzA1YF3G/8l4lUbrXU
	MvbWqUwW6odHlmNmbodQsUg9vVf9IzQfdSBYJyUKbBAIBnbwfoBJgH7/ji5Ly5nu
	DDZfk3RqjMKP42mRF5HaTuiSAXrWyX5nQciy9n6a0xy1u9qQyfWz12g6UmJ6RmFb
	undqiihefGFMpqd1511Tzz1J76mybp03+10EQD106fs18lDJ0LWqPJZIHS0A/YkZ
	D/BQ0cJXA9j00ll2nyMl2u4ZePpsIfx3bJp8xsbgKv1Rb+HsXJX4QWwx2rWA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796993216; x=1797079616; bh=Iqd4wA5DA2gxy35L+xkJ79Q8SoabhhaYApP
	e/KVJ+qI=; b=cH0Qcl3IqqXQJuiyBkFga6CxpT4kYFBGYA1/bPTtGE4Clsbi4SW
	d+8ByHBE6D1QCNuznyAvAMhzuXludrnZGVwzVUl6v9COKrk3wh0609bRFwd7WKRz
	fbiN4F7J8QXSFTBANSxfqkiskfMgbDR56ECeM5b9zrbhZw4LrRRqg/HJGkoa1bCc
	hEYu9YYTucAZrIAAPENAcDf+oltvC6t3PMdQpPwl46dywJN7fkJLkC32mNNavLwN
	bG+7/HQfHMcBAwce2KHxLmsFmA4wh+84nZtiQqwiftOg2FlqpN+Qz9WC2JEpRq2u
	ZCAQBQkXitJTA6g1Al4EUPZbAgMxSDYyo2A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796993216; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LWkzY0BsaXN0cy5pbmZyYWRlYWQub3JnPg==;
	s=fm1:rsa-sha256:T/K+x0UpUTgv7Etf21R1X3qPa6uGdP+72aoRbJ5iYKd/CHN
	ih9KAaSxmQbTtU8EzI721H/GE5Cce+O8g87K40ybpDxImypYSbBgQadvoUPHwRiU
	dXDDGYOoikGoCZ1TgziQrKp/FDBoqDHI+8NC0WYC/xSfHTgc2lB3atYNsCp2RGLO
	V0tJ6f0mTlWEA/6b6gNjxiG1PvxKCh39Gnm1MzMf9gUhzZWypTX83oGkar4lrtfj
	dlbhKiw3PYdxDv8sPojvCPs9emfW3w/AJGcvnhOOK+6tUithfPCSAeUdEqPDHsfM
	O2Fda6H/MAEbJ30nfV0gJqfiq2nOkuRXtLsGq7g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:EwIZVsJbTJ7blk3mCQusm2rzMKu2xkF2KxK9KqbCbZM=:fpeY/NZr4FydLzJh0i2mxJ5MEPQhcBQDaZEd9k+f5oU=;
X-ME-Sender: <xms:wPAbayXxSlgVell34TchT4eDd0sFgoU-b20scfonJ36S5evufUfgiA>
    <xme:wPAba_CxGGyjRHgq3fUUR6vwnuR7p-YXItlEcmZC5DxSumR2nGN7UfPKYt1NCnLfx
    h9JjCWZcUUZfjUIfLWn-KcQ_toJgqpesf4NjwdQkLox6Yb97oY>
X-ME-Received: <xmr:wPAba72mXzQpBg7Ca-NW9kEG2GQaOuoKr4oTy-2C165B6ngX4C8kf7fWwR0a3Uc9LvprK0G8Qj7aCB2iuLEiYae8>
X-ME-Proxy-Cause: dmFkZTGwUJybShemNwQz6yXW4jIjdvbhXV/3m2unifufYh9Kh81hoWqmBDk8owanEZhOYL
    J5e9cPhcyEJUyA7tKtIGabQJ7/7gh1FfAzVu+LLAaueW46wT/HEMIls72Ajd038JA+8sVx
    6X352fNe8GqZJ/hSHMCAPm+TH6Y7yeacTErSZT3EbW/hmGzNWhdHp7iOp/X/W9NJUZ1qvo
    u/3YyeIGzaDQPS9rNf6XvVxTG/6BpvYtq2yswcOGW/kWO2vlno1qLYNdpYkZdpwvy3medz
    OtA/qmLt9NKktA/HjpNXTAJfOjbOQDIISUwkN5vC3EnCysIBwimVKJwxtlLXbYZjn2Y+G0
    U7j0WC9PJV+IXBUdJzz595fxlPk4kaZX7z1Uk5akZ7HEMBXqTkWpno7B3zfrjBVdKzMiDG
    74A6B7aXzSPP+zOFT1osBm4h9z6auaHFepHx9gt4utsjc7IjsCOls0CaHt27+Y0DSv7id7
    vwRJ22udJKl3vaaU0GVCQCigmMl1aUM/O5m0W3bKrXOok57r7lCvDIwjvNHoHvK7+9Ytt+
    asTSQmyOL/PYW5aNxK8W53gWfw8tw5wHqKezuw+5n8SkMa8K4/R74dKpJCmtG6X4EBSKAm
    ANDXgNbiIJdC3HMDD4C5WzsBftqyayHaVvKOMmNavGkU5NukDk9XRNPyjIDg
X-ME-Proxy: <xmx:wPAba3Qj_O4-7Hb9Fxf2tYULOIy6kMMK_T0IOXLO-tG_HvSXXC-Geg>
    <xmx:wPAbawbJ3IedRFZ9AwmMLTMdjp5Sxglyh1t_LgXqSfPOV9vouTKHHA>
    <xmx:wPAba9AC7tDkVzI5luQOHqaSmOF8LX0Oom5rcO2f42K1cNj5OUprRw>
    <xmx:wPAba_D3XyrNy13ftP5UxHZEV9kAKGrk4Jlsau8pTorvNsZQl7opvQ>
    <xmx:wPAba4jRRkYQWJyMRpI9X8gUzHiDVUdkD4-hAKAsCHFbAnVUWCX6q_fH>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 07:46:55 -0500 (EST)
Date: Fri, 11 Dec 2026 13:46:53 +0100
From: Greg KH <greg@kroah.com>
To: Oleksandr Shulzhenko <oleksandr.shulzhenko@linux.intel.com>
Cc: alexandre.belloni@bootlin.com, Frank.Li@nxp.com,
	linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org, dawid.glazik@linux.intel.com,
	maciej.lawniczak@intel.com, iwona.winiarska@intel.com,
	Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>
Subject: Re: [PATCH 2/2] i3c: master: Expose GETSTATUS CCC via sysfs
Message-ID: <2026121133-dioxide-endocrine-b9b8@gregkh>
References: <20261211115602.3334952-1-oleksandr.shulzhenko@linux.intel.com>
 <20261211115602.3334952-3-oleksandr.shulzhenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211115602.3334952-3-oleksandr.shulzhenko@linux.intel.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_044702_403015_6A8F0792 
X-CRM114-Status: GOOD (  23.56  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 12:56:02PM +0100, Oleksandr Shulzhenko wrote:
> From: Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>
> 
> Userspace may need to know whether a target device is still available
> on the bus. Add a read-only "status" attribute to I3C target devices,
> which sends a GETSTATUS CCC to the device and reports the returned
> Device Status. The read fails if a response to the CCC could not be
> obtained.
> 
> Signed-off-by: Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>
> ---
>  Documentation/ABI/testing/sysfs-bus-i3c | 18 ++++++++++++++++++
>  drivers/i3c/master.c                    | 16 ++++++++++++++++
>  2 files changed, 34 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-i3c b/Documentation/ABI/testing/sysfs-bus-i3c
> index 19f5cf8b1b11..90ef1fe4a6cf 100644
> --- a/Documentation/ABI/testing/sysfs-bus-i3c
> +++ b/Documentation/ABI/testing/sysfs-bus-i3c
> @@ -155,6 +155,24 @@ Description:
>  		See the I3C specification for more details about these HDR
>  		modes.
>  
> +What:		/sys/bus/i3c/devices/i3c-<bus-id>/<bus-id>-<device-pid>/status
> +KernelVersion:  7.4

Obviously this can't go into 7.4.

> +Contact:	linux-i3c@vger.kernel.org
> +Description:
> +		Read-only attribute that exposes the Device Status of device
> +		<bus-id>-<device-pid>. Each read sends a GETSTATUS (Get Device
> +		Status) Common Command Code (CCC) to the device and returns the
> +		16-bit Device Status it replied with, as a hexadecimal value.
> +		The value is not cached, and the read fails if a response to
> +		the CCC could not be obtained.
> +
> +		The Device Status reports the pending interrupt, protocol
> +		error, activity mode and vendor reserved fields. See the I3C
> +		specification for more details.
> +
> +		This is useful for checking whether a device is still present
> +		and responding on the bus.

If a device is not present or responding on the bus, why does it show up
at all in the system here?  Shouldn't it be marked "gone" and removed
from the device tree?

And does this have side-affects for when it is run?  Will it disturb
normal device operation if a driver is trying to use it for something
else?

thanks,

greg k-h

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01243606A320
	for <linux-i3c@archiver.kernel.org>; Tue,  1 Dec 2026 00:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BF/ocEMN;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qTF91Puv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GrfLEcjQWmrYkef9PUpGdpnB769URZmBQlptEBRZwWk=; b=BF/ocEMNJa4wC39l+DfbIjxvFD
	l+S5koNWzbt2VwSqq5rvV7UmC0Zw3Yp23OjKSeH+wk/5r3JVFWin7+mZ6FRFFkdF21v3ede7wShks
	wQ9R9kNwwXWztENrXxCVnu8hJI46t8+/1vUbMNRDsp8GUqXhu/EkVWrvyqWQd1gZLSs4TNm9d/mws
	k30gfzvaXglCbG2tIPYAOEHfrFZ1h465aZH8nSwKjsA6OMxi4jFaKYOxJrvdORqNreVt+d6vBVb7/
	nCGSeafPB5G5q8lI+bHi84vnmiYOmwwTjen2ZLaJmtFZePtAhAjjPKU3wlWKzSOF9uLO0AnYT30V3
	McEgfIaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBoF-000000067xl-33wE;
	Tue, 01 Dec 2026 00:33:27 +0000
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYBoD-000000067wh-0XlH
	for linux-i3c@lists.infradead.org;
	Tue, 01 Dec 2026 00:33:27 +0000
Received: by mail-yw1-x112f.google.com with SMTP id 00721157ae682-8b51389f58cso122087807b3.3
        for <linux-i3c@lists.infradead.org>; Mon, 30 Nov 2026 16:33:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796085203; cv=none;
        d=google.com; s=arc-20260327;
        b=PoxiEtO6q6WpKBhNoM3i5/0KY3X/yvCAPtN8DkRzteK8/mkQlefgboph2KjfB//x+O
         kYIUBE6IF6Qrl7OcDZY8OpztFfmC695+nFLZseOJN/5vRbScI+PGRdPb6HZBnnc7KQLJ
         4UZFUB3ZA31IMQ3f95vz+5TdTIdUegMIWN1LbAsFx9u15bRGuY8jgkE18zWlFZzHOggh
         bqFvXdVw0yp2O1BcfgArMAhdUHq5MVcL/oYKBptfPauTP2BEBZYOFTnV2hBtdSHdjfNy
         Vr4A7lUq+aIcexdPjPh0XlPNPrOXQVv1YMBxGlsscAJ25/2jOuuPABXfVHTwl/64y4gy
         +X/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QVm6jvJCexM2ne+nFGEJClYhIzhtCLykcGAakqCRGGY=;
        fh=RRFXATCLORntl7TG1MCm04oJD6bfPGDHm1nf0HeY1S8=;
        b=KHLVjqJReKWbaZJBE+qE8zkWAJs6ECiSVU1pRVnby+cFs2LYDUiMfWZToeYoLVLFN0
         3KHOtYU0EX+JWry2YOtF7ky/7CgHS4GT7Bgxq72txPafgitdpnSZwC1jxxWKVlvUPC1f
         YURZ4Pblks0qWvSbwreqESnp4lAb2g8UJ3XufIRrEUPzRCcalpn/q+9FS4CQ6MxtH2vP
         13nAnTnDLL5hxVz6Lx7uzLXEcsySwc1Ibp654h0M+LcNRp98u+Y6H8gJ1d5P4wGIyMaO
         UfabzrF/GE+i1/qPtty8EhjN6wWwCFyPG+/VNnl2VbEW2Meo1dILlb2BGC2V7qjPOqVA
         ULug==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796085203; x=1796690003; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QVm6jvJCexM2ne+nFGEJClYhIzhtCLykcGAakqCRGGY=;
        b=qTF91PuvU2ytmq1B0M/11THnC5P49IV5a4y3oqCrK/aZjz1voyPLppyKuOw9z40ho7
         aM+X+6Y08FCteiMB8XcG2/7KhPxUFmME7BLLhMYlCV8XlAKz73i+2lq2Hi9YIjVj7TWl
         9AuO1PAV2ChnGtN+LJuZwQ7LRxCq8StOWn56pNjQHqd+z1G6cY5/Fcm86vHny5zmGIPx
         sLnVxtXyXI8Uy0tncKQEtfp/ErwelMqoaWnEcaWiEYxiY9BxZ+j6HxVbga5MsTEEvKrj
         nV7MFuW5zPPlFvZ1wkv5TNkwEFx70kUb2g9oK3UGd90zABRveAn5KZ4LxB60TiDZsp4V
         GWPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796085203; x=1796690003;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QVm6jvJCexM2ne+nFGEJClYhIzhtCLykcGAakqCRGGY=;
        b=zdiS6Jgyy/cpWLyQeNAf3aI/6WfUAifL+H7NG3EBOAxwZSQ0qebPXz1PET7lILbrHj
         /ze3hNX6gjYTf7/nRCrI0rk3ZOosKATM+ZBsldCqjU9ODl07bYAlZrSgPfkVOm9Sj+2s
         O1KOn8hHnITFvcLwy6Ho1vPr/QmObyunoWAe4pb4K6LJbcgMW7+XXTnmVwOqbTm4akW+
         tftaAR7vAgWrYebRnSN3q61s+2ir2srdk0lkUJBLj8eV0eHd7WkCcRypC3Pg/N8ZepNq
         XKlroBW9B/5eGmVzE2sfNeK6MMTLjT1GdPd2FMNXC9sKo5Gdog9QhY78gNI7rNx/zWYl
         eCqQ==
X-Forwarded-Encrypted: i=1; AL+hErFhGxH26MyjgtXKnfC2BZWfEVD2Pa9HEFTPOrh62dNInys+U/eO5KYn1R3FKR2YHl998Y645SBjHWc=@lists.infradead.org
X-Gm-Message-State: APuU4Z+5e/U4BkAWNBMFneyKQETM1shSL3qmRBqFKFp2OkVKWpaIoB3F
	0J0OTqVANW/MFr3XIyTMzcuxK6b63ae2eL98BV2nXwzujnFnNQyiMqMc8erCWEGL/CEOrH0uQ/S
	fHLwXs3VR3VOYhnOHcg8DJuYIZ39sK6/7p+u9RgopSPck8BIX0r74FxZ+Oyw=
X-Gm-Gg: AZFdTZfdrDz+hzkQ9OLpU+FJjIliqfbvVtEJNW2WCfYQ5n6hjkuVm/kThQpgeL6g3tD
	ZJQ85HtyG3l/Iv4yDyJqleSwmZtCjXnS7U+CPsjloqEz3Us/kGI55deejfpAFwoonxq4q22vKPX
	KHrSbYU2qobrbLwsuAXB7ilHCHVEjNiv011AZtjxCM+iRX23DRQq8tpd/grB3AgHYlOosUINBmu
	y/IC2PfUg8YmKzy1dAynQBVfManPbMXr2fLXGopHdIXyFUe8mp4nJaiPlOB37ooR7R1+96aqgtl
	0B/YJMopB4hZFbdPoOS4QYbJvMW1QgdkEc1VV/69CPOyKeg7rXb8Y0Fs77xeDQDXgzrY6W8q6w+
	I1qYcKA4dhFzN1o3dm1pRLohCXwKShGhdOIutzKyJcRj6bnJ58o7z0F6MrqV7AmlRU04=
X-Received: by 2002:a05:690c:39d:b0:8b4:cab7:9b72 with SMTP id
 00721157ae682-8b5204bdb86mr136251917b3.61.1796085202044; Mon, 30 Nov 2026
 16:33:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <298e818d-90b5-4231-bbc6-ef840c0691ca@linux.intel.com>
In-Reply-To: <298e818d-90b5-4231-bbc6-ef840c0691ca@linux.intel.com>
From: Sam Agazaryan <samagazaryan@google.com>
Date: Mon, 30 Nov 2026 16:33:11 -0800
X-Gm-Features: Aa3M54oD1aiJ6LFkS_K4PQzUOIM1krz0paluweRmeULjMJS79Xw2Hud4Aws0PV8
Message-ID: <CAHreonGLdSzw=_Fk0DNkh__XMjH45Hd7suAhF+yeCH1R97weSA@mail.gmail.com>
Subject: Re: [PATCH v5 0/5] i3c: add i3cdev module to expose i3c dev in /dev
To: "Pathak, Asutosh" <asutosh.pathak@linux.intel.com>
Cc: alexandre.belloni@bootlin.com, Frank.Li@nxp.com, 
	meaganlloyd@linux.microsoft.com, linux-i3c@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_163325_211599_023A2D22 
X-CRM114-Status: GOOD (  18.15  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Asutosh, sorry for the late reply - I was out on business travel.

On Fri, Nov 13, 2026 at 10:11:36AM -0800, Pathak, Asutosh wrote:
> [...] The master part registers normally, so its targets would show
> up as i3cdev nodes and we'd rather use I3C_IOC_XFER than carry our
> own ioctls. So +1 on the direction.

Thanks for the feedback. v6 changes some of this, so here is where it
stands.

> 1. IBIs to userspace. Our main use case is reacting to target
>    interrupts, but i3cdev is transfer-only today. We'd need a way to
>    get IBIs (and ideally hot-join) delivered to the fd - poll()/read()
>    of an event, or similar. This is the big one for us.

v6 stays transfer-only, on purpose. IBIs are per-target, so i3cdev
could deliver them, but that would need more infrastructure (how
events reach userspace, which opener gets them, overflow handling), a
design discussion around actual use cases, and the maintainers being
comfortable handing IBIs to userspace. In that case, I think i3cdev
could be extended to support them.

Based on the discussion in this thread, bus-wide events such as
hot-join would stay in the kernel either way. OCP recovery, the first
i3cdev user, is polled and doesn't use IBIs.

> 2. Larger transfers. len/actual_len are u16 and I3C_IOC_XFER caps the
>    count. Our bulk flows go past 64K, so we'd want either a larger
>    width or a documented way to split without dropping the bus lock
>    mid-sequence.

The u16 length matches struct i3c_xfer in the core, and a target's MWL
and MRL are 16-bit values as well. v6 caps one I3C_IOC_XFER call at 64
transfers and 64 KiB of data, to bound what a single call can
allocate. Both limits are reported through I3C_IOC_GET_CAPS, so they
can be raised later without an ABI change if there's a real need.

> 3. Explicit opt-in over auto-attach. For bring-up/validation we don't
>    want a node appearing just because a driver got unbound - Meagan's
>    driver_override approach fits us better, and it also answers
>    Andy's HW-damage concern.

v6 does this. i3cdev becomes a regular I3C driver that binds only to
targets in its ID table, starting with the OCP recovery DCR (0xBD).
Nothing appears when another driver is unbound, and targets behind
your controller would only get nodes if they match the table. Adding
IDs at runtime with new_id was deferred; Alexandre said it can be
added later if needed.

> 4. CCCs from userspace. The union { rnw; cmd; } looks like it's meant
>    for this - just confirming direct/broadcast CCCs are in scope,
>    since our tooling needs them.

The rnw/cmd union in struct i3c_ioc_xfer (direction/cmd in v6) isn't
for CCCs: direction is used in SDR mode, and cmd is the HDR command
code. v6 doesn't expose CCCs, since the core owns bus management such
as DAA and SETMWL. I think the answer to Alexandre's question about
which CCCs you need would decide whether direct CCCs to a bound target
could be added later.

Thanks,
Sam

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

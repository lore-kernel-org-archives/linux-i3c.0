Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 233EC606A31A
	for <linux-i3c@archiver.kernel.org>; Sat, 12 Dec 2026 07:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=beHVWBR3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Osv2+5hS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F4lZuwKht7G4XhHAVGmWrFYBHNmSA6Gn2HjldWTHuE8=; b=beHVWBR3c6MYsOjOp7YwGU4jxS
	570QwVAyMsjs0vfdQ2Sf/iCxEcYW4aPPRIV+5qscb+SYmnHAew8sc/w4zoTrOBQXGFILhn5w8BnC/
	z/entjIusOSVBFvwZSZWCHjQdpH4y1rROWhfIyYsxQkZFQeZzVPaupPZL22b3cNUynRuPOc3pTB4p
	n7kCYkAX5TYmvkh67+D91/TUAfahNPB9EncJlqw6Bl+Q2LknqYtcO5QSisEuyZMFSwbjoBklBzA2F
	uIP//RioMWM3ZbWdDPFkDfMVthPbsYMtMM8i6BmdED6kUfaXp+RLOVo9/OBR4fqw2KVS3KfNOam99
	5lkj9rBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcHV0-00000002dP3-3Sk4;
	Sat, 12 Dec 2026 07:26:30 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcHUy-00000002dOS-2R9y
	for linux-i3c@lists.infradead.org;
	Sat, 12 Dec 2026 07:26:29 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-49412eb1474so924296f8f.3
        for <linux-i3c@lists.infradead.org>; Fri, 11 Dec 2026 23:26:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797060386; cv=none;
        d=google.com; s=arc-20260327;
        b=mOIRfm/aWUQ77+823GcpMJ5GMGpPlReqyS81D7IoP1T+PCnfq1Bo7GbPykpG1IMlX5
         xNypwQ/SENWOP3wGDfYlyBN/MJvmcgdScjMza/cdCXqY6WZ/IiM3F8rgd8N3U29z5fFG
         0YLS4grtRDLzpgpIa/z6EYhs68OWTXWTufOkKJOWJgZTHBXNkVzO3C4+3oVG2d102AHz
         t+2LV4MgPqN2eNnShRks+chMcxE86H3kCPdmHq4iV+2Z2/11m1R45yToLNs/K5KS6FAG
         KIGSCuWCRD4QHcu0QS09LQcQrs6qNsMrhqfrgVhntbqefTH9Bx73v5V+7q+YvoQCDs4R
         eNWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AwRn0QiT4ZTBfc1lB7lmjh51+wELpmw1v7T0YrFjSKk=;
        fh=to6zk6VzVZ7nNUlL4JHX9SVSXnGvTE+A2ZI6MlsZmvc=;
        b=C0nW/ELQGaGpb0pJoLi2jKJEYZtn6CxtruMqJx4HWLiY/AECDDt8F2hxb/+MrQ25Et
         hAJlXYcfml2F7iMqbACt5aNrzxqzgG2b8b5aA2x9Jh/3OkV3gPYX/X1ibxfDLx07ItWB
         9OrD4JOCJX+pWx7q0ENyJip8IA+nlHMLQ5lYRtJ7Q1RfM+BucsvV4OmiWa/G0u7toYqu
         hHzK6fOMussg/fFEB5mtY3mfPDdr0BvMor7nWZnUW61IZ+V3VKcjSI0MzLObm7bk6/5O
         Y5BWy3cs8mdOYywIGd/02uxefjOF2nimDjOR4rpFluOd6Kp22JZtDlFNgsy942cnaEL1
         43Aw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797060386; x=1797665186; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AwRn0QiT4ZTBfc1lB7lmjh51+wELpmw1v7T0YrFjSKk=;
        b=Osv2+5hSNiMWFk8NopjKYt0cKXilpKTWHmNaLZ0j3Do2p+rya13j935SCHsVtgjy4i
         vknwevyLqxmPTgps8p4WO5yRviOF9/EK20T6ZeHCpwD9GjTQjLK74z3XgedL4AQZXKkg
         2hpsJYvC8shnNtkLaeTsKHzwF0bMxZPIv8lufC6cD3Iho0kx40VroCg9/tn4vfJe8B0N
         kdiET4F0G90WkkwQCtifk4exSc3GZjFYPeZmarLkqJW5xhXe9Hrzd76z6tliLZZpbtSK
         B/L0g+U/HBPI3M5ju2keCkHKcYJwja7WSasqrlmrvJwO3B8/yJFhZZ0PFvJhDzmLEfEp
         u2DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797060386; x=1797665186;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AwRn0QiT4ZTBfc1lB7lmjh51+wELpmw1v7T0YrFjSKk=;
        b=H9bWKGW0yywkaCHpuxM1RXF67pqm2d77f990pe+IyJcRpIGxhKKT7bIAwoVRUv+DIe
         gngL8I4N+Kuudg9qQdyWF/5vkPkQs+dOBO0+P3I0zKGtA+Lna6Ee8FCx2HWC6lm4eKcW
         61gEhj8lvuHWGy2GmrkYA63/3+YLm7VfJT+DDK5p9Fnq74JMSIN8K1J9YqXZ0LKD+Nf9
         9jrY3OZsyQSdE6HyraLmoXNhPpLP/ZIJ/cn7J/iP+QQ+OtVhHBNq4wd4jF6lJuaH6KZi
         Dxk9xEG1hQ/ZuRxP0O+SPN9aY5vdLQqmoabaP6Ar//75mRD5nhOBEMlW83e8uUXtHhnC
         suvw==
X-Forwarded-Encrypted: i=1; AL+hErF8+T41+PmDJrNQXl1O7utqHJ8ViCT/xL8JFvC3xDsMjB7Mea8Ol5YnVFX2YTMWoRzh1lsKjQMrhvo=@lists.infradead.org
X-Gm-Message-State: AB4q+uFQwtCzFWAqsXI+NW7k0t0swkYgCGlEIpRptzL23M/E8LlUnddY
	qftxDk9t1yAwb8YDTLQ/yNE2eHbyLXVuUlTfc/g6D3ZgqPI0w5c8eRBCgL1FQ+IxQzairYKBBfI
	l52mjwNyX2uu1r6hdxNiXWxWkzTvfKJk=
X-Gm-Gg: AZFdTZcUroSTGos3xifayACWYEj7Vc8JnWLfU2ZLasuwQAkak1+RDa/3hWZ+sh3RHM9
	ArHZXmmYJ6lVFGC4i2CAdePdo+kU48V+BHPhWnzJ3gKopp9bwSjJs01kabYUofam9PnuNT0OGWC
	+pLEbktuRUEYz1Twd64FrAj8fp1ZFH5nxD//Icyuw9FOXgH50ZgulJ3WPSy8iEG7/zYLYqOH4Og
	l24/hoa2SZgsEHbqW0ssgK4RlYygPnTL9UhMdMfI3XVzw+uQueB83yZ2IwxXHkLiF555+Cza/27
	yzpB+vsxSK3cUC7tJ4ceY2nQ3fxWkc61KD6V9tS5os7yEs16WcIxtmJ2B/AECKBg+olkZjXe0oB
	zQXpcTvnw86Vg4clayoTi62cvDUP/O7PfaUedNBfSdkDSS/A34iOHaLd2zwlE
X-Received: by 2002:a05:6000:200a:b0:4a6:bc53:246b with SMTP id
 ffacd0b85a97d-4e4e51b213bmr1756182f8f.30.1797060385900; Fri, 11 Dec 2026
 23:26:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-mipi-i3c-hci-pio-resp-v1-0-cd7b8e818b04@gmail.com>
 <20261210-mipi-i3c-hci-pio-resp-v1-2-cd7b8e818b04@gmail.com> <axxSMKLApQHGPYdC@lizhi-Precision-Tower-5810>
In-Reply-To: <axxSMKLApQHGPYdC@lizhi-Precision-Tower-5810>
From: Maoyi Xie <maoyixie.tju@gmail.com>
Date: Sat, 12 Dec 2026 15:26:13 +0800
X-Gm-Features: Aa3M54rTpzehcba-C-KGLYipcEVV5gqolrEASm8wEwQxRHZtJa3aI-1NyKxrLTU
Message-ID: <CAHPEe=FYxQmhT3JuF9T=CMeTOS3GfFpFzso8vQ0dp+JKgYT1Ow@mail.gmail.com>
Subject: Re: [PATCH 2/2] i3c: mipi-i3c-hci: check the response data length in
 PIO mode
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, linux-i3c@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_232628_652629_FC8A54C2 
X-CRM114-Status: UNSURE (   8.81  )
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 02:42:40PM -0500, Frank Li wrote:
> Is it conflict the logic bebelow
>
> } else if (received > expected) {
>         /* we consumed data meant for next xfer */
>         to_keep = DIV_ROUND_UP(expected, 4);
>         hci_pio_push_to_next_rx(hci, xfer, to_keep);
> }

I don't think it does. That branch is taken when the response length
is below xfer->data_len - xfer->data_left. The new check only rejects
a response length above xfer->data_len, so a short read still gets
there.

Thanks,
Maoyi

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

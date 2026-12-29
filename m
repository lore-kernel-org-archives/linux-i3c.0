Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD66606A695
	for <linux-i3c@archiver.kernel.org>; Tue, 29 Dec 2026 21:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SO9HMCPF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZcezTb5p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=wRM4cq/RrFE53AYKbmciXlJVh0gKLuV05rZLsAPY9cA=; b=SO9HMCPFnBdaY3yTJXcJWBhlne
	+9vk7ZB27JhFOyYQ9f3ARVBaIRc/VNWjxsNU5+2eVAM1qiuCDQS32ADntrDcJ01poD98wmFF3yF7e
	wxpPciI2JPaQt6YE4xGjcTq3oC0tUUbJIACE3IhHIHk99zem5EG6Xr6mu5VL1xB3r8UY9l4eSL5mk
	vdfepd1lPZBdhtGtgvax4FCyQCB2l44BSjMtrMpHJtOUHebAUYE75VFF2cuH/Bnu5C+iMFyrvB672
	TC3nK5gPJnpGUG1d4rpE3JAag587x+BVEloai6+pEO/rs+aq6xqFPK83w1qFUddqPmzFtBqO+lA6v
	GMlJv4LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiek5-00000004dz1-1XoT;
	Tue, 29 Dec 2026 21:28:25 +0000
Received: from mail-dl1-x1245.google.com ([2607:f8b0:4864:20::1245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiek3-00000004dyL-1I9W
	for linux-i3c@lists.infradead.org;
	Tue, 29 Dec 2026 21:28:24 +0000
Received: by mail-dl1-x1245.google.com with SMTP id a92af1059eb24-1c68ac7feddso19729396c88.0
        for <linux-i3c@lists.infradead.org>; Tue, 29 Dec 2026 13:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798579702; x=1799184502; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yMH6VQwwK0j4zXkDiFvMBpPP9J7QXNQQ4cnOZVtPd2o=;
        b=ZcezTb5pZ7rx3LXjDsb+9/2D54cpEvoUdKNwFssJEv6MDlxlXdUKzI8d+MsaIjvzoi
         GbOFpvIz0HsmvaQ9hyeIVRNIeuF1ygGhl8ScmzMYq/1zJeB79Bqm24hdpc/wkRU6afYp
         Hi7CXcwsDJEhIs/IDypBXxt4eYn96lfdXNexeN0XM6qsuJI9xfm7LUUwI0+2K8ohCXiZ
         jE+kNyn2JBp6J9Z/Nz52Xe257Ou1DhUb0Z0LAaw8ahGKsQClNDOy+HLUDOPH7tclwVXc
         BMeg8Z3zcgotUVqy0wl79G8/l8aOpGqNnj0zU2no7p8kYFcf6Ce509uvtxmCEGmH8Wew
         /GLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798579702; x=1799184502;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMH6VQwwK0j4zXkDiFvMBpPP9J7QXNQQ4cnOZVtPd2o=;
        b=iQ0cSk2U+IcTQZSNd+8o1r5OfYBbP1yErK1rVS9qqqhpWqVo6FiPP8ytotRC01qGcJ
         KD1xbjjmhd+butGGWyxUqDl/uksvW8I93PABWAPbIdFVpV8BsupftRmWdXvSMJl6RSHz
         2xt4Ki3YDsCSBJP6DQSq+aVQ3nQKxR37XlJ54USV9HdvhtIKklUE0iixcJZClqj4PQrj
         ucN1UZgM6wee6ziJkxfn3n6A1QAABgTQlsitD0okH/nxfwFCJ9js/eGL7saCCPT+E8vN
         EyDBAIuOjSo0XHrqdaCIxYcfX9XVap+b0E61L7sq44cnz9z+vi4C7TCsY7bCLsJomM0e
         YjXA==
X-Forwarded-Encrypted: i=1; AL+hErE/LoIdTtI8nCcJCLK/+YAgDssS4NE4xYNuI2dxhcrr3kmS5vixKfCnmDXgozJfOroOQ6vVI5+A4/M=@lists.infradead.org
X-Gm-Message-State: AB4q+uESqO7khJxCFML31XH9aMrCIppGX58tSAjDUr1FKC0NjgdEEQKq
	rLrCnoxjWC/eePU+90EgIYeXf5WX46AKsnly/IA95AwFnyYSCY0JED/jQGF2N0Am8vWLndYgg4m
	wni6tMCePhOahxmVF3RglyRd1bNsGoQ==
X-Received: from dlgp25-n2.prod.google.com ([2002:a05:7022:b159:20b0:1ba:a4:a0bb])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b15b:10b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c9b893e25emr23700937c88.30.1798579701222;
 Tue, 29 Dec 2026 13:28:21 -0800 (PST)
Date: Tue, 29 Dec 2026 21:28:19 +0000
In-Reply-To: <AS4PR04MB93628A4762726CC1C8E7E664FB26A@AS4PR04MB9362.eurprd04.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261221204400.3701054-1-samagazaryan@google.com>
 <20261221204400.3701054-3-samagazaryan@google.com> <AS4PR04MB93628A4762726CC1C8E7E664FB26A@AS4PR04MB9362.eurprd04.prod.outlook.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229212819.1448882-1-samagazaryan@google.com>
Subject: Re: [PATCH 2/2] i3c: master: Guard against NULL cur_master in sysfs
From: Sam Agazaryan <samagazaryan@google.com>
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-i3c@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_132823_349880_36BA5870 
X-CRM114-Status: GOOD (  11.37  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 05:34:22AM +0000, Lakshay Piplani wrote:
> Hi Sam,
>
> The NULL cur_master checks in current_master_show() and
> hotjoin_show() are already addressed in patch 1 of my v24
> series posted on December 18, which received Frank's
> Reviewed-by:
>
> https://lore.kernel.org/linux-i3c/20261218065004.3915317-2-lakshay.piplani@nxp.com/
>
> Could we build on this patch for the additional hotjoin_store()
> locking and bus initialization changes?

Hi Lakshay,

Sorry I missed patch 1 of your v24 series. Yes, happy to drop the
current_master_show() and hotjoin_show() hunks and build the
hotjoin_store() locking and i3c_master_bus_init() check on top of your
patch once it lands, or keep patch 1 for drivers/i3c/hub.c independent
and send the remaining master.c hardening as a follow-up.

Have you had a chance to look at or test patch 1 on your NXP hub
hardware? That one fixes the underlying hub.c cur_master initialization
and parent-bus DAA use-after-free on controller->this.

Thanks,
Sam

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

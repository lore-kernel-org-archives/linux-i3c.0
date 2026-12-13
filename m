Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944D5606A327
	for <linux-i3c@archiver.kernel.org>; Sun, 13 Dec 2026 14:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OblZRz04;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=NcNXZOQh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oG3dknOyFxwLkvWsVP5Q28vK/0m0mTfuqTiIAm3RbBU=; b=OblZRz04swg4ppt4o5ftaJJPia
	FGXIyQiMGne6tbDQsFVG0ELF3td7Sam5rZ6Tbao3Tajqi4jgOTbnPe7xa5pucx8IZyLVQ9KFlvCUv
	aabGZk1Mnb5nFd2LKp9+SYt5xkaZ4IphzwBXLmYrWuzARZhWtQuVkCIsgqvX0Bc65jLSA7eHb3I9r
	GoMut7SmpVkY0bshe/IlnyMsCLroX+YQOty6Ven5dMBoRTYxb7BcU0JwtT/Y+lOdGgEUP44aOHMoy
	xAqSV78/aMG7jozaZTZq4agCCrDYBDFovlya3b5eYoMBvkbwh8SybZ96/KWGIT22h2kkqKEi5e0Zn
	5wHegwVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckrp-000000059Zj-2iea;
	Sun, 13 Dec 2026 14:48:02 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckrg-000000059XV-3BBA
	for linux-i3c@lists.infradead.org;
	Sun, 13 Dec 2026 14:48:00 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 17DC64E4199F
	for <linux-i3c@lists.infradead.org>; Sun, 13 Dec 2026 14:47:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E12B560887;
	Sun, 13 Dec 2026 14:47:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 62E1111ED0448;
	Sun, 13 Dec 2026 15:47:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797173270; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=cCbwqZ/G+VIqaEtlMnGTp7BgxvigR7EwDrl1eLdQQjw=;
	b=NcNXZOQhpMfZrg2NL29SAZFd/xpln6Bv5Sz57PW0Hc/CfXMU6WZwPBsm7+7Q48QZQUrMaK
	ZYlUQ2yybpAWqhvuCmw8qQ8YSqjj6YuUUp22/LJg7JuRqVpyoiAQon32Xz2dFGEneNv3IE
	PQ15JroBQXPkiKEBJNQSzNnJiCEMYZttqtrWq+bOJSWOL++0hQo1U6FQALenJJRkG7BgoO
	L0KiZ8WhAnwLU2g/fcIBJW/jK3RqVG2H1FhpAUeDIe6+lLfAIHSw/V9VW7GLf/XwNN/rXQ
	hC80zcS+p2jGkQwRJoNPMOOdj6VrQTx2Uk1EqOtNRQcH+6aio8mB6IhhGLn6pQ==
Date: Sun, 13 Dec 2026 15:47:46 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>,
	Louis Sautier <louis.sautier@ovhcloud.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org
Subject: Re: [PATCH v2] i3c: dw: limit the DAT depth to DW_I3C_MAX_DEVS
Message-ID: <179717319990.226480.9201357443531105603.b4-ty@b4>
References: <20261206-dw-i3c-dat-depth-v2-1-47493a3bcc7d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261206-dw-i3c-dat-depth-v2-1-47493a3bcc7d@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_064753_440381_BD42236D 
X-CRM114-Status: UNSURE (   6.13  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 06 Dec 2026 00:10:13 +0800, Maoyi Xie wrote:
> dw_i3c_common_probe() takes maxdevs from the upper 16 bits of
> DEVICE_ADDR_TABLE_POINTER, so it can be up to 65535. devs[] has
> DW_I3C_MAX_DEVS (32) entries. The DAA writes devs[pos].addr for each
> free position below maxdevs. dw_i3c_master_restore_addrs() and
> dw_i3c_master_get_addr_pos() read devs[pos] up to maxdevs. With a depth
> above 32, these accesses go past devs[].
> 
> [...]

Applied, thanks!

[1/1] i3c: dw: limit the DAT depth to DW_I3C_MAX_DEVS
      https://git.kernel.org/i3c/c/9b818cb962f4

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

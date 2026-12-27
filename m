Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4FE606A31A
	for <linux-i3c@archiver.kernel.org>; Sun, 27 Dec 2026 07:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v3jtc8rx;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=icbYB4U2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/s+f5ejpmjDnZ2Fe0XKIGMR1zWPcYR7McCny5zwIkXw=; b=v3jtc8rxU038zQ/O3nOyRzNVZS
	COHnIZtrwrSuthI8RzYOWnt0z6/OwwchdkJ4g/gf0E6+9QUOVzs49fUwVd80mzfWrY7iVlVCjDOOD
	xyNUUx/ufaa5l0NyO4MmxHcwov4A9brPd4/k3frdN4miZhdSJ9SiKW/ywFzItNp0XDxpBhqL5uMmE
	E1mUQrMnhBiH1OKqUOeVvmmrC1kdR2ABVcpHZ3OlAgT7f1K591K6L2Zofv0nLVByBgnqwGrnGo8Kt
	zkCJKL33PH9AzMNhdgChwZZrIQBjn+n0mWwOTUbafadOzG9qhIhkT/kEbHUZlBF5p0qi+dBzIZBDW
	SUM9PaOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhimC-00000000X0X-2hOk;
	Sun, 27 Dec 2026 07:34:44 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhim9-00000000X09-11OB
	for linux-i3c@lists.infradead.org;
	Sun, 27 Dec 2026 07:34:42 +0000
Received: from CPC-chunc-XHYUH.localdomain (unknown [20.24.150.112])
	by linux.microsoft.com (Postfix) with ESMTPSA id 679A520B7169;
	Sat, 26 Dec 2026 23:34:32 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 679A520B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798356876;
	bh=AbGD2+ZybYOyQ9pWgRnoMWId0G5d4g/cyhXOkH9UClI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=icbYB4U2LPtCsQzyoZFMbzNfPBw+MTAo0BmFfmVdwtGtK8cemxYJpk6V1mpkooMv+
	 BQl57YjeqZt9ZwOgP7t6sxdlrvwS1HfKv2DZTC+KM+Te4grJIufkdn+ASe6kffR5lq
	 F4b/90C0OHgaDOdPqFRa8AZgktGi82EtOCsU9DzI=
From: Jimmy Chen <chunchichen@linux.microsoft.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Shubham Patil <shubhamsanjay.patil@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>,
	Thara Gopinath <tgopinath@linux.microsoft.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] i3c: dw: Do not complete a transfer on an IBI-only interrupt
Date: Sun, 27 Dec 2026 15:34:32 +0800
Message-Id: <20261227073432.963147-1-chunchichen@linux.microsoft.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <202612261630003f449448@mail.local>
References: <202612261630003f449448@mail.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_233441_340791_9A250778 
X-CRM114-Status: UNSURE (   5.71  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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

Hi Alexandre,

On 26/12/2026 17:30:00+0100, Alexandre Belloni wrote:
> This doesn't apply cleanly on my tree, please rebase.

Thanks for taking a look. While rebasing, I noticed that commit
fa9dd321636f ("i3c: dw: Prevent premature transfer completion on IBI")
from Rui Wang, already in i3c/next, fixes the same issue in the same
way. So there is nothing left for this patch to add on top of your tree.

Since the bug ends in an interrupt storm and a soft lockup, it would be
great if fa9dd321636f could also go to stable.

Thanks,
Jimmy

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

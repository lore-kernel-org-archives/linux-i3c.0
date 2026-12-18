Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5168606A31D
	for <linux-i3c@archiver.kernel.org>; Fri, 18 Dec 2026 05:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FP93arPN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=otEN1tf+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SzQTz0pI9ivAPid50WawDwjLbq/ZopdSiqrcsOTpl3c=; b=FP93arPNJlhibMkOwIfmNdVpgb
	f811xIKwGCeMs3scRhuicD8v87pPeP1XQlEn3UaPKGzNzrbwqXDeaQGqGYtSqrYf+XZwsbKv32o9X
	/nVJV+YkQoKTjr2ca7FnXRZYTOURCXYttmfKq1MyRD+JtIbEB3wy9JaD5GGZQrF8cp1e7S0bu02wY
	dlgNyfQWQaLqySDiaYziNCvCp4nnVLamxOF2aO6EIvbzYeTrynly2KC3G0R6DzYAQVtkJgLBPFjDQ
	mx4iOKMmjtCABd+p3a+FRDG+CNi9WwpX5Cn1BPty/UFcWQFtgqM3pcZEmp+SQRtMuCUQAmKesW/aR
	3nyWCyCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQor-00000001Ffi-1aIB;
	Fri, 18 Dec 2026 05:47:53 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQon-00000001FfD-1bXs
	for linux-i3c@lists.infradead.org;
	Fri, 18 Dec 2026 05:47:50 +0000
Received: from CPC-chunc-XHYUH.localdomain (unknown [23.102.82.14])
	by linux.microsoft.com (Postfix) with ESMTPSA id 6AEC720B716D;
	Thu, 17 Dec 2026 21:47:46 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 6AEC720B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797572867;
	bh=3oB3MvFOfsvf7DobR7UwedSnAVx/Ow1U+fmtJblZ0/w=;
	h=From:To:Cc:Subject:Date:From;
	b=otEN1tf+MfMoqC3/ptP16913v3Zb5SxpevUl9YROZZredeWHQjzjk7td1kdMhOd4q
	 DWCX2qQcHiDvKOMiMzgE2bEVrRoJKC49tagxqTJg+7KIg12KLPOTzclTnLBYYAiBYW
	 LBQ7ApvDackyZ2oz4x781YZeaksl8tUYlkT55rOQ=
From: Jimmy Chen <chunchichen@linux.microsoft.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Shubham Patil <shubhamsanjay.patil@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>,
	Thara Gopinath <tgopinath@linux.microsoft.com>,
	stable@vger.kernel.org
Subject: [PATCH] i3c: dw: Do not complete a transfer on an IBI-only interrupt
Date: Fri, 18 Dec 2026 13:47:44 +0800
Message-Id: <20261218054744.358196-1-chunchichen@linux.microsoft.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_214749_455995_A3D86DFF 
X-CRM114-Status: GOOD (  12.48  )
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

dw_i3c_master_irq_handler() calls dw_i3c_master_end_xfer_locked() for
every interrupt that is enabled in INTR_STATUS_EN. Before IBI support
was added only RESP_READY and TRANSFER_ERR were enabled, so every call
was backed by a response. Since then INTR_IBI_THLD_STAT is enabled as
well, and an IBI that arrives while a transfer is in flight also reaches
dw_i3c_master_end_xfer_locked(), with no response queued yet.

dw_i3c_master_end_xfer_locked() does not check that a response is
present. It completes the current transfer with success and starts the
next queued one. The response of the first transfer then arrives while
the second one is current (every transfer uses a single command, so both
use TID 0) and is consumed as the second transfer's response. The second
transfer completes with no data, and its real response and RX data are
left in the FIFOs with no current transfer, which keeps RESP_READY
asserted.

This was observed on a downstream 6.6 based kernel as a write
immediately followed by an IBI and a 65 byte read: the read returned
zero bytes, and the controller then raised RESP_READY at a rate of
roughly 230k interrupts per second until the CPU reported a soft lockup.

Only call dw_i3c_master_end_xfer_locked() for the interrupts that report
a transfer result, RESP_READY and TRANSFER_ERR. IBI handling is
unchanged.

Fixes: e389b1d72a62 ("i3c: dw: Add support for in-band interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Jimmy Chen <chunchichen@linux.microsoft.com>
---
 drivers/i3c/master/dw-i3c-master.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
index 34aa8f8e1..566090ac6 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -1527,7 +1527,9 @@ static irqreturn_t dw_i3c_master_irq_handler(int irq, void *dev_id)
 	}
 
 	spin_lock(&master->xferqueue.lock);
-	dw_i3c_master_end_xfer_locked(master, status);
+	/* An IBI interrupt alone is not a command completion. */
+	if (status & INTR_MASTER_MASK)
+		dw_i3c_master_end_xfer_locked(master, status);
 	if (status & INTR_TRANSFER_ERR_STAT)
 		writel(INTR_TRANSFER_ERR_STAT, master->regs + INTR_STATUS);
 	spin_unlock(&master->xferqueue.lock);
-- 
2.34.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

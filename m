Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863ED606A31A
	for <linux-i3c@archiver.kernel.org>; Thu, 10 Dec 2026 11:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YUGz2jft;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7tBGaXS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZVlucWCnpJk1vJ20XLMJs5BPPsKuCKX4n2b/A1hu34w=; b=YUGz2jftE7W8yCScOChIDQ3B2+
	KUWEvn7XpWITl3Ut6F9KuMta3K1pJUOXjUK21Ftgpew2sG7wRgDmE1og+wnCkvNtxCQH3IHWzHe4M
	EXoeiPWE1EDw8J2ldiVW/9/0ec3b8T7iPFR8LYqOtIC5o5oyAdOEWef+ZtK4z2xmp7GJFI/yaR9fr
	BxS3xOr0oEPvll5a/FsUWt7lbmlW8h2whpOXSOdnyXzp7bEpnd2dTwrckgNieLSslI39e7GHdKmj2
	vY/13InqtwOset+j5MPdoEcbEMRA80kepmUgsOlLfpP3WV3n8qV4sVLBTGRaD7Dk777wk6m9muXyR
	uzdcy2Cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbch0-0000000Eqfr-1FQ5;
	Thu, 10 Dec 2026 11:52:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcgy-0000000EqfY-1neZ
	for linux-i3c@lists.infradead.org;
	Thu, 10 Dec 2026 11:52:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 10AFC41854;
	Thu, 10 Dec 2026 11:52:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903527;
	b=2CwN4ouwP2mWEBv/2M7zIky70s+wDfLmykJ6tiqWwrff2nvJ4YqY9k2bwH1Fw/4on37U
	 Q51jtmylgCj/bNa5QhCMfNze2P63M3G6pbkuqkfAQnyNHPjZqqTI0kf9Hp3KAO4Kh7CZO
	 x+JSIcbB+Ua8IyyO+EbXyGdI7h+wdjFHTrjizkUaQVOcYYhRBWyzMyef06PAjq8jieOmQ
	 fAbN1pDJa+A2KivZj6uwqMYb+oQNHhV/cwvxNgUASPz7O85m9MQYf0oUYJzHaCht4hhb9
	 6qKecOYU312NR5k4U2sVupUNcjhnIO3WhUOn3MAzM9UMW9OEkiVHYOwz/PHJoHmXrTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903527;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Rl/GGZGTRlKLjhQfON0o5g83SoHxBiCfttJbnilyoPc=;
	b=M0HtGOwBiC+HP79euwd8bMrswTwmK/5/eeH4YNc0Xz6qvEK8PgvscEdBPTZyr+ySJPRN
	 l8bZ+3h6rBX4Ru5RLhdneXKrRoB8mkbFd58w7FmkCdgfxEz9qSpCHIHH611F/MZUT9F2E
	 6CewhAPuXPo2vVQ4Sir7LmOkNLJbr7TBhH1ZfRuhUn7QpVVvD1FMCs2Ow+pfbinbkRxZa
	 h9KaJ9O7C0bFuHDsc4dCXo1FAJXC4+8Y+2zOhahijVrkezbH1AAaDiQFxatrrYg7WwgyX
	 ssHMyQUbrcK1c6e8p29k//TUcqxvN73/XQNPb0adZcUCDVJKEZ3lUwiLZvr2V3ASdww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3E1351F00A04;
	Thu, 10 Dec 2026 11:52:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903527;
	bh=Rl/GGZGTRlKLjhQfON0o5g83SoHxBiCfttJbnilyoPc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S7tBGaXS/FMuTt5LzAnVtUwWSXMdgJOMiqHCPlQEut50G3GTKEYcft3VZtXga6SGh
	 3QVvIX7HGC75IcPg8kj0GU9KLWIeYIfqtsIBRFzFhSGzFkDRVSpLOy8ldI+u1cjzHa
	 pJg+zHsusD62nhL5hE+GNbXUwVD8nCt6f0R11M4m8G6N11o7xlEbK+2bJyhhcBL7Q5
	 NtOSyvBELpbsuz5paxiB/6VvpH4jL2ff4GYD4vaEZxBm5/1xrUsSdHeSbHSdO+MUTP
	 TPor0MjhMlgwNAf0jQ/gk4yntrX95c9p3FWivc8vM8N2vvIxuz3BQgPiXsx8jrzfwS
	 fnG08MgsZj3Sg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE6C551FC6;
	Thu, 10 Dec 2026 11:52:06 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 19:52:06 +0800
Subject: [PATCH 1/2] i3c: mipi-i3c-hci: stop the PIO command loop after an
 error
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-mipi-i3c-hci-pio-resp-v1-1-cd7b8e818b04@gmail.com>
References: <20261210-mipi-i3c-hci-pio-resp-v1-0-cd7b8e818b04@gmail.com>
In-Reply-To: <20261210-mipi-i3c-hci-pio-resp-v1-0-cd7b8e818b04@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, linux-i3c@lists.infradead.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903525; l=1620;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=imWmzQbclnZ0KlTZHtTi/xjOw2O1MPBuuTmtZ02Pie4=;
 b=kaiC6k/3UOJfw+DrJ5OXj2nDZI+iMvQXRvXWuF+K1z8JXiEvBK+HBQ2ZU5eVgOPUxQwd3jhkP
 IgJB2K+WHt4CJME5qKODPVPaueXWvdgKYcKBtuzkvoTw9OOomNvg+K+
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Reply-To: maoyixie.tju@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maoyi Xie <maoyixie.tju@gmail.com>

hci_pio_queue_resp() runs hci_pio_process_resp() when no response is
pending. The response queue can still hold a response that no transfer
waits for. One example is the late response of a transfer that timed
out. Its TID does not match, so hci_pio_process_resp() calls
hci_pio_err(). hci_pio_err() fails all queued transfers and sets
pio->curr_xfer to NULL. hci_pio_process_cmd() then passes NULL to
hci_pio_write_cmd().

Leave the loop when pio->curr_xfer is NULL after hci_pio_queue_resp().

Noticed during an LLM-assisted code review and compile-tested only
with W=1.

Fixes: 9ad9a52cce28 ("i3c/master: introduce the mipi-i3c-hci driver")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/i3c/master/mipi-i3c-hci/pio.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/i3c/master/mipi-i3c-hci/pio.c b/drivers/i3c/master/mipi-i3c-hci/pio.c
index 439578a6eb54..ddfee2c075e0 100644
--- a/drivers/i3c/master/mipi-i3c-hci/pio.c
+++ b/drivers/i3c/master/mipi-i3c-hci/pio.c
@@ -651,6 +651,12 @@ static bool hci_pio_process_cmd(struct i3c_hci *hci, struct hci_pio_data *pio)
 		 * with results from previous commands.
 		 */
 		hci_pio_queue_resp(hci, pio);
+		/*
+		 * A rejected response makes hci_pio_err() fail
+		 * every queued transfer, this one included.
+		 */
+		if (!pio->curr_xfer)
+			break;
 		/*
 		 * Finally send the command.
 		 */

-- 
2.34.1



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

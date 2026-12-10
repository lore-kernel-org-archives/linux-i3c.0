Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92542606A31D
	for <linux-i3c@archiver.kernel.org>; Thu, 10 Dec 2026 11:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iX/h/++D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LizKstUi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lGUHpVBMZwHRBKIFY1SKV4UZcVQ2PBj8Zf6JoLOiOjM=; b=iX/h/++Drs9NWhq3aMke3v/40t
	M8Bm6X7sK7VGYC8rdmj0I737qqsNxs0INwkr9TTS67RYniCJ4UY0NxbCyV3tYUbU2P04v3sc9Pyx9
	PWBARAKqRsWsP7fYezLz1anW1+ZM1LQ2DkBKQckJzaRwG6QOGNQPsxZ3XjJbGD/icXUTvQcEImUZ+
	ZN0VrOrkM7id2v5yF7nbRKR82YArRyvx5/yDu2i9fxKF5+z5WbXs+IvKipodT1Yi7r4S55oQWn3ew
	e/i07CvJyailEhorHtkp3oGXZzXT0Nvqb3TuuIdz1WAaZBXd0gxd5ETaH79UUcYqYHcU7VN/85ovw
	nHzr2IlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbch0-0000000Eqfz-1Q2K;
	Thu, 10 Dec 2026 11:52:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcgz-0000000Eqfa-09Sz
	for linux-i3c@lists.infradead.org;
	Thu, 10 Dec 2026 11:52:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 547A760CBC;
	Thu, 10 Dec 2026 11:52:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903528;
	b=ZI1IP5qMKPp82fW68WHC9zikXsTLfbsFv2GmkSMkaHTDMhCGoTJe52LA/zFbPDs9OgRs
	 EHJSOZxFy+DxFXouiTjsFBeR3/HfQUUBXwDBdwPP2jF/ijo1Mf22eBcE7nt78bNTW87AN
	 94tGKSI/8cDiiT32i2QbV/pwmg4m64MZEGHISzRO3s151sP7TGAKG4d9jetx6tWnFyS5q
	 PtZqUr99tWzSGuVun2qNX2zL23aPuwVRYAV1wrM3B8CDoGm9VTSVGEDippKoq6yMy7u2R
	 erSW1aTOB3yw8MLAuclJK7mah7QOOPxZDPDDD1D2lWNUnJdyCv5QQ6cpibZRQ1masfQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903528;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n9fR9Ei61N0Y8N0ePFCFS0Q2s4HAf5lHeioj6QY40NQ=;
	b=jntyYCOC/z5JDNipfqgabfrYjbAX1slcQODEkNSVb940NBAxhHpfzkn62xgk/kGfWStj
	 CiocsijQMq87fQ5RE5o8p8cL5isxg/AzUv4HGpgGj6NwHE90sNswJhjcYzJhNv0DrtFFs
	 Fr2O/48GYe/viP8OeZuMGMNwg737qvz2mOXdfh+wAKRx6DFrQIi0f1mbnZsGWUikQaNKu
	 kg9sUOFtfcwfGIBNp2IgRSAYCUJwJODzcSVJ3YyYcGLcEf44so9Ia/kPXPwxYybxiPubR
	 vqR7xTVKAeP5XNpz2PUqrrXeKDfvq0d+Un6+b/IIAfsVuow5D1wzjYaReC6DeerOMsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6BC031F00A07;
	Thu, 10 Dec 2026 11:52:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903528;
	bh=n9fR9Ei61N0Y8N0ePFCFS0Q2s4HAf5lHeioj6QY40NQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LizKstUi9ITUMVIRadLuJAKizfszcDKs3EKeIni5JNu3MNJCu/nQk7jJrLQJzJf/A
	 ckmIh228gPQ+o+Nj2jxhTiqCP7xhwB7Z/7y+IZ/B69Btp1pDGQGFj5a2TsEHD4DOvT
	 nwpEZABL5wdmp/EAtraoeX3vaTOZxzMuAS+wr5O/0gLGCBHMHwNvN/7LZ+mM8YCNRZ
	 t2vSMW7xzZBIiqE9ntCki3UzeRkA+ulz6cEe4QgEzKDkwR3qUrw+na2OTzDz61pwUQ
	 yOzBWy/0TVrnYn9A2KscovJdyz7mTEI5C9+De4u2De1au1TLBIVVkdGesTa1z1BfMq
	 2Nvvr8d49hh0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ED8B651FCA;
	Thu, 10 Dec 2026 11:52:06 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 19:52:07 +0800
Subject: [PATCH 2/2] i3c: mipi-i3c-hci: check the response data length in
 PIO mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-mipi-i3c-hci-pio-resp-v1-2-cd7b8e818b04@gmail.com>
References: <20261210-mipi-i3c-hci-pio-resp-v1-0-cd7b8e818b04@gmail.com>
In-Reply-To: <20261210-mipi-i3c-hci-pio-resp-v1-0-cd7b8e818b04@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, linux-i3c@lists.infradead.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903525; l=1696;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=XB4rH5VrtR9EwTbq9IZ7V0pMDBnsGww6HhbZH5gQ58A=;
 b=GmdY789/+7WowIG3xOqMGzZ/6ekPKAdmPYbDESNxSpG+XkXG9/EuDwBl+8cHwhQLZk/EJ0weW
 1ijaUdCLcOlA5O8zYXbira3pWQWnMweuNyf23K5FCEjpEfrE71Tq/uT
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

hci_pio_process_resp() takes the data length of a read from the
response descriptor. hci_pio_do_trailing_rx() then copies the bytes not
read yet from the RX FIFO to xfer->data. Nothing compares the length
with xfer->data_len. A longer length makes it write past the end of the
buffer.

Handle a read response longer than xfer->data_len like a bad TID.
hci_pio_err() then fails the pending transfers. It also resets the
response queue and the data FIFOs.

Found with a CodeQL-based static analysis tool and compile-tested only
with W=1.

Fixes: 9ad9a52cce28 ("i3c/master: introduce the mipi-i3c-hci driver")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.
---
 drivers/i3c/master/mipi-i3c-hci/pio.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/i3c/master/mipi-i3c-hci/pio.c b/drivers/i3c/master/mipi-i3c-hci/pio.c
index ddfee2c075e0..0b5a7388ad3d 100644
--- a/drivers/i3c/master/mipi-i3c-hci/pio.c
+++ b/drivers/i3c/master/mipi-i3c-hci/pio.c
@@ -567,6 +567,13 @@ static bool hci_pio_process_resp(struct i3c_hci *hci, struct hci_pio_data *pio)
 			hci_pio_err(hci, pio, STAT_PROG_ERRORS);
 			return false;
 		}
+		if (xfer->rnw && RESP_DATA_LENGTH(resp) > xfer->data_len) {
+			dev_err(&hci->master.dev,
+				"response data length too big (%lu > %u)\n",
+				RESP_DATA_LENGTH(resp), xfer->data_len);
+			hci_pio_err(hci, pio, STAT_PROG_ERRORS);
+			return false;
+		}
 		xfer->response = resp;
 
 		if (pio->curr_rx == xfer) {

-- 
2.34.1



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

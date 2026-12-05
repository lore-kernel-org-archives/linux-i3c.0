Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F673606A322
	for <linux-i3c@archiver.kernel.org>; Sat,  5 Dec 2026 16:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wx/enJPi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfS6UVP/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version
	:Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pNDROrFj//EROl8nf/GtRX05AVI2U5hCnsDjGAHIB2Y=; b=wx/enJPi93yHKpvsOPO33+bx2e
	F6Qc2oMmt7q2ewCGUhLmhfcMD5z+Qtk4lcKlD9kOPspaKZuQqML3VqpsmqjLoAsj8rj71jCXmolYN
	LlbFXd25YpmC2NSA5D/2AlXJQ24EQUfPyi8tcZ8OZwQ9ogd/QYoSnsXcSRz+pqliDUp9ZbwgsYb3a
	oq67FoVgN15hJdGt9LC0IVndccVAsun81xNtKzHhqUc+qn8Kf1AZNJGvmamWcvbg8C0LsiLK0rI3f
	dYN8httHZDK3mWfn1FZLORZZGkQny4LRLBoo5fgJAbZbiKRaY/7qZ9zy5eyE/23TGUjRuP5v0expX
	MS4tamxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZsL2-00000002eNY-3tjw;
	Sat, 05 Dec 2026 16:10:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZsL1-00000002eMg-1HbN
	for linux-i3c@lists.infradead.org;
	Sat, 05 Dec 2026 16:10:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C031E43EBD;
	Sat,  5 Dec 2026 16:10:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796487014;
	b=Cx4SoMaanyITo7xl2wuShectoBRGNSFlWwh7kDFzPVKyMWg6p30z68X8IWXwnsuLh8PV
	 TU7ZsZuoaOW5VkWJLceyCh8UPZErbENWFYWz+pYj3YeJ1bIeLBAArIqFMGsX0dlqaQ6dj
	 Dde+es2CXtV5/38gMeetwVzcEzf5l5TuubCEPKTF/nT4gh2E20SxIif1IXuuReIjnYSDR
	 uGFbRMxI7UPrUVmV5hJG9ODExaaVKvzeV49AIm1MYpcqQLiytkUWhW9sz3GUJZVqqYwIO
	 yaiX20GmOUDSLgq6xlYZzipy0KYlylcJ9a21MmtmctuAMpQjlnLdoNvCxM4d0zwdJGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796487014;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mz7GD97JAPHlQOosd5cDCbfkDsgpG7Uhp8VGDCX3dps=;
	b=JKI59mYudKiOrNUNFKXBrrAZtyrvGOI3YFqNCRD68/8sn8G7BlSQf4nJK69b3Z6HRZ8P
	 xGMCkTVXR81AJ8rKlBB/dYEW6sSZCzWz6cCKeIHTX5EPEQFcJRjhVWB/XjEvsI8O0yyqX
	 LCDAwoNtCth7OgQ7e6BvzPfxxHmla/N+SKIeTnS1mx1vo3doxRFFU990STluq4s2ajX1E
	 UfhAnQAjz5ip8aAGpILhWPa61rAujY+acx/4Ogn0LV9/YOK+em+PtXfenguKE6mDPSyWh
	 xHTpBc2AQgQpwVcW1kWz1CEHbLMMex05HAcM8Ii1GhcF5NRXzFgTkCEW3lhR+6YUo1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 365961F00A12;
	Sat,  5 Dec 2026 16:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796487014;
	bh=mz7GD97JAPHlQOosd5cDCbfkDsgpG7Uhp8VGDCX3dps=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RfS6UVP//tprW++O+hFm/2WaML788e/knXz0g93x568Zc5Ea7E5kgcZXe2iCfbNWs
	 pgSmY+6K0vBgSpzDOwtS+tscY2ykMy1LK/rDzS60OG4nIz+/I7tRG34y47NucfRHoh
	 lm4zKYS4QGDO6Wq82ENmGcOgzmrM6Q/N4v8mtvhJyZxJGD/AL9QIInfIWSuVPmUQHw
	 YGZtv7i+xO+OQ7Ie5mxPxTMkog/vYK7IYy854Q/fn1AFh6XPbhKUDrQaGKvbqjvCui
	 0FJ6rf6su19zBf4+u2scgA/xoWsHAdis/3l5WRvcics6C5+fEDTk9wSClYPQYOmDiy
	 CCS2lSW5SYahA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 889C3503A2;
	Sat,  5 Dec 2026 16:10:13 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 00:10:13 +0800
Subject: [PATCH v2] i3c: dw: limit the DAT depth to DW_I3C_MAX_DEVS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-dw-i3c-dat-depth-v2-1-47493a3bcc7d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAGQ3FGsC/yWMQQ7CMAwEv1L5jKU2ASrxFcQhsV1iDqFKUqhU9
 e8k5TirndkgS1LJcOs2SPLRrO9YwZw6oODiU1C5MpjeXAfTX5C/qJaQXUGWuQQceRys9ezlTFC
 1Ocmk65G8P/6cF/8SKq3THt5lQZ9cpNCmlouyFtj3H989QYGPAAAA
X-Change-ID: 20261205-dw-i3c-dat-depth-7d7133bdbe4c
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Louis Sautier <louis.sautier@ovhcloud.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 linux-i3c@lists.infradead.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796487012; l=2572;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=VIggwoRiZ9jbfoFjnWsAd2CMAUNKjx/xphF4lBKR5RA=;
 b=WBhdTeKaCm5NRK8paVsv16Hk3u8Cdb2MbGN24VHlongHVxVINUx6ivhM9ECWEtI692iv1bjvK
 tIwLoATBH4PBl2EwuOrh/v814ZMjXzwG6Zis0Lpa1ezDjXhTkuxxrV1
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maoyi Xie <maoyixie.tju@gmail.com>

dw_i3c_common_probe() takes maxdevs from the upper 16 bits of
DEVICE_ADDR_TABLE_POINTER, so it can be up to 65535. devs[] has
DW_I3C_MAX_DEVS (32) entries. The DAA writes devs[pos].addr for each
free position below maxdevs. dw_i3c_master_restore_addrs() and
dw_i3c_master_get_addr_pos() read devs[pos] up to maxdevs. With a depth
above 32, these accesses go past devs[].

A controller whose registers read as all ones reports a depth of
65535. GENMASK() in probe then shifts out of bounds, as reported on an
AMD server.

Read the depth with FIELD_GET() in DEVICE_ADDR_TABLE_DEPTH() and limit
maxdevs to DW_I3C_MAX_DEVS.

Found with a CodeQL-based static analysis tool and compile-tested only
with W=1.

Fixes: 1dd728f5d4d4 ("i3c: master: Add driver for Synopsys DesignWare IP")
Reported-by: Louis Sautier <louis.sautier@ovhcloud.com>
Link: https://lore.kernel.org/r/55935d9e-a647-4cd0-86a0-915c4aebc302@ovhcloud.com/
Cc: stable@vger.kernel.org # needs linux/bitfield.h for <= 6.18
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
v2: use FIELD_GET() as Frank Li suggested. Microchip DS70005629C
(24.3.21) shows a 16-bit depth field, so I kept 16 bits and the limit.
If only bits 20:16 are valid, I will send a v3.
v1: https://lore.kernel.org/r/20261204082119.2977813-1-maoyixie.tju@gmail.com/

I used an LLM to help write the harness and this patch.
---
 drivers/i3c/master/dw-i3c-master.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
index 76875301b5ce..9e65268948af 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -163,7 +163,7 @@
 #define PRESENT_STATE			0x54
 #define CCC_DEVICE_STATUS		0x58
 #define DEVICE_ADDR_TABLE_POINTER	0x5c
-#define DEVICE_ADDR_TABLE_DEPTH(x)	(((x) & GENMASK(31, 16)) >> 16)
+#define DEVICE_ADDR_TABLE_DEPTH(x)	FIELD_GET(GENMASK(31, 16), (x))
 #define DEVICE_ADDR_TABLE_ADDR(x)	((x) & GENMASK(7, 0))
 
 #define DEV_CHAR_TABLE_POINTER		0x60
@@ -1772,7 +1772,7 @@ int dw_i3c_common_probe(struct dw_i3c_master *master,
 
 	ret = readl(master->regs + DEVICE_ADDR_TABLE_POINTER);
 	master->datstartaddr = ret;
-	master->maxdevs = ret >> 16;
+	master->maxdevs = min(DEVICE_ADDR_TABLE_DEPTH(ret), DW_I3C_MAX_DEVS);
 	master->free_pos = GENMASK(master->maxdevs - 1, 0);
 
 	/*

---
base-commit: 7e0cef0dcbe0c561f09e8bbb950617ac36fb7dcb
change-id: 20261205-dw-i3c-dat-depth-7d7133bdbe4c

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

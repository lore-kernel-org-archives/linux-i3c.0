Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606CA606A327
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 14:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rdq9U6bG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4Vg7oWT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oeYH9Gs5LiYdYN5hCEeG5bVvuEw+hR4KmDyMPl/Hba0=; b=Rdq9U6bGXmykZqHvHLB0K6lJ0a
	+NWkV0ZZYHJgV26TvswoPneY9s8zRdP3XZFCaBhzvXInicsKgULhVOnMcUdZkN6HHllNTzaozk0a6
	2sn8jf0Pb+vOBJJigOPfBt1UQaXxII1uKcdFSE+qZbuJxB4pjH7/OgwFYuSEIKXwgpthfMeL4wRSe
	QXpEpo0gMs25vI0vOqmX4/D/1SRT03g/18LtIEwaComR1yMDHm/j3PMkqy9hxdHQ0MtFcBeuzeTH+
	3XVto+JiSGr5+cqf8EC/OwQhen2sbScg6lvYCt5SCIQaY29Wu+VQt7oKxYjJk/mn59kMryC5etJj9
	WNgxG3xQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd74H-00000007pLm-0UzW;
	Mon, 14 Dec 2026 14:30:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd74F-00000007pLe-32Rz
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 14:30:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D3CC5614A2;
	Mon, 14 Dec 2026 14:30:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8F021F01564;
	Mon, 14 Dec 2026 14:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258618;
	bh=MqtmNcX7neHoaOjkqPKc66NMygjhnOugzFWLqS454Wg=;
	h=From:To:Cc:Subject:Date;
	b=I4Vg7oWTk6GL3EF73eEVkfABo70RcA3RMzDicVnN50UM0UwFK+cSyTCDTvs1fSnP+
	 782praNLVizGActewi8LJAG33vdYuOywZpXS37PGjOuvsFACWU96nI256AqSINYXUn
	 q2PTJUWu+NxfuvQcrIs270MC3zqj/wHUA5D7dg6NAdH7O3VdcG9T5UgLEHgQIZBjlv
	 v9wmfckUOUUwCG24vEcQUFNWfctSjAw6xQ8vXzEWaLavYLP0OEFlg1MgdU9TFzmbKc
	 u49uZnpTeUN+KoXCJ0HUmQaRWeMcCseAE0oScYoc4axRdJQJ1yXSJ1ol4zIo+77qx2
	 qbm6TbPtDWslQ==
From: Geert Uytterhoeven <geert@kernel.org>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Diogo Ivo <diogo.ivo.sx@renesas.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: linux-i3c@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH] i3c: Make bus rate constants unsigned long
Date: Mon, 14 Dec 2026 15:30:13 +0100
Message-ID: <7218b03901dea6ddb0a3258c38e9f68efeee938e.1797258421.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Geert Uytterhoeven <geert+renesas@glider.be>

Generic clock rates, i3c_bus.scl_rate.i3c, and i3c_bus.scl_rate.i2c all
have type "unsigned long".  Hence add "UL"-suffixes to all definitions
denoting I3C bus rate constants, to make them "unsigned long", too.

Replace the related unneeded use of min_t(unsigned long, ...) by min().

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
 drivers/i3c/master/renesas-i3c.c | 4 ++--
 include/linux/i3c/master.h       | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
index c473cc99d270a842..793d295859a24228 100644
--- a/drivers/i3c/master/renesas-i3c.c
+++ b/drivers/i3c/master/renesas-i3c.c
@@ -603,8 +603,8 @@ static int renesas_i3c_bus_init(struct i3c_master_controller *m)
 	 */
 	i2c_total_ticks = DIV_ROUND_UP(i3c->rate,
 				       bus->scl_rate.i2c ?:
-				       min_t(unsigned long, bus->scl_rate.i3c,
-					     I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE));
+				       min(bus->scl_rate.i3c,
+					   I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE));
 	i3c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i3c);
 
 	i2c_parse_fw_timings(&m->dev, &t, true);
diff --git a/include/linux/i3c/master.h b/include/linux/i3c/master.h
index d58070a72a49600f..19533472a51ecf43 100644
--- a/include/linux/i3c/master.h
+++ b/include/linux/i3c/master.h
@@ -263,10 +263,10 @@ struct i3c_device {
 #define I3C_BUS_MAX_DEVS		11
 
 /* Taken from the I3C Spec V1.1.1, chapter 6.2. "Timing specification" */
-#define I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE	1000000
-#define I3C_BUS_I2C_FM_SCL_MAX_RATE		400000
-#define I3C_BUS_I3C_SCL_MAX_RATE	12900000
-#define I3C_BUS_I3C_SCL_TYP_RATE	12500000
+#define I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE	1000000UL
+#define I3C_BUS_I2C_FM_SCL_MAX_RATE		400000UL
+#define I3C_BUS_I3C_SCL_MAX_RATE	12900000UL
+#define I3C_BUS_I3C_SCL_TYP_RATE	12500000UL
 #define I3C_BUS_TAVAL_MIN_NS		1000
 #define I3C_BUS_TBUF_MIXED_FM_MIN_NS	1300
 #define I3C_BUS_THIGH_MIXED_MAX_NS	41
-- 
2.43.0


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18568606A32E
	for <linux-i3c@archiver.kernel.org>; Fri, 18 Dec 2026 06:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mCQ1TWmw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=T+SCTN/k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hNmsNI9fCNZPQ8OJf/m+BQCkzZODsCpxLTHgRgazs3Y=; b=mCQ1TWmwOu2bsnIWAPWhhy98G+
	82/JCpVyIn6/NXwzbR5PITRSUAo/T1IFIEk4IDUW3LiVyzS1zdpKSxmrybilFUQkYvOEtgwlZRb7N
	6Teij+Xgvy9Abe5jET5mHjHsuyC3UxnDskKM3TRmlw8ouN5wAkORiaO+PPXg2xBPBapqMXoS/FJBD
	5qpMhOVmkKq5drjumO4o7SZvRUT4ie8CoQ+XKQK1i8YeCkXa3FbKVkZsahhL/ZOkjjTiuOm8VaZ3Z
	UwqbBwQdVvsyAX/t5xaDzkteuPGBEdjyWFETt+g3tBsqfL4O1Faa7ZcToJYQwHnHmm23ifYSLIpVp
	x9Dzrfig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRot-00000001NpI-3Kl1;
	Fri, 18 Dec 2026 06:51:59 +0000
Received: from inva130.nxp.com ([92.121.32.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRnJ-00000001NcQ-0iAE
	for linux-i3c@lists.infradead.org;
	Fri, 18 Dec 2026 06:50:58 +0000
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id C43C0600008A;
	Fri, 18 Dec 2026 07:50:13 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xanibVD5ZEGH; Fri, 18 Dec 2026 07:50:11 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id BE21660004C5;
	Fri, 18 Dec 2026 07:50:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com BE21660004C5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797576610;
	bh=nxJNj4Q/vBrEC6bxg3l+QYE975GHb1v8uluuOGkjYok=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=T+SCTN/kihx87BEzHJBH6UbeBxlRMH0xIfaVJrViSq/gpAhRaoAZTBjV5KyFNuF6+
	 iQbhXe8n5nIiU2l1n/PYSxfemTWJk1L+iLauhpk0lT08NbNL0zmh0eR71FbINv3J6h
	 hywJZE4oeflt+F4KVjoN3S4ZNjAheVkjqSs/ChR0cWQAIZFC1+BxeE6MI9nCzugD73
	 2y7nQHzmaNUi7zEk3OwO1QWRqkNrdTMOxC8+aPejePdsYDsp9YlhbaUnZOkwk5Xkmx
	 +Y30YjWzeK7/D35AdBy9Jh0lAME9zAKdp+8sjpEpnV/KEiO7Alyvn4Xy3aw+gcM7zH
	 +URjzCWhN3qCw==
Received: from lsv03900.swis.in-blr01.nxp.com (lsv03900.swis.in-blr01.nxp.com [10.12.177.15])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id D943918000AF;
	Fri, 18 Dec 2026 14:50:09 +0800 (+08)
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: linux-kernel@vger.kernel.org,
	linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com,
	broonie@kernel.org,
	mfd@lists.linux.dev,
	lee@kernel.org,
	Frank.Li@nxp.com,
	lgirdwood@gmail.com
Cc: vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com,
	Lakshay Piplani <lakshay.piplani@nxp.com>
Subject: [PATCH v24 01/11] i3c: master: Fix NULL cur_master dereferences in sysfs
Date: Fri, 18 Dec 2026 12:19:54 +0530
Message-Id: <20261218065004.3915317-2-lakshay.piplani@nxp.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225036_644801_DF5CC006 
X-CRM114-Status: UNSURE (   9.05  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Virtual I3C controllers created by the hub framework do not initialize
bus.cur_master. Reading the current_master or hotjoin sysfs attributes
on these buses results in a NULL pointer dereference.

Check cur_master under the existing bus lock and return -ENODEV when
it is NULL. Preserve the existing behaviour when cur_master is valid.

The hotjoin store callback already checks for a NULL cur_master.

Fixes: b0cfe49a2e3b ("i3c: hub: Add support for the I3C interface in the I3C hub")
Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
---
 drivers/i3c/master.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 9928c5dffb5b..38cabd832783 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -626,8 +626,10 @@ static ssize_t current_master_show(struct device *dev,
 	ssize_t ret;
 
 	i3c_bus_normaluse_lock(i3cbus);
-	ret = sysfs_emit(buf, "%d-%llx\n", i3cbus->id,
-		      i3cbus->cur_master->info.pid);
+	if (!i3cbus->cur_master)
+		ret = -ENODEV;
+	else
+		ret = sysfs_emit(buf, "%d-%llx\n", i3cbus->id, i3cbus->cur_master->info.pid);
 	i3c_bus_normaluse_unlock(i3cbus);
 
 	return ret;
@@ -770,7 +772,10 @@ static ssize_t hotjoin_show(struct device *dev, struct device_attribute *da, cha
 	ssize_t ret;
 
 	i3c_bus_normaluse_lock(i3cbus);
-	ret = sysfs_emit(buf, "%d\n", i3cbus->cur_master->common.master->hotjoin);
+	if (!i3cbus->cur_master)
+		ret = -ENODEV;
+	else
+		ret = sysfs_emit(buf, "%d\n", i3cbus->cur_master->common.master->hotjoin);
 	i3c_bus_normaluse_unlock(i3cbus);
 
 	return ret;
-- 
2.25.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

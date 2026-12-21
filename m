Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B2D606A334
	for <linux-i3c@archiver.kernel.org>; Mon, 21 Dec 2026 20:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sm9VzGI+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K8vDWQg1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=8mK8ZVBhOfwdIkYBnACepP4NayuNzv/QPjkd/fqGeoc=; b=sm9VzGI+YxnrUrxIMgjRTKX+Rp
	up2Vbwr1VZvJVwyf77F8SvGYMfzBjq28QwDbHAGJrxWQ7U3c4xPIOnzHfd5o7sfMB1EU8Sk/9czHZ
	HyKE6UPBGLY2X9zW8rAwGRMJ1FJo+3x+ZTzjp+jmFGzwu8ko93jTrzJsey1/EgWMXL33/uVEXrCjG
	Tm85tEmjn36RTonEUPy6Mq9piRz0FlxdvKCbdUxpQUaOlWP8AMDsCSWGSlj8ovIJNn/R+1TOHx+tm
	8Afxinild/xWQhTgoTbgb0O4JGOC+isrJjID4nxRlCQl2JC+Zr/PlrxcWD6hZWqLH4OZGlqXEUY+h
	H2jWsnLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkEs-00000009Cqe-1arL;
	Mon, 21 Dec 2026 20:44:10 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkEp-00000009Cpl-27qG
	for linux-i3c@lists.infradead.org;
	Mon, 21 Dec 2026 20:44:08 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-30bcb065bfdso154030eec.0
        for <linux-i3c@lists.infradead.org>; Mon, 21 Dec 2026 12:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797885846; x=1798490646; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dTiVwDH2UbjWsBp/okMgFnyu7gQjDipZNvibbtWaQZM=;
        b=K8vDWQg1Fw6B3AibDSXeXBs2h8oLc2SamPU0+0jsL0WI1Te27+T1roqqSdnOg3SJGC
         K+plupeWbrwGXtsoHWQxcndsVnfXh9wqi2LO2Ubd3m2V6UG3Z5p7P/iIz/5mh6vDAVSv
         OEs4Z7IR04rQAyreXtKm50EXi2U7r0H+yVky1jR/VYuOy9N9Z1cehTIrEqHgk5lt7/E+
         WmditTmXXrHGftxm5B/AFNSeFDvtpPJGWyiJnsZB9dSQz3AkaicfCptYlTAXQGwoUjoJ
         mxguLDS326KqEzYTSuCpjHSRlzdfzxdGnT/03f2sQ6CSHmjm5LT9TtwZgtFeKP1RPxns
         bQlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885846; x=1798490646;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTiVwDH2UbjWsBp/okMgFnyu7gQjDipZNvibbtWaQZM=;
        b=TpVb3znikacjt8nBRJpu3VD506gFOZuGWRSBAj3TgsqTNl/HQtu20mz209vBgN/df/
         cnq767i3oOWXXOrhVoe+Sc8dbnIwZL+tMptvgKJGHwsxT1+NGiZpixOZmWO1+Qm1jG0N
         8B3lDD98qmE0wyb+4cD+zueryROAko3/lqTcinXV3+/aZ4m3vuo5Dxup+EOiEbTiMWJy
         XgB9jxoOtuQbN7rzZQGvKBz1iC1uZ0Jy9k+kPGWA5uDj5sLS8nSA9I6UWfrHag4yEy1K
         4v7Qnx8yzt7G9vFr+ofq+reQXBmCPzJHCASr4ZkcBvWVKzxu9edi7zA4QkJEmt6VNTOG
         PwUQ==
X-Forwarded-Encrypted: i=1; AL+hErHTEkIrWI3gltEBhG753t3LCeQfDpcgRfTQRY+Tz2dL3o2MJBFdvSAF3hHJXm+H0dTsAIcTgYB7/W0=@lists.infradead.org
X-Gm-Message-State: AB4q+uFUE1IYXBsHZc2o6+JqodRBmxiDmxl1rbmkL4fLpt8wLPq1J+57
	Fmq4hFch/qBfZNPmFgsYA2Muac/zWta0s/sem5q8+ldlL42Yioi4k2twx/meo+RmuwSx6XB8hgb
	cvWuN4x4tlfCe4n2yJvXfzJWHcAPGbg==
X-Received: from dldz10-n2.prod.google.com ([2002:a05:701b:418a:20b0:1b9:56c:17f9])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:2f9b:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38a9a4dbeaamr11557423eec.20.1797885845588;
 Mon, 21 Dec 2026 12:44:05 -0800 (PST)
Date: Mon, 21 Dec 2026 20:44:00 +0000
In-Reply-To: <20261221204400.3701054-1-samagazaryan@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261221204400.3701054-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221204400.3701054-3-samagazaryan@google.com>
Subject: [PATCH 2/2] i3c: master: Guard against NULL cur_master in sysfs
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Lakshay Piplani <lakshay.piplani@nxp.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_124407_549370_3630C961 
X-CRM114-Status: GOOD (  11.52  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

current_master_show() and hotjoin_show() dereference i3cbus->cur_master
unconditionally, while hotjoin_store() reads i3cbus->cur_master without
holding the bus lock. In addition, i3c_master_bus_init() only verifies
master->this after ->bus_init(), which allows a controller that sets
master->this directly without calling i3c_master_set_info() to register
a bus with cur_master == NULL.

Return -ENODEV from current_master_show() and hotjoin_show() when
i3cbus->cur_master is NULL, read i3cbus->cur_master under
i3c_bus_normaluse_lock() in hotjoin_store(), and require
master->bus.cur_master to be set alongside master->this after
->bus_init().

Fixes: 3a379bbcea0a ("i3c: Add core I3C infrastructure")
Fixes: 317bacf960a4 ("i3c: master: add enable(disable) hot join in sys entry")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---
 drivers/i3c/master.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
index 409545a6eda3..a4fbdbaef83f 100644
--- a/drivers/i3c/master.c
+++ b/drivers/i3c/master.c
@@ -630,8 +630,11 @@ static ssize_t current_master_show(struct device *dev,
 	ssize_t ret;
 
 	i3c_bus_normaluse_lock(i3cbus);
-	ret = sysfs_emit(buf, "%d-%llx\n", i3cbus->id,
-		      i3cbus->cur_master->info.pid);
+	if (i3cbus->cur_master)
+		ret = sysfs_emit(buf, "%d-%llx\n", i3cbus->id,
+				 i3cbus->cur_master->info.pid);
+	else
+		ret = -ENODEV;
 	i3c_bus_normaluse_unlock(i3cbus);
 
 	return ret;
@@ -716,16 +719,20 @@ static ssize_t hotjoin_store(struct device *dev, struct device_attribute *attr,
 			     const char *buf, size_t count)
 {
 	struct i3c_bus *i3cbus = dev_to_i3cbus(dev);
+	struct i3c_master_controller *master;
 	int ret;
 	bool res;
 
-	if (!i3cbus->cur_master)
+	if (kstrtobool(buf, &res))
 		return -EINVAL;
 
-	if (kstrtobool(buf, &res))
+	i3c_bus_normaluse_lock(i3cbus);
+	master = i3cbus->cur_master ? i3cbus->cur_master->common.master : NULL;
+	i3c_bus_normaluse_unlock(i3cbus);
+	if (!master)
 		return -EINVAL;
 
-	ret = i3c_set_hotjoin(i3cbus->cur_master->common.master, res);
+	ret = i3c_set_hotjoin(master, res);
 	if (ret)
 		return ret;
 
@@ -774,7 +781,11 @@ static ssize_t hotjoin_show(struct device *dev, struct device_attribute *da, cha
 	ssize_t ret;
 
 	i3c_bus_normaluse_lock(i3cbus);
-	ret = sysfs_emit(buf, "%d\n", i3cbus->cur_master->common.master->hotjoin);
+	if (i3cbus->cur_master)
+		ret = sysfs_emit(buf, "%d\n",
+				 i3cbus->cur_master->common.master->hotjoin);
+	else
+		ret = -ENODEV;
 	i3c_bus_normaluse_unlock(i3cbus);
 
 	return ret;
@@ -2566,7 +2577,7 @@ static int i3c_master_bus_init(struct i3c_master_controller *master)
 	 * The master device should have been instantiated in ->bus_init(),
 	 * complain if this was not the case.
 	 */
-	if (!master->this) {
+	if (!master->this || !master->bus.cur_master) {
 		dev_err(&master->dev,
 			"master_set_info() was not called in ->bus_init()\n");
 		ret = -EINVAL;
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D44B606A31A
	for <linux-i3c@archiver.kernel.org>; Mon, 21 Dec 2026 13:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KSO9MLgm;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fjK6ETYa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References:Message-ID
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2lg3dcv+r0jwZPLhrU6Gjm4rXJVtQWxziUiUh9aDy/M=; b=KSO9MLgmcOXyQ511XnXGNSpQhR
	wOaC3i1l99iskC+FPKnOK1U8PL1yG7YWAo9QqMXsG979ELVjaUhHtby5VuA3gSaMVKWEM9rgpP5ai
	bjREPHmXdMJjUfsialLN51GXunXKNzs6lDzy8ka+RzLLtLOYxDq9s6HfjRNb20jrUKb8TW99wpm+3
	4o/yYcKXI4dwUhvWIo8+f0PXzsS/sDMO6jdRCq4biBWp2DRD7MwPpTZ9BPVxvnK3kw8YqGXW0p04x
	SbFPly8c/EeJogp2mDQV2v7riA0FJMPScW0u1W9ukC5ukkS4BQ0bHdXWNidyzowyFJQX404IrXWnh
	sQpXdjLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd8t-000000083oI-1cFx;
	Mon, 21 Dec 2026 13:09:31 +0000
Received: from mail-westus2azlp170120002.outbound.protection.outlook.com ([2a01:111:f403:c007::2] helo=MW6PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd8r-000000083mz-1XH2
	for linux-i3c@lists.infradead.org;
	Mon, 21 Dec 2026 13:09:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P07ujMAsv0OhfJ094VIQyu6fXqBjgdVTa0WOFfzCLIlER2O+1vma4cWediSPe83Zc3wuriDehykUMkRi9DxqDtom4rlN3W1pjlF6Zo2y4TxEB6Tj7QExdAkG8k4NoRYzZoPh1qMfS10GEJp6nTqZ2uVme5twhweGKYcFcUndUgk3bvgVXMPvBarjNl610HDg1sQi4WG8wdoQsuRNx4zYN4mJBxjGy5LNBbQBNNdlMGdMd1R04X7SMuCzqbPoTCw2FSDeGD4UNSOxbogdOtAL7UsdS1n5bpu/arlLC6GPiRdePoF6Yj1qDVkJDny9Fpu3kCEaoHb6WxVo/OQmD8gQVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xtZMqVHAf5opsJdxKjY1UeMl8ubpDARsv+wN5o4m9mg=;
 b=U8GBY0m8IzOKLpI6xfYtWEnSPg5NOZyo08tXjZA0OHHYx46XYvGbrdzBroTimOnvNOwLmcQCsTCKDP1VvEAEyd8X2jNyFiuDu+aM0hsqH7h1ncr4Lj3eWRDYpjMEU16XoBL2FBiPD9xtt2VWepzT+D+fWrFgP7145MAY0A4zxFAEN2uTv1R0eARQqFd5Bf0lG5df2WipiRpbUykAZubP0lQSinninP7mSKsApRfBGW+/ZL6XBOVRH+8TdFOoHSR/pbtKd9XPOMH0fqY0K7jKGBJTJA7FcCuElqSBP0rqk/DCykxWbLZIDpSLD5Gz05qRBp9T1LkiBjoo8NnzrmVDBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nxp.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xtZMqVHAf5opsJdxKjY1UeMl8ubpDARsv+wN5o4m9mg=;
 b=fjK6ETYafzQonNvsxBt93Q6X+c/5JwaEYpkTwxHBt5NKmUmQNujItqicclqCBFCRyTZ11NPYdvg0/H3vWgYEJ7gtmez3aQHFAJbC4EM9xWvgPXgoYQN/SLOl7rbLpXAoyC0I8uPC5tEtvTVISomviXXQJb+ZNVxETyKSdM8hWjI=
Received: from CH2PR12CA0023.namprd12.prod.outlook.com (2603:10b6:610:57::33)
 by DS7PR12MB6168.namprd12.prod.outlook.com (2603:10b6:8:97::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.17; Mon, 21 Dec 2026 13:09:18 +0000
Received: from CH01EPF000BE945.namprd02.prod.outlook.com
 (2603:10b6:610:57:cafe::5) by CH2PR12CA0023.outlook.office365.com
 (2603:10b6:610:57::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 13:09:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH01EPF000BE945.mail.protection.outlook.com (10.167.244.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 13:09:17 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 07:09:15 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 21 Dec 2026 07:09:12 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
Date: Mon, 21 Dec 2026 18:39:04 +0530
Subject: [PATCH 2/2] i3c: dw: discard stale responses left by an abandoned
 transfer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <20261221-msft_tid_crash-v1-2-a1a62a0a3c2d@amd.com>
References: <20261221-msft_tid_crash-v1-0-a1a62a0a3c2d@amd.com>
In-Reply-To: <20261221-msft_tid_crash-v1-0-a1a62a0a3c2d@amd.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>
CC: <linux-i3c@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>, Maoyi Xie <maoyixie.tju@gmail.com>, Vitor Soares
	<vitor.soares@synopsys.com>, <meaganlloyd@linux.microsoft.com>,
	<git@amd.com>, Shubham Patil <shubhamsanjay.patil@amd.com>
X-Mailer: b4 0.14.2
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE945:EE_|DS7PR12MB6168:EE_
X-MS-Office365-Filtering-Correlation-Id: 7cf2a2e9-094b-46b2-c260-08df5f639eb2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|11063799006|3023799007|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261009221727099003|261021123027099003|261021121427099003|261009221227099003|261009223027099003|261009223327099003|261009220027099003|261022105027099003|261022075727099003|261022113327099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: cPvl17314F9hDWP7kjmiJWnsnbk0dOZmd4nfvGFI3BjWyrQt61LAdkxYBDH5HwGXI9bvFD8TQlI0oVZQts9zmnC4O22mc+7n3fofREKjCNWhkzn2IkPOMJGZyQ1f5rVXZB8MUytjxLB6DuG9FjU4Seh1qabXMy4r/nDbe4SFScaAwX6alwRAOmmVrQkgxjEX3oijzBvUVNO9/STP2zf7j1PUZdWS2qn6KpKK1Yj2nHvmmM6lz5v9LudVPlm0KTYPfqzEhSHCdcUSG9KN14WebCAG38x/bjBynqtv2FA/z9y+4n801OAZoJGoIq+UnutA+f0DuzM6OV4NJEbXkePxHKOHr1rAUi1kA7x/VOoyiT1lE4KMCg0GuTBnK7nveks/bC7fiwNUKaLlh3d3uzKFFalup3V9zyMZLhXRgtrbPHy3WS6XsOTZviXBhZIbIpgWqjY7s24G9ZSxuxNGUs06o5uwvonf2gjfieU+KvPlxYgHpC5V5a6x4pCzjXmnVOfyZk4Kh7fZqGldWQrZxJyKMrIZ3giDW4KMxyrGWI+C6ytiwRAv1z64UHdjqB+/41ydtOmydzcGTkCxN3Pm74FYhe/umoiTlLOzu4CZgnBVDy3StPs3VU1HE7akS5rHAHu/ghjenj0pOdyLkTfmdgOivoqtYbMQUn0zvAa98+Co9ygr0U6LeObQ3s6ahX/l+u00AGPzlamWOhYf0rF1s4d6jA==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(3023799007)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261009221727099003)(261021123027099003)(261021121427099003)(261009221227099003)(261009223027099003)(261009223327099003)(261009220027099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: h+IaZEIdkXJDqhcPD8C3FMPkUpnAleFsgYnQWZKy8YxzCaRzZ9BtiJzDf1hlXQPibA7YTGF3UZqa3EgUeEbT3eQMTi7ljtbveixemXRoLr3vy8ICmrx39eXl0RaKDgOHGugZ48jc6P493UFY1pp26T7/El7U/HObbpMATs9wJrJO/hHZy+8x/vepW2+pkNEgH3rAqWPfKawFy+EUcduCx5hO8qHXMujaFngiX6nvOdKWHchKb7ugJHik5qieYdOzltJyEiD4NiPPGVbvChF0wU8QCXu2GNVmU5SG77y6H38k4Z+h/Sne1eJq7U5ijrfjMWWvneFQUZmtdY87iVag1MmQJdi+AV0eJ4ijlw/rEH/UIKlVovnMFtwV0cwSMiimG9LspcvEw2umNGW+LL37HzfXkq/QtIjIrJCuApaMmUOpbiJpK4fMwcFEmvlRCXJu
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:09:17.8549
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7cf2a2e9-094b-46b2-c260-08df5f639eb2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE945.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6168
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_050929_420783_AF7CC028 
X-CRM114-Status: GOOD (  17.33  )
X-Spam-Score: -3.0 (---)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a transfer times out, dw_i3c_master_dequeue_xfer_locked() resets
the command and response queues. A command that the controller has
already fetched can still complete afterwards and queue its response.
The driver then applies that stale response's TID, length and error
status to a command of the next transfer.

Use dw_i3c_master_drain_resp_queue() before submitting new commands
to discard responses already in the queue. Drain their associated
RX payloads so subsequent reads start at the correct FIFO position.

A late response can also arrive when no transfer is running. The
response-ready interrupt can then fire, but
dw_i3c_master_end_xfer_locked() returns early without reading the
response. The response stays in the queue, the interrupt stays
asserted, and the handler runs in a loop. Drain the response queue in
this case too.

The interrupt error path resumes the controller after resetting the
queues, but the timeout path can leave a halted controller waiting
for a resume. Move the DEV_CTRL_RESUME write into
dw_i3c_master_dequeue_xfer_locked() so both paths resume the
controller after the reset.

Fixes: 1dd728f5d4d4 ("i3c: master: Add driver for Synopsys DesignWare IP")
Cc: stable@vger.kernel.org
Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
---
 drivers/i3c/master/dw-i3c-master.c | 37 ++++++++++++++++++++++++++++++++-----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
index 44249489bc0e9e721d6d9735ba20e11d3c26fadc..048c43e6d77601e8602357a371c22626eb935c48 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -410,6 +410,29 @@ dw_i3c_master_alloc_xfer(struct dw_i3c_master *master, unsigned int ncmds)
 	return xfer;
 }
 
+static void dw_i3c_master_drain_resp_queue(struct dw_i3c_master *master)
+{
+	u32 nresp;
+
+	nresp = QUEUE_STATUS_LEVEL_RESP(readl(master->regs +
+					      QUEUE_STATUS_LEVEL));
+	if (!nresp)
+		return;
+
+	dev_warn_ratelimited(&master->base.dev,
+			     "discarding %u stale response(s) left by an earlier transfer\n",
+			     nresp);
+
+	while (nresp--) {
+		u32 resp = readl(master->regs + RESPONSE_QUEUE_PORT);
+
+		if (RESPONSE_PORT_DATA_LEN(resp) &&
+		    !RESPONSE_PORT_ERR_STATUS(resp))
+			dw_i3c_master_drain_rx_fifo(master,
+						    RESPONSE_PORT_DATA_LEN(resp));
+	}
+}
+
 static void dw_i3c_master_start_xfer_locked(struct dw_i3c_master *master)
 {
 	struct dw_i3c_xfer *xfer = master->xferqueue.cur;
@@ -419,6 +442,8 @@ static void dw_i3c_master_start_xfer_locked(struct dw_i3c_master *master)
 	if (!xfer)
 		return;
 
+	dw_i3c_master_drain_resp_queue(master);
+
 	for (i = 0; i < xfer->ncmds; i++) {
 		struct dw_i3c_cmd *cmd = &xfer->cmds[i];
 
@@ -465,6 +490,9 @@ static void dw_i3c_master_dequeue_xfer_locked(struct dw_i3c_master *master,
 
 		readl_poll_timeout_atomic(master->regs + RESET_CTRL, status,
 					  !status, 10, 1000000);
+
+		writel(readl(master->regs + DEVICE_CTRL) | DEV_CTRL_RESUME,
+		       master->regs + DEVICE_CTRL);
 	} else {
 		list_del_init(&xfer->node);
 	}
@@ -483,8 +511,10 @@ static void dw_i3c_master_end_xfer_locked(struct dw_i3c_master *master, u32 isr)
 	int i, ret = 0;
 	u32 nresp;
 
-	if (!xfer)
+	if (!xfer) {
+		dw_i3c_master_drain_resp_queue(master);
 		return;
+	}
 
 	nresp = readl(master->regs + QUEUE_STATUS_LEVEL);
 	nresp = QUEUE_STATUS_LEVEL_RESP(nresp);
@@ -554,11 +584,8 @@ static void dw_i3c_master_end_xfer_locked(struct dw_i3c_master *master, u32 isr)
 	xfer->ret = ret;
 	complete(&xfer->comp);
 
-	if (ret < 0) {
+	if (ret < 0)
 		dw_i3c_master_dequeue_xfer_locked(master, xfer);
-		writel(readl(master->regs + DEVICE_CTRL) | DEV_CTRL_RESUME,
-		       master->regs + DEVICE_CTRL);
-	}
 
 	xfer = list_first_entry_or_null(&master->xferqueue.list,
 					struct dw_i3c_xfer,

-- 
2.34.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

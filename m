Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9143E606A33A
	for <linux-i3c@archiver.kernel.org>; Mon, 21 Dec 2026 13:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rVqVMGKV;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UfkK+Bog
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References:Message-ID
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IQ046M/0yY2S2hNEDuUad3Cs+dpTeVEKSPrr9iW2cio=; b=rVqVMGKVaLNi9TIlg64E9D7YNW
	en5luy4nJ2UBMpQcfzFBT5f88Q0xUlpkqizxct+krU/vmmPMDFXk5oOmDLp5IRmzBhfO4QuSBrHlR
	mtbiANhcFIjmCgu3QTp64arplzEPoI2lcyC4EU2kG7ccWD2M2skZjWP7aTibZsxAcjb2LAjQMQ5N/
	1dhyti1mHgXyBsY5a+3V0sZ+kmp1/ruHLgDaXGsDVcxDfNulr+ODhbgqZzw0AuSpN/3nb4CTAz/Q7
	K3skNis5XSisDRPR6GDQVG+E+e4BD4BLa78mzfFZmociKZbuvlRogYn/6StVBXwiPz3pY3/nwyJoO
	h2e1q0mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd8q-000000083mo-1O85;
	Mon, 21 Dec 2026 13:09:28 +0000
Received: from mail-westus3azlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c107::3] helo=PH0PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd8o-000000083lm-2EPK
	for linux-i3c@lists.infradead.org;
	Mon, 21 Dec 2026 13:09:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SJJZ57z+x5LMRZzEFDeFpfIXkm0vRd5L3zZexCY3Stlypcc+VrNNHf+A9VWG9dhS3FzBWPZYBfcyTi+jmm+T46R4yD24ER+TW9UCS4w4463VOAHxB/gV6CMgikIAzS8s77kgrt5H5AnYHm3kJa/M8opo3BA1QD03bOvMyihyPGrIb0LmXs9BEBL+O2bIj2qyIVxGHTZhDnbs2LMTukeHygIL4/kaQG9W3lgLtcRCJqJXdi4kWRk2gfH/77DEJkflB/dZTN6PyilL+4CRMCknDYTn3sYZDaWRpnwaRpH4mwyMcPo1UYPTZif6NywuYinUxuD4mBKIP3jUfnqkgEpWgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yeI3CU6JzIPbHCJQ28gMQeTOSAlLm5fvWBrpag7n0+U=;
 b=Px5vFCEGptKpLzscMBxeVJlL4ovlKgP7CvGepdAHClwOynsUFzSUPM3NZIVuNG1n3W59/3/0S1xyYywV3gJyN13WnKWZ11m2Hpu0A0xNg7Al8iE3u7D2DbsPkOSPH+24dN1/fGt0KHbF0ymWiGGedzU9tPeG6/SuMGnipp0yo3NrIfjzMSkKIpCEtOK3NQmfiAtMZCgTUWsjEHru5XQHfQRkN+t6/4qFN1DJd65Z12GmX0b6gxsD4zIUXrC54VCxoQXCQCw3JpT4yILxMOetre3k8edhprr2Jb0t+qdu6EwbGp2Uqn87Bz14yX+Rz0vND4ydfHRFhvbuvRBL+YwVDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nxp.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yeI3CU6JzIPbHCJQ28gMQeTOSAlLm5fvWBrpag7n0+U=;
 b=UfkK+BogYEI5DcIJPiVmvkI9WYWI5lcheN3Wd+MTGm44IUURf1fQ45F55AUja7bgfsO5OuQTXKo5TwT5m18duBiZjjDr+J1eOZDHVzWUJFN6T5NvThKHgIAZwJRuJ0hqZdLevfZtDm1ZHMoM9vsOozFfnqCdkjBJAf2KwRbAWAo=
Received: from CH2PR16CA0014.namprd16.prod.outlook.com (2603:10b6:610:50::24)
 by DM4PR12MB6495.namprd12.prod.outlook.com (2603:10b6:8:bc::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 13:09:17 +0000
Received: from CH01EPF000BE944.namprd02.prod.outlook.com
 (2603:10b6:610:50:cafe::4e) by CH2PR16CA0014.outlook.office365.com
 (2603:10b6:610:50::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 13:09:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH01EPF000BE944.mail.protection.outlook.com (10.167.244.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 13:09:16 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 07:09:14 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Mon, 21 Dec
 2026 05:09:12 -0800
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 21 Dec 2026 07:09:09 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
Date: Mon, 21 Dec 2026 18:39:03 +0530
Subject: [PATCH 1/2] i3c: dw: drain RX FIFO data for out-of-range response
 TIDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <20261221-msft_tid_crash-v1-1-a1a62a0a3c2d@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE944:EE_|DM4PR12MB6495:EE_
X-MS-Office365-Filtering-Correlation-Id: 7fd017bc-f104-43f0-b7fd-08df5f639e21
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|36860700016|82310400026|1800799024|23010399003|56012099006|11063799006|6133799003|22082099003|18002099003|261022113327099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261022105027099003|261009220027099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3jTHYkOXy+g0uoBzo7kzTZLpGDGW30frUlBzs4DvP0Aw78S0qwtF4FPgFdjr6eLdJX40gWMgS7CQ0mHF1/+huuG4/Mkqyz9nb8Fwzd4WSKA0/uRt3srmypVT+oaV4ZBzwAppIs+Ejw9fvaW0MpnV3lv6DISMyAA7iw+PLNCHxHMwRJpws1/bAwUVeLymXcWDaTwV66FPJ9XxP6h+NgFfJQd7BTEpF8IbrwsqFcS0KnykhkNFIrgv97w3lxdW70Q9pMwHk0/jeeqd2gwaQFY+b9EKPVyxKy6hVIau0x9FkowhKHWxM6T5OVc5ZAHEK4/2KKM2FPajnYIq/aJNzxiqE6Ura+Xy6KkOX+ujExfKHzXZ4d4IQfz/L20cX8ro41ZSvScZLn94xNsKMyj7+ZZQcjzrsz7Mv2zQD/LbGI8P33nrADl1poXsKUuGz80ZxY5R2GYWTu2zjvd2tfyRKReNvuCkMZ6jRXl8RXYrCZechYc08WhRxbvVIMhZj2DY6gdz+QZ6z7aIs+15rfae8YTIc6Xb6w2jCg67Iors86Pwm5IsFHQL8w5Y3E1NV9TbL9fG3uKIaV5l7Hl4V0ntrybqVp9pY6+1rBVSLLDGG8eRw82KVtoT9avp973zDUZ6NjN9PdoyiyVaxoF4Y8C11rZIs3X5AZezznr8l52mQZOQPEErGvccq/6zQJ8NaFRfI5f3nRDf2VBaEh80wNF+yulwFA==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261022113327099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009220027099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: esbDvmY630hDJkHRad+N3nOQ8FnzzUJnygl+WNA5m8xcxCOK0E2l4ItQB9E3mLgSY1P7TI+8N9pM01D0xL1c2OCIMgUv5qnrd+Hz1uaM1V2+rQveLS+rpuMIi/jbh0b6WWdGcYJ0igFdwfQgbhPOAh2NQ8EfkzPsrAmeOhDm0NMwAYTZQF1YqE1e7kz67KCDKtQ2VK+LxRkgCUYFGcxNTzvEmo5NwfBwBDx6vc+ZvB4Pk+buJOHItFSFWslEDFHQ4vROMRst6o9/ax85j6/Au08s5MKXK6EIkeeqmrSrxv8fXqWyuRYNysrsIVZED3e4IRCwG3lDzn4BDybUe4O4c/NAT1llzcTSYBJ0idrfNv/iiYWGTYgTvHJWowH4EgwMsuwtZeLUmmNhKX8GKx23w0owTZRm4QAcXLvlCED5VkKtPPNrwsAMon8hbNs5Z17Z
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:09:16.8715
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fd017bc-f104-43f0-b7fd-08df5f639e21
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE944.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6495
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_050926_579828_36432F79 
X-CRM114-Status: GOOD (  14.00  )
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

When a response has a TID outside the current transfer's command
array, dw_i3c_master_end_xfer_locked() skips the response. If the
response carries data, its payload remains at the head of the RX FIFO.
A later valid response in the same batch can then read those bytes
before the error path resets the FIFO.

Discard the payload of an out-of-range response when it reports a
nonzero length and no hardware error. Keep the RX FIFO aligned for
subsequent responses and retain the existing transfer error handling.

Fixes: c117307d6000 ("i3c: dw: check the response TID against the command count")
Cc: stable@vger.kernel.org
Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
---
 drivers/i3c/master/dw-i3c-master.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
index 9e65268948af797134bd3e2b7f0f6c2183131af8..44249489bc0e9e721d6d9735ba20e11d3c26fadc 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -378,6 +378,16 @@ static void dw_i3c_master_read_rx_fifo(struct dw_i3c_master *master,
 	i3c_readl_fifo(master->regs + RX_TX_DATA_PORT, bytes, nbytes);
 }
 
+static void dw_i3c_master_drain_rx_fifo(struct dw_i3c_master *master,
+					int nbytes)
+{
+	int nwords = DIV_ROUND_UP(nbytes, 4);
+	int i;
+
+	for (i = 0; i < nwords; i++)
+		readl(master->regs + RX_TX_DATA_PORT);
+}
+
 static void dw_i3c_master_read_ibi_fifo(struct dw_i3c_master *master,
 					u8 *bytes, int nbytes)
 {
@@ -482,21 +492,28 @@ static void dw_i3c_master_end_xfer_locked(struct dw_i3c_master *master, u32 isr)
 	for (i = 0; i < nresp; i++) {
 		struct dw_i3c_cmd *cmd;
 		u32 resp, tid, len;
+		u8 error;
 
 		resp = readl(master->regs + RESPONSE_QUEUE_PORT);
 
 		tid = RESPONSE_PORT_TID(resp);
+		len = RESPONSE_PORT_DATA_LEN(resp);
+		error = RESPONSE_PORT_ERR_STATUS(resp);
+
 		if (tid >= xfer->ncmds) {
-			dev_err_ratelimited(&master->base.dev,
-					    "response tid=%u, ncmds=%u\n",
-					    tid, xfer->ncmds);
+			dev_warn_ratelimited(&master->base.dev,
+					     "discarding response for TID %u, transfer has %u command(s)\n",
+					     tid, xfer->ncmds);
+
+			if (len && !error)
+				dw_i3c_master_drain_rx_fifo(master, len);
+
 			ret = -EIO;
 			continue;
 		}
 
 		cmd = &xfer->cmds[tid];
-		len = RESPONSE_PORT_DATA_LEN(resp);
-		cmd->error = RESPONSE_PORT_ERR_STATUS(resp);
+		cmd->error = error;
 		if (len && !cmd->error && (!cmd->rx_buf || len > cmd->rx_len)) {
 			dev_err_ratelimited(&master->base.dev,
 					    "response len=%u, rx_len=%u\n",

-- 
2.34.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

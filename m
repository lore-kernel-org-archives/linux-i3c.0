Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322E5606A689
	for <linux-i3c@archiver.kernel.org>; Thu, 31 Dec 2026 06:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JmFaQ0Gc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UIVC/O+S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References:Message-ID
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w9HCr8dN8hWGLG8uBlyur7gxSJlG04jqfrFV/tSc4hE=; b=JmFaQ0GcEDG9x2dhFvYyvwssgc
	cfE1B5X5VWsJgzk0AvIsnL22/UrZJfcvxEl6mzC7L4/+gut5rm2Hnq7hEnLoNE5qbRyQsw/pzEDRF
	C3pNHJFugOd837EhljglMYmWeBPTTLR8z2DRyvtu/ggfTxY0F2wdgb0LIDZIrPOnDAXBBqs9wma2X
	uM/tuFXlVFjnEos2ZPgLX22LLX8VLp2EKJLHnJhu2FxnNR+J0MptbRxYUDt3dpoocO1Q1y2mMojyU
	N+l302L96ZjJ6VGqNko/Qr6xvIIkdRMrTnl+Q5gifiIsRkQ0LNR9URPJK9iDa/6b/yV5V7RwCPlIl
	ahp7OUxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj9H2-00000006wHb-3xnR;
	Thu, 31 Dec 2026 06:04:28 +0000
Received: from mail-southcentralusazlp170130001.outbound.protection.outlook.com ([2a01:111:f403:c10c::1] helo=SA9PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj9Gz-00000006wGj-2sMJ
	for linux-i3c@lists.infradead.org;
	Thu, 31 Dec 2026 06:04:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NLwOkxIviQaq72XY4VNWP9espfOzVEiN0eDrym8/s/Ya/ZlyaMxFkFSUreOb0L2bhmDk11X0BiwWp5vub1iq3bTOgjXQHcsJK/cya/gZfym0lqTaDPlIO0t/4PBPan01NO+X2FO2aVyuMeUUbhFxcFvkZptA7ORnC1fT9IgBi7X0gK70e9ZGNHZV+aUuUOLXwJDWHW0eqA9tE9uJRtalknjfFZ5WRUABN2fGtE5N8tmhMboJw2SxcfRQgy6bjzBPKqs7hMX7RL67UgTosyoACVO8uFFbxCCu9UFZJbAhh8Z1ayrb0erm+zj6dyy0y0R/wvDwSrtRFgcQgZ3ahfHS5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PzUmNLSdO/+Y5iF/3bXG7uk0xxC9wdYY+pWjDCQ+D3c=;
 b=qUJH5cGBeAtvmEY/k5FH+rvqLs0QO5r4uKLDDJXCFX0lr9R8vzRZfIZTFI2TuL/kwREPW9Xb9Qm1NK0HurS+s/lIDNdoXdcpHeTdkM7Yi7JvPT3lk+fIyv0p18VyrsQse6uk4jfUEuwj2OLsaRb/zrPh7F+1MestnGXwU4zKGxA9R4NQMYGEt2v/1zfPfDtsOXXGHCzH0Lt8s49JqjXmaLkqHkdnEtegCsEh3I176j05S/BSO06YpswZHSxGLxZZBdKz1LRWvXUTxj1VRjGjOR+obasyedA/5h7KGZUTQh+L9N3CWJSOHn1uhvI6XfkBr8SH9Potcc/OrSi1LF2GCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nxp.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PzUmNLSdO/+Y5iF/3bXG7uk0xxC9wdYY+pWjDCQ+D3c=;
 b=UIVC/O+SiRMZ7VbOwTJ08I3tEgJFhOgdBxHUsl3XwCvvYDSxwyTzs2USKqUl6JDS8LkrQR2fGMHxT+Ozz5dr7dFybUpOu4vr3t1hExIUi4fgNpkHA9jsPnYO3GDAu0mElRUUQbb+Ax5bggHwO5iOiUMbKKb0YlQERTfFW0zXgcM=
Received: from BN9PR03CA0145.namprd03.prod.outlook.com (2603:10b6:408:fe::30)
 by CH8PR12MB9839.namprd12.prod.outlook.com (2603:10b6:610:274::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 06:04:17 +0000
Received: from BN3PEPF00022BD8.namprd03.prod.outlook.com
 (2603:10b6:408:fe:cafe::11) by BN9PR03CA0145.outlook.office365.com
 (2603:10b6:408:fe::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Thu, 31
 Dec 2026 06:04:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN3PEPF00022BD8.mail.protection.outlook.com (10.167.248.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 06:04:17 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 31 Dec
 2026 00:04:13 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 31 Dec 2026 00:04:11 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
Date: Thu, 31 Dec 2026 11:34:04 +0530
Subject: [PATCH v2 1/2] i3c: dw: abort transfers on out-of-range response
 TIDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <20261231-msft_tid_crash-v2-1-4c8d21d81b7d@amd.com>
References: <20261231-msft_tid_crash-v2-0-4c8d21d81b7d@amd.com>
In-Reply-To: <20261231-msft_tid_crash-v2-0-4c8d21d81b7d@amd.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>
CC: <linux-i3c@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>, Maoyi Xie <maoyixie.tju@gmail.com>,
	<meaganlloyd@linux.microsoft.com>, <git@amd.com>, Shubham Patil
	<shubhamsanjay.patil@amd.com>
X-Mailer: b4 0.14.2
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD8:EE_|CH8PR12MB9839:EE_
X-MS-Office365-Filtering-Correlation-Id: 32c164a6-36b1-41b5-7abb-08df6703e756
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|376014|261223233116899003|82310400026|1800799024|22082099003|18002099003|10067099003|261026140227099003|261021121427099003|261022105027099003|261021123027099003|261009220027099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261028144727099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: k70BuslPtzzzJmdeMMLHSdkaWCWBCBKrJAn7CFtlsV0jSZ1H0Mvxdk5WjREr1T209K8akic4nPHMXGoGtFKX6xIvqC2kH/Wk+G4DBRBjfLxkhzwEfy+vlNjY1UoeZUsq/n0df8On8nVveXdWAjCycSGCVdonx2j0E1SBsXB7IRyG474D9K/CwPtNGIQmIPpRiPHyjtISESB4a087HWfAWRYZoVKgDI653QgSB3kuM5Q0gDQHn6hedWSHcE+iZBYENtlJo1xcvae3rqRodmirWYS/aY7TqQIYq7eh5+bDpqXck2Sr/+3d4dOh9SEWJKtRVTO//UZp2uQT1Lz1mkTZjcU2iE380iqW6kUMQrwH0acU/tjZv7CIDE+w1QS6L27q+uaXkXhm81JTYHifqxBcwUL53xIoDrGNdIggRncRYQwEDnZOfC5r0dhM4qOwJHSKYBd3E6JqB+NMEf+jjF1TS7dPlHHv4rnqr3Sq36/MPv9J45ivhwI5VvcrnxIpdlOBuwcMZ5h/ebxSJzrq9S4tSQooFP/uJSysTy2BFr7jzx6MUbMY9GcV/A7W5Pe1fFhPAFskE/HqaPYefSuDhm894wkxunOBvgF9mmhbB5D9swizYFf4vFRTKUrpIk0jN1DFxW7WVX+SZL3oO9ldqLMF/GNgQRtsFJfoN+uLkjHCbDbzUjMJSbO7Zy5WumlxpxHqUXsKwF38R0zl1T1RGUH7Eg==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(261223233116899003)(82310400026)(1800799024)(22082099003)(18002099003)(10067099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261009220027099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ve9FqTdHg/1mz/hPbQdv0SO5gmJkA2EQtJINWya470ry710vkuw142eXwfqLPb7lljdhB8oGbMQy3buwPC6BSv25bb7OvZXPtNSDMENc45ZalUX55mydG6pHCoKM01/UrEp7A/rAAXLqRfBDJUda7XMKhTpH3Zcap90EGY0SawGMR0PRlPoJ4ThS2aLLybq7nWKfqtBoaNJ1YGFFzAsqJ9Ti2Th65HM5NSeU2+J+Xok9NScgvhrPmfH28uKX38khPSLse0qaKBRJB5Lbxklb0+/hBKpqEFBY7oofLL4POOvI20CupOWe3M+NyT88JE9rHHaNWu1K8hRasACAkm2hcBgsO+jxVg0clLKJxgVizybTYbUWl4PXvUO4+whb8xlUN83KPPHbruwCPiHCSqbcc0rjtzb/h3+Xp5RUT9yVGyMS79buLU0nvT0t/wCBSZbp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 06:04:17.3255
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 32c164a6-36b1-41b5-7abb-08df6703e756
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BD8.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9839
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_220425_729851_B2F0E5A8 
X-CRM114-Status: GOOD (  12.22  )
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Stop processing the response queue when an out-of-range TID is found.
The existing error path resets the RX FIFO and response queue before
starting the next transfer.

Fixes: c117307d6000 ("i3c: dw: check the response TID against the command count")
Cc: stable@vger.kernel.org
Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
---
 drivers/i3c/master/dw-i3c-master.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
index 9e65268948af797134bd3e2b7f0f6c2183131af8..3904e7824efd29240d8fa3b0ca2296cea400c8f3 100644
--- a/drivers/i3c/master/dw-i3c-master.c
+++ b/drivers/i3c/master/dw-i3c-master.c
@@ -491,7 +491,7 @@ static void dw_i3c_master_end_xfer_locked(struct dw_i3c_master *master, u32 isr)
 					    "response tid=%u, ncmds=%u\n",
 					    tid, xfer->ncmds);
 			ret = -EIO;
-			continue;
+			break;
 		}
 
 		cmd = &xfer->cmds[tid];

-- 
2.34.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

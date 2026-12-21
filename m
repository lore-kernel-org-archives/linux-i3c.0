Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8719D606A337
	for <linux-i3c@archiver.kernel.org>; Mon, 21 Dec 2026 13:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YC1E9Hoo;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bjGGLwFH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:CC:To:MIME-Version:Message-ID:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YBpx4P0ICB3w9Vo0dHkvB4eg0KL0eEorIH/7CwvUVUY=; b=YC1E9Hoohw1SBS5HyYqzXFjcaM
	CAE3C1rFa8IomxCvcESiljzUXF9rMncUqJmWd4Cot/s+lQ+TYfBHonbFqikalsRlv+ckodrFMn52W
	PAju7c1zZq55G99+kl1YbpWQamPkjspkqhKt9SwKF4ujf6MK7vZklfMmFk0MVuRgl3ParZaMcMbtF
	eYMGrc2u+YNx/6De3BCCLGF8Gx0cUsNRayxwA41ZxrNorPUIeFgvh5zViqsCl6c3Y8IAq0ql6z9aW
	UaIcXHbq21H7oFvYq8AK/0w3yrismRVptxWd4SWGdaHj/XILT7nEHM0hVr6KKGxT5o4AhhcAMOQMR
	PLgCfAtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd8o-000000083lp-164g;
	Mon, 21 Dec 2026 13:09:26 +0000
Received: from mail-eastus2azlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c110::1] helo=BN1PR04CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd8j-000000083l6-3qtA
	for linux-i3c@lists.infradead.org;
	Mon, 21 Dec 2026 13:09:24 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ABKUOZztXrUhHw+9x8UIMKlKnPoyOhkfPGh8urqIkZ7J9ucx2ZLTN3N+XDY/C9GaixT7K76p+B/qRiWhXqVBa28eElm4Y0eL/Drxi1CukxuxT3qnhirpa7ztNPAc7ix3IQiTwqTIL8mipBwTrYh8MG1PmfgNhhM9F3LaBk49VyAElyXba+6qaAaxmKB4YhVAWLm2bUf3b8JFmezES5akRsYxu2cy1mwBCpzD4WUWeYsmJH4bivQItYxD6rCzmpmWDO039hvaNNtNRz0ZklqddslwfWHlh4sBLfp1RSxpR00hGJ7EYXra4ogpZonBjHgcpwzonfuTV+XZo/nTlvco9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cmi3u2fruxG+4TWTxcTSuk167TSW7sVW7dDKl1aYGCA=;
 b=y+Kyk+OU/XryzS5RghfxTcmQbzubZiE0+3pLFqvqme9Z5TBcCCLrnsXuCOaIofg2VCX7xP71nd9cVG2CEUQIkl1Qgj91rh2u78jYxwr/9vVo6L0trjtpFKIQLYWbh29Mc7UlfJGbRgD7j5UzKQCE/WjVyjdaxMYaKMcr4589AtkyDLjrNim/OVBEZtVfyw0v5zxSV8JeNSBJEC8dBRYVpjaAPJ119SZJMuoMp88Amrj/+W5RZ3xq0/tLVYzEvV3HQ8UQk8zYg5CgMAqVRz9QSoUUUyG48FzOxgFoBl6k/CVtUHwx2JV7fx9Ws1E+1E8+FgEhf1Z4AuyAqg+nmiW+jA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nxp.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cmi3u2fruxG+4TWTxcTSuk167TSW7sVW7dDKl1aYGCA=;
 b=bjGGLwFHrxHcvT53v7PQEsjejJvLETNtdrADWP/bCcxtzOSsQRDIdUtf8isxKKLl+JkSkO2WVAdhXS14i6rDQH8mcGh6XwY/h4oocMf5fUQKQX0KvTEb5pPV2A2L1HcHxVIG3P1h9koIp0u2xYukE9Q3n32kTDHXLbZ2CYAsvf0=
Received: from CH5PR02CA0022.namprd02.prod.outlook.com (2603:10b6:610:1ed::8)
 by CY8PR12MB8411.namprd12.prod.outlook.com (2603:10b6:930:6e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 13:09:15 +0000
Received: from CH2PEPF000166C9.namprd04.prod.outlook.com
 (2603:10b6:610:1ed:cafe::39) by CH5PR02CA0022.outlook.office365.com
 (2603:10b6:610:1ed::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 13:09:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH2PEPF000166C9.mail.protection.outlook.com (10.167.244.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 13:09:15 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 07:09:11 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Mon, 21 Dec
 2026 05:09:09 -0800
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 21 Dec 2026 07:09:06 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
Subject: [PATCH 0/2] i3c: dw: handle responses that do not belong to the
 current transfer
Date: Mon, 21 Dec 2026 18:39:02 +0530
Message-ID: <20261221-msft_tid_crash-v1-0-a1a62a0a3c2d@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAO4kKWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3dzitJL4ksyU+OSixOIMXVMzixSLVJOkZINkMyWgpoKi1LTMCrC
 B0bG1tQCmGyJWYAAAAA==
X-Change-ID: 20261216-msft_tid_crash-568d8e4bc0c6
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>
CC: <linux-i3c@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>, Maoyi Xie <maoyixie.tju@gmail.com>, Vitor Soares
	<vitor.soares@synopsys.com>, <meaganlloyd@linux.microsoft.com>,
	<git@amd.com>, Shubham Patil <shubhamsanjay.patil@amd.com>
X-Mailer: b4 0.14.2
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C9:EE_|CY8PR12MB8411:EE_
X-MS-Office365-Filtering-Correlation-Id: 9dfea565-ae74-4b6a-a866-08df5f639d31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|11063799006|18002099003|261102123227099003|261026121527099003|261028144727099003|261021123027099003|261009221727099003|261009223027099003|261022105027099003|261021121427099003|261009220027099003|261009221227099003|261009223327099003|10067099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: rCXFQ30XnjAmhGOpD1gEEkVuVSNZe9wMDMT1wi8wc8UvV5MISmIbthWXVZSqPV+8XMoDJQ8Z3o0JEieIROz69dXdsw42158kdxBiQJrO0hCCr1Oz46g7C/rOQVaetM/aMGNINEmwDETa3FMKvbvbM9TOIEtuZk5yDzX5ugmgixnxONa8jv5SmTGfBEnOrUsg0bXf+m3GsbjYUa8A7y7BOF5oy5gvyhks2gtDMLo9rByBi0Z9aFXtdy84o4MX0uI1iRJtEkzt1uqxLYpdWQP+dxJ1UKbXch3QtIQs4BfSWaqlpuP2LP4y41IY0h5VRVMRTHCETp9rjLJcfvU19dtUMhnbqf5Pc9vhCUGQ43Lohf7gfi+DmJQR7Oa+WLL5tjOwNmkOJ3qvLwUIGXBtZRTURMP4YTTWMljtD7gTqTN+DW0nFb6YgHlk1xykn1lT5hRwivs6yjKh2P5ixOLkajbd7cefMItIXV9GPGtCxtMH6i9HzcH+bhGxB6u48fsecERiFMc9GAbIPnMr8WAxgYbXVfH26ZXxy5tCM+nVeR82LBH9CpqpReImhtMVv6/wUmImM2L7bdG//qp+M3Qd9S3/qMJ53H5jvpgis6XE+H2s8M1YrpU2RT5Muv+qBcpNQjgnLWICIxb+6BT0mvK0JTg+pg==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261009221727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261009220027099003)(261009221227099003)(261009223327099003)(10067099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vNeotA+aJSsXAQ6+XtskOMvJz9Ce0fWrZSaFUZNE4wV1Kl5Ku5FeVAp/HXFNeerY7EbNVOPGbttIFpL14jgIoWdqw/T5FDQjiJmH3XmNe8/8+zS+Ys/nLbd8gm2vpVogH7Q5chXa5LQL/tWrR2G8t8xTwkq5VPEFYhlTyVD7NNP2qGe3GnbDm4XSMj1R/vQlWTB+PkSzbt0+fI/t2d3ga5bxxUtnlkhHH9kJdYqGcd0upfoKB7CcupnUY+P6xhF0A6vTloNux6V2oxbbkwpuJG10M8YTHf8CUjAXoOJY8Y42y7nKyMru8fh2Tn82NlmKz7pGgD0wvfFsPw1F/Eb4a6lIXEtOQ63Gc+/Bn8xIDplTLY5IxoEkLDwa5XasbTjpfw0ahnBvgK7z9yI/nlBQlQEmL2mAeztvPovW6mtzTq78+2xwKFu8sR+G1OtIJlml
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:09:15.3263
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9dfea565-ae74-4b6a-a866-08df5f639d31
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166C9.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8411
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_050922_226165_E9CB80F7 
X-CRM114-Status: GOOD (  10.47  )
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

The DesignWare I3C master driver uses the TID of each response to find
the command it belongs to. A transfer abandoned by the timeout path can
leave a response behind, and the driver then handles that response as
part of a later transfer. On an affected system this caused an
out-of-bounds access in the interrupt handler.

Maoyi Xie's recent fixes reject responses with an out-of-range TID or
length. This series builds on commit c117307d6000 ("i3c: dw: check the
response TID against the command count") [1] and commit 054cf01295ea
("i3c: dw: check the response data length against the receive buffer") [2].

Patch 1 discards the RX FIFO data of a rejected out-of-range response,
so the next response in the same batch does not read it as its own.

Patch 2 handles responses left by an abandoned transfer. It discards
responses already queued when a transfer starts, and responses that
arrive while no transfer is running. Without the second part, the
response-ready interrupt stays asserted and the handler runs in a loop.
It also resumes the controller after the queue reset on the timeout
path, as the interrupt error path already does.

[1]
https://lore.kernel.org/all/20261124081839.3890375-1-maoyixie.tju@gmail.com/

[2]
https://lore.kernel.org/all/20261124081839.3890375-2-maoyixie.tju@gmail.com/

To: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: linux-i3c@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Cc: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: Vitor Soares <vitor.soares@synopsys.com>
Cc: meaganlloyd@linux.microsoft.com
Cc: git@amd.com

Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
---
Shubham Patil (2):
      i3c: dw: drain RX FIFO data for out-of-range response TIDs
      i3c: dw: discard stale responses left by an abandoned transfer

 drivers/i3c/master/dw-i3c-master.c | 64 ++++++++++++++++++++++++++++++++------
 1 file changed, 54 insertions(+), 10 deletions(-)
---
base-commit: 4fdd9e7d00509d3916f005f1d465763627a60ec2
change-id: 20261216-msft_tid_crash-568d8e4bc0c6

Best regards,
-- 
Shubham Patil <shubhamsanjay.patil@amd.com>


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

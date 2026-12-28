Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D73F606A683
	for <linux-i3c@archiver.kernel.org>; Mon, 28 Dec 2026 07:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ugsslP8P;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vRr7WPhK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:CC
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=M7WdFDtRxUQIK2ak5L+Ht9blIngB1KDooEUu6mVvgCY=; b=ugsslP8P5KZzckl8Q+FPNrXWgD
	Z+KJmR3SML87I/VPPXSCDdbjFiN4t5aDyagIKUxQhg1Womy84k80gWANNyII7QUa27565S7CsIKzc
	K3X99ByakNUvrC9WczBvaQVD9+D4vCGKZ8ahugQaNbtcixLrwKyrgGEPtNEx4nxW/fHo/xjbZG8XE
	FT4WbHAhw1iDx317uhS3NHdjmycckQR9lk+O/vykODSKs51XcIUeDJrHCxtqhKXlDuBaNolnpSEH2
	02JUz2mcJLjJJ00D2M4FGs7GgsAmehhRPJnMFcNC+6aBnJSED2dvnMRzwrltigMs3r8VtvAZgCZlA
	lW3HQYjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4sn-00000001kbU-3hE2;
	Mon, 28 Dec 2026 07:11:01 +0000
Received: from mail-westcentralusazlp170100016.outbound.protection.outlook.com ([2a01:111:f403:c112::16] helo=CY7PR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4sk-00000001kb2-1AEi
	for linux-i3c@lists.infradead.org;
	Mon, 28 Dec 2026 07:11:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MK+BfxhTNU84T9wY72xKlwUJ6aVlIwrXMvnU7UjikjCcuMlw/HVJx+ynwwtP+4AhEEDq4C0IHKoGAey8EwvHt1qnV0KEiXR/mw0J00knNQKZdWZybxMxOMB9CJdIfxG+G23En8mVtEyE56youtzrcHXce11NXSVhMN8/Zv3WNfGMbQeJ3mxy63JcF8kMNNTR2zP+3slOkV93J9Rt2DwIZSI4Ijy/+9RiB/4buVkBGcljpjBdAILWbs+1fIT20zyHTsjqr3+IVloQ7RjYaR/A5UrX30Rbc3rf3MQXUusYffIZLKHLEZkgsYhVFdVSrnmLcn/suAFf1wsVpacIDIR2hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iTBj+A8nDhFv2xRelqaeH8IPqVO/SY9Pa5cFZjPG+lo=;
 b=MP3Sxu1ZWpand7hn24hDp3iwYBt2c149YjiUT6ZmbhSlvjZLv/hXhAg2ggDkr7sdwo/Jc63OFKoNiKiE7vTdl0p0/oACsxSeeRHeWNaZFYf94ss08thv8lMC0Tb2ICy6GtOHKtthRjPiU4Glq78wf97A+TMxvlz8gI4K5hT+xxKHTNi2PfGA4Rf15Lt86KRNkzFn21aDqL+HLbnSf4BYazGZew6DQUxXdNJ2/HUHgfbeC31vtp0gCZfiqJB61L7cZBKueg9kVlR5EaudCgR+opbV4gVzhpYQS+us/TVv+gjt4o52TS7IyqTi+/AZksSlPlKnQBjFUVEAc9Khrn+zjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iTBj+A8nDhFv2xRelqaeH8IPqVO/SY9Pa5cFZjPG+lo=;
 b=vRr7WPhKM3KhDcXWxl9hcNernOdgPl+eRsRjEllPvClPIyuOasCTAlsYX2IU5PSJ/Jw2sPJ3asBMFSHcr7DKbnp/kmlk6J17zknWteAinzFh3SQx/RZkiqcP3yFnDXaeIlb+RoxXYpbiPeFV/e9/NnFWwYX3a3Ze43vSfP3JhJw=
Received: from BL1PR13CA0300.namprd13.prod.outlook.com (2603:10b6:208:2bc::35)
 by DS5PPF5E0E7945E.namprd12.prod.outlook.com (2603:10b6:f:fc00::650) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 07:10:51 +0000
Received: from IA0PEPF00000038.namprd03.prod.outlook.com
 (2603:10b6:208:2bc:cafe::9b) by BL1PR13CA0300.outlook.office365.com
 (2603:10b6:208:2bc::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend Transport; Mon, 28
 Dec 2026 07:10:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 IA0PEPF00000038.mail.protection.outlook.com (10.167.249.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 07:10:50 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 01:10:50 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 27 Dec
 2026 23:10:49 -0800
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 28 Dec 2026 01:10:47 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>
CC: <linux-i3c@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<michal.simek@amd.com>, <git@amd.com>, Shubham Patil
	<shubhamsanjay.patil@amd.com>
Subject: [PATCH v7 0/3] i3c: master: amd: Add IBI and hot-join support
Date: Mon, 28 Dec 2026 12:40:40 +0530
Message-ID: <20261228071043.864331-1-shubhamsanjay.patil@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000038:EE_|DS5PPF5E0E7945E:EE_
X-MS-Office365-Filtering-Correlation-Id: e9e38952-94e9-48a3-788e-08df64b1b418
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|261223233116899003|82310400026|18002099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022075727099003|261009223027099003|261009221227099003|261022105027099003|261028144727099003|261102123227099003|6133799003|5023799004|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: ih+HIWb1Gq3A8xfPI6WS3fJx/Ki448x4CdxY5ayeuh5ensz7rSx5y1Eh5GgOylz7nkOEJEGQpSQnXmip2KliiLHiBeI0f53qP4weNeK1C29jT1AN/He0RmTZFcgpGZyzFqOKChSE6uzrgoR7TFvEWIemjKSeRANuv0aP2WFA4pvUKkTRUn7d9y/xt/edD9rElCNtLzHtuhq36seLFcnfvxYIovoZMwT9w29v2fq9LWyuTaMGNIuyBEFydG/wkraDfs00nDS63V6kkqwcQTlpQzn3X/dGPEAn1BJyzAEU1JEoy4yZ0pGIWThK0PE5oVA+2IqIMeYalDDqmy6YD/X7vfoIJ+90o7En3nw803lVSgHwlzELOLRKxAgkkqV1smpzMZ4+pGdGYhUjrwUoSO5YURYnG3/ueLGGju0OX8YYtD4Wl3IHDvFvtyGPaxJ2lJKHk0LpGGaNgUJjIV3uLwz63ccwTbZG3KS8VpN//BnM2XDli1xdlNpUL+/U8FAZ4MfKYm9DqZTaDoJ3Y2aADBreQWJ20Vq+ouRP7AEjks6T++8tKPUwwSSIoj7am9sO61/dI6l0me/EMDHFU2/tJ3Bvw+L13OsKDVI/gdcuWZhyhZp60glT8dJ74+vCUidDjBm6+jsJH2Jw/92KJIVUZVLgeg==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(261223233116899003)(82310400026)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261009223027099003)(261009221227099003)(261022105027099003)(261028144727099003)(261102123227099003)(6133799003)(5023799004)(11063799006)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: B0c5nv45+2jos1IPXG1PFdwXUtfRo0HQ4ntanrznCD1NYNOKg8bZwoHyDwYinMwmqfDkF1nQi8F526b1dnNVhNJ3oQDn8prURZbIiKc+IF51pGTg9Ik1hvlnhPWMT+rz/as363WHy2TqHAC0OLAmpNso9cCz0Jc9EXQNSGflMkEpAFwo3xsKMs8tKw4bbn3JvWG9eIeTgQVl0mLy1q2nFl9FndvnwGBNy/ybn853jleWsegr9yxpX7MM1dTTyI+SvVrYUBe+RdhapFBFVvC1BL3313DDHLNrIgTdAM7rQoF4QM3Vxc9CrPiRdeXk3PPFaGBD3mmVBiU4FtiCJ9eurJYXIUKSCsrcj/csFVes5eX06W4B8RdmPg8ltko1ppoWR9j/G17a5gIvZJ0q1whBnuBSyiCTXc6OJ2nL4zoMoJUtrNYSNHq4+uwpwVEIKrMV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 07:10:50.2950
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e9e38952-94e9-48a3-788e-08df64b1b418
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000038.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF5E0E7945E
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_231058_353255_6A97B415 
X-CRM114-Status: GOOD (  12.27  )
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

This series adds In-Band Interrupt (IBI) and Hot-Join support to the AMD
AXI I3C master controller.

The controller interrupt remains optional. IBI and Hot-Join callbacks are
registered only when an IRQ is available, preserving polling operation for
existing configurations without interrupts.

Patch 1 adds IBI reception, per-device slot management and recovery.
Patch 2 serializes DAA FIFO resets with IBI handling.
Patch 3 adds Hot-Join support through i3c_master_queue_hotjoin().
Hot-Join acknowledgment is disabled by default and can be enabled through
the I3C core's sysfs interface.

Changes in v7:
- Split the DAA FIFO reset changes out of the IBI patch into patch 2/3.
- Address Sashiko review comments [1] on IBI response polling, IRQ
  teardown and Hot-Join handling.
- Bound IBI response polling and preserve the latched IBI interrupt
  for responses left in the FIFO after a transfer.
- Enable per-device IBI delivery only after ENEC succeeds, and stop
  local delivery on DISEC failure so the core can drain pending work.
- Detect event capabilities before requesting the optional IRQ, and
  stop the IRQ before unregistering the controller.
- Broadcast ENEC when enabling Hot-Join, and filter stale or masked
  Hot-Join events before queuing DAA.

[1] 
https://sashiko.dev/#/patchset/20261217114818.3323126-1-shubhamsanjay.patil@amd.com?part=1

Link to v6: 
https://lore.kernel.org/linux-i3c/20261217114818.3323126-1-shubhamsanjay.patil@amd.com/

Changes in v6:
- Addressed sashiko review comments [1].
[1]:
 https://sashiko.dev/#/patchset/20261206161251.3043714-1-shubhamsanjay.patil@amd.com?part=1

Link to v5:
https://lore.kernel.org/linux-i3c/20261206161251.3043714-1-shubhamsanjay.patil@amd.com/

Changes in v5:
- Drop the capability-property binding patch; keep interrupts optional.
- Register IBI and Hot-Join callbacks only when an IRQ is available.
- Handle IBI completion on the falling edge and recover from errors.
- Fix IBI enable accounting, early-termination handling and FIFO draining.

Link to v4:
https://lore.kernel.org/all/20260909071340.3649271-1-shubhamsanjay.patil@amd.com/

Changes in v4:
- Patch 1: Restore v2 DT. Keep xlnx,in-band-interrupt-capable and
  xlnx,hot-join-capable in the AMD binding; do not move them into
  i3c.yaml.
- Added Acked-by: Conor Dooley tag.
- Patch 2: Probe "xlnx,in-band-interrupt-capable" again.
- Patch 3: Probe "xlnx,hot-join-capable" again.

Link to v3:
https://lore.kernel.org/all/20260908094257.3196120-1-shubhamsanjay.patil@amd.com/

Changes in v3:
- Patch 1: Move in-band-interrupt-capable and hot-join-capable into
  i3c.yaml and drop the xlnx, prefix. Keep the HJ-depends-on-IBI and
  IBI-requires-interrupts constraints in the AMD binding.
- Patch 2: In xi3c_xfer_resp_available(), read IBI_TARGET_ADDR before
  popping RESP_STATUS_FIFO so a raced IBI is not paired with the next
  address. Call i3c_dev_set_master_data() before publishing the IBI.
- Patch 3: Probe the generic hot-join-capable property.

Link to v2:
https://lore.kernel.org/all/20260824044835.2924141-1-shubhamsanjay.patil@amd.com/

Changes in v2:
- Patch 1: Renamed the properties to "xlnx,in-band-interrupt-capable"
  and "xlnx,hot-join-capable" and expanded their descriptions; expressed
  the interrupt requirement with dependencies: instead of an
  allOf/if-then clause.
- Patch 2: Do not lose an IBI raced with a transfer - the IBI ACK is now
  held off for the duration of a transfer so the target retries, and one
  accepted just before that is delivered through the normal IBI path
  instead of being drained, which could also consume the transfer's read
  data. disable_ibi() returns early on DISEC failure instead of
  disarming and desyncing ibi.enabled_count from the core. Added
  synchronize_irq() before disable_ibi() returns and before free_ibi()
  frees the pool. Reworded commit message accordingly.
- Patch 3: Use the core's i3c_master_queue_hotjoin() instead of a
  private work item, and only queue when the design is hot-join capable;
  the core owns the work and cancels it on unregister. Reworded commit
  message accordingly.

Link to v1:
https://lore.kernel.org/all/20260814115155.3974988-1-shubhamsanjay.patil@amd.com/

Shubham Patil (3):
  i3c: master: amd: Add support for in-band interrupts
  i3c: master: amd: Serialize DAA FIFO resets with IBI handling
  i3c: master: amd: Add hot-join support

 drivers/i3c/master/amd-i3c-master.c | 827 +++++++++++++++++++++++++---
 1 file changed, 755 insertions(+), 72 deletions(-)

-- 
2.34.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

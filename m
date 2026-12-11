Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56F1606A31D
	for <linux-i3c@archiver.kernel.org>; Fri, 11 Dec 2026 19:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pjOIq4TM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=oOgcbiCp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GhNr+25ChflZnP/ftyS3Y/YvpEQO4e4ehF18Efy9o5E=; b=pjOIq4TMKjemSO2c726Fpzlphf
	aKeUV+/buy+ijVuR1ewxsn9bFPvCmNsGfw6FA9JjgOBn1M1BgpXOKpzylXb0cuADgGwKc8Ud7iD/C
	BMOjgPQJYMMEV0NeP7062JeA5oscqta01U4aauK86yNEw2qhu2BuY+83bO8bxbUjLt9QYqJ/uvVQs
	RJAkun3zYcuVE6MIPE78NqeKGEkAnoK9K5P7+sCmc7+7z9ZG6T3rscYd216Wvk0KynvuS9/Rc0Cnw
	FJM1/XjHi0UCcX0XEjl8qALgUOKTZ4MxMjMcXB/4Cg/y08F480qxYzv0qSlgavCAgyJAPePfF7JI9
	SGIrpVYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6W5-00000001qHY-2auj;
	Fri, 11 Dec 2026 19:42:53 +0000
Received: from mail-westeuropeazon11013011.outbound.protection.outlook.com ([52.101.72.11] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6W3-00000001qGm-16zc
	for linux-i3c@lists.infradead.org;
	Fri, 11 Dec 2026 19:42:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o2Qsp2liAd7fajUdoH3+Ige1sZzUFQ8jdshati5XlOtvn4ddJRzuZAYDJYuYEBD4/Id/DMUMhwRWGyqGCRcoylFf2G6rMZr02Uqbs3quAAf/wQsugDdtietdgcbOPoVIz5Am7p3IXaCjdseu3vCxVLqJRywo4CAybp/8GaluxDfR7d9pHA/tcQUO9MQ2TI8KHk9/kqr/o2nC4UWcJ5fA0449yISy2fZsoOhGT1hWiUSWMdTqsU+7qGA2vFS1UshnN0rwN2vbLwp4VnCJ4T+/i6prjc6PI4i7HuOSgN2RWccEEiiMWDNrsHkVzVlB9+SIxFsu1FNRYDZMpqPh/RAaOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kb0TJg46WNk7xpN+vmskNcnr+c+k2it8d8OdFk+48ls=;
 b=oTf1nEZDlr/jbsspL3sW+H80gaW3a+TqO5QHK7sNretWthfgVdfgJ9HaItnu2S31567qLT2MRK2WiGE+PUjsuBABoGpsgKpWmAlDplbwY7lzmTnPTmtrBDa9SjNhuXH1vEmG58BDfl5DkvcCFsFUyEkJpvO1mcSs0z2sUCfVUXqvT35UcDRY84wUBkzb+bOXimBtCKGwE7xbl50kN0jHNSytgQVXV5iOaBniyjpgO6PDi6VfzWd2lUnw0n8cvNO/S4SLmZnA/2D7TTLyBFEeDnobN4VmcLGAiTrR9REeLnApvQoDA3xFRqUJl28VM8K0HuRIqjgUbIDSj8cNFSNgFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kb0TJg46WNk7xpN+vmskNcnr+c+k2it8d8OdFk+48ls=;
 b=oOgcbiCpBRTN8Ds/TsvwAib1FGSz5/SCyDUa789aH3lpHGW0viO5I5YuToNdSK3qwk1zE8W5LqGypYTl3ooAIFzk0ceZ8nJpDDy36l8xmYV0u1aJWr50qZPlXIbqbIKg6QxIrMsY3FNqJApxeAHfj9SNiUe6qoTtMpcxsQnDv71Xy0IXt42bN2W5mwCrjiIrDSt6ui037dwoBYJjoIFSgLHp81bNaOBwTKqctKdEzKmL6e5gY3FC7Ab2VWn7y9GX8lKRJoqP40mLh14rXvZJmxqziKNesRmQW6p3h+G0vZ1+tRBmLSoWo/Uhb92R3SnuNfMiKZdOLMZJbQtkqta8VQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by CPJPR04MB036028.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 19:42:46 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 19:42:46 +0000
Date: Fri, 11 Dec 2026 14:42:40 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	linux-i3c@lists.infradead.org
Subject: Re: [PATCH 2/2] i3c: mipi-i3c-hci: check the response data length in
 PIO mode
Message-ID: <axxSMKLApQHGPYdC@lizhi-Precision-Tower-5810>
References: <20261210-mipi-i3c-hci-pio-resp-v1-0-cd7b8e818b04@gmail.com>
 <20261210-mipi-i3c-hci-pio-resp-v1-2-cd7b8e818b04@gmail.com>
Content-Disposition: inline
In-Reply-To: <20261210-mipi-i3c-hci-pio-resp-v1-2-cd7b8e818b04@gmail.com>
X-ClientProxiedBy: CPCP307CA0006.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::8)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|CPJPR04MB036028:EE_
X-MS-PublicTrafficType: Email
client-request-id: 915f1e28-505a-4a97-9abf-40d81d058fb2
request-id: b49fef28-db16-4c34-cd50-08df57beee3f
X-MS-Office365-Filtering-Correlation-Id: b49fef28-db16-4c34-cd50-08df57beee3f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|19092799006|366016|261009220027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261021121427099003|261026121527099003|261102123227099003|261022105027099003|261022075727099003|261009223027099003|261009221727099003|11063799006|5023799004|4143699003|261009223327099003|261009221227099003;
X-Microsoft-Antispam-Message-Info: Ky/Q1/Zh7t+xv0ZBpGN+o/QQPUPv1RsWu1fVViJZruzgLvULVjf9cI8eP6m0M4tCbpGZLK0j8dUuApGEEklq8umhNT6x+mqQ22/B3xKobkiByNyW3ejR+Xh2r9pkbH34fjGVqS+8wEsGZrBhO6tSrZ7LSwPe28ezRhJmUbUSSfD7qMHg4M+TjzG1i2AIij0eshb0/m+BHb0gZ9zYNT0ups3bYO2LiFlspZaFjpnRK0mP1MnBKnmj/1DUsH9lcG3zOYWcuNXfa0q6yfjsYL3QLTLeOSNAwsKTJwo/jLpdJtVkQq5GZ80UzSUAFddv7UShfs1Jtu7Vsmr9PP/hhgdx7naLvhm8SoYqmmLkxg0DjJDhidt8IzNT3N9BX+kpNCbI4GxDf+TpKgvyV90co4g1LJnD1JiBV5B8bV04gNp1Viisth002h/5jFZT7xica0N7YKn5o+6lgw9PMpsj7jcx7b0bZj82dTOcG+b/P0eH9bktw7V9g4sd1t3CXkBnYR4ORfAFI6xzKOR6em74ryn728hbNaAZKYVZy5ZTz5sUlaIFs0E5Lpw2nGtsFQXdRk/Cyb/87P63sTxud5AF1AAYCMfvdo7oaCHf5WySo/ot2Od4nmc1DhEcjvM5PVlvMr5U4c2ZtDoiv1dUvbFiNhervVWg4hZL3ub0ySjuVI/tC2o=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(19092799006)(366016)(261009220027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261102123227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261009221727099003)(11063799006)(5023799004)(4143699003)(261009223327099003)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tFGbkmS7jhDW/+Hc3/zv9OjClYKV2yGFe6ZtcNpA1jpjoB2SQBjc+Ao0VK/k?=
 =?us-ascii?Q?nS2u9aV/8UDME2IQe0tiFUl/ZfLhw+rhOrbekXL0z8n+TxKVF7EAdGZZ4f6L?=
 =?us-ascii?Q?thiKFftiuwGLRh9YvXHqjyMuRhAt92oGjR+ALs3hnM53N2oGcMc5aZwkI1i0?=
 =?us-ascii?Q?wPj24Xb33nMiuPHya2wdHAznp63vfkpFQQ2Z4yO7uyXHvgppZccgqNGQBH/L?=
 =?us-ascii?Q?hQVbt1uLhgoiEx0hlaKuyPmZK8rUqHpMd9ntXrP9JPu0hRkJJ0IfjPnvgLpp?=
 =?us-ascii?Q?Elpv/H0KPLjc/PMe0R9TXW9WXX+7+0KLZih8nDOWaCVzK1vg3bEgImPq4utW?=
 =?us-ascii?Q?qwwoAF4pgG6KW9OInWH6so1SmJR5LjIZ7kW01bEWh79AGFWDZEBoSAD1qE9+?=
 =?us-ascii?Q?bRnhTgJeEoVit7Q68EZlZXiM+aeDzJQvmVgfa9azBfacKehh+V3z0qXan/i9?=
 =?us-ascii?Q?4LKwNH3/IpptT1ELFK32ACoSK0KEB9SPB73GK5pYoWRgvOxBJY+YuvD/Wnxi?=
 =?us-ascii?Q?aBm5j+WapHz0yOJpoAlrNEwtWRLlL4SgXsFO6N+IYBJ+NBzPZqoKVj9/nTx0?=
 =?us-ascii?Q?ihIf07FLg/XAByYdd+oqhgnPFM0xd96c68IgjwmlQbq76qGDAVaC3ioZSF1F?=
 =?us-ascii?Q?z75zgl22VU9FvcTSfci6YACDEUpcpbEJAgJBaoyrUrujupzlR+XfxH4MVihA?=
 =?us-ascii?Q?kkjsbvC7mhIXPB6D1kgI71JYTdCnelN7xEaFgHUImdk1Mi5P2tUjT/fldUQ6?=
 =?us-ascii?Q?2HFV2V6Gxhl0o7jCJfgJtnj8nEooVp2q8BI8J/L4jasyu3c4xOUncFoaDuVI?=
 =?us-ascii?Q?2EsejwffKtjz2c20rlyTyhZ+AUOsMjL++b8K7lnfP7KH00zSUGnpH5msRlha?=
 =?us-ascii?Q?OYHzYVYT8lkJc4jxU2Y+o65s71B6Yen2TRDHOpOmnfulbgnp5LxkInX9OlSC?=
 =?us-ascii?Q?ncfMFe4dLCMB0/7jSuDMYOw+tTjfOo45bK3NrGr1QW9brQMrlJmEGh7zFj5V?=
 =?us-ascii?Q?2GQz99V463Q/tdGBcaLEXc1zDAdozBIxHB8peJZ+iY+gOpuW9hGJBPS/uMgX?=
 =?us-ascii?Q?YdAbOxJXVjRdHurueUhejQW5pKGrql1VS9q4JuEXz+0isZirLXfkgys4y4tw?=
 =?us-ascii?Q?FL1Vb1CJCbZBez305FcjVUkknoqMaitCfxRrqJ0yTuRXNvQ5wCvv8bCOPcGA?=
 =?us-ascii?Q?yr6phoCDVXL4NvNWModCbPrMqEjewlTALLCKS8HQPufHm70Yt03QSiTno1Fg?=
 =?us-ascii?Q?/bhTt0dq4Vb3LslOjwZoESijqjumE7AH/ly/hoqOGubIJYVRE3AxjRUdpKh+?=
 =?us-ascii?Q?IfVW8yagqDt9vy6l3T2AK4bbw2y/IVS2+0yVot+1oxU1fWe89du3s9WHz6v9?=
 =?us-ascii?Q?b3I7snenM9ZsjUVV6ocTEr/iWwj3r/eSpbnvZNIHvY+8i5FRxEk2EvfPFoRj?=
 =?us-ascii?Q?c6DgXq7VJ+6qcb6t+X6IwbDLz+Lx8w77sQ3yea087oTxBOkdegL2ioGQFjaU?=
 =?us-ascii?Q?bgZzAujUb4sMc4U9PCFexpmt8VPJzntLdce6ThcK9zhkPRuKW5cU0ieYmCOf?=
 =?us-ascii?Q?Puuz5poNo5rcSetbleTuMO6KvM6s4SRTVcnC1sk+ftq9ZFMJxgAFipBnCaaI?=
 =?us-ascii?Q?rQc3qEiTl5WpMfosnrW5+qUtx0QQIROQ4p7ZHfo7bmz9Wy0ibEP+QvRUXO2l?=
 =?us-ascii?Q?pKi9Yw/eUBIkHC5mRmI0vfHM8o0XAWNtyFrX3ZTIa/pZvLyoVf+rT4UR9dPu?=
 =?us-ascii?Q?iqLDAciDZ1aeR6LvTvXVtHrnP3kGKw3AumDt5oSir2KANNzNbK8l?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b49fef28-db16-4c34-cd50-08df57beee3f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:42:46.4229
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1Evg9koM3oCGolUgPzX3oc1XbTkgFh6pcVm9r/sJORorp6Du2hqgbdPv8/bMudaZWxER9cKuOWSZCQ5hd9ePucPm80oXuVYOCvYWnANcOjNfYoRM3Iw9rJVI1Yf1FRn7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPJPR04MB036028
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_114251_327292_9C270ECD 
X-CRM114-Status: GOOD (  19.28  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 07:52:07PM +0800, Maoyi Xie wrote:
> hci_pio_process_resp() takes the data length of a read from the
> response descriptor. hci_pio_do_trailing_rx() then copies the bytes not
> read yet from the RX FIFO to xfer->data. Nothing compares the length
> with xfer->data_len. A longer length makes it write past the end of the
> buffer.
>
> Handle a read response longer than xfer->data_len like a bad TID.
> hci_pio_err() then fails the pending transfers. It also resets the
> response queue and the data FIFOs.
>
> Found with a CodeQL-based static analysis tool and compile-tested only
> with W=1.
>
> Fixes: 9ad9a52cce28 ("i3c/master: introduce the mipi-i3c-hci driver")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> ---
> I used an LLM to help write the harness and this patch.
> ---
>  drivers/i3c/master/mipi-i3c-hci/pio.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/i3c/master/mipi-i3c-hci/pio.c b/drivers/i3c/master/mipi-i3c-hci/pio.c
> index ddfee2c075e0..0b5a7388ad3d 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/pio.c
> +++ b/drivers/i3c/master/mipi-i3c-hci/pio.c
> @@ -567,6 +567,13 @@ static bool hci_pio_process_resp(struct i3c_hci *hci, struct hci_pio_data *pio)
>  			hci_pio_err(hci, pio, STAT_PROG_ERRORS);
>  			return false;
>  		}
> +		if (xfer->rnw && RESP_DATA_LENGTH(resp) > xfer->data_len) {
> +			dev_err(&hci->master.dev,
> +				"response data length too big (%lu > %u)\n",
> +				RESP_DATA_LENGTH(resp), xfer->data_len);
> +			hci_pio_err(hci, pio, STAT_PROG_ERRORS);
> +			return false;
> +		}

Is it conflict the logic bebelow

			} else if (received > expected) {
                                /* we consumed data meant for next xfer */
                                to_keep = DIV_ROUND_UP(expected, 4);
                                hci_pio_push_to_next_rx(hci, xfer, to_keep);
                        }

Frank



>  		xfer->response = resp;
>
>  		if (pio->curr_rx == xfer) {
>
> --
> 2.34.1
>

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

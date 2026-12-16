Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8374C606A32C
	for <linux-i3c@archiver.kernel.org>; Wed, 16 Dec 2026 19:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sAOPjLpp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tq20PO16
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g49nV6NTr3Xnxgu7D7J8Cp+T6v+Cwo2XB/7/nAillkQ=; b=sAOPjLppTssVE36vcai+lYeuyC
	lTbS3EKj7F3QZyNjFNpTLkKkxJPft8uYvZKgffQ5bJ0QCDM/zislGWaY4Pvgwr17lsfwnvxs0av5p
	FwwZZcBjaAx9pQcS/IsI4nayorVD/wn6ekPCxFNclscyVRgTjrBqcCilmZUc421WOkFJb1najyMGj
	W04mR0jwJTpxGAoEpfcxj71mE42NYDrc8GmO21tcMpclIGb/v2PiWaDAU0fnKga0xFG0tTQt7G3Ug
	ZJIiGlTba8u7mLfo+N6eChwG0nsWG1Mt5P/ahuso+bp8Xa9jAQd+BnuRaojP71Sr6w5CcWbSAkkuj
	KDURijjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdv97-0000000F059-17Oy;
	Wed, 16 Dec 2026 19:58:41 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdv95-0000000F04g-1H46
	for linux-i3c@lists.infradead.org;
	Wed, 16 Dec 2026 19:58:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rpq5KSivIsRvWVADEyoVMURFaFZwFXPnVRaZPswakmsgoy/Wd7LLpFeW8QUOu9oK/4VfUUBBIMvi6hh9OUktlxlz8cEnLciM6mjXU7SV5eZ501vqNdYXksyXCdJHW6c0qEhdXWkyOgn5w7VUu/TvNgWbRj+H9MmJ7aFGU//W2E/h6/dANFmV9PrK/uiPoC13Srdjbr7IzWVOsm2ORwTEvi+RoFQ62j76JFDqC5+SdFMIspL4/tROfNtuPtvLnHjGGtXu6TbPByN9fyOg8/TlFLATs06YypyojcoJhvqhZoBcozAG2Tr8qev7LY3X8PY3ct7tf54vNQwoDfrED2pFrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BaKvRfK7qs4fyay4zNyFKp9lHGB32Qem21FhLnnR1XQ=;
 b=WCFGWewHBe0vhsBgxr7kLLnPEU+gGFoarL9Ltd0G0EqsSspkcoOb55nbiy81z35ndAp3ARhA54fcIWVGkizljj+YXeEf27aLIqLTs5atjSloX7i5k2khKvSCQNCDuw+1VxH1AtWTWNr3GGFQMoCqWejyUfaLr1ybbGxhPV9LJrLlfORY79wSZm+AsdUhF0vE3L2PrPE/Qzr4YVRfQxAsI33YjWnMhRB17DnPPqQjGByKLvds7RCuQSuqJhNKAZPif4TOEKIRSTzLahkxIwOjJiAWuZLkQEGlAT2nQ812K2o3xD2f5b3WeiOfaI5kfkNXI1FWjp/gwrbZHOgkMomDAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BaKvRfK7qs4fyay4zNyFKp9lHGB32Qem21FhLnnR1XQ=;
 b=tq20PO16Wl27m8gtmfm5PyO44a1BjwGhKolQR/dayovygKi6VACuBumDNnT2ObNk25qTClE03QdEQvnT1CLxUp7zcc0JtkIh54jyzipI6seNlEdt0HL8Cwxpz47VLLFe6Z0YgO2jYY3XM8zxsPUU5YmdqYHFC+cBpsZ4EYQKAaHMB0cOtInpju34M2TJ7oimJ4wSqxlgsvaTgJUWLuWxQhJxlqo25FLfTToWpPWCX936wiwGJ0YVmKm9uqXj3A6OnbpTVAgMVXdmRm2Nv1VGNs47qjoyOmq2LM0127z0P3Y5s0nCbhl6WfTQ1Rsn7+mJudSMrRlQWkyILItWkOtlRA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV1PR04MB10822.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 19:58:33 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 19:58:33 +0000
Date: Wed, 16 Dec 2026 14:58:27 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Manikandan Muralidharan <manikandan.m@microchip.com>
Cc: alexandre.belloni@bootlin.com, Frank.Li@nxp.com,
	adrian.hunter@intel.com, Jm_Liao@asmedia.com.tw,
	Patrick_Yen@asmedia.com.tw, linux-kernel@vger.kernel.org,
	linux-i3c@lists.infradead.org, Guruvendra.Punugupati@amd.com,
	krishnamoorthi.m@amd.com, Shyam-sundar.S-k@amd.com
Subject: Re: [PATCH v2 2/4] i3c: mipi-i3c-hci: convert match data to a
 structure
Message-ID: <ayLtY4K3RsAbE89K@lizhi-Precision-Tower-5810>
References: <20261216092455.954446-1-manikandan.m@microchip.com>
 <20261216092455.954446-3-manikandan.m@microchip.com>
Content-Disposition: inline
In-Reply-To: <20261216092455.954446-3-manikandan.m@microchip.com>
X-ClientProxiedBy: CPH0EPF000005E7.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::631) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV1PR04MB10822:EE_
X-MS-PublicTrafficType: Email
client-request-id: cdd27e9b-1cbd-4d68-b420-f492e1680a1b
request-id: f749b648-f116-4dfa-a1ce-08df5baef6ae
X-MS-Office365-Filtering-Correlation-Id: f749b648-f116-4dfa-a1ce-08df5baef6ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|23010399003|1800799024|376014|7416014|366016|18002099003|18092099006|22082099003|261021121427099003|261022075727099003|10067099003|261009223027099003|261102123227099003|261026121527099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: iUdYyC7Lcz9lMeEB52R/Ue7Yd21GXFr5YQYukKjSxxFaD38+w8tJYqRpNDOjYnkJxNaKgm2EqkooPkSB/TUR4+UYZRIaLsJ4pJRdKbhTJHOhF0u3K7xr0ydA+Z3v+oYtTkpShbO87tDY1ky61IiesSSksqj9eScq9dtAE2PpnS3IyblkhBmLMufCnrkA63oZuIY/s0jXttjlhrMIZPUNjxOnXiIocRTylRszBWwUCza+9Xa1JkwGgGvFy7aMHuRmh2GjDpzBRfVDkRRy4aEdOOiRS83p00liZfunFjE1Z2JNq/wrSfVCxRiPXtToL0J1KqYWsYCCiuY09dZTv9jHMIm1yXKEN9W2+A3oFFWszfc4vd1aPRE+d9vHwzuNVh932wkgOvvFL5W0OtrGRfHxa2jH+ojsOCFl9LuwM1ibV97phhxVExSWIkK3lI5rlgblSAkMUL0y7FP7D4DKrt5Gb6/xQaIQuaKHyPvs5lnEqJpq4q1nB1MZ7k6lSCUfhFimDYX+6mgaaFO3t3A2ldH6FhOGzTRmZASg/NA0MoNgcOEcMMc8S7JdkNXvMu3ugpd+sXAIE0Whf4auRulJWPDnExRHzlN81LwieJaonso4OeTiRHIjXG4XHVh1rnBqfBK284aaWwk/eX0P9I/0LW6BjeGbuzRUs3sIm2TySd1dkNA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(376014)(7416014)(366016)(18002099003)(18092099006)(22082099003)(261021121427099003)(261022075727099003)(10067099003)(261009223027099003)(261102123227099003)(261026121527099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FySwb4hMZIg4/MjVWTd1pqc3ziPIkp7et3cwlrzp26VrpbJChARyBEG+Yhqf?=
 =?us-ascii?Q?ggBzEweq7/8D9DLekHHvmtpMOG5QJuoaQWU7Ws2uM1/xOVCcw0O/BipCo3Q7?=
 =?us-ascii?Q?mlTu8J73aae0Vx2Tx3Q1iMuZs5c656C79fWwJ/BG8iIB+AYpR0EDcm+wWL1b?=
 =?us-ascii?Q?8LDQdXEMefK96W4Q41czrRIW0OyfBiLd6roKqOnDEXNLoGYoHehlut9ietN7?=
 =?us-ascii?Q?gXnHbNrZ84IHWkAis7GoXEyEGQbn8nutehf33ZO1sDrmnmrFFO2goAoXqzf7?=
 =?us-ascii?Q?eU4BoXIGytkSRs6YhuoZCg3hTWYdvJbEo/sCQQF2trxlp2a73Y3zuOOMiqGi?=
 =?us-ascii?Q?d/52R8s+TZRJt1Vz15DcBriZ3FuAW+m+SkJi0B64VHMYv5bUeFwXiL6OzUf7?=
 =?us-ascii?Q?Y8chi2kMeGNbXAPkjL+7NmOeRVNZz2hxtoy86f05cZcTiBpINfTKzzj6ON05?=
 =?us-ascii?Q?/toJAgseZa0V+RWpza2ybzcDkumNl8eefXYG3k75oKKESnBmQfPhuY0BHo40?=
 =?us-ascii?Q?Zbzxr7ShbSo/tvCYmyVH1S9EU7jBcBYNXk3HZKwuLTsb6lM9VSxd4YDFUgA0?=
 =?us-ascii?Q?X1mUQFUujECS7xWFYQr1WnwzZtQlh9NqJsKIymrV1+iZXcjHmpDqbIH72kH/?=
 =?us-ascii?Q?FIiuB2D8ctJk+dlD+nZkLSe6zsvV9W6MpEsZpgX4RlVp7M7OiiyygoGfTGD4?=
 =?us-ascii?Q?YSJ3VlnfUcRGO4PUy9VH+nsNhQiTxv3qkkjHciYB7kw5iKsuJL00EPVyVe9U?=
 =?us-ascii?Q?mx7nV5Kyfn24nRnBG7Mdcdwx2haLysxaj/2bwgF5nSa87T4e+yQr6GRf41Gy?=
 =?us-ascii?Q?Rfl+nUe1GGud3IWrhE3ZsVNPz7gOSVFGuNJEZxbsVUggxPsxuqX7ToDvzDKj?=
 =?us-ascii?Q?RvGrRfWymUFk1bxvITYTpxLwlY+AdhFP8r5G/ExBo2YJp52VArTGsdML10nE?=
 =?us-ascii?Q?6ByN1AZZ+oKzrVjP4Kr7PevEc2OXXDxZZIEgZRDBJtWV4oGg/rXSsElYTWBS?=
 =?us-ascii?Q?bJ51BWqeC0fuNZDnRa6jXl0v49laxnEzCBEPQYBuwV6ptXdA1b0c+TqN8ptd?=
 =?us-ascii?Q?aVf/8AcGeGr4QOD0ygOE7lpsIUuz4B/EU/trg8yt/ScCxyq4Uw7e9WRaGxq0?=
 =?us-ascii?Q?7UU52ZMDqzJZ9jPNFuGAxtdgkbeH7a0xuVWKZOyD8dQt2InWFOGTHkwAGtIp?=
 =?us-ascii?Q?bIwx4uKryFPiQDub7OxdiCfeiFx10OcGEQQGaYbL2WadFb3WhfWxjwx6JwMx?=
 =?us-ascii?Q?+9swUZgRhKuF7dxdAEywMd24fRChv9oCP302uQQA1T1mgpEVKvQZdFoV8OqT?=
 =?us-ascii?Q?JoN2ufuXWJ2csS0EE+6HEJXmfU00mErZO5fEhfpR2FT3QbxC8w+uqC5YnZwi?=
 =?us-ascii?Q?x/kWGH24FJ+3NGAtQ0H3wbzQHmSpYS0SGNh9w87LeYrsZZ0riHjBtPas8VAs?=
 =?us-ascii?Q?mkkDDoOu70k3KsFtdOI9L0bKY0A3mpaj2QGNv488ajQc2Q7pZ7eRZe0ZV29l?=
 =?us-ascii?Q?VS5yGcBm5hLd1Ed1fbo5V2Dn/Rd1hF3SfUvQNcvwrWjxUSyLqTC/A4x1H7Fg?=
 =?us-ascii?Q?Z0ZxFgnNO5xBdWZXbGubXr2XkUKGmEAK+hJh6uufNa3Ud+C9AekdTy2WSr3g?=
 =?us-ascii?Q?mmwfE6mJmigQtRBo/JwpfmxwdHBQkDwVLAaMdd+vOx61jzCWQUH2qQp0Nt1i?=
 =?us-ascii?Q?F56aXN0KtzlsxXo6BNdN9AK6BgHvJSG83O7nnaoEMHqMxyk5asYqAnMDCsYy?=
 =?us-ascii?Q?ljRPnllFLq9ds24r7FKFaAH3gulDoNBnAAOXW/rUMlz3U02Ko+1v?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f749b648-f116-4dfa-a1ce-08df5baef6ae
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:58:33.3146
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dQTvZ5lJbFoSp9oj/nAww4V9p4Tb1rbQNmAirdcKSy3nAtZDums5YnVstbLjsXf51kQzz1hv0RaBmbCOXZ8NkFLd0KocHvKr3yz6GxHfLLdx1NiX43Wp3ZQ1A5fxyQnw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10822
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_115839_468926_8069FB26 
X-CRM114-Status: GOOD (  15.91  )
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 02:54:53PM +0530, Manikandan Muralidharan wrote:
> Introduce struct i3c_hci_drvdata to carry the per platform quirks and
> the QUEUE_THLD_CTRL response buffer threshold in the match data, instead
> of a bare quirk mask. Use it for the OF, ACPI and platform device ID
> tables, and fall back to a default with the threshold set to 1 for
> entries without match data.
>
> hci->quirks is still kept as a separate field since HCI_QUIRK_RAW_CCC is
> set at runtime from the extended capabilities.
>
> No functional change.
>
> Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
> ---
...
> diff --git a/drivers/i3c/master/mipi-i3c-hci/hci.h b/drivers/i3c/master/mipi-i3c-hci/hci.h
> index 6a5b1f9875e1..177918631fbf 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/hci.h
> +++ b/drivers/i3c/master/mipi-i3c-hci/hci.h
> @@ -77,6 +77,7 @@ struct i3c_hci {
>  	u8 version_minor;
>  	u8 revision;
>  	u8 dyn_addr;
> +	u8 resp_buf_thld;

save i3c_hci_drvdata pointer, in case need more drvdata information.

Frank

>  	u32 vendor_mipi_id;
>  	u32 vendor_version_id;
>  	u32 vendor_product_id;
> @@ -168,6 +169,12 @@ struct i3c_hci_dev_data {
>  	void *ibi_data;
>  };
>
> +/* Per compatible match data */
> +struct i3c_hci_drvdata {
> +	u32 quirks;		/* initial value of i3c_hci.quirks */
> +	u8 resp_buf_thld;	/* QUEUE_THLD_CTRL.RESP_BUF_THLD set by the PIO init */
> +};
> +
>  /* list of quirks */
>  #define HCI_QUIRK_RAW_CCC	BIT(1)	/* CCC framing must be explicit */
>  #define HCI_QUIRK_PIO_MODE	BIT(2)  /* Set PIO mode for AMD platforms */
> diff --git a/drivers/i3c/master/mipi-i3c-hci/pio.c b/drivers/i3c/master/mipi-i3c-hci/pio.c
> index 439578a6eb54..c0452883acc1 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/pio.c
> +++ b/drivers/i3c/master/mipi-i3c-hci/pio.c
> @@ -194,7 +194,7 @@ static void __hci_pio_init(struct i3c_hci *hci, u32 *size_val_ptr)
>  	pio->max_ibi_thresh = clamp_val(ibi_val/2, 1, 63);
>  	val = FIELD_PREP(QUEUE_IBI_STATUS_THLD, 1) |
>  	      FIELD_PREP(QUEUE_IBI_DATA_THLD, pio->max_ibi_thresh) |
> -	      FIELD_PREP(QUEUE_RESP_BUF_THLD, 1) |
> +	      FIELD_PREP(QUEUE_RESP_BUF_THLD, hci->resp_buf_thld) |
>  	      FIELD_PREP(QUEUE_CMD_EMPTY_BUF_THLD, 1);
>  	pio_reg_write(QUEUE_THLD_CTRL, val);
>  	pio->reg_queue_thresh = val;
> --
> 2.43.0
>

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

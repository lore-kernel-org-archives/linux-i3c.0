Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A7E7606A329
	for <linux-i3c@archiver.kernel.org>; Wed,  9 Dec 2026 17:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UEB2Aic3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=CZ3rBDcb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kYdDumYfLAUa3g1gUN1iD51eqkP5sKXwH9iPQnj2L4o=; b=UEB2Aic33maeEZ291GUz6ujYVe
	Gxk0ZHtRYtMCkIJowNsxQOs6BXFzVgP36KGXRRb9YI41pif+42MpXN2CygGqNSJRP2gTYe96emfno
	OJjF/rP3HRtt1/XPADw6nNcuNlL8YNeEh0cCA15waOkn82YfF1eyD3jcR9gTjacjUjeZTAAzuySTY
	Hn+kESwPxOna1uvFuoykobvwPcpmMhmbhtQVBzUt7HeVim9+Xt+1jrOeHcNbqqexu45Ak0kUH6dUT
	qGb99Ltn0pmp3S040V+cH5iysBBqG6AlINf1dn/1FM8UIwGk76+7cGyI/OzevLz7FNx+d4JT/vg8m
	Ex15te7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLsG-0000000Cuqh-3kMx;
	Wed, 09 Dec 2026 17:54:40 +0000
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLsE-0000000Cup2-3aZd
	for linux-i3c@lists.infradead.org;
	Wed, 09 Dec 2026 17:54:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rd8OYVsIQ2VC2NW7Yh+z/5NVfnI+YMoTpQhXdyi1KPXIUy7wQelBwAnfO3fYDja98WOSGUbymYZmw8coA1DHqmYDQZWt/DvtS3430kgkzsXbP6TrESpWFykjOACWSS00WaCieZDiurzG3kAOL/DiHUjjPPe5XNbRL1+oYw5IOgXkE86JG3jTFG+pL4O1Zl1uUeJkpdyw3VpV/RjC8yuSjf52W5XpRb7IhmnMeVTc9qZP/zC8W45qkLSGU4KSlrhq/Dmof89ZiMaUcoggc5TtQKbAFR2qbsHqs6heLD4nhcf51knDv4Sq2vJpJhza1mqRkc+vtuOa+dKmYTD+D/WKdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vnSCNVAogv8hzyOQ3qlEJAsmGjChp5gfgwnVVNRE9+I=;
 b=vSiwHb2fhuqUgB2RtG8/F8XFOZlQ1KlEEPOqplZ/ayKPCMC85EK1rM5JbuQTYiRSR61HpEYnyO700ARcnkRxAVtHTSaUFAu5WOAiE5QIGMoWu+8UD7sEO/uWEwMRq3fbtB7QXRUQhoBFPQfCpJU9mffDVlipuRAKcBW93DMk0QhGGRNQs5Q+22T//dOSZyOsgvt+x723Hyg/wWHcunVNyUFJVoRzGRuLKmmE3h/utuOmEIsDf38c141B+KGynwa/9hcQD/Y7b+UtywBKjNT80F35KHIe6yKsHB2QGDUTZ2K+E1HF5qZnnbrm1zQ8fzVEZ30bSzQFFR3NGu9HjtIeFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vnSCNVAogv8hzyOQ3qlEJAsmGjChp5gfgwnVVNRE9+I=;
 b=CZ3rBDcboWUWIxlqWYJXZ8IRon5AjIo7ZRDGK5NbR1t+v9cNpAyyCisreYF9q3mu2+8ciCLrXXyUqGQNXeA8gPVf34snzwB3Eoy57HVpTmqQSwdnPiCwKf3AEJzPdUqx0fRHj1wlxyv8h6TvsIgtYaTz0Il4Gu0pndc5G2Eb+B7KxiDDibN8c3tnMWe1mYmP5ev7tYyQpNQa+PurLIZyrIGotMsJIsmnRN2d9kV6l7x3c16JwQv4Lwl7BcyzQuBx2L35coWrmoGqU+bPUppDqY6Q94sq8e2x0fZo9JbmlLSfcpnXuH9JwLi4ozV4rsIm8oBmJjFMpJgTiY3Apg0q+g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB7889.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 17:54:34 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 17:54:34 +0000
Date: Wed, 9 Dec 2026 12:54:27 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: alexandre.belloni@bootlin.com
Cc: Frank Li <Frank.Li@nxp.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Boris Brezillon <bbrezillon@kernel.org>,
	linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] i3c: master: Release fwnode reference of I2C
 boardinfo at unregistration
Message-ID: <axmV0zKi2_aw_W6S@lizhi-Precision-Tower-5810>
References: <20261202223014.696672-1-alexandre.belloni@bootlin.com>
Content-Disposition: inline
In-Reply-To: <20261202223014.696672-1-alexandre.belloni@bootlin.com>
X-ClientProxiedBy: PH8PR07CA0032.namprd07.prod.outlook.com
 (2603:10b6:510:2cf::6) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM8PR04MB7889:EE_
X-MS-PublicTrafficType: Email
client-request-id: f0f393cd-8fc5-4826-9e1f-24aea98ee0ef
request-id: 8ca4b5c6-77ac-4627-cb08-08df561d7c12
X-MS-Office365-Filtering-Correlation-Id: 8ca4b5c6-77ac-4627-cb08-08df561d7c12
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|19092799006|1800799024|366016|23010399003|11063799006|261009223027099003|261009220027099003|261009223327099003|261009221727099003|261009221227099003|22082099003|18002099003|56012099006|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: j72y1PmEoV5NkHyCHmaGUlmJbSaNi0oS3eHA4gcwwJhqJjQYIVnaHegvhjSO/UeZNmoCUp8Zn7U+JfdXW3E0Qed0n42DknNItbJv5l+8lHcjdA8mZvyGjBvB3C6DvSVynfGXE0nXX+JvuRlMWkz5yN3kXd8P2bqjBARRF6wVrhwNJapVdaiACFCGk5CNxPzt8L4LMwoN5Tvk+Jt8dNmafgHxLfIOLyAlVJeKfb5cpDEvC60uyAqs5J5w6UX0V7s1QqJy3oAT/wiIsJmI06pSOwAPtD27lN3oohzoawv/gkM85tpN1ApqjusPmFVzr9U2JnHygUJs41gWAdDFxhQtLRx2XHQtD2EFWOgwcS6SXiNK/A8mpi11vrvBmKFggIiy51Af7sWO498A1PY7tW7JdtTtY+rhDUgwWF+eQ5G9gFDCFbD4Am8E4P1/dShGOmalFAPjPclDNqXM4umfh8Lc2Pt1nFL70ypjR6rpQcPmd3qUaL13NNNU2lOX/gzP8Rpebh5yaXU15OgZoEwGhC4qhNI0ubCDTV7x5pV+PhrUPQBa+6wo8rV4UawYyN5NFcmf39Nhtps9vFxcHbyBQHdzdLyKby2JEMzu6rK9ldAUrClD5EQy6EmIdK1HAzOkbb8RqnvlN3+a6Xz1hE7QDp194EVlxZLM8kGLbKN1Ki7WGug=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(261009220027099003)(261009223327099003)(261009221727099003)(261009221227099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3pv9uyXnjHQaF2dHklnssyzzVNfom3xftQYkwPwCWgIGWkUeQ7w6rqQVDLsB?=
 =?us-ascii?Q?GVizTMYxDlOGPQAeLRRyZ4ElWdJ9E0/W6dnXdhVkBEpVrRtlBMa6ZmKh2NNO?=
 =?us-ascii?Q?SUkPA//skcc2TCftns0OR8onTv31+iNe7vNANnQ0q3CJMh8vKRPlLXGjdXiP?=
 =?us-ascii?Q?+XS8n+1tkhN2YlQ2Tz9DJi9sJFVQ5BZkXSZ1If7IzyylS+ioCyAVvgIPUHUr?=
 =?us-ascii?Q?OP5/AV6gXP6l+Q7abQSIVb3r9H30UsOuHt26M6gNXWc21FZ2oh7nQNIDGs1j?=
 =?us-ascii?Q?zC3gRB4D5at+lNpHbcO9+WVLX9QRYLEEUY1i9e2hm4TYh7x9XhRTzdD7GMZQ?=
 =?us-ascii?Q?WEEc4xNxPuCSyia26xQBZ8jwyaQ3YyDM3vB8q0UU6bvVUYtgT9YzTtb8hQ5L?=
 =?us-ascii?Q?FcR5JL/Zb8gFzgm2aRBIb60nIC55RniFmV0I5W+dlxdu7sxpo9oBZuDOCI7E?=
 =?us-ascii?Q?79pLOriYUyy44FbMryO+udChmtFcA47zKKwyKm6ZX/A+cAWPOg7FAE+k13hA?=
 =?us-ascii?Q?MGSOUWqi0iKOIKwEmaaFgdU76CZptaHmjcEuLOcVW9fj566TY5vEUn55ReS4?=
 =?us-ascii?Q?BNZMToeVbnwaW3a5LzdRha22AFaLYNjgASankwx8dkJL0Mgo9PLWzY4pOqDI?=
 =?us-ascii?Q?yICbFwUy7hGTo1yfHrsvPPMd0O+DLSR0GnKDmCYsGTO6vWy5di+DgyZuT/V4?=
 =?us-ascii?Q?i9PZwsc8RQUEhIuwd/m3EElR1hRybKdkH9gu5hYPAETa85xRKn6RKcDlf98T?=
 =?us-ascii?Q?OnqzEEvf1QSUSiFrjCqNK5XdR+E0UqyWYdNj4HVcuJivLmtQkFYh940/esdp?=
 =?us-ascii?Q?8KwVz0SNWVHEKQSOvNlfkT8JVtkqf6yGFAvpoq4F5IglmUlhk9YcbU8+PVJA?=
 =?us-ascii?Q?GTsI359TnIbfS/SukNVzUF1rm2T6EOQPVkPcRafOjwwCQ3n0y4KNXK/eh9WA?=
 =?us-ascii?Q?Rbl6Fs2eZJpF6oBB3okrsRkcJkKALNp4NtzevtJs1LM2siPoXTyPkNd7zoW5?=
 =?us-ascii?Q?XuTVVIbcOkSwJAqzo/2N8ZORlShEXpcj7Hc8GP//SKwmCWRPXCwkDqMK0hnm?=
 =?us-ascii?Q?GszzB+K33OzzoIrz+vxYFcYVTOTD6cBiyktrUE+rq276RMU+rCgS16Ra89yg?=
 =?us-ascii?Q?KED9koFiey9sVyAKAFFzjshmgxfliRiMSreHlI1/ZPZdFrvjPMmpUW9g7xYm?=
 =?us-ascii?Q?VAMU9jh8BygAVi/Q2eXf9IZK2d0rICkpEfbacyN298DwL5Fx5HHFzw2JBMOR?=
 =?us-ascii?Q?nw69sQsm57bJBNlnvFp2jro2buiBW+oHNbvQGx6o0pFweyQ5WXnc7Bw4aQlz?=
 =?us-ascii?Q?SoCR5aVxJAbSz5wt2u0QFYF9oQtKVjH9XVLl7Hgh0kFp4JHm05uCnqDgqIOF?=
 =?us-ascii?Q?1IhMRE0DJSvS7FKMKD1fHDFg/iUJKTg6OAEwNi/RY87UjdIBItrKjhTx4d0x?=
 =?us-ascii?Q?BQRBKS7WHasGJwSckZrniIWe2A64gJJTp9LLlIWfw32+XjU2cCshmZW622hn?=
 =?us-ascii?Q?fS2ooOimBzywl+yU7U4KOnTmkZowZZ5BHTaNiid/ODIc8NvjRMlfo3atfQEf?=
 =?us-ascii?Q?sWqyboMw9kM392wctxY2woWPKqSnSmxB5bfXkjqtfCQCtaj5GkbPz9bYi8L7?=
 =?us-ascii?Q?b61LLIrpOjyvH7rsfJa/7quNab6Ga3jKBz5UUKR+venhsQ3vci7CCtvxjREj?=
 =?us-ascii?Q?kZxETpmQNRMz0mkCz86XZb5srCLHGxiN5lplKHewdckxPG/HQ5RC7GqIIUs0?=
 =?us-ascii?Q?6256UvHK7ZZKJjCCPnv583uAeYjyinsr7lvXb8FHYg9eg9t5KB5n?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ca4b5c6-77ac-4627-cb08-08df561d7c12
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:54:34.6552
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kG0OVTNAs7mIWyeUe1LzaMpT5/2ZEmLkfdVTLkNBvMvl2m0VPIJSub9huxJPepfQGscA8xQGQOVGhAM6KxviWmlRYU7mKr9snnQr2RL2w1VAlp8uFB4bStyOsnmuu5cW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7889
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_095438_899386_22718CB1 
X-CRM114-Status: GOOD (  24.43  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 11:30:12PM +0100, alexandre.belloni@bootlin.com wrote:
> From: Alexandre Belloni <alexandre.belloni@bootlin.com>
>
> i3c_master_add_i2c_boardinfo() takes a reference on the fwnode of each
> I2C device described on the bus to keep it alive while the boardinfo
> stores a pointer to it: the bus enumeration loop only holds the child
> node while it iterates.  However, the reference is never released: the
> boardinfo entries are devm-allocated and freed with the master device,
> so one device node reference is leaked per I2C device when the master
> controller goes away.
>
> Drop the reference through a devm action, which runs when the devm
> resources of the master device are released, that is at master
> unregistration or when i3c_master_register_fwnode() fails.  The
> reference cannot be dropped from the master device release callback
> because device_release() frees the devm resources before calling it,
> which would make the boardinfo list a use-after-free.
>
> fwnode_handle_get()/fwnode_handle_put() are no-ops on ACPI nodes, so
> the ACPI enumeration path is unaffected.
>
> Fixes: 3a379bbcea0a ("i3c: Add core I3C infrastructure")
> Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i3c/master.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> index 2bd1bd25c674..677d547bc12f 100644
> --- a/drivers/i3c/master.c
> +++ b/drivers/i3c/master.c
> @@ -3140,6 +3140,13 @@ static inline int i3c_acpi_add_i2c_boardinfo(struct i2c_dev_boardinfo *boardinfo
>  }
>  #endif
>
> +static void i3c_master_i2c_boardinfo_fwnode_put(void *data)
> +{
> +	struct i2c_dev_boardinfo *boardinfo = data;
> +
> +	fwnode_handle_put(boardinfo->base.fwnode);
> +}
> +
>  static int
>  i3c_master_add_i2c_boardinfo(struct i3c_master_controller *master,
>  			     struct fwnode_handle *fwnode, u32 *reg)
> @@ -3179,8 +3186,13 @@ i3c_master_add_i2c_boardinfo(struct i3c_master_controller *master,
>  		return -EOPNOTSUPP;
>  	}
>
> -	list_add_tail(&boardinfo->node, &master->boardinfo.i2c);
>  	fwnode_handle_get(fwnode);
> +	ret = devm_add_action_or_reset(dev, i3c_master_i2c_boardinfo_fwnode_put,
> +				       boardinfo);
> +	if (ret)
> +		return ret;
> +
> +	list_add_tail(&boardinfo->node, &master->boardinfo.i2c);
>
>  	return 0;
>  }
> --
> 2.56.0
>

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

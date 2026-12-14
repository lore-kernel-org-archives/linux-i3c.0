Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F54606A327
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 07:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gP0Qa2Wl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iV3ZZ3xt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UjunUnTUy64y183F05tVJ/uKnNtq6GDnxcIemols2jY=; b=gP0Qa2Wlsyj6qIPPhhVN9Us36N
	RalziIEtwXADt46i16NLEJR/klpTxWgkSk5Pf4FaU2duMWj5jmc+RGAFUx5/qINmgKn9VNyIu7KBN
	3LIkFe4XWIWbwKv6QU/j/4fjZTd3C+gKd/ZdyYmjSev9aw7Ka1rd6G0LMAijUr9Ge4QNkXX9muogE
	DgaZ9/zDzCp1eksWd2ztK9+JLmHhkCEIKmrxGGeBmqqX5KUX2cQ2vbrl1ieDLJB+9zPyYaRa76TEX
	qKf/gbWWUtvK5oh3AmhKis3An+GON9GbgwTw0lP7YUzPafsYiv8Xsu+gbDkABYduLzQnzUkUh0+tM
	JmvDcCsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0ng-00000006Yl1-3hXF;
	Mon, 14 Dec 2026 07:48:49 +0000
Received: from mgamail.intel.com ([192.198.163.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0nd-00000006Yin-2NlB;
	Mon, 14 Dec 2026 07:48:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797234526; x=1828770526;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=mwhGZAMx309bpVYslsu7ydKmGFyD2IvFSabV860zJTQ=;
  b=iV3ZZ3xtNlZ0vAA0c9CcgiIMGPkt1BQnPUj8oZkCrzyC4Jl0pt+7pSIU
   waS4XO/YVGqGOzL2cgEyaSTp6HCLnf3j5xnDs972y18cTZcs/d0Zmy0cU
   6gPnp94dmXpy5w6mPlF4CQQ7vJe16XGaf9AisTGlakFkeq/SjEQFR+Xpa
   fi9kGT8aUXxXeDWvGozzcAQ37xhzFeQylNeZ5geOl5J3CiunLXAFVfUPu
   1qQU8w7t+MWJXIqKOAfbZzapVLb43r03ditAC+Fd/HfnvU+1mDfoqvf59
   jVx0s445ZAkFbIXgQSX5MfNxV2Sb/OaU9v8XJ1RYNzURuV/mi9cmyP+Xa
   Q==;
X-CSE-ConnectionGUID: dHAi4cJYRUShwml0/kX2rA==
X-CSE-MsgGUID: 03UPXRcnT9Ozhe7mtmQQFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6240404"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6240404"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:48:45 -0800
X-CSE-ConnectionGUID: TU1MH6lqRCmdQI00uk8jkQ==
X-CSE-MsgGUID: SpYN4mjTT3220rQZb7UsPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16717291"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 23:48:44 -0800
Received: from [10.245.97.97] (unknown [10.245.97.97])
	by linux.intel.com (Postfix) with ESMTP id D7F0520B8CD1;
	Sun, 13 Dec 2026 23:48:39 -0800 (PST)
Message-ID: <ca2801f7-7335-436d-a9e5-f3b53d8b2229@linux.intel.com>
Date: Mon, 14 Dec 2026 08:48:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?B?UmU6IOWbnuimhjogW1BBVENIIHYzIDAxLzEwXSBkdC1iaW5kaW5nczog?=
 =?UTF-8?Q?i3c=3A_Document_generic_bus_timing_properties?=
To: Frank Li <Frank.li@oss.nxp.com>, Billy Tsai <billy_tsai@aspeedtech.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>, "tbevis@amazon.com"
 <tbevis@amazon.com>,
 "linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
 <c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com>
 <OSQPR06MB7252AC140445A0B26107E9DF8B532@OSQPR06MB7252.apcprd06.prod.outlook.com>
 <axxQKtm2ZI6FIpPs@lizhi-Precision-Tower-5810>
Content-Language: en-US
From: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>
In-Reply-To: <axxQKtm2ZI6FIpPs@lizhi-Precision-Tower-5810>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_234845_654269_0CE0CC3C 
X-CRM114-Status: UNSURE (   9.83  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.5 (-----)
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 8:34 PM, Frank Li wrote:
> On Fri, Dec 11, 2026 at 10:45:24AM +0000, Billy Tsai wrote:
>> On 12/11/2026, Shulzhenko, Oleksandr wrote:
>>> Hi, would you mind submitting this binding separately?
>>
>> Sure. I'll post it on its own, with Frank's Reviewed-by and the
>> description style fix he asked for, and Cc you. The AST2700 series will
>> then depend on it.
> 
> Needn't post it single one if not other person depend on that.
> 
> Frank
> 

Hi Frank,

I would like to submit the patchset for implementing the same properties 
in the DW master driver. Since this particular binding was reviewed, and 
HCI submission may take more time I asked Billy to submit the binding 
separately.

Would you prefer that the binding remain part of the original HCI 
patchset, or is submitting it separately appropriate in this case?

Thanks.

>>
>> Thanks
>> Billy Tsai


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

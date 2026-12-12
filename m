Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A64A606A331
	for <linux-i3c@archiver.kernel.org>; Sat, 12 Dec 2026 10:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O9l7JAce;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=U9KwZcQi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2gX6bp78b+aGD04qucCTtf8xUw1mrDyzwbgUZqaN+Ro=; b=O9l7JAceB7Bbrrn6Y3fg5kD7j4
	PBeT5f8PxXM5ob/tRXfeTSrlhS79sNt22cgMthpvcyX/3Pcw0uodzj+i3FrsjJzjMjXMUGLJZfRYW
	Cv8QpuIA4ku53PXO6KYH3v4Oaq15B+P3jrhIPZNPNo9dhiQaq8unNE4XXP6Jmlmd9pQNZLD/D3j4b
	A0xNDy+xnrueznLpGUYTYxTIa3VIxsIXmGEFKqrGvo7Wg8FsSLSa6dOZ7xSGMoJwhmWq+EqmnDnQ8
	aaGFAa17G/1OA20/ic56M2nMgBqQ3y/CDFX0o+9eptFdOKBi7srzqrdmyMahZvrMpDhyxkY+DW087
	mEgqxQ4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKHM-00000002pdD-0iAy;
	Sat, 12 Dec 2026 10:24:36 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKHJ-00000002pcL-1YoW
	for linux-i3c@lists.infradead.org;
	Sat, 12 Dec 2026 10:24:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v8OH4QlogLhcrc4ELWrEzNhlSIKStzp99xOgDw6upqW5MdZ6/2P3gRAPu3LmvQKEyVviQlXtgQl9KfUB+imjvaU5iqHM0sJrB3JFCZbbSTRrINAtIc9cWn9adaWCOaocB+SUQNjWblBujvB6+7uqCaPj+ULiFrxD7OncR8Dim4uiu7BE0J6hRjcxQaqrXIS5U9hSJQnfLPc+RstkhQNPkDpRmUFA3ugqRr1MPyAHqgZ/26dCT/r5vdefR6DdGA1RU5pZtr2e6uTkZWsjUZ+tbxyLptJQn7wFSMb4S0is6/wNqnxJDt2u+xsaNyku8cQdCkHhSnzSHCrdHe4k1MRUOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HwcpNwTD/hCUlN3TvERDf3bxbGWMsdS2ixmU90jUiM8=;
 b=bGoWwakkn89M8qm75n9qakrc9oZNrDxNtzTNAaF7ZJ6UNVdMZEFHu8BM4E1Y77QbT8qP9PID9nRxQMZTZewylf8P9NeoWmKtbM/szRSZ2URGf++KHVm+bhNpylDWVtShLrzV0MH9f//iGYSY4QzNtjTLYVk+gka6MlSnn9GKwJ1bJ4tu10tgfVZXka94xeDSl9sZdZ1QrpRD/nWxsD60F6N0vjgaexDuCIqrpYFl0Nt51fGnKeWleBq3G18v902W62wv3vBZJXAaji6mwNIUPCkw5i3HXu91gRnHswXQsPj/BPo7k86L51it6TLc5/7A7ogTWF1P9qVW7Wft4wgc+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HwcpNwTD/hCUlN3TvERDf3bxbGWMsdS2ixmU90jUiM8=;
 b=U9KwZcQi0v51hFzRyRjC8S6n5EyAV4KBQTR71VZs6rrLvU8uB5bGZhktl45RvYmMDkRvJAE2LYFwD25VSzfYSeJyzVYuDDkllrJKlTKG7kiZPAfwQG3+w/p1x8QgMjj5kdlxK+zmuQQu7GZHGuUP46dw9DdB/N7IuFFXTFf/ZTk=
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com (2603:10a6:800:212::5)
 by VI0PR83MB054210.EURPRD83.prod.outlook.com with HTTP via P2P; Sat, 12 Dec
 2026 10:24:26 +0000
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81]) by VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81%4]) with mapi id 15.21.0731.000; Sat, 12 Dec 2026
 10:24:26 +0000
From: Felix Marti <felix.marti@microsoft.com>
To: "sashiko-bot@kernel.org" <sashiko-bot@kernel.org>
CC: Alexandre Belloni <alexandre.belloni@bootlin.com>, "Frank.Li@kernel.org"
	<Frank.Li@kernel.org>, "Frank.Li@nxp.com" <Frank.Li@nxp.com>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"bbrezillon@kernel.org" <bbrezillon@kernel.org>,
	"zbigniew.lukwinski@linux.intel.com" <zbigniew.lukwinski@linux.intel.com>,
	"adrian.hunter@intel.com" <adrian.hunter@intel.com>,
	"jk@codeconstruct.com.au" <jk@codeconstruct.com.au>,
	"matt@codeconstruct.com.au" <matt@codeconstruct.com.au>
Subject: Re: [PATCH 1/4] i3c: master: decouple IBI work items from controller
 slot pools
Thread-Topic: [PATCH 1/4] i3c: master: decouple IBI work items from controller
 slot pools
Thread-Index: AQHdiiL2RFZ4j1NIDEWw2Dst1yZFsQ==
Date: Sat, 12 Dec 2026 10:24:26 +0000
Message-ID: <VI0PR83MB059028098A226A930296285CF2522@VI0PR83MB0590.EURPRD83.prod.outlook.com>
References: <20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com>
 <20261212-i3c-core-v1-1-3a2b9a91ae74@microsoft.com>
 <sashiko-outbox-265345@kernel.org>
In-Reply-To: <sashiko-outbox-265345@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: VI0PR83MB0590:EE_|VI0PR83MB054210:EE_
x-ms-publictraffictype: Email
client-request-id: 649a1802-e1d6-4b45-9e9b-9307bcb8bb1f
request-id: a7ec6fce-570d-4006-dcc2-08df583a1912
x-ms-office365-filtering-correlation-id: a7ec6fce-570d-4006-dcc2-08df583a1912
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|11063799006|4143699003|261009223027099003|261022105027099003|38070700021|22082099003|18002099003|56012099006|261026121527099003|261028144727099003|261026140227099003|10067099003|7146999003;
x-microsoft-antispam-message-info: UY15IQVJqImiuXaN+ypNM2MfxiQkGJXXTRZK8FEUra4wzh0+ovae+Y6X6FRSuUBXU4w11MgqQJ9Mp6EyGjtMvS74IF1BPx2fKZDHQJuYSQKDrwFOWDoTjLhYwb/pybBal6QlnZCl3tlx1yho/F7RfLQtwWQuPLuNUI1hd/z6xDwoU3UumP2qcHOjfdqRWAz1eu7hTUa4slC031rQcsP/JBdRClKoRg+Ue2ps42WG1ue59d5R8+tz89LPBfJYN5x1H7wVZLbDtd0aBfvJrWZxId2hWMW6qkle5osYVWWzxjqe51VzZI/DVDbJjDEZXk261pudotpneclMGUms6iRCUg99QRimni6wTfS8xptQb5cCegpzCRtLANd1FzZkkzFAGHMMxlP4rK9WPTJ+2mFdScdeMGjNZZIvm72IapZ8e24DNcT5Wgh709P5Z6QBPjaoPKxPSeUnngStxzf1z3Zv8V3FTUXp5Wj/u5Q5tVfBccmNqNMsaSZibfnTuzb8crSPy8e4u/x18grFLdULBmHafS5IYAMPi1JdJmfoMWF4c+YCnTQvRY3ScisW5O8fjVq7PXUe8TQh9YO28ZckilfihSFxBVHskGuQs5izlgJiWPL7mFVd/RqEnL+zEGyKSMJhFz6lzZ6aNejyn+x9GocXuvzKULXnUQl5xfFzOwsnl1bjYreNine17Du+4mwOlvKh7V/Ff3bEqM9mD9R6CfCsdBJtjIBbJMDxqiMbc1Jt8NA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(11063799006)(4143699003)(261009223027099003)(261022105027099003)(38070700021)(22082099003)(18002099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(10067099003)(7146999003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?Windows-1252?Q?j5bS0wGXZ/IgrRI5jiOdoSzH5z3CC8lpi79qy0Efkl21aROBhUyUTEli?=
 =?Windows-1252?Q?6qxYk5UFFSdgWvWNcvAgpwY7S644AMI3ul/M4Kt3P0mQdnO8jNrESFce?=
 =?Windows-1252?Q?xDz7rTD2uXx4dc/Pnwpijeznaz067cHytfID/irqlwTGQEGA0BxmZk9w?=
 =?Windows-1252?Q?ea7IbHuvTCWp7lSTJPgZCSDUCZDgy8lTH4x5RJDhBSHnLV0MK3JXKtYF?=
 =?Windows-1252?Q?3qs4V4aQgeuJ4RREnq6/rNasm4XuWE4EHzSAN3bSHijbGwOZq6a5VO8E?=
 =?Windows-1252?Q?s0N7iIMFQNkWFuM82PcUDU3ahWOnyRB2yiKqibmURf0V0GXAeFc9byw5?=
 =?Windows-1252?Q?8jeQ8M4xkwdOm/f9GYMTJv+Pmup852vqrg0i6Y2TEv6dTOGUaqOecCX1?=
 =?Windows-1252?Q?yIKFMeZOA9H2HMgCjbGIf+lgVDE1asaXIRM+1U92L4uNd6dPvcYPTMX1?=
 =?Windows-1252?Q?18s22DS3GCQpDo12QGskhRYkZJ/ot8DpC63nZli3iFUmy+fl4PgbX/qv?=
 =?Windows-1252?Q?FdZGRwgjan7y0Xg9fmZXr4J7y+Ixye0NwoA/6FfMdEjnnilAvuBfoll+?=
 =?Windows-1252?Q?mA+5fvGLOBZ9NqPTLccP2m8WrD81upWnPc0frP7zUaD7EQ5zv7ZfwaEv?=
 =?Windows-1252?Q?jYXCi7PTR8BMF/KrFpsP+QapVzGqamglahRqWvOem7fk85Ijun0kV7YU?=
 =?Windows-1252?Q?cA7IIHMc4T2Tl9IJ1jmXYutlJWCTmTx85+jC2XjxWOwwXSGzP/AgtkKL?=
 =?Windows-1252?Q?hELkdavu4AZL4dMixe0v4ZjOtm0ZX2j33MLMNCPHbNGSTLKnwH1P7xpo?=
 =?Windows-1252?Q?dpsdVbL0fadnY/AXtvxz9NXJ+scUD5mILuOSjhvcok0wmidhLExnT0Fl?=
 =?Windows-1252?Q?D75RQP5vZ9P75seyCcdQddgjLoTqOUItXNodZiUPFqMWHoRojA7+W7NO?=
 =?Windows-1252?Q?bIzc0gRv0QT00Il1o7wsYMJB2axhcPDLO5JTJR5mf8MxUQW7W1LsAfuS?=
 =?Windows-1252?Q?Tk+E/n6ydHPweBFKunqGMCvpdn5mSYUDMKk+tEBzq0nNfV6Vprmy3LD/?=
 =?Windows-1252?Q?EO6nE+mILD7Oo+ZZWDqzeOqo9d3UzHG/N5rq9zmy2AsFSaMulAjcd6NV?=
 =?Windows-1252?Q?idtOf/I0Op4xiteqsOHC39umbllnBmsArJ4o6myRZNINUVtMZG382hK9?=
 =?Windows-1252?Q?RmaTGo8iSYZBaZo1jU0BmeI++C2VdRynEHbnwResXTfbKEycFWxgeWc1?=
 =?Windows-1252?Q?92eKeBCYafty1NeoMIPL16VDwYxX8t1cIYVzMkPbT1Fwyyy+1z68s7cS?=
 =?Windows-1252?Q?Vus2ibjJNbknwG6nj4XVa2L+PTM3W5iKZZpL4oK7hie9l4xpbmucjZoe?=
 =?Windows-1252?Q?n/srrBeJnryI3jVpW9IAO9pGD1NB+LnCZkqTi80MFf/yYJ70J4B9veVj?=
 =?Windows-1252?Q?zQFyBY27P+E4BjQoRWNCrYxRIj2W+PZXfyE6JHuT2VmguTHXRTguz/5E?=
 =?Windows-1252?Q?spKuZ8MpxfiOZ2g9tv8rIb2GfcuGVFi+/+QTiUCfUcaKUaVUs3iMdgjH?=
 =?Windows-1252?Q?id/Fq/cnoT4lVkenkoNintckdA0G+/xIil13ObWSo/hQhRzNNR4nHG5Q?=
 =?Windows-1252?Q?540LUoF3D9rob/Euwrmq6vk8lAgNpz6zXcghNqm2w2skEX+Jc4/zAuIz?=
 =?Windows-1252?Q?wEn/8dwHcJGddYuJsFrL15w8a9V/g9l4mKScUMWjawDp8yAjIeHG0lYm?=
 =?Windows-1252?Q?TQubOQXlYWuIH45HDKxxHH5QX+5LIEst+uvNHJAUwzB+UURqzUXQ7YiS?=
 =?Windows-1252?Q?Qb6MgQ=3D=3D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VI0PR83MB0590.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7ec6fce-570d-4006-dcc2-08df583a1912
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 10:24:26.0835
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eZUEjgWWOYUlKDqPhbGlvldt3Xbaj3KR3Y2XUEpJ24cCqrJTDildr5ErLO06lsf4gP5oINNHPnajYHwIbnCdu8vlI5IWk0BewvZmNQ9MXXc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR83MB054210
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_022433_424480_428CE1C3 
X-CRM114-Status: UNSURE (   6.32  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="windows-1252"
Content-Transfer-Encoding: quoted-printable
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 09:59:58AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can i3c_dev_recycle_ibi_slot_controller() here dereference a NULL or freed
> controller IBI pool?
>
> When READ_ONCE(dev->ibi) is NULL, no live controller pool exists because
> dev->ibi is published before master->ops->request_ibi() allocates the pool
> and cleared only after i3c_dev_free_ibi_controller_locked() frees it.
[...]
> Even when dev->ibi is non-NULL, all exit paths drop ibi->queue_lock and
> rcu_read_unlock() before recycling the slot, while i3c_dev_free_ibi_locke=
d()
> immediately frees the controller pool without waiting for in-flight
> i3c_master_queue_ibi() callers.
[...]
> Would skipping the recycle when dev->ibi is NULL and recycling inside the
> RCU read-side critical section, paired with clearing dev->ibi and calling
> synchronize_rcu() before master->ops->free_ibi(), avoid touching a freed
> pool?

Good catch =97 both points are valid:

1. When READ_ONCE(dev->ibi) is NULL, i3c_master_queue_ibi() must return
   without calling i3c_dev_recycle_ibi_slot_controller(dev, slot), matching
   the pre-patch !dev->ibi early return.
2. Keeping i3c_dev_recycle_ibi_slot_controller(dev, slot) inside the
   rcu_read_lock() critical section and waiting via synchronize_rcu()
   before invoking master->ops->free_ibi() prevents an unsynchronized
   controller ISR (such as svc_i3c_master_ibi_isr()) from recycling into a
   freed pool.

One small adjustment relative to clearing dev->ibi before ->free_ibi():
i3c_hub_free_ibi() checks data->parent_desc.ibi (and calls
i3c_dev_free_ibi_controller_locked(&data->parent_desc), which checks
dev->ibi) to tear down the parent controller's IBI state. Tracking a
boolean ibi->pool_active flag on the shared struct i3c_device_ibi_info
instead =97 checking (!ibi || !READ_ONCE(ibi->pool_active)) and keeping
i3c_dev_recycle_ibi_slot_controller() inside rcu_read_lock(), paired with
clearing ibi->pool_active and calling synchronize_rcu() in
i3c_dev_free_ibi_controller_locked() prior to master->ops->free_ibi() =97
closes both races while keeping desc->ibi and data->parent_desc.ibi intact
across ->free_ibi().

I have tested that fix under 2-SMP PROVE_LOCKING and will include it in v2
once initial review on patches 3/4 and 4/4 completes.

Thanks,
Felix

-- =

linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

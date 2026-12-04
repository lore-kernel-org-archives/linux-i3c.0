Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EE8606A32C
	for <linux-i3c@archiver.kernel.org>; Fri,  4 Dec 2026 13:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DW3cENwN;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=AdLXWGCx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CAs2Y4Bst2OZKcWK9etXLxfXE1opNETYoZPN4foKFQw=; b=DW3cENwNHRcSB8NiRSB4Ddt0a6
	+uqdewW3FizksT4DH147Q0GJH3WIpLDMvIsDma1zWmqUmFolmI6XCu2yTVwNelZOkzxN8Q9DoArdO
	SGLX/+OkT3f5WXIHxOB4LC3bUSuX3UVsJcLcZoSIml5P4ivQNiwmiR2GjwrrfzpvyD2ZhiMJIUCS5
	Bt+kxviabszB7ZqArhYx7834pvQ6URelxriTm2ZhGq8/v5tp7XGbdkUyjNkeusS1ALwdFUSLAikuK
	vQeNUp2e5XvXJByFqLY/jK23lTbMtRDbgIQHyL7WujvC5QCKqvjA9URgV3yOXSEQwj+PxRw6ufGBx
	BmHmsTxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTFV-00000000NRJ-1Epm;
	Fri, 04 Dec 2026 13:22:53 +0000
Received: from mail-japanwestazlp170110001.outbound.protection.outlook.com ([2a01:111:f403:c407::1] helo=OS0P286CU010.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTFS-00000000NNp-17KY
	for linux-i3c@lists.infradead.org;
	Fri, 04 Dec 2026 13:22:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l69CRI8AL3izqdns/RPFIJqvNB7ANH8QY4VJ/QpTmxSRco7WXNzIgvy0vMmU2EBnFCjmeFSMIG3AQQEaiQSRErXF9jU7itiMqPxAb3u0fy4CR57M1SWeOxrmLKa6kQbBySYtfjPHTVvwYheRmnH6BQ6XiZiuFgScdlt+wtI0FidLXPqLEKbhRMzNrfL0iEjSlkJgzwUgF93ErJJGtLrgARr5oUD0sZeRG6m/m8Xl098Lwp9zd6oZqOoCh0kljh/OoTr+OkCUnaBPDNQ49QpAHyl3NK6fJsqA9aeSQWyfECs5XLzUi7yCC/10v1hgIV/tuJgLXjRzrFGHkP5/Ds+jfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q5PfgWnSW9wL6iZf4Vfmv9Xt4t9R+T9rJk+Y6oKN0FA=;
 b=gMePfvz9PC1CCkjRf+OFIcCwG0BcHlMGrMpz3M5fzXChslFp1RHe36No9GrXqImzz8qXy+mIlKlLsfv/J18ndyBVGlJ2JNldwOaoZfYJaJiGA45C3ObegfC3B7Ig/t+mSGAhy5J+Zpr6KRVPZgMhvpRn1cIDeiWkH253u5Mkee26Usj3O6+B0eg1O8zytNAyUGN2s82QkYV+EAHwhjszEKLgN83MKgdfMizSaMs0DE9wSpgBl695Ju8oPZbiYi0+HzIZHmNbW9T8zEXhZBK3H79E5xm8EdE4BGd1l6CUtNCaeUjaT9waF1ieh6irK1uiDaDI1v7GvnyZvRaQjURdkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q5PfgWnSW9wL6iZf4Vfmv9Xt4t9R+T9rJk+Y6oKN0FA=;
 b=AdLXWGCxtwYqHGQUFqhjVyHGqieMTBmC4jV24Chwea0nsv9reqlcQoL1kD4Y4p6mJZYuG7tk8pHZkLGU+sOn971j8mbkPoQIlPALsEZEPOBq/fL1Wh8wqW6hzc31EjnnwSaei47UGzqeowbIGryyKjT3bs76GgVkEp8KVH2R/EI=
Received: from TY4P301CA0123.JPNP301.PROD.OUTLOOK.COM (2603:1096:405:37e::6)
 by OSZPR01MB6645.jpnprd01.prod.outlook.com (2603:1096:604:fd::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:22:29 +0000
Received: from TYO1EPF00005023.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37e:cafe::48) by TY4P301CA0123.outlook.office365.com
 (2603:1096:405:37e::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:22:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005023.mail.protection.outlook.com (10.167.240.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 13:22:28 +0000
Received: from [192.168.1.82] (unknown [10.226.93.179])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 5DE8C3000226;
	Fri,  4 Dec 2026 22:22:20 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Subject: [PATCH v3 0/6] i3c: renesas: Add RZ/G3L support
Date: Fri, 04 Dec 2026 13:22:00 +0000
Message-Id: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-0-f502c6f6947d@renesas.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NwQ6CMBAFf4X0bE1ZaAFP/ofx0JYFapSSLjYaw
 r8LeNGL8TjJezMTIwwOiR2SiQWMjpzvF8h2CbOd7lvkrl6YgQCVChC8dtFzojZcB0vBcqiU4i6
 z3FhdSpOXTZVnbLkPARv32NSn85vpbi5ox9W3LjpHow/PrR3TdfdHJqZc8EzovGhAokzlMWCPp
 Glv/Y2toQifKvVDBYsKsFCmLEBUxnyr5nl+AbEgC0IfAQAA
X-Change-ID: 20261020-divo-ssgrlpcsrc-2966-i3c-bca85b48f943
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>, stable@vger.kernel.org, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796390540; l=3505;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=oKzTttJaSWIcqXWD0M9n280mU8mtok2KU8Ptaq9VfhI=;
 b=PnIXs7m6MryAcsMa2ehXExn+W2FOQ+CZq9bdD0GgErnHoaRfR+vWxDuOtag7Rv483FXOjqjaN
 nwRQqJeyDqyD9em0agLeQNMwQYpndvMLkTZ219T0nehVuPLDR5vofc+
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYO1EPF00005023:EE_|OSZPR01MB6645:EE_
X-MS-Office365-Filtering-Correlation-Id: ac18cbb6-b1bf-46e8-a8d4-08df5209a53b
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|376014|7416014|82310400026|23010399003|1800799024|261009221227099003|261009223027099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003|261021123027099003|261022075727099003|10067099003|261102123227099003|56012099006|11063799006|3023799007|6133799003|13003099007|18002099003|921020;
X-Microsoft-Antispam-Message-Info: 9zxCCjhv//nyRcN5A5vC3MyQmV54MUlO617fQMLpsAeipCOq0OzcPbYX7seIFNYEHN0GHBeMF8J1AQfUk92vA345qYD1jRy/hDPlkClRv2l7v7dlqrMni/cl++xOjnMM+k6617mbeUeITJcYFtWxu8knfeUojTejUfpkpGXdl6+jyEL03W8iXKyCvIk2P1wwEldWCF947oiAxBkfswowjAXOnwcWABkh+X+RAC7KvUl7bgauiWEBtu9LutYIEzxf37Fqpivimvu94tS3WeGNoHeq3hy6cgIXHuO3ZLcURdSgn6YZtGL+JsLebRsfgi2yliI1RzFyhlWW43p4698EbO+UUOw8VXK+xjdatXXcVH39UfJ+vJg1HYu06omJ65oLzkqLugzse9kT1lUIgyva5iucIF2FEMqBprmB+cltNqwbF6ZLfwWY3Ev5QLS67RK/Cq4q2J4GBB3a4dmxEFqiy71L9XEbps0OGymP2VhDzRiYZinWFmsigHxaPZngzskYGcQvGWhUs/ghdpjbZj3nhXbf9pKDep3k/NetqqoIHrXPw+iYiy8WNpyyT4Wjkt29epB5dgnOrQRjvW7QGcrrvEL2QTaAfyeRJjcFmXR6zZB3jcKmQUViIF1TG6fPmqvWpYvCzJ0L066v0rj7UxTmBKXJTlEP01B4e4YPPbOmPbzr/PRR4+QhEaq/OI3SOeKO
X-Forefront-Antispam-Report: CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(82310400026)(23010399003)(1800799024)(261009221227099003)(261009223027099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261021123027099003)(261022075727099003)(10067099003)(261102123227099003)(56012099006)(11063799006)(3023799007)(6133799003)(13003099007)(18002099003)(921020);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2MPqVJFuyjeDnM2g3KmuCovBJm9bcFWzaHq2x0rjoVGmF2STkJLV/clnosd6Kkc5EfHHzq7TrQ6l/HTrTGIJBAPfUM03YBPBfd/qNx1la9DYXNEigEO6Ydu5Dx5intqq6Jp+lVO0QDVZ8/Igr65O0uPaz7Czmjv5EeclNL8LZNCcLolLh+PmoFHC5cITTSC4pQLqujOjz8DjaqRziNU5gVomRQHreF8pGYMcLonjZq6/3vmYNG3yjl5umupfiahrrglIByXGXW1sVOIYfTxBcjNiw9BakGpm86QIwM0e1RatVMsH3sjc85UWuqvA8LE8Bmh5eMw1g95gYlWZ4vXzN8v0Zgw5/RoU5f3IDTp/L9Gm6OadoEz+Y5x5GJVMlFIathFl+TZZMNHqRY9JOqAoNrCAHcIz/d/8G+Z4q11Z1Pktcy8PRKc1NR8KCsolAMFW
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:22:28.9717
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ac18cbb6-b1bf-46e8-a8d4-08df5209a53b
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005023.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSZPR01MB6645
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_052250_411077_27E810C0 
X-CRM114-Status: GOOD (  16.09  )
X-Spam-Score: -1.0 (-)
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgp0aGlzIHNlcmllcyBhZGRzIEkzQyBzdXBwb3J0IGZvciB0aGUgUmVuZXNhcyBSWi9HM0wg
KFI5QTA4RzA0NikgU29DIGFuZAplbmFibGVzIHRoZSBjb250cm9sbGVyIG9uIHRoZSBSWi9HM0wg
U01BUkMgRVZLLgoKSXQgc3RhcnRzIHdpdGggYSBkcml2ZXIgZml4LCB3aGljaCBpcyBpbmRlcGVu
ZGVudGx5IGFwcGxpY2FibGUgYW5kCm1hcmtlZCBmb3Igc3RhYmxlOiBvbiBhIHB1cmUgSTNDIGJ1
cywgdGhlIEkzQyBjb3JlIGxlYXZlcyB0aGUgSTJDIFNDTApyYXRlIGF0IHplcm8sIGFuZCB0aGUg
ZHJpdmVyIHVzZWQgdG8gZGVyaXZlIGEgemVyby13aWR0aCBvcGVuLWRyYWluIFNDTApmcm9tIGl0
LiBJdCBub3cgZmFsbHMgYmFjayB0byB0aGUgMSBNSHogRk0rIGxpbWl0IGluc3RlYWQuIFRoZXJl
IGlzIGFsc28KYSBzbWFsbCBjb3NtZXRpYyBwYXRjaCByZW1vdmluZyBhIGNvbW1hIGFmdGVyIHRo
ZSBzZW50aW5lbCBpbiB0aGUKY29tcGF0aWJsZSB0YWJsZSwgZm9yIGNvbnNpc3RlbmN5LgoKVGhl
IHJlc3Qgb2YgdGhlIHNlcmllcyBhZGRzIHRoZSBEVCBiaW5kaW5nc2FuZCB0aGUgU29DIGFuZCBi
b2FyZCBkZXZpY2UKdHJlZSBzdXBwb3J0IGZvciBSWi9HM0wuIFRoZSBkcml2ZXIgb25seSBjb25z
dW1lcyByZXNvdXJjZXMgdGhhdCBhcmUgY29tbW9uCnRvIHRoZSBSWi9HM0wgYW5kIHRoZSBSWi9H
M1MgKFI5QTA4RzA0NSkgKHRoZSB0Y2xrIGNsb2NrLCB0aGUgcHJlc2V0biBhbmQKdHJlc2V0biBy
ZXNldHMgYW5kIHNldmVuIG5hbWVkIGludGVycnVwdHMpLCBzbyBubyBkcml2ZXIgY2hhbmdlcyBh
cmUgbmVlZGVkOgp0aGUgUlovRzNMIGlzIGRlc2NyaWJlZCBieSB0aGUgU29DLXNwZWNpZmljIHJl
bmVzYXMscjlhMDhnMDQ2LWkzYyBjb21wYXRpYmxlCndpdGggYSBhbGxiYWNrIHRvIHRoZSByZW5l
c2FzLHI5YTA4ZzA0NS1pM2MgY29tcGF0aWJsZSBvZiB0aGUgUlovRzNTLCB3aGljaAp0aGUgZHJp
dmVyIGFscmVhZHkgbWF0Y2hlcy4KClRoZSBib2FyZCBlbmFibGVtZW50IGlzIGd1YXJkZWQgYnkg
dGhlIFNXX0kzQ19FTiBzd2l0Y2gsIGFzIHRoZSBwaW5zCmFyZSBzaGFyZWQgd2l0aCBSSUlDMyBh
bmQgdGhlIGF1ZGlvIGNvZGVjIGJlaGluZCBpdC4KClRoZSBJM0MgSS9PIHZvbHRhZ2UgY2FuIGJl
IHNldCB0byAxLjJWIG9yIDEuOFYgb24gdGhlIGJvYXJkIHRocm91Z2gKdGhlIFNZUy4zIChJM0Nf
SU9WUykgc3dpdGNoLiBBcyBzb2Z0d2FyZSBuZWVkcyB0byB0ZWxsIHRoZSBwaW4KY29udHJvbGxl
ciB3aGljaCB2b2x0YWdlIGlzIGluIGVmZmVjdCwgdGhlIHNlcmllcyBhbHNvIGFkZHMgcGluCmNv
bnRyb2xsZXIgc3VwcG9ydCBmb3IgdGhlIEkzQyBwb3dlciBzb3VyY2Ugb24gUlovRzNMIHRvZ2V0
aGVyIHdpdGggdGhlCm1hdGNoaW5nIGJvYXJkIGRldmljZSB0cmVlIGNvbmZpZ3VyYXRpb24uCgpQ
YXRjaCA2IGRlcGVuZHMgb24gdGhlIGJpbmRpbmcgaW4gcGF0Y2ggMyBhbmQgdGhlIHBpbmN0cmwg
c3VwcG9ydCBpbgpwYXRjaGVzIDTigJM1LgoKU2lnbmVkLW9mZi1ieTogRGlvZ28gSXZvIDxkaW9n
by5pdm8uc3hAcmVuZXNhcy5jb20+Ci0tLQpDaGFuZ2VzIGluIHYzOgotIFJlYmFzZSBvbiB0b3Ag
b2YgbmV4dC0yMDI2MTEyNwotIERyb3Agb2xkIHBhdGNoIDQgZnJvbSB2MiBhcyBpdCB3YXMgYWxy
ZWFkeSBtZXJnZWQKLSBGbGF0dGVuIG1hc2sgc3RydWN0IGluIG5ldyBwYXRjaCA0Ci0gTGluayB0
byB2MjogaHR0cHM6Ly9wYXRjaC5tc2dpZC5saW5rLzIwMjYxMDI2LWRpdm8tc3NncmxwY3NyYy0y
OTY2LWkzYy12Mi0wLTJlNzZiODcyMDliYkByZW5lc2FzLmNvbQoKQ2hhbmdlcyBpbiB2MjoKLSBE
cm9wIHRoZSAiaTNjOiByZW5lc2FzOiBBZGQgUlovRzNMIHN1cHBvcnQiIHBhdGNoIGFuZCBleHBy
ZXNzIHRoZQogIGNvbXBhdGliaWxpdHkgb2YgdGhlIFJaL0czTCB3aXRoIGEgZmFsbGJhY2sgdG8g
dGhlCiAgcmVuZXNhcyxyOWEwOGcwNDUtaTNjIGNvbXBhdGlibGUgaW4gdGhlIGJpbmRpbmdzIGFu
ZCBpbiB0aGUgRFRTLCBhcwogIHN1Z2dlc3RlZCBieSBLcnp5c3p0b2YuCi0gU3BsaXQgdGhlIGNs
b2NrIGFuZCBpbnRlcnJ1cHQgY29uc3RyYWludHMgaW4gdGhlIGJpbmRpbmdzIGludG8KICBzZXBh
cmF0ZSBpZi9lbHNlIGJsb2NrcyB0byBoYW5kbGUgdGhlIFJaL0czUyBmYWxsYmFjayBvbiBSWi9H
M0wKICBub2Rlcy4KLSBTb3J0IHRoZSAmaTNjIGFuZCBpM2NfcGlucyBub2RlcyBhbHBoYWJldGlj
YWxseSBpbgogIHI5YTA4ZzA0Nmw0OC1zbWFyYy5kdHMuCi0gTGluayB0byB2MTogaHR0cHM6Ly9w
YXRjaC5tc2dpZC5saW5rLzIwMjYxMDIwLWRpdm8tc3NncmxwY3NyYy0yOTY2LWkzYy12MS0wLTMw
YTQ3ZjI1ZTUxNUByZW5lc2FzLmNvbQoKLS0tCkRpb2dvIEl2byAoNik6CiAgICAgIGkzYzogcmVu
ZXNhczogRml4IHplcm8gSTJDIFNDTCByYXRlIG9uIHB1cmUgSTNDIGJ1c2VzCiAgICAgIGkzYzog
cmVuZXNhczogRHJvcCBjb21tYSBhZnRlciBPRiBtYXRjaCB0YWJsZSBzZW50aW5lbAogICAgICBk
dC1iaW5kaW5nczogaTNjOiByZW5lc2FzLGkzYzogQWRkIFJaL0czTCBzdXBwb3J0CiAgICAgIHBp
bmN0cmw6IHJlbmVzYXM6IHJ6ZzJsOiBTcGxpdCBTb0Mtc3BlY2lmaWMgbWFza3MgaW4gc3RydWN0
IHJ6ZzJsX3JlZ2lzdGVyX21hc2tzCiAgICAgIHBpbmN0cmw6IHJlbmVzYXM6IHJ6ZzJsOiBBZGQg
UlovRzNMIHN1cHBvcnQgZm9yIHNlbGVjdGluZyBJM0MgcG93ZXIgc291cmNlCiAgICAgIGFybTY0
OiBkdHM6IHJlbmVzYXM6IHI5YTA4ZzA0NjogQWRkIEkzQyBzdXBwb3J0CgogLi4uL2RldmljZXRy
ZWUvYmluZGluZ3MvaTNjL3JlbmVzYXMsaTNjLnlhbWwgICAgICAgfCAyNyArKysrKysrKysrKy0t
LS0tLQogYXJjaC9hcm02NC9ib290L2R0cy9yZW5lc2FzL3I5YTA4ZzA0Ni5kdHNpICAgICAgICAg
fCAzNSArKysrKysrKysrKysrKysrKysrKysrCiBhcmNoL2FybTY0L2Jvb3QvZHRzL3JlbmVzYXMv
cjlhMDhnMDQ2bDQ4LXNtYXJjLmR0cyB8IDIxICsrKysrKysrKysrKysKIGFyY2gvYXJtNjQvYm9v
dC9kdHMvcmVuZXNhcy9yemczbC1zbWFyYy1zb20uZHRzaSAgIHwgIDQgKysrCiBkcml2ZXJzL2kz
Yy9tYXN0ZXIvcmVuZXNhcy1pM2MuYyAgICAgICAgICAgICAgICAgICB8IDEyICsrKysrKy0tCiBk
cml2ZXJzL3BpbmN0cmwvcmVuZXNhcy9waW5jdHJsLXJ6ZzJsLmMgICAgICAgICAgICB8IDIyICsr
KysrLS0tLS0tLS0tCiA2IGZpbGVzIGNoYW5nZWQsIDk2IGluc2VydGlvbnMoKyksIDI1IGRlbGV0
aW9ucygtKQotLS0KYmFzZS1jb21taXQ6IGU1YWFkMmJkYmJlZTc4MzYxMWQzMjU5OWY4OWNlYTNm
MTJmOTU5M2QKY2hhbmdlLWlkOiAyMDI2MTAyMC1kaXZvLXNzZ3JscGNzcmMtMjk2Ni1pM2MtYmNh
ODViNDhmOTQzCgpCZXN0IHJlZ2FyZHMsCi0tICAKRGlvZ28gSXZvIDxkaW9nby5pdm8uc3hAcmVu
ZXNhcy5jb20+CgoKLS0gCmxpbnV4LWkzYyBtYWlsaW5nIGxpc3QKbGludXgtaTNjQGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1pM2MK

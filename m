Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B6C606A68A
	for <linux-i3c@archiver.kernel.org>; Fri,  4 Dec 2026 08:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gfm1/yf9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ws03JXJ6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LSLkoBqp4PIr0N4kelQvtLSiXUFxf4TNbFlZTxXJHJs=; b=gfm1/yf9cxQYD5FKuQ/jwFD4Uk
	GWk7r7Js2ptgBsUHxcW1ub2qJH3mo1y6zlhMDavoIIS+ngJiKB/rnTF9ScHB+hCIqE4FqFef4C8At
	taYKM32MaQbF/O91H9+ic9DGRMXaaIXPNBPQTMWyy5hx5/GJfF6Ph4kNgIuBaZZx7HbfoTzCvtVMt
	7VNmWP4+F8GNdHeIz6ZvHYkLsECbqnCeXig0boaccbrBOyh1SzYNAtt6ZLMeGK/42mihqL9RAcCWp
	jsjZIc4T7rz5aECvl1HfH+W+QdSJW9GRtZfV2Yy1REalSLPTPGwTYhNJ02dzwcqpp/Q8EvuiGXfQi
	09PfOW1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOyI-0000000HDSe-1Cqs;
	Fri, 04 Dec 2026 08:48:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOyG-0000000HDQL-1CDv
	for linux-i3c@lists.infradead.org;
	Fri, 04 Dec 2026 08:48:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0EFAD45981;
	Fri,  4 Dec 2026 08:48:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C70A11F0093B;
	Fri,  4 Dec 2026 08:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796374127;
	bh=Z4tMeGjFzBt8APQkoLu9jryG9Ige3L2IBeV9j8yYbEs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ws03JXJ6MbYNsRt1oMGjrpinsdwl28ETwpwMFg4JpHPrEmvTM44HH8zb1/xl/eM/1
	 2VZZq7Fi9/1blOHUzFSkA1Ye+bbcBwCTb5yHrtKnfbU0anZ4mUTh5fG4EG3gUGft8W
	 mGhO1sQtTH52kEZ16plpYlLW9HxA0i8hsvtrvRl3qqK7Fh0c4Z0FKpgDgaCzKaTdv3
	 NdJMIeEp4A5pY+EriErSxHLIHxyrfed7h5Ocry8Yi4sTDkwi3uIP4L9YhKaPfqQngJ
	 6qBAVtuzuHLsqOzjD9Oy072zAz4tCY+AYjQgCITkTWF2DByGRe49jQDhFo88UBou6H
	 8uSskayVbHueg==
Message-ID: <sashiko-outbox-249434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] i3c: mipi-i3c-hci: add Microchip quirk to set
 response buffer threshold
To: "Manikandan Muralidharan" <manikandan.m@microchip.com>, linux-i3c@lists.infradead.org
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261204083449.933526-4-manikandan.m@microchip.com>
References: <20261204083449.933526-1-manikandan.m@microchip.com>
 <20261204083449.933526-4-manikandan.m@microchip.com>
Date: Fri, 04 Dec 2026 08:48:47 +0000
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gaTNjOiBtaXBpLWkzYy1oY2k6
IGR1cGxpY2F0ZSBIQ0lfUVVJUktfTUNIUF9SRVNQX0JVRl9USExEIHF1aXJrCi0tCgpjb21taXQg
NmY0MmY5MjM2MjMxOTVhZTUyYjRlYjE3NmRmOWNiNGJjYTJmMDMzOQpBdXRob3I6IE1hbmlrYW5k
YW4gTXVyYWxpZGhhcmFuIDxtYW5pa2FuZGFuLm1AbWljcm9jaGlwLmNvbT4KCmkzYzogbWlwaS1p
M2MtaGNpOiBhZGQgTWljcm9jaGlwIHF1aXJrIHRvIHNldCByZXNwb25zZSBidWZmZXIgdGhyZXNo
b2xkCgpUaGlzIGNvbW1pdCBhZGRzIGEgbmV3IEhDSV9RVUlSS19NQ0hQX1JFU1BfQlVGX1RITEQg
cXVpcmsgZm9yIE1pY3JvY2hpcApTQU1BN0Q2NSBhbmQgdXNlcyBpdCBpbiBfX2hjaV9waW9faW5p
dCgpIHRvIHByb2dyYW0gUVVFVUVfUkVTUF9CVUZfVEhMRCB0byAwCmluc3RlYWQgb2YgMS4KClsg
Li4uIF0KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvaTNjL21hc3Rlci9taXBpLWkzYy1oY2kvaGNp
LmggYi9kcml2ZXJzL2kzYy9tYXN0ZXIvbWlwaS1pM2MtaGNpL2hjaS5oCj4gaW5kZXggMDEzN2M5
MWU4NGNmMy4uMTAwMTVhNDNjYzdlOCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2kzYy9tYXN0ZXIv
bWlwaS1pM2MtaGNpL2hjaS5oCj4gKysrIGIvZHJpdmVycy9pM2MvbWFzdGVyL21pcGktaTNjLWhj
aS9oY2kuaAo+IEBAIC0xODEsNiArMTgxLDcgQEAgc3RydWN0IGkzY19oY2lfZGV2X2RhdGEgewo+
ICAjZGVmaW5lIEhDSV9RVUlSS19ETUFfQUJPUlRfUkVRVUlSRVNfUElPX1JFU0VUCUJJVCg4KSAg
LyogRG8gUElPIHF1ZXVlIFNXIHJlc2V0cyBhZnRlciBETUEgYWJvcnQgKi8KPiAgI2RlZmluZSBI
Q0lfUVVJUktfRE1BX1JFUVVJUkVTX0hDX0FCT1JUCQlCSVQoOSkgIC8qIFVzZSBIQ19DT05UUk9M
IEFCT1JUIHRvIGFib3J0IERNQSAqLwo+ICAjZGVmaW5lIEhDSV9RVUlSS19NQ0hQX09EX1BQX1RJ
TUlORwlCSVQoMTApIC8qIFNldCBPRCBhbmQgUFAgdGltaW5ncyBmcm9tIGdjbGsgZm9yIE1pY3Jv
Y2hpcCAqLwo+ICsjZGVmaW5lIEhDSV9RVUlSS19NQ0hQX1JFU1BfQlVGX1RITEQJQklUKDExKSAv
KiBTZXQgcmVzcCBidWYgdGhsZCB0byAwIGZvciBNaWNyb2NoaXAgcGxhdGZvcm1zICovCgpbU2V2
ZXJpdHk6IExvd10KQ2FuIHRoaXMgcmV1c2UgdGhlIGV4aXN0aW5nIEhDSV9RVUlSS19SRVNQX0JV
Rl9USExEIGluc3RlYWQgb2YgYWRkaW5nCkhDSV9RVUlSS19NQ0hQX1JFU1BfQlVGX1RITEQ/CgpI
Q0lfUVVJUktfUkVTUF9CVUZfVEhMRCBmcm9tIGNvbW1pdCBjZWQ4Njk1OWQyOGMgKCJpM2M6IG1p
cGktaTNjLWhjaTogQWRkIGEKcXVpcmsgdG8gc2V0IFJlc3BvbnNlIGJ1ZmZlciB0aHJlc2hvbGQi
KSBhbHJlYWR5IGNvdmVycyB0aGUgc2FtZSBiZWhhdmlvcgoocHJvZ3JhbW1pbmcgUVVFVUVfUkVT
UF9CVUZfVEhMRCB0byAwIGZvciBjb250cm9sbGVycyB0aGF0IGludGVycHJldCBpdCBhcwpOKzEp
LCBhbmQgbWljcm9jaGlwLHNhbWE3ZDY1LWkzYy1oY2kgdXNlZCBpdCBwcmlvciB0byB0aGlzIHBh
dGNoLgoKQ2hlY2tpbmcgSENJX1FVSVJLX1JFU1BfQlVGX1RITEQgZGlyZWN0bHkgaW4gX19oY2lf
cGlvX2luaXQoKSB3b3VsZCBhdm9pZApkdXBsaWNhdGluZyB0aGUgcXVpcmsgYml0LCBrZWVwIHJl
Z19xdWV1ZV90aHJlc2ggY29uc2lzdGVudCBmb3IgQU1ESTUwMTcgYXMKd2VsbCwgYW5kIGFsbG93
IHJlbW92aW5nIGFtZF9zZXRfcmVzcF9idWZfdGhsZCgpIGFuZCBpdHMgY2FsbCBpbgppM2NfaGNp
X2J1c19pbml0KCkuCgpJZiBhIHNlcGFyYXRlIE1pY3JvY2hpcCBxdWlyayBpcyBzdGlsbCBuZWVk
ZWQsIHRoZSBjb21taXQgbWVzc2FnZSBzaG91bGQKZXhwbGFpbiB3aHkgSENJX1FVSVJLX1JFU1Bf
QlVGX1RITEQgY291bGQgbm90IGJlIHJldXNlZC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBo
dHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDQwODM0NDkuOTMzNTI2LTEtbWFu
aWthbmRhbi5tQG1pY3JvY2hpcC5jb20/cGFydD0zCgotLSAKbGludXgtaTNjIG1haWxpbmcgbGlz
dApsaW51eC1pM2NAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWkzYwo=

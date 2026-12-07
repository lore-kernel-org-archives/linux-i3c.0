Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B32F606A31F
	for <linux-i3c@archiver.kernel.org>; Mon,  7 Dec 2026 09:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tzD/X0Nb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUwbeSP2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EHIbSAOVqM1vB4S7Pfkzzg2VC6hT/4+RFswM+4nRiuA=; b=tzD/X0NbY2Eip41pLHPDi80j4h
	67Lgp7jHDKGbVqNdslu1ZjF4FV4AXi8/dwVqn/RA516Wri8qQE4B4H0j4TWwDg7BxrKmi/c3ZcG4P
	r8dJbnqIuEqRXt9FexXV7ydW0GoWPWeXFaSp6UgywDxTqpMzH4ntodX4XJziSqJeAXC0K7n7ixV4U
	cAoPVtxZAnvR2INk8va+JjdBA3Xl+Pry51dWQHKA9zGwEm17kZtOzcBIuEzFt/gIl7mpkEArBFpnb
	JZprjHBnRl7Qd+QFBLzsGt3vZa0ciuvQSqG2DAaRuOpYgvHEZWU9t1o30nHpY7ljyG3m1HhKDvDRF
	Kfizt10Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVBx-000000057ad-0iCX;
	Mon, 07 Dec 2026 09:39:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVBv-000000057aT-3WWw
	for linux-i3c@lists.infradead.org;
	Mon, 07 Dec 2026 09:39:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 720BD41713;
	Mon,  7 Dec 2026 09:39:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 235CE1F00936;
	Mon,  7 Dec 2026 09:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636367;
	bh=y7b0ahf73YeoNFlr7IS7iBCZXFWB9QgCR83J7L9K6D4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fUwbeSP2IR/kQ9aLlayrXj85Y2ncYC+1VEZnO1ofKOZWrOS5lp8BMab8tSRw+hwWD
	 YQrKEek4nnViJ0lCgbAD8G2UhzRiyPRRNWw2zetu30rqIVeQTlDfHwM3jTB96nOEtm
	 JY+ot+OQ5sP4sPO31ZPhEJN2OG1QL3Vcl+xqF+CF7UUZZDo85DMIGuPDfhSDJoWpWW
	 45+t0M7GBVLxq7gtbM3NG9FLRo7iET54rhZqNjxeBnf5TZ2srd3lJfuSLxe4zb5GZ0
	 jAjV6pikn7bfBxhPleN5j/k5lA2AXfX6fq8qyCJwXA1PHGcM4xTxB7c68t20x7wpbe
	 na031ptIY2/uw==
Message-ID: <sashiko-outbox-253713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] i3c: master: svc: fix clock balance when runtime PM is
 enabled
To: "Junyi Zhao" <junyi.zhao@amlogic.com>
Cc: linux-i3c@lists.infradead.org, imx@lists.linux.dev, Frank.Li@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261207-i3c-bug-fix-v1-1-01a303d92417@amlogic.com>
References: <20261207-i3c-bug-fix-v1-1-01a303d92417@amlogic.com>
Date: Mon, 07 Dec 2026 09:39:26 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gaTNjOiBzdmM6IGNsb2Nr
cyBkaXNhYmxlZCBpbiBzdmNfaTNjX21hc3Rlcl9yZW1vdmUoKSBiZWZvcmUKICBJUlEgaXMgZnJl
ZWQKLS0KCmNvbW1pdCA4YjMwYjU4MjY1NzY2ODNkYzU3MjllNTU5ZDYxYjMzZWIzNjI0MzM4CkF1
dGhvcjogSnVueWkgWmhhbyA8anVueWkuemhhb0BhbWxvZ2ljLmNvbT4KCmkzYzogbWFzdGVyOiBz
dmM6IGZpeCBjbG9jayBiYWxhbmNlIHdoZW4gcnVudGltZSBQTSBpcyBlbmFibGVkCgpUaGlzIGNv
bW1pdCBjaGVja3MgdGhlIHJ1bnRpbWUgUE0gc3RhdHVzIGluIHN2Y19pM2NfbWFzdGVyX3JlbW92
ZSgpIGFuZApkaXNhYmxlcyBhbmQgdW5wcmVwYXJlcyB0aGUgY29udHJvbGxlciBjbG9ja3MgaWYg
dGhlIGRldmljZSBpcyBub3QKc3VzcGVuZGVkLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9pM2Mv
bWFzdGVyL3N2Yy1pM2MtbWFzdGVyLmMgYi9kcml2ZXJzL2kzYy9tYXN0ZXIvc3ZjLWkzYy1tYXN0
ZXIuYwo+IGluZGV4IDM2NTk2OWZiYmQ5MjYuLjU5OTRlNWE0MzAxNWYgMTAwNjQ0Cj4gLS0tIGEv
ZHJpdmVycy9pM2MvbWFzdGVyL3N2Yy1pM2MtbWFzdGVyLmMKPiArKysgYi9kcml2ZXJzL2kzYy9t
YXN0ZXIvc3ZjLWkzYy1tYXN0ZXIuYwo+IEBAIC0yMTY3LDYgKzIxNjcsMTMgQEAgc3RhdGljIHZv
aWQgc3ZjX2kzY19tYXN0ZXJfcmVtb3ZlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpCj4g
IAlpM2NfbWFzdGVyX3VucmVnaXN0ZXIoJm1hc3Rlci0+YmFzZSk7Cj4KPiAgCXBtX3J1bnRpbWVf
ZGlzYWJsZSgmcGRldi0+ZGV2KTsKPiArCS8qCj4gKwkgKiBSdW50aW1lIHN1c3BlbmQgbWF5IG5l
dmVyIGhhdmUgcnVuIGJlZm9yZSByZW1vdmUgKGUuZy4gQ09ORklHX1BNCj4gKwkgKiBkaXNhYmxl
ZCBvciBydW50aW1lIFBNIGZvcmJpZGRlbiB2aWEgc3lzZnMpLCBzbyBiYWxhbmNlIHRoZQo+ICsJ
ICogY2xrX2J1bGtfcHJlcGFyZV9lbmFibGUoKSBmcm9tIHByb2JlIGhlcmUuCj4gKwkgKi8KPiAr
CWlmICghcG1fcnVudGltZV9zdGF0dXNfc3VzcGVuZGVkKCZwZGV2LT5kZXYpKQo+ICsJCWNsa19i
dWxrX2Rpc2FibGVfdW5wcmVwYXJlKG1hc3Rlci0+bnVtX2Nsa3MsIG1hc3Rlci0+Y2xrcyk7Cj4g
IH0KCltTZXZlcml0eTogTWVkaXVtXQpDYW4gY2xrX2J1bGtfZGlzYWJsZV91bnByZXBhcmUoKSBn
YXRlIHRoZSBjb250cm9sbGVyIGNsb2NrcyB3aGlsZQpzdmNfaTNjX21hc3Rlcl9pcnFfaGFuZGxl
cigpIGlzIHN0aWxsIGFjdGl2ZT8KCnN2Y19pM2NfbWFzdGVyX3Byb2JlKCkgcmVnaXN0ZXJzIHRo
ZSBJUlEgd2l0aCBkZXZtX3JlcXVlc3RfaXJxKCksIHNvCmZyZWVfaXJxKCkgYW5kIGl0cyBzeW5j
aHJvbml6ZV9pcnEoKSBiYXJyaWVyIGRvIG5vdCBydW4gdW50aWwKZGV2cmVzX3JlbGVhc2VfYWxs
KCkgZXhlY3V0ZXMgYWZ0ZXIgc3ZjX2kzY19tYXN0ZXJfcmVtb3ZlKCkgcmV0dXJucy4KCkJlY2F1
c2Ugc3ZjX2kzY19tYXN0ZXJfYnVzX2NsZWFudXAoKSByZXN1bWVzIHJ1bnRpbWUgUE0gd2l0aCBh
bgphdXRvc3VzcGVuZCBkZWxheSBhbmQgZG9lcyBub3QgZGlzYWJsZSBvciBzeW5jaHJvbml6ZSBt
YXN0ZXItPmlycSwgdGhlCmRldmljZSBpcyBub3JtYWxseSBzdGlsbCBhY3RpdmUgaGVyZSB3aGVu
IHRoZSBjbG9ja3MgYXJlIGdhdGVkLgoKQ1BVMCAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgQ1BVMQpzdmNfaTNjX21hc3Rlcl9yZW1vdmUoKQogIGkzY19tYXN0ZXJfdW5yZWdpc3Rlcigp
CiAgICBzdmNfaTNjX21hc3Rlcl9idXNfY2xlYW51cCgpCiAgcG1fcnVudGltZV9kaXNhYmxlKCkK
ICBjbGtfYnVsa19kaXNhYmxlX3VucHJlcGFyZSgpCiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIHN2Y19pM2NfbWFzdGVyX2lycV9oYW5kbGVyKCkKICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICByZWFkbChtYXN0ZXItPnJlZ3MgKyBTVkNfSTNDX01TVEFUVVMp
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgPC0tIE1NSU8gYWNjZXNzIHdp
dGggY2xvY2tzIGdhdGVkCmRldnJlc19yZWxlYXNlX2FsbCgpCiAgZnJlZV9pcnEoKQoKQWNjZXNz
aW5nIGNsb2NrLWdhdGVkIHJlZ2lzdGVycyBpbiBzdmNfaTNjX21hc3Rlcl9pcnFfaGFuZGxlcigp
IGNhbiBoYW5nCnRoZSBwZXJpcGhlcmFsIGJ1cyBvciB0cmlnZ2VyIGFuIGV4dGVybmFsIGFib3J0
IChTRXJyb3IpLiAgRnJlZWluZwptYXN0ZXItPmlycSBiZWZvcmUgZGlzYWJsaW5nIHRoZSBjbG9j
a3MsIG9yIHRlYXJpbmcgZG93biB0aGUgY2xvY2tzIHZpYQphIGRldm0gYWN0aW9uIHJlZ2lzdGVy
ZWQgYmVmb3JlIGRldm1fcmVxdWVzdF9pcnEoKSwgd291bGQgYXZvaWQgdGhpcy4KCi0tIApTYXNo
aWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDct
aTNjLWJ1Zy1maXgtdjEtMS0wMWEzMDNkOTI0MTdAYW1sb2dpYy5jb20/cGFydD0xCgotLSAKbGlu
dXgtaTNjIG1haWxpbmcgbGlzdApsaW51eC1pM2NAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWkzYwo=

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC666606A32C
	for <linux-i3c@archiver.kernel.org>; Thu,  3 Dec 2026 03:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l/mPAjwK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5RwE44J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6N2tOyqaHXq8Znv1GhwVaG+GUhhtG5yYo9hSzoxMYPo=; b=l/mPAjwKXwB39KWWity1jKOc7K
	RTmrp6Z5t6WMl7gsFXghJgD+N04MjizCruQ3BHp+WZ5Ts3ztR++ChQfMadtcMxOr0eXMMg3FWesSx
	BQDDZEKg7Z519/LOmxXV3I/oIVUMsVWlI9XvzgtHz6NUBfpbnn37rpcw1Q7qgjx2ny5jximZHZmuE
	4sxGCv3nhp4hePKTeiwiqRCVOPBuWgQ8GRwCV/flvUsDcIb0WMS1w0mUExWvbl5d1v7H3/FJvNKCX
	SdGrbsM8SiiWKLgLYBUmZenr0YNvZb9i7p06YdJdOXm1R49nNGvBjrQ3Zs+hE2yt4oo2E/wgDTQ4v
	wHkAAZqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxH3-0000000DLE2-20kD;
	Thu, 03 Dec 2026 03:14:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxH2-0000000DLDw-1GcB
	for linux-i3c@lists.infradead.org;
	Thu, 03 Dec 2026 03:14:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AC2CE60E3B;
	Thu,  3 Dec 2026 03:14:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F5D51F000C1;
	Thu,  3 Dec 2026 03:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267659;
	bh=HUUiE1HnQ80mrPFyDzWRebKif7S0Z0n9b+iPKxx2QfM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M5RwE44JpFOyCJPV1wJFMk4TQaJb6U/Ib0W9dGcq5gD0mpTpovuy2ZBYPA6NBG8RQ
	 94TacJxxXnD4jLC9gV2l4NeFCIYkSp0UAO8TWt6Zl/GG8jI5AIISBlFzLp9fd65Fal
	 d+WCi18AY6vcbJxLm0AhQmRk1SbZEnLIa6RSIa6hWs4rnakE/yBGEf6rdvjXotfQAP
	 47l/4sH24cT2OhAMM+U/Azo8XVI0mAN6/TPSz7EhCTVmcP1uzofcNKf2sFwcXDW6sc
	 6DnwXmPDL9Fcij4csNkI6vb1y27eFl0TPw3YukR6jXcQO92ziS6tSllahiqzwu8rWJ
	 CA5JDdry1uPXg==
Message-ID: <sashiko-outbox-247043@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/10] dt-bindings: i3c: Document the AST2700 I3C
 controller
To: "Billy Tsai" <billy_tsai@aspeedtech.com>
Cc: linux-i3c@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261203-b4-i3c-hci-ast2700-v3-2-e8b9553560ed@aspeedtech.com>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-2-e8b9553560ed@aspeedtech.com>
Date: Thu, 03 Dec 2026 03:14:18 +0000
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGkzYzog
aW50ZXJydXB0cyBsaXN0ZWQgYmVmb3JlIGNsb2NrcyBpbgogIGFzcGVlZCxhc3QyNzAwLWkzYy1o
Y2kKLS0KCmNvbW1pdCA4NTEyNDU1Zjk1MGM1Mzc2NWU2MTM5OGMyNTU2NjUyMDkyYThmNTExCkF1
dGhvcjogQmlsbHkgVHNhaSA8YmlsbHlfdHNhaUBhc3BlZWR0ZWNoLmNvbT4KCmR0LWJpbmRpbmdz
OiBpM2M6IERvY3VtZW50IHRoZSBBU1QyNzAwIEkzQyBjb250cm9sbGVyCgpUaGlzIGNvbW1pdCBh
ZGRzIHRoZSBEZXZpY2UgVHJlZSBiaW5kaW5nIHNjaGVtYSBmb3IgdGhlIEFTUEVFRCBBU1QyNzAw
IEkzQwpIQ0kgY29udHJvbGxlci4KCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNl
dHJlZS9iaW5kaW5ncy9pM2MvYXNwZWVkLGFzdDI3MDAtaTNjLWhjaS55YW1sIGIvRG9jdW1lbnRh
dGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2kzYy9hc3BlZWQsYXN0MjcwMC1pM2MtaGNpLnlhbWwK
PiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMDAwMDAuLjg3MzM5OGNiYmNm
NjkKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRp
bmdzL2kzYy9hc3BlZWQsYXN0MjcwMC1pM2MtaGNpLnlhbWwKPiBAQCAtMCwwICsxLDg5IEBACgpb
IC4uLiBdCgo+ICtwcm9wZXJ0aWVzOgo+ICsgIGNvbXBhdGlibGU6Cj4gKyAgICBjb25zdDogYXNw
ZWVkLGFzdDI3MDAtaTNjLWhjaQo+ICsKPiArICByZWc6Cj4gKyAgICBtYXhJdGVtczogMQo+ICsK
PiArICBpbnRlcnJ1cHRzOgo+ICsgICAgbWF4SXRlbXM6IDEKPiArCj4gKyAgY2xvY2tzOgo+ICsg
ICAgbWF4SXRlbXM6IDEKClsgLi4uIF0KCj4gK3JlcXVpcmVkOgo+ICsgIC0gY29tcGF0aWJsZQo+
ICsgIC0gcmVnCj4gKyAgLSBpbnRlcnJ1cHRzCj4gKyAgLSBjbG9ja3MKPiArICAtIHJlc2V0cwo+
ICsgIC0gcmVzZXQtbmFtZXMKClsgLi4uIF0KCj4gK2V4YW1wbGVzOgo+ICsgIC0gfAo+ICsgICAg
aTNjQDE0YzI0MDAwIHsKPiArICAgICAgICBjb21wYXRpYmxlID0gImFzcGVlZCxhc3QyNzAwLWkz
Yy1oY2kiOwo+ICsgICAgICAgIHJlZyA9IDwweDE0YzI0MDAwIDB4MTAwMD47Cj4gKyAgICAgICAg
aW50ZXJydXB0cyA9IDwxMDA+Owo+ICsgICAgICAgIGNsb2NrcyA9IDwmc3lzY29uIDIwPjsKCltT
ZXZlcml0eTogTG93XQpUaGlzIGlzbid0IGEgYnVnLCBidXQgc3RhbmRhcmQgRFQgYmluZGluZyBw
cm9wZXJ0eSBvcmRlcmluZyBwbGFjZXMgY2xvY2tzCmJlZm9yZSBpbnRlcnJ1cHRzIGluIHByb3Bl
cnRpZXMsIHJlcXVpcmVkLCBhbmQgZXhhbXBsZXMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcg
aHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAzLWI0LWkzYy1oY2ktYXN0Mjcw
MC12My0wLWU4Yjk1NTM1NjBlZEBhc3BlZWR0ZWNoLmNvbT9wYXJ0PTIKCi0tIApsaW51eC1pM2Mg
bWFpbGluZyBsaXN0CmxpbnV4LWkzY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtaTNjCg==

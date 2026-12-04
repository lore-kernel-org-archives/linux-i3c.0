Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03B9606A688
	for <linux-i3c@archiver.kernel.org>; Fri,  4 Dec 2026 13:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3XygKplM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+nZFvM9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VkhU4EjjiDiCXi+ij1PgUFrTXLSAiPhTJ4MF7Oko4J4=; b=3XygKplMx8eNPiWhW+zagwHvTz
	diCL098r1xLajg6y+D8xY6f2hPHqVxA2BCnIXDGHtHIvGBFVUCURG6VQg++pSE/Iq52QgrJfdBu4S
	nrk9Uy9jsm62VAp2333M2tSg8kGkEfHwVwtbIQ+nqhmIrwdxEtZ+gosJTyKaofwfiIlms8kjI5fPN
	+FQ+KWOhHCP3/SKS7jNx21BfDxvp6YqPom504AVZssE4W8FrrNPyUankGbaetFABbTFjM4Ft/ps4J
	t+EXoAYwkevHrOay2snSdu1KiFoZKTGwfRz4kKJJ1H3sFd6S4eI/EFBVDHUbzKi3rmkveuOPOrTM5
	61+NTfWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTaJ-00000000Rx7-0myk;
	Fri, 04 Dec 2026 13:44:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTaG-00000000RsG-0LyZ
	for linux-i3c@lists.infradead.org;
	Fri, 04 Dec 2026 13:44:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 85614407BD;
	Fri,  4 Dec 2026 13:44:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E131F1F00A10;
	Fri,  4 Dec 2026 13:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796391859;
	bh=vZSpgSVNPi7vCAhq154CPy/az/YEq/aNCjYqg50btHU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G+nZFvM9pfSGbhPlMA4D4fdoV9+uyX6N4R8nNMixdb/LIMb+SSTcm/VF/AxTppaZa
	 kBFsDEXFaown3QXQPWY+MjGH5H2+JKdeo01rOH+x/H61pTMQh9N2wzjnuZmiom2UlI
	 vTi7tmVmd3C6kPxGkJaY2rsSejEfOM55m1KDt9UJD5GgXhkl7j0PsSD7/3Dzq7Kidw
	 DKuK/xj5QPNzBCtf7qNxIHli2xouVC/yVzqP0nT67EPtCrcFtvFRGzg4UJjul82vci
	 lrIx2gkXQ9aryZrTRaCv5k2FJZ+lJ3fzi7ENccIRdLpXHdTdlH3053OWJnLNjInTOv
	 Nv91U2pKYqpyA==
Message-ID: <sashiko-outbox-249892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/6] i3c: renesas: Fix zero I2C SCL rate on pure I3C
 buses
To: "Diogo Ivo" <diogo.ivo.sx@renesas.com>
Cc: linux-i3c@lists.infradead.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, wsa+renesas@sang-engineering.com
In-Reply-To: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-1-f502c6f6947d@renesas.com>
References: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-0-f502c6f6947d@renesas.com>
 <20261204-divo-ssgrlpcsrc-2966-i3c-v3-1-f502c6f6947d@renesas.com>
Date: Fri, 04 Dec 2026 13:44:18 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gaTNjOiByZW5lc2FzOiB1
bmNhcHBlZCAxIE1IeiBPRCBmYWxsYmFjayBleGNlZWRzIGxvdwogIGkzYy1zY2wtaHoKLS0KCmNv
bW1pdCBlYTdkNTFiZDRhZTA5NTg3ODdiZTc3ZGVjNjRjNDI5YjVlZWZlMzNiCkF1dGhvcjogRGlv
Z28gSXZvIDxkaW9nby5pdm8uc3hAcmVuZXNhcy5jb20+CgppM2M6IHJlbmVzYXM6IEZpeCB6ZXJv
IEkyQyBTQ0wgcmF0ZSBvbiBwdXJlIEkzQyBidXNlcwoKVGhpcyBwYXRjaCBmYWxscyBiYWNrIHRv
IEkzQ19CVVNfSTJDX0ZNX1BMVVNfU0NMX01BWF9SQVRFICgxIE1Ieikgd2hlbgpjYWxjdWxhdGlu
ZyBpMmNfdG90YWxfdGlja3MgaW4gcmVuZXNhc19pM2NfYnVzX2luaXQoKSBpZiBidXMtPnNjbF9y
YXRlLmkyYwppcyB6ZXJvIG9uIGEgcHVyZSBJM0MgYnVzLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9pM2MvbWFzdGVyL3JlbmVzYXMtaTNjLmMgYi9kcml2ZXJzL2kzYy9tYXN0ZXIvcmVuZXNhcy1p
M2MuYwo+IGluZGV4IDU3MTliNzhmMDUwMzYuLjlhZTkwMTAwOGM2YzUgMTAwNjQ0Cj4gLS0tIGEv
ZHJpdmVycy9pM2MvbWFzdGVyL3JlbmVzYXMtaTNjLmMKPiArKysgYi9kcml2ZXJzL2kzYy9tYXN0
ZXIvcmVuZXNhcy1pM2MuYwo+IEBAIC01NzksNyArNTc5LDE1IEBAIHN0YXRpYyBpbnQgcmVuZXNh
c19pM2NfYnVzX2luaXQoc3RydWN0IGkzY19tYXN0ZXJfY29udHJvbGxlciAqbSkKPiAgCWlmICgh
aTNjLT5yYXRlKQo+ICAJCXJldHVybiAtRUlOVkFMOwo+ICAKPiAtCWkyY190b3RhbF90aWNrcyA9
IERJVl9ST1VORF9VUChpM2MtPnJhdGUsIGJ1cy0+c2NsX3JhdGUuaTJjKTsKPiArCS8qCj4gKwkg
KiBBIHB1cmUgSTNDIGJ1cyBoYXMgbm8gSTJDIGRldmljZXMsIHNvIHRoZSBJM0MgY29yZSBsZWF2
ZXMKPiArCSAqIHNjbF9yYXRlLmkyYyBhdCB6ZXJvIGlmIG5vdCBleHBsaWNpdGx5IGRlZmluZWQg
aW4gRFQuIFRoZQo+ICsJICogb3Blbi1kcmFpbiBTQ0wgZmllbGRzIG9mIFNUREJSLCB3aGljaCBh
cmUgdXNlZCBmb3IgdGhlIERBQQo+ICsJICogcGVuZGluZyByZWFkLCBhcmUgZGVyaXZlZCBmcm9t
IGl0IHRob3VnaCwgc28gZmFsbCBiYWNrIHRvCj4gKwkgKiB0aGUgMSBNSHogRk0rIGxpbWl0IGlu
c3RlYWQgb2YgcHJvZ3JhbW1pbmcgYSB6ZXJvLXdpZHRoIGNsb2NrLgo+ICsJICovCj4gKwlpMmNf
dG90YWxfdGlja3MgPSBESVZfUk9VTkRfVVAoaTNjLT5yYXRlLAo+ICsJCQkJICAgICAgIGJ1cy0+
c2NsX3JhdGUuaTJjID86IEkzQ19CVVNfSTJDX0ZNX1BMVVNfU0NMX01BWF9SQVRFKTsKPiAgCWkz
Y190b3RhbF90aWNrcyA9IERJVl9ST1VORF9VUChpM2MtPnJhdGUsIGJ1cy0+c2NsX3JhdGUuaTNj
KTsKCltTZXZlcml0eTogTWVkaXVtXQpDYW4gdGhpcyBmYWxsIGJhY2sgdG8gMSBNSHogZXZlbiB3
aGVuIGJ1cy0+c2NsX3JhdGUuaTNjIGlzIGNvbmZpZ3VyZWQKYmVsb3cgMSBNSHo/CgpPbiBhIHB1
cmUgSTNDIGJ1cyB3aXRoIGkyYy1zY2wtaHogb21pdHRlZCwgaTNjX2J1c19zZXRfbW9kZSgpIGFs
bG93cyBhbnkKaTNjLXNjbC1oeiBiZWxvdyAxIE1IeiB3aGlsZSBsZWF2aW5nIGJ1cy0+c2NsX3Jh
dGUuaTJjIGF0IHplcm8uICBJbiB0aGF0CmNhc2Ugb3Blbi1kcmFpbiBTQ0wgcnVucyBmYXN0ZXIg
dGhhbiB0aGUgY29uZmlndXJlZCBwdXNoLXB1bGwgcmF0ZS4KClRoZSBzaGFyZWQgY2tzIHByZXNj
YWxlciBsb29wIGFsc28gaGFsdmVzIGkyY190b3RhbF90aWNrcyBhbG9uZ3NpZGUKaTNjX3RvdGFs
X3RpY2tzIHRvIGZpdCBwcF9sb3dfdGlja3MuICBBdCAyNSBrSHogb24gYSAyMDAgTUh6IHRjbGss
CmkyY190b3RhbF90aWNrcyBzaHJpbmtzIHRvIDEgd2l0aCBvZF9sb3dfdGlja3MgPSAxLCBsZWF2
aW5nCm9kX2hpZ2hfdGlja3MgPSAwIGluIFNUREJSX1NCUkhPIGFuZCBicmVha2luZyBvcGVuLWRy
YWluIHRyYW5zZmVycy4KCkNhcHBpbmcgdGhlIGZhbGxiYWNrIHRvIG1pbl90KHVuc2lnbmVkIGxv
bmcsIGJ1cy0+c2NsX3JhdGUuaTNjLApJM0NfQlVTX0kyQ19GTV9QTFVTX1NDTF9NQVhfUkFURSkg
d291bGQga2VlcCBvcGVuLWRyYWluIFNDTCBib3VuZGVkIGJ5CnRoZSBjb25maWd1cmVkIEkzQyBy
YXRlLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRj
aHNldC8yMDI2MTIwNC1kaXZvLXNzZ3JscGNzcmMtMjk2Ni1pM2MtdjMtMC1mNTAyYzZmNjk0N2RA
cmVuZXNhcy5jb20/cGFydD0xCgotLSAKbGludXgtaTNjIG1haWxpbmcgbGlzdApsaW51eC1pM2NA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LWkzYwo=

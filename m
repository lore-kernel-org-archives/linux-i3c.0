Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25994606A335
	for <linux-i3c@archiver.kernel.org>; Mon, 21 Dec 2026 13:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Yw2uNDb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EouRthwv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X/dJOmoK5YosBBYxufZHCiGALuSgNj/eUKQ9tuCYhhw=; b=0Yw2uNDbeWzIdhe7Ws1j/Q+0Xp
	QcNtMQV9MPNtyj0faxcwF46PVz4FqD7cZgrkVKKPkBkIQk1k/m6z/jMerhayx8ZVzPmgjShbt4Sn3
	+RDqNMz+osyRMhGv25FS0Rx8JSg5UeolBv9sTBsodXMOidATrNS/P9906Pex/3y2ubGdJG7VCFUrG
	+FNFM+ZBEXzygOofPMXvXBA/FT2nAMURdBBTgbK8L2J/GWJDYvU1SqafyVF5wJq8Z0Zg8EeIHckUv
	4P2Nh91v7+FBdUXRsyvo+MOcmUvlPErqvp53jrPGe7WQ37ZJwdH+XBzfQeWM03qqqU5gWjboz+J9a
	sDQW4YBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdTO-0000000893n-3lGl;
	Mon, 21 Dec 2026 13:30:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdTN-0000000893e-3gzy
	for linux-i3c@lists.infradead.org;
	Mon, 21 Dec 2026 13:30:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 925BE43691;
	Mon, 21 Dec 2026 13:30:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B17D1F000E4;
	Mon, 21 Dec 2026 13:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859841;
	bh=Jd5WRzWRdkmBKlDGLl0ZPBfvKBrLJmfclQUlK1N/8eQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EouRthwv0l7AqLlpoC5Vth7ER+o4cn64i9iVl5NVjYH8+Nnrj/LoD1I7uxKrXajUR
	 ZNGLMV8No1Rnex05yn2KimzfTd9dyb9D5M49sgvoOc7jwrSw9PEj0HMg1k/VKW5FwS
	 FTdZrC9JXePt5GsNW829s2n6rdRs+bqqw2EqcRmkft0FARiv0T+RStWpmsUucie0QU
	 pnaut+d/QKGFafnl55aIIyndrxJ1QPR8E1vU0UFl1PFS1x8GLwB5ETr2n/RfCBNv6Z
	 7oEg3QT5MfhVDmOcMIureNDqgTML/q8pmyciyImcNDvkq50lx9OfeGQm0HCsYQG7Pg
	 rl0GzTRM/V1yw==
Message-ID: <sashiko-outbox-281691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/3] dt-bindings: i3c: Add support for Qualcomm I3C
 controller
To: "Viken Dadhaniya" <viken.dadhaniya@oss.qualcomm.com>
Cc: linux-i3c@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261221-i3c-qcom-geni-sdr-mode-support-v8-1-592e26a7bb26@oss.qualcomm.com>
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
 <20261221-i3c-qcom-geni-sdr-mode-support-v8-1-592e26a7bb26@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 13:30:40 +0000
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGR0LWJpbmRpbmdzOiBp
M2M6IGNsb2NrcyBhbmQgaW50ZXJjb25uZWN0cyBvbWl0IGRlZGljYXRlZAogIElCSV9DIHJlc291
cmNlcwotIFtMb3ddIGR0LWJpbmRpbmdzOiBpM2M6IHNjaGVtYSByZXF1aXJlcyBpbnRlcnJ1cHRz
LWV4dGVuZGVkIGluc3RlYWQgb2YKICBpbnRlcnJ1cHRzCi0tCgpjb21taXQgYjU1YTA5ZDkxOWFl
NTExZmU0NmQ3MDBiOGVjOTY4OGQ3YjRmNGU4MwpBdXRob3I6IE11a2VzaCBLdW1hciBTYXZhbGl5
YSA8bXVrZXNoLnNhdmFsaXlhQG9zcy5xdWFsY29tbS5jb20+CgpkdC1iaW5kaW5nczogaTNjOiBB
ZGQgc3VwcG9ydCBmb3IgUXVhbGNvbW0gSTNDIGNvbnRyb2xsZXIKClRoaXMgY29tbWl0IGFkZHMg
dGhlIGRldmljZXRyZWUgYmluZGluZyBzY2hlbWEgZm9yIHRoZSBRdWFsY29tbQpHRU5JLWJhc2Vk
IEkzQyBjb250cm9sbGVyIGFuZCByZWdpc3RlcnMgaTNjIGNoaWxkIG5vZGVzIGluIHRoZSBRVVAK
d3JhcHBlciBiaW5kaW5nLgoKPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL2kzYy9xY29tLGdlbmktaTNjLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvaTNjL3Fjb20sZ2VuaS1pM2MueWFtbAo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0
Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uNzA3MTZlZjExZDY5Ygo+IC0tLSAvZGV2L251bGwKPiAr
KysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvaTNjL3Fjb20sZ2VuaS1pM2Mu
eWFtbAo+IEBAIC0wLDAgKzEsMTIwIEBACgpbIC4uLiBdCgo+ICsgIHJlZzoKPiArICAgIGl0ZW1z
Ogo+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBTRSAoU2VyaWFsIEVuZ2luZSkgcmVnaXN0ZXIgYWRk
cmVzcyBzcGFjZQo+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBJQkkgY29udHJvbGxlciAoSUJJX0Mp
IHJlZ2lzdGVyIGFkZHJlc3Mgc3BhY2UKPiArCj4gKyAgY2xvY2tzOgo+ICsgICAgbWF4SXRlbXM6
IDEKCltTZXZlcml0eTogTWVkaXVtXQpTaG91bGQgY2xvY2tzIGFuZCBpbnRlcmNvbm5lY3RzIGFs
bG93IHRoZSBkZWRpY2F0ZWQgSUJJX0MgcmVzb3VyY2VzPwoKVGhlIHNjaGVtYSBtYW5kYXRlcyB0
aGUgSUJJX0MgcmVnaXN0ZXIgc3BhY2UgaW4gcmVnLCBidXQgY2FwcyBjbG9ja3MgYXQKb25lIGVu
dHJ5IGFuZCByZXN0cmljdHMgaW50ZXJjb25uZWN0cyBhbmQgaW50ZXJjb25uZWN0LW5hbWVzIHRv
IHRoZSB0aHJlZQpRVVAgU0UgcGF0aHMgKHF1cC1jb3JlLCBxdXAtY29uZmlnLCBhbmQgcXVwLW1l
bW9yeSkgdW5kZXIKdW5ldmFsdWF0ZWRQcm9wZXJ0aWVzOiBmYWxzZS4KClF1YWxjb21tIFNvQ3Mg
d2l0aCBJQklfQyBzdWNoIGFzIEthYW5hcGFsaSwgU004NjUwLCBhbmQgU004NzUwIGhhdmUKZGVk
aWNhdGVkIEFQU1Mtdm90ZWQgYnJhbmNoIGNsb2NrcyBmb3IgZWFjaCBJQklfQyBibG9jayAoZm9y
IGV4YW1wbGUKZ2NjX3F1cHYzX3dyYXAzX2liaV9jdHJsXzFfY2xrIGFuZCBnY2NfcXVwdjNfd3Jh
cF8zX2liaV8xX2FoYl9jbGsgaW4KZHJpdmVycy9jbGsvcWNvbS9nY2Mta2FhbmFwYWxpLmMpLgoK
Tm9uZSBvZiB0aG9zZSBjbG9ja3MgYXJlIG1hcmtlZCBDTEtfSVNfQ1JJVElDQUwgb3IgQ0xLX0lH
Tk9SRV9VTlVTRUQsIHNvCmNsa19kaXNhYmxlX3VudXNlZCgpIGNhbiBnYXRlIHRoZW0gdW5sZXNz
IGNsYWltZWQgaW4gRFQsIGxlYXZpbmcgSUJJX0MKcmVnaXN0ZXIgYWNjZXNzZXMgdW5jbG9ja2Vk
LgoKVGhvc2UgU29DcyBhbHNvIGRlZmluZSBkZWRpY2F0ZWQgY29uZmlnX25vYyBzbGF2ZSBlbmRw
b2ludHMgZm9yIElCSV9DCihTTEFWRV9JM0NfSUJJMF9DRkcgYW5kIFNMQVZFX0kzQ19JQkkxX0NG
RyBpbgpkcml2ZXJzL2ludGVyY29ubmVjdC9xY29tL2thYW5hcGFsaS5jKSwgd2hpY2ggY2Fubm90
IGJlIHJlcHJlc2VudGVkIHdpdGgKdGhlIGN1cnJlbnQgaW50ZXJjb25uZWN0LW5hbWVzIGxpc3Qu
Cgo+ICsgIGludGVycnVwdHMtZXh0ZW5kZWQ6Cj4gKyAgICBtaW5JdGVtczogMgo+ICsgICAgaXRl
bXM6Cj4gKyAgICAgIC0gZGVzY3JpcHRpb246IENvcmUgU2VyaWFsIEVuZ2luZSAoU0UpIElSUQo+
ICsgICAgICAtIGRlc2NyaXB0aW9uOiBJQkkgY29udHJvbGxlciAoSUJJX0MpIG1hbmFnZXIgSVJR
Cj4gKyAgICAgIC0gZGVzY3JpcHRpb246IE9wdGlvbmFsIElCSSBjb250cm9sbGVyIChJQklfQykg
R1BJSSBJUlEKClsgLi4uIF0KCj4gK3JlcXVpcmVkOgo+ICsgIC0gY29tcGF0aWJsZQo+ICsgIC0g
cmVnCj4gKyAgLSBjbG9ja3MKPiArICAtIGludGVycnVwdHMtZXh0ZW5kZWQKPiArICAtIGludGVy
Y29ubmVjdHMKPiArICAtIGludGVyY29ubmVjdC1uYW1lcwo+ICsKPiArdW5ldmFsdWF0ZWRQcm9w
ZXJ0aWVzOiBmYWxzZQoKW1NldmVyaXR5OiBMb3ddClNob3VsZCB0aGlzIHNjaGVtYSBkZWNsYXJl
IGFuZCByZXF1aXJlIGludGVycnVwdHMgaW5zdGVhZCBvZgppbnRlcnJ1cHRzLWV4dGVuZGVkPwoK
ZHRzY2hlbWEgYXV0b21hdGljYWxseSBhbGxvd3MgaW50ZXJydXB0cy1leHRlbmRlZCB3aXRoIHRo
ZSBzYW1lIGl0ZW0KY29uc3RyYWludHMgd2hlbmV2ZXIgaW50ZXJydXB0cyBpcyBkZWZpbmVkLiAg
RGVjbGFyaW5nIG9ubHkKaW50ZXJydXB0cy1leHRlbmRlZCB1bmRlciB1bmV2YWx1YXRlZFByb3Bl
cnRpZXM6IGZhbHNlIHJlamVjdHMgdmFsaWQgRFRTCm5vZGVzIHdob3NlIFNFIGFuZCBJQklfQyBp
bnRlcnJ1cHRzIHNoYXJlIG9uZSBpbnRlcnJ1cHQgcGFyZW50LgoKVGhlIERUUyBleGFtcGxlIGNh
biBzdGlsbCB1c2UgaW50ZXJydXB0cy1leHRlbmRlZC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDC
tyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjEtaTNjLXFjb20tZ2VuaS1z
ZHItbW9kZS1zdXBwb3J0LXY4LTAtNTkyZTI2YTdiYjI2QG9zcy5xdWFsY29tbS5jb20/cGFydD0x
CgotLSAKbGludXgtaTNjIG1haWxpbmcgbGlzdApsaW51eC1pM2NAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWkzYwo=

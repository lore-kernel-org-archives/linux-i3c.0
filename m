Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3367606A68B
	for <linux-i3c@archiver.kernel.org>; Thu,  3 Dec 2026 03:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FgIoaobT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3fkIg6c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZRy5v7+31i/Fjde0c1eHpP7lljplXE6384ISoFrl7/g=; b=FgIoaobT6JEu+yiz9h352bFk67
	2n737jkeWYQz+1/t90EjwCkTazMFbGrddL6G7Kfk/aFJ44u25Ms2WXBv0zhrKUHV6jtxMBwU57l5C
	JNkaXMVLRZ0QMdKOW3jwb9EhsHtSG1OCLlOeUO6q/sFVH9gRb31Ocu2lknW7e9lS88QXBh8IaxkPZ
	dSh6WE9tPnmLBCuOOFm0zVCr4W9JKBVS1AW9OgNULUUQIOErfN1lOYs0P7UChH6wil2C2vwSCxAOG
	fUvhL4nJvHL0b21pdPd39nko3oPpSXLi8dmIJyfqB80Y2fHZ2JmcondQzA01ka9yL+88E05kT1vvm
	zdBGJJtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxIg-0000000DLIl-3KFO;
	Thu, 03 Dec 2026 03:16:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxIe-0000000DLIG-0WA7
	for linux-i3c@lists.infradead.org;
	Thu, 03 Dec 2026 03:16:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE74944287;
	Thu,  3 Dec 2026 03:15:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4243E1F00898;
	Thu,  3 Dec 2026 03:15:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267759;
	bh=sO2GCzqUBmy86wvA1yCymkw+pk9PYzDwQaM1QShPkE0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m3fkIg6cIXKzhsApKnkXgKffxoEjg1RSWrgntnNxjOlobRzFtKWlHbO3FxbKNzvYY
	 LUNjZKNhKXJXz2fDpK83OFiYirA+1AOSf4Cle2bEjOMidMl8ntRMm0ek1SKYJZsYP9
	 cQDYDo8+yDS/QoOULyKma59GQZVf81JYC3Xcdg1kV057jwAbh5g0x5sLV4d6MCg2tq
	 jTQZrrPkDMltemyzwIskV3Viaa4ynlg2yahsya7a9AtEIdPblXZZsvNySO+IfPHwnI
	 BLKaBLfD4YeFYAzruoEEvzS0srsJfo+9nXOkmst96RGFPbOUQO7gBGtaoqdM7KV8jw
	 q8U60iBIhE4fg==
Message-ID: <sashiko-outbox-247047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 01/10] dt-bindings: i3c: Document generic bus timing
 properties
To: "Billy Tsai" <billy_tsai@aspeedtech.com>
Cc: linux-i3c@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
Date: Thu, 03 Dec 2026 03:15:57 +0000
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
ZGVwZW5kZW5jaWVzIGJsb2NrIGNvbnRyYWRpY3RzIGluZGVwZW5kZW50CiAgcGVyaW9kIG92ZXJy
aWRlcwotLQoKY29tbWl0IDBkZTFmYTliNzQ1NWRjOWFlMGNlMzJkODU4OWIyNGFiMDQzYzA1NTkK
QXV0aG9yOiBCaWxseSBUc2FpIDxiaWxseV90c2FpQGFzcGVlZHRlY2guY29tPgoKZHQtYmluZGlu
Z3M6IGkzYzogRG9jdW1lbnQgZ2VuZXJpYyBidXMgdGltaW5nIHByb3BlcnRpZXMKClRoaXMgY29t
bWl0IGRvY3VtZW50cyBvcHRpb25hbCBEZXZpY2UgVHJlZSBwcm9wZXJ0aWVzIGluIGkzYy55YW1s
IHRvCm92ZXJyaWRlIHB1c2gtcHVsbCBhbmQgb3Blbi1kcmFpbiBTQ0wgcGVyaW9kcywgcHVzaC1w
dWxsIFNEQSBob2xkIHRpbWUsCnRDQVMvdENCUCBwZXJpb2RzLCBhbmQgY2xvY2stc3RhbGxpbmcg
U0NMIGxvdyBwZXJpb2RzLgoKPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL2kzYy9pM2MueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5n
cy9pM2MvaTNjLnlhbWwKPiBpbmRleCA1NjAzZjJlNzgwN2RiLi43YmJjNmE2NmNmODhmIDEwMDY0
NAo+IC0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9pM2MvaTNjLnlhbWwK
PiArKysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvaTNjL2kzYy55YW1sCj4g
QEAgLTU3LDYgKzU3LDg1IEBAIHByb3BlcnRpZXM6Cj4gIAo+ICAgICAgICBNYXkgbm90IGJlIHN1
cHBvcnRlZCBieSBhbGwgY29udHJvbGxlcnMuCj4gIAo+ICsgIGkzYy1wcC1zY2wtaGlnaC1wZXJp
b2QtbnM6Cj4gKyAgICBtaW5pbXVtOiAyNAo+ICsgICAgZGVzY3JpcHRpb246IHwKPiArICAgICAg
UHVzaC1wdWxsIFNDTCBoaWdoIHBlcmlvZCBvdmVycmlkZSwgaW4gbmFub3NlY29uZHMgKHRISUdI
LCBNSVBJCj4gKyAgICAgIEkzQyBCYXNpYyBTcGVjaWZpY2F0aW9uIHYxLjEuMSBUYWJsZSA4Nyku
IFdoZW4gdW5kZWZpbmVkLCB0aGUKPiArICAgICAgdmFsdWUgaXMgZGVyaXZlZCBmcm9tIGkzYy1z
Y2wtaHouCj4gKwo+ICsgICAgICBNYXkgbm90IGJlIHN1cHBvcnRlZCBieSBhbGwgY29udHJvbGxl
cnMuCj4gKwo+ICsgIGkzYy1wcC1zY2wtbG93LXBlcmlvZC1uczoKPiArICAgIG1pbmltdW06IDI0
Cj4gKyAgICBkZXNjcmlwdGlvbjogfAo+ICsgICAgICBQdXNoLXB1bGwgU0NMIGxvdyBwZXJpb2Qg
b3ZlcnJpZGUsIGluIG5hbm9zZWNvbmRzICh0TE9XLCBNSVBJIEkzQwo+ICsgICAgICBCYXNpYyBT
cGVjaWZpY2F0aW9uIHYxLjEuMSBUYWJsZSA4NykuIFdoZW4gdW5kZWZpbmVkLCB0aGUgdmFsdWUg
aXMKPiArICAgICAgZGVyaXZlZCBmcm9tIGkzYy1zY2wtaHouCj4gKwo+ICsgICAgICBNYXkgbm90
IGJlIHN1cHBvcnRlZCBieSBhbGwgY29udHJvbGxlcnMuCj4gKwo+ICsgIGkzYy1vZC1zY2wtaGln
aC1wZXJpb2QtbnM6Cj4gKyAgICBkZXNjcmlwdGlvbjogfAo+ICsgICAgICBPcGVuLWRyYWluIFND
TCBoaWdoIHBlcmlvZCBvdmVycmlkZSwgaW4gbmFub3NlY29uZHMgKHRISUdILCBNSVBJCj4gKyAg
ICAgIEkzQyBCYXNpYyBTcGVjaWZpY2F0aW9uIHYxLjEuMSBUYWJsZSA4NikuIE9wZW4tZHJhaW4g
dGltaW5nIGlzIG5vdAo+ICsgICAgICBhIGZ1bmN0aW9uIG9mIGkzYy1zY2wtaHo7IHdoZW4gdW5k
ZWZpbmVkLCB0aGUgY29udHJvbGxlciB1c2VzIGl0cwo+ICsgICAgICBvd24gZGVmYXVsdC4KPiAr
Cj4gKyAgICAgIE1heSBub3QgYmUgc3VwcG9ydGVkIGJ5IGFsbCBjb250cm9sbGVycy4KPiArCj4g
KyAgaTNjLW9kLXNjbC1sb3ctcGVyaW9kLW5zOgo+ICsgICAgbWluaW11bTogMjAwCj4gKyAgICBk
ZXNjcmlwdGlvbjogfAo+ICsgICAgICBPcGVuLWRyYWluIFNDTCBsb3cgcGVyaW9kIG92ZXJyaWRl
LCBpbiBuYW5vc2Vjb25kcyAodExPV19PRCwgTUlQSQo+ICsgICAgICBJM0MgQmFzaWMgU3BlY2lm
aWNhdGlvbiB2MS4xLjEgVGFibGUgODYpLiBPcGVuLWRyYWluIHRpbWluZyBpcyBub3QKPiArICAg
ICAgYSBmdW5jdGlvbiBvZiBpM2Mtc2NsLWh6OyB3aGVuIHVuZGVmaW5lZCwgdGhlIGNvbnRyb2xs
ZXIgdXNlcyBpdHMKPiArICAgICAgb3duIGRlZmF1bHQuCj4gKwo+ICsgICAgICBNYXkgbm90IGJl
IHN1cHBvcnRlZCBieSBhbGwgY29udHJvbGxlcnMuCgpbIC4uLiBdCgo+IEBAIC02Nyw2ICsxNDYs
MTYgQEAgcmVxdWlyZWQ6Cj4gICAgLSAiI2FkZHJlc3MtY2VsbHMiCj4gICAgLSAiI3NpemUtY2Vs
bHMiCj4gIAo+ICtkZXBlbmRlbmNpZXM6Cj4gKyAgaTNjLXBwLXNjbC1oaWdoLXBlcmlvZC1uczoK
PiArICAgIC0gaTNjLXBwLXNjbC1sb3ctcGVyaW9kLW5zCj4gKyAgaTNjLXBwLXNjbC1sb3ctcGVy
aW9kLW5zOgo+ICsgICAgLSBpM2MtcHAtc2NsLWhpZ2gtcGVyaW9kLW5zCj4gKyAgaTNjLW9kLXNj
bC1oaWdoLXBlcmlvZC1uczoKPiArICAgIC0gaTNjLW9kLXNjbC1sb3ctcGVyaW9kLW5zCj4gKyAg
aTNjLW9kLXNjbC1sb3ctcGVyaW9kLW5zOgo+ICsgICAgLSBpM2Mtb2Qtc2NsLWhpZ2gtcGVyaW9k
LW5zCj4gKwoKW1NldmVyaXR5OiBMb3ddCkFzIHJlcG9ydGVkIGJ5IEZyYW5rIExpIG9uIHYyIFsx
XSwgZG9lcyB0aGlzIGRlcGVuZGVuY2llcyBibG9jayBjb250cmFkaWN0CnRoZSBwcm9wZXJ0eSBk
ZXNjcmlwdGlvbnMgYW5kIGNvbW1pdCBtZXNzYWdlPwoKVGhlIGRlc2NyaXB0aW9ucyBmb3IgaTNj
LXBwLXNjbC1oaWdoLXBlcmlvZC1ucywgaTNjLXBwLXNjbC1sb3ctcGVyaW9kLW5zLAppM2Mtb2Qt
c2NsLWhpZ2gtcGVyaW9kLW5zLCBhbmQgaTNjLW9kLXNjbC1sb3ctcGVyaW9kLW5zIGVhY2ggZGVm
aW5lIGFuCmluZGl2aWR1YWwgZGVmYXVsdCB3aGVuIHVuZGVmaW5lZCwgYW5kIHRoZSBjb21taXQg
bWVzc2FnZSBzdGF0ZXMgdGhhdCBlYWNoCnByb3BlcnR5IGNhbiBiZSBvdmVycmlkZGVuIGluZGVw
ZW5kZW50bHkuICBIb3dldmVyLCB0aGUgbXV0dWFsCmRlcGVuZGVuY2llcyByZXF1aXJlIGhpZ2gg
YW5kIGxvdyBwZXJpb2RzIHRvIGFsd2F5cyBiZSBzcGVjaWZpZWQgaW4gcGFpcnMsCmNhdXNpbmcg
ZHRic19jaGVjayBmYWlsdXJlcyBpZiBhIGJvYXJkIG92ZXJyaWRlcyBvbmx5IG9uZSBzaWRlIG9m
IGEgcGFpci4KCkFsc28sIHRoZSBjb21taXQgbWVzc2FnZSBzdGF0ZXMgdGhhdCBvcGVuLWRyYWlu
IFNDTCBwZXJpb2RzIGFyZSBub3JtYWxseQpkZXJpdmVkIGZyb20gaTNjLXNjbC1oeiwgd2hlcmVh
cyB0aGUgaTNjLW9kLXNjbC1oaWdoLXBlcmlvZC1ucyBhbmQKaTNjLW9kLXNjbC1sb3ctcGVyaW9k
LW5zIGRlc2NyaXB0aW9ucyBzdGF0ZSB0aGF0IG9wZW4tZHJhaW4gdGltaW5nIGlzIG5vdAphIGZ1
bmN0aW9uIG9mIGkzYy1zY2wtaHouCgpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9hdlNj
emhaR1M5Y0NjTlN1QGxpemhpLVByZWNpc2lvbi1Ub3dlci01ODEwCgotLSAKU2FzaGlrbyBBSSBy
ZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAzLWI0LWkzYy1o
Y2ktYXN0MjcwMC12My0wLWU4Yjk1NTM1NjBlZEBhc3BlZWR0ZWNoLmNvbT9wYXJ0PTEKCi0tIAps
aW51eC1pM2MgbWFpbGluZyBsaXN0CmxpbnV4LWkzY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtaTNjCg==

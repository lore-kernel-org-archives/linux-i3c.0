Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BB8606A32D
	for <linux-i3c@archiver.kernel.org>; Fri, 18 Dec 2026 07:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G/UviP9R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSZbtztO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z5K7UfmgmwUk5I1fltHnMTg3Rk8qaP/GCEtxeZqkyuE=; b=G/UviP9RnJFO+boDpYxq/Pb2B0
	AHNKejQU6ok9aRazYrvy00w1KXXIRt3HfPJVWXWL89sqxSgUkD5zW5L//J2OxwEAf42AEzdCSeU/b
	nO7B3s81JE1sD/jI3cDd9lzeY/LORLR0AgUih76wE9dnYRsy0rwBst/iKG4GbiWUfS3BDQGKeZDe7
	kLKWMGq3VnMF3gblqFEvr6R8uMSLRnkn8XnU5OT1t1HOCdC259SFodZgJ4iY4qvFJo7Xtll49C2OH
	EljJngzN1yDH9rGriVjCzRXApcylfoLe5WQdpQLJe1sWKrF2ymNor+f2kHZFFPhr19WTtWLqBOSiC
	YSAXI+KQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRzy-00000001Qgt-1fzh;
	Fri, 18 Dec 2026 07:03:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRzo-00000001Qfs-112N
	for linux-i3c@lists.infradead.org;
	Fri, 18 Dec 2026 07:03:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5A11061354;
	Fri, 18 Dec 2026 07:03:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6A051F000DA;
	Fri, 18 Dec 2026 07:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577395;
	bh=vtfYHynCuBurMIJXfHBTf4yv4GNC8qXp0pvf45hMab8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HSZbtztO3dWgk4ujRPWQZmDJKH4u6ofciZtlKmCSYMO4FsHGbxQVicYxT5snkTzlQ
	 QR7Cg4HOJt0d0kAoIHflxygTkofu8KBxVjWKqYabzNTV1GRee9SsurKJYtcZH89UNZ
	 ENfi97iOBAt+iAjsp+L2muvIOirrLHIFvFr2dkgqidYOwpuKpIsWhk1sQJs/TEk1EU
	 TlvpQy7gE1eYvvpYcQbiHFksQWKjYpmMRFcH/yNtLFhjtH1bWiD6+gxbVgixJFL+A3
	 sXeJ89DJ0JBf3eDZVlr0Zd8Pr28RRKqqj0CtjMkzpm1UCjffF96S7/o9wFvEG5YUld
	 REBZn8Ci6k6tg==
Message-ID: <sashiko-outbox-276865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 08/11] mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c
 hub and on-die regulator
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-i3c@lists.infradead.org, mfd@lists.linux.dev
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261218065004.3915317-9-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-9-lakshay.piplani@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 07:03:14 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG1mZDogcDNoMjg0MDog
b3Zlcmx5IGJyb2FkIEkzQyBodWIgbWF0Y2ggaW4gcDNoMng0eF9pM2NfaWRzCi0gW01lZGl1bV0g
bWZkOiBwM2gyODQwOiBXaWxkY2FyZCBwM2gyeDR4X2kyY19pZF90YWJsZSBlbnRyeSBicmVha3MK
ICBub24tT0YgSTJDIG1hdGNoaW5nCi0gW0xvd10gbWZkOiBwM2gyODQwOiBHZW5lcmljIEkzQ19N
QU5VRl9JRF9OWFAgbWFjcm8gZGVmaW5lZCBpbiBNRkQKICBkZXZpY2UgaGVhZGVyCi0tCgpjb21t
aXQgZDI1MjMwZDJhZTNlNWVkMWU2NWQ2Yjg4NWMzMTk3YThhNWZkNTdmNQpBdXRob3I6IEFtYW4g
S3VtYXIgUGFuZGV5IDxhbWFuLmt1bWFycGFuZGV5QG54cC5jb20+CgptZmQ6IHAzaDJ4NHg6IEFk
ZCBkcml2ZXIgZm9yIE5YUCBQM0gyeDR4IGkzYyBodWIgYW5kIG9uLWRpZSByZWd1bGF0b3IKClRo
aXMgY29tbWl0IGFkZHMgdGhlIGNvcmUgTUZEIGRyaXZlciBmb3IgdGhlIE5YUCBQM0gyeDR4IGZh
bWlseSBvZiBJM0MKaHVicyBvdmVyIEkzQyBhbmQgSTJDLCByZWFkaW5nIHRoZSB0YXJnZXQtcG9y
dCBjb3VudCBmcm9tIERFVl9DQVBBQiBhbmQKcmVnaXN0ZXJpbmcgdGhlIHJlZ3VsYXRvciBhbmQg
STNDIGh1YiBjaGlsZCBkZXZpY2VzLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9tZmQvcDNoMjg0
MC5jIGIvZHJpdmVycy9tZmQvcDNoMjg0MC5jCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRl
eCAwMDAwMDAwMDAwMDAwLi43OGUyYTYzNmI0NGNhCj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL2Ry
aXZlcnMvbWZkL3AzaDI4NDAuYwo+IEBAIC0wLDAgKzEsMTQ4IEBACgpbIC4uLiBdCgo+ICtzdGF0
aWMgY29uc3Qgc3RydWN0IGkzY19kZXZpY2VfaWQgcDNoMng0eF9pM2NfaWRzW10gPSB7Cj4gKwlJ
M0NfQ0xBU1MoSTNDX0RDUl9IVUIsIE5VTEwpLAo+ICsJeyAvKiBzZW50aW5lbCAqLyB9LAo+ICt9
Owo+ICtNT0RVTEVfREVWSUNFX1RBQkxFKGkzYywgcDNoMng0eF9pM2NfaWRzKTsKCltTZXZlcml0
eTogTWVkaXVtXQpBcyByZXBvcnRlZCBieSBMZWUgSm9uZXMgb24gdjExIFsxXSwgaXMgSTNDX0NM
QVNTKEkzQ19EQ1JfSFVCLCBOVUxMKSB0b28KYnJvYWQgZm9yIHAzaDJ4NHhfaTNjX2lkc1tdPwoK
TWF0Y2hpbmcgb25seSBvbiB0aGUgZ2VuZXJpYyBodWIgRENSIGV4cG9ydHMgYSB3aWxkY2FyZCBt
b2RhbGlhcwooaTNjOmRjckMybWFudWYqcGFydCpleHQqKSBhbmQgcHJvYmVzIHRoaXMgZHJpdmVy
IG9uIG5vbi1OWFAgaHVicy4KUmV0dXJuaW5nIC1FTk9ERVYgaW4gcDNoMng0eF9kZXZpY2VfcHJv
YmVfaTNjKCkgc3RpbGwgaW5jdXJzIHByb2JlIHNldHVwCmFuZCBiZWNvbWVzIC1FUFJPQkVfREVG
RVIgd2hlbiBmd19kZXZsaW5rX2Jlc3RfZWZmb3J0IHJldHVybnMgLUVBR0FJTi4KCkFsc28sIG5l
aXRoZXIgcDNoMng0eF9pM2NfaWRzW10gbm9yIHAzaDJ4NHhfZGV2aWNlX3Byb2JlX2kzYygpIGNo
ZWNrcyB0aGUKcGFydCBJRCwgc28gYW55IG90aGVyIE5YUCBJM0MgaHViIHdpdGggRENSIDB4QzIg
d2lsbCBiaW5kIGFuZCByZWNlaXZlClAzSDJ4NHgtc3BlY2lmaWMgcmVnaXN0ZXIgYWNjZXNzZXMu
CgpDb3VsZCBwM2gyeDR4X2kzY19pZHNbXSB1c2UgSTNDX0RFVklDRSgpIHdpdGggTlhQJ3MgbWFu
dWZhY3R1cmVyIElEIGFuZAp0aGUgc3VwcG9ydGVkIFAzSDJ4NHggcGFydCBJRHMgaW5zdGVhZD8K
Cj4gKwo+ICtzdGF0aWMgY29uc3Qgc3RydWN0IGkyY19kZXZpY2VfaWQgcDNoMng0eF9pMmNfaWRf
dGFibGVbXSA9IHsKPiArCXsgLm5hbWUgPSAicDNoMng0eCIgfSwKPiArCXsgLyogc2VudGluZWwg
Ki8gfQo+ICt9Owo+ICtNT0RVTEVfREVWSUNFX1RBQkxFKGkyYywgcDNoMng0eF9pMmNfaWRfdGFi
bGUpOwoKW1NldmVyaXR5OiBNZWRpdW1dCldpbGwgbGlzdGluZyBvbmx5IHRoZSB3aWxkY2FyZCBu
YW1lICJwM2gyeDR4IiBpbiBwM2gyeDR4X2kyY19pZF90YWJsZVtdCmJyZWFrIG5vbi1PRiBJMkMg
bWF0Y2hpbmcgYW5kIG1vZHVsZSBhdXRvbG9hZGluZyBmb3IgdGhlIGNvbmNyZXRlIHBhcnRzPwoK
V2hlbiBhbiBJMkMgZGV2aWNlIGlzIGluc3RhbnRpYXRlZCBhcyBwM2gyODQwLCBwM2gyNDQwLCBw
M2gyNDQxLCBvcgpwM2gyODQxIHdpdGhvdXQgYW4gT0Ygbm9kZSAob3Igd2l0aCBDT05GSUdfT0Yg
ZGlzYWJsZWQpLCBpMmNfbWF0Y2hfaWQoKQpmYWlscyB0byBtYXRjaCBhbmQgaTJjX2RldmljZV91
ZXZlbnQoKSBlbWl0cyBNT0RBTElBUz1pMmM6PHBhcnRfbmFtZT4sCndoaWNoIGRvZXMgbm90IG1h
dGNoIHRoZSBleHBvcnRlZCBpMmM6cDNoMng0eCBhbGlhcy4KClNob3VsZCBwM2gyeDR4X2kyY19p
ZF90YWJsZVtdIGxpc3QgdGhlIGZvdXIgY29uY3JldGUgcGFydCBuYW1lcyBpbnN0ZWFkPwoKWyAu
Li4gXQoKPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9saW51eC9tZmQvcDNoMjg0MC5oIGIvaW5jbHVk
ZS9saW51eC9tZmQvcDNoMjg0MC5oCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAw
MDAwMDAwMDAwLi5lYjQ3OTJkZTU0NDBlCj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL2luY2x1ZGUv
bGludXgvbWZkL3AzaDI4NDAuaAo+IEBAIC0wLDAgKzEsNDEgQEAKClsgLi4uIF0KCj4gKyNkZWZp
bmUgSTNDX01BTlVGX0lEX05YUAkJCQkJMHgwMTFiCgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIEkz
Q19NQU5VRl9JRF9OWFAgYmUgZGVmaW5lZCBpbiBpbmNsdWRlL2xpbnV4L2kzYy9kZXZpY2UuaCAo
b3Iga2VwdApsb2NhbCB0byBkcml2ZXJzL21mZC9wM2gyODQwLmMgd2l0aCBhIFAzSDJYNFhfIHBy
ZWZpeCkgaW5zdGVhZCBvZiB0aGlzCmdsb2JhbCBNRkQgaGVhZGVyPwoKRGVmaW5pbmcgYSBnZW5l
cmljIEkzQ18gbmFtZXNwYWNlIG1hY3JvIGluIGEgZGV2aWNlLXNwZWNpZmljIGhlYWRlciByaXNr
cwpyZWRlZmluaXRpb24gd2FybmluZ3MgaWYgaW5jbHVkZS9saW51eC9pM2MvZGV2aWNlLmggbGF0
ZXIgYWRkcyBpdCwgYW5kCnAzaDJ4NHhfZGV2aWNlX3Byb2JlX2kzYygpIGlzIGl0cyBvbmx5IHVz
ZXIuCgpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MDYxODEyNDgwNS5HSjE2NzI5
MTFAZ29vZ2xlLmNvbQoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5k
ZXYvIy9wYXRjaHNldC8yMDI2MTIxODA2NTAwNC4zOTE1MzE3LTEtbGFrc2hheS5waXBsYW5pQG54
cC5jb20/cGFydD04CgotLSAKbGludXgtaTNjIG1haWxpbmcgbGlzdApsaW51eC1pM2NAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LWkzYwo=

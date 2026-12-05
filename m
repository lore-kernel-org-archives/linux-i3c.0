Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3124F606A322
	for <linux-i3c@archiver.kernel.org>; Sat,  5 Dec 2026 07:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mhm7Nzqv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lg+fA6qC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Dlm3fopIxozAQPsZnDk8686ly39uBJTjaMDxPPS8UIs=; b=Mhm7NzqvKdrkK27QtpWUcBOQcS
	QhWfwGlLAw1mM9zRJkxMmJNejnIwRq9IVNkrRKojmVbVwyTlg+2w37AfDbThdRMtxt1pV3ETzrSRF
	FGA40dUp5e5rugILKoe3wfYjIN2tS9gf275knOGGSvKa4LrU3gDcauzFDvpL7Rwk2unyrKG8PtWG5
	+pZ9nVnxoQL769ABFL1+GHeJZ9TdE+2T4gKZSW68CVfQUeebZ2ZGHYn9ZqdtWfEVImWdwfm0gis+e
	03L656vxyfOUX2en7et+5WjeI0cs6dcOKmDzoj9BSpJgQpkKQcp9pAiIeNAwzMijOzDYCo4rBByjP
	VCbmmXUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZk1G-000000026h8-3spY;
	Sat, 05 Dec 2026 07:17:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZk1F-000000026gu-2ekh
	for linux-i3c@lists.infradead.org;
	Sat, 05 Dec 2026 07:17:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C5EF1601F8;
	Sat,  5 Dec 2026 07:17:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CC361F00936;
	Sat,  5 Dec 2026 07:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796455036;
	bh=RxK8wr+5cDw98NEdkYjWpzbBupIMuJ89tkYaeCuahyg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lg+fA6qClX7CEnEuuS7fhXEOFX7kGkuGYqn1fD7lsEEvldvewvqzDMeJ9wRZAUxB3
	 TO+s/mLNi307VcWUhiNZKC2dEfjrsZQgoDfd1Pu9CxYypnH0yJyR5tNUXvRKLmfRtX
	 p9JBGfyg5LjaUkBB4W+watAw84esaB4PuDS5L58rqFlb0hMxOpu4V3yhli61DcBB8u
	 9IHwVmg2wmCbFsel6ALtDn/TSzRa6OVfybbLW2ofie66qpBwI6GNqaUepRHpaQZU0m
	 7w4wmmoEuur8ndOmETBptLoiHi1IEA+gJyUlZB4G18KzGCvEbZi/Fs259y1nkGTMvq
	 XAzsCQGmb0+gg==
Message-ID: <sashiko-outbox-251216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] i3c: master: Drain IBI slot pool before freeing
To: "Sam Agazaryan" <samagazaryan@google.com>, linux-i3c@lists.infradead.org
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261205065552.2594113-4-samagazaryan@google.com>
References: <20261205065552.2594113-1-samagazaryan@google.com>
 <20261205065552.2594113-4-samagazaryan@google.com>
Date: Sat, 05 Dec 2026 07:17:16 +0000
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gaTNjOiBtYXN0ZXI6IHJlY3lj
bGVfaWJpX3Nsb3QgcmVtYWlucyBtYW5kYXRvcnkgaW4KICBpM2NfbWFzdGVyX2NoZWNrX29wcygp
Ci0tCgpjb21taXQgYWZiNDJhMGU4ZTliMmM4MjUxNjc2ZDk5ZWU1ZGY3MzI0YTJiMTUzNApBdXRo
b3I6IFNhbSBBZ2F6YXJ5YW4gPHNhbWFnYXphcnlhbkBnb29nbGUuY29tPgoKaTNjOiBtYXN0ZXI6
IERyYWluIElCSSBzbG90IHBvb2wgYmVmb3JlIGZyZWVpbmcKClRoaXMgY29tbWl0IHRyYWNrcyBp
bi11c2UgZ2VuZXJpYyBJQkkgc2xvdHMgc28gaTNjX2dlbmVyaWNfaWJpX2ZyZWVfcG9vbCgpCmNh
bmNlbHMgdW5zdGFydGVkIElCSSB3b3JrIGFuZCBkZWZlcnMgZnJlZWluZyB0aGUgcG9vbCB1bnRp
bCB0aGUgbGFzdCBzbG90CmlzIHJldHVybmVkLiAgaTNjX21hc3Rlcl9oYW5kbGVfaWJpKCkgbm93
IHJlY3ljbGVzIHNsb3RzIGRpcmVjdGx5IHRvIHRoZWlyCnBvb2wgaW5zdGVhZCBvZiBjYWxsaW5n
IHRoZSBjb250cm9sbGVyJ3MgcmVjeWNsZV9pYmlfc2xvdCBjYWxsYmFjay4KCj4gZGlmZiAtLWdp
dCBhL2luY2x1ZGUvbGludXgvaTNjL21hc3Rlci5oIGIvaW5jbHVkZS9saW51eC9pM2MvbWFzdGVy
LmgKPiBpbmRleCBiMDRmZGFkYmJlNjkzLi5mMGI4ZmU4OWEzY2M4IDEwMDY0NAo+IC0tLSBhL2lu
Y2x1ZGUvbGludXgvaTNjL21hc3Rlci5oCj4gKysrIGIvaW5jbHVkZS9saW51eC9pM2MvbWFzdGVy
LmgKClsgLi4uIF0KCj4gQEAgLTQ2NywxMCArNDY4LDkgQEAgc3RydWN0IGkzY19idXMgewo+ICAg
KgkJIGZsYWcgc2V0IGFuZCB0aGVuIGRlYWN0aXZhdGUgdGhlIGhhcmR3YXJlIElSUSBvbiB0aGUK
PiAgICoJCSBjb250cm9sbGVyIGVuZC4KPiAgICoJCSBUaGlzIG1ldGhvZCBpcyBtYW5kYXRvcnkg
b25seSBpZiAtPnJlcXVlc3RfaWJpIGlzIG5vdCBOVUxMLgo+IC0gKiBAcmVjeWNsZV9pYmlfc2xv
dDogcmVjeWNsZSBhbiBJQkkgc2xvdC4gQ2FsbGVkIGV2ZXJ5IHRpbWUgYW4gSUJJIGhhcyBiZWVu
Cj4gLSAqCQkgICAgICBwcm9jZXNzZWQgYnkgaXRzIGhhbmRsZXIuIFRoZSBJQkkgc2xvdCBzaG91
bGQgYmUgcHV0IGJhY2sKPiAtICoJCSAgICAgIGluIHRoZSBJQkkgc2xvdCBwb29sIHNvIHRoYXQg
dGhlIGNvbnRyb2xsZXIgY2FuIHJlLXVzZSBpdAo+IC0gKgkJICAgICAgZm9yIGEgZnV0dXJlIElC
SQo+ICsgKiBAcmVjeWNsZV9pYmlfc2xvdDogcmVjeWNsZSBhbiBJQkkgc2xvdC4gVGhlIGNvcmUg
bm8gbG9uZ2VyIGNhbGxzIHRoaXM6IGl0Cj4gKyAqCQkgICAgICByZXR1cm5zIElCSSBzbG90cyB0
byB0aGVpciBnZW5lcmljIHBvb2wgaXRzZWxmIG9uY2UgdGhlCj4gKyAqCQkgICAgICBJQkkgaGFu
ZGxlciBoYXMgcnVuLgo+ICAgKgkJICAgICAgVGhpcyBtZXRob2QgaXMgbWFuZGF0b3J5IG9ubHkg
aWYgLT5yZXF1ZXN0X2liaSBpcyBub3QKPiAgICoJCSAgICAgIE5VTEwuCj4gICAqIEBlbmFibGVf
aG90am9pbjogZW5hYmxlIGhvdCBqb2luIGV2ZW50IGRldGVjdC4KCltTZXZlcml0eTogTG93XQpT
aG91bGQgcmVjeWNsZV9pYmlfc2xvdCBzdGlsbCBiZSBtYW5kYXRvcnkgd2hlbiByZXF1ZXN0X2li
aSBpcyBzZXQ/CgppM2NfbWFzdGVyX2NoZWNrX29wcygpIHN0aWxsIHJldHVybnMgLUVJTlZBTCBp
ZiBvcHMtPnJlcXVlc3RfaWJpIGlzIHNldAp3aXRob3V0IG9wcy0+cmVjeWNsZV9pYmlfc2xvdCwg
Zm9yY2luZyBuZXcgY29udHJvbGxlciBkcml2ZXJzIHRvIGRlZmluZSBhCmRlYWQgY2FsbGJhY2su
ICBpM2NfZGV2X3JlY3ljbGVfaWJpX3Nsb3RfY29udHJvbGxlcigpIGFscmVhZHkgY2hlY2tzIGZv
cgphIG5vbi1OVUxMIGNhbGxiYWNrLCBzbyB0aGlzIGNoZWNrIGFuZCBkb2MgcmVxdWlyZW1lbnQg
Y2FuIGJlIGRyb3BwZWQuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtv
LmRldi8jL3BhdGNoc2V0LzIwMjYxMjA1MDY1NTUyLjI1OTQxMTMtMS1zYW1hZ2F6YXJ5YW5AZ29v
Z2xlLmNvbT9wYXJ0PTMKCi0tIApsaW51eC1pM2MgbWFpbGluZyBsaXN0CmxpbnV4LWkzY0BsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtaTNjCg==

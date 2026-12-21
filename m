Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B34606A31A
	for <linux-i3c@archiver.kernel.org>; Mon, 21 Dec 2026 13:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ll+uYFck;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVEwG+q3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gK4NaRoeClzfNuYoRKp+RTcwLlXDzJctArgsxGDUWA8=; b=ll+uYFcktZrp5XxHbPX3BsGaid
	kbvN5ieAH6pPNBVGAnSit2L23Z/pJ6dR8Tr49vAILTucXRgIFXFhnxEVAhgLLqcArb7taH6hrtPTR
	q3Len1kDFDfulCxqvzy57wuMrwcbrhLEXU6vrEUeELr07EUMRphORRk91cVW3SZPtN6rpu8TVvH3u
	cUVmN33jFyDhrJJ77ZaXLJTgg17hwzGabVOMtTJOyynIag/vvAYMm0D6E2+wxEsgP2l5mJsMBKAA1
	DV+hs4NOOofsrtC3cDDJU9cf8C0N6xWkJPZ5C5xOOpuBjpa6mL5M62npTWCaz9mhcxR6YBjbOc7wU
	8JiefjsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdKF-0000000861X-0cnB;
	Mon, 21 Dec 2026 13:21:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdKE-0000000860W-0v3B
	for linux-i3c@lists.infradead.org;
	Mon, 21 Dec 2026 13:21:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AD6A642EF2;
	Mon, 21 Dec 2026 13:21:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A2D91F000D9;
	Mon, 21 Dec 2026 13:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859273;
	bh=+SwaLeL/E/u8YcmPQ9gyRbUoKF17gRQLV/aUpwyIsas=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kVEwG+q3hlFnNMvshbJ1Q3Y0xIZ3j7f+EWFDZbkbcy1pMeN20v9vca0Gscyy7rTGX
	 Uh2KtlWREoCtzmuTvPVW8FZWVfzDgrvvjNr2oFNnXQBQm6oE0brOOKuiLnJnXL7Yq+
	 KpCs7u1kGGaXSEdDpLS2fnMpLPmwoOYA160z+GfWYkfxcfDn50MeqNpRllEFREgVEp
	 FO9AWkd2onYMfLQTr8oa98lLQN4zDueAkfS+fpmLb9Bd6LmB5LUFbXBRTuZK/MbKqP
	 Bn6no2twM4dxy0bgRA3goGBBO63wlYZOHZjgOofE+dBuXXzqxE934opNjdl8txRzV5
	 HNRZwT75NTRgg==
Message-ID: <sashiko-outbox-281682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] i3c: dw: drain RX FIFO data for out-of-range
 response TIDs
To: "Shubham Patil" <shubhamsanjay.patil@amd.com>
Cc: linux-i3c@lists.infradead.org, Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261221-msft_tid_crash-v1-1-a1a62a0a3c2d@amd.com>
References: <20261221-msft_tid_crash-v1-0-a1a62a0a3c2d@amd.com>
 <20261221-msft_tid_crash-v1-1-a1a62a0a3c2d@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 13:21:13 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gaTNjOiBkdzogdW5ib3Vu
ZGVkIFJYIEZJRk8gZHJhaW4gb24gb3V0LW9mLXJhbmdlIFRJRCBpbiBoYXJkCiAgSVJRCi0tCgpj
b21taXQgN2MxNTI1MGIyMzgwOTBhZTRkNDA0YzE1ZWFiMjA2ZjVmMjgxM2VlNQpBdXRob3I6IFNo
dWJoYW0gUGF0aWwgPHNodWJoYW1zYW5qYXkucGF0aWxAYW1kLmNvbT4KCmkzYzogZHc6IGRyYWlu
IFJYIEZJRk8gZGF0YSBmb3Igb3V0LW9mLXJhbmdlIHJlc3BvbnNlIFRJRHMKClRoaXMgY29tbWl0
IGFkZHMgZHdfaTNjX21hc3Rlcl9kcmFpbl9yeF9maWZvKCkgYW5kIGNhbGxzIGl0IGluCmR3X2kz
Y19tYXN0ZXJfZW5kX3hmZXJfbG9ja2VkKCkgdG8gZGlzY2FyZCBSWCBGSUZPIHBheWxvYWQgYnl0
ZXMgZm9yCnJlc3BvbnNlcyB3aG9zZSBUSUQgaXMgb3V0c2lkZSB0aGUgY3VycmVudCB0cmFuc2Zl
cidzIGNvbW1hbmQgYXJyYXkuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2kzYy9tYXN0ZXIvZHct
aTNjLW1hc3Rlci5jIGIvZHJpdmVycy9pM2MvbWFzdGVyL2R3LWkzYy1tYXN0ZXIuYwo+IGluZGV4
IDllNjUyNjg5NDhhZjcuLjQ0MjQ5NDg5YmMwZTkgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9pM2Mv
bWFzdGVyL2R3LWkzYy1tYXN0ZXIuYwo+ICsrKyBiL2RyaXZlcnMvaTNjL21hc3Rlci9kdy1pM2Mt
bWFzdGVyLmMKPiBAQCAtMzc4LDYgKzM3OCwxNiBAQCBzdGF0aWMgdm9pZCBkd19pM2NfbWFzdGVy
X3JlYWRfcnhfZmlmbyhzdHJ1Y3QgZHdfaTNjX21hc3RlciAqbWFzdGVyLAo+ICAJaTNjX3JlYWRs
X2ZpZm8obWFzdGVyLT5yZWdzICsgUlhfVFhfREFUQV9QT1JULCBieXRlcywgbmJ5dGVzKTsKPiAg
fQo+ICAKPiArc3RhdGljIHZvaWQgZHdfaTNjX21hc3Rlcl9kcmFpbl9yeF9maWZvKHN0cnVjdCBk
d19pM2NfbWFzdGVyICptYXN0ZXIsCj4gKwkJCQkJaW50IG5ieXRlcykKPiArewo+ICsJaW50IG53
b3JkcyA9IERJVl9ST1VORF9VUChuYnl0ZXMsIDQpOwo+ICsJaW50IGk7Cj4gKwo+ICsJZm9yIChp
ID0gMDsgaSA8IG53b3JkczsgaSsrKQo+ICsJCXJlYWRsKG1hc3Rlci0+cmVncyArIFJYX1RYX0RB
VEFfUE9SVCk7Cj4gK30KClsgLi4uIF0KCj4gQEAgLTQ4MiwyMSArNDkyLDI4IEBAIHN0YXRpYyB2
b2lkIGR3X2kzY19tYXN0ZXJfZW5kX3hmZXJfbG9ja2VkKHN0cnVjdCBkd19pM2NfbWFzdGVyICpt
YXN0ZXIsIHUzMiBpc3IpCj4gIAlmb3IgKGkgPSAwOyBpIDwgbnJlc3A7IGkrKykgewo+ICAJCXN0
cnVjdCBkd19pM2NfY21kICpjbWQ7Cj4gIAkJdTMyIHJlc3AsIHRpZCwgbGVuOwo+ICsJCXU4IGVy
cm9yOwo+ICAKPiAgCQlyZXNwID0gcmVhZGwobWFzdGVyLT5yZWdzICsgUkVTUE9OU0VfUVVFVUVf
UE9SVCk7Cj4gIAo+ICAJCXRpZCA9IFJFU1BPTlNFX1BPUlRfVElEKHJlc3ApOwo+ICsJCWxlbiA9
IFJFU1BPTlNFX1BPUlRfREFUQV9MRU4ocmVzcCk7Cj4gKwkJZXJyb3IgPSBSRVNQT05TRV9QT1JU
X0VSUl9TVEFUVVMocmVzcCk7Cj4gKwo+ICAJCWlmICh0aWQgPj0geGZlci0+bmNtZHMpIHsKPiAt
CQkJZGV2X2Vycl9yYXRlbGltaXRlZCgmbWFzdGVyLT5iYXNlLmRldiwKPiAtCQkJCQkgICAgInJl
c3BvbnNlIHRpZD0ldSwgbmNtZHM9JXVcbiIsCj4gLQkJCQkJICAgIHRpZCwgeGZlci0+bmNtZHMp
Owo+ICsJCQlkZXZfd2Fybl9yYXRlbGltaXRlZCgmbWFzdGVyLT5iYXNlLmRldiwKPiArCQkJCQkg
ICAgICJkaXNjYXJkaW5nIHJlc3BvbnNlIGZvciBUSUQgJXUsIHRyYW5zZmVyIGhhcyAldSBjb21t
YW5kKHMpXG4iLAo+ICsJCQkJCSAgICAgdGlkLCB4ZmVyLT5uY21kcyk7Cj4gKwo+ICsJCQlpZiAo
bGVuICYmICFlcnJvcikKPiArCQkJCWR3X2kzY19tYXN0ZXJfZHJhaW5fcnhfZmlmbyhtYXN0ZXIs
IGxlbik7Cj4gKwo+ICAJCQlyZXQgPSAtRUlPOwo+ICAJCQljb250aW51ZTsKPiAgCQl9CgpbU2V2
ZXJpdHk6IE1lZGl1bV0KQ2FuIGR3X2kzY19tYXN0ZXJfZHJhaW5fcnhfZmlmbygpIHN0YWxsIGhh
cmQgSVJRIGNvbnRleHQgYW5kIG92ZXItZHJhaW4gdGhlClJYIEZJRk8gaGVyZT8KCmxlbiBpcyBh
IDE2LWJpdCBmaWVsZCBmcm9tIFJFU1BPTlNFX1BPUlRfREFUQV9MRU4ocmVzcCksIHNvIGEgY29y
cnVwdGVkCnJlc3BvbnNlIGNhbiB0cmlnZ2VyIHVwIHRvIDE2LDM4NCByZWFkbCgpIGNhbGxzIHdp
dGhvdXQgY2FwcGluZyBhZ2FpbnN0Cm1hc3Rlci0+Y2Fwcy5yeGZpZm9kZXB0aCBvciBhY3R1YWwg
RklGTyBvY2N1cGFuY3kuICBUaGlzIHJ1bnMgaW4KZHdfaTNjX21hc3Rlcl9pcnFfaGFuZGxlcigp
IHVuZGVyIG1hc3Rlci0+eGZlcnF1ZXVlLmxvY2ssIHN0YWxsaW5nIElSUXMuCgpSRVNQT05TRV9R
VUVVRV9QT1JUIGhhcyBubyBkaXJlY3Rpb24gYml0IGFuZCBhbiBvdXQtb2YtcmFuZ2UgVElEIGhh
cyBubwptYXRjaGluZyBkd19pM2NfY21kLiAgRHJhaW5pbmcgbGVuIGJ5dGVzIHdoZW4gZmV3ZXIg
Ynl0ZXMgd2VyZSBxdWV1ZWQKdW5kZXJmbG93cyB0aGUgUlggRklGTyBvciBjb25zdW1lcyBkYXRh
IG1lYW50IGZvciBsYXRlciByZXNwb25zZXMgaW4gdGhlCnNhbWUgYmF0Y2ggYmVmb3JlIGNvbnRp
bnVpbmcgdGhlIGxvb3AuCgpCZWNhdXNlIHJldCA9IC1FSU8gYWxyZWFkeSBtYWtlcyBkd19pM2Nf
bWFzdGVyX2RlcXVldWVfeGZlcl9sb2NrZWQoKSByZXNldAp0aGUgUlggRklGTyBhbmQgcmVzcG9u
c2UgcXVldWUgYWZ0ZXIgdGhlIGxvb3AsIGJyZWFraW5nIG91dCBvZiB0aGUgbG9vcCBvbgphbiBv
dXQtb2YtcmFuZ2UgVElEIGF2b2lkcyBib3RoIHByb2JsZW1zLiAgSWYgZHdfaTNjX21hc3Rlcl9k
cmFpbl9yeF9maWZvKCkKaXMgcmV0YWluZWQsIGl0IHNob3VsZCBjYXAgdGhlIGRyYWluIHRvIHRo
ZSBSWCBGSUZPIGRlcHRoIG9yIGN1cnJlbnQgbGV2ZWwuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcg
wrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjIxLW1zZnRfdGlkX2NyYXNo
LXYxLTAtYTFhNjJhMGEzYzJkQGFtZC5jb20/cGFydD0xCgotLSAKbGludXgtaTNjIG1haWxpbmcg
bGlzdApsaW51eC1pM2NAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWkzYwo=

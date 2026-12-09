Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B0E606A32D
	for <linux-i3c@archiver.kernel.org>; Wed,  9 Dec 2026 00:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=obeNvQHV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F79WVo7L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g5clsWZgJBSr9hSretmr671+/0p30o8x6qpWyfDCzAU=; b=obeNvQHV6Q3vnp/XLUC6aIKExu
	LrUUE5dJjLQ9QHz9C3BRBeNzMVq8vxhOO/qFCvzvVhDXSt9H8kusCOBwchr0hMWTzSys9ewJpXSu0
	DPQuKGMVQB0GqNAJsezvqhBcPe4NJfsFweKyzfPAqBmEY7y0Ic0qpu9D8TuzJMxX/S9cX1/faEk/R
	7nsYQ/XvbWu/t+D7UzWlmlOQOHdXaj1m2JhoYNKF/G221HMryDPEbiQzhTZaWdlpTKwuQBTFrQVRI
	tDZf+kIS/dmdyG3qi/LsBPYdV9crT4YFgg09Sv+6X8CJG5TTyn6vBFnr0bYWjDYLg6UW+1Le1B/w3
	ietpvBrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb5XO-0000000AckX-2Isc;
	Wed, 09 Dec 2026 00:28:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb5XN-0000000AckF-0giT
	for linux-i3c@lists.infradead.org;
	Wed, 09 Dec 2026 00:28:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76B2F40543;
	Wed,  9 Dec 2026 00:28:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE2191F0092B;
	Wed,  9 Dec 2026 00:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796776080;
	bh=eKlY6Zy2klP7KbW3jvNlCAMvTGCgf3YOuoU2jk9Kb10=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F79WVo7LuNxCTXTMehDpIBJOtuTWR4WScX7hL3ceAZlt3Oq1ppIbwRE3SAHHnx5CG
	 EeXWRF4DojpiZ5FKncQ1MkYaHt4YQwsaa+4pt+O04fA+bzduIJcN1FB+z35V8mTzxc
	 j+6kgLe4iIXXroRCaBxVPCyql4u5UcV49oxeMOXollobiVoI6sjOzBpOVqsey0P79O
	 OvefvrTs7mRgGMgGqmZ2aG6Q+XYpvOgGxfRhq3vTvaMFc4V7DUvP6ZtCmJ7nIctguj
	 YyfmVXI2z5suKC7skScJn0UnEtOA6w5Xgyem3oDIHM/oaUSICIWp4GM8fVG1o6nEzG
	 z5pKuZpHcpiUw==
Message-ID: <sashiko-outbox-257713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/4] i3c: add i3cdev module to expose i3c dev in /dev
To: "Sam Agazaryan" <samagazaryan@google.com>, linux-i3c@lists.infradead.org
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, wsa+renesas@sang-engineering.com
In-Reply-To: <20261208002704.2542659-3-samagazaryan@google.com>
References: <20261208002704.2542659-1-samagazaryan@google.com>
 <20261208002704.2542659-3-samagazaryan@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 00:27:59 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGkzYzogbWlzc2luZyBl
dmVuLWxlbmd0aCBjaGVjayBmb3IgSERSLUREUiBpbiBpM2NkZXYgYW5kCiAgc3ZjLWkzYwotIFtN
ZWRpdW1dIGkzYzogaTNjZGV2X2lvY194ZmVyKCkgb21pdHMgZmlsZS0+Zl9tb2RlIHJlYWQvd3Jp
dGUKICBwZXJtaXNzaW9uIGNoZWNrcwotLQoKY29tbWl0IDYzNmM5NjE4OTc3NjIyYjdlM2NlZjg3
YjBhMTJjYzdiMjBjYTljYTEKQXV0aG9yOiBWaXRvciBTb2FyZXMgPHZpdG9yLnNvYXJlc0B0b3Jh
ZGV4LmNvbT4KCmkzYzogYWRkIGkzY2RldiBtb2R1bGUgdG8gZXhwb3NlIGkzYyBkZXYgaW4gL2Rl
dgoKVGhpcyBjb21taXQgYWRkcyB0aGUgaTNjZGV2IGRyaXZlciB0byBleHBvc2UgbWF0Y2hpbmcg
STNDIHRhcmdldHMgYXMKY2hhcmFjdGVyIGRldmljZXMgdW5kZXIgL2Rldi9idXMvaTNjLyB3aXRo
IHJlYWQoKSwgd3JpdGUoKSwgSTNDX0lPQ19YRkVSLAphbmQgSTNDX0lPQ19HRVRfQ0FQUyBzdXBw
b3J0LCBhbmQgbW92ZXMgZW51bSBpM2NfeGZlcl9tb2RlIHRvIGEgbmV3IFVBUEkKaGVhZGVyLgoK
PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9pM2MvaTNjZGV2LmMgYi9kcml2ZXJzL2kzYy9pM2NkZXYu
Ywo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uZDE1MzFkNDIy
YWZkYQo+IC0tLSAvZGV2L251bGwKPiArKysgYi9kcml2ZXJzL2kzYy9pM2NkZXYuYwo+IEBAIC0w
LDAgKzEsNTUwIEBACgpbIC4uLiBdCgo+ICsvKiBWYWxpZGF0ZSB0aGUgdHJhbnNmZXJzIHBhc3Nl
ZCBieSB1c2Vyc3BhY2UgYmVmb3JlIGFsbG9jYXRpbmcgYW55dGhpbmcgKi8KPiArc3RhdGljIGlu
dCBpM2NkZXZfY2hlY2tfeGZlcnMoY29uc3Qgc3RydWN0IGkzY19pb2NfeGZlciAqeGZlcnMsCj4g
KwkJCSAgICAgIHVuc2lnbmVkIGludCBueGZlcnMpCj4gK3sKPiArCWVudW0gaTNjX3hmZXJfbW9k
ZSBtb2RlID0geGZlcnNbMF0ubW9kZTsKPiArCXVuc2lnbmVkIGludCBpLCB0b3RhbF9sZW4gPSAw
Owo+ICsKPiArCXN3aXRjaCAobW9kZSkgewo+ICsJY2FzZSBJM0NfU0RSOgo+ICsJY2FzZSBJM0Nf
SERSX0REUjoKPiArCWNhc2UgSTNDX0hEUl9UU1A6Cj4gKwljYXNlIEkzQ19IRFJfVFNMOgo+ICsJ
CWJyZWFrOwo+ICsJZGVmYXVsdDoKPiArCQlyZXR1cm4gLUVJTlZBTDsKPiArCX0KPiArCj4gKwlm
b3IgKGkgPSAwOyBpIDwgbnhmZXJzOyBpKyspIHsKPiArCQljb25zdCBzdHJ1Y3QgaTNjX2lvY194
ZmVyICp4ZmVyID0gJnhmZXJzW2ldOwo+ICsKPiArCQlpZiAoeGZlci0+bW9kZSAhPSBtb2RlIHx8
ICF4ZmVyLT5sZW4gfHwKPiArCQkgICAgbWVtY2hyX2ludih4ZmVyLT5wYWQsIDAsIHNpemVvZih4
ZmVyLT5wYWQpKSB8fAo+ICsJCSAgICAobW9kZSA9PSBJM0NfU0RSICYmIHhmZXItPmRpcmVjdGlv
biAhPSBJM0NfREVWX0RJUl9XUklURSAmJgo+ICsJCSAgICAgeGZlci0+ZGlyZWN0aW9uICE9IEkz
Q19ERVZfRElSX1JFQUQpKQo+ICsJCQlyZXR1cm4gLUVJTlZBTDsKPiArCj4gKwkJdG90YWxfbGVu
ICs9IHhmZXItPmxlbjsKPiArCX0KCltTZXZlcml0eTogTWVkaXVtXQpTaG91bGQgaTNjZGV2X2No
ZWNrX3hmZXJzKCkgcmVqZWN0IG9kZCBsZW5ndGhzIGZvciBJM0NfSERSX0REUiB0cmFuc2ZlcnM/
CgpNSVBJIEkzQyBIRFItRERSIGZyYW1lcyAxNi1iaXQgZGF0YSB3b3JkcyBhbmQgcmVxdWlyZXMg
ZXZlbiBsZW5ndGhzIChhcwplbmZvcmNlZCBpbiBtaXBpLWkzYy1oY2kpLiAgTmVpdGhlciBpM2Nk
ZXZfY2hlY2tfeGZlcnMoKSBub3IKaTNjX2Rldl9kb194ZmVyc19sb2NrZWQoKSBjaGVja3MgdGhp
cywgYW5kIHN2Y19pM2NfbWFzdGVyX2kzY194ZmVycygpIG9ubHkKY2hlY2tzIHRoZSB1cHBlciBG
SUZPIGJvdW5kIGRlc3BpdGUgbm90aW5nIEREUiBvbmx5IHN1cHBvcnRzIGV2ZW4gbGVuZ3Rocy4K
Ck9uIGEgU2lsdmFjbyBjb250cm9sbGVyLCBhbiBvZGQtbGVuZ3RoIEkzQ19IRFJfRERSIHRyYW5z
ZmVyIGZyb20gdXNlcnNwYWNlCmdldHMgcHJvZ3JhbW1lZCBpbnRvIHRoZSBUWCBGSUZPIG9yIE1D
VFJMIFJEVEVSTSBpbnN0ZWFkIG9mIHJldHVybmluZwotRUlOVkFMLiAgUmVqZWN0aW5nIG9kZCBs
ZW5ndGhzIGluIGkzY2Rldl9jaGVja194ZmVycygpIG9yIHRoZSBJM0MgY29yZQp3b3VsZCBjYXRj
aCBpbnZhbGlkIGZyYW1pbmcgYmVmb3JlIGl0IHJlYWNoZXMgdGhlIGNvbnRyb2xsZXIuCgpbIC4u
LiBdCgo+ICtzdGF0aWMgbG9uZwo+ICtpM2NkZXZfaW9jdGwoc3RydWN0IGZpbGUgKmZpbGUsIHVu
c2lnbmVkIGludCBjbWQsIHVuc2lnbmVkIGxvbmcgYXJnKQo+ICt7Cj4gKwlzdHJ1Y3QgaTNjZGV2
X2RhdGEgKmkzY2RldiA9IGZpbGUtPnByaXZhdGVfZGF0YTsKPiArCXZvaWQgX191c2VyICp1YXJn
ID0gKHZvaWQgX191c2VyICopYXJnOwo+ICsKPiArCS8qCj4gKwkgKiBNYXRjaCBvbiB0aGUgY29t
bWFuZCBudW1iZXIgYW5kIGlnbm9yZSB0aGUgc2l6ZSBlbmNvZGVkIGluIHRoZQo+ICsJICogY29t
bWFuZDogSTNDX0lPQ19YRkVSKE4pIGVuY29kZXMgdGhlIG51bWJlciBvZiB0cmFuc2ZlcnMgdGhl
cmUsIGFuZAo+ICsJICogYSBuZXdlciBzdHJ1Y3QgaTNjX2lvY19jYXBzIG1heSBiZSBsYXJnZXIs
IHdpdGggaXRzIHNpemUgZmllbGQKPiArCSAqIHNheWluZyBob3cgbXVjaCB0byBmaWxsIGluLgo+
ICsJICovCj4gKwlpZiAoX0lPQ19UWVBFKGNtZCkgIT0gSTNDX0RFVl9JT0NfTUFHSUMgfHwKPiAr
CSAgICBfSU9DX0RJUihjbWQpICE9IChfSU9DX1JFQUQgfCBfSU9DX1dSSVRFKSkKPiArCQlyZXR1
cm4gLUVOT1RUWTsKPiArCj4gKwlpZiAoX0lPQ19OUihjbWQpID09IF9JT0NfTlIoSTNDX0lPQ19H
RVRfQ0FQUykpCj4gKwkJcmV0dXJuIGkzY2Rldl9pb2NfZ2V0X2NhcHMoaTNjZGV2LCB1YXJnKTsK
PiArCj4gKwlpZiAoX0lPQ19OUihjbWQpID09IF9JT0NfTlIoSTNDX0lPQ19YRkVSKDApKSkKPiAr
CQlyZXR1cm4gaTNjZGV2X2lvY194ZmVyKGkzY2RldiwgY21kLCB1YXJnKTsKPiArCj4gKwlyZXR1
cm4gLUVOT1RUWTsKPiArfQoKW1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCBJM0NfSU9DX1hGRVIg
Y2hlY2sgZmlsZS0+Zl9tb2RlIGJlZm9yZSBpc3N1aW5nIHRyYW5zZmVycz8KCmkzY2Rldl9vcGVu
KCkgYWNjZXB0cyBPX1JET05MWSBhbmQgT19XUk9OTFkgb3BlbnMsIGFuZCBpM2NkZXZfaW9jdGwo
KQpkaXNwYXRjaGVzIEkzQ19JT0NfWEZFUiB3aXRob3V0IGNoZWNraW5nIEZNT0RFX1JFQUQgb3Ig
Rk1PREVfV1JJVEUuICBBCnByb2Nlc3Mgd2l0aCBhbiBPX1JET05MWSBmZCBjYW4gYnlwYXNzIFZG
UyB3cml0ZSgyKSBjaGVja3MgYW5kIGlzc3VlCmFyYml0cmFyeSBTRFIgb3IgSERSIHdyaXRlcywg
YW5kIGFuIE9fV1JPTkxZIGZkIGNhbiBwZXJmb3JtIHJlYWRzLgoKQ2hlY2tpbmcgRk1PREVfUkVB
RCBhbmQgRk1PREVfV1JJVEUgYWdhaW5zdCBpM2NkZXZfeGZlcl9pc19yZWFkKCkgYmVmb3JlCnN1
Ym1pdHRpbmcgdHJhbnNmZXJzIHdvdWxkIGFsaWduIEkzQ19JT0NfWEZFUiB3aXRoIHJlYWQoKSBh
bmQgd3JpdGUoKQpiZWZvcmUgdGhpcyBuZXcgVUFQSSBpcyBmcm96ZW4uCgotLSAKU2FzaGlrbyBB
SSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA4MDAyNzA0
LjI1NDI2NTktMS1zYW1hZ2F6YXJ5YW5AZ29vZ2xlLmNvbT9wYXJ0PTIKCi0tIApsaW51eC1pM2Mg
bWFpbGluZyBsaXN0CmxpbnV4LWkzY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtaTNjCg==

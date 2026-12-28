Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE87606A31F
	for <linux-i3c@archiver.kernel.org>; Mon, 28 Dec 2026 07:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YZNiJYMZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVF4BAUA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R6QDQVTcwwQqJzPdHkU5AAc+xDDIr5xb0Yh9zoK25+Q=; b=YZNiJYMZcff9qYtpZlKCZLGtgH
	UAp4XjCmbFKaIrZ4mlWXHhoyElti4gJQbnZMfSvwhTkDYVfQIZqsyr3I5Zz0R4164Ka0Bze6rJjn3
	2TpVNf1gMQV7z6bxJibPWI8Mfsjgruew3AlsIWp0elDL7kkXtTin+8rQkiwqt1+krp0NtvfMyrekH
	JxCNNwyKgLjup9GyPO+AG+LrG+LAF0NhErjN1CPlmnIl3qVvoniMseAG+PwnnAaeNqh82bcyTfCWE
	30uIbSxXDM7YgGrto6rU+pTl5qqP+0Y3mW1DRVAQwj+jvLzrQSut/J2fB/j0hlnX1MdEkPd4/fxRI
	hepBjQQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi54Z-00000001l58-0eL7;
	Mon, 28 Dec 2026 07:23:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi54W-00000001l4t-3hSm
	for linux-i3c@lists.infradead.org;
	Mon, 28 Dec 2026 07:23:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DF1D241712;
	Mon, 28 Dec 2026 07:23:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 995021F000D9;
	Mon, 28 Dec 2026 07:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442587;
	bh=RShk8+AToEP2kzyjO65T/22TwX3x8i16x1Ai2qqHe/Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eVF4BAUAk1dAw7tMEET4xq3ipPeWCA5Wxl8KW2jHir3a/LRp0h1JlXN7/HPCTsWhg
	 mkoXIbcuPBAdwWzOvPB9wv+MeRqro3N2Xda2U5M2iuwOmlbUanFzZ+Tj3OI7nORjIG
	 t0TUThHNnryA3LjlkLWSzpKRH/FCn08OW3WV4n9IV2STGPB/TYbUYBMet/WA7BdXw9
	 Q/EfvVNE4eL2VIKU2SlNruMEga+NyUT2qn1QBSDxyN3ZglkSEknEmsiLe7fhh2pC7Q
	 pVaOpMK7FX/V1VVuadAwjSEQlE87tAS28J3rg9D+8TzMdU6SxgMjCemqT3SjCn06QH
	 U6WC4uULDWvwg==
Message-ID: <sashiko-outbox-290106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/3] i3c: master: amd: Add hot-join support
To: "Shubham Patil" <shubhamsanjay.patil@amd.com>
Cc: linux-i3c@lists.infradead.org, Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261228071043.864331-4-shubhamsanjay.patil@amd.com>
References: <20261228071043.864331-1-shubhamsanjay.patil@amd.com>
 <20261228071043.864331-4-shubhamsanjay.patil@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 07:23:07 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGkzYzogbWFzdGVyOiBh
bWQ6IHVuZ3VhcmRlZCBJQkkgRklGTyBkcmFpbiBpbgogIHhpM2NfbWFzdGVyX2lycV9oYW5kbGVy
KCkKLSBbTG93XSBpM2M6IG1hc3RlcjogYW1kOiB1bmNvbmRpdGlvbmFsIHJlZ19sb2NrIGluCiAg
eGkzY19tYXN0ZXJfaXJxX2hhbmRsZXIoKQotLQoKY29tbWl0IDkzNDAyNWRiMGU5ZWY4YmM0ZjQ4
MTdmOTczNTE0ZWQ0ZGVkYzc5MWYKQXV0aG9yOiBTaHViaGFtIFBhdGlsIDxzaHViaGFtc2FuamF5
LnBhdGlsQGFtZC5jb20+CgppM2M6IG1hc3RlcjogYW1kOiBBZGQgaG90LWpvaW4gc3VwcG9ydAoK
VGhpcyBjb21taXQgYWRkcyBIb3QtSm9pbiBzdXBwb3J0IHRvIHRoZSBBTUQgQVhJIEkzQyBtYXN0
ZXIgZHJpdmVyIGJ5CnByb2JpbmcgdGhlIEhvdC1Kb2luIEFDSyBjYXBhYmlsaXR5IGJpdCwgcmVn
aXN0ZXJpbmcgZW5hYmxlL2Rpc2FibGUKY2FsbGJhY2tzLCBhbmQgcXVldWVpbmcgSG90LUpvaW4g
ZXZlbnRzIGZyb20gdGhlIGNvbnRyb2xsZXIgSVJRIGhhbmRsZXIuCgo+IGRpZmYgLS1naXQgYS9k
cml2ZXJzL2kzYy9tYXN0ZXIvYW1kLWkzYy1tYXN0ZXIuYyBiL2RyaXZlcnMvaTNjL21hc3Rlci9h
bWQtaTNjLW1hc3Rlci5jCj4gaW5kZXggYzhkZjQ5YWNkNWFjMC4uYTAwODRkZjQ5NjIxYyAxMDA2
NDQKPiAtLS0gYS9kcml2ZXJzL2kzYy9tYXN0ZXIvYW1kLWkzYy1tYXN0ZXIuYwo+ICsrKyBiL2Ry
aXZlcnMvaTNjL21hc3Rlci9hbWQtaTNjLW1hc3Rlci5jCgpbIC4uLiBdCgo+IEBAIC0xNjA0LDE3
ICsxNjA3LDY3IEBAIHN0YXRpYyB2b2lkIHhpM2NfbWFzdGVyX2hhbmRsZV9pYmkoc3RydWN0IHhp
M2NfbWFzdGVyICptYXN0ZXIpCgpbIC4uLiBdCgo+ICBzdGF0aWMgaXJxcmV0dXJuX3QgeGkzY19t
YXN0ZXJfaXJxX2hhbmRsZXIoaW50IGlycSwgdm9pZCAqZGV2X2lkKQo+ICB7Cj4gIAlzdHJ1Y3Qg
eGkzY19tYXN0ZXIgKm1hc3RlciA9IGRldl9pZDsKPiAgCXUzMiBzdGF0dXM7Cj4gIAo+IC0Jc3Rh
dHVzID0gaW9yZWFkMzIobWFzdGVyLT5tZW1iYXNlICsgWEkzQ19JTlRSX1NUQVRVU19PRkZTRVQp
Owo+IC0JaWYgKCFzdGF0dXMpCj4gLQkJcmV0dXJuIElSUV9OT05FOwo+ICsJLyogU2VyaWFsaXpl
IEhvdC1Kb2luIHN0YXR1cyBhbmQgcXVldWVpbmcgd2l0aCBlbmFibGUgYW5kIGRpc2FibGUuICov
Cj4gKwlzY29wZWRfZ3VhcmQoc3BpbmxvY2tfaXJxc2F2ZSwgJm1hc3Rlci0+cmVnX2xvY2spIHsK
PiArCQlzdGF0dXMgPSBpb3JlYWQzMihtYXN0ZXItPm1lbWJhc2UgKyBYSTNDX0lOVFJfU1RBVFVT
X09GRlNFVCk7Cj4gKwkJaWYgKCFzdGF0dXMpCj4gKwkJCXJldHVybiBJUlFfTk9ORTsKPiAgCj4g
LQkvKiBXcml0ZS0xLXRvLWNsZWFyIHRoZSBsYXRjaGVkIGV2ZW50cyBiZWZvcmUgc2VydmljaW5n
IHRoZW0uICovCj4gLQlpb3dyaXRlMzIoc3RhdHVzLCBtYXN0ZXItPm1lbWJhc2UgKyBYSTNDX0lO
VFJfU1RBVFVTX09GRlNFVCk7Cj4gKwkJLyogV3JpdGUtMS10by1jbGVhciB0aGUgbGF0Y2hlZCBl
dmVudHMgYmVmb3JlIHNlcnZpY2luZyB0aGVtLiAqLwo+ICsJCWlvd3JpdGUzMihzdGF0dXMsIG1h
c3Rlci0+bWVtYmFzZSArIFhJM0NfSU5UUl9TVEFUVVNfT0ZGU0VUKTsKPiArCj4gKwkJaWYgKChz
dGF0dXMgJiBYSTNDX0lOVFJfSEpfTUFTSykgJiYKPiArCQkgICAgKGlvcmVhZDMyKG1hc3Rlci0+
bWVtYmFzZSArIFhJM0NfSU5UUl9SRV9PRkZTRVQpICYKPiArCQkgICAgIFhJM0NfSU5UUl9ISl9N
QVNLKSkKPiArCQkJaTNjX21hc3Rlcl9xdWV1ZV9ob3Rqb2luKCZtYXN0ZXItPmJhc2UpOwo+ICsJ
fQoKW1NldmVyaXR5OiBMb3ddCkRvZXMgeGkzY19tYXN0ZXJfaXJxX2hhbmRsZXIoKSBuZWVkIHRv
IHRha2UgbWFzdGVyLT5yZWdfbG9jayB1bmNvbmRpdGlvbmFsbHkKb24gZXZlcnkgaW50ZXJydXB0
PwoKQmVmb3JlIHRoaXMgcGF0Y2gsIHN0YXR1cyByZWFkaW5nIGFuZCBjbGVhcmluZyBpbiB0aGUg
SVJRIGhhbmRsZXIgd2VyZQpsb2NrLWZyZWUuICBOb3cgZXZlcnkgaW50ZXJydXB0IHRha2VzIHJl
Z19sb2NrIGFjcm9zcyBNTUlPIGFjY2Vzc2VzIGFuZAppM2NfbWFzdGVyX3F1ZXVlX2hvdGpvaW4o
KSwgZXZlbiB3aGVuIEhvdC1Kb2luIGlzIGRpc2FibGVkIG9yIHVuc3VwcG9ydGVkLApjb250ZW5k
aW5nIHdpdGggeGkzY19tYXN0ZXJfc3VwcHJlc3NfaWJpX2Zvcl94ZmVyKCkgdHdpY2UgcGVyIHRy
YW5zZmVyLgoKU2luY2UgeGkzY19tYXN0ZXJfZW5hYmxlX2hvdGpvaW4oKSBhbmQgeGkzY19tYXN0
ZXJfZGlzYWJsZV9ob3Rqb2luKCkgYXJlIHJhcmUKc2xlZXBhYmxlIG1haW50ZW5hbmNlIGNhbGxi
YWNrcywgY291bGQgdGhleSBzZXJpYWxpemUgYWdhaW5zdCB0aGUgSVJRIGhhbmRsZXIKd2l0aCBk
aXNhYmxlX2lycSgpL2VuYWJsZV9pcnEoKSBpbnN0ZWFkPwoKPiAgCS8qIEV2ZW50IGxhdGNoZXMg
b25jZTsgZHJhaW4gdGhlIHF1ZXVlZCBJQkkgcmVzcG9uc2VzIChUSUQgY2hlY2tlZCBwZXIgZW50
cnkpLiAqLwo+ICAJaWYgKHN0YXR1cyAmIFhJM0NfSU5UUl9JQklfTUFTSykgewoKW1NldmVyaXR5
OiBNZWRpdW1dCkNhbiB0aGlzIElCSSBicmFuY2ggZHJhaW4gYW4gYWN0aXZlIHRyYW5zZmVyJ3Mg
cmVzcG9uc2UgYW5kIFJYIEZJRk8gb24gYQpIb3QtSm9pbi1vbmx5IGNvbnRyb2xsZXI/Cgp4aTNj
X21hc3Rlcl9wcm9iZSgpIG5vdyByZXF1ZXN0cyBhbmQgZW5hYmxlcyBtYXN0ZXItPmlycSB3aGVu
IG9ubHkKWEkzQ19DUl9ISl9NQVNLIGlzIHN1cHBvcnRlZCwgbGVhdmluZyBtYXN0ZXItPm9wcy5y
ZXF1ZXN0X2liaSBOVUxMLiAgQmVjYXVzZQp4aTNjX21hc3Rlcl9xdWllc2NlX2liaSgpIHJldHVy
bnMgZWFybHkgd2hlbiByZXF1ZXN0X2liaSBpcyBOVUxMLCB0cmFuc2ZlcnMKcnVuIHdpdGhvdXQg
ZGlzYWJsZV9pcnEobWFzdGVyLT5pcnEpIGFuZCByYWNlIHdpdGggeGkzY19tYXN0ZXJfaXJxX2hh
bmRsZXIoKS4KClhJM0NfSU5UUl9TVEFUVVNfT0ZGU0VUIGxhdGNoZXMgcmF3IHN0YXR1cyBiaXRz
IHJlZ2FyZGxlc3Mgb2YgZW5hYmxlIG1hc2tzLApzbyBhIGxhdGNoZWQgWEkzQ19JTlRSX0lCSV9N
QVNLIGJpdCBlbnRlcnMgeGkzY19tYXN0ZXJfaGFuZGxlX2liaSgpIGFuZApjb25zdW1lcyB0aGUg
aW4tZmxpZ2h0IHRyYW5zZmVyJ3MgcmVzcG9uc2UgYW5kIFJYIEZJRk8sIGNhdXNpbmcgZGF0YSBs
b3NzIG9yCmEgdGltZW91dC4KClNob3VsZCB0aGlzIGJyYW5jaCBhbHNvIGdhdGUgb24gbWFzdGVy
LT5vcHMucmVxdWVzdF9pYmkgb3IKWEkzQ19JTlRSX0ZFX09GRlNFVCAmIFhJM0NfSU5UUl9JQklf
TUFTSywgbWlycm9yaW5nIHRoZSBIb3QtSm9pbiBjaGVjayBhYm92ZT8KCi0tIApTYXNoaWtvIEFJ
IHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjgwNzEwNDMu
ODY0MzMxLTEtc2h1YmhhbXNhbmpheS5wYXRpbEBhbWQuY29tP3BhcnQ9MwoKLS0gCmxpbnV4LWkz
YyBtYWlsaW5nIGxpc3QKbGludXgtaTNjQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1pM2MK

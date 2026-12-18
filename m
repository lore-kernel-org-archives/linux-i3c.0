Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1696606A32D
	for <linux-i3c@archiver.kernel.org>; Fri, 18 Dec 2026 07:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GmeZdgpw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hb3jpFBw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fQB2fiVM7LMQtIY1vD4iygIJ67APljyUvngQR57s4+c=; b=GmeZdgpwB2p5XuRTRcVndE8hdL
	8wYVIanKc8dG2sxeXMVaKqWwge3Sui2FZQYS8/VKOl0dHwMDIEYKxzAiiE/Er8X8lFw4ygMHpXv0N
	m/Y8oXoljF0WfHKvGyR8u0pcyiZwSKMb9KgBhnXKrNsA9v/9z+sIFWhM1zfCvSBS4Wzfpz0rc9Uv6
	YFZ+GxEc2zTzIRWKXFzkPHzLzKbEsVJu/NzgdvpPA9DC5Uu7wXQlBZEnpEKg2b8Hros1iTPw6owF3
	ENijitIAw4R2qHenvE2V2yns7zYvbQT0zERrtrxtDrsJHazDUiwP4NOpfmyIDfMu53doKFjVuXa96
	B7qKeQeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeS6Y-00000001RI4-2Odm;
	Fri, 18 Dec 2026 07:10:14 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeS6U-00000001RHo-1hrn
	for linux-i3c@lists.infradead.org;
	Fri, 18 Dec 2026 07:10:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8FD5660CD9;
	Fri, 18 Dec 2026 07:10:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6CE1F000D9;
	Fri, 18 Dec 2026 07:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577809;
	bh=Te7stkarWl3SeAjQS54SoIK/UpmtwC4lpmkVN0orOVI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hb3jpFBw228gZe3NcbiyZs6qAkqrSH8Ecfm+wVstd0590s1UtfUS6zmwgM+Ngfzye
	 m+yEnYheDEAsoxbmh+vGJVF7qyg6Pno4bI33Nf8uCswONGrhDk3M14W9UY5w8YgdpC
	 vxIWSmorbj4hAoFDlL0W1CCmPDKHNnXb8BT6bzHAWw76SR6Sb4rT3o9WV3RcP1oVmK
	 a74T8FS4RG/hMyxn6IPwdHT27pyJ1qKUZtXU7riCRvk3sipVhbdiVTDtC+tdO+XjFE
	 0YuAdxHNyniBYTrqroxd6vPbBOLKJlwdlTqcuSqx1Y+4O47Z6FxQILbRRJ+sUvb4RJ
	 zrNygClfnUmeA==
Message-ID: <sashiko-outbox-276876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 03/11] i3c: master: Track device address slot
 ownership
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-i3c@lists.infradead.org, mfd@lists.linux.dev
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261218065004.3915317-4-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-4-lakshay.piplani@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 07:10:08 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gaTNjOiBtYXN0ZXI6IGRlYWQg
dGFrZW5fc3RhdGljX2FkZHIgY2hlY2sgaW4KICBpM2NfbWFzdGVyX2dldF9pM2NfYWRkcnMoKQot
LQoKY29tbWl0IDJmZjI1Y2RjYjk3ZTliNjI1NTU1N2U3M2UzZjFhNzBjNWI4YmUxOWIKQXV0aG9y
OiBMYWtzaGF5IFBpcGxhbmkgPGxha3NoYXkucGlwbGFuaUBueHAuY29tPgoKaTNjOiBtYXN0ZXI6
IFRyYWNrIGRldmljZSBhZGRyZXNzIHNsb3Qgb3duZXJzaGlwCgpUaGlzIGNvbW1pdCByZWNvcmRz
IHdoaWNoIHN0YXRpYyBhbmQgZHluYW1pYyBhZGRyZXNzIHNsb3RzIGFuIEkzQyBkZXZpY2UKYWN0
dWFsbHkgYWNxdWlyZXMgaW4gaTNjX21hc3Rlcl9nZXRfaTNjX2FkZHJzKCkgYW5kIHJlbGVhc2Vz
IG9ubHkgdGhvc2UKc2xvdHMgb24gZGV0YWNoIG9yIHJlYXR0YWNoLgoKPiBkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9pM2MvbWFzdGVyLmMgYi9kcml2ZXJzL2kzYy9tYXN0ZXIuYwo+IGluZGV4IDFiZTE5
NjY2MWI5MjcuLmVjMmZiOGMxOTI1ZTYgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9pM2MvbWFzdGVy
LmMKPiArKysgYi9kcml2ZXJzL2kzYy9tYXN0ZXIuYwoKWyAuLi4gXQoKPiBAQCAtMTkxOCwxMiAr
MTk0MiwxNyBAQCBzdGF0aWMgaW50IGkzY19tYXN0ZXJfZ2V0X2kzY19hZGRycyhzdHJ1Y3QgaTNj
X2Rldl9kZXNjICpkZXYpCj4gIAkJICogZXF1YWwsIGFsbG93IHRoaXMgY2FzZSB0byBwYXNzLgo+
ICAJCSAqLwo+ICAJCWlmIChzdGF0dXMgIT0gSTNDX0FERFJfU0xPVF9GUkVFICYmCj4gLQkJICAg
IGRldi0+aW5mby5zdGF0aWNfYWRkciAhPSBkZXYtPmJvYXJkaW5mby0+aW5pdF9keW5fYWRkcikK
PiArCQkgICAgKCFkZXYtPmJvYXJkaW5mbyB8fAo+ICsJCSAgICAgZGV2LT5pbmZvLnN0YXRpY19h
ZGRyICE9IGRldi0+Ym9hcmRpbmZvLT5pbml0X2R5bl9hZGRyKSkKPiAgCQkJcmV0dXJuIC1FQlVT
WTsKPiAgCj4gIAkJaTNjX2J1c19zZXRfYWRkcl9zbG90X3N0YXR1cygmbWFzdGVyLT5idXMsCj4g
IAkJCQkJICAgICBkZXYtPmluZm8uc3RhdGljX2FkZHIsCj4gIAkJCQkJICAgICBJM0NfQUREUl9T
TE9UX0kzQ19ERVYpOwo+ICsKPiArCQkvKiBPbmx5IGEgc2xvdCB0aGF0IHdhcyBmcmVlIGlzIHJl
Y29yZGVkIGFzIHRha2VuIGJ5IHRoaXMgZGV2aWNlLiAqLwo+ICsJCWlmIChzdGF0dXMgPT0gSTND
X0FERFJfU0xPVF9GUkVFKQo+ICsJCQlkZXYtPnRha2VuX3N0YXRpY19hZGRyID0gZGV2LT5pbmZv
LnN0YXRpY19hZGRyOwo+ICAJfQoKW1NldmVyaXR5OiBMb3ddCkNhbiBzdGF0dXMgZXZlciBiZSBh
bnl0aGluZyBvdGhlciB0aGFuIEkzQ19BRERSX1NMT1RfRlJFRSBoZXJlPwoKaTNjX21hc3Rlcl9i
dXNfaW5pdCgpIHByZS1yZXNlcnZlcyBpbml0X2R5bl9hZGRyIHdpdGgKSTNDX0FERFJfU0xPVF9F
WFRfREVTSVJFRCB3aGlsZSBsZWF2aW5nIHRoZSBiYXNlIEkzQ19BRERSX1NMT1RfU1RBVFVTX01B
U0sKYml0cyBzZXQgdG8gSTNDX0FERFJfU0xPVF9GUkVFLCBzbyBpM2NfYnVzX2dldF9hZGRyX3Ns
b3Rfc3RhdHVzKCkgcmV0dXJucwpJM0NfQUREUl9TTE9UX0ZSRUUgYW5kIGRldi0+dGFrZW5fc3Rh
dGljX2FkZHIgaXMgc3RpbGwgcmVjb3JkZWQuCgpUaGF0IGNvbnRyYWRpY3RzIHRoZSBjb21taXQg
bWVzc2FnZSdzIGNsYWltIHRoYXQgdGhlIHByZS1yZXNlcnZlZAppbml0X2R5bl9hZGRyIGNhc2Ug
YXR0YWNoZXMgd2l0aG91dCBjbGFpbWluZyBvd25lcnNoaXAsIGFuZCBtYWtlcyB0aGUKZmFsc2Ug
YnJhbmNoIG9mIHRoaXMgY2hlY2sgdW5yZWFjaGFibGUgYWNyb3NzIGFsbCBjYWxsZXJzLgoKSW4g
YWRkaXRpb24sIGkzY19idXNfc2V0X2FkZHJfc2xvdF9zdGF0dXMoKSBzaXRzIG91dHNpZGUgdGhl
IGNoZWNrLCBzbyBpZgphIG5vbi1mcmVlIHNsb3QgZXZlciBkaWQgcGFzcyB0aGUgcmV0dXJuIGFi
b3ZlLCBpdHMgc3RhdHVzIHdvdWxkIHN0aWxsIGJlCm92ZXJ3cml0dGVuIHRvIEkzQ19BRERSX1NM
T1RfSTNDX0RFViB3aXRob3V0IHJlY29yZGluZyB0YWtlbl9zdGF0aWNfYWRkci4KCkVpdGhlciBy
ZW1vdmluZyB0aGUgb2Jzb2xldGUgYnlwYXNzIGFuZCBndWFyZCwgb3IgbW92aW5nCmkzY19idXNf
c2V0X2FkZHJfc2xvdF9zdGF0dXMoKSBpbnNpZGUgdGhlIGNoZWNrLCBhbmQgdXBkYXRpbmcgdGhl
IGNvbW1pdAptZXNzYWdlIHdvdWxkIGtlZXAgdGhlIGNvZGUgYW5kIGRlc2NyaXB0aW9uIGNvbnNp
c3RlbnQuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3Bh
dGNoc2V0LzIwMjYxMjE4MDY1MDA0LjM5MTUzMTctMS1sYWtzaGF5LnBpcGxhbmlAbnhwLmNvbT9w
YXJ0PTMKCi0tIApsaW51eC1pM2MgbWFpbGluZyBsaXN0CmxpbnV4LWkzY0BsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgt
aTNjCg==

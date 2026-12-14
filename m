Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E0A606A31D
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 08:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W5AANbgT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBQx23ab
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H3g7grs0bYFt7N5r9S6wrIg4jwHwcqIofKnXVYWWHvc=; b=W5AANbgT2HpIgeuGFm2k+wxEcE
	Ar1x7ZUqcl0uK/zXE6hyUeyucYofNLrWUs8hfa8ScE9iL4nbkuOgdBpN4Vg8MxrrA18KeSnX4bT7Q
	oAKd4MTzKenf6SxK47SOaDaMvSti0ZhzGtv3v1VhPkPK8+ReC/XHirIQ/MTog9+wQWjPv91jjx7n8
	gj+j++tGtchitlzOjJTgEKSk2/nATMVK0YT6XqHaV1N0kzd4WVtHlipGHLJIi0CYm7yR7WKCeb5Xx
	us0KRvYRZtUdoflocomYxJkvxNnZvHh1YfZwQvR9DIPO24doj1mdXMGHD1XbohksGAv4S6oLLJEcl
	84j18C7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dx-00000006k0p-14r5;
	Mon, 14 Dec 2026 08:42:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dr-00000006joj-42Ty
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 08:42:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6E1AE41E97;
	Mon, 14 Dec 2026 08:42:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216C31F0157D;
	Mon, 14 Dec 2026 08:42:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237763;
	bh=u+eISYQ7oFfYf7EqTIAH8UwLE/ok0j5LU4vAhwvZMWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HBQx23ab2vjZmAVGSKFYjS/mwra93ygE4ystIJfIYYfcb/zX9ghw6MK612iy7Q9I9
	 uDk/LPU+KwxTzcoS/KPNLySF7EW/JwRNWgT/3QmeczFhtIjL/wXJMuAGllBZbYcg6g
	 XzPvaId5rqNFKB9gXyI0x+k9ihOC+ghWZEsYZjhO2DEqH45NLTRvMjYxxgjsOMci/M
	 4Wp09C7UtsfkHCzqOTZvuWDyaNCSdX3diemJF1Y8+W8SLrzi/AsQOKAUP4NOpMIEUm
	 D061+Vyv4M4NIDwq4SRkgYr/grl+hUJ56SEuCgvMOWy3rh2xfUoHuLH4h5dRkO45ST
	 SbuBZC/10ydKA==
Message-ID: <sashiko-outbox-268139@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] i3c: master: svc: initialize locks before requesting
 the IRQ
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-i3c@lists.infradead.org
Cc: imx@lists.linux.dev, Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261214082936.2497467-1-yuanfuxie@stu.pku.edu.cn>
References: <20261214082936.2497467-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:42:42 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gaTNjOiBzdmM6IGRldm1f
cmVxdWVzdF9pcnEoKSBwcmVjZWRlcyBzdmNfaTNjX21hc3Rlcl9yZXNldCgpCiAgaW4gcHJvYmUK
LS0KCmNvbW1pdCA4NTYzY2U5YzY0YWJkNjJmNWVkM2YzZTMzN2MyNmMxZWM3ZTgzYmIwCkF1dGhv
cjogWXVhbmZ1IFhpZSA8eXVhbmZ1eGllQHN0dS5wa3UuZWR1LmNuPgoKaTNjOiBtYXN0ZXI6IHN2
YzogaW5pdGlhbGl6ZSBsb2NrcyBiZWZvcmUgcmVxdWVzdGluZyB0aGUgSVJRCgpUaGlzIGNvbW1p
dCBtb3ZlcyBkZXZtX3JlcXVlc3RfaXJxKCkgaW4gc3ZjX2kzY19tYXN0ZXJfcHJvYmUoKSBhZnRl
cgppbml0aWFsaXppbmcgbWFzdGVyLT54ZmVycXVldWUubG9jaywgbWFzdGVyLT5pYmkubG9jaywg
YW5kIHRoZSBJQkkgc2xvdAp0YWJsZS4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvaTNjL21hc3Rl
ci9zdmMtaTNjLW1hc3Rlci5jIGIvZHJpdmVycy9pM2MvbWFzdGVyL3N2Yy1pM2MtbWFzdGVyLmMK
PiBpbmRleCAzNjU5NjlmYmJkOTI2Li45OTQ0MDc4MWU1MjQzIDEwMDY0NAo+IC0tLSBhL2RyaXZl
cnMvaTNjL21hc3Rlci9zdmMtaTNjLW1hc3Rlci5jCj4gKysrIGIvZHJpdmVycy9pM2MvbWFzdGVy
L3N2Yy1pM2MtbWFzdGVyLmMKClsgLi4uIF0KCj4gQEAgLTIxMjksNiArMjEyNCwxMSBAQCBzdGF0
aWMgaW50IHN2Y19pM2NfbWFzdGVyX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYp
Cj4gIAkJZ290byBlcnJfZGlzYWJsZV9jbGtzOwo+ICAJfQo+ICAKPiArCXJldCA9IGRldm1fcmVx
dWVzdF9pcnEoZGV2LCBtYXN0ZXItPmlycSwgc3ZjX2kzY19tYXN0ZXJfaXJxX2hhbmRsZXIsCj4g
KwkJCSAgICAgICBJUlFGX05PX1NVU1BFTkQsICJzdmMtaTNjLWlycSIsIG1hc3Rlcik7Cj4gKwlp
ZiAocmV0KQo+ICsJCWdvdG8gZXJyX2Rpc2FibGVfY2xrczsKCltTZXZlcml0eTogTWVkaXVtXQpT
aG91bGQgc3ZjX2kzY19tYXN0ZXJfcmVzZXQoKSBydW4gYmVmb3JlIGRldm1fcmVxdWVzdF9pcnEo
KT8KCnN2Y19pM2NfbWFzdGVyX3Byb2JlKCkgc3RpbGwgY2FsbHMgc3ZjX2kzY19tYXN0ZXJfcmVz
ZXQoKSBsYXRlciwgc28KY29udHJvbGxlciBpbnRlcnJ1cHRzIHJlbWFpbiB1bm1hc2tlZCB3aGVu
IHRoZSBJUlEgaXMgcmVxdWVzdGVkLiAgQQpsZWZ0b3ZlciBTTFZTVEFSVCBpbnRlcnJ1cHQgZnJv
bSB0aGUgYm9vdGxvYWRlciBjYW4gZmlyZSBpbiB0aGF0IHdpbmRvdwphbmQgZW50ZXIgc3ZjX2kz
Y19tYXN0ZXJfaWJpX2lzcigpIG9uIGFuIHVucmVzZXQgY29udHJvbGxlci4KCnN2Y19pM2NfbWFz
dGVyX2liaV9pc3IoKSB0aGVuIHdyaXRlcyBTVkNfSTNDX01DVFJMIHdoaWxlIHByb2JlIGNvbnRp
bnVlcwp0aHJvdWdoIHN2Y19pM2NfbWFzdGVyX3Jlc2V0KCkgYW5kIHN2Y19pM2NfbWFzdGVyX2J1
c19pbml0KCkgd2l0aG91dApob2xkaW5nIG1hc3Rlci0+eGZlcnF1ZXVlLmxvY2sgb3IgY2FsbGlu
ZyBzeW5jaHJvbml6ZV9pcnEoKS4KCklmIHRoZSBib290bG9hZGVyIGluc3RlYWQgbGVmdCBhIG5v
bi1TTFZTVEFSVCBpbnRlcnJ1cHQgZW5hYmxlZCBhbmQKcGVuZGluZywgc3ZjX2kzY19tYXN0ZXJf
aXJxX2hhbmRsZXIoKSByZXR1cm5zIElSUV9OT05FIHdpdGhvdXQgbWFza2luZwppdCwgcmlza2lu
ZyBhbiBpbnRlcnJ1cHQgc3Rvcm0gYmVmb3JlIHN2Y19pM2NfbWFzdGVyX3Jlc2V0KCkgcnVucy4K
ClNpbmNlIGNsb2NrcyBhcmUgYWxyZWFkeSBlbmFibGVkIGFuZCBzdmNfaTNjX21hc3Rlcl9yZXNl
dCgpIG9ubHkgdG91Y2hlcwptYXN0ZXItPnJlZ3MsIGNhbGxpbmcgaXQgYmVmb3JlIGRldm1fcmVx
dWVzdF9pcnEoKSB3b3VsZCBxdWllc2NlCmhhcmR3YXJlIGludGVycnVwdHMgYmVmb3JlIGFybWlu
ZyB0aGUgaGFuZGxlci4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28u
ZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTQwODI5MzYuMjQ5NzQ2Ny0xLXl1YW5mdXhpZUBzdHUucGt1
LmVkdS5jbj9wYXJ0PTEKCi0tIApsaW51eC1pM2MgbWFpbGluZyBsaXN0CmxpbnV4LWkzY0BsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtaTNjCg==

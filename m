Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9B8606A322
	for <linux-i3c@archiver.kernel.org>; Sat,  5 Dec 2026 07:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nRTOFsmg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bRMAl+RL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5NBB7OQd2Q7OTSpLlUaDHTilYQ/q8VL8faNA9Qtcp0w=; b=nRTOFsmgIw8ojB9Tx/exdPsiaL
	OgEpMA8arlAcw7ZstzqW7ulYowl/kKPqEXicyY4K9sjIwAzUd2uWD9t7a296GkzkNCkUhP47ebJzr
	LEnQ45xejfOu2hQgtoXa13VCxGP8kYV+XdiTLTuD/wo7fdLf5IwI7ZpiBlMAar5MCk3VaA1GFJJLT
	iU6G0kEnOB36i4Hqt+Olt20JftzxQfRuImUqM8B75yGHgknNfWbXV9LtLsnwdxSZ/mo4UbcF1rnjk
	en16LDUzes5QkdVH4R7wpKWAE2E9EyaidMcXEKc8TmIHSsCglioW4QXItbvMzqN7XXV1R96oxAzU5
	Ztq1ld0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjqt-000000026V6-3Jwk;
	Sat, 05 Dec 2026 07:06:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjqs-000000026V0-1TZ6
	for linux-i3c@lists.infradead.org;
	Sat, 05 Dec 2026 07:06:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4CFFE601E3;
	Sat,  5 Dec 2026 07:06:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D44BC1F0092B;
	Sat,  5 Dec 2026 07:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796454393;
	bh=lVZANDN5Fa1dL0t09zYUt/rnJaM50Zn6AfiPIDy+yOs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bRMAl+RLk3wxH4pyw5boLcU0SWw6ZQj392ZIwkgtTVefK2zU+SQN64DDWq36HpSlh
	 42aMM/4JZuwkTHioaVU5ihcPbTOXRMFBkz7vXbto5cVkWXT65kmqg+0d/QoHqU/19l
	 eDRPaeG5rb6GUlOi4y3xHMp8wucvAkIbk8D6l2IhYYB9PfqxnPgOQqCbjtrGQ7ivw6
	 w76BZsluK2nzYHqi2x3JZRxn6re+L8tfesQ2iqU19aes40QeaHK2kkAa3AjD8kaLd7
	 8yqriAVwUtvUcGbX5vQ1+kutQZqFEyXi70onGdtt+DA5Seb9vGc2jLQBh23NTC7/Xz
	 UMUTexmOiEZmg==
Message-ID: <sashiko-outbox-251186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] i3c: dw: Fix IBI slot leak on oversized payload
To: "Sam Agazaryan" <samagazaryan@google.com>, linux-i3c@lists.infradead.org
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261205065552.2594113-2-samagazaryan@google.com>
References: <20261205065552.2594113-1-samagazaryan@google.com>
 <20261205065552.2594113-2-samagazaryan@google.com>
Date: Sat, 05 Dec 2026 07:06:32 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gaTNjOiBkdzogY2hlY2sgcGF5
bG9hZCBsZW5ndGggYmVmb3JlIHRha2luZyBJQkkgc2xvdAotLQoKY29tbWl0IDI5NjY5MzRmN2Y1
YTI0OGIzNzAwYThjNDQwMGUyYTYwMzM4MDAxOTMKQXV0aG9yOiBTYW0gQWdhemFyeWFuIDxzYW1h
Z2F6YXJ5YW5AZ29vZ2xlLmNvbT4KCmkzYzogZHc6IEZpeCBJQkkgc2xvdCBsZWFrIG9uIG92ZXJz
aXplZCBwYXlsb2FkCgpUaGlzIGNvbW1pdCByZWN5Y2xlcyB0aGUgYWxsb2NhdGVkIElCSSBzbG90
IGluCmR3X2kzY19tYXN0ZXJfaGFuZGxlX2liaV9zaXIoKSBiZWZvcmUgZHJhaW5pbmcgdGhlIHF1
ZXVlIHdoZW4gdGhlIHBheWxvYWQKbGVuZ3RoIGV4Y2VlZHMgZGV2LT5pYmktPm1heF9wYXlsb2Fk
X2xlbi4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvaTNjL21hc3Rlci9kdy1pM2MtbWFzdGVyLmMg
Yi9kcml2ZXJzL2kzYy9tYXN0ZXIvZHctaTNjLW1hc3Rlci5jCj4gaW5kZXggNzY4NzUzMDFiNWNl
Mi4uOTQzNGQxMzgzMDMzNCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2kzYy9tYXN0ZXIvZHctaTNj
LW1hc3Rlci5jCj4gKysrIGIvZHJpdmVycy9pM2MvbWFzdGVyL2R3LWkzYy1tYXN0ZXIuYwo+IEBA
IC0xNDg2LDYgKzE0ODYsNyBAQCBzdGF0aWMgdm9pZCBkd19pM2NfbWFzdGVyX2hhbmRsZV9pYmlf
c2lyKHN0cnVjdCBkd19pM2NfbWFzdGVyICptYXN0ZXIsCj4gIAkJZGV2X2RiZ19yYXRlbGltaXRl
ZCgmbWFzdGVyLT5iYXNlLmRldiwKPiAgCQkJCSAgICAiSUJJIHBheWxvYWQgbGVuICVkIGdyZWF0
ZXIgdGhhbiBtYXggJWRcbiIsCj4gIAkJCQkgICAgbGVuLCBkZXYtPmliaS0+bWF4X3BheWxvYWRf
bGVuKTsKPiArCQlpM2NfZ2VuZXJpY19pYmlfcmVjeWNsZV9zbG90KGRhdGEtPmliaV9wb29sLCBz
bG90KTsKPiAgCQlnb3RvIGVycl9kcmFpbjsKPiAgCX0KCltTZXZlcml0eTogTG93XQpXb3VsZCBp
dCBiZSBzaW1wbGVyIHRvIGNoZWNrIGRldi0+aWJpLT5tYXhfcGF5bG9hZF9sZW4gPCBsZW4gYmVm
b3JlIGNhbGxpbmcKaTNjX2dlbmVyaWNfaWJpX2dldF9mcmVlX3Nsb3QoKT8KCk5laXRoZXIgbGVu
IG5vciBkZXYtPmliaS0+bWF4X3BheWxvYWRfbGVuIGRlcGVuZHMgb24gdGhlIHNsb3QuICBDaGVj
a2luZyBpdApmaXJzdCBhdm9pZHMgdGFraW5nIGFuZCBpbW1lZGlhdGVseSByZWN5Y2xpbmcgYSBz
bG90IHVuZGVyIHBvb2wtPmxvY2sgaW4gSVJRCmNvbnRleHQsIGFuZCBsb2dzIHRoZSBsZW5ndGgg
ZXJyb3IgcmF0aGVyIHRoYW4gIk5vIElCSSBzbG90cyBhdmFpbGFibGUiIHdoZW4KdGhlIHBvb2wg
aXMgZW1wdHkgKGFzIGhjaV9kbWFfcHJvY2Vzc19pYmkoKSBkb2VzKS4KCi0tIApTYXNoaWtvIEFJ
IHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDUwNjU1NTIu
MjU5NDExMy0xLXNhbWFnYXphcnlhbkBnb29nbGUuY29tP3BhcnQ9MQoKLS0gCmxpbnV4LWkzYyBt
YWlsaW5nIGxpc3QKbGludXgtaTNjQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1pM2MK

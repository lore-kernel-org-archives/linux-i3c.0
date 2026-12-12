Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37102606A31A
	for <linux-i3c@archiver.kernel.org>; Sat, 12 Dec 2026 10:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jesPwaBO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIK8a84p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yOBsaXgbkUK/4HsDNUdqyOQT9WLP5XnrC0Vfxzkfg/8=; b=jesPwaBOTGgxUdizpwDGmkAeP4
	8Mv/ksbVS5pqWiyiauDkTG87uTQ5IlrNwlm64tQU+lQ7VO1dU2iFYl+4Rplkw8Pa0/jDXdvfYCzLP
	YGVN3R3uw4UusgNlrr6ZFxxHVcKLv45PdvHPUfk47JDXA77bUNDu1MiuS00PFfSU4OpOqu9BOObdb
	K4dJtim/xexf+wKtfNNhFwPtTQnolH7jvU/cc4/Rz1L3tijEr+QTYnG8BatFq8NgkOiLvdY1jSUGZ
	ccoX3bbmlsQNrUbaTiEJsw7jDATQ+c701LMVdgTOrOfvA3kqwbX33j6cmxeBXxSeA9loUOzIdzzm8
	B2r8VZAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKa7-00000002tJu-3wRU;
	Sat, 12 Dec 2026 10:43:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKa6-00000002tJh-2qVT
	for linux-i3c@lists.infradead.org;
	Sat, 12 Dec 2026 10:43:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 205A8414B6;
	Sat, 12 Dec 2026 10:43:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF22C1F00936;
	Sat, 12 Dec 2026 10:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072238;
	bh=32SENIl+URMMeuKSy78eMOJa79oP4GUYONZwwBcMrJE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QIK8a84plLDGAVVe55LfqbXAJHh6ijuhYK2kyqpiGBgNvAA0uSIK5NWnsi3rSdpB+
	 GfsVgbJi6ItaXkmzNST8sphyuxpnl/UaGF2W3eRfG1yTFZ/ij/zwW9F1VawF2BCqYH
	 RsG+9KH8QMeJNJ9CeSvoJKFcZ8RwvFDZk0Z3c2j+cBMziQzobL5ifMXqQh0FObIhlD
	 NOj3arnKCOIbMdw4/C4VO0JaPMyi1/ujOdLqtrSdVQ+gqU2DbeNPjBCaFD0wUcr3u1
	 Wi8UCjrdhR/B9155/AARlH4i6n0p9M0GIsM9VGQ4PpLDDvoJ2WhTqedzVth4DcpDhj
	 ER3I3r1+4IPOg==
Message-ID: <sashiko-outbox-265426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] i3c: drain IBI workqueues outside bus.lock and
 ibi_lock
To: "Felix Marti" <felixmarti@microsoft.com>
Cc: linux-i3c@lists.infradead.org, Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261212-i3c-core-v1-3-3a2b9a91ae74@microsoft.com>
References: <20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com>
 <20261212-i3c-core-v1-3-3a2b9a91ae74@microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 10:43:57 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gaTNjOiB1bm1hcmtlZCB3cml0
ZSB0byBpM2NfZGV2aWNlLmRlc2MgcmFjZXMgd2l0aAogIGkzY19tYXN0ZXJfaGFuZGxlX2liaSgp
Ci0tCgpjb21taXQgNTlhNjUxYTE0MzE1OTViMjZhNzQ0ZWRlOGM3MTNlNDM5ZDE0ZThjYQpBdXRo
b3I6IEZlbGl4IE1hcnRpIDxmZWxpeG1hcnRpQG1pY3Jvc29mdC5jb20+CgppM2M6IGRyYWluIElC
SSB3b3JrcXVldWVzIG91dHNpZGUgYnVzLmxvY2sgYW5kIGliaV9sb2NrCgpUaGlzIGNvbW1pdCBz
ZXJpYWxpemVzIGRldmljZS1sZXZlbCBJQkkgbGlmZWN5Y2xlIGNhbGxzIHdpdGggYSBwZXItZGV2
aWNlCmliaV9tdXRleCwgZmx1c2hlcyBvciBkZXN0cm95cyBpYmktPndxIG9ubHkgYWZ0ZXIgcmVs
ZWFzaW5nIGRlc2MtPmliaV9sb2NrCmFuZCBidXMubG9jaywgYW5kIHRyYW5zZmVycyBvbGRkZXYt
PmliaSB0byBuZXdkZXYgYWNyb3NzIGR1cGxpY2F0ZS1QSUQgREFBCndpdGhvdXQgZmx1c2hpbmcg
dW5kZXIgYnVzLmxvY2suCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2kzYy9tYXN0ZXIuYyBiL2Ry
aXZlcnMvaTNjL21hc3Rlci5jCj4gaW5kZXggNWQzYmNjMzZjY2Q5Ni4uMjFlYTk3ZjFiZjRkZiAx
MDA2NDQKPiAtLS0gYS9kcml2ZXJzL2kzYy9tYXN0ZXIuYwo+ICsrKyBiL2RyaXZlcnMvaTNjL21h
c3Rlci5jCgpbIC4uLiBdCgo+IEBAIC0yODEwLDE0ICsyODQ4LDkgQEAgc3RhdGljIHZvaWQgX19p
M2NfbWFzdGVyX2FkZF9pM2NfZGV2X2xvY2tlZChzdHJ1Y3QgaTNjX21hc3Rlcl9jb250cm9sbGVy
ICptYXN0ZXIKPiAgCQlpZiAobmV3ZGV2LT5kZXYpCj4gIAkJCW5ld2Rldi0+ZGV2LT5kZXNjID0g
bmV3ZGV2OwoKW1NldmVyaXR5OiBMb3ddClNob3VsZCB0aGlzIGFzc2lnbm1lbnQgdG8gbmV3ZGV2
LT5kZXYtPmRlc2MgdXNlIFdSSVRFX09OQ0UoKT8KCkJlY2F1c2UgZHVwbGljYXRlLVBJRCBEQUEg
KGZvciBleGFtcGxlIGR1cmluZyBhIEhvdC1Kb2luIHdpdGggSUJJcyBpbiBmbGlnaHQpCm5vIGxv
bmdlciBmbHVzaGVzIG9sZGRldi0+aWJpLT53cSB1bmRlciBidXMubG9jaywgaTNjX21hc3Rlcl9o
YW5kbGVfaWJpKCkgY2FuCnJ1biBjb25jdXJyZW50bHkgd2l0aG91dCBidXMubG9jayB3aGlsZSBf
X2kzY19tYXN0ZXJfYWRkX2kzY19kZXZfbG9ja2VkKCkKdXBkYXRlcyBuZXdkZXYtPmRldi0+ZGVz
YzoKCmRyaXZlcnMvaTNjL21hc3Rlci5jOmkzY19tYXN0ZXJfaGFuZGxlX2liaSgpIHsKCS4uLgoJ
aWYgKGkzY2RldiAmJiBSRUFEX09OQ0UoaTNjZGV2LT5kZXNjKSkKCQlpYmktPmhhbmRsZXIoaTNj
ZGV2LCAmcGF5bG9hZCk7CgkuLi4KfQoKVGhlIHVubWFya2VkIHBvaW50ZXIgc3RvcmUgcmFjZXMg
d2l0aCBSRUFEX09OQ0UoaTNjZGV2LT5kZXNjKSwgd2hpY2ggdHJpZ2dlcnMKS0NTQU4gZGF0YS1y
YWNlIHdhcm5pbmdzIGFuZCByaXNrcyBjb21waWxlciBzdG9yZSB0ZWFyaW5nLgoKVGhlIHVubWFy
a2VkIGkzY2Rldi0+ZGV2LT5kZXNjID0gTlVMTCB3cml0ZSBpbgppM2NfbWFzdGVyX3VucmVnaXN0
ZXJfaTNjX2RldnMoKSBoYXMgdGhlIHNhbWUgcmFjZSBpbiB0aGlzIGNvbW1pdCwgdGhvdWdoIHRo
ZQpsYXRlciBjb21taXQgImkzYzogc2VyaWFsaXplIGRldi0+ZGVzYyBjbGVhciBhbmQgZnJlZSBs
ZWFrZWQgSUJJcyBvbgp1bnJlZ2lzdGVyIiBkcmFpbnMgaWJpLT53cSBiZWZvcmUgY2xlYXJpbmcg
aXQuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNo
c2V0LzIwMjYxMjEyLWkzYy1jb3JlLXYxLTAtM2EyYjlhOTFhZTc0QG1pY3Jvc29mdC5jb20/cGFy
dD0zCgotLSAKbGludXgtaTNjIG1haWxpbmcgbGlzdApsaW51eC1pM2NAbGlzdHMuaW5mcmFkZWFk
Lm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWkz
Ywo=

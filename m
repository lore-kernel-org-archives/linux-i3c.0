Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F839606A323
	for <linux-i3c@archiver.kernel.org>; Sun, 29 Nov 2026 09:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nl4HvCyR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikv/hzus
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YtdDmvtCXihpsPtuoJKi+HOcfBjexpVWprDAiae+LUM=; b=Nl4HvCyRNPuYxBSqe6EjWv6fRG
	l5Q03eYSRIpdB2IgkumO0MAwJgX8SGs2QTzFsesTaJC3S1peBeAExrwzub3w6Rsv5K7+lrUtouFEO
	BPkZOuNejlomGaEdivZbzJlC8zTLntk3MI3KhQFtaIBa2jwC5nbIfqMJlirhOlj6C/swXWbXCzlwQ
	vklbtu0UeHt0zyxiToOAMMAmNQ/0r5MJAh5qk6S4Di5Z73Mnr+0kMaPYKT5ezHSY3OqvPhZ1ibRdJ
	zTb2ZmF4N+qStguhGC7fRreWNVF83rlY2pvstUe1S/c8C57uGEbsONBzGjKS9mLi/KQ/GUA7Nml3V
	sK/b+beQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXb0S-00000001jDW-1VfS;
	Sun, 29 Nov 2026 09:15:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXb0Q-00000001jDN-3F7k
	for linux-i3c@lists.infradead.org;
	Sun, 29 Nov 2026 09:15:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F064660D48;
	Sun, 29 Nov 2026 09:15:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A5CF1F00896;
	Sun, 29 Nov 2026 09:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795943733;
	bh=fvT86wZPfiTTGnWSlWea7aV6b09crISNzu8mFZH91xc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ikv/hzushxY5y18LPnQUh/IOe00Nloh47M197tcMpP4nkXxjrafyscEz58/i06faP
	 QHwLJ5UHA3sKLD4a7IOCjt+IANOCI3mapIBy1l943qJbm61iCWacT2iF0/n4R/H8Oc
	 dEAkIVy3NwLhS3zEJ42PsEwdaPcU1nfmJg4v6pvhocZeH6UHy34e0Xi4NbS7AH8qGu
	 ejNDwSx3oyLv6AgYJKmwdObPPkf5sS66X4/3FoUYIN8SpSWV9h0dYKgUNk2+Fo6NoS
	 4vLKucmtXx3l/VvY94G3+X3yW9+JdD5mLfeYBtX0DG2+6q7jRFaDJXdaDbeMBvhFJt
	 4bLZzULLZ0XMQ==
Message-ID: <sashiko-outbox-239440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 4/5] i3c: hub: p3h2x4x: Add support for NXP P3H2x4x
 I3C hub functionality
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-i3c@lists.infradead.org, mfd@lists.linux.dev
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261129090506.101213-5-lakshay.piplani@nxp.com>
References: <20261129090506.101213-1-lakshay.piplani@nxp.com>
 <20261129090506.101213-5-lakshay.piplani@nxp.com>
Date: Sun, 29 Nov 2026 09:15:33 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIGkzYzogaHViOiBOVUxMIGN1
cl9tYXN0ZXIgZGVyZWZlcmVuY2UgdmlhIHN5c2ZzIGFmdGVyCiAgcDNoMng0eF90cF9pM2NfYWxn
bygpCi0tCgpjb21taXQgOTgyMTIyMmU0OGFmZDZiYjhkYzhmYjA4NTg2YmNkYjExYjVjYmU2MwpB
dXRob3I6IEFtYW4gS3VtYXIgUGFuZGV5IDxhbWFuLmt1bWFycGFuZGV5QG54cC5jb20+CgppM2M6
IGh1YjogcDNoMng0eDogQWRkIHN1cHBvcnQgZm9yIE5YUCBQM0gyeDR4IEkzQyBodWIgZnVuY3Rp
b25hbGl0eQoKVGhpcyBjb21taXQgYWRkcyB0aGUgSTNDIGh1YiBkcml2ZXIgZm9yIHRoZSBOWFAg
UDNIMng0eCBtdWx0aXBvcnQgaHViCmZhbWlseSwgcmVnaXN0ZXJpbmcgdmlydHVhbCBJM0MgY29u
dHJvbGxlcnMgYW5kIEkyQy9TTUJ1cyBhZGFwdGVycyBmb3IKZG93bnN0cmVhbSB0YXJnZXQgcG9y
dHMuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2kzYy9odWIvcDNoMjg0MF9pM2NfaHViX2kzYy5j
IGIvZHJpdmVycy9pM2MvaHViL3AzaDI4NDBfaTNjX2h1Yl9pM2MuYwo+IG5ldyBmaWxlIG1vZGUg
MTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uZWY5M2M1NzdhNjhjYQo+IC0tLSAvZGV2L251
bGwKPiArKysgYi9kcml2ZXJzL2kzYy9odWIvcDNoMjg0MF9pM2NfaHViX2kzYy5jClsgLi4uIF0K
PiAraW50IHAzaDJ4NHhfdHBfaTNjX2FsZ28oc3RydWN0IHAzaDJ4NHhfaTNjX2h1Yl9kZXYgKnAz
aDJ4NHhfaHViKQo+ICt7ClsgLi4uIF0KPiArCQkvKgo+ICsJCSAqIFRoZSByb3V0aW5nIGxvY2sg
bXVzdCBiZSByZWxlYXNlZCBoZXJlOiByZWdpc3RyYXRpb24gcnVucwo+ICsJCSAqIENDQ3MgYW5k
IERBQSB0aHJvdWdoIHRoZSBodWIgY2FsbGJhY2tzLCB3aGljaCB0YWtlIGl0IGFnYWluLgo+ICsJ
CSAqLwo+ICsJCXJldCA9IGkzY19tYXN0ZXJfcmVnaXN0ZXJfZndub2RlKGNvbnRyb2xsZXIsCj4g
KwkJCQkJCSBwM2gyeDR4X2h1Yi0+ZGV2LAo+ICsJCQkJCQkgb2ZfZndub2RlX2hhbmRsZShwM2gy
eDR4X2h1Yi0+dHBfYnVzW3RwXS5vZl9ub2RlKSwKPiArCQkJCQkJICZpM2NfaHViX21hc3Rlcl9v
cHMsCj4gKwkJCQkJCSBmYWxzZSk7CgpbU2V2ZXJpdHk6IEhpZ2hdCkRvZXMgcmVnaXN0ZXJpbmcg
dGhlIHZpcnR1YWwgY29udHJvbGxlciB3aXRoIGkzY19odWJfbWFzdGVyX29wcyBsZWF2ZQpjb250
cm9sbGVyLT5idXMuY3VyX21hc3RlciBOVUxMIGFuZCBhbGxvdyBhIE5VTEwgcG9pbnRlciBkZXJl
ZmVyZW5jZSB2aWEKc3lzZnM/CgpQaHlzaWNhbCBJM0MgY29udHJvbGxlciBkcml2ZXJzIGNhbGwg
aTNjX21hc3Rlcl9zZXRfaW5mbygpLCB3aGljaCBzZXRzCmJvdGggbWFzdGVyLT50aGlzIGFuZCBt
YXN0ZXItPmJ1cy5jdXJfbWFzdGVyLCB3aGVyZWFzCmkzY19odWJfbWFzdGVyX2J1c19pbml0KCkg
b25seSBhc3NpZ25zIGNvbnRyb2xsZXItPnRoaXM6Cgpkcml2ZXJzL2kzYy9odWIuYzppM2NfaHVi
X21hc3Rlcl9idXNfaW5pdCgpIHsKCS4uLgoJY29udHJvbGxlci0+dGhpcyA9IGh1Yi0+aHViX2Rl
di0+ZGVzYzsKCXJldHVybiAwOwp9CgpXaGVuIHVzZXJzcGFjZSByZWFkcyB0aGUgY3VycmVudF9t
YXN0ZXIgb3IgaG90am9pbiBzeXNmcyBhdHRyaWJ1dGUgb24gdGhlCnJlZ2lzdGVyZWQgdmlydHVh
bCBidXMsIGN1cnJlbnRfbWFzdGVyX3Nob3coKSBhbmQgaG90am9pbl9zaG93KCkKZGVyZWZlcmVu
Y2UgaTNjYnVzLT5jdXJfbWFzdGVyIHdpdGhvdXQgY2hlY2tpbmcgZm9yIE5VTEwuCgotLSAKU2Fz
aGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMTI5
MDkwNTA2LjEwMTIxMy0xLWxha3NoYXkucGlwbGFuaUBueHAuY29tP3BhcnQ9NAoKLS0gCmxpbnV4
LWkzYyBtYWlsaW5nIGxpc3QKbGludXgtaTNjQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1pM2MK

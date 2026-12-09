Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68AB606A330
	for <linux-i3c@archiver.kernel.org>; Wed,  9 Dec 2026 00:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M3u1stst;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3FBIMVQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T+JPtL3FlmreJ44+ya3F5Gmv4BwLrFVMJ/xdaW38hqg=; b=M3u1ststhx/7sN4hJXAuW7urQj
	vFfeED/sHKCOJ4B1mHCiPG91m3i1wk/bGXP3xvrbIzxdPhkTGEHLycypCe+b2qc8mxfOrrI+lPka4
	/NIeE2t6BqMD8gjBQvVZO/+s/TB+bywbiLWmpFkRjChNgQGmU4lUrMKNQxu0C6546piwOolcbSn5o
	r6qqdkeF4i8tBzZbhgyxAHJbmIs+my7QkL8jiwRc5BhYOVtDhB0brt7VcWm/vjWuMruKYVqZE3ym2
	TWOX7Vodpdl6IjgZlFMaUOIWNmebf9VwptUrmyZ5MubMQEsmmbVapx6EJCt2YeMXYVzYulNyCXyQc
	UIHoCLyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb5XP-0000000Ackg-2UG3;
	Wed, 09 Dec 2026 00:28:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb5XN-0000000AckI-1Z8B
	for linux-i3c@lists.infradead.org;
	Wed, 09 Dec 2026 00:28:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 262024426E;
	Wed,  9 Dec 2026 00:28:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC6511F0092B;
	Wed,  9 Dec 2026 00:28:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796776081;
	bh=i1kOgXDov/TxenVOkmhO0r8t05RxQyeLA7MgKhupQjc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R3FBIMVQzRIPuUTZt4YEHj0e2BRaQDxIuoIzDIHyB5KhCzKPd9gOVy8GXwIBi8JGA
	 uOgNwLw4C7u8q6xdrb5FsUUhQ72o3SxC2qVeGF9wDV3i2IEAhE1YHABHrpJ9suwHAt
	 /JmDcBDVw8B40zMhYTNtPFgSbr3XrQkd+uDQKympIeHhMcmxfMd14KIboDDJZ+swnq
	 e38VImNmWLlkVNPulLiaQE/ryfP455yhXZ5zJYYe9mktWE/TerJV8h2lVvw60tGe7v
	 ImGnq1DlQo8FoY6cRvFxGq7j+t8BFk6ZfUuvtFXFYPqsiVpO3msChv/G+P1hhZ10X7
	 C9bxE2IgHADWg==
Message-ID: <sashiko-outbox-257715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/4] tools: i3c: add i3ctransfer utility
To: "Sam Agazaryan" <samagazaryan@google.com>, linux-i3c@lists.infradead.org
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, wsa+renesas@sang-engineering.com
In-Reply-To: <20261208002704.2542659-5-samagazaryan@google.com>
References: <20261208002704.2542659-1-samagazaryan@google.com>
 <20261208002704.2542659-5-samagazaryan@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 00:28:00 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIHRvb2xzL2kzYzogbWFpbigp
IHJlc2V0cyBtb2RlIGJlZm9yZSBzZWNvbmQgcGFzcywgaWdub3JpbmcgbGF0ZQogIC1tIGFuZCBT
RFIgLWMKLSBbTG93XSB0b29scy9pM2M6IG1haW4oKSBzaWxlbnRseSBpZ25vcmVzIGV4dHJhIHBv
c2l0aW9uYWwgYXJndW1lbnRzCiAgYWZ0ZXIgZ2V0b3B0X2xvbmcoKQotLQoKY29tbWl0IDFlZTNj
ODFiMTY2NTJhNjllNzQ4ODljNzM4Y2VjMGY5NjFkN2RkZDEKQXV0aG9yOiBTYW0gQWdhemFyeWFu
IDxzYW1hZ2F6YXJ5YW5AZ29vZ2xlLmNvbT4KCnRvb2xzOiBpM2M6IGFkZCBpM2N0cmFuc2ZlciB1
dGlsaXR5CgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBpM2N0cmFuc2ZlciB1c2Vyc3BhY2UgdXRpbGl0
eSB1bmRlciB0b29scy9pM2MvIHRvCnBlcmZvcm0gU0RSIGFuZCBIRFIgdHJhbnNmZXJzIGFuZCBx
dWVyeSBkZXZpY2UgY2FwYWJpbGl0aWVzIHZpYQovZGV2L2J1cy9pM2MvKiBjaGFyYWN0ZXIgZGV2
aWNlcy4KCj4gZGlmZiAtLWdpdCBhL3Rvb2xzL2kzYy9pM2N0cmFuc2Zlci5jIGIvdG9vbHMvaTNj
L2kzY3RyYW5zZmVyLmMKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMDAw
MDAuLmE5ODM0OGQwYTY0OWMKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvdG9vbHMvaTNjL2kzY3Ry
YW5zZmVyLmMKPiBAQCAtMCwwICsxLDM4NSBAQAoKWyAuLi4gXQoKPiArCWlmICghZGV2aWNlIHx8
ICghbnhmZXJzICYmICFzaG93X2NhcHMpKSB7Cj4gKwkJcHJpbnRfdXNhZ2UoYXJndlswXSk7Cj4g
KwkJcmV0dXJuIEVYSVRfRkFJTFVSRTsKPiArCX0KCltTZXZlcml0eTogTG93XQpTaG91bGQgdGhp
cyBhbHNvIGNoZWNrIG9wdGluZCA8IGFyZ2MgdG8gcmVqZWN0IHVuZXhwZWN0ZWQgcG9zaXRpb25h
bAphcmd1bWVudHM/CgppM2N0cmFuc2ZlciB0YWtlcyBhbGwgaW5wdXRzIHZpYSBvcHRpb25zLCBz
byB3aXRob3V0IHRoYXQgY2hlY2sgYQptaXN0YWtlIGxpa2Ugc3BhY2Utc2VwYXJhdGluZyB3cml0
ZSBieXRlcyAoLXcgMHgwMSAweDAyKSBzaWxlbnRseQppZ25vcmVzIHRoZSBleHRyYSBhcmd1bWVu
dCBhbmQgc2VuZHMgYSB0cnVuY2F0ZWQgdHJhbnNmZXIgdG8gdGhlCmRldmljZS4KClsgLi4uIF0K
Cj4gKwlvcHRpbmQgPSAxOwo+ICsJbnhmZXJzID0gMDsKPiArCW1vZGUgPSBJM0NfU0RSOwo+ICsJ
Y21kID0gLTE7Cj4gKwo+ICsJd2hpbGUgKChvcHQgPSBnZXRvcHRfbG9uZyhhcmdjLCBhcmd2LCBz
b3B0cywgbG9wdHMsIE5VTEwpKSAhPSBFT0YpIHsKPiArCQlzd2l0Y2ggKG9wdCkgewo+ICsJCWNh
c2UgJ2gnOgo+ICsJCWNhc2UgJ3YnOgo+ICsJCWNhc2UgJ2QnOgo+ICsJCWNhc2UgJ0MnOgo+ICsJ
CQlicmVhazsKPiArCQljYXNlICdtJzoKPiArCQkJcGFyc2VfbW9kZShvcHRhcmcsICZtb2RlKTsK
PiArCQkJYnJlYWs7Cj4gKwkJY2FzZSAnYyc6Cj4gKwkJCWNtZCA9IChpbnQpc3RydG9sKG9wdGFy
ZywgTlVMTCwgMCk7Cj4gKwkJCWJyZWFrOwo+ICsJCWNhc2UgJ3InOgo+ICsJCQlpZiAocnhfYXJn
c190b194ZmVyKCZ4ZmVyc1tueGZlcnNdLCBvcHRhcmcsIG1vZGUsIGNtZCkpIHsKPiArCQkJCXJl
dCA9IEVYSVRfRkFJTFVSRTsKPiArCQkJCWdvdG8gZXJyX2ZyZWU7Cj4gKwkJCX0KPiArCQkJbnhm
ZXJzKys7Cj4gKwkJCWJyZWFrOwo+ICsJCWNhc2UgJ3cnOgo+ICsJCQlpZiAod19hcmdzX3RvX3hm
ZXIoJnhmZXJzW254ZmVyc10sIG9wdGFyZywgbW9kZSwgY21kKSkgewo+ICsJCQkJcmV0ID0gRVhJ
VF9GQUlMVVJFOwo+ICsJCQkJZ290byBlcnJfZnJlZTsKPiArCQkJfQo+ICsJCQlueGZlcnMrKzsK
PiArCQkJYnJlYWs7Cj4gKwkJfQo+ICsJfQoKW1NldmVyaXR5OiBMb3ddCkRvZXMgcmVzZXR0aW5n
IG1vZGUgdG8gSTNDX1NEUiBiZWZvcmUgdGhlIHNlY29uZCBnZXRvcHRfbG9uZygpIHBhc3MKY2F1
c2UgbGF0ZSAtbSBvcHRpb25zIHRvIGJlIHNpbGVudGx5IGlnbm9yZWQ/CgpJZiAtbSBhcHBlYXJz
IGFmdGVyIC1yIG9yIC13IChmb3IgZXhhbXBsZSwgLWMgMHgwNSAtdyAweDAxLDB4MDIgLW0KaGRy
LWRkciksIHJ4X2FyZ3NfdG9feGZlcigpIGFuZCB3X2FyZ3NfdG9feGZlcigpIHJ1biB3aGlsZSBt
b2RlIGlzCnN0aWxsIEkzQ19TRFIsIGlnbm9yZSBjbWQsIGFuZCBpc3N1ZSBhbiBTRFIgdHJhbnNm
ZXIgaW5zdGVhZCBvZiB0aGUKcmVxdWVzdGVkIEhEUiB0cmFuc2ZlciB3aGlsZSByZXBvcnRpbmcg
c3VjY2Vzcy4gIFNpbmNlCmkzY2Rldl9jaGVja194ZmVycygpIHJlcXVpcmVzIGFsbCB0cmFuc2Zl
cnMgaW4gb25lIEkzQ19JT0NfWEZFUiBjYWxsCnRvIHNoYXJlIGEgc2luZ2xlIG1vZGUsIGtlZXBp
bmcgdGhlIG1vZGUgcGFyc2VkIGluIHRoZSBmaXJzdCBwYXNzCndvdWxkIGF2b2lkIHRoaXMuCgpQ
YXNzaW5nIC1jIGluIFNEUiBtb2RlIG9yIGFmdGVyIHRoZSBsYXN0IC1yLy13IGlzIGFsc28gc2ls
ZW50bHkKaWdub3JlZCBpbnN0ZWFkIG9mIGJlaW5nIHJlamVjdGVkLgoKLS0gClNhc2hpa28gQUkg
cmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwODAwMjcwNC4y
NTQyNjU5LTEtc2FtYWdhemFyeWFuQGdvb2dsZS5jb20/cGFydD00CgotLSAKbGludXgtaTNjIG1h
aWxpbmcgbGlzdApsaW51eC1pM2NAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWkzYwo=

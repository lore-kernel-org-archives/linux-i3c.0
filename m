Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB9C606A33A
	for <linux-i3c@archiver.kernel.org>; Fri, 18 Dec 2026 07:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kgm176LI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bcIeuhb6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I2GntDKD3dHAKwCYG7m44OC310Rdto7dLy2C9ys+/jg=; b=Kgm176LIfCx+DvXPSaxkI7xeWh
	IvW22FNN3yCnAlLQROPGlhv5c9eJ/+5j8ebOsDysUzinZVtFRfTCTIgnH8HFMaGPn2wzBTVCTmSRI
	McTWbbTExwG0PFMYGtuh3OCeudP+uVWm4KkDyosj1mQCuN3XDG0lZ3G6hcJiS6ABPp7jfWk6/fsza
	ly1/GCZios5KJwBmFL82+WXnqRQ2wAGU7QfpJoxRD62FUkN5QsBsKn25xPKWznJwb8ifxFgLwNZ5l
	A/0lnc3n42z6L5F98m6LEwC39jSs2d3JpV9wUDX5WACj847n4DhmwOsPeeYWILw6MqvtQSD3Oqmns
	GuZa/1qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRws-00000001Pi2-0bet;
	Fri, 18 Dec 2026 07:00:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRwp-00000001Pci-0bf1
	for linux-i3c@lists.infradead.org;
	Fri, 18 Dec 2026 07:00:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A62BB4432C;
	Fri, 18 Dec 2026 07:00:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BC611F000DD;
	Fri, 18 Dec 2026 07:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577210;
	bh=WiBPCcIoVuPeDQCexzuFsaD2FmPPRBhn11qkhJvdYoM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bcIeuhb649k0S4TWmG0KjgKqPxpU7VH20zswSbxj/FF2pwTQwh1UG/uOdp6zo+bRo
	 c4E5a1rVuG6S8j9csagDNgut9dVNtUldo9/gmiq5fBDAMMR6Nd9Sn3WVzgKIF8uvMK
	 V9S2ydEJs74JH3rblXWfEC+uBF5G/UD1kHTs6Le59bcuw8ZRpIVyuMzVKx6oy5cQ2f
	 1BYEbhVknAP8U1BuwxIMQlqXwLkKcYYeeQK1yK1DwZdOzDcfc/duq0vLpBilmz5nE/
	 L4fofymSP4CchpAV3Quist+RQxl5dzzaAjsCA7fwfwxcMIrA9tcPrz5k7lRowAmByM
	 mWjcHhEIVKsLw==
Message-ID: <sashiko-outbox-276861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 02/11] i3c: master: Fix firmware node reference
 ownership
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-i3c@lists.infradead.org, mfd@lists.linux.dev
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261218065004.3915317-3-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-3-lakshay.piplani@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 07:00:09 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gaTNjOiBGaXhlcyB0cmFpbGVy
IGNpdGVzIGVlMTcwMDIxYmVlMSBpbnN0ZWFkIG9mIDNhMzc5YmJjZWEwYQotLQoKY29tbWl0IDc2
NGU4MDQyMjI0YTFiODEwNjhjZmI1OTRlYjhlMzE2NjExNGJhMjAKQXV0aG9yOiBMYWtzaGF5IFBp
cGxhbmkgPGxha3NoYXkucGlwbGFuaUBueHAuY29tPgoKPiBpM2M6IG1hc3RlcjogRml4IGZpcm13
YXJlIG5vZGUgcmVmZXJlbmNlIG93bmVyc2hpcAo+Cj4gQSBib2FyZGluZm8gZW50cnkgc3RvcmVz
IHRoZSBmaXJtd2FyZSBub2RlIG9mIHRoZSBkZXZpY2UgaXQgZGVzY3JpYmVzIGFuZAo+IGhhbmRz
IHRoYXQgbm9kZSBvbiB0byB0aGUgZGV2aWNlIGluIGkzY19tYXN0ZXJfcmVnaXN0ZXJfbmV3X2kz
Y19kZXZzKCkuCj4gVHdvIHJlZmVyZW5jZSBjb3VudGluZyBidWdzIGZvbGxvdyBmcm9tIHRoYXQu
Cj4KPiBkZXZpY2Vfc2V0X25vZGUoKSBkb2VzIG5vdCB0YWtlIGEgcmVmZXJlbmNlLCBidXQgaTNj
X2RldmljZV9yZWxlYXNlKCkKPiBkcm9wcyBvbmUuIFRoZSBkZXZpY2UgdGhlcmVmb3JlIHJlbGVh
c2VzIGEgcmVmZXJlbmNlIGl0IG5ldmVyIGFjcXVpcmVkLAo+IHNvIHRoZSBub2RlIGlzIHB1dCBv
bmNlIHBlciBkZXZpY2UgcmVnaXN0cmF0aW9uLgo+Cj4gVGhlIHJlZmVyZW5jZSB0aGUgZW50cnkg
aXRzZWxmIHRha2VzIGluIGkzY19tYXN0ZXJfYWRkX2kzY19ib2FyZGluZm8oKSBpcwo+IG5ldmVy
IHJlbGVhc2VkLiBBIGJvYXJkaW5mbyBlbnRyeSBpcyBhbGxvY2F0ZWQgd2l0aCBkZXZtIG9uIHRo
ZQo+IGNvbnRyb2xsZXIgYW5kIGxpdmVzIGFzIGxvbmcgYXMgdGhlIGNvbnRyb2xsZXIgZG9lcywg
c28gbm90aGluZyBldmVyCj4gZHJvcHMgdGhhdCByZWZlcmVuY2UuCj4KPiBUYWtlIGEgcmVmZXJl
bmNlIHdoZW4gaGFuZGluZyB0aGUgbm9kZSB0byB0aGUgZGV2aWNlLCBhbmQgcmVnaXN0ZXIgYQo+
IGRldnJlcyBhY3Rpb24gdGhhdCByZWxlYXNlcyB0aGUgZW50cnkncyBvd24gcmVmZXJlbmNlLiBS
ZWdpc3RlciB0aGUKPiBhY3Rpb24gYWZ0ZXIgdGhlIGVudHJ5IGlzIGFsbG9jYXRlZCBzbyB0aGF0
IGRldnJlcywgd2hpY2ggdW53aW5kcyBpbgo+IHJldmVyc2UsIHJ1bnMgaXQgYmVmb3JlIHRoYXQg
bWVtb3J5IGlzIGZyZWVkLgo+Cj4gTW92ZSB0aGUgcmVmZXJlbmNlIGFjcXVpc2l0aW9uIGFuZCBs
aXN0IGluc2VydGlvbiBpbnRvCj4gaTNjX21hc3Rlcl9wdWJsaXNoX2kzY19ib2FyZGluZm8oKSBz
byB0aGF0IGV2ZXJ5IHB1Ymxpc2hlciBvZiBhIGJvYXJkaW5mbwo+IGVudHJ5IGdldHMgdGhlIHNh
bWUgcmVmZXJlbmNlIGhhbmRsaW5nLgo+Cj4gRnJlZSB0aGUgZW50cnkgd2hlbiBwdWJsaWNhdGlv
biBmYWlscywgc28gdGhhdCBhIGZhaWxlZCBwdWJsaWNhdGlvbgo+IGxlYXZlcyBub3RoaW5nIGFs
bG9jYXRlZCBhbmQgbm90aGluZyBvbiB0aGUgbGlzdC4KPgo+IEZpeGVzOiBlZTE3MDAyMWJlZTEg
KCJpM2M6IG1hc3RlcjogVXNlIHVuaWZpZWQgZGV2aWNlIHByb3BlcnR5IGludGVyZmFjZSIpCj4g
U2lnbmVkLW9mZi1ieTogTGFrc2hheSBQaXBsYW5pIDxsYWtzaGF5LnBpcGxhbmlAbnhwLmNvbT4K
CltTZXZlcml0eTogTG93XQpTaG91bGQgdGhlIEZpeGVzIHRhZyBwb2ludCB0byAzYTM3OWJiY2Vh
MGEgKCJpM2M6IEFkZCBjb3JlIEkzQwppbmZyYXN0cnVjdHVyZSIpIGluc3RlYWQgb2YgZWUxNzAw
MjFiZWUxICgiaTNjOiBtYXN0ZXI6IFVzZSB1bmlmaWVkIGRldmljZQpwcm9wZXJ0eSBpbnRlcmZh
Y2UiKT8KCkNvbW1pdCBlZTE3MDAyMWJlZTEgKCJpM2M6IG1hc3RlcjogVXNlIHVuaWZpZWQgZGV2
aWNlIHByb3BlcnR5IGludGVyZmFjZSIpCm9ubHkgZGlkIGEgbWVjaGFuaWNhbCBjb252ZXJzaW9u
IGZyb20gT0YgdG8gZndub2RlIEFQSXMuICBCb3RoIHJlZmVyZW5jZQpjb3VudGluZyBidWdzIHdl
cmUgYWxyZWFkeSBwcmVzZW50IHdoZW4gM2EzNzliYmNlYTBhICgiaTNjOiBBZGQgY29yZSBJM0MK
aW5mcmFzdHJ1Y3R1cmUiKSB3YXMgYWRkZWQsIHNvIHBvaW50aW5nIGF0IGl0IGFsbG93cyBzdGFi
bGUgdHJhY2tpbmcgdG8KcmVhY2ggb2xkZXIga2VybmVsczoKCiAgRml4ZXM6IDNhMzc5YmJjZWEw
YSAoImkzYzogQWRkIGNvcmUgSTNDIGluZnJhc3RydWN0dXJlIikKCi0tIApTYXNoaWtvIEFJIHJl
dmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTgwNjUwMDQuMzkx
NTMxNy0xLWxha3NoYXkucGlwbGFuaUBueHAuY29tP3BhcnQ9MgoKLS0gCmxpbnV4LWkzYyBtYWls
aW5nIGxpc3QKbGludXgtaTNjQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1pM2MK

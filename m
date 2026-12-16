Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BCE606A31F
	for <linux-i3c@archiver.kernel.org>; Wed, 16 Dec 2026 09:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pooAzJmQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2zY6Ay3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gCCTZRDAwx0Z6Kq70SBV+TIFexY4jcKK3rIFy/K6bY0=; b=pooAzJmQfVlxLSOl3qWwsbzxyU
	ggxHeRQJ2rTxxKqn+Jv11ibf2AkNmRMM7BW8Rs6G+YcUuSmHqYR1uPOoMbTnyrGc6tXCWI25NgsKU
	JjWyePJQGCIlLjxD0VjXsGX+q5gi1bxYX1Yc0LIMpj1NgtiSXPOtY32meCj7K6zmL5XFOn2adOnFP
	USzxajS2nw1rHoF7Xa5ygd3OXEEr/fSjuC+wXjscOuMcuW/5xo42IYTftj5s6lTUKVIwSXsWEteGW
	q75nwTNdpBfdZPaLhFId8MbjPtXFRsu0y4lw73vUbuhNS/8kn6h+uPOE+N8+a2+rMdylLlxHOUvl0
	bh7L/o9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlNl-0000000D9u6-05jA;
	Wed, 16 Dec 2026 09:33:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlNj-0000000D9tX-3uNu
	for linux-i3c@lists.infradead.org;
	Wed, 16 Dec 2026 09:33:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5D52944A08;
	Wed, 16 Dec 2026 09:33:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17A231F00936;
	Wed, 16 Dec 2026 09:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413587;
	bh=KrEob8GGcB6A6qbKsAYudl/TS9wXneimwW5vH6r4kmg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e2zY6Ay3fbbWZ1TomBnVnMbK0dfEYhjBOuK/MjNSOlYGZ0tKQcCMGfhL/g5bvIUY1
	 uU7f/UX4GgR2zGAJoIlo1eTYeA1WAwgBMcsHOu3Ppd9xinULMSaYZ54no1JXm1/nVY
	 mOuolE5tMth/w7PCcvWjjZfQ9EGZxNRIaxWoudglBpxoZYFM41YLixXHEVP0E4fcSf
	 AtLKVnv1wqb2Bq5Zvzoga+NcDVgjBeUwyvos5Gp+r50x4bFEA3MYHwd9xgf6Pcq3GN
	 LNZ9oVj8YyMNDEV3yF4c9ypuhyP2SNsAwrNMej7/3x/MuKvK1w9yc+t9iDVtf0z1Bi
	 wmKZWIpo2L8Dw==
Message-ID: <sashiko-outbox-272647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] i3c: mipi-i3c-hci: set the response buffer
 threshold from match data
To: "Manikandan Muralidharan" <manikandan.m@microchip.com>, linux-i3c@lists.infradead.org
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261216092455.954446-5-manikandan.m@microchip.com>
References: <20261216092455.954446-1-manikandan.m@microchip.com>
 <20261216092455.954446-5-manikandan.m@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 09:33:06 +0000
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gaTNjOiBtaXBpLWkzYy1oY2k6
IG1pc3NpbmcgRml4ZXMgdGFnIGZvciBjZWQ4Njk1OWQyOGMKLS0KCmNvbW1pdCBkN2ZjMTg5ZmZk
Yjk0ZGRhZmE1NmJlN2NjYjliYjk4OWMwMTM0MjE1CkF1dGhvcjogTWFuaWthbmRhbiBNdXJhbGlk
aGFyYW4gPG1hbmlrYW5kYW4ubUBtaWNyb2NoaXAuY29tPgoKPiBpM2M6IG1pcGktaTNjLWhjaTog
c2V0IHRoZSByZXNwb25zZSBidWZmZXIgdGhyZXNob2xkIGZyb20gbWF0Y2ggZGF0YQo+Cj4gU2V0
IHRoZSBRVUVVRV9USExEX0NUUkwgcmVzcG9uc2UgYnVmZmVyIHRocmVzaG9sZCB0byAwIGluIHRo
ZSBtYXRjaCBkYXRhCj4gb2YgdGhlIEFNRCBBTURJNTAxNyBhbmQgTWljcm9jaGlwIFNBTUE3RDY1
IGNvbnRyb2xsZXJzIGFuZCBwcm9ncmFtIGl0Cj4gZnJvbSBfX2hjaV9waW9faW5pdCgpLCBpbnN0
ZWFkIG9mIGNsZWFyaW5nIGl0IGFmdGVyIHRoZSBQSU8gaW5pdCB3aXRoCj4gYW1kX3NldF9yZXNw
X2J1Zl90aGxkKCkgdW5kZXIgSENJX1FVSVJLX1JFU1BfQlVGX1RITEQuCj4KPiBCb3RoIGNvbnRy
b2xsZXJzIGNvdW50IFJFU1BfQlVGX1RITEQgYXMgTisxIGVudHJpZXMsIHNvIGEgdGhyZXNob2xk
IG9mIDEKPiBkZWxheXMgdGhlIHJlc3BvbnNlIGludGVycnVwdCB1bnRpbCB0d28gcmVzcG9uc2Vz
IGFyZSBxdWV1ZWQuCj4KPiBhbWRfc2V0X3Jlc3BfYnVmX3RobGQoKSBjbGVhcnMgdGhlIGZpZWxk
IG9ubHkgaW4gdGhlIHJlZ2lzdGVyIGFuZCBub3QgaW4KPiB0aGUgY2FjaGVkIGNvcHkgcGlvLT5y
ZWdfcXVldWVfdGhyZXNoLCB3aGljaCBoY2lfcGlvX3NldF9pYmlfdGhyZXNoKCkKPiB3cml0ZXMg
YmFjayBmb3IgYW4gSUJJIHNlZ21lbnQgb2YgOCBvciBtb3JlIHBheWxvYWQgYnl0ZXMgYW5kIHNl
dHMgdGhlCj4gdGhyZXNob2xkIGJhY2sgdG8gMS4gSXQgYWxzbyB1c2VzIHRoZSBhYnNvbHV0ZSBv
ZmZzZXQgMHhEMCwgd2hpY2ggaXMKPiB2YWxpZCBvbmx5IHdoZW4gdGhlIFBJTyBzZWN0aW9uIHN0
YXJ0cyBhdCAweEMwLgo+Cj4gUmVtb3ZlIEhDSV9RVUlSS19SRVNQX0JVRl9USExEIGFuZCBhbWRf
c2V0X3Jlc3BfYnVmX3RobGQoKS4KPgo+IFNpZ25lZC1vZmYtYnk6IE1hbmlrYW5kYW4gTXVyYWxp
ZGhhcmFuIDxtYW5pa2FuZGFuLm1AbWljcm9jaGlwLmNvbT4KCltTZXZlcml0eTogTG93XQpUaGlz
IGZpeGVzIHRoZSBzdGFsZSBwaW8tPnJlZ19xdWV1ZV90aHJlc2ggY2FjaGUgYW5kIGhhcmRjb2Rl
ZCAweEQwIG9mZnNldAppbiBhbWRfc2V0X3Jlc3BfYnVmX3RobGQoKS4gIFNob3VsZCB0aGlzIGlu
Y2x1ZGU6CgogIEZpeGVzOiBjZWQ4Njk1OWQyOGMgKCJpM2M6IG1pcGktaTNjLWhjaTogQWRkIGEg
cXVpcmsgdG8gc2V0IFJlc3BvbnNlIGJ1ZmZlciB0aHJlc2hvbGQiKQoKLS0gClNhc2hpa28gQUkg
cmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxNjA5MjQ1NS45
NTQ0NDYtMS1tYW5pa2FuZGFuLm1AbWljcm9jaGlwLmNvbT9wYXJ0PTQKCi0tIApsaW51eC1pM2Mg
bWFpbGluZyBsaXN0CmxpbnV4LWkzY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtaTNjCg==

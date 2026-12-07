Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61E7606A330
	for <linux-i3c@archiver.kernel.org>; Mon,  7 Dec 2026 17:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a7FzfcZR;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=TQYVRxXq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:CC:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fkIPQ1QFB71rQK0hJRIxMLRtK7WtKRKHRmiCW7QveLA=; b=a7FzfcZRn6FH6Ive93Yr3FJaU5
	E+vKa3zkgZtkMP9IRUmDernKLu0hDG5xqfjH221vnw93JB1lzWI/7Tg01YHQard7T7Ui4z5lnRkEN
	1grWvEaHClVkEr+MeuQSzRSHBgiZYM+wXFcpCmDh3UgOLZb4Nd0r5hXx0tCN/JY9U2n9GXOruPM4M
	blBafJScof7xCplF4aIWw6EgdVWItYuMEmlVwwGQFXPAuVc0r8dQ64n18mcDcqnabo8P2ukKN34P3
	TmA4zvTpIDKMKsq/e0hw8/5KrdZOXJwXwZvh1eXSka+r+CpuJ1zHepenx5gTyIjrlIfPXQEoJudOu
	21TghE/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xachA-00000006ihU-1isb;
	Mon, 07 Dec 2026 17:40:12 +0000
Received: from 1.mo15.mail-out.ovh.net ([5.135.90.178])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xach6-00000006idU-3pE9
	for linux-i3c@lists.infradead.org;
	Mon, 07 Dec 2026 17:40:11 +0000
Received: from DAGFR10EX1.OVH.local (unknown [10.110.0.226])
	by mo15.mail-out.ovh.net (Postfix) with ESMTPS id 4jjq9s3Q7Nz3xlg;
	Mon,  7 Dec 2026 17:40:01 +0000 (UTC)
Received: from [10.15.146.247] (109.190.254.61) by DAGFR10EX1.OVH.local
 (172.16.2.30) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 18:40:01 +0100
Message-ID: <ad6dd494-1748-4d4e-b030-8135b27972a8@ovhcloud.com>
Date: Mon, 7 Dec 2026 18:39:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] i3c: dw: limit the DAT depth to DW_I3C_MAX_DEVS
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
CC: Jeremy Kerr <jk@codeconstruct.com.au>, Maoyi Xie <maoyixie.tju@gmail.com>,
	Frank Li <Frank.Li@nxp.com>, <linux-i3c@lists.infradead.org>
References: <20261206-dw-i3c-dat-depth-v2-1-47493a3bcc7d@gmail.com>
Content-Language: en-US
From: Louis Sautier <louis.sautier@ovhcloud.com>
Autocrypt: addr=louis.sautier@ovhcloud.com; keydata=
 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
 RsE2POMT+tiu+v1zM9499+7oCyCEtQ==
In-Reply-To: <20261206-dw-i3c-dat-depth-v2-1-47493a3bcc7d@gmail.com>
X-ClientProxiedBy: CAS4.OVH.local (172.16.1.4) To DAGFR10EX1.OVH.local
 (172.16.2.30)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 17253853126291142331
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEBSGV4H2sc9zXfQmtI0T2vG1tN7+65w1yppBU51oWBE1n2rLqoyGu2WDJstprqEFMsaLeIfE6A5Scs5sk/JA4JERcM93TP+nTka32EznUCHzrGo6UYCMmYQ7DhUFKXfM/E/PRJnMMp4cyDXRr1bGOKby/PP4qQehMul5xzPAX8qXQKtT6o/Y9wJQtYIWpzJWsWP/xmPZ4jGs5KJJOjXGafKZFM7W4NiEnz/08PyHH7bwMCFnmCtR0RVAGCRR+E1yD83ujWddKtsMIf1PYMVf+sW0yoWvBx1nFfnz8gf/SpZzKK5WC9iLRTDM3TJ11drqc3d4KN0LlPGMFOlKNJ7ALLpLlhYepnFKw/C1gbxot8ucY4m/IEbep5ZgDpEJWC5U7nACUuHA4hbPq44M3tvIrptRtNSS5cw+aUoKyIJr9INTl9O8Wxni1nuEyBVyvirGk0WbOTJuagKlefXS9LVrXedgzIoavVAn8DXp226WXWSr1n3HMQcHKkmMoRjd1ArYp5KH3SI6YrVCYz49bZB1O3fNGrrhb3mSeTkPB3WyJWnnMnPm1/7bJVFQ5ONuk9bFA+61i1sg9POe8IQqlY9XALO+FTq/xNPh4V7SKa6cLQC1MmebdgnzSsLTlc0+s7PXDsyA60hmC/P/CMFfO/Xq69u6mqJU4wDG9MFOmN5gNZpg
DKIM-Signature: a=rsa-sha256; bh=n3CWguFA4ngCJMYwbSuSuU+21vVr+wNwKEnFUL9EtRM=;
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout; t=1796665202; v=1;
 b=TQYVRxXqvLsSy+jQJWdErJDtKYlOLEURS3D1ZaJ8/PKdtCjD1+1qy8ML3IVxY5tWMyBHJDdu
 b4qNAAVKYp8EMLwNl+JbvjJIluQGAeP1jTtwQj2gG74fYMI83ak1r1LsGNzZRPj1qIgcQTRXge6
 FJEW7cVL1PeVjD22rFNRXC4g=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_094009_489014_BE90A86F 
X-CRM114-Status: UNSURE (   8.30  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvNS8yNiAxNzoxMCwgTWFveWkgWGllIHZpYSBCNCBSZWxheSB3cm90ZToKPiBGcm9tOiBN
YW95aSBYaWUgPG1hb3lpeGllLnRqdUBnbWFpbC5jb20+Cj4KPiBkd19pM2NfY29tbW9uX3Byb2Jl
KCkgdGFrZXMgbWF4ZGV2cyBmcm9tIHRoZSB1cHBlciAxNiBiaXRzIG9mCj4gREVWSUNFX0FERFJf
VEFCTEVfUE9JTlRFUiwgc28gaXQgY2FuIGJlIHVwIHRvIDY1NTM1LiBkZXZzW10gaGFzCj4gRFdf
STNDX01BWF9ERVZTICgzMikgZW50cmllcy4gVGhlIERBQSB3cml0ZXMgZGV2c1twb3NdLmFkZHIg
Zm9yIGVhY2gKPiBmcmVlIHBvc2l0aW9uIGJlbG93IG1heGRldnMuIGR3X2kzY19tYXN0ZXJfcmVz
dG9yZV9hZGRycygpIGFuZAo+IGR3X2kzY19tYXN0ZXJfZ2V0X2FkZHJfcG9zKCkgcmVhZCBkZXZz
W3Bvc10gdXAgdG8gbWF4ZGV2cy4gV2l0aCBhIGRlcHRoCj4gYWJvdmUgMzIsIHRoZXNlIGFjY2Vz
c2VzIGdvIHBhc3QgZGV2c1tdLgo+Cj4gWy4uLl0KCkhpLAoKVGhhbmtzIGZvciB0aGUgcGF0Y2gu
IEkgdGVzdGVkIGl0IG9uIGEgR2lnYWJ5dGUgTVo3My1MTTIgd2l0aCAyIEFNRApFUFlDIDk5NjUs
IHJ1bm5pbmcgVWJ1bnR1IDI2LjA0J3MgNy4wLjAtNDQtZ2VuZXJpYyBrZXJuZWwsIHdoaWNoCmFs
cmVhZHkgaGFzIGNvbW1pdCAwMzhjZjQ4YjMxNzAgKCJpM2M6IGR3OiBhdm9pZCBzaGlmdC1vdXQt
b2YtYm91bmRzCndoZW4gREFBIGFzc2lnbnMgbm8gZGV2aWNlcyIpLCBzbyB0aGUgd2FybmluZyBm
cm9tIGR3X2kzY19tYXN0ZXJfZGFhKCkKaW4gbXkgaW5pdGlhbCByZXBvcnQgbm8gbG9uZ2VyIGFw
cGVhcnMuCgpJIHJlYnVpbHQgdGhlIGR3LWkzYy1tYXN0ZXIgbW9kdWxlIGZyb20gdGhhdCBrZXJu
ZWwncyBzb3VyY2Ugd2l0aCB0aGUKcGF0Y2ggYXBwbGllZCBvbiB0b3AuCgpBdCBib290LCB3aXRo
IHRoZSBzdG9jayBtb2R1bGU6CgpbwqAgwqAyMC42MzI1MTVdIFVCU0FOOiBzaGlmdC1vdXQtb2Yt
Ym91bmRzIGluIC9idWlsZC9saW51eC1qdHgzQ1QvbGludXgtNy4wLjAvZHJpdmVycy9pM2MvbWFz
dGVyL2R3LWkzYy1tYXN0ZXIuYzoxNjQzOjIxClvCoCDCoDIwLjYzMzU0N10gc2hpZnQgZXhwb25l
bnQgMTg0NDY3NDQwNzM3MDk0ODYxNDUgaXMgdG9vIGxhcmdlIGZvciA2NC1iaXQgdHlwZSAnbG9u
ZyB1bnNpZ25lZCBpbnQnClvCoCDCoDIwLjYzMzkwNF0gQ1BVOiA1OTkgVUlEOiAwIFBJRDogODMy
MiBDb21tOiAodWRldi13b3JrZXIpIE5vdCB0YWludGVkIDcuMC4wLTQ0LWdlbmVyaWMgIzQ0LVVi
dW50dSBQUkVFTVBUKGxhenkpClvCoCDCoDIwLjYzMzkwN10gSGFyZHdhcmUgbmFtZTogR2lnYSBD
b21wdXRpbmcgTVo3My1MTTItMDAwL01aNzMtTE0yLTAwMCwgQklPUyBSMjRfRjQzIDAyLzEzLzIw
MjYKW8KgIMKgMjAuNjMzOTEwXSBDYWxsIFRyYWNlOgpbwqAgwqAyMC42MzM5MTNdwqAgPFRBU0s+
ClsuLi5dClvCoCDCoDIwLjYzMzk0OF3CoCBkd19pM2NfY29tbW9uX3Byb2JlLmNvbGQrMHgxYS8w
eDIzIFtkd19pM2NfbWFzdGVyXQpbwqAgwqAyMC42MzM5NTZdwqAgZHdfaTNjX3Byb2JlKzB4MzAv
MHg1MCBbZHdfaTNjX21hc3Rlcl0KWy4uLl0KW8KgIMKgMjIuNzkwNjU4XSBkdy1pM2MtbWFzdGVy
IEFNREkwMDE1OjAwOiBwcm9iZSB3aXRoIGRyaXZlciBkdy1pM2MtbWFzdGVyIGZhaWxlZCB3aXRo
IGVycm9yIC0xMTAKW8KgIMKgMjQuOTYzNDI1XSBkdy1pM2MtbWFzdGVyIEFNREkwMDE1OjAxOiBw
cm9iZSB3aXRoIGRyaXZlciBkdy1pM2MtbWFzdGVyIGZhaWxlZCB3aXRoIGVycm9yIC0xMTAKW8Kg
IMKgMjYuMDI0ODUyXSBkdy1pM2MtbWFzdGVyIEFNREkwMDE1OjAzOiBwcm9iZSB3aXRoIGRyaXZl
ciBkdy1pM2MtbWFzdGVyIGZhaWxlZCB3aXRoIGVycm9yIC0xMTAKCkF0IGJvb3QsIHdpdGggdGhl
IHBhdGNoZWQgbW9kdWxlLCB0aGUgVUJTQU4gd2FybmluZyBpcyBnb25lOgoKW8KgIMKgMjAuNjYx
MjgzXSBkd19pM2NfbWFzdGVyOiBsb2FkaW5nIG91dC1vZi10cmVlIG1vZHVsZSB0YWludHMga2Vy
bmVsLgpbwqAgwqAyMC42NjEyOTFdIGR3X2kzY19tYXN0ZXI6IG1vZHVsZSB2ZXJpZmljYXRpb24g
ZmFpbGVkOiBzaWduYXR1cmUgYW5kL29yIHJlcXVpcmVkIGtleSBtaXNzaW5nIC0gdGFpbnRpbmcg
a2VybmVsClvCoCDCoDIyLjc3Nzc0MF0gZHctaTNjLW1hc3RlciBBTURJMDAxNTowMDogcHJvYmUg
d2l0aCBkcml2ZXIgZHctaTNjLW1hc3RlciBmYWlsZWQgd2l0aCBlcnJvciAtMTEwClvCoCDCoDI0
Ljk1Mzk4MV0gZHctaTNjLW1hc3RlciBBTURJMDAxNTowMTogcHJvYmUgd2l0aCBkcml2ZXIgZHct
aTNjLW1hc3RlciBmYWlsZWQgd2l0aCBlcnJvciAtMTEwClvCoCDCoDI2LjAyMzE4M10gZHctaTNj
LW1hc3RlciBBTURJMDAxNTowMzogcHJvYmUgd2l0aCBkcml2ZXIgZHctaTNjLW1hc3RlciBmYWls
ZWQgd2l0aCBlcnJvciAtMTEwCgpUaGUgcHJvYmVzIHN0aWxsIGZhaWwgYWZ0ZXIgYSBmZXcgc2Vj
b25kcywgYXMgdGhleSBkaWQgYmVmb3JlIHRoZQpwYXRjaCwgYnV0IEkgYXNzdW1lIHRoaXMgaXMg
YSBzZXBhcmF0ZSBpc3N1ZSBpbiB0aGUgZmlybXdhcmUgb3IgdGhlCmhhcmR3YXJlLgoKVGVzdGVk
LWJ5OiBMb3VpcyBTYXV0aWVyIDxsb3Vpcy5zYXV0aWVyQG92aGNsb3VkLmNvbT4KCkhhdmUgYSBu
aWNlIGRheSwKCkxvdWlzCgoKLS0gCmxpbnV4LWkzYyBtYWlsaW5nIGxpc3QKbGludXgtaTNjQGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1pM2MK

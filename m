Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F14606A333
	for <linux-i3c@archiver.kernel.org>; Thu,  3 Dec 2026 10:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qp42pl7R;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=JnZYwq/7;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=RvUq4R5X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Subject:References:In-Reply-To:
	Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=0ontFmyG91e53/CU9E+PmdNNaafTvjqCsf7i17SG6tQ=; b=qp42pl7RikZbCx/FVKjqWHa2tZ
	+Ycx23/0e8EoU2NPt/JiDOUqVmYP9iFyprfw3lF2zzgTkD5V6y5Z8G0MJl2gfVfEji0MY32XoWlAd
	nz1dSq9xdllZiCoR5VioR35Q1egLxNgZb9OwuKtV0TzKihdh7d8Gy1ZlaxWD75ruiId7/jPUZrNiF
	Lbv8ziFXGzt9RH6fwCfwoetwWE9AqmR3QADk8dMfFsdI31fV+TellzB9qI+imlV5b7c7M8yh3osXC
	gg15q+3jTO1PtOBMi/09Za0Uesuh8YuJXZGQeqpE65Xipxk0da4MozMzm+aM2nq51SwOPXlT6ucst
	aSN7TfRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3mG-0000000E7yr-2E2U;
	Thu, 03 Dec 2026 10:11:00 +0000
Received: from flow-a2-smtp.messagingengine.com ([103.168.172.137])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3mE-0000000E7wO-2WxF
	for linux-i3c@lists.infradead.org;
	Thu, 03 Dec 2026 10:11:00 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id C78B313800A4
	for <linux-i3c@lists.infradead.org>; Thu,  3 Dec 2026 05:10:53 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 03 Dec 2026 05:10:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796292648;
	 x=1796296248; bh=7rm2iUd3grzJRjb5DczauqhHqGckhshPlZzLdCxcgXo=; b=
	JnZYwq/7mmLWv80UF/mggOiatWzFWz2OZJv4JN90T0b9kTig3ZKrMund/e7xIfw0
	/dslxUoROkJP6sg0hd5VyPE4Dy729+tJ/2epo6b2qjvVnHe9B+k688Y9QPBERKOf
	mzlPtv39P/4e6lUSoMeFfiGhR2zuO4jaumgbva8PX73JcEUfJYS1WK3MuWihNxde
	yURQJKll1ATbPZ3Aqrxvh0ChgKKfwwzltTzVWQ9eSjG0qSrRibCiIDVzC//ElkQG
	dTePUofJrWV4+9o5GmTMdzqojkMZ2sF8QqlYG1zxJJWNE2G1mFY1xtqapvIR9ARK
	brLj3FEeSfLnYjMyZ6sk/Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796292648; x=
	1796296248; bh=7rm2iUd3grzJRjb5DczauqhHqGckhshPlZzLdCxcgXo=; b=R
	vUq4R5XSloxPhQaqKS+hkb2WR0pjO0JXuvNwlb2lu8ovgEj+HNgtku8eZHljGId9
	APyuLVQ5x/H4VyzV5EHUwrkpF+sQy35mC4bYElD1ul1zRoML6ARo/dGrVkvbQljF
	AwPhtzPoK8E4pjlItI0SK3uqnvDm9oX8qckeBNGzsc2e2NU1HD7U6zUS7Gyz7ZGC
	IthRl3VsoWyQEWLjCsi9Eiot8G9YFIEekNQOVuTs4/1aRNIAYjxnoQH/o1SIcyYo
	xsKzTIrMCdGjQoaPQw54Tt5oZbPtDaOYyQ5uCbvXebocFqqsOtuhtiVJIeisQ7An
	gs6rMCzsSgILr7/0bAa6w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796292648; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWkzY0BsaXN0cy5pbmZyYWRlYWQub3JnPg==;
	s=fm1:rsa-sha256:ZdwGb70Cp1j+NL0stfCjWWGmUmVyVZg9YZja4CX2SiBadnr
	hSMiKADztCn+HXF2//R6AeqxbY9vfkKP5APUczZkSihqec1gPFH3J7dArGeCVuN9
	RmwWfJwoXYJZVjcb2x3aCwQ0gcprAI4KK8yRPqCZrKTSK9vm7KeAIHvBNz4PuFJf
	ITCb3933EE20t6pdo/uj6/ctNJvjZ+2Mk1TurapTopKXvmfLdU54ID9ryllxx4Xd
	4AfmxbfI3tpePwl317BJ2J/cbkqfH4KCCn3zX9i34jOTCV6idyNQ/Qzi0svYgExi
	ZgcVC7HCDoWmALuNsMDZmmOFzoqaMXSg6hp09bQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:S0tlcR/+RKToHqfQ0IQrLQvxFGYK9uO0Mfx8OFY+k+U=:NBUdfJMeZsyA3+BKi4LT+FcioEKNwR4iOvG5PECPxmM=;
X-ME-Sender: <xms:IUARa0rp1A0eq2an-pvHjtBKnBseWRra9yvCLaqQbF2lTmr6tx2Yfw>
    <xme:IUARa1ekBkWMUiHtSgjAnc1JlS0h6Cu_kvNg-Jm6R8-glPnytczd10GIgorO84wSD
    zqhEiBFxzwTcoHZOy3CuYfZHosOq1MLriOUqC_-3usIlN4KDCnGAuk>
X-ME-Proxy-Cause: dmFkZTGiZYoR1OQATK5BZ0C5CAabVnyFZo1UEqaP5UMwhq2BaIGnSYLDCCShplsaoEfxvy
    nNEFh9mlGHs2m65w/QK9PgZv3cmG2dL+IERAf/F9/x4Xg4+Cm9Vj5xqlvjjvssUghvE46J
    4nrFzqwYEjgNZmxWmr0hf8cVDAqR5BBwYQfGzGi+oBSt6drBj/JspTiRLKV+QB0rmdmjBr
    /w74gGPbK5m9ez2RfnYlMTz0JUkS9m/iXl+qIq6EUsbQSvDUklG3138kLuyk8Gcag0+I0a
    R77HK0uiCkMayoNfxQPWcfw9z0DJQlFu8zC5jHViDh7eBHL9eFMEqvhLjNsfSUEvQgEINK
    v9WDpqm74Di72Y9UiOwvbB7FW+cIW8EKEva9yACiViy1s74DfZIJK53VLrNviKZ97it4ar
    t3HKspNU6Z6925BfXgayXwt77LoAkzGCJHOee/zQTvyB5eU7wNw/f8S4Uma2uHhDvv2jqZ
    Skw30x1yKhXiSqPICi4EUJW0vscpUhR6QMq4I1cw4paYDBtNMY9SbowJHD4H9hdHc51ebi
    MiZTK4wtXFaRyNtiCPd1NJkjdmUBPsiszQHIQfTeqP8R0kOY1skFbp54yWX/8yR7VRuOAk
    B74Gv8abc3FEmT2adSDndsMjxxdU3fAnOpgQVMdSPfuk0WunmVKBk7O8nHag
X-ME-Proxy: <xmx:JUARa7NKyRZx1_7HabO8fyM2BKANx3BZqe3J1tJfbjTfcqIG79isng>
    <xmx:JUARa3RRp0GgEuz_nuclxiPMJpu5HVIu5j7ql3SEBnvrZG5DGNK6cQ>
    <xmx:JUARa-7qipGIkN9hL-B2kKc98qRZeMoIJiY1R01yzn_HN2Tv8spkSg>
    <xmx:JUARayaDW2l0m49YN9YPOOWXGnRBZ-BwtRNIvlehykgJF04jJRLFjA>
    <xmx:KEARa0tcI48Nz-fgGv27rSOob2ZVoBDxedVd9NWRrMt8QI_K4cIyc5GF>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C281BF800A1; Thu,  3 Dec 2026 05:10:41 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A0rh6Rf3VJ9w
Date: Thu, 03 Dec 2026 11:10:21 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Diogo Ivo" <diogo.ivo.sx@renesas.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org,
 "claudiu beznea" <claudiu.beznea@tuxon.dev>,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>,
 "Frank Li" <Frank.Li@nxp.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Linus Walleij" <linusw@kernel.org>
Message-Id: <91df9c96-b023-4717-a476-e500034ec9ea@app.fastmail.com>
In-Reply-To: <5689301f-f7b0-43ce-9555-22faa7af965d@renesas.com>
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com>
 <20261026-divo-ssgrlpcsrc-2966-i3c-v2-5-2e76b87209bb@renesas.com>
 <121cc552-86b6-40de-ba9d-0ae40f8a1ed2@tuxon.dev>
 <5689301f-f7b0-43ce-9555-22faa7af965d@renesas.com>
Subject: Re: [PATCH v2 5/7] pinctrl: renesas: rzg2l: Split SoC-specific masks in struct
 rzg2l_register_masks
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_021058_722077_CABC9BEE 
X-CRM114-Status: GOOD (  25.85  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgRGlvZ28sCgpUaGFua3MgZm9yIHlvdXIgcGF0Y2ghCgpPbiBGcmksIE5vdiAyNywgMjAyNiwg
YXQgMTU6MDMsIERpb2dvIEl2byB3cm90ZToKPiBPbiAxMS8yNy8yMDI2IDEwOjE2IEFNLCBjbGF1
ZGl1IGJlem5lYSB3cm90ZToKPj4gT24gMTAvMjYvMjYgMTM6MzUsIERpb2dvIEl2byB3cm90ZToK
Pj4+IHN0cnVjdCByemcybF9yZWdpc3Rlcl9tYXNrcyBkZWNsYXJlcyB0aGUgbWFza3Mgb2YgdGhl
IE9USEVSX1BPQyByZWdpc3Rlcgo+Pj4gb2YgUlovRzNMIGFuZCBvZiB0aGUgSTNDX1NFVF9QT0Mg
cmVnaXN0ZXIgb2YgUlovRzNTIGluIHR3byBicmFuY2hlcyBvZiBhbgo+Pj4gYW5vbnltb3VzIHVu
aW9uLiBBcyBib3RoIGJyYW5jaGVzIHNoYXJlIHRoZSBzYW1lIHN0b3JhZ2UsIGluaXRpYWxpemlu
ZyAKPj4+IGJvdGgKPj4+IG90aGVyX3BvY19wdmRkMTgzM19vdGhfYXdvX3BvYyBhbmQgaTNjX3Nl
dF9wb2Mgb24gUlovRzNMIHdvdWxkIGhhdmUgdGhlCj4+PiBkZXNpZ25hdGVkIGluaXRpYWxpemVy
cyBvdmVycmlkZSBlYWNoIG90aGVyLCBlbmRpbmcgdXAgd2l0aCB0aGUgCj4+PiBJM0NfU0VUX1BP
Qwo+Pj4gdmFsdWUgaW4gdGhlIFBWREQxODMzX09USF9BV09fUE9DIG1hc2suCj4+Pgo+Pj4gU3Bs
aXQgdGhlIHVuaW9uIGludG8gYSBjb21tb24gYXJlYSwgZm9yIG1hc2tzIHNoYXJlZCBieSBtdWx0
aXBsZSBTb0NzLCAKPj4+IGFuZAo+Pj4gcGVyLVNvQyBhcmVhczogdGhlIFJaL0czUyBhbmQgUlov
RzNMIEkzQ19TRVRfUE9DIG1hc2sgbW92ZXMgdG8gdGhlIGNvbW1vbgo+Pj4gYXJlYSwgYW5kIHRo
ZSBSWi9HM0wgT1RIRVJfUE9DIG1hc2tzIHN0YXkgaW4gYSBkZWRpY2F0ZWQgUlovRzNMIGFyZWEu
IAo+Pj4gVGhpcwo+Pj4gd2F5IGV2ZXJ5IG1hc2sgZ2V0cyBpdHMgb3duIG1lbWJlciwKPj4gCj4+
ICA+IGFuZCBuZXcgU29DcyBjYW4gYmUgZGVzY3JpYmVkIGJ5PiBhZGRpbmcgdGhlaXIgb3duIHN0
cnVjdAo+Pj4gKHBvc3NpYmx5IGluc2lkZSBhIHVuaW9uKS4KPj4gCj4+IFRoYXQgbWF5IGJlIG1p
c3NlZCBieSB0aGUgbmV4dCBwZXJzb24gYWRkaW5nIGl0Li4uCj4KPiBBY2ssIHRoYXQgaXMgYSBn
b29kIHBvaW50LiBJIHdpbGwgYWRkIGl0IHRvIHYyIGlmIEdlZXJ0IGlzIG9rIHdpdGggdGhpcyAK
PiBhcHByb2FjaC4KPgo+Pj4KPj4+IFRoZSBleGlzdGluZyBSWi9HM1MgZGF0YSBvbmx5IGluaXRp
YWxpemVzIGkzY19zZXRfcG9jLCBzbyBpdCBpcyBub3QKPj4+IGFmZmVjdGVkIGJ5IHRoaXMgY2hh
bmdlLgo+Pj4KPj4+IFNpZ25lZC1vZmYtYnk6IERpb2dvIEl2byA8ZGlvZ28uaXZvLnN4QHJlbmVz
YXMuY29tPgoKPj4+IC0tLSBhL2RyaXZlcnMvcGluY3RybC9yZW5lc2FzL3BpbmN0cmwtcnpnMmwu
Ywo+Pj4gKysrIGIvZHJpdmVycy9waW5jdHJsL3JlbmVzYXMvcGluY3RybC1yemcybC5jCj4+PiBA
QCAtMjc4LDE4ICsyNzgsMTQgQEAgc3RydWN0IHJ6ZzJsX3JlZ2lzdGVyX29mZnNldHMgewo+Pj4g
wqDCoCAqIEBpM2Nfc2V0X3BvYzogSTNDX1NFVF9QT0MgbWFzawo+Pj4gwqDCoCAqLwo+Pj4gwqAg
c3RydWN0IHJ6ZzJsX3JlZ2lzdGVyX21hc2tzIHsKPj4+IC3CoMKgwqAgdW5pb24gewo+Pj4gLcKg
wqDCoMKgwqDCoMKgIC8qIFJaL0czTCBtYXNrcyAqLwo+Pj4gLcKgwqDCoMKgwqDCoMKgIHN0cnVj
dCB7Cj4+PiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB1OCBvdGhlcl9wb2NfcHZkZDE4MzNfb3Ro
X2F3b19wb2M7Cj4+PiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB1OCBvdGhlcl9wb2NfcHZkZDE4
MzNfb3RoX2lzb19wb2M7Cj4+PiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB1OCBvdGhlcl9wb2Nf
d2R0b3ZmX25fcG9jOwo+Pj4gLcKgwqDCoMKgwqDCoMKgIH07Cj4+PiAtCj4+PiAtwqDCoMKgwqDC
oMKgwqAgLyogUlovRzNTIG1hc2tzICovCj4+PiAtwqDCoMKgwqDCoMKgwqAgc3RydWN0IHsKPj4+
IC3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHU4IGkzY19zZXRfcG9jOwo+Pj4gLcKgwqDCoMKgwqDC
oMKgIH07Cj4+PiArwqDCoMKgIC8qIE1hc2tzIGNvbW1vbiB0byBtdWx0aXBsZSBTb0NzICovCj4+
PiArwqDCoMKgIHU4IGkzY19zZXRfcG9jOyAvKiBSWi9HM1MsIFJaL0czTCAqLwo+PiAKPj4gSSB3
b3VsZCBkcm9wIHRoZSBuYW1lcyBvZiB0aGUgU29DcyBjbG9zZSB0byB0aGUgaTNjX3NldF9wb2Mu
IFRoYXQgaGF2ZSAKPj4gdGhlIG9wcG9ydHVuaXR5IHRvIGdyb3cgb3ZlciB0aW1lLiBBcyBHZWVy
dCBjb25zaWRlcnMgYmV0dGVyLgo+Cj4gT2ssIEkgd2lsbCB3YWl0IGZvciBmZWVkYmFjayBoZXJl
IHRoZW4gYnV0IEkgYW0gb2sgd2l0aCBkcm9wcGluZyB0aGUgU29DIAo+IG5hbWVzLgoKQWdyZWVk
LgoKPj4+ICsKPj4+ICvCoMKgwqAgLyogUlovRzNMIG1hc2tzICovCj4+PiArwqDCoMKgIHN0cnVj
dCB7Cj4+PiArwqDCoMKgwqDCoMKgwqAgdTggb3RoZXJfcG9jX3B2ZGQxODMzX290aF9hd29fcG9j
Owo+Pj4gK8KgwqDCoMKgwqDCoMKgIHU4IG90aGVyX3BvY19wdmRkMTgzM19vdGhfaXNvX3BvYzsK
Pj4+ICvCoMKgwqDCoMKgwqDCoCB1OCBvdGhlcl9wb2Nfd2R0b3ZmX25fcG9jOwo+Pj4gwqDCoMKg
wqDCoCB9Owo+PiAKPj4gT0ssIHdlIGNhbiBkcm9wIHRoZSB1bmlvbiBidXQgdGhlIG5leHQgU29D
IGFkZGl0aW9uIG1heSBiZToKPj4gCj4+IC8qIE5ldyBTb0MgbWFza3MgKi8KPj4gc3RydWN0IHsK
Pj4gIMKgwqDCoMKgdTggeDsKPj4gIMKgwqDCoMKgdTggeTsKPj4gfTsKPj4gCj4+IElmIHdlIHdh
bnQgdG8ga2VlcCB0aGUgaW5pdGlhbCBmb3JtIHdlIG1heSBuZWVkIHRvIHBheSBhdHRlbnRpb24u
Cj4+IAo+PiBQYXRjaCBpcyBPSyBmb3IgbWUsIGp1c3Qgd2l0aCB0aGUgbWVudGlvbiB0aGF0IHdl
IG5lZWQgdG8gcGF5IGF0dGVudGlvbiAKPj4gaWYgd2Ugd2FudCB0byBrZWVwLCBmb3IgdGhlIGZ1
dHVyZSwgdGhlIGFwcHJvYWNoIGJlZm9yZSB0aGlzIHBhdGNoLgo+Cj4gT2ssIHRoZW4gaWYgR2Vl
cnQgaXMgb2sgd2l0aCByZW1vdmluZyB0aGUgdW5pb24gZm9yIG5vdyBhbmQgcG9zc2libHkgCj4g
cmV2aXZpbmcgaXQgbGF0ZXIgSSB3aWxsIHN0YXRlIHRoaXMgY2xlYXJseSBpbiB0aGUgY29tbWl0
IG1lc3NhZ2UuCgpBbGwgb2YgdGhpcyBsb29rcyByYXRoZXIgZnJhZ2lsZSBhbmQgc3Vib3B0aW1h
bCB0byBtZS4KClRoZSB1bmlvbiBhdm9pZHMgd2FzdGluZyBzcGFjZS4gIEhvd2V2ZXIsIGFzIHNv
b24gYXMgYSBtZW1iZXIgaXMKbmVlZGVkIG9uIG1vcmUgdGhhbiBvbmUgU29DLCB5b3UgaGF2ZSB0
byBtb3ZlIGl0IHRvIHRoZSBjb21tb24gYXJlYSwKYW5kIGl0IHN0YXJ0cyB3YXN0aW5nIHNwYWNl
IGFnYWluIGZvciBhbGwgdGhlIFNvQ3MgdGhhdCBkb24ndCBuZWVkIGl0LgpPZiBjb3Vyc2UgdGhh
dCBpcyBqdXN0IGFib3V0IHRoZSBkYXRhOiB5b3UgYXJlIHN0aWxsIHdhc3Rpbmcgc3BhY2UKZm9y
IHRoZSBjb2RlIHRoYXQgaGFuZGxlcyBkYXRhIHlvdSBkb24ndCBuZWVkLgpBcyB0aGUgd2FzdGUg
b2YgZGF0YSBpcyBvbmx5IGEgZmV3IGJ5dGVzIHBlciBTb0MsIGRvZXMgaXQgbWF0dGVyCnRoYXQg
bXVjaD8KCkdye29ldGplLGVldGluZ31zLAoKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgR2VlcnQKCi0tCkdlZXJ0IFV5dHRlcmhvZXZlbiAtLSBUaGVyZSdz
IGxvdHMgb2YgTGludXggYmV5b25kIGlhMzIgLS0gZ2VlcnRAbGludXgtbTY4ay5vcmcKCkluIHBl
cnNvbmFsIGNvbnZlcnNhdGlvbnMgd2l0aCB0ZWNobmljYWwgcGVvcGxlLCBJIGNhbGwgbXlzZWxm
IGEgaGFja2VyLiBCdXQKd2hlbiBJJ20gdGFsa2luZyB0byBqb3VybmFsaXN0cyBJIGp1c3Qgc2F5
ICJwcm9ncmFtbWVyIiBvciBzb21ldGhpbmcgbGlrZSB0aGF0LgogICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAtLSBMaW51cyBUb3J2YWxk
cwoKLS0gCmxpbnV4LWkzYyBtYWlsaW5nIGxpc3QKbGludXgtaTNjQGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1pM2MK

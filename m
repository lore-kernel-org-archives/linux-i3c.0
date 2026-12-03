Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F7E606A684
	for <linux-i3c@archiver.kernel.org>; Thu,  3 Dec 2026 03:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hsSik+UO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxqMQyQ1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IFOFGkfGTQ7NJ+qU/jcJAAmXrsVohrq92RQEIsWrj6A=; b=hsSik+UOlfCLWKW16ki6o2H/s8
	DpZVhdsJ+OX7wFzy1b0XIyOyXXopocOY+1HymzIq9TXd/kVpSQIp2f9Ocp1v2ycdP+Jc0jVXE+bHJ
	mX3D74z8Pl0e7SB13pvyJXibvY1XEw/dNzuhqT6eTYOTj/ox2/PPZrm29QaYbauXmKkjPZPrEIH+F
	eElfmZ5tr9v2EWA9y/u92lX1TDPas0UmavjhxhDRuJBKNZeU0AMcVjSpUTNUL1yycriTbG9tbBW5V
	EPAqKdAwP81uIdUjcPmeKqvvwY3YrakFlSsmXAjd6w+0h6VCVXj+S64YDVkGlct0EjVQ50z5p4z44
	+v7lgi9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxPP-0000000DMP9-1SH8;
	Thu, 03 Dec 2026 03:22:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxPO-0000000DMO9-0Ktl
	for linux-i3c@lists.infradead.org;
	Thu, 03 Dec 2026 03:22:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 79C8F437C8;
	Thu,  3 Dec 2026 03:22:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26E7F1F00896;
	Thu,  3 Dec 2026 03:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796268177;
	bh=Pb2Ajxq5fNY32BXQpTjMikPlawJOog+nW+yyXe98JvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GxqMQyQ1J30GemRuZPcTYEru3NpIK3tep/VFzYBQ6Jj2oVQVEPbb/UBIXdmZcxhiQ
	 rn2rTbjL8oNmReFaijWk6VPYftGTaZDnp6644/aepnlepRwe86ol+QEMHhuMM9Zikr
	 KW8wDKN2viC9mJbw8AzYtNrP9kN/IS0kJe3KSIo55ZWplizJgq3QCaZ0UJr9QiW85h
	 fUfwv5UyrEyupUW9KfZRjKDaDpg5htcB8XLTNNgvaOD2NQxDLUQqy6NOFNqY/WaNYY
	 7/AKMUZPsvW25UdJ3Hrvw3ITK1swT3E88Mlc2Cp5LxKTAfy2fp+Ldf1y64s1lvhEbs
	 BVhbgAHKEokhg==
Message-ID: <sashiko-outbox-247088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/10] i3c: mipi-i3c-hci: Add support for the AST2700
 I3C controller
To: "Billy Tsai" <billy_tsai@aspeedtech.com>
Cc: linux-i3c@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261203-b4-i3c-hci-ast2700-v3-7-e8b9553560ed@aspeedtech.com>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-7-e8b9553560ed@aspeedtech.com>
Date: Thu, 03 Dec 2026 03:22:56 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gaTNjOiBtaXBpLWkzYy1oY2k6
IGFzcGVlZDogdW5jbGFtcGVkIDExLWJpdCBQSFkgU0NMIGNvdW50ZXJzIGluCiAgYXNwZWVkX2kz
Y19waHlfaW5pdCgpCi0tCgpjb21taXQgMGJlNTdmYWUzNjg4MmZkYTYxOTFlMTkxNzQ3NmUwZjNm
ZDQ3ZWY2MQpBdXRob3I6IEJpbGx5IFRzYWkgPGJpbGx5X3RzYWlAYXNwZWVkdGVjaC5jb20+Cgpp
M2M6IG1pcGktaTNjLWhjaTogQWRkIHN1cHBvcnQgZm9yIHRoZSBBU1QyNzAwIEkzQyBjb250cm9s
bGVyCgpUaGlzIGNvbW1pdCBhZGRzIHZlbmRvciBleHRlbmRlZCBjYXBhYmlsaXR5IGhhbmRsaW5n
LCBQSFkgdGltaW5nCmNvbmZpZ3VyYXRpb24sIGludGVycnVwdCBzdW1tYXJ5IGRpc3BhdGNoLCBh
bmQgREFBIGluZGV4IHNldHVwIGZvciB0aGUKQVNQRUVEIEFTVDI3MDAgTUlQSSBJM0MgSENJIGNv
bnRyb2xsZXIuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2kzYy9tYXN0ZXIvbWlwaS1pM2MtaGNp
L2FzcGVlZC5jIGIvZHJpdmVycy9pM2MvbWFzdGVyL21pcGktaTNjLWhjaS9hc3BlZWQuYwo+IG5l
dyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uYzdhYmNlNGYyZjk5MAo+
IC0tLSAvZGV2L251bGwKPiArKysgYi9kcml2ZXJzL2kzYy9tYXN0ZXIvbWlwaS1pM2MtaGNpL2Fz
cGVlZC5jCj4gQEAgLTAsMCArMSwzNTcgQEAKClsgLi4uIF0KCj4gK3N0YXRpYyB1MTYgYXNwZWVk
X2kzY19uc190b19jbnQodW5zaWduZWQgaW50IG5zLCB1bnNpZ25lZCBsb25nIHBlcmlvZF9ucykK
PiArewo+ICsJdW5zaWduZWQgbG9uZyBjeWNsZXMgPSBESVZfUk9VTkRfQ0xPU0VTVChucywgcGVy
aW9kX25zKTsKPiArCj4gKwkvKiBBbGwgUEhZIGNvdW50ZXIgZmllbGRzIGFyZSAxMSBiaXRzIHdp
ZGUgKi8KPiArCXJldHVybiBtaW4obWF4KGN5Y2xlcywgMSkgLSAxLCBBU1BFRURfSTNDX1BIWV9D
TlRfTUFYKTsKPiArfQoKWyAuLi4gXQoKPiAraW50IGFzcGVlZF9pM2NfcGh5X2luaXQoc3RydWN0
IGkzY19oY2kgKmhjaSkKPiArewo+ICsJdTE2IGhjbnQsIGxjbnQsIHRvdGFsX2NudCwgbWluX3Ri
aXRfY250LCBjYXNfbGNudCwgY2FzX2NudCwgY2JwX2NudDsKPiArCXUzMiBwcF9zZGFfaG9sZCA9
IDAsIGNhc19ucyA9IDAsIGNicF9ucyA9IDAsIHNyX3BfbG93ID0gMDsKPiArCXN0cnVjdCBpM2Nf
YnVzICpidXMgPSBpM2NfbWFzdGVyX2dldF9idXMoJmhjaS0+bWFzdGVyKTsKPiArCXUzMiBwcF9o
aWdoID0gMCwgcHBfbG93ID0gMCwgb2RfaGlnaCA9IDAsIG9kX2xvdyA9IDA7Cj4gKwlzdHJ1Y3Qg
ZGV2aWNlX25vZGUgKm5wID0gaGNpLT5tYXN0ZXIuZGV2Lm9mX25vZGU7Cj4gKwl1MzIgc2RyX2N0
cmwwX3JlZywgY3RybDAsIGN0cmwxLCBjdHJsMjsKPiArCXVuc2lnbmVkIGxvbmcgY29yZV9yYXRl
LCBwZXJpb2RfbnM7CgpbIC4uLiBdCgo+ICsJb2ZfcHJvcGVydHlfcmVhZF91MzIobnAsICJpM2Mt
cHAtc2NsLWhpZ2gtcGVyaW9kLW5zIiwgJnBwX2hpZ2gpOwo+ICsJb2ZfcHJvcGVydHlfcmVhZF91
MzIobnAsICJpM2MtcHAtc2NsLWxvdy1wZXJpb2QtbnMiLCAmcHBfbG93KTsKPiArCWlmIChwcF9o
aWdoICYmIHBwX2xvdykgewo+ICsJCWhjbnQgPSBhc3BlZWRfaTNjX25zX3RvX2NudChwcF9oaWdo
LCBwZXJpb2RfbnMpOwo+ICsJCWxjbnQgPSBhc3BlZWRfaTNjX25zX3RvX2NudChwcF9sb3csIHBl
cmlvZF9ucyk7Cj4gKwl9IGVsc2Ugewo+ICsJCS8qCj4gKwkJICogRWFjaCBvZiBoY250L2xjbnQg
aXMgcHJvZ3JhbW1lZCBhcyBOLTEgKHRoZSBQSFkgY291bnRzIE4KPiArCQkgKiBjeWNsZXMgZm9y
IGEgc3RvcmVkIHZhbHVlIG9mIE4tMSksIHNvIHByZS1zdWJ0cmFjdCAyIGhlcmUKPiArCQkgKiB0
byBjYW5jZWwgdGhlIHR3byBpbXBsaWNpdCArMXMgYW5kIG1hdGNoIHRoZSByZXF1ZXN0ZWQgU0NM
Cj4gKwkJICogcGVyaW9kIGV4YWN0bHkuIENsYW1wIHRoZSBwcmUtc3VidHJhY3Rpb24gdmFsdWUg
c28KPiArCQkgKiB0b3RhbF9jbnQgY2Fubm90IHVuZGVyZmxvdyB3aGVuIGFuIHVucmVhbGlzdGlj
YWxseSBoaWdoCj4gKwkJICogc2NsX3JhdGUgbGVhdmVzIGxlc3MgdGhhbiAzIGN5Y2xlcyBwZXIg
cGVyaW9kLgo+ICsJCSAqLwo+ICsJCXVuc2lnbmVkIGxvbmcgY3ljbGVzX3Blcl9zY2wgPSBESVZf
Uk9VTkRfVVAoY29yZV9yYXRlLCBidXMtPnNjbF9yYXRlLmkzYyk7Cj4gKwo+ICsJCXRvdGFsX2Nu
dCA9IG1heF90KHVuc2lnbmVkIGxvbmcsIGN5Y2xlc19wZXJfc2NsLCAzKSAtIDI7Cj4gKwkJaWYg
KGhjaS0+bWFzdGVyLmJ1cy5tb2RlID09IEkzQ19CVVNfTU9ERV9QVVJFKSB7Cj4gKwkJCWhjbnQg
PSBESVZfUk9VTkRfRE9XTl9VTEwodG90YWxfY250ICogMiwgNSk7Cj4gKwkJCWxjbnQgPSB0b3Rh
bF9jbnQgLSBoY250Owo+ICsJCX0gZWxzZSB7Cj4gKwkJCWhjbnQgPSBESVZfUk9VTkRfVVAoSTND
X0JVU19USElHSF9NSVhFRF9NQVhfTlMsCj4gKwkJCQkJICAgIHBlcmlvZF9ucykgLSAxOwo+ICsJ
CQlsY250ID0gdG90YWxfY250IC0gaGNudDsKPiArCQl9Cj4gKwl9Cj4gKwo+ICsJY3RybDAgPSBG
SUVMRF9QUkVQKEFTUEVFRF9JM0NfUEhZX0kzQ19DVFJMMF9TQ0xfSCwgaGNudCkgfAo+ICsJCUZJ
RUxEX1BSRVAoQVNQRUVEX0kzQ19QSFlfSTNDX0NUUkwwX1NDTF9MLCBsY250KTsKCltTZXZlcml0
eTogTG93XQpDYW4gbGNudCBhbmQgaGNudCBleGNlZWQgdGhlIDExLWJpdCBBU1BFRURfSTNDX1BI
WV9DTlRfTUFYIGxpbWl0IHdoZW4KZGVyaXZlZCBmcm9tIGJ1cy0+c2NsX3JhdGUuaTNjPwoKVW5s
aWtlIGFzcGVlZF9pM2NfbnNfdG9fY250KCksIHRoZSBmYWxsYmFjayBicmFuY2ggZG9lcyBub3Qg
Y2xhbXAgaGNudApvciBsY250IHRvIEFTUEVFRF9JM0NfUEhZX0NOVF9NQVggKDIwNDcpIGFuZCBz
dG9yZXMgY3ljbGVzX3Blcl9zY2wgLSAyCmluIGEgdTE2IHRvdGFsX2NudC4gIEZvciBleGFtcGxl
LCBhIDEwMCBrSHogSTJDIGJ1cyBpbgpJM0NfQlVTX01PREVfTUlYRURfU0xPVyBzZXRzIGJ1cy0+
c2NsX3JhdGUuaTNjIHRvIDEwMCBrSHo7IGF0IGEgMjUwIE1Iegpjb3JlIGNsb2NrLCBsY250IGlz
IDI0ODgsIHdoaWNoIEZJRUxEX1BSRVAoKSB0cnVuY2F0ZXMgdG8gNDQwLCBkcml2aW5nClNDTCBh
dCByb3VnaGx5IDU1NSBrSHogaW5zdGVhZCBvZiAxMDAga0h6LgoKLS0gClNhc2hpa28gQUkgcmV2
aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwMy1iNC1pM2MtaGNp
LWFzdDI3MDAtdjMtMC1lOGI5NTUzNTYwZWRAYXNwZWVkdGVjaC5jb20/cGFydD03CgotLSAKbGlu
dXgtaTNjIG1haWxpbmcgbGlzdApsaW51eC1pM2NAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWkzYwo=

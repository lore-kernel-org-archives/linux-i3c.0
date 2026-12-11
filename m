Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294F1606A31A
	for <linux-i3c@archiver.kernel.org>; Fri, 11 Dec 2026 12:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LLCbrccQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WlMwVQm6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y4f7bNcBPZrCdsJT01KCRvgGKdoQojf23kS95M2TpIQ=; b=LLCbrccQaxypv/Lr9V0cyPnoa5
	NfrCu5gQIwAkxvVGnG92BGvKhRWicir5q6HDnFETAoSmc2SjslBYUVVBYM65ryq83Six8xzlTW/Ir
	1jZQs954EoZvVWT3RnQLlbDNNTOU5M/ve/3lw8x18BeQehT+qkkZ4SQMyd4s6TyKGOshKBT6vRapE
	AP+bDUU4DzIhZIgRzoJUe2G7tbLAiUepbxjtXau4C9wcFb7gw0VwNzOI0kIxOvAHc25f4Y2AJljz3
	1fCO+z28UWZiYSXD82KWn+igWWDRZFnUk9YzI2VQJeDyRBBDWZV4Y8y6i8gIdfVWmJdrog26fRbrR
	EFispAQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzNM-00000000e61-3pXM;
	Fri, 11 Dec 2026 12:05:24 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzNM-00000000e5r-0dCL
	for linux-i3c@lists.infradead.org;
	Fri, 11 Dec 2026 12:05:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AA1E442392;
	Fri, 11 Dec 2026 12:05:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6722D1F0092B;
	Fri, 11 Dec 2026 12:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990723;
	bh=aB1fvQBgcbJ5VmjLV+15qysgNbEYm+K7Khi/9YOADmA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WlMwVQm6o+dqFyoMgmqKjZUCOoLbMKmFX+Iif4kCfrfx9iEK/MO57Fu0ok+T5fZ7i
	 9imG9v+HkbpL1iz3H+OoxR3RhL4TcC5P6abiAhUTKqoyFCGXLIBIxfbJCk+poiVH3T
	 M2jjZUf5Fc69hp5x/bsl8Uk3J2RNlJTkTs1DmqnUPOQzhtrU8Ud+Tr6IiewvaAGMFa
	 OkgYTD2Vyobp/bUZ18Se28e+/83GTcQyioqRopg/HBa1TZnd3yqtcYe/yKmFFmCaFo
	 z7HrUDa+aTocPLqtkZtm/2sIibJa1pLlMlxnjnGWa1Y0Vg/sT74jE4Dhimh4xVoVpj
	 ZyF8Ty41UkaTA==
Message-ID: <sashiko-outbox-263335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] i3c: master: Expose GETSTATUS CCC via sysfs
To: "Oleksandr Shulzhenko" <oleksandr.shulzhenko@linux.intel.com>
Cc: linux-i3c@lists.infradead.org, Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261211115602.3334952-3-oleksandr.shulzhenko@linux.intel.com>
References: <20261211115602.3334952-1-oleksandr.shulzhenko@linux.intel.com>
 <20261211115602.3334952-3-oleksandr.shulzhenko@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:05:23 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBpM2M6IHdvcmxkLXJlYWRh
YmxlIHN0YXR1cyBzeXNmcyBhdHRyIGFsbG93cyB1bnByaXZpbGVnZWQKICBHRVRTVEFUVVMgSS9P
Ci0gW01lZGl1bV0gaTNjOiBpM2NfZGV2X2dldHN0YXR1c19sb2NrZWQoKSBvbWl0cyBtYXN0ZXIt
PnNodXR0aW5nX2Rvd24KICBjaGVjawotLQoKY29tbWl0IDMzNWNjNjc4NmQwNzAwZGE4NDFiMDIy
NTRlYTMwODM3ZmNjMWE1ZGUKQXV0aG9yOiBPbGVrc2FuZHIgU2h1bHpoZW5rbyA8b2xla3NhbmRy
LnNodWx6aGVua28udmlrdG9yb3Z5Y2hAaW50ZWwuY29tPgoKaTNjOiBtYXN0ZXI6IEV4cG9zZSBH
RVRTVEFUVVMgQ0NDIHZpYSBzeXNmcwoKVGhpcyBjb21taXQgYWRkcyBhIHJlYWQtb25seSAic3Rh
dHVzIiBzeXNmcyBhdHRyaWJ1dGUgdG8gSTNDIHRhcmdldCBkZXZpY2VzCnRoYXQgaXNzdWVzIGEg
R0VUU1RBVFVTIENDQyBhbmQgcmV0dXJucyB0aGUgMTYtYml0IERldmljZSBTdGF0dXMsIGFsb25n
IHdpdGgKaXRzIEFCSSBkb2N1bWVudGF0aW9uLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9pM2Mv
bWFzdGVyLmMgYi9kcml2ZXJzL2kzYy9tYXN0ZXIuYwo+IGluZGV4IGVjMTcxYzQxZjdmMzEuLjZk
ZGJlYWRkMDM4NDAgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9pM2MvbWFzdGVyLmMKPiArKysgYi9k
cml2ZXJzL2kzYy9tYXN0ZXIuYwo+IEBAIC0zMDQsNiArMzA0LDIxIEBAIHN0YXRpYyBzc2l6ZV90
IG1vZGFsaWFzX3Nob3coc3RydWN0IGRldmljZSAqZGV2LAo+ICB9Cj4gIHN0YXRpYyBERVZJQ0Vf
QVRUUl9STyhtb2RhbGlhcyk7Cj4gIAo+ICtzdGF0aWMgc3NpemVfdCBzdGF0dXNfc2hvdyhzdHJ1
Y3QgZGV2aWNlICpkZXYsCj4gKwkJCSAgIHN0cnVjdCBkZXZpY2VfYXR0cmlidXRlICpkYSwKPiAr
CQkJICAgY2hhciAqYnVmKQo+ICt7Cj4gKwl1MTYgc3RhdHVzOwo+ICsJaW50IHJldDsKPiArCj4g
KwlyZXQgPSBpM2NfZGV2aWNlX2dldHN0YXR1cyhkZXZfdG9faTNjZGV2KGRldiksICZzdGF0dXMp
OwoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiByZWFkaW5nIHRoaXMgYXR0cmlidXRlIGR1cmluZyBz
eXN0ZW0gc2h1dGRvd24gb3Iga2V4ZWMgc3RpbGwgc2VuZCBhCkdFVFNUQVRVUyBDQ0MgdG8gYSBz
aHV0LWRvd24gY29udHJvbGxlcj8KCmRldmljZV9zaHV0ZG93bigpIHJ1bnMgaTNjX21hc3Rlcl9z
aHV0ZG93bigpIGFuZCB0aGVuIHRoZSBwYXJlbnQgY29udHJvbGxlcidzCnNodXRkb3duIGNhbGxi
YWNrIHdpdGhvdXQgcmVtb3ZpbmcgdGFyZ2V0IHN5c2ZzIGF0dHJpYnV0ZXMuICBVbmxpa2UKaTNj
X3NldF9ob3Rqb2luKCkgYW5kIGkzY19tYXN0ZXJfZG9fZGFhX2V4dCgpLCBpM2NfZGV2X2dldHN0
YXR1c19sb2NrZWQoKQpkb2VzIG5vdCBjaGVjayBtYXN0ZXItPnNodXR0aW5nX2Rvd24gdW5kZXIg
dGhlIGJ1cyBsb2NrLgoKQSB1c2Vyc3BhY2UgcmVhZGVyIHBvbGxpbmcgc3RhdHVzIGR1cmluZyBz
aHV0ZG93biBjYW4gdGhlcmVmb3JlIHN1Ym1pdCBhIGxpdmUKdHJhbnNmZXIgYWZ0ZXIgaW50ZXJy
dXB0cyBhcmUgZGlzYWJsZWQgKGFzIGluIGR3X2kzY19zaHV0ZG93bigpKSBvciBQQ0kgYnVzCm1h
c3RlcmluZyBpcyBjbGVhcmVkLiAgQ2hlY2tpbmcgbWFzdGVyLT5zaHV0dGluZ19kb3duIGluCmkz
Y19kZXZfZ2V0c3RhdHVzX2xvY2tlZCgpIGFuZCByZXR1cm5pbmcgLUVOT0RFViB3b3VsZCBwcmV2
ZW50IHRoYXQuCgo+ICsJaWYgKHJldCkKPiArCQlyZXR1cm4gcmV0Owo+ICsKPiArCXJldHVybiBz
eXNmc19lbWl0KGJ1ZiwgIjB4JTA0eFxuIiwgc3RhdHVzKTsKPiArfQo+ICtzdGF0aWMgREVWSUNF
X0FUVFJfUk8oc3RhdHVzKTsKCltTZXZlcml0eTogSGlnaF0KU2hvdWxkIHRoaXMgYXR0cmlidXRl
IHVzZSBERVZJQ0VfQVRUUl9BRE1JTl9STyhzdGF0dXMpIGluc3RlYWQgb2YKREVWSUNFX0FUVFJf
Uk8oc3RhdHVzKT8KClVubGlrZSB0aGUgb3RoZXIgY2FjaGVkIGF0dHJpYnV0ZXMgaW4gaTNjX2Rl
dmljZV9hdHRyc1tdLCByZWFkaW5nIHN0YXR1cwppc3N1ZXMgYSBsaXZlIEdFVFNUQVRVUyBDQ0Mu
ICBQZXIgdGhlIE1JUEkgSTNDIHNwZWMsIEdFVFNUQVRVUyBjbGVhcnMgdGhlCnRhcmdldCdzIGxh
dGNoZWQgUHJvdG9jb2wgRXJyb3IgYml0IChJM0NfQ0NDX1NUQVRVU19QUk9UT0NPTF9FUlJPUiks
IHNvIGFuCnVucHJpdmlsZWdlZCB1c2VyIG9yIHN5c2ZzIHdhbGtlciBjYW4gY2xlYXIgZXJyb3Ig
c3RhdGUgYmVoaW5kIGJvdW5kIGRyaXZlcnMuCgpVbnByaXZpbGVnZWQgcmVhZHMgYWxzbyB3YWtl
IHJ1bnRpbWUtc3VzcGVuZGVkIGNvbnRyb2xsZXJzIHZpYQppM2NfYnVzX3JwbV9nZXQoKSBhbmQg
aG9sZCBidXMtPmxvY2sgYWNyb3NzIHJldHJpZWQgdHJhbnNmZXJzIChhbmQgdGFrZSB0aGUKZXhj
bHVzaXZlIHBhcmVudCBidXMgbWFpbnRlbmFuY2UgbG9jayBpbiBpM2NfaHViX3NlbmRfY2NjX2Nt
ZCgpIGZvcgpodWItYXR0YWNoZWQgdGFyZ2V0cykuCgpEb2N1bWVudGF0aW9uL0FCSS90ZXN0aW5n
L3N5c2ZzLWJ1cy1pM2Mgc2hvdWxkIGFsc28gbm90ZSB0aGF0IHJlYWRpbmcgc3RhdHVzCmNsZWFy
cyB0aGUgdGFyZ2V0J3MgbGF0Y2hlZCBQcm90b2NvbCBFcnJvciBiaXQuCgotLSAKU2FzaGlrbyBB
SSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjExMTE1NjAy
LjMzMzQ5NTItMS1vbGVrc2FuZHIuc2h1bHpoZW5rb0BsaW51eC5pbnRlbC5jb20/cGFydD0yCgot
LSAKbGludXgtaTNjIG1haWxpbmcgbGlzdApsaW51eC1pM2NAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWkzYwo=

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6A2606A33E
	for <linux-i3c@archiver.kernel.org>; Wed,  2 Dec 2026 10:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vDf+E8wH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=CfqnkngS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hd6O8406/5FKnfpYzL2HAGJLNp0MeuRHos0MBAa1yzA=; b=vDf+E8wH38RfzT1+MDoQu7hhnx
	c/EK8KZJVbjM8U63u4QFf/C3zOas5OOkeUzhI1h4jr4tmHincqL4Lskpz7J4l2QyTVF4482PZzRzl
	wKh2X1zOG0S0TCb1napzlPL/goCRNegbE+EG7CA4GR7PnQkrddZX+CgovfdpL/yrPMVd/KePfUVpr
	3TPwh43isd5US4EPCq9OX5mkITtPcjLR11wKdPJzF1H5Zf7O5ucPufH6mAnFU83rsd/51zNsobZqj
	qhWv4B5I+ODMvVqAVOWS1sW0rc+iaoobnwMNtfLCkBXtBG8NRJXMJM3F5iVuoeB80CTobqcTH9ANN
	Aqu0FxDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhTF-0000000B8i7-3sfG;
	Wed, 02 Dec 2026 10:21:53 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhTC-0000000B8hH-3uUq
	for linux-i3c@lists.infradead.org;
	Wed, 02 Dec 2026 10:21:52 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so77821195e9.0
        for <linux-i3c@lists.infradead.org>; Wed, 02 Dec 2026 02:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1796206909; x=1796811709; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsZAqv8++J/gUsHpUybuu45lSpPUaNInQcKwOZnsMEk=;
        b=CfqnkngSaGXI7GF2BMC3LoItQP/g6FNlZV0JEeui4i1kCmKocp2vqUQCf2tvGqoHcF
         4koo8dkTkeyuZ2Mm9hSYYON7CsZ1rntSlsLOyzlm/uAvMNmERViEYlCFkYG8ijdpjuvq
         ztci0/eKzrE8YdTGOgdRHkQ7KmEGtiYS/4xx2smHVnfRPiYXs36WcWaa/5+6NmUio2yr
         iX8nhejy8m1K7T7yv+HvjeAwv9iXgu/kqwYncBb8ckXwXBdpvarhGSr692ZLXqokVeMw
         6kZ+f5cBUIeqiphsKChMfIEHFqPItauWikYEaubjhDJWbZsY9HIZdoNzBJok1Vki5KVc
         O7NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206909; x=1796811709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MsZAqv8++J/gUsHpUybuu45lSpPUaNInQcKwOZnsMEk=;
        b=MLMvXlb2kK4PNQ5QVGrkLtbsh8k+TUdnIsy4RBtgW4fAHZONRgM98+P7y+Indnqr5G
         V/N6To2f0g/R7GoFHHzs/9knGJkO0CDRGJmWvMjAmlxEL0WGHkHokuA/EDGIq9TuXH0W
         sO3ARJemRcf0giCdHUqO4HFLg1TuKvQyhkgAg3m7PYRSt4Dl1Imr0am9YR8aLw/nvE4Y
         nOztQ/f4q/epEqFJAB+gfKbsiBiT823Bb+JF9qV3JRguqmIUHD44Nkczztn9xXsYB505
         WIOcFWPRIIO40g6HDeKVfTNk6p8dkRONwoU+616l0YSwfvhI094riSOsIejGp4WXoTC5
         EH1A==
X-Gm-Message-State: APuU4Z/U6vOr0XtZwEhzRibuUXGgFi70CIimzVoGYDN45WyICo8GCIrd
	6Wi0n2su8J4+X4qIaBn83r9QEv3U7mAfXqr1TAV3GvHkg4uP4H3CQdYYGN4adG0uLU4=
X-Gm-Gg: AZFdTZdnyoD5+Jfa6tJK/CaukUOsgLW8LXwadd8ZfEq/5qzbYRc/JXPOtOfCMl0ybLG
	8oYbk+FlPQQ9oJurujica26eYcQKLw3+wFhOv35w6MvCRxDva5BLmjI0OzNk6O8o3+epiCibu9w
	n7oSWRNQbh4sXt4d8VUnD+SqIvcB+1DVLOu+QagCFB80H0Im9J7zx+VS6A1jvRWfSDlYP35WNaW
	BT66Mwqp4crkU7kVfJD33MngmK/ajyMtnj6z/LV+A3UkuizJL/HBGWZhfos6IQF6zunmsWGvhnL
	xSe06Fvl6g2A31DRn1YV1BQ5iDI+YCb6EeLcnqms644kjVNNQ4LylnezxVKa0YV/Hpvjh0DFQj4
	UippUpScXhyV4+xmIs8vykslWJf4v9JlehzCMoQTqIfNV79irf4rigLNdZ4o8b7EtV62iKYdeYq
	JqYQvIg0KLORh/iGcTY4ke9B1YU3YiVLItEH8dCBF07q2SurUogiU2KwkCYCcH6blVFKbM4FsWY
	q8s5wqejabiSfz0ZitwRoKavF2x2868Uk4cUUVqemHzJbReOZXSFrxUnCkK/pT4EL+1gv8161qw
	FzT++i5PPJwNVXZ1QNlzBFQnVcVqTCTxU9n1oQi3UYshnT2c+Z66O4Ei
X-Received: by 2002:a05:600c:6749:b0:4bb:5d38:259f with SMTP id 5b1f17b1804b1-4bb8881099cmr748768165e9.12.1796206908678;
        Wed, 02 Dec 2026 02:21:48 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.114])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1470472875e9.11.2026.12.02.02.21.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:21:48 -0800 (PST)
Message-ID: <5b0fdcb1-aaf1-4b1a-a774-99fc9d403b5a@tuxon.dev>
Date: Wed, 2 Dec 2026 12:21:46 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/7] i3c: renesas: Fix zero I2C SCL rate on pure I3C
 buses
To: Diogo Ivo <diogo.ivo.sx@renesas.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, stable@vger.kernel.org
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com>
 <20261026-divo-ssgrlpcsrc-2966-i3c-v2-1-2e76b87209bb@renesas.com>
 <bd8014fe-6a77-445d-b73d-e87404638593@tuxon.dev>
 <d132b7e9-ead1-4f6b-a3c2-7240b89156ae@renesas.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <d132b7e9-ead1-4f6b-a3c2-7240b89156ae@renesas.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_022151_019121_323B0515 
X-CRM114-Status: GOOD (  24.41  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksIERpb2dvLAoKT24gMTEvMjcvMjYgMTU6NTEsIERpb2dvIEl2byB3cm90ZToKPiBPbiAxMS8y
Ny8yMDI2IDEwOjEyIEFNLCBjbGF1ZGl1IGJlem5lYSB3cm90ZToKPj4gSGksIERpb2dvLAo+Pgo+
PiBPbiAxMC8yNi8yNiAxMzozNSwgRGlvZ28gSXZvIHdyb3RlOgo+Pj4gT24gYSBwdXJlIEkzQyBi
dXMgdGhlcmUgYXJlIG5vIEkyQyBkZXZpY2VzLCBzbyB0aGUgSTNDIGNvcmUgbGVhdmVzCj4+PiBi
dXMtPnNjbF9yYXRlLmkyYyBhdCB6ZXJvIGlmIGkyYy1zY2wtaHogaXMgbm90IHNwZWNpZmllZCBp
biBEVC4KPj4+IERlcml2aW5nIGkyY190b3RhbF90aWNrcyBmcm9tIHRoYXQgemVybyByYXRlIHBy
b2dyYW1zIGEgemVyby13aWR0aAo+Pj4gb3Blbi1kcmFpbiBTQ0wgaW50byB0aGUgU1REQlIgb3Bl
bi1kcmFpbiBmaWVsZHMsIHdoaWNoIGFyZSBzdGlsbCB1c2VkCj4+PiBpbiBwdXJlIEkzQyBtb2Rl
IGZvciBleGFtcGxlIGluIERBQS4KPj4+Cj4+PiBGYWxsIGJhY2sgdG8gdGhlIDEgTUh6IEZNKyBs
aW1pdCBpbnN0ZWFkLCB0aGUgZmFzdGVzdCByYXRlIGFuIEkyQwo+Pj4gZGV2aWNlIGNvdWxkIGhh
dmUsIHNvIHRoYXQgYSBzYW5lIG9wZW4tZHJhaW4gdGltaW5nIGlzIHByb2dyYW1tZWQuCj4+Pgo+
Pj4gRml4ZXM6IGQwMjgyMTlhOWYxNCAoImkzYzogbWFzdGVyOiBBZGQgYmFzaWMgZHJpdmVyIGZv
ciB0aGUgUmVuZXNhcyBJM0MgCj4+PiBjb250cm9sbGVyIikKPj4+IENjOiBzdGFibGVAdmdlci5r
ZXJuZWwub3JnCj4+PiBSZXZpZXdlZC1ieTogV29sZnJhbSBTYW5nIDx3c2ErcmVuZXNhc0BzYW5n
LWVuZ2luZWVyaW5nLmNvbT4KPj4+IFNpZ25lZC1vZmYtYnk6IERpb2dvIEl2byA8ZGlvZ28uaXZv
LnN4QHJlbmVzYXMuY29tPgo+Pj4gLS0tCj4+PiBDaGFuZ2VzIGluIHYyOgo+Pj4gwqAgLSBTdWJz
dGl0dXRlZCBpZi9lbHNlIHdpdGggdGVybmFyeSBvcGVyYXRvcgo+Pj4gwqAgLSBQaWNrZWQgdXAg
Ui1iIGZyb20gV29sZnJhbSBTYW5nCj4+PiAtLS0KPj4+IMKgIGRyaXZlcnMvaTNjL21hc3Rlci9y
ZW5lc2FzLWkzYy5jIHwgMTAgKysrKysrKysrLQo+Pj4gwqAgMSBmaWxlIGNoYW5nZWQsIDkgaW5z
ZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+Pj4KPj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2kz
Yy9tYXN0ZXIvcmVuZXNhcy1pM2MuYyBiL2RyaXZlcnMvaTNjL21hc3Rlci8gcmVuZXNhcy0gCj4+
PiBpM2MuYwo+Pj4gaW5kZXggOGIyNjRmNzJlNTVjLi43OGQwYTJjNGExOWUgMTAwNjQ0Cj4+PiAt
LS0gYS9kcml2ZXJzL2kzYy9tYXN0ZXIvcmVuZXNhcy1pM2MuYwo+Pj4gKysrIGIvZHJpdmVycy9p
M2MvbWFzdGVyL3JlbmVzYXMtaTNjLmMKPj4+IEBAIC01NzksNyArNTc5LDE1IEBAIHN0YXRpYyBp
bnQgcmVuZXNhc19pM2NfYnVzX2luaXQoc3RydWN0IAo+Pj4gaTNjX21hc3Rlcl9jb250cm9sbGVy
ICptKQo+Pj4gwqDCoMKgwqDCoCBpZiAoIWkzYy0+cmF0ZSkKPj4+IMKgwqDCoMKgwqDCoMKgwqDC
oCByZXR1cm4gLUVJTlZBTDsKPj4+IC3CoMKgwqAgaTJjX3RvdGFsX3RpY2tzID0gRElWX1JPVU5E
X1VQKGkzYy0+cmF0ZSwgYnVzLT5zY2xfcmF0ZS5pMmMpOwo+Pj4gK8KgwqDCoCAvKgo+Pj4gK8Kg
wqDCoMKgICogQSBwdXJlIEkzQyBidXMgaGFzIG5vIEkyQyBkZXZpY2VzLCBzbyB0aGUgSTNDIGNv
cmUgbGVhdmVzCj4+PiArwqDCoMKgwqAgKiBzY2xfcmF0ZS5pMmMgYXQgemVybyBpZiBub3QgZXhw
bGljaXRseSBkZWZpbmVkIGluIERULiBUaGUKPj4+ICvCoMKgwqDCoCAqIG9wZW4tZHJhaW4gU0NM
IGZpZWxkcyBvZiBTVERCUiwgd2hpY2ggYXJlIHVzZWQgZm9yIHRoZSBEQUEKPj4+ICvCoMKgwqDC
oCAqIHBlbmRpbmcgcmVhZCwgYXJlIGRlcml2ZWQgZnJvbSBpdCB0aG91Z2gsIHNvIGZhbGwgYmFj
ayB0bwo+Pj4gK8KgwqDCoMKgICogdGhlIDEgTUh6IEZNKyBsaW1pdCBpbnN0ZWFkIG9mIHByb2dy
YW1taW5nIGEgemVyby13aWR0aCBjbG9jay4KPj4+ICvCoMKgwqDCoCAqLwo+Pj4gK8KgwqDCoCBp
MmNfdG90YWxfdGlja3MgPSBESVZfUk9VTkRfVVAoaTNjLT5yYXRlLAo+Pj4gK8KgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGJ1cy0+c2NsX3JhdGUuaTJjID86IEkz
Q19CVVNfSTJDX0ZNX1BMVVNfU0NMX01BWF9SQVRFKTsKPj4KPj4gVGhlIG1hbnVhbCAoYXQgbGVz
dCB0aGUgUlovRzNTLCBSZXYuMS4zMCkgbWVudGlvbnMgb24gdGhlIGRvY3VtZW50YXRpb24gb2Yg
Cj4+IEJGQ1RMLkZNUEUgYml0Ogo+Pgo+PiBTZXQgdGhpcyBiaXQgdG8gMSB3aGVuIHVzaW5nIHRo
ZSB0cmFuc21pc3Npb24gcmF0ZSB3aXRoaW4gYSByYW5nZSB1cCB0byAxIE1icHMgCj4+IChGYXN0
LW1vZGUgUGx1cyBbRm0rXSkgb2YgdGhlIEkzQy1idXMgc3BlY2lmaWNhdGlvbi4gU2V0IHRoaXMg
Yml0IHRvIDAgd2hlbiAKPj4gdXNpbmcgdGhlIHRyYW5zbWlzc2lvbiByYXRlIGF0IG90aGVyIHJh
dGVzICh1cCB0byAxMDAga2JwcyBbU21dLCB1cCB0byA0MDAga2Jwcwo+PiBbRm1dKS4KPj4KPj4g
SW4gY2FzZSB0aGUgaTJjX3RvdGFsX3RpY2tzID0gSTNDX0JVU19JMkNfRk1fUExVU19TQ0xfTUFY
X1JBVEUgc2hvdWxkIHRoZSAKPj4gQkZDVEwuRk1QRSBiaXQgYWxzbyBiZSBzZXQgZm9yIHRoZSBv
cGVyYXRpb24geW91IG1lbnRpb25lZD8gSWYgc28sIG1heWJlIHNldCAKPj4gdGhlIGRlZmF1bHQg
dG8gSTNDX0JVU19JMkNfRk1fU0NMX01BWF9SQVRFIHRvIGF2b2lkIGFueSBmdXJ0aGVyIGNoYW5n
ZXM/Cj4gCj4gSSBjaGVja2VkIHRoZSBSWi9HM0wgbWFudWFsIFJldiAxLjAwIGFuZCB0aGlzIHNh
bWUgYmxvY2sgYWJvdXQgRk1QRSBpcyB0aGVyZS4gCj4gSG93ZXZlciwgaW4gdGhhdCBjYXNlIHNo
b3VsZG4ndCB0aGlzIGJlIGFwcGxpZWQgdG8gdGhlIHdob2xlIGRyaXZlcj8gRm9yIGV4YW1wbGUg
Cj4gb24gYSBwdXJlIEkzQyBidXMgd2l0aCBhIGJ1cyBzcGVlZCBvZiAxMi41IE1IeiB3aGF0Cj4g
dGhpcyBzZWN0aW9uIHNheXMgaXMgdGhhdCB0aGUgYml0IHNob3VsZCBiZSBlbmFibGVkLiBJIGNo
ZWNrZWQgdGhlIGRyaXZlciBhbmQgCj4gbmVpdGhlciB0aGUgQkZDVEwgcmVnaXN0ZXIgbm9yIHRo
ZSBGTVBFIGJpdCBpbiB0aGUgcmVnaXN0ZXIKPiBhcmUgZGVmaW5lZCwgc28gaWYgSSB1bmRlcnN0
YW5kIHRoaXMgY29ycmVjdGx5IHRoZSBGTVBFIGJpdCBzZWVtcyBsaWtlCj4gc29tZXRoaW5nIHRo
YXQgc2hvdWxkIGJlIGFkZHJlc3NlZCBmb3IgdGhlIGVudGlyZSBkcml2ZXIgb24gYSBzZXBhcmF0
ZQo+IHBhdGNoIGFuZCBoZXJlIHdlIGNhbiBrZWVwIHRoaXMgc3BlZWQsIGJ1dCBwbGVhc2UgY29y
cmVjdCBtZSBpZiBJIGFtIHdyb25nLgpZb3UncmUgcmlnaHQsIGl0IHNob3VsZCBiZSBhcHBsaWVk
IHRvIHRoZSBlbnRpcmUgZHJpdmVyLiBJIG92ZXJsb29rZWQgaXQuIFNvcnJ5IApmb3IgdGhlIG5v
aXNlLgoKUmV2aWV3ZWQtYnk6IENsYXVkaXUgQmV6bmVhIDxjbGF1ZGl1LmJlem5lYS51akBicC5y
ZW5lc2FzLmNvbT4KCgotLSAKbGludXgtaTNjIG1haWxpbmcgbGlzdApsaW51eC1pM2NAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LWkzYwo=

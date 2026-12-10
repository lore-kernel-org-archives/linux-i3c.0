Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894BF606A31D
	for <linux-i3c@archiver.kernel.org>; Thu, 10 Dec 2026 11:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zmBRPLBe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVoPZ/3k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gJNU+8VWElNksMl7esS1TZKAkQEp/uWY62QZmjy0pAc=; b=zmBRPLBekqxeHxUjjVFqSQOpnI
	a0oRLlCAzoJeGE1dSQAqw6LefFZ6CppKAC0D0oA79HD6/pICkOPSiVwyCiTwLrmUDCM9DBucdqDRE
	XuaLnH6p/26PIwEpuY9ZYISAY7KH/JNRlszh1lzli0jKmD+UHF5jYg+OgmEtM18r0pPptyEBdw0vd
	9H0B+EVGTheRBU7p0Ls8v/BFo+fkarlquXxv+Aaihg8anGNa3/aNNGTpLfgSuIBQJBx62/69neuL0
	sVYd7DO/z5yO1ji6OqXq/+7GF3gxNIJq+Ntc7x8Z8JNs+OzzVQG/vUyiJWoBe1s5EAb1v9aPwYiOh
	wShi10Tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcgz-0000000Eqff-14R2;
	Thu, 10 Dec 2026 11:52:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcgx-0000000EqfR-3a8n
	for linux-i3c@lists.infradead.org;
	Thu, 10 Dec 2026 11:52:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9A6054518B;
	Thu, 10 Dec 2026 11:52:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796903527;
	b=LZeg5gYidyTLCcraBVBDWrMKumgzBwMEYKFBBEcUFZwd104U3/LAErsCUtV2TE1JeQqd
	 gXVI6qTzA+zmEw9MHLqTc/O+yNHejBTxEvVlwUu3LAculu1LYAMrhLoRuJtbFHrt1k9IM
	 ZZ4SupaIEwtIC4NmaY0gek3BID2xqiEF/pd+Ds8AwnfoCLkzKENswX6xhggizYWghkejG
	 7wQasMFAZUmF6Zo7lYcmKJXjU92XTWEFCHBbIxOfJAAYZwVuofUoEBDG5E1LHFXCaYK0q
	 lUA0tzl4EMe/3izTvBc2eICiCJTq7v+WAO7VaHMy7HylNCwQtA6eUiCZX0xGUFVMHFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796903527;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=h2jmCEGXf/GUYIRgkdoVljq3izvYDbMOTEljPZv/J1Q=;
	b=P7JKGRqAin7pO0ABjBATLhpE1X0hHKfpc0juK4E6TrAID6uYdVC2A+UbTeL+CV8MsHy8
	 CxJALkYA500wXgM3oj0OVIzeQshe/0//4kxeBSc9nkE1ERew986I9ML5jsBVH+cyPM9w8
	 I1cJqgbdcZntn4nioABsgI/K/mQUbXlUekvmvvf5NDBx2BKvX99vBjaPQ5s5azTkf20io
	 0JwDyaeTa6rkTWiGAXzkxLcHtVUz0nTAtRA4ZUoZ+VDp3YCzVFGeICEkukr1rjBTsMIHa
	 tFMRwMbgu8mItz0osi9GrxUCacuRS+f166QrEXxexhBIg1uxTKVB5+djf51MX5n9hsg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 090D51F0092B;
	Thu, 10 Dec 2026 11:52:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903527;
	bh=h2jmCEGXf/GUYIRgkdoVljq3izvYDbMOTEljPZv/J1Q=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=CVoPZ/3kC3vEf1fcagAkoEuoXoDYi66OO1Yd6B3kOsqdhMp4ButlBGvLrcdQ2VGVK
	 5SPMh98/XEXt0BDOc4Y/XIly9g9OgdjIj9DVopWsf7g/boIMB9sRhfGRTKzbpueLSb
	 u/HRErMe+ylOLh1vcKsiH/CpRB+vg+TG3R2M2nX+syARciD86lM8XQQBvfh3XlszQe
	 HCfXM1Xb8vEJ2C7u//WvNUSPuMbZrca9lg+AUc6c+xHkF46h24llaxFCNzzwmiynUK
	 H9+ksuGmhXIe/45NIPU3XjfNco8kFIx3OmRrudELfvxQpDS4QRtpMbJ/5q/AScKQM+
	 HF5fos8Qs6DfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E71951F87;
	Thu, 10 Dec 2026 11:52:06 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH 0/2] i3c: mipi-i3c-hci: check the response data length in
 PIO mode
Date: Thu, 10 Dec 2026 19:52:05 +0800
Message-Id: <20261210-mipi-i3c-hci-pio-resp-v1-0-cd7b8e818b04@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAGWSGmsC/22MQQrCMBBFr1Jm7UAnxVK9irhI4mhGMA0zKkLp3
 Zvo1uX7vP8WMFZhg2O3gPJbTOZcgXYdxOTzjVEulcH1biRHPT6kCMoQMUXBIjMqW8G9Z+emcBh
 pIqjfonyVz7d7Ov/YXuHO8dlizQjeGIP6HFOb/mebBOu6AT+exwSmAAAA
X-Change-ID: 20261210-mipi-i3c-hci-pio-resp-5ae228b96181
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, linux-i3c@lists.infradead.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796903525; l=688;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=tXZcWcx4d06pPBQyWjmUscAKFBS5/kOueiCo5oh4gzw=;
 b=ftwgNaV6D7oJTnaA3rMvvC7VM1ZxMM73sem+BI8R9K+9YSRhQyfzwV2qem76e62A+MuNV88sg
 R04vi8aUBPdDL+aWHgEz2ELsZeO2TfUx1OJg+2/9jcd8UihSLYNrfrO
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Reply-To: maoyixie.tju@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patch 2 rejects a PIO read response that is longer than the read buffer,
as for a bad TID. Patch 1 first fixes that error path, where
hci_pio_process_cmd() can pass NULL to hci_pio_write_cmd().

I used an LLM to help write the harness and these patches.

---
Maoyi Xie (2):
      i3c: mipi-i3c-hci: stop the PIO command loop after an error
      i3c: mipi-i3c-hci: check the response data length in PIO mode

 drivers/i3c/master/mipi-i3c-hci/pio.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)
---
base-commit: 7e0cef0dcbe0c561f09e8bbb950617ac36fb7dcb
change-id: 20261210-mipi-i3c-hci-pio-resp-5ae228b96181

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

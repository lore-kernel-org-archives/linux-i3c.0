Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79828606A32F
	for <linux-i3c@archiver.kernel.org>; Tue,  1 Dec 2026 09:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S5YLvxAH;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=VpDjwTwj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GL98CCPhi8o8lDptQkN0GQoYjGmonLOMCvtsxyEyddY=; b=S5YLvxAHidKmH6vWkUBsFo3LHR
	UnA8GIvgMeaBpnD8CXChyGWVw4pcmlFnpONymbcOqdwSyT2Kv8A/a15pS5x8iEW/DsaH5AR2bsm2B
	UR4sMrc1XbKgaN7zHegouuQqeSnafkjBE9xl+k9+dNSSn5j8lGF/Fe4Db160ojrqtGX1dEoMwbqAI
	KDuV9eN3dLu0to8zrs7LU0s34k5qdEAIbfYl4Yn6e+bNXflvR5PvLwcBxvt8EdqXQ+JgqiKqrjB1i
	hlffpjrovgm6zM4z+LbxRsz0++49Ngu6gGK256+0sZFuWTGr5Jhx2w7E8JF8B77F8qBwqbY5UU1cf
	e2mrvSng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKYE-00000007GwX-0tXQ;
	Tue, 01 Dec 2026 09:53:30 +0000
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYKY6-00000007GuM-0afU
	for linux-i3c@lists.infradead.org;
	Tue, 01 Dec 2026 09:53:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=w1KQ7NGMrp+Z2Y
	IwDVQzDipascQOhOQ1BIvkaEvhv/s=; b=VpDjwTwj+dPtuVbI4Q0s458W2ZYdQG
	Rjn2F3D/3Eg9/cJoAwPUdHDuHefaqf8SD/cTpig9iy1gvA54zrQKNedv+NHLIRHY
	RGLrgGpqfrb9t1ixA0H2FoZ9oS/ot7EPKDaoQyaCU5F5dP3vnu0g6RWAk57w+4nR
	8LRfHdR3mgS8+KJ9H/P82ZBMmm3SPIPeRd7btBk84CnnNcuCCF5ertVr8vW4iZgf
	D4aPDEa+3DtsVGLovDd4MtV7kBaQ6xtwEF7WrkAlKATTYJ00voFrIy1y49bLo1DZ
	kSYGtJxXVTtawrWkYc8VLgPABqNeIZx4IoKZLcxyVdEcup12BdoDMs9A==
Received: (qmail 218326 invoked from network); 1 Dec 2026 10:53:16 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 1 Dec 2026 10:53:16 +0100
X-UD-Smtp-Session: l3s3148p1@jRHHfo9hXLEujnuD
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-i3c@lists.infradead.org,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Subject: [PATCH 0/2] i3c: renesas: add R-Car Gen5 support
Date: Tue,  1 Dec 2026 10:52:57 +0100
Message-ID: <20261201095257.4446-4-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_015325_148048_8E6567B7 
X-CRM114-Status: UNSURE (   6.23  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Here are the driver changes to make I3C work on R-Car Gen5 based SoCs.
Details can be found in the patch descriptions. A complete branch for
testing on the Ironhide board is here:

git://git.kernel.org/pub/scm/linux/kernel/git/wsa/linux.git renesas/x5h/i3c-experimental

Looking forward to comments!

Happy hacking.


Wolfram Sang (2):
  dt-bindings: i3c: renesas,i3c: add R-Car Gen 5 support
  i3c: renesas: add R-Car Gen5 support

 .../devicetree/bindings/i3c/renesas,i3c.yaml  | 108 ++++++++++++------
 drivers/i3c/master/renesas-i3c.c              |  84 ++++++++++++--
 2 files changed, 147 insertions(+), 45 deletions(-)

-- 
2.53.0


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

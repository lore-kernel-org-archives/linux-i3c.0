Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE71C606A6B5
	for <linux-i3c@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tJKxr5fz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdlQXU0H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iUI93/bEpQlwZ9U7Du5XaB2sRAEjmbR0aP3W+HPMFKY=; b=tJKxr5fzhFwPRC6hREQAfSs3ij
	LfLKhMiw25XIZ/O6gzL4SPgwGsobN1nZv5ObEwnpqzZjLODw5V0HQb0I8nSkjdGbAVNwE2BViVeHg
	GO4cOris5Nd6xr3EzDeQKfpLlqNB6vm1i7VOq60uAGeJmZf9TyxielKCduaboJzIfZQpMCOk74/r8
	r58J//aXdLkxWg+zcpvO1x4vmOS1pyE1obXRLxzNgxsGuUPmYRy45yhjRtmUqyK8FS+xnbI45AesK
	XIUA9lHQwMZbvOGVjnIJKypKA6Ss3PdYXcqOVW/f4YHte/gKK0P+ESda4Ly8TN6VKjQzv08mY+7eS
	0VFBXz8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJT6-00000002mRd-2Cuo;
	Sat, 12 Dec 2026 09:32:40 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJT5-00000002mRN-47j0
	for linux-i3c@lists.infradead.org;
	Sat, 12 Dec 2026 09:32:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6E2D361B48;
	Sat, 12 Dec 2026 09:32:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067959;
	b=Dw5TO4PkXAKShXEQwVfnh6nVnrRpml34AgCFYjdvVsqk60PnO2VzIBU1ERm6bLXr8LTk
	 dGrRwpLAsVjpXi6nBBE0nUqAHXh4ni3aSHwWiB5K4sasNuSR/BlHnVmTyLdUp7ufxOSUr
	 cl2yX3ITYAxvIW9qplwaxbA0+1z01Z8ctIyWz/A9K2wuW6wC9TEiSayvpns3RVzdSuO38
	 P/4aPXdD3VIAheTR80CBn0i7gGSJ92T55SXZiFU1rqd3IftNrHo+mlbtXLqsJZlB9RfsK
	 LM+z6bD4j4X4hRVra/YQhZi2TCL1yAPCCuP/Zogm4Z9FQ6Y2BGveUKXWl7dKAXzhUQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067959;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=sxI5KiSnyOucCIfCaNfBMZfYiaw36stLC0JaGLvuAJg=;
	b=RHDBHnuXePOzZZ5/31chfMhlMVPstEfBEQEPESQw+WYRHkpE46H18s63AE9FAUNJrLi/
	 o3jy8FdIHBWmjQyeTet0LL7lrlckraHmvec8R5tZjUxLr+KI4XyPhfwR6AA+kvmxSReyW
	 PjMj1toPgO5aDSVroHN1ovHy5N0wjhBanu8EGmM1z/MbYpVDdKKcMQK0ZxWkql/M/q2cV
	 xdOu3Qz6iV7i1LjQGPhEbRYKp/boXDiRbbM9fuxI3Z/cGHbRC5WyzbS4GqS0Qx1lEADEg
	 8duGYFX3NnvArFLEot/xAcTYnFqMUzL82N3pk3XDPT+vx51OU+BHbhyZiE4mhLzmkXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 27C2C1F01567;
	Sat, 12 Dec 2026 09:32:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067959;
	bh=sxI5KiSnyOucCIfCaNfBMZfYiaw36stLC0JaGLvuAJg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LdlQXU0HfXg+k+Vk0r92Ka6yz8LkO3ZdbtVkdLwjfWZX4wGcKbADYDwiL3Ree2NAj
	 1tkYyC1RyyfxzGTLLhUspIVK6rbYvxGa0SH1UcswbIfHpwIJxlpf+iWEiUOi6h+kDC
	 Bs9jgh3b+5twy2MlemFUhw5OTXgiVMnWNHhw2FmD5SCyarjDtk7Rv4K0/DiN1ozJd3
	 MDTZTQtVNFbARp73RBLPhywkF89YUJdu6OHQ/B+KDyAz5RCh6RQqWKLgtcxMVFgj+5
	 1ZS26ec+3FId64caVqfSAqyx0owM3rvy4zZMac9zEta5LA/odgfD0FObqg895LWdyL
	 3pAtRLKgPBskQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A772B52D73;
	Sat, 12 Dec 2026 09:32:37 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Subject: [PATCH net 0/4] net: mctp: i3c: fix locking deadlocks and
 device/bus teardown races
Date: Sat, 12 Dec 2026 10:32:34 +0100
Message-Id: <20261212-net-mctp-i3c-v1-0-f91e4d7962de@microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMwQrCMBBEf6XM2QU3Yi3+iniI66grGEuSilD67
 0Y9vmHem1GYnQX7bkbmy4s/UwNddbBbTFeKnxsjrEOvQYMkVnlYHcU3JlQOOxu2vcaIpoyZF3/
 /cge0J47/sUynO61+Q1iWD65JwkJ1AAAA
X-Change-ID: 20261212-net-mctp-i3c-e1e87c8561aa
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Frank Li <Frank.Li@nxp.com>, Leo Yang <leo.yang.sy0@gmail.com>, 
 linux-i3c@lists.infradead.org, Felix Marti <felixmarti@microsoft.com>, 
 Simon Horman <horms@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067956; l=3080;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=TPOpKHscWKv7ZaXsP1ujc3A1dPJ8yKidqad9Y1tAPuk=;
 b=8N3rtSLWPLtBpO9fA+BIZx99aqkqcc4Vk0KVR2sMWwPdlD2X1XdqLxV/fl7whl5Vx/62XnlN4
 MNp9VUfUTOOAYlYzlKWYwctInc1qNISFXSt+KDQ9svbJuuoINcfp2SI
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Reply-To: felixmarti@microsoft.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two AB-BA deadlocks and two device/bus lifecycle bugs
in drivers/net/mctp/mctp-i3c.c:

1. Protect mbus->devs with a per-bus devs_lock mutex (and publish mi
   onto mbus->devs only after mctp_i3c_setup() succeeds) so
   mctp_i3c_lookup() on tx_thread never contends on the global
   busdevs_lock held across unregister_netdev() ->
   kthread_stop(mbus->tx_thread).
2. In mctp_i3c_remove_device(), unlink mi->list under mbus->devs_lock
   and release mi->lock after synchronizing with any in-flight
   tx_thread transfer before calling i3c_device_disable_ibi() and
   i3c_device_free_ibi(), avoiding the mi->lock vs ibi->wq AB-BA
   deadlock while keeping mi->lock serialization in mctp_i3c_read().
3. Acquire busdevs_lock before reading i3cdev_get_drvdata(i3c) in
   mctp_i3c_remove() so a concurrent I3C_NOTIFY_BUS_REMOVE cannot free
   mi between the NULL check and mctp_i3c_remove_device().
4. Make mctp_i3c_bus_free() idempotent and invoke it when
   mctp_register_netdev() fails prior to ndo_uninit so tx_thread is
   stopped and mbus->list is unlinked from busdevs.

Note on cross-tree interaction (I3C maintainers Cc'd):
Patch 2 resolves the mctp-i3c mi->lock self-deadlock; a companion series
submitted to linux-i3c ("i3c: fix IBI slot/workqueue locking, Runtime PM
balance, and unregister races",
https://lore.kernel.org/r/20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com) moves IBI workqueue draining outside
bus->lock and desc->ibi_lock in the I3C core so writer-fair rwsem
contention during DAA cannot stall IBI drain either.

Tooling disclosure (Documentation/process/generated-content.rst):
GitHub Copilot (Claude Opus 5.5) was prompted to audit OpenBMC AST2600
MCTP-over-I3C teardown paths, draft fixes and a loadable mock I3C
controller stress harness, and perform iterative cold code reviews; all
changes were reviewed and validated by the author.

Validation:
- Compile-tested (GCC W=1 per-commit bisect and Clang W=1) and tested
  against net/mctp KUnit tests (CONFIG_MCTP_TEST=y) on net/main.
- Pre-fix cross-bus transmit stall (patch 1) and bus register-rollback
  panic (patch 4) reproduced on an unpatched baseline, and post-fix
  verified across 5 rounds on an integration kernel combining our MCTP
  and I3C series under 2-SMP qemu-system-arm (-M ast2600-evb,
  CONFIG_PROVE_LOCKING=y; no physical I3C hardware attached).

Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
Felix Marti (4):
      net: mctp: i3c: protect per-bus device list with dedicated mutex
      net: mctp: i3c: release mi->lock before draining IBIs on removal
      net: mctp: i3c: serialize mctp_i3c_remove() against bus removal
      net: mctp: i3c: clean up bus resources when netdev register fails

 drivers/net/mctp/mctp-i3c.c | 75 ++++++++++++++++++++++++++-------------------
 1 file changed, 44 insertions(+), 31 deletions(-)
---
base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
change-id: 20261212-net-mctp-i3c-e1e87c8561aa

Best regards,
--  
Felix Marti <felixmarti@microsoft.com>



-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

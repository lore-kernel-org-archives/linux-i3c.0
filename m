Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88231606A68E
	for <linux-i3c@archiver.kernel.org>; Mon, 21 Dec 2026 20:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eWrXlPrR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gsr5UxSO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	Mime-Version:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=UO4y0XdltQ5Nhm4Q5D2RtD7+fNj1G+/NJYrswfQOn8o=; b=eWrXlPrRdGLo3jsyi8pIopXqbF
	9u2SADIVRRlgxQnwVjUd76lTi40t4Zf5vFC7i8ZLB62Mpkpeu56fd90fBAySNvhN9MEFL0CBvaT07
	n0L+cX2afWx+WOKrp3C/3fy7ITTlGKkhy4ThGpzj4fw6NmkqozdnnMqxUL9j78wMx/xIGttsUs4oh
	zHiRkF/VV6A4110yRu/0/CMcJqRAMXshMq58/ZfEmF7FGsVPLVctfzlTocVAJpyo3weOZB3+UQa3I
	pzg3bd1HoEum1uBVCC/qpxB4wj84hJuBP3kO2/3AlTlEpNxGZ2syrDFkrD4TyEppF5TPJLDPaG119
	1YBzTM0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkEq-00000009CqA-1EMp;
	Mon, 21 Dec 2026 20:44:08 +0000
Received: from mail-dl1-x1247.google.com ([2607:f8b0:4864:20::1247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfkEn-00000009CpJ-2EiX
	for linux-i3c@lists.infradead.org;
	Mon, 21 Dec 2026 20:44:06 +0000
Received: by mail-dl1-x1247.google.com with SMTP id a92af1059eb24-1383723dfddso120797c88.0
        for <linux-i3c@lists.infradead.org>; Mon, 21 Dec 2026 12:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797885844; x=1798490644; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KcAJqehj5EfKGeWhEv1B5EwI1xvVTD9gjh2VHai6Rng=;
        b=Gsr5UxSOxx0/zEdZ6Tg6vaWAQP0HgE0W0prD39qPHSz5AAPLL+TFL9Pd7H9RAdl+xB
         jOr4R+ze9F/ZUFZ0Mq45fKsh153oy7v8VDk7fNrfxCGPBjrb0QbWGsNky7XptpdQF9IZ
         Sl0gC0hW0CQmAM10rT1NM+JOOn/sOh3TasWpxngDVTuTyKgNvBHgqBNsRCsyDz0w1UCX
         dgCFnQFZVS4B8lQW9jGqHftQTi6d5X81zWFDQQpyhcOopzr3qESLwQBJfXNwDlqMI9yZ
         m53Eyg0V9Y2Kiqv8RXptRZaRBxFn8jVxEDjbz2SDNRMjwPS5XlbJHCOOtC7hxxwwesWe
         Tr0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885844; x=1798490644;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KcAJqehj5EfKGeWhEv1B5EwI1xvVTD9gjh2VHai6Rng=;
        b=w5zsr/KGeqSMnHhxislaUU85ckowXMsz92qa8eZNC317PS9odRMvLUstFSdnj15Pn4
         w0S2tg0w5KR/kZ8rMZxs6tqZC0CADkuzPjqcHc/xCjgNL2pjCztJi4Vx8cLux7xDJHAL
         KaNy2/NlgF8l60CG49egPyAdE/rC9VHpeHjoflP1eXFJ3k+PplEgS7oaJ2mXOYDM4we8
         Bwgff97NKkAkJ3cnxQaT8OJQEaFkECTYO6gEiSlL/1jn7CNIND5hGKhpHqGq6wJqaXZq
         KavWDajmfJpQ3bcDvxWBDPhv91lKBWUv3zz+pn2RBpDovfruLAvYv8Dh9oLEJiEXlfKU
         6rEg==
X-Forwarded-Encrypted: i=1; AL+hErHBQXh6ndBhqFue/f423WFqqWPFs7lo8MVVQdH61cr8BJIg6/kVbJzQkG0Qpc7XE36bkokZBzACIR8=@lists.infradead.org
X-Gm-Message-State: AB4q+uFbMVQpPQ4VHEXlPvMjHSAyPfs3x28O8CPL6HT0jy4R7ktG2rgH
	SOHfb00AbthUCPsuRe8mB6bLW/hYIq6og7xCkqvLtdsNyb3LQppEYSOxoDPV71uIjXto0e7jy+P
	I31W0soLtsBcThRZNaI4ybvtdrmHMkw==
X-Received: from dlbbu35.prod.google.com ([2002:a05:7022:2223:b0:1c2:9905:496e])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7023:e5a:10b0:1c5:6023:771d with SMTP id a92af1059eb24-1c56042032amr3734321c88.10.1797885843385;
 Mon, 21 Dec 2026 12:44:03 -0800 (PST)
Date: Mon, 21 Dec 2026 20:43:58 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221204400.3701054-1-samagazaryan@google.com>
Subject: [PATCH 0/2] i3c: hub: Fix virtual controller descriptor UAF and NULL derefs
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Lakshay Piplani <lakshay.piplani@nxp.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_124405_603123_60BB1BA7 
X-CRM114-Status: UNSURE (   8.48  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While debugging sysfs crashes on I3C hub virtual controllers during
parent-bus rescans and hub unbind/rebind, I found the same bug in the
upstream generic I3C hub core in drivers/i3c/hub.c.

i3c_hub_master_bus_init() assigns controller->this = hub->hub_dev->desc
directly instead of calling i3c_master_set_info(), and
i3c_hub_master_bus_cleanup() clears controller->this back to NULL. That
leaves controller->bus.cur_master NULL, which causes immediate NULL
pointer dereferences when reading current_master or hotjoin in sysfs. It
also aliases controller->this to a parent-bus descriptor that parent-bus
DAA frees, which causes a use-after-free when reading bcr, dcr, pid,
dynamic_address, or hdrcap, and it exposes a NULL master->this to sysfs
readers during unregister.

Patch 1 brings i3c_hub_master_bus_init() onto the standard
i3c_master_set_info() path used by other I3C controllers, giving each
virtual controller its own descriptor isolated from parent-bus DAA churn
while leaving transfer, CCC, DAA, and IBI forwarding through
hub->hub_dev untouched. It prefers the hub's dynamic address on the
virtual bus while skipping any downstream I3C boardinfo addresses, and
drops i3c_hub_master_bus_cleanup() so the core manages master->this
through i3c_masterdev_release().

Patch 2 hardens current_master_show() and hotjoin_show() against a NULL
i3cbus->cur_master, synchronizes hotjoin_store()'s read of
i3cbus->cur_master under i3c_bus_normaluse_lock(), and requires
master->bus.cur_master to be set alongside master->this after
->bus_init().

Testing:
- Build-tested per commit on arm64 with W=1, sparse, and CONFIG_I3C_HUB=y,
  and checked with kernel-doc and checkpatch --strict.
- Runtime-tested on upstream i3c/next under UML KUnit with CONFIG_KASAN=y
  using a mock parent controller and hub driver calling i3c_hub_init()
  and i3c_master_register() with i3c_hub_master_ops. Without this
  series, reading current_master immediately panics with a NULL
  dereference in current_master_show(), and after a second
  i3c_master_do_daa() on the parent bus, reading bcr triggers a KASAN
  slab-use-after-free in bcr_show() 40 bytes inside a freed kmalloc-256
  i3c_dev_desc. With this series, all 4 test cases pass with zero KASAN
  reports, covering current_master and hotjoin reads, all device
  attribute reads after parent DAA, dedicated descriptor ownership and
  unregister, and Patch 2's cur_master NULL rejection and -ENODEV
  guards.
- The equivalent fix was also verified on hardware with an out-of-tree
  hub driver on an AST2700 BMC across parent-bus DAA rescans and
  unbind/rebind cycles under concurrent sysfs reads.

Since no concrete hub device driver using drivers/i3c/hub.c is in-tree
yet, Lakshay, could you give Patch 1 a test on your NXP hub hardware?

Sam Agazaryan (2):
  i3c: hub: Use i3c_master_set_info() in bus_init
  i3c: master: Guard against NULL cur_master in sysfs

 drivers/i3c/hub.c    | 82 ++++++++++++++++++++++++++++++++++++++------
 drivers/i3c/master.c | 25 ++++++++++----
 2 files changed, 90 insertions(+), 17 deletions(-)


base-commit: 4fdd9e7d00509d3916f005f1d465763627a60ec2
-- 
2.98.0.rc2.307.g244b56dba8-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

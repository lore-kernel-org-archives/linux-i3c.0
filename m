Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1152606A32D
	for <linux-i3c@archiver.kernel.org>; Sun, 13 Dec 2026 02:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jWC5+tWW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VOk32HAX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=lyk3Eci3+8xZCcjxblqDteUtvEuhvl/Ee6jMjT2pGa8=; b=jWC5+tWW6uhovDBuH9DwJWjeoq
	cgbhsIWZsNtFdoiqdutTGpkuHeEtAXYRY1PyEKeKkqxn+c/AUEcQz7siqW645troaf4NmpzsTsPOS
	vBpOEuOXvaJyzvJTQvTJVArGDMp+2GSkeagIDmk1clA1qf5zo8YJLnT072sBCyYgxESs2Rd1OrDRV
	Fwy8TahAu1xO7ZmlU8CLTOYU2xiaOwmnw0bTyXRb+A+klKNKNdgma+RK3u/69Slxtw/lqWB9Hw0mc
	m/6T9tRfQpVss5hOuIwyqNIG4RJ6ZfndSUtuyXRLw8wXAxwVcfWD+i6V8Qa9SsTdN3EOZheYdfFyi
	phKkU69g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcZ87-00000003sfx-34C7;
	Sun, 13 Dec 2026 02:16:03 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcZ85-00000003sfZ-2DEC
	for linux-i3c@lists.infradead.org;
	Sun, 13 Dec 2026 02:16:02 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2973071eec.0
        for <linux-i3c@lists.infradead.org>; Sat, 12 Dec 2026 18:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797128160; x=1797732960; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/+W3PfCNk1JnXGbrDelvVb9Y0+BYEf0fwdLFnLjYCSc=;
        b=VOk32HAX+VDHHK2bxHPGc5eZUrqk2ZCAI8EdIRZhV0AkPDemgmQgvopbgbv4/5rqTU
         MfND0vKXENWL01XYxOCIgpbyWlxpFOD90RD122DzvH/Q1emYntEW0YjLuvg5isYILUXx
         wIvafYVQoj6fMU0YmeZEnaMCjacCQzjBCL0fYbMsipO+y4cwXfjwQAKhfaUEKwgLMk45
         M+NKWAYgipCxAmYvIejBE6UUWDySCNVu0S3aGqtTAfBK0a8KjmrCG3/pTMXR/kXxSN9U
         QJ4UJ6n8fCgUovL0rDAa0fIn4GVr4HypZd7sePTHRoTtHeOnVK4212kAW6q8f3az/J8G
         jIgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128160; x=1797732960;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/+W3PfCNk1JnXGbrDelvVb9Y0+BYEf0fwdLFnLjYCSc=;
        b=lybETso+v9rx8BNw5BDjyd1X4724rWojjy8NnbpgKritsWCA2U+29mXhSe+dQCCpaI
         t5IXWhTByGGsu9qxETaTN1rao8yOhYJd8wjSDoWYM31FRPwO81veAdedXhKCN0u5PMJ6
         iwBhBnsjIwou906+uiPmRJ6q6ZTWKPbKMeSYwdCooD0jBx4qHFdnVw96gDI8Ei5yhVOZ
         pUPU7I+1zmO58MRW5weezEL8+PQ5X41ku8d6evtHsjI0aXn0TdUQR9vweGIUyYOLhUlX
         GgFQHuwQAtI4aPFNmj46HsEN5SXQzORxjy057OAcBuyIDBR/lFe+/Dt7F64sK64Y6YDe
         I0jQ==
X-Forwarded-Encrypted: i=1; AL+hErEN25eOGCwYx5Whtw1XMNqt4BTI3KsZETN36LoUN+sb3NVOzDG2EWg5mf8wLHYfT18avYObtx21Ycg=@lists.infradead.org
X-Gm-Message-State: AB4q+uElQm95yofh+5viy4+P+UCqwfii2Cii3pXD7kR2kqxvC3Zge0rl
	dsYOjX26bJvFC6G22PxeeIb7ZkYE7p/4Wq18eJ+L6VZ9RyprP529PgbhXm5aUgovz9zqo7E13LF
	3DqdIRH+Qchw7ZoMcpV4VsxC5YmrsLw==
X-Received: from dybow9.prod.google.com ([2002:a05:7300:ec09:b0:386:d33:70e9])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:80c7:b0:387:2fe5:907b with SMTP id 5a478bee46e88-389f6411f3dmr3768264eec.21.1797128160156;
 Sat, 12 Dec 2026 18:16:00 -0800 (PST)
Date: Sun, 13 Dec 2026 02:15:58 +0000
In-Reply-To: <20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261213021558.3413924-1-samagazaryan@google.com>
Subject: Re: [PATCH 0/4] i3c: fix IBI slot/workqueue locking, Runtime PM
 balance, and unregister races
From: Sam Agazaryan <samagazaryan@google.com>
To: Felix Marti <felixmarti@microsoft.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Boris Brezillon <bbrezillon@kernel.org>, 
	Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Matt Johnston <matt@codeconstruct.com.au>, Bart Van Assche <bvanassche@acm.org>, 
	linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_181601_569512_ED8EC5B4 
X-CRM114-Status: UNSURE (   5.43  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Felix,

Just a heads-up that parts of patches 1/4 and 3/4 overlap with an IBI
teardown series I currently have in review (v2 [1]):

- Patch 3/4 of my series keeps the generic IBI slot pool alive until
  its last in-use slot returns (avoiding a second slot pool and payload
  copy) and has a Reviewed-by from Frank.
- Patch 4/4 preserves olddev->ibi and its ordered workqueue across
  duplicate-PID DAA re-add.

Your series also tackles separate issues mine leaves out: Runtime PM
refcount balance (2/4), draining IBI workqueues outside bus.lock and
ibi_lock on disable/free (3/4), and unregister serialization (4/4).

Flagging this early so we and the maintainers can coordinate sequencing
instead of duplicating review.

Thanks,
Sam

[1] https://lore.kernel.org/all/20261205065552.2594113-1-samagazaryan@google.com/

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

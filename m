Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4CF606A68F
	for <linux-i3c@archiver.kernel.org>; Tue,  8 Dec 2026 00:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f8Es97Bu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jhGHTvd6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=o/axetsF0DRsNgJ70+GikF+7RH9zr0qUKJZ0C2ejzaQ=; b=f8Es97BuICvK/S6bLPy8p5YfPU
	jmB/8UN2vaiU6TCMFhiXXtgkc5B5aRaBXZ7QjekjbOjx3dnfbLe59ZIu17lh4vtf+s7mfofppGnJm
	NABdA0shNlke/Gqy2LiT1k/X0lQCNAiv9KNOlEykIMVSWHdfYuO5rVdiokBS/VckoXc7JxP0ZG6cb
	51tjTwqpAIMO0MZvH+rde+8Ut8KQPWlZgK8n6jbxhJt/ZnTkh+6Ly5943IgCxgIcCmQsHwP6mH8qA
	3bQcLW9QAiDuS3gxeABkgCO49OTY+CX43Jex99jFW9fAnWxR+m/BVuPdNS4mzRBU7NRY8RBk0WnV9
	EQnbwy+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj3f-00000007oq6-0ftD;
	Tue, 08 Dec 2026 00:27:51 +0000
Received: from mail-dy1-x1348.google.com ([2607:f8b0:4864:20::1348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj3c-00000007ooO-3aYM
	for linux-i3c@lists.infradead.org;
	Tue, 08 Dec 2026 00:27:50 +0000
Received: by mail-dy1-x1348.google.com with SMTP id 5a478bee46e88-386c3309469so409897eec.0
        for <linux-i3c@lists.infradead.org>; Mon, 07 Dec 2026 16:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796689667; x=1797294467; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0iEwl/cWIQgOOJ2G+FZoDl56Ic6Rf+asp1CKBbZXEmU=;
        b=jhGHTvd6Rk1vgA7JHuaIkRRDTaNIstNNIOj9b49vktcf9uviKl2LNMR1B4OK2dWWzi
         Yt+Or578/cl8eic+F8I4iQVRHMX+kDADyHjN8ZUprKRMfq6QzupSKtw6e8wm+uGkNF9f
         r2VAG5/cxxYV7kvnbpvAkh+oaKxTzm8Epwpq6Awnl3ngtEFCDiAcA0UZwiw+fnnrD9f1
         7o5wRr6uk6xkzgqigD+QvRDCWqOQF47lcvBmGCAtzqud3A+0U4in9sErVYMsvb/oirDt
         LsjvAAm9s620QLxNWkUKGtCGoFI8nGHa0eSNNJBrN75jt0cmrHSv5jOtoknNtW5V3+kX
         TnHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689667; x=1797294467;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0iEwl/cWIQgOOJ2G+FZoDl56Ic6Rf+asp1CKBbZXEmU=;
        b=WmLGx+U+YPHRU/G2UMWcwaZ49spq4NwIAfY+kdleH3fUbmJBOvr1Q1vpq921yP+CYF
         x0I8gpAS20KWt52Zppt2vGVEJE7od8c4dOQHZ04pDf4zXCrBPB5rHEW6uG9XoZYvgqzd
         2/sAtWtoFHdAF5TfeQEBB5DQUL47qTEbyerMDhvUXErqiGjkmpmlIExbSR6lBQLlbDVu
         LSsa4XQXLG+RCzYyZ0Am+jgd5RTwgyhzCZNh/MulDjbPaeRj/niMmPrc1z78XC4QPB11
         LSQg6mRccfcJbUftm1VyqMO9Wgrvc9qfCdUNdeu/ZOuYy+ZBsy3QBBNkFYnONKvxCY9m
         MiBA==
X-Forwarded-Encrypted: i=1; AL+hErHjDDuuAOhEYDMy/E1Irl3w9Yxv+SZkQaRS/w+fD1ejmfyLoHjpj4AbTmTaDov2P+gauG46xbrRHlM=@lists.infradead.org
X-Gm-Message-State: AB4q+uFBRW+t1CWBTUd+oKImk4z5AI8gnZYdhZnEj2ixSZ4QJUv6UvNG
	qHgCvJdZPSdKzUsuh+JBwqvhVRScWNwY9uIW38t9K+kkooL4kz9EB6LKLbH3Pp8W0RN7V/hxw/q
	M5bGwrl2D7pep7corh1NEMiqT9FkjWQ==
X-Received: from dydd11.prod.google.com ([2002:a05:693c:61cb:b0:36a:209:2e4])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:da85:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38751fc3beamr12710468eec.4.1796689667074;
 Mon, 07 Dec 2026 16:27:47 -0800 (PST)
Date: Tue,  8 Dec 2026 00:27:03 +0000
In-Reply-To: <20261208002704.2542659-1-samagazaryan@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208002704.2542659-1-samagazaryan@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208002704.2542659-4-samagazaryan@google.com>
Subject: [PATCH v6 3/4] docs: userspace-api: i3c: document the i3cdev interface
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Sam Agazaryan <samagazaryan@google.com>, Frank Li <Frank.Li@nxp.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>, Jonathan Cameron <jic23@kernel.org>, 
	Asutosh Pathak <asutosh.pathak@linux.intel.com>, Vitor Soares <vitor.soares@toradex.com>, 
	Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>, 
	Bart Van Assche <bvanassche@acm.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Jorge Marques <jorge.marques@analog.com>, 
	"=?UTF-8?q?Przemys=C5=82aw=20Gaj?=" <pgaj@cadence.com>, Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, netdev@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_162748_909878_812C1674 
X-CRM114-Status: GOOD (  37.95  )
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
X-Spam-Status: No, score=-22.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the character device interface that i3cdev provides: which
targets it binds to, how its device nodes are named, read() and write(),
the I3C_IOC_GET_CAPS and I3C_IOC_XFER ioctls and their limits, the
errors they return, and an example program.

Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---
 Documentation/userspace-api/i3c/i3cdev.rst | 257 +++++++++++++++++++++
 Documentation/userspace-api/i3c/index.rst  |  10 +
 Documentation/userspace-api/index.rst      |   1 +
 MAINTAINERS                                |   1 +
 4 files changed, 269 insertions(+)
 create mode 100644 Documentation/userspace-api/i3c/i3cdev.rst
 create mode 100644 Documentation/userspace-api/i3c/index.rst

diff --git a/Documentation/userspace-api/i3c/i3cdev.rst b/Documentation/userspace-api/i3c/i3cdev.rst
new file mode 100644
index 000000000000..33abd0e0f150
--- /dev/null
+++ b/Documentation/userspace-api/i3c/i3cdev.rst
@@ -0,0 +1,257 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+====================
+I3C device interface
+====================
+
+The i3cdev driver (``CONFIG_I3CDEV``) gives userspace access to selected
+I3C targets through character devices, so that a userspace program can
+talk to a target that has no kernel driver of its own.
+
+Which targets are exposed
+=========================
+
+i3cdev is a regular I3C device driver. It binds only to targets that match
+its ID table, which currently covers OCP Secure Firmware Recovery targets
+(DCR 0xBD). A target that matches no entry, or that is bound to another
+driver, is not exposed. The I3C controller, CCCs and dynamic address
+assignment are never exposed.
+
+Device nodes
+============
+
+Each bound target gets a character device named after the target's device
+in sysfs::
+
+  /dev/bus/i3c/<bus>-<pid>
+
+where ``<bus>`` is the bus number and ``<pid>`` is the target's 48-bit
+Provisioned ID in hexadecimal, for example ``/dev/bus/i3c/0-4cc00000001``.
+The device belongs to the ``i3cdev`` class, so udev rules can match on
+``SUBSYSTEM=="i3cdev"`` to set permissions.
+
+If the target goes away while the node is open, further calls on it fail
+with ``ENODEV``.
+
+read() and write()
+==================
+
+``read()`` and ``write()`` each perform a single private SDR transfer to the
+target. A call with a count of zero returns 0 without a transfer. Transfers
+have no file position, so ``pread()`` and ``pwrite()`` fail with ``ESPIPE``.
+
+``read()`` transfers at most 65535 bytes and asks for at most
+``max_read_len`` bytes, so a larger buffer is not an error. It returns the
+number of bytes the target actually sent, which can be fewer than requested.
+
+``write()`` fails with ``EMSGSIZE`` if the data is longer than 65535 bytes
+or longer than ``max_write_len``, rather than send a truncated message.
+Both limits are described below.
+
+ioctl() commands
+================
+
+The commands and structures are defined in ``<linux/i3c/i3cdev.h>``.
+
+I3C_IOC_GET_CAPS
+----------------
+
+Reports what the interface supports for this target::
+
+  struct i3c_ioc_caps caps = { .size = sizeof(caps) };
+
+  ioctl(fd, I3C_IOC_GET_CAPS, &caps);
+
+Before the call, set ``size`` to the size of ``struct i3c_ioc_caps`` as the
+program knows it. Values smaller than ``I3C_IOC_CAPS_SIZE_VER0`` fail with
+``EINVAL``, and values larger than the page size fail with ``E2BIG``. The
+kernel fills in at most ``size`` bytes, zeroes any trailing bytes it does not
+know about, and sets ``size`` to the number of bytes it filled in. This lets
+new fields be appended to the structure later.
+
+``xfer_modes``
+  Bit N is set if ``I3C_IOC_XFER`` can use transfer mode N
+  (``enum i3c_xfer_mode``) with this target. ``1U << I3C_SDR`` is always set.
+  An HDR mode is set only if the target and its controller both support it
+  and the bus configuration allows it.
+
+``features``
+  Bitmask of ``I3C_CAP_*`` values. ``I3C_CAP_XFER`` means ``I3C_IOC_XFER``
+  is supported.
+
+``max_xfers``
+  Maximum number of transfers in one ``I3C_IOC_XFER`` call.
+
+``max_total_len``
+  Maximum total length, in bytes, of the data buffers of all transfers in
+  one ``I3C_IOC_XFER`` call.
+
+``max_write_len``
+  Maximum length, in bytes, of one SDR write: the smaller of the target's
+  maximum write length (MWL) and the controller's limit, or 0 if neither
+  reports one. Longer SDR writes fail with ``EMSGSIZE``.
+
+``max_read_len``
+  Maximum length, in bytes, of one SDR read: the smaller of the target's
+  maximum read length (MRL) and the controller's limit, or 0 if neither
+  reports one. Longer SDR reads in ``I3C_IOC_XFER`` fail with ``EMSGSIZE``,
+  and ``read()`` asks for at most this many bytes. The target may still end
+  a read early, so check ``actual_len``.
+
+``max_write_len`` and ``max_read_len`` apply to each transfer on its own, and
+a value of 0 means no such limit is enforced. A controller may not be able to
+handle several transfers in one ``I3C_IOC_XFER`` call even if each of them
+fits, in which case it fails the call.
+
+I3C_IOC_XFER(N)
+---------------
+
+Performs ``N`` transfers to the target as one sequence. In SDR mode there is
+a repeated START between transfers and a STOP after the last one. For
+example, a program can write a register address and then read the register
+without releasing the bus::
+
+  struct i3c_ioc_xfer xfers[N];
+
+  ioctl(fd, I3C_IOC_XFER(N), xfers);
+
+One call can carry at most ``max_xfers`` transfers and at most
+``max_total_len`` bytes of data in total, as reported by
+``I3C_IOC_GET_CAPS``. More transfers fail with ``EINVAL``, and more data
+fails with ``EMSGSIZE``. In SDR mode, writes longer than ``max_write_len``
+and reads longer than ``max_read_len`` also fail with ``EMSGSIZE``.
+
+Each element of ``xfers`` describes one transfer:
+
+``data``
+  Pointer to the transmit or receive buffer, cast to ``__u64``.
+
+``len``
+  Length of the buffer, in bytes. Must not be zero.
+
+``actual_len``
+  Set by the kernel after a read to the number of bytes actually received.
+
+``direction``
+  In SDR mode, ``I3C_DEV_DIR_WRITE`` or ``I3C_DEV_DIR_READ``.
+
+``cmd``
+  In HDR modes, the command code: ``0x00`` to ``0x7f`` for a write and
+  ``0x80`` to ``0xff`` for a read. Shares storage with ``direction``.
+
+``mode``
+  The transfer mode, one of ``enum i3c_xfer_mode``. All transfers in one
+  call must use the same mode.
+
+``pad``
+  Reserved, must be zero.
+
+Return values
+=============
+
+On success, ``read()`` and ``write()`` return the number of bytes
+transferred and the ioctl commands return 0. On failure, they return -1 and
+set ``errno``:
+
+``EINVAL``
+  Invalid arguments, for example an unknown or mixed transfer mode, a zero
+  length, an invalid direction, non-zero ``pad``, more than ``max_xfers``
+  transfers or a ``size`` that is too small.
+
+``EMSGSIZE``
+  The transfers in one call carry more than ``max_total_len`` bytes in
+  total, an SDR write is longer than ``max_write_len``, an SDR read in
+  ``I3C_IOC_XFER`` is longer than ``max_read_len``, or ``write()`` was given
+  more than 65535 bytes.
+
+``E2BIG``
+  The ``size`` passed to ``I3C_IOC_GET_CAPS`` is too large.
+
+``EOPNOTSUPP``
+  The requested HDR mode is not set in ``xfer_modes``, or the controller
+  cannot handle that many transfers, or that much data, in one call.
+
+``ENODEV``
+  The target is gone.
+
+``EFAULT``
+  A userspace pointer is invalid.
+
+``ENOMEM``
+  Out of memory.
+
+``EIO``, ``ETIMEDOUT``
+  The transfer failed on the bus, for example because the target did not
+  acknowledge it.
+
+``ENOTTY``
+  Unknown ioctl command.
+
+``ESPIPE``
+  ``pread()`` or ``pwrite()`` was used.
+
+Other errors reported by the controller driver are passed through, for
+example ``ENXIO`` when a target does not acknowledge its address on some
+controllers.
+
+Example
+=======
+
+Write a one-byte register address to a target, then read two bytes back::
+
+  #include <fcntl.h>
+  #include <stdint.h>
+  #include <stdio.h>
+  #include <sys/ioctl.h>
+  #include <unistd.h>
+  #include <linux/i3c/i3cdev.h>
+
+  int main(void)
+  {
+          uint8_t reg = 0x10, val[2];
+          struct i3c_ioc_xfer xfers[2] = {
+                  {
+                          .data = (uintptr_t)&reg,
+                          .len = sizeof(reg),
+                          .direction = I3C_DEV_DIR_WRITE,
+                          .mode = I3C_SDR,
+                  },
+                  {
+                          .data = (uintptr_t)val,
+                          .len = sizeof(val),
+                          .direction = I3C_DEV_DIR_READ,
+                          .mode = I3C_SDR,
+                  },
+          };
+          unsigned int i;
+          int fd;
+
+          fd = open("/dev/bus/i3c/0-4cc00000001", O_RDWR);
+          if (fd < 0) {
+                  perror("open");
+                  return 1;
+          }
+
+          if (ioctl(fd, I3C_IOC_XFER(2), xfers) < 0) {
+                  perror("I3C_IOC_XFER");
+                  close(fd);
+                  return 1;
+          }
+
+          /* The target may end the read early */
+          printf("read %u bytes:", xfers[1].actual_len);
+          for (i = 0; i < xfers[1].actual_len; i++)
+                  printf(" %02x", val[i]);
+          printf("\n");
+          close(fd);
+          return 0;
+  }
+
+Sharing a target
+================
+
+Several processes can open the same node. Each ``I3C_IOC_XFER`` call runs as
+one sequence on the bus, but separate calls are not atomic with respect to
+each other. Programs that share a target and depend on state kept in it
+between calls must coordinate, for example with ``flock(2)`` on the device
+node.
diff --git a/Documentation/userspace-api/i3c/index.rst b/Documentation/userspace-api/i3c/index.rst
new file mode 100644
index 000000000000..22bf6e717e31
--- /dev/null
+++ b/Documentation/userspace-api/i3c/index.rst
@@ -0,0 +1,10 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+===
+I3C
+===
+
+.. toctree::
+   :maxdepth: 1
+
+   i3cdev
diff --git a/Documentation/userspace-api/index.rst b/Documentation/userspace-api/index.rst
index a68b1bea57a8..eae4c3ac84ea 100644
--- a/Documentation/userspace-api/index.rst
+++ b/Documentation/userspace-api/index.rst
@@ -49,6 +49,7 @@ Devices and I/O
    dma-buf-alloc-exchange
    fwctl/index
    gpio/index
+   i3c/index
    iommufd
    media/index
    dcdbas
diff --git a/MAINTAINERS b/MAINTAINERS
index 536606d75df8..7eb9d7cd86d5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12721,6 +12721,7 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/i3c/linux.git
 F:	Documentation/ABI/testing/sysfs-bus-i3c
 F:	Documentation/devicetree/bindings/i3c/
 F:	Documentation/driver-api/i3c
+F:	Documentation/userspace-api/i3c/
 F:	drivers/i3c/
 F:	include/dt-bindings/i3c/
 F:	include/linux/i3c/
-- 
2.56.1.987.g2ec0ab4260-goog


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

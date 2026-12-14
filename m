Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD38606E7DB
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 14:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lotttLKf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZCFVZ0Nu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GVwjNIbL63dLDb/tEUMzIR7a0xM8JIqrIbtKQd9J4vQ=; b=lotttLKfBZeazGh1IuN3+qPNUL
	Orz+duZKaWgCHW1zzD6Y+NV2q+1Df5d3SR0+hPNYB0abQQV4i8ncLaMFTPjEcYgNxP6LAIE2hbmtK
	tyQMxLlKQ/8KRMUt76vYgSNGw2TcwETU0MPvlmH3IX+p+ONjrnz6AUjFJypEJJMa4csPga5+OjLdB
	jYniiiiZ+JBoDZtVhgfBmJakt8KM2oawRxkmOPJyOEfXxmO7q6l2rL7qjILnGDXjm99ZTmWUxc9uk
	YdcLwYGHG9gxHumAknYEcOtodSeFLsgeB8ZoJpk6i7i4JXjbhGaLjV2wvaMY3GdjI77M2iKZXHEGm
	M+lyH1PQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Ly-00000007sgF-13UW;
	Mon, 14 Dec 2026 14:48:38 +0000
Received: from mgamail.intel.com ([198.175.65.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Lu-00000007seO-46Jo
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 14:48:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797259715; x=1828795715;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=u4TZ7XAtJa5PhRaFF77/hZoMQrMHqxpbSkcb7rwFAeE=;
  b=ZCFVZ0NuZr8QhHJSJn7By5SnUMCanF9E+QzpeR8gh/RZTAM1pwroCGwv
   SsahRSctg8H7VSmlC7RFDBfjsO9g+DDFRbHm7piHQhoGAhwPFMYEN/gNW
   WV3Jb+7W4PHBLfz/BS9z3mNfsM76xQzDX2l0asjSGhDQqDZtNGrJZ05mu
   3XO33tWiIUzl2Bd3B2g13D4eKYud8xvL51g6y7JBVGHcsrr9C6zxGFZlJ
   aqgd6OSKmzau6DRc/HLEbl7iOgwcQPwuLbfoETW0n0tZE4hEi3fqKmrVw
   NlldYDoKd3uo45OHDYEkyPOlD75J7GzlQd9Gk7JAzyw8do4OAuktfxA+Q
   g==;
X-CSE-ConnectionGUID: qhfpnyinQSazb3fm+P6mvg==
X-CSE-MsgGUID: w+SaIGjtSYKONQRuhdzP2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6300508"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6300508"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:48:34 -0800
X-CSE-ConnectionGUID: awdrYfBbSNWDD4H2pWg7OA==
X-CSE-MsgGUID: 3hvPBqZXReevayk0+sllgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16572877"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:48:34 -0800
Received: from [10.246.17.17] (unknown [10.246.17.17])
	by linux.intel.com (Postfix) with ESMTP id 5711E20B8DD7;
	Mon, 14 Dec 2026 06:48:31 -0800 (PST)
Message-ID: <db672f43-9af9-448d-a2a2-8667bc57d107@linux.intel.com>
Date: Mon, 14 Dec 2026 15:48:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] i3c: master: Expose GETSTATUS CCC via sysfs
To: Greg KH <greg@kroah.com>
Cc: alexandre.belloni@bootlin.com, Frank.Li@nxp.com,
 linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-api@vger.kernel.org, dawid.glazik@linux.intel.com,
 maciej.lawniczak@intel.com, iwona.winiarska@intel.com,
 Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>
References: <20261211115602.3334952-1-oleksandr.shulzhenko@linux.intel.com>
 <20261211115602.3334952-3-oleksandr.shulzhenko@linux.intel.com>
 <2026121133-dioxide-endocrine-b9b8@gregkh>
Content-Language: en-US
From: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>
In-Reply-To: <2026121133-dioxide-endocrine-b9b8@gregkh>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_064835_102107_1E2B2C03 
X-CRM114-Status: GOOD (  32.17  )
X-Spam-Score: -5.8 (-----)
X-BeenThere: linux-i3c@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-i3c.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-i3c/>
List-Post: <mailto:linux-i3c@lists.infradead.org>
List-Help: <mailto:linux-i3c-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-i3c>,
 <mailto:linux-i3c-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-i3c" <linux-i3c-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 1:46 PM, Greg KH wrote:
> On Fri, Dec 11, 2026 at 12:56:02PM +0100, Oleksandr Shulzhenko wrote:
>> From: Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>
>>
>> Userspace may need to know whether a target device is still available
>> on the bus. Add a read-only "status" attribute to I3C target devices,
>> which sends a GETSTATUS CCC to the device and reports the returned
>> Device Status. The read fails if a response to the CCC could not be
>> obtained.
>>
>> Signed-off-by: Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>
>> ---
>>   Documentation/ABI/testing/sysfs-bus-i3c | 18 ++++++++++++++++++
>>   drivers/i3c/master.c                    | 16 ++++++++++++++++
>>   2 files changed, 34 insertions(+)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-bus-i3c b/Documentation/ABI/testing/sysfs-bus-i3c
>> index 19f5cf8b1b11..90ef1fe4a6cf 100644
>> --- a/Documentation/ABI/testing/sysfs-bus-i3c
>> +++ b/Documentation/ABI/testing/sysfs-bus-i3c
>> @@ -155,6 +155,24 @@ Description:
>>   		See the I3C specification for more details about these HDR
>>   		modes.
>>   
>> +What:		/sys/bus/i3c/devices/i3c-<bus-id>/<bus-id>-<device-pid>/status
>> +KernelVersion:  7.4
> 
> Obviously this can't go into 7.4.
> 

acked, thanks. Hope we can make it to 7.5.

>> +Contact:	linux-i3c@vger.kernel.org
>> +Description:
>> +		Read-only attribute that exposes the Device Status of device
>> +		<bus-id>-<device-pid>. Each read sends a GETSTATUS (Get Device
>> +		Status) Common Command Code (CCC) to the device and returns the
>> +		16-bit Device Status it replied with, as a hexadecimal value.
>> +		The value is not cached, and the read fails if a response to
>> +		the CCC could not be obtained.
>> +
>> +		The Device Status reports the pending interrupt, protocol
>> +		error, activity mode and vendor reserved fields. See the I3C
>> +		specification for more details.
>> +
>> +		This is useful for checking whether a device is still present
>> +		and responding on the bus.
> 
> If a device is not present or responding on the bus, why does it show up
> at all in the system here?  Shouldn't it be marked "gone" and removed
> from the device tree?
> 

Since all I3C devices are supposed to support Dynamic Address 
Assignment, by default, they do not have to be described in the device tree.
A device shows up in the system being discovered earlier, through DAA or 
Hot-Join. I3C subsystem has no way for a target to tell the controller 
that it is leaving the bus. Even if it had - the target may still 
disappear silently, while a master is still present (i.e. an I3C target 
is hosted on some other device which has been powered off).

> And does this have side-affects for when it is run?  Will it disturb
> normal device operation if a driver is trying to use it for something
> else?
> 
> thanks,
> 
> greg k-h

It is sent as a separate frame, like any other CCC or private transfer 
(for which there are also userspace interfaces), so it does not disturb 
normal device driver operation.

There is one side effect on the target, which I missed: according to the
MIPI I3C specification, the Protocol Error bit is cleared each time the
controller reads the status. No in-tree driver uses that bit today, but
a future one could, and a read from userspace would then hide the error
from it.

The sashiko review suggested making the attribute root-only - thus it is 
executed under the same rights as a write attribute (which might be more 
harmful then the error bit clean-up), but I would like to hear reviewers 
opinions first.
Thanks.


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

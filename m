Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBB6606A31D
	for <linux-i3c@archiver.kernel.org>; Mon, 14 Dec 2026 14:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K6tzQQ9U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h418JrHx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6DWUAuDOOV+AttxhP+6cuWrYTZCK6a0QyTWaXR6ROhs=; b=K6tzQQ9U8mCaphAR1vVLI5CGP9
	aTHsBbH6WeCLM1We1bp5/M12Me0AxKhinXe7JzNHRchDXpzwXVOv0gDX3z6DHByC9m+4Nd+8252Iy
	sYE7+0FS6oTcta0GY0HA8F6o/XnGd1KFJQI5ho9zb9lAtEuYNc1vcbl7YbHNZhuO58BZbik5TJp+V
	ozzsVibtCYriG4G87Q5bzvKU/b1xZw82fFafsSDMPdcJo6S36tUNeDrsis8EMqZ5wQ+V/pHftaTkP
	PLpeN410Ets3WrycrGUDuqA7Kkqs+fwvWjS598DAe/Fv7rtjAK56qfKkPFt367uP/oy2B94pWDOdk
	wYZCsjag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6uO-00000007oJe-3Pts;
	Mon, 14 Dec 2026 14:20:08 +0000
Received: from mgamail.intel.com ([192.198.163.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6uM-00000007oJ0-0wQ7
	for linux-i3c@lists.infradead.org;
	Mon, 14 Dec 2026 14:20:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797258006; x=1828794006;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=/jkwtaStF0CZKwMcNWXC7oMKS1MH+kZk+sOHguhEc6Y=;
  b=h418JrHxmnr5j+dcIyoK2cObjHlRPnrBcFg0UCFB5sml5xCgMa/ZYMvs
   hzypsHnRLWo8LUpINSJfVBA4wxHSo7Gl0EuGSaFPo6Sskk8JSIoj34xmE
   1yOXJPRn5DCau2sZzzhw2MCxehQogrHR4KtcIS/K5xNOjzFicgST58cbN
   CJ0lngHEwuYU9gSiaJbsLvu+8ass0Mvq//Mwqd/zMKjpEMkK8Cap8rBJU
   90DnLbBofWumJtPeY7e5phvJ2aoyWLMk+igsbAfbVfa+16BJu3IXcLF22
   j7qwKO4o1KdSKffc6io/BPtwFUujmTb/1yFdJWgWNzL9hlJBaKKBpo9up
   Q==;
X-CSE-ConnectionGUID: GiNkq0X3T7OvhyhqwMQ5TA==
X-CSE-MsgGUID: 07E1/XJVREOkWYq/c4G2gw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6263687"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6263687"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:20:04 -0800
X-CSE-ConnectionGUID: wg9yevBiRjyKnmuL/SCtgw==
X-CSE-MsgGUID: Z0Wp882qSV6THQNgd+ArRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18382383"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:20:05 -0800
Received: from [10.246.17.17] (unknown [10.246.17.17])
	by linux.intel.com (Postfix) with ESMTP id 0D6E320B8CD1;
	Mon, 14 Dec 2026 06:20:02 -0800 (PST)
Message-ID: <018e315f-18e7-4bb6-a3fe-831fdac61fb5@linux.intel.com>
Date: Mon, 14 Dec 2026 15:20:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] i3c: master: Expose GETSTATUS CCC via sysfs
To: sashiko-reviews@lists.linux.dev
Cc: linux-i3c@lists.infradead.org, Frank.Li@kernel.org,
 Alexandre Belloni <alexandre.belloni@bootlin.com>
References: <20261211115602.3334952-1-oleksandr.shulzhenko@linux.intel.com>
 <20261211115602.3334952-3-oleksandr.shulzhenko@linux.intel.com>
 <sashiko-outbox-263335@kernel.org>
Content-Language: en-US
From: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>
In-Reply-To: <sashiko-outbox-263335@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_062006_307163_857AD7C9 
X-CRM114-Status: GOOD (  21.34  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 1:05 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] i3c: world-readable status sysfs attr allows unprivileged
>    GETSTATUS I/O
> - [Medium] i3c: i3c_dev_getstatus_locked() omits master->shutting_down
>    check
> --
> 
> commit 335cc6786d0700da841b02254ea30837fcc1a5de
> Author: Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>
> 
> i3c: master: Expose GETSTATUS CCC via sysfs
> 
> This commit adds a read-only "status" sysfs attribute to I3C target devices
> that issues a GETSTATUS CCC and returns the 16-bit Device Status, along with
> its ABI documentation.
> 
>> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
>> index ec171c41f7f31..6ddbeadd03840 100644
>> --- a/drivers/i3c/master.c
>> +++ b/drivers/i3c/master.c
>> @@ -304,6 +304,21 @@ static ssize_t modalias_show(struct device *dev,
>>   }
>>   static DEVICE_ATTR_RO(modalias);
>>   
>> +static ssize_t status_show(struct device *dev,
>> +			   struct device_attribute *da,
>> +			   char *buf)
>> +{
>> +	u16 status;
>> +	int ret;
>> +
>> +	ret = i3c_device_getstatus(dev_to_i3cdev(dev), &status);
> 
> [Severity: Medium]
> Can reading this attribute during system shutdown or kexec still send a
> GETSTATUS CCC to a shut-down controller?
> 
> device_shutdown() runs i3c_master_shutdown() and then the parent controller's
> shutdown callback without removing target sysfs attributes.  Unlike
> i3c_set_hotjoin() and i3c_master_do_daa_ext(), i3c_dev_getstatus_locked()
> does not check master->shutting_down under the bus lock.
> 
> A userspace reader polling status during shutdown can therefore submit a live
> transfer after interrupts are disabled (as in dw_i3c_shutdown()) or PCI bus
> mastering is cleared.  Checking master->shutting_down in
> i3c_dev_getstatus_locked() and returning -ENODEV would prevent that.
> 

Yes, it can be read while the controller is shutting down, or
even after it has been shut down. But that is not specific to this
attribute: any transfer can be attempted in that window, e.g. userspace
can trigger i3c_device_do_xfers() through a target driver's interface.

The worst case is that the read returns an error, possibly delayed by
the controller's transfer timeout. The error is a valid result, since a
target cannot be expected to be reachable while its controller is not
operational.

While the transfer is pending the bus lock is held for read, so
operations needing the write lock (e.g. DAA) have to wait. DAA is
already refused once master->shutting_down is set, so nothing useful is
being blocked.

Given the above, I don't think such check is justified. If it is wanted
anyway, it should be considered for all CCCs and private transfers 
rather than for this attribute alone.

>> +	if (ret)
>> +		return ret;
>> +
>> +	return sysfs_emit(buf, "0x%04x\n", status);
>> +}
>> +static DEVICE_ATTR_RO(status);
> 
> [Severity: High]
> Should this attribute use DEVICE_ATTR_ADMIN_RO(status) instead of
> DEVICE_ATTR_RO(status)?
> 
> Unlike the other cached attributes in i3c_device_attrs[], reading status
> issues a live GETSTATUS CCC.  Per the MIPI I3C spec, GETSTATUS clears the
> target's latched Protocol Error bit (I3C_CCC_STATUS_PROTOCOL_ERROR), so an
> unprivileged user or sysfs walker can clear error state behind bound drivers.
> 
> Unprivileged reads also wake runtime-suspended controllers via
> i3c_bus_rpm_get() and hold bus->lock across retried transfers (and take the
> exclusive parent bus maintenance lock in i3c_hub_send_ccc_cmd() for
> hub-attached targets).
> 
> Documentation/ABI/testing/sysfs-bus-i3c should also note that reading status
> clears the target's latched Protocol Error bit.
> 

I missed that GETSTATUS clears the Protocol Error bit, so this concern
is valid. Restricting the attribute to root narrows who can trigger
that, but a read by root still clears the bit. I will elaborate on
this in my reply to Greg's question.


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF14606A680
	for <linux-i3c@archiver.kernel.org>; Mon, 21 Dec 2026 13:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WAfLJv3I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxPm0adR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O5izKknD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HpxmEL14J6qOcle/cIzshp3gUl4LN9l0aevOVt376gg=; b=WAfLJv3IQFfCkc84CqZFfXMU2q
	OK8qiYBlqhiHKsJwRM05VE01woD6DYL7jIPqDAgq+UbPhwVzjR213hgQQVUUDjD1YXuLY18aUIKYW
	3uYueWbK3ne+lGkyAAn51cfIKQ/KGWAyttXEj2P1N16JdnaHm0sH0dlkbjm0CKOa24gPo5V7SlNNT
	FewVZA01toRfTMtwvvI4Zhhq6ZzND4+OmBfaug29qwhueHZDTSd/V0q3S4KMVuBztrO1jlCYBOXhY
	LC1QP0ptnpxa9QMYb1cJ48/+N3bzx44IUA7CPVouL/piRLpPa2u7rzWqNhY5ip9aeQGExZVW3CeAw
	dBWYF31w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdJ6-000000085Rs-1Zso;
	Mon, 21 Dec 2026 13:20:04 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdJ2-000000085OB-3uop
	for linux-i3c@lists.infradead.org;
	Mon, 21 Dec 2026 13:20:02 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVEvu4068350
	for <linux-i3c@lists.infradead.org>; Mon, 21 Dec 2026 13:20:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/sQ2okXlZbwjiUahUDAspcXi/OTwxBUsEEoNs+Gr/KE=; b=dxPm0adRnpBA0SrU
	mg7EzzDsycwsMExEGzh1XvNGXzuFwMyMpOcbKLbdLkUx0Rz5KPDlxtwHRrLOO6gI
	g6j6a7cz+NMHblN1gvIi/oai/F+P2CLmsF77zFqKuEjWeNIkI4CkZ5CriHfcZeqr
	o70arrUJDRAUtRSrNIuNkutkstEtQVBxBPuueGTy+3KfPDYvOwI10Va6nOkV6K83
	8oZMjtlFrj+yUWtfHnTg3djsxMHF35yUNre9wS/TtCWTJ7+VANe1c6+Trqs2bfVj
	597O1jPUHGKb3oFKTdtchCtEUH+0FCgdCHTk7zmaFHiz9r9zLxtdvL0J2GJpk3OQ
	HFYcqA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6sec5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i3c@lists.infradead.org>; Mon, 21 Dec 2026 13:19:59 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so3163330a91.2
        for <linux-i3c@lists.infradead.org>; Mon, 21 Dec 2026 05:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797859198; x=1798463998; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sQ2okXlZbwjiUahUDAspcXi/OTwxBUsEEoNs+Gr/KE=;
        b=O5izKknDlRkeq4pPb2cfk2q5VXEQ99E9+wq4r4+2Ntf6ef5AsScLc/xb6bnVMEA0h/
         aFlSxRTFvPVRwjaxBFyPiCyMyGuYD8DdxQ39dFKW+wGYe99X3Cv6qSiIgxBZFVAyAPQH
         scSOe+ntKa3sFy4qRQRJzi4DkDsXI/h0Fs+OZ7ZLirChFw8qYZs+zyvHdDYkrtqaHiB+
         8nUcDfnHp2HpYBoGS3QKnBgEITRQ+Es7U7x+mJriKF5KuAWf/paA6vRA58hT8oh/pHfu
         Q+PEID1I9bJnkyIs9gc1WWwRNZcEz4TpRM3zBg9Lc8OnjavsMMkee7Ajfpisfvn0ydh7
         T8lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859198; x=1798463998;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sQ2okXlZbwjiUahUDAspcXi/OTwxBUsEEoNs+Gr/KE=;
        b=dh+lC4EptBWaYPUJUgRclhAbWgFNObPpTs5Unsr8LHhr9Am9NKIkU4FN7siYjeD5Om
         uDhSmqn7RvE0p4W5KvEq7et3GcCrm0ztKu+XqtQaITsYGpWoYPLpPJEs44bk/Xpv3D+R
         Vg7olHhHY1p8JCxJJGtyJTHpWoJ5th90gRFdb1IrQ7G905K3AXrjDMrFuYTDm1Sam6Cn
         VtDhCmhP6Mp2cWvfswyLe0VgPgzmTVfnZ/Wpyq8L5YCmNohjJIcJgd0Hq7x/6e+ZeOdk
         +TnlhHgql6UhZSkVreuLwdFF3sAF52ELFhaCAnNWFbG0zXHX+nfSmTL34Mds9R4BKnVY
         W6xw==
X-Forwarded-Encrypted: i=1; AL+hErF7wEMvF3Cu0wGz8PfwoK4EEYlEVM8Kim1PtkXiAmkyoeG0w9sErQQC8fqm0RAr+vSh+EFQbcDTr4g=@lists.infradead.org
X-Gm-Message-State: AB4q+uH5BTs+reYYU3FaqQ5vtWpQJF0ZpXm40Lc3h+MTOGLj6U9zBbs7
	ULn9ulIiCIOY+cjMz7YaOqryPAgoRAjR23x1vz6G+LhE3hSuItUHP9RftAqiXPO/S0w5F1ByJO9
	GHO91XaTILcjyft741IrzzQwNsn10z8e7gz9WzqDFL/qv4zBQkN/Bf294ZkxoRUeAScaE
X-Gm-Gg: AZFdTZdHezcEDpsQt15vKFjCPBoQ3phfXHU2cc/kpNvXV80LX10zXvIhY8sjJ4XZAOA
	wf2Hjov7o8rWJKfo6TtvsBxxGtFKM2tJin+SzacuEGaaIkDFmoKVaQ5xbavbxBY5TzFcYr6p4ju
	EzLw119jvwW/XvzQXNdl6aC4XkOxy9yZdfaxqxh/suqRuO6gXoTsvi9I/iQ3/YTvLWhXGSvml5a
	H/6tkv+/ldrR3epcL32Qipi1Qk2x34weUmd4W7Eox2DRnwHMe/UajcXWOjqem9Ls8JREiwbKxNB
	GsiMz/le0n9gGLROq2OMuxLktw2RSKZWf9enw/PcPPjgR3lTxbTRn/PxfcOPbtyKnu9K7HPaXtN
	Z5n4+FVp4y8/+gYIlEqNpWF6QiSJ7OWIeyGIxXrZzskrmvzW3we/ral18sTP54/Non8uoJuBkIc
	dTnKVAUzTFF0r84puIznPa
X-Received: by 2002:a17:90b:3887:b0:3bb:8bdf:e2fb with SMTP id 98e67ed59e1d1-3bb8bdfe527mr1974593a91.13.1797859198431;
        Mon, 21 Dec 2026 05:19:58 -0800 (PST)
X-Received: by 2002:a17:90b:3887:b0:3bb:8bdf:e2fb with SMTP id 98e67ed59e1d1-3bb8bdfe527mr1974564a91.13.1797859197963;
        Mon, 21 Dec 2026 05:19:57 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm11905064a91.6.2026.12.21.05.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:19:57 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 18:49:31 +0530
Subject: [PATCH v8 3/3] MAINTAINERS: Add maintainer for Qualcomm's I3C
 controller driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-i3c-qcom-geni-sdr-mode-support-v8-3-592e26a7bb26@oss.qualcomm.com>
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
In-Reply-To: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>,
        Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-i3c@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859179; l=1160;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=HI8C5XfkRlKeQAqMnrZVxsKQPmAwF+zm7gTnExYrX64=;
 b=h5+dN30RkFmk1kYycjl8miAy0FZfBPvsJxuAWxbUEGMyx1nkuxcgtp9IIONxSOLP6jU8g6wII
 I0Hd8TaplW6DYvKS+8eMdGQUkp8gGHXh4K0wm3yL91Z/+t5cjEt1Woo
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX6wN+oLHjjsLP
 RZQFusDUQKf9z6OUGWYPLnGmQCG8iNPX1G0Dg++JwN0IafrSkZy8ISgpbVZWnD7UovzwUip6dAW
 xWs/wUrgjtu4Bj90iohpqSrTzvU8rxY=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b29277f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=JfrnYn6hAAAA:8 a=VwQbUJbxAAAA:8 a=LDBv8-xUAAAA:8
 a=yC-0_ovQAAAA:8 a=tiOelxa7q5ZmzYUgxBwA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=1CNFftbPRP8L7MoqJWF3:22 a=DZeXCJrVpAJBw65Qk4Ds:22
X-Proofpoint-ORIG-GUID: zWp1Ik8JeHzPU7aT6gLoaVF-yMmhUUhE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX4VGjCLSdqg7g
 8/TsrPwcSu5ejti1tIqYpfAHSl8zfSwVRkLTBpf7+KwEonBgS1+AegDtEuo9RmWgAPKAk8xQjWu
 ZrvzbKs8B1TA7apTWBGf/MVqGKnv6vudtWoKr+GM5lQdgSnMnhF2RjSRYzUeoKgrOfRGmh48wR1
 +owWssy2dclF3rOZK0gRsQLB54Lrkw1lJxji4XUSEWdSeKe/Z1roqO8H3oYmMmTQlTIcMjxN0K3
 mfNxYNukNWBQYb0f5uCC9QVciIFgk0uXQGCOI6+E2k66uKCk2Ivk0rMbzvUNp9APZAktYKeJSo5
 h4i8qvpxJ5W7ExRpDi7MuEn2H0aFb+YbhbOfujnkewoM5FMMHyloH5GkwXU3XrT914iQpYm1aAg
 jaQCRME3H7dGzzvzkyrZP7QlfsTkzjWXNA62zixB4/mpiv2bIJNm5S6+4gBuD1+u3HMHYqspy9m
 FDdUuhFPtdZzYluVhyw==
X-Proofpoint-GUID: zWp1Ik8JeHzPU7aT6gLoaVF-yMmhUUhE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1011
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_052001_533829_F9F728D9 
X-CRM114-Status: GOOD (  11.71  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>

Add a new entry for the I3C QCOM GENI driver to the MAINTAINERS file.
This entry includes the maintainer's name and contact information,
ensuring proper maintainership and communication for the new driver.

Signed-off-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 006c0f8075d1..34f072e03182 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12904,6 +12904,14 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/i3c/cdns,i3c-master.yaml
 F:	drivers/i3c/master/i3c-master-cdns.c
 
+I3C DRIVER FOR QUALCOMM GENI CONTROLLER IP
+M:	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
+L:	linux-i3c@lists.infradead.org (moderated for non-subscribers)
+L:	linux-arm-msm@vger.kernel.org
+S:	Supported
+F:	Documentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml
+F:	drivers/i3c/master/i3c-qcom-geni.c
+
 I3C DRIVER FOR RENESAS
 M:	Wolfram Sang <wsa+renesas@sang-engineering.com>
 M:	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

-- 
2.34.1


-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467F8606A33B
	for <linux-i3c@archiver.kernel.org>; Tue, 22 Dec 2026 16:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vPOICn6w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMnunJw4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BCd0x4uV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GCrywJwvzLNoO3RIP4XQQtck0D6snc0DtHwUe5OSiBk=; b=vPOICn6w/qXPZU1NXCRGmTl4lu
	Zg2Tlp12wCTc/3r+gPi3mGKUHZlytVyMGQUOBUC5O3Auyr/gp+EatqVfaXTZYqPiS1tjSp0oWuT+N
	HdtIpXGIVrmMb2En624b0+BkzfV73FRFl71FgNcc1g+TJRUW8TamI5RGsz9xXV/3ChChnYWfJn/aQ
	7rXB7d4UCNJH+/e21DSBEGteRMKXoSpdUlRBeN3ENQ8A1Dgnm00qyrxHSMwOrU7TZ+3uw1Ou5wG9W
	u7NZaFYGLcoVnRuxOw/c+oChI0WCw5toWnEESvqI6g1NpLGnECwQwFBLAcNa+ZY2IH7GijJVHPhIK
	BmP020tQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2qH-0000000B58h-3z5C;
	Tue, 22 Dec 2026 16:36:01 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2qF-0000000B58N-20rq
	for linux-i3c@lists.infradead.org;
	Tue, 22 Dec 2026 16:36:00 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELhrr1773893
	for <linux-i3c@lists.infradead.org>; Tue, 22 Dec 2026 16:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y6cdlKLsEegPBO+fD53rgECqK+2jwnl4uGi9BFKKtyI=; b=iMnunJw4Ty4frJr8
	G7ILXIheQT8IDYcxAr6eTE3ajnYG92XtMAe5Pwtxeypu/LcvZeuCEK3KhijwA77c
	acnByp6VHDD9IlGmZ7oriBmJp7j5nAYDm8E8gmgLqLX7eSIyJIE8If84ifkpigkM
	K0NP081+TcpnmRWJweI7EnP978wS0XEURbTT0Hr61oaL9A3WBGUlXyHChsSt3fpl
	CmfUx/i4wHeXAaCKmczj6VyeukDYhCuwfOE1GxmhKINsPkO5j0QTQXNoHxh8T60Y
	tFE3WfBwfafWOfOPWmRgznyLhoQKBqmJEDZyzsgNaIdOQARXUZt9GFGkdJeOuVA0
	BfRLUQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqrj0q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-i3c@lists.infradead.org>; Tue, 22 Dec 2026 16:35:58 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20dc236b7so10502145ad.1
        for <linux-i3c@lists.infradead.org>; Tue, 22 Dec 2026 08:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797957358; x=1798562158; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y6cdlKLsEegPBO+fD53rgECqK+2jwnl4uGi9BFKKtyI=;
        b=BCd0x4uVSHi+6nYEpuI9EZ9M1AoOPrwzLvrYbtnGHYGFPgVH+2cufc0NoTgLXuWqwy
         pWDymlTj4K32g9um/ofifHIhwSNVyoE2jNvFH0vxiyLRqjwdXRAu7Lrb25V0sEMbBO8C
         RYuYb99D0stbX5E1oGrlC6i67c6Tdz3GvXPkOwRyOMtoQbZMtYv4i7+DktB2leAEDUob
         hktPwqEJHbyi6iS/CxuETBiX1/Kzc1S7y64mAgSf1FhqOAuaDU/NWO6fFOzfUTRUcA1c
         fX6uV08tdwiDuV+LSbnCJEvJElxN87mMeY7JzlbnCzQV1XFqM4Z277WFWe3O+kuQPfIE
         qX7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957358; x=1798562158;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6cdlKLsEegPBO+fD53rgECqK+2jwnl4uGi9BFKKtyI=;
        b=I9b3m0MF4lo15dFZ39WD3nz5o79sw7YCkbknkKVwfyofCpGAHqz9XWJjfurkyTBO6u
         ofEEu6Y0QJYfDwARMcyH0WX0H0ZXweb4X78fQ5bRjrVrhGvvpwIUV0AUolSry7ixKrRj
         As7SyCLfnODujfKD1Y5G7fU+yKFcaM2HZIoL7TjoAG+iaaYCqx14kwuBxDfSECqrb+bD
         /H8Q2ia2O1UH4Ru8dadEwOEVZjq6kiS0Oxq6wiv4Hi+E4chyDx0nlr5IMQUzghjvcwlX
         So77HbbpFIs/guckZ1JOhVha59pJ0Q9EY1PoPlx+WKvpllU2Wmq0BtPgFd/4acYx2dE0
         layA==
X-Forwarded-Encrypted: i=1; AL+hErHqg9TxsAhmFMrrz9z6znX6QLOSjpbpN9tBHEz+2Ysi0ABBRPduRlv2NNnd7P0xa5geX1M+PJUDC+U=@lists.infradead.org
X-Gm-Message-State: AB4q+uGf5XZg8NuRUJyAC5xYqBoTao1NxoESBlK83Fs2SGPmC5O7i3rr
	ETgrIqAdUARGO4PwpHmDpKCNsMtC1NOFrjJ+rj8hPSRtnwWuUXOf9f+9uwMxZefS4nNuld+tbYw
	KzrlOeW3f3jvlolysvZZMlHhHjHrcrkIWdCBZdSbLN2oeQNxEIV52NQDtGxPr2K8pdX3N
X-Gm-Gg: AZFdTZe+f8jZrdTiJ4C4UeKqVYgHKlMbamNWwNWTf0b1/ky4Y0nRdc8LHO6FaWyQ6If
	TOhyvDka6Y0gMHNxwAj43iBY+/ARjkqRHLUGtbrd4fAm6DzKrwOxSSyMxHXHHN+rHMfrSLUPaso
	M5BY5XyS3xBxTGmofV4DZ59A0NowIh44TfpP3tetuX/qZpeMKFI/D7CregJszu471WQ6AWCH/i4
	YpehDv2GcF2C1YXLWpf82p6NicITyzBaW5rQyuW7vsE+DjHcJL9aR3NLKTgR1e4SftCvfcgif9m
	w/6E3JfsVka4l9xl3Cr2lY2lPcOmYkaiWTnw4QKffXU5EJaqXzd/ZU6Wb4zvUWpYl9Vbf8UrHVw
	4V43TR0mT8FbZNM44aV6hqfmMLIcj+u4c7HmmMpELC6GgvTppkpckPdPH5PfxysDjSBcTMva5T1
	bi1Av2AJpcjZXuM1gBWQ==
X-Received: by 2002:a17:903:2301:b0:2f7:41d6:23a6 with SMTP id d9443c01a7336-2f772327f91mr23798105ad.41.1797957357595;
        Tue, 22 Dec 2026 08:35:57 -0800 (PST)
X-Received: by 2002:a17:903:2301:b0:2f7:41d6:23a6 with SMTP id d9443c01a7336-2f772327f91mr23797905ad.41.1797957357068;
        Tue, 22 Dec 2026 08:35:57 -0800 (PST)
Received: from [192.168.1.9] ([106.222.231.138])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm18555445ad.18.2026.12.22.08.35.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:35:56 -0800 (PST)
Message-ID: <b36c252d-69a4-42e7-8495-b3bba46ebc58@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:05:50 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 1/3] dt-bindings: i3c: Add support for Qualcomm I3C
 controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
        Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, mukesh.savaliya@oss.qualcomm.com,
        linux-i3c@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
 <20261221-i3c-qcom-geni-sdr-mode-support-v8-1-592e26a7bb26@oss.qualcomm.com>
 <20261222-glittering-chinchilla-from-eldorado-6e5c27@quoll>
Content-Language: en-US
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
In-Reply-To: <20261222-glittering-chinchilla-from-eldorado-6e5c27@quoll>
X-Proofpoint-GUID: 4QRszLgLAw3I1xgfdcPfmWJDy9ngikc7
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2aa6ee cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=c3rLT8g5qVy6DGLczvto+A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=4MzuqnXuDWUKXF-DoV8A:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: 4QRszLgLAw3I1xgfdcPfmWJDy9ngikc7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MCBTYWx0ZWRfX/lMF0Wkh999s
 tMIpxDM7flThDfxC7a/deoPMAzm1JDBdTdAudBHGa1sMBJizMsp7fKRAhhtnHyvsmb+8XKY7HDp
 oVAOQquCXhDKLxwQetxr541sch8I/zM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MCBTYWx0ZWRfX1MQn/j/u+jcq
 Q3bhentBftQNtj+1mXLVgC3vAy/EYcqqF0IhD5ScYJD1uQajXPWgxPHZgxEVSPov+p3xZ4GRyfB
 S88zDysaoCsCCGnTK6u7FdCqcvCTUQe7NF5q8AgbdxeQqrLwio1lqkaccrYYI+zqBETJ+xgAfiN
 x6k8WPKIt2YeYG35QfFIQyryKgn/PWM2Nc+HKK3AWXBDz52tjR2EoO9hLnkdIm+UjMGM7VdqFJG
 ZNNmCoeQbvXkcf+1VRcNRURPGmRfpR/gJ3xslWlxM929P7LP5nzZJUWbjnhMbq3zkHQyjGndnH0
 TFcoQeRicbV+nYoyv6YGmgpYPoe6gYSGOLc+B1K6xP9XbEakVn+Ah4M7ZTtQhDTN7b9OYf10Zn2
 cg4s/pUIXPzBQzL5s6BWr/l3ETpVeaJVIV9bIeXcI6huaTh9qV+5amkDdr03PYUtfkquXmO2cei
 lX9lt/rlxlaa2yCFULw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_083559_558344_44EF73F2 
X-CRM114-Status: GOOD (  12.37  )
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
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/2026 1:36 PM, Krzysztof Kozlowski wrote:
> On Mon, Dec 21, 2026 at 06:49:29PM +0530, Viken Dadhaniya wrote:
>> +properties:
>> +  compatible:
>> +    const: qcom,geni-i3c
>> +
>> +  reg:
>> +    items:
>> +      - description: SE (Serial Engine) register address space
>> +      - description: IBI controller (IBI_C) register address space
>> +
>> +  clocks:
>> +    maxItems: 1
>> +
>> +  interrupts-extended:
> 
> I don't get why correct binding is being changed that way.
> 
> Best regards,
> Krzysztof
> 

IBI_C initialization is required by QUPv3 GENI firmware for the I3C
address phase, including standalone SDR transfers. Without it, SDR does
not work.

Earlier revisions described these resources but did not initialize IBI_C;
v8 fixes that. interrupts-extended is needed because the SE IRQ uses GIC
while the IBI_C manager IRQ uses PDC.

Thanks,
Viken

-- 
linux-i3c mailing list
linux-i3c@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-i3c

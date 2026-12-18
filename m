Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588352;
	b=LL3Jr4gUbyNvu9izumRUUI8uZEzPqzVB6vU1NNXN3uEjxXSbr5+Z5T/EWu+CkQO2f/3d
	 B8GDSIimJbxorz6HPLFZfx27qa2mBC7A8TecIjFwKv0UHTodH7hSYtC9aNm3jW+gy/0sI
	 pWskUzwaWthSOocVDKOKHb+tl5f0xoY9tc91Zbu5afOYUsVOIevvJrlhbcvXhA/BCW7pW
	 tr3j/cFfk+Zp4n3hWnukAzmM8trB6YV2k9HcbNP+D0Ol29QQoEQTyll775ch2SyUX06OQ
	 DKWPjOt1rbRm8l+TCHuKjVXw6bOWLYb+n/U2Kda01liOu9tL8H5n09Krzl5D1mySf8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3x4ElRuuNRFBQ6DrGOQc2vuiCu+o3MGZTZ1mMQafgHs=;
	b=f0Rpse8MGfqlri3gUfn/3X7nvrIB3i8gCDqHwBxOvjJDdg4nCiBi9urLBxU8tLkocOaK
	 +uuvMbbigy9dD+17ucEAUHS41T2d2pVGSLa7VGg92mRiyx2DCgFlnMD1orQBZEaC2ooCF
	 nG46wQnTt+vWSlerrfNA7XmIVyRLSv/tzs1W4WyBSeQa3tX/HH9LCbQPgUaYxW5qpab27
	 K50LnlW/GS65YPiy38MYZF6eszAbGNyUqprad8xIyZ3uBGOuzbxemncbBCpoedmQrttfS
	 cNLWfklzzPMB2pxgAQqZ7ZL91dLQWKcqAqmykVB36fxvMg38L6yF/5D8ETQz7hNVWNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W41TnGSz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EuNNGcdG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D96606A33C
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D96606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W41TnGSz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EuNNGcdG
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q4hE3189002
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:05:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3x4ElRuuNRFBQ6DrGOQc2vuiCu+o3MGZTZ1mMQafgHs=; b=W41TnGSzEDlMkKuq
	YDdSaWZ2SYwWqAZAHj5vJZJjJ9KMgono6w4UuuG4Pe6Za9QXufYRwTA64+DCnjk8
	4wWNw8amg126smUQWYdDb+Gv7f74UUJx3cI3parI5l/Li2Cfs3TMR4yb6l6yEA0C
	hqcrXOR4x8W0RErzGL0ezapheEv+FqrZVmkjPp3SPv34lcgTaEskdKBUtjmIvam7
	LDdkl4sT/6F9+IYOQUOSG0DAI4pQXbsT1v5AiD66+3G75/478z1SkXWpRhJyKGyC
	1ICgH9KRu4JTXigfC7ZhuzS9UL8VboSzWjL+QPCNua8wlTO4wsQ4sQVVY6Pr1OfF
	d98Q7g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313nrn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:05:50 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f55507df43so9665495ad.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588350; x=1798193150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3x4ElRuuNRFBQ6DrGOQc2vuiCu+o3MGZTZ1mMQafgHs=;
        b=EuNNGcdGa9ta0inzfO3/UEZillM2zz4lPQqGQQ7TnUXehrLUlR4kGZvDwvF7thXOQW
         AfwYKKHyRhr5Is/ez94iqSrc+CaiQWSB92erKgergGVFsTn1eQKZqntdUUzFBfKuyZLd
         sUsBt8CercybM72FCI3KFZIzZrvrHN8V14OimdLF947+YHO5/AFEPLf1hbUS0eJtZfdq
         5oV8qmDzAbXaJd2E946LyYsCfLzvDLquRTr/5d0VvbhFQlfcWiffYqDAh8dwjy7UOrVt
         OdQ1kx+UeKRUp12r/qWuyj8eouzqPFPzOn8AWlnNsdnkzNUa8v4eECipXwFHiGjsolFZ
         t6cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588350; x=1798193150;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3x4ElRuuNRFBQ6DrGOQc2vuiCu+o3MGZTZ1mMQafgHs=;
        b=NW0l76N4qG22/OIhFnJahMVG9oEGK0SE+dYLVB5z0CApzwD2UPUS4eMSuk320GTXGw
         flkJQ8DQhDaTfeumTBtk5IJOWMlTEfl07WpKKZRriwgLYiTNIc2daC/Xt5xtcfuArn9r
         4G/SpAoVTtC6f0KIKgNSlCp3Q1H+LIE2JqKj6hZHhWTmdPlP2i67lRAZujPV0FZrmw8c
         aDkV5SCLP3HjzapKuZRejJ3UDPshKr8eH15bkHboIKyvVi5DMF0N/T1OpFhpDcwWqE+r
         Wj3No39Gy+uuiKChv/wAs8t7H/M9uvGGwiKiy0OCHTgEfe8niQomZMGjqIcyB3kgH6b1
         kmIw==
X-Forwarded-Encrypted: i=1; AL+hErHUW7Y1tq7lvx22xTgkMQq3xAgg87ckcYEdfqcL2PmX59IbIhtE7KSdSIEI4dRxJ1Tcz4zxbAksLiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG463pC+GgAcqmA91kRtklAyXF3y6aVdcnqkKCwrD02YWDhG+Qo
	rPSekXRgSfS1WzcthGB/6OCBmJAtXX48HeR1ktAD06un14+14Rf4mVeVfcE2kBdsXPbiqEI8Vxe
	sJ6JTLKJ4ng2dgPj6hqNFflF0T9lrCHd9NroJMxFTfY4LRU/gN1xtmHYdW72rEHU=
X-Gm-Gg: AZFdTZdA1ITbG2DL9guqULP+gqBeI24NQ4GKVIPoh+PTyInOVDU7fvvw5qttohgvfnX
	JrRZP5AkhAX9pkzIQn9IYd/vrl89SOS5W/eUxuD+DXyp7CJgu2zYTYfbAWx+ngCqH8Zv4TAlTV7
	23D37k1/U25Xor0iYy/6a4d/n6YexcxOEEYf8EZX93bpalbHoT0Nhh72u3CxV7sPVbPdMDgWU7q
	oVTiX0yFOLGkNzsfcudbxBVB78SrwyLDA95IkkvJn9xEPjsBTaSVhLdl5SW6p372HAACRuP8J5g
	u8Za6l8P1HHSsuyFcFHq+XCDnVupiziyl0J9Hu2txjHj/Vtcv/8Hk26rjfJpFvUEZLUbMtXRsJS
	D3XEk/QXQoxKUQmfaTm9Q0AWik1nY2l6uhRkZeu2L51HFBRF1w9U+nDSQ1ZP+kYOkzKtiK6zQFc
	54G4wj71yWRw==
X-Received: by 2002:a17:90b:1fc8:b0:3b9:4cab:8d4f with SMTP id 98e67ed59e1d1-3b96faddf39mr3847810a91.3.1797588349606;
        Fri, 18 Dec 2026 02:05:49 -0800 (PST)
X-Received: by 2002:a17:90b:1fc8:b0:3b9:4cab:8d4f with SMTP id 98e67ed59e1d1-3b96faddf39mr3847779a91.3.1797588349066;
        Fri, 18 Dec 2026 02:05:49 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm21066768a91.1.2026.12.18.02.05.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:05:48 -0800 (PST)
Message-ID: <87679c9f-7e22-47cc-b60e-57de9bbda4e5@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:35:36 +0530
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/17] dt-bindings: clock: qcom: Update Hawi GXCLKCTL
 compatible
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-1-25da554ab8bb@oss.qualcomm.com>
 <20261216-enchanted-taupe-finch-ba0ea1@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261216-enchanted-taupe-finch-ba0ea1@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX8RVKRgG/0TjC
 KehOJIx6fl3vYBWD/eP3Z3SdC3tBe9YOKFUgCV7ZmOv6888+xUF8jNulOpLlk7TOr4sYW+45BMc
 pId+vFL0mszS8ssxtXYuMpihVMP+F00=
X-Proofpoint-GUID: vP2QbbYEtuMZMm1B8zBIU2P80GYg_Qb6
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b25057e cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=c9U245X7f-HVncaA38YA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX70at6/2L1wfM
 Sprmwi587tf+Bm/A5s7W72mogDnthdD2vPfJG70IlTSx0JWPrmmIBiBLFE8ktqqSSUrugqrl8b+
 eH2rEq8PXHRjN+jmkzXl7IXkHVqCL3kvN52YadpoUQ/mrXM/vgUxzsTzeXhzNt7Dn3sDo8qnIjY
 QONyvStinmvNMdou5uTsH18GQ8OMLCD/aemQaQ0UWHQzua5LJoMP715Kib8W+z+wBn6e9tZRkB0
 pvjbdoilbIpdzdz17Z2F2Ft+4YaIbhU6tAh9tEHJdz7ZrkAcb/mBXyRz4WVGeSzXmmNYZoHtd1+
 XzEJvUX2Au1wYZjERYhm4mpA19NCvKsNNDFCWRHc95evZpBQZvVt3jOSeFR2i24mNExeicxcBTS
 TzYAeC577m9Oyv11bfst8ZY+JfrZzMX+DH8z99vJaYewabRhwsVvh8t+2GaXugVy+EZ3gxRPNXM
 eaOTQV0rAKhUniX0atg==
X-Proofpoint-ORIG-GUID: vP2QbbYEtuMZMm1B8zBIU2P80GYg_Qb6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040



On 12/16/2026 2:32 PM, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 07:00:26PM +0530, Akhil P Oommen wrote:
>> From: Taniya Das <taniya.das@oss.qualcomm.com>
> 
> Subject - everything is update, be specific.
> 

Sure, will take care in next patch.

>>
>> Hawi GXCLKCTL has a different register layout from Kaanapali and cannot
>> use qcom,kaanapali-gxclkctl as a fallback compatible. Describe the Hawi
>> compatible as standalone and add its GX Malu power-domain ID.
>>
>> Fixes: c25898eb51eb ("dt-bindings: clock: qcom: Add Hawi GPU clock controllers")
>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> 
> ...
> 
>>    power-domains:
>> diff --git a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
>> index f32dade67cf2..1d7de06fa0c5 100644
>> --- a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
>> +++ b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
>> @@ -9,5 +9,6 @@
>>  /* GX_CLKCTL power domains */
>>  #define GX_CLKCTL_GX_GDSC				0
>>  #define GX_CLKCTL_GX_SLICE_GDSC				1
>> +#define GX_CLKCTL_GX_MALU_GDSC				2
> 
> So you should have a new header for hawi.
> 

Sure.

-- 
Thanks,
Taniya Das


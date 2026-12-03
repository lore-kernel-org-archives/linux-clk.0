Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274005;
	b=JP8GeeXJS1FgTL7QZiHBwadovEbNzFE4VLi9pco5riBocPa5AX/W6vcsw7OQuEz3Wd2x
	 oSVqcnvwVHRTckN0nqR9PE6T/plx8XaPmmoO/bjD2OWgyCfWwD3bIgC4l/ZCgk5tksh1q
	 DKGq7Pj0yAARrxN91mbBFpO28UfQ2P0ZyftNVB3UiGbIW6JXOdj+ytDU1NCkwuRmJmowq
	 tZTtonSFnnegSsngB8wtLaOPIjLNiTML90RF+4+tW/oVk9ZUmxRQn94yC/vgrVazMrbuU
	 Fps/vOXQ36BM6Ztj2xR5Hb26oduFXQxmYen3AsLBk770Cbys4Sq/LyiPP3yc/qz4Drw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vD8378luLoTjgMm1+AIhrtzv3em1wf6ekjsQzYgCHl0=;
	b=zXvR871BVK57alrZsnMLBc4PZIPmN8c3IcNps75MwS5ChAXDcvlvaHfZvdW4vZe5MXGf
	 Ty4ZnWDOG8Q6Ti5abzlyoMn0aFQ4MG+1LRT/YjArpf/DbQq6Pa2UDWSDp884+dERQHMbc
	 +UYmPpp5qnHN0i2XjASI0s3Zvyluxcs8QfK43ifdtUgQL3myviymTJdkb593odItlfQV1
	 jpvG6pCDzvfp96yOW6H+5bmSppkybuButMAJ4hnMP4hhAArziQs8/TEnyaNOm9m5ZwvWs
	 V+nsWLaxD9Hdm5+RBMGRnMd/rjyInWIFnucOvYTGRrM1+mqQLd7ZZj2txMaC1hJde4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kErHzekf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UFQqhzb/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD6C606A333
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 05:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD6C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kErHzekf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UFQqhzb/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336JP2098613
	for <linux-clk@vger.kernel.org>; Thu, 3 Dec 2026 05:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vD8378luLoTjgMm1+AIhrtzv3em1wf6ekjsQzYgCHl0=; b=kErHzekfnRYkPElE
	NM/3IlTR2EwsvV4J7HJG9rTxcL/s2x/2iwhUcdMsO+0HVJf5z7nXj1RCxiL9cZRd
	fp2rzMBbIy+OIBBDS5Bd2aNe4UQxrZmFwF/DH1WhVF9Lka7vc5fk0v639qMQgIEc
	u/40qNEPpnBpiyliwQ2E2NppIZ/+a1SAktfDhRmGDVP027oGAqxBWzezHiCfTjrT
	kvWKBXAdXy9g/HDxCEswhtgaKreqsNIXbh/mDHsWWPzPURuSH7GCnimKlxroc60u
	UL9M1P8CEPwnYJtp/wvqRKtBfpWZsquxbl7tJALnO/gKuiY8fNumX0UKavGqzQbZ
	cS7YPw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdrp8g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 05:00:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efa9aea3c0so188617975ad.1
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 21:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796274002; x=1796878802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vD8378luLoTjgMm1+AIhrtzv3em1wf6ekjsQzYgCHl0=;
        b=UFQqhzb/EuFg0geVz10zqEExgdsFxCd8rH9PfxDKrBes/akwuE92osOFf6ZOiTN77G
         dvFuuL+A9MWx47tyMWp5Ts85O9aePld7iCFuYMK96tnDFeNAr+EFPchBZ5tCtCzUEebL
         1QwZHEX346/5E8eudrF1LN81XYu6eP13o4F/wh5QGkC4//FMAHkW6r/aGFuwqCBT8lgU
         UQrmP1W7FrDcBz3nSS7h1+pPS6mt5TiKnmYhRgDmq0K4IHplCtxyPaZIE/7n60FRuxCH
         UeEVs8VT3w0VbJxRPFBvR9f4wpdq1r6hYo5lb2ybOAFHvBoocizG27B+z3WqEU0KnL0/
         JNqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796274002; x=1796878802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vD8378luLoTjgMm1+AIhrtzv3em1wf6ekjsQzYgCHl0=;
        b=Gyf/2AfSosF9qFujfhRDg+RRM8ZQhI2ZiHRYIq2eAUiJ/xC61XltzC0c921+YsEt3H
         go1Sv+oA0XmzL1YScOo/OUZEe93LwiHUUZKv+yg7VSi1MTyoGx9v+SHBG/pwVhd7SWck
         CPFO7hVXEWmcugYhT4TApW1n33Zoc/OvQFmQuXMgrPAYD3UBIJLvvdWyslunM0iHK0rN
         Nn+9ZryHRAcsAHTCP1yjDDxGvADaYQkTikMMoyQTGjMP9RHYFOkJbHKwRIsUQAC5yft9
         czmZnz928FppJRqWiup6+jJsL8OHL1K8cYeyzZgNT4R73ofO3rFf/9TQT5dTXAWpm9Nh
         Q+tA==
X-Forwarded-Encrypted: i=1; AL+hErG/H3+5JZ3EMY3GPwH66KwZ5GinPSI6eoWkuVoOI3FiOpIZ0svGE4hIc0S2DqWPrT0Kd63QT5HrI8s=@vger.kernel.org
X-Gm-Message-State: APuU4Z98hN/xYh6XihS2S/1r2c194i1JTKvn4yaO4usgaQyYcDAipxqB
	R4KW5AJakVV2dv9bXMWKDmIrbYHuBlLLzN73yw+yLlmPXtRx4pmkHZr6ss+5GEMHkinl/8A9CVz
	18DuCTFlxgipfQ92PGYQSsMT1LovcsTMgBpg8EhBz2XSyxFBGBc9oGEP/7t0Qm54=
X-Gm-Gg: AZFdTZfZwwulFb0ru+36SpUU2QxY9X8zCcyV6bgrgqZRGlj+KgVJGtCGT0aQ5pvB8j9
	60eXPu83TBc/yQt/JD6DQfMt4fvmZ0XoMzy84oacR/4rWfz3A/kaQZlvSqhFa/n+vqSmgU37lk6
	vlIbxSn4+k/YqmsIe6QnkYwkiV3Q5d8ggTlOmY9x8dXdciOVPzBJstWYvD5POqVHI3tu7t1uetB
	KbUEhZoW6yFNyHhcIjqA1no94QRq3eaDOgaBYQgnEhOn2B1v8Dg+gZQ3gKuliOWW4LtlQGgqzpy
	018+/ly/6Gkkl8uoQ5jBn6fNT8xASCUF67L/Q1ryaUlza8vSEhgsmRKWmnx36bvK/vpoD34O0/d
	/zJzLLSeEiFMaLtlO26YdsMqJ1hK6oNNSyEbjKcRXukgnIncEDrlaPO7Mgq3HvIUSoP73ssDAF6
	Y2BSeE
X-Received: by 2002:a17:902:c942:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f03f1200eamr471324975ad.28.1796274002244;
        Wed, 02 Dec 2026 21:00:02 -0800 (PST)
X-Received: by 2002:a17:902:c942:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f03f1200eamr471324755ad.28.1796274001759;
        Wed, 02 Dec 2026 21:00:01 -0800 (PST)
Received: from [10.217.216.47] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04a49cfffsm204182295ad.46.2026.12.02.20.59.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 21:00:01 -0800 (PST)
Message-ID: <25b27896-de15-4214-8be9-d84368cd9991@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 10:29:55 +0530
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
Subject: Re: [PATCH 00/13] Add support to control clocks using CESTA Resource
 manager
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
References: <20260420-cesta-sm870-dispcc-v1-0-eb27d845df9c@oss.qualcomm.com>
Content-Language: en-US
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
In-Reply-To: <20260420-cesta-sm870-dispcc-v1-0-eb27d845df9c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: t9bcDb--h6f_v79anmi71Gk9NPztNXMV
X-Proofpoint-GUID: t9bcDb--h6f_v79anmi71Gk9NPztNXMV
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b10f753 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=YRf7fWBPp0RL-j9SrxAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfX7vyHBsekWoDJ
 hYqvaANa5By1OEAEubPuiwPJsZGROWp5gK4wSXDv0BH/rTon3SPXnzpfDhX1fUHXB2lhWUGtCm+
 VzjrYiD8bKtrIJbzmhoZiSexLIHko4I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOSBTYWx0ZWRfX4fyQO2NGeaT5
 HlZHNoN9RYEpxCIsVtbVHJK1R1ym7hphIFKP9AIzmxP5Cz6MtfJBiQ/50ycRG0ZvwSCDZqhJahV
 SCFcMznfkVzckC0Eq9OwvAOqS4y8nNcLe1aoSejPaVQBk5YZHcMZOUiIPxInN0nEMOvIYIUpQba
 p3l2KKVRV0GoD7edxDSlSrurWZ9xnxB3Kk6XsOeBWP1gD8IJkWbGp/CsN3wmm957SA23ZgA6a5v
 F0h6RJ2CrtUrlI6zTHqALw0QueVnQLB56u3tEA3lKHUKIIo1fagr6TSOAjrSeQsnedikPlZ42BM
 lhO06Jy3HoCcXKjlsOPoT54fzViPpZgkggU2E0U0UCLfl1o06FwSrk8Jp9oFu5daycZFH82Pt1I
 pYb07CYKPC+DJ/K55Q9y/R1Y9TKDgxkr4iZDtSYT7yALxJoaL7dDFsbFElpFjfir5XeNoTRFd9C
 Gl+RjCD07kuBbkqzc4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030019



On 4/20/2026 9:58 PM, Jagadeesh Kona wrote:
> This series adds support for managing SM8750 DISPCC MDP clocks through
> CESTA (Client-side State Aggregation). CESTA provides resource management
> (e.g clocks) for local subsystem resources.
> 
> Without CESTA, the clock driver directly programs the clock tree (PLLs,
> RCGs, CBCs). With CESTA, the clock driver instead sends a performance
> level request to the CESTA Resource Manager (CRM) driver. The CESTA
> hardware then aggregates requests and scales clocks to the required
> frequencies.
> 
> Without CESTA (direct clock programming)
> ----------------------------------------
> 
> +------------------+
> |   Clock driver   |
> +------------------+
>           |
>           |  programs PLLs / RCGs / CBCs directly
>           v
> +------------------+      +------------------+      +------------------+
> |       PLLs       | ---> |       RCGs       | ---> |       CBCs       |
> +------------------+      +------------------+      +------------------+
> 
> With CESTA (clock driver invokes CRM API's)
> ------------------------------------
> 
> +------------------+
> |   Clock driver   |
> +------------------+
>           |
>           |   sends perf_level request
>           v
> +------------------+
> |    CRM driver    |
> +------------------+
>           |
>           |   sends received request to CESTA HW 
>           |  (CESTA HW programs PLLs / RCGs / CBCs)
>           v
> +------------------+      +------------------+      +------------------+
> |       PLLs       | ---> |       RCGs       | ---> |       CBCs       |
> +------------------+      +------------------+      +------------------+
> 
> This series includes:
> 1) Base support for the CRM drivers
> 2) Clock drivers support to communicate with CRM and control clocks via
> CESTA
> 3) SM8750 DISPCC changes to control the DISPCC MDP clock and display PLL0
> using CESTA
> 
> Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
> Jagadeesh Kona (9):
>       dt-bindings: clock: qcom,sm8550-dispcc: Add display CESTA support on SM8750
>       dt-bindings: mfd: syscon: Add qcom,crmc-syscon compatible
>       clk: qcom: common: Add helpers to control clocks using CRM
>       clk: qcom: clk-alpha-pll: Add support for CRM based PLL ops
>       clk: qcom: clk-alpha-pll: Add support to skip PLL configuration
>       clk: qcom: clk-rcg2: Add support for CRM based RCG ops
>       clk: qcom: common: Add support to register and control clocks using CRM
>       clk: qcom: dispcc-sm8750: Add support to control MDP clocks using CESTA
>       arm64: dts: qcom: sm8750: Add disp_crmc node and CRM properties to dispcc
> 
> Maulik Shah (4):
>       dt-bindings: soc: Introduce device bindings for CESTA Resource Manager
>       soc: qcom: Introduce CESTA resource manager driver
>       arm64: dts: qcom: sm8750: Add Display CRM device
>       arm64: defconfig: Enable Qualcomm CESTA Resource Manager
> 
>  .../bindings/clock/qcom,sm8550-dispcc.yaml         |  48 +
>  Documentation/devicetree/bindings/mfd/syscon.yaml  |   2 +
>  .../devicetree/bindings/soc/qcom/qcom,crm.yaml     |  83 ++
>  arch/arm64/boot/dts/qcom/sm8750.dtsi               |  23 +
>  arch/arm64/configs/defconfig                       |   1 +
>  drivers/clk/qcom/clk-alpha-pll.c                   |  15 +-
>  drivers/clk/qcom/clk-alpha-pll.h                   |   3 +
>  drivers/clk/qcom/clk-rcg.h                         |  23 +-
>  drivers/clk/qcom/clk-rcg2.c                        | 242 +++++
>  drivers/clk/qcom/common.c                          |  93 ++
>  drivers/clk/qcom/common.h                          |  57 +-
>  drivers/clk/qcom/dispcc-sm8750.c                   |  89 +-
>  drivers/soc/qcom/Kconfig                           |  10 +
>  drivers/soc/qcom/Makefile                          |   2 +
>  drivers/soc/qcom/crm.c                             | 996 +++++++++++++++++++++
>  drivers/soc/qcom/trace-crm.h                       | 111 +++
>  include/soc/qcom/crm.h                             |  72 ++
>  17 files changed, 1834 insertions(+), 36 deletions(-)
> ---
> base-commit: c7275b05bc428c7373d97aa2da02d3a7fa6b9f66
> change-id: 20260419-cesta-sm870-dispcc-5e4fab72b53e
> 
> Best regards,


Thanks Krzysztof, Dmitry and Konrad for your reviews of this series.

ACK to all the comments. We’ll address them in v2.

Thanks,
Jagadeesh 


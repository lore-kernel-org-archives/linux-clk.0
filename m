Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588559;
	b=U0GUQ13lYrBbdZhBk5dO+ynjirOzhKoG/Y81I1vk14mBY8fQRjVsWkkwO5JRG1XwXADT
	 OiePZxeejTdlxv6lgTRx6ugZK47cLs6ExlkJNzESvu5w2B+2XsV3dceYu/JgS+tog6NDX
	 taxZwW6V5A11XEEKdeFk+YPzs7Gqz3vuyZ/bF4eZ74+ZEd95VEbocEaw8+b5VWM9lYugV
	 XjXCkI3i+xLYsOLCrwHgIavVZu3KcgFhXJj+xdlwZPWsG6Y2/mHP3gJXM21KAKIjdNHN0
	 TYl+/rUHPJJpsVDGikDD70zzk2aKuOxSJpUtTpO0YKRI2VX4Dlps+6isp8D5XekprQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588559;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=;
	b=Yi70vQqMhN6P35PvNIiwUZ6Lo3+LbPFm7fBISwcd/jxFkjMDoFOBiGgMM5WsqNFUr5rZ
	 pjC9tDXiZHjo4uCmyQ0oo6XI7Lb/PhBHk+oRqMXR3bQJ9MQZ8pDvpfWciek6QLlp3mtdP
	 Wpw4ulzjU8D5mtMv22A1TXCeWLbedhZDhlgvfDvNvEew5+1/H+Q2RQCF2mQFz7UzFzm0U
	 0eDN8mreaURuY6Jzvb8ESJU8R0svVZPSjRpTq8RUfD0SQvVtB1U5Nf3LfWHQDXXmHoyxO
	 AfFOoezJcui3zBKShbZYEBnSHpbmRRvlM59R8LGnU1Amay61GytKUBcrtZg2lVr1LLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="F7MVPs/y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7JfNXA2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55940606A331
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55940606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7MVPs/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7JfNXA2
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBtY1837335
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:09:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=; b=F7MVPs/yJ0P72E1p
	R+IAp4+hvL4wnM6W147wbOza59iTw9ajAU1eCAZ377A/dJwGdrjtZa5N9X0VFyt6
	jM4i5xSeXaC31BdB1+tuZhNaJpL0P3IuToYYJk1hBEylafPmngrIfjyW1U46bh9n
	RKUoNclMox6hUyoQnbNSHaPLsYLcmD6FGIlefKlGQq+D8syyriyPfnXRPZZm5fsc
	aN4zwAgjFSJd3g2N8jToEZNMVwUN7nOAsTO9OEgd+VvgIuT6gcIaCXbzYnh2L5Jd
	4XAXb+gbDhxV0wlaEgtTDsIdpRtbma2mCVExjVX0sqx9bsuoePZPqPtTQJSCxV4G
	XPOq9g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a228c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:09:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso1602913a91.2
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588558; x=1798193358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=;
        b=i7JfNXA2hU2RhxBaIg3mt9hRDk63twAn8+Z6E2sLAQf00RfMs+iylfAbOU+99hFZoq
         dzP33AoE+fuHTAgbzKwau/Nlac5mSdNQG59BuWTa3eplCK2/LfCXQKxJ6M/pdJrE1zZN
         FxIOfCg46UDlmnw3wiKIXM074j2GiMldPOQ82ramHc8JIMP8FDZEtG+QROuE3yEKTyi9
         UhQR/AklV1W2mlmtFNehp7yq+GLUCl4HvB1lebYqv04a9/VnCFBywbEPwOqtSgDq2NWR
         uQcKH+6LJ0cIxcSEoPuMBIzguEbeNOW66xb9qfNuphppojz/PCEPmZ0nWp7ODaxDM+lT
         wN1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588558; x=1798193358;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9fylXgBOvzQ3auvFexX/3LRAk1s/3gbajfF2Uzk+zk=;
        b=nTNrtzbKD/iMpjR3QTpcI3nJkux8fvNekyU/u+P0GtgdGePUIEklCIpHb469Jz+V5A
         yib2zfG2XsN1GPXBobyF3XmvPjSqEZYeEjqsCSSJwMRbbqSRLkltM4WSZu91ivShzr2T
         ssM6qaPOB/Ds8cPjgElkgKhyg1pSgHxHtq5M6iNaIBv69I4jrlcxMfr0/AjAvPyJXh7H
         xps9EBBjMxi/6GYEe9LI/zZmr1zXKu+T1jpODB8RL8BWjrJ1AUNjLbDSpveKCfg/BpXi
         FFWEmoUm8B9xsO2yy8rEyMXiVsvpsTVTNSpfDQRf8BAof31VGT8E2QPfMprbJDumjtb/
         3d8w==
X-Forwarded-Encrypted: i=1; AL+hErEy11n1Vn2U1iu743wQ0+Wa0DNJ7Ggh/kX+XRUhD4/w5MFdv3QHbKzc6tIVx2zhZPOC09/bNP4hOE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcvq9NFJs/5Lc/TjpO7wX6BTl/6hOaN5QJup+561tYxcAiik3r
	Nm+ehvoqKhkbNgmHT4nGsqS2RwdaPUukM5p5S49hj2LbYP2MgR/uCRbxPVdYxzCJbL1f9Kqzo33
	IY6QpBgFo6TTRcm7shSZc3FCMPNZ64fg4wlxDxcR8p6zbZI+vE4BlFrkjp+NnlHQ=
X-Gm-Gg: AZFdTZcfOqcF6W+8PSnC0UwBr/h+AjYi+RMc4TLBbYhUWOZPG5/lSh3IM2SI2hNSdPS
	iOXn/og2YL3X2dxQkCu2UK2oZM/LpBMmvxePSlH+3CUd6hBdORwU23gv7FKx8/n+2fd/6nYzZsr
	Mm6xJ2d9gOcX0omlY146ppIVSvpLaurYq3ycEo1/IGVZEF/8E3dL0zMT0Zb2rr80C/eC/3MDM4Z
	PRJzN6Xr3AAC95C6v8EItaGzVtghuG0824IobkGAwsCUX3zUUGKWAHNKcS6qrjD739WJDvw3arC
	QpDxLyIycr4cIwg+JTdDvU1WlzQ4xZ32r35GfFgNbmcMY1K1wDi0cOeAnghS97L5N+6Hxqq24IG
	oq304S9wNJ5G6zdtP6pQzHs1OIDYxV0oZj80pZb6GbCuIw9UfviWrvpTUuzat633Gj2dXIEq0Nn
	fUGf845WguSh4=
X-Received: by 2002:a17:90b:1b0f:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3b98f6dba37mr1205094a91.54.1797588557736;
        Fri, 18 Dec 2026 02:09:17 -0800 (PST)
X-Received: by 2002:a17:90b:1b0f:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3b98f6dba37mr1205062a91.54.1797588557190;
        Fri, 18 Dec 2026 02:09:17 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd5csm21353378a91.8.2026.12.18.02.09.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:09:16 -0800 (PST)
Message-ID: <0ca1466b-825f-4895-9303-8ee28796e2a6@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:39:06 +0530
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
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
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
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
 <20261216-glistening-degu-of-agility-bddaab@quoll>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261216-glistening-degu-of-agility-bddaab@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b25064e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=DwYImlasanY5Y06nIlsA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXyJmGbjlqFUI1
 fQaP7NNnvo3C8HAYwa0CoHRRxHrDGzklvhlJuRVkgK1aWEn824xom6fhBiijIAGiImrK5iF+EF0
 HeWWlaVqFRb9+2nhvlLLkIyvgOhDOs9TuhyQCTskjrBRnK/5m7hVwDDPaOfEGNEuUCLTcqdpcCS
 KjRUmoxodoceMUTw7Lb8jqG23Ej0ucbwh/VaA+DYup9TG4jggDPrVqGZ4xzHzwk8BwclPyxM2A3
 pIpjPJmDen5NmBPAAPtXfY6+Uu6o31iF6xhNuMkyGVfA2f1VxCc50WFJB9h7NULfgsWOVIAzmhm
 r6hnJ1vTcqOqyn1HuVdFWOuBrftqDax5OEk1Y7i4pPIEZjRxun83h8Ooh0S9tMU1mf8dHjiM/Jj
 Ap6OR3ifI2nHOndTfON1Yqs+9EjXMhIhJe59Y1XyNX6j3ReNe89nb2HtfLSWZKmqB0TfUhU9+Ow
 sVdg80SfjqOZc14p+ZQ==
X-Proofpoint-ORIG-GUID: Ru_QePLIW73HL6hAr8_0uxS6XhQOj746
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX+aanHmMrz6e6
 7npbeemHfdNXidci2aFah5pSfHX+Jzw+YIXsh84c8miwnXz8n4BQvNw+xvHH8VQCbSTgs8tJUlP
 yQ7VGA/tMtJ4UgAP7Q1BWTTQNpTixYA=
X-Proofpoint-GUID: Ru_QePLIW73HL6hAr8_0uxS6XhQOj746
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040



On 12/16/2026 2:34 PM, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 07:00:27PM +0530, Akhil P Oommen wrote:
>> From: Taniya Das <taniya.das@oss.qualcomm.com>
>>
>> Hawi GXCLKCTL has an additional GX Malu power domain at a different
>> register offset from the Kaanapali controller. Select the Hawi-specific
>> descriptor for its compatible and register both of its power domains so
>> consumers can control GX and GX Malu independently.
>>
>> Fixes: 96352d319e81 ("clk: qcom: Add support for Hawi GPUCC")
> 
> Missing feature is not a fix, since this did not have to be complete
> since beginning.
> 
> Drop or explain what is the bug being fixed.
> 
> Also, I see no reasons based on this patch why compatibility with
> Kaanapali is being dropped.
> 
> Combined with previous commit which also is marked as fixes and other
> patches recently, I have impression you push things to stable which are
> not fixes. Don't.
> 
> Or please explain EXACTLY user visible impact of this bug.
> 
My bad, I will remove the fixes and keep it as a feature.

-- 
Thanks,
Taniya Das


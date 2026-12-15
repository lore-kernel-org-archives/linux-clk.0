Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346811;
	b=taeqfhW/VaL/I9YukL0QKQzeRXXSPP+jpFWCmUkGx6hRGf7kRl2hEgw67f/i86Ww80a9
	 kEJ3CgwE+0SSCaPrx9ZJkoESx956HWmNOKyx/Z0DoARjb6fkUEDO2pNh5HoskrVSKStOJ
	 SeIJGxgKgZL/l7uwhlLvH+S7AY9SoFrccqib7T1DzDN8Y6YXgQ1UDQKA8HwIA3omnwjSO
	 VfddNS4y7Jf83exksZ0vLI+M27B7P+W3NVPIHaKVGsVCN08Aox3oaGTs6y0vD5soKSCPX
	 wdZ09Qo6zuIRtkRhbfp69WbJC0A6jpNlpQhV43hqpZkplUOuMlOLEgZTGxJqN6qitsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=deud6xrYGOZjB4kN/aj8xTu4r+mHzGdLkhJvDdrZMc8=;
	b=m03cG7eMerWRbI8nY6a7sS8pYO9/1AV0JlztPXzoHPDJfnh3B5+YvtTl0JpgcthXrpiR
	 7jVFxp2LK5pNrGs8tFojV6cyoHQzzYMkQ2k44Qe/GOUkRko8wet6bySJmH5lnWafM84Yj
	 q2lqsMusE7CbSqQo6P9Xn02RmE/WEuQFj5+Q2IKhwbT6+KKOOebQm3tG8guY489pS8bsG
	 36DVzzqrK+JBWXjzdMAux1kO+BCxsBiQCyxGcgzJZvUVqlT+YJLxT+GHFgqoCPRL5CEAa
	 WizEsryPpBGIsefqJkEDvYUkpKXcxaZwQoMKlIE3eJOaOf7HFH0PvS5UQeN/wwEaYoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dwOORGVS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YfhwmlIJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EC4606A326
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20EC4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dwOORGVS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YfhwmlIJ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD14P43191533
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	deud6xrYGOZjB4kN/aj8xTu4r+mHzGdLkhJvDdrZMc8=; b=dwOORGVSb3IXij6g
	eHSXoShHJQPzWs+pCqy2UjXelNcX63NgrvOhxTlQUKb/Al7cWgGQGZmkcyFz7Oqq
	PTcR8+xHuBy0BkecB1Cfm3AbcwDhG01UUa1KrPM9MskJS+AfK5oG3WBr9J3kR3lF
	vE/R/z4DndvcRJ+X8Pdk+nmaqTThJOJ2RyvqVRzKADElSxm/JFWzNPGyX01QITqm
	l7xzq5S8chwTPPSO/on7RlHoDIiKlqwXjGihKmWpN0PCrvH10Yy7FhBwhH+pyAde
	ULeatXmknhM9/EE9l+wqnd/whAbI0DwonGbCTCIe5j2ICiP3OZUcz9V8o8nG9qiz
	tQJw0A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1y6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:00:10 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so1013651cf.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 07:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797346809; x=1797951609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=deud6xrYGOZjB4kN/aj8xTu4r+mHzGdLkhJvDdrZMc8=;
        b=YfhwmlIJrdEfspGg48kIvmUoDBcxV/Zp4rSyxoMhKkN7v13Quro07jZUAwSBy3IYZi
         xZWQ/4kV9xNnJ+Gazdp/JZSnflIBuipXr8jLcn6gxHIYyVSJpxRR3Q9tH1O/H6zfofsA
         LYsQtB9rVyxWgADAUuExY362gLeamLi7HXp+wNEnxn6JZFW9r1AFbPYBX4m4Ku+oahDw
         6jf1psm98Yr1OBqNDwUf6O1FfQkkdFI+jTlFS7xn77+alD77fn5wao2fGPxA6g5Y/xb6
         +vX5K24LyZGx5RjT+sFf39YQNKilt15hVVEgKm6A95jhH4c/Hpk1ItFWi9QKI2kYDUKG
         iEew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346809; x=1797951609;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=deud6xrYGOZjB4kN/aj8xTu4r+mHzGdLkhJvDdrZMc8=;
        b=iwmFl6IgtR/JlF/Q/ZZA7sx6MwAhJTwQwYdkCZGqxBv/P24xjVO470HirSTn+oxO9Q
         BRBRJapCsC7C4pLwlrWql3DuEyVhK9jsIrCNqA4teO8FbY3xsTc3a/TKx+yK5Fbccne3
         vRYsiZu/UMpUE1p0dObP2gRvL2xJFVI8E8OM2uIdzwmiacPTBYh4CCpBwvp4LlBX2D0V
         0emzuAtp3qyt6R0FTMQagZKhqSblJjOEzUBZNuQSBBC2Mmr/0J3rjvv6rshncjmoxvoK
         E5h0YpZYEbgcRwWSdjCyvuelGju6BmCg4k/fKDepGzoH1jAXFwY2JHoTuklxJjmpnYMV
         ImGQ==
X-Forwarded-Encrypted: i=1; AL+hErHPzqfIQOm1EtRopAOeaJqYd/mPjqnK02Q4YjwLBxNtW5JMVLHX0tpie/uo2u+LnQi+jPM9/Rktxbw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7ilgVeizuelBsjriB2hJNBjJPFEg6wvX1/xSh8/7xjPDfR3+r
	M0jPpheHNFWoium2X0HGXjXW5+kxyB60ABA2+D+UHHhjn0+DnFWOOEbZ+qUqbc3E+KF/nOb2HQ5
	rqG02jpVxjpElWjQefnd3cfQYh4kWv47bUDKkxnOhtV+vI8YvmRMzHq5mcuBPpnY=
X-Gm-Gg: AZFdTZfi6aXIjMWObquwjTijb9qwuaPKsKOfIOzhcWM8TDeHVLzuYR2XAyP05oNi1FT
	oF+06/eydA8FXbYdB0gNX/7obB+dLps/Wg7AaMr/yZI8Z7aoi5cABFfTUr70bDpIpDU3xIK6Y78
	UTrT/5/hCq1GAz9FSQ55cXV0ho8+XsS3D5K129mmqheMWxlXLAhXxUY1Efqd+KipfMfz2Ps0Kk3
	I2H2cA05lQCtgWsnvYM5myU4f1czlLNlrE6SFlYFe7SZSDtVZNUvaLB97Qbay2QwOCyg3dyRcLI
	MXbmajTGe3oI55o1dV1lC8dzUMwKsDsVL0A1BxYboMhOrlD2BgCs0Y7+eI5DYMsKVMtsuIGo5PD
	eRsUggtBfXBZTBVrot228eFZkcoJiYCG4uHQIV2eHiTBK5Bfb/VEUmEJg6lheFPOKsLX0IBI=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr240267721cf.4.1797346808883;
        Tue, 15 Dec 2026 07:00:08 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr240266021cf.4.1797346808054;
        Tue, 15 Dec 2026 07:00:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d77c4sm756132a12.30.2026.12.15.07.00.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:00:07 -0800 (PST)
Message-ID: <bf747ea2-a53e-43ec-95bb-a0fe7791fdc6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:00:02 +0100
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
Subject: Re: [PATCH v2 05/17] drm/msm/a6xx: Clarify RPMH dependency vote
 variable names
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-5-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-5-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX5zAu7EWPNuC2
 a1xl69OLVmriD6IQkwvHDMPT8iVAkwhap93Xkby0U0/KGySP9H0w9Ckr2glmylG4HpMV5J2jBzE
 /vYUViGLzOZ+8RtsQGI4VYMd3Qy/IEk=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2155fa cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=HSqLHJRYVueDq9Qs-28A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: IBJr0UWMYpzkbtuquGqdD173qQOr12-9
X-Proofpoint-GUID: IBJr0UWMYpzkbtuquGqdD173qQOr12-9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXx3LPi15slIPH
 FlwQ9VGrbft8I0vRsBIdgY50uJ/NqNmK4lmZBe8PWsKXHVa/cTxcBN/eof0nLNie/GgveDgVWMP
 jzOolmsdh0Qja7NfX6qVXs4+bpqg88UC9MczRJ+mqHUhFbEPix3SWxogH269EJRu85wIfSv7IO5
 HzoRyviBO3vkWUZGIWLog46YsPlowurCDX5ykh3dbXhG1zK7E2ZwNONi2mWXQrcfy7kxLYLmutI
 HUV9Eq8U9E00aIWKpTQeHHScNlbCVCRJyOX4FQfPNy8HLTLN9nt0WpZ2mDozysUh0VEiJknz6YJ
 L9H/YxkML+5qxeRcUxzDlJYPean6PCCSjQ2Zo7FHErV1OjM5b8lvKW2dkN/gULa8cFrSrEKoX6T
 p44beMs0gmpeWySGpFioLfTaOr0rJLw2yUOrg0VCyzfSyYb9E9qGB5WwOaT+xhhG0bUhWg9d8oa
 W1RMZ2HHnN+i8iEWIaw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> Use mx_count, mx_index, gx_index and bx_index to make each rail's table
> entry count and corner index explicit when building dependency votes.
> This makes the complex dependency vote logic easier to follow.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

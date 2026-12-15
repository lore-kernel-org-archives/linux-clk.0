Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347329;
	b=xOUbJQqw+yTAIl3iCyH5aueLrjB2fJMsLvgtPn+6l1ibczJIcG7M8dGu8mEZxXdBYH8W
	 EYGh5fWb73yciHsWyPIeStatQIFOR19az6IUc2zbYjY/jFcgARuhl5kbhsweXHG/GyvWb
	 EKybSrQDOfLY4zc0ySMJHStvATHd0biPrqWbqt/msqMVoxxFqNwEWkHM1IeZZPXBi/4ix
	 8C4PC52XTGMJBEH2vrUCDb49pbbGiE3RkwkLHA+K4f7yWQwN5Rsir7jUDWWXDkRtHMvtK
	 hej9V856lPkqn/UHvbcOhLO7ystKNkscIbEzZF9bFQEFA7zU8Byig18I1gsogIl/kUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347329;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=;
	b=RhwsOahox8x40vM/0txcfHByVqaWvM3egOCNP4GaeC6pnXkXaUcJfgm7nwXmH2arNbSr
	 A1Kfu505oPS0OHuoEVBfHeWzN4y+Joho7fQlmwv7h/WikuKhLF3MogOwz/UXcso/Xfw50
	 nG5JSDxprJVxsKNto0XkIkfJVo9wybNIzwsan6OJ2OmMbnFjKwcYdHBJ9jMrhOzjlXnsu
	 yR47mThIvga/P6fyeofJ9v04dypBaR/vLzJNLFAafJUG6YqobnY+WcZTQ5zs2OeFFFKh9
	 SyjEefi65hOIJmyITHlfWgAVN8zjii5v1RiAZucl1OXFAyVKyyvIzVMqa0ZA1l0a/5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j0ueNoXB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KO5g2u0S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2445E606A324
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2445E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j0ueNoXB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KO5g2u0S
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1WUc351446
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:08:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=; b=j0ueNoXBJhOeC0FG
	bESI//uw07de2n/tLCgOWCdCytbtHj1ViqkuWhb9/bMKXtiPrw8LfUBrcMdjBNIc
	O0yN4mGWmbsH62CnFl4ZdsgpoRYrruC+C3ddxsdzc2r/bl/txgYWupR/I5szQJy/
	rUYczggZtzrV/O3HJ4kEJFD6Qe23SdnVWehBlMa9j7mE5X9CJiabl64M6t5ac3Cn
	vqcXpT/j4LaxONnh1aY7bALRn+JzkJGhN1M27/S42d94w3VF42Cuput6/EHWf9tU
	2QVhIy0tUxNdUSAfdGTvMw1w6ysIL/U+cPOklktyJ4CGAjouM4mb02oKuHCAjs2V
	qSGfQQ==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gv1b5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:08:48 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862bfe16ce1so45442a34.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 07:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347327; x=1797952127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=;
        b=KO5g2u0SC8GB99ILdEc2cl4C8nBX15livFBcxmWcS1Zn2EDF5K7WClac/v0d6lqAY4
         md5VJcjYiPTN9pDt7Ay1SNZ8eGKp5CrWeD0beQFPCkrXhcNH6r8U8WLPyxpoNST3fTxn
         EkiUtZPDUUqb/wQPvNM2bh019YGElTqnZI64R/5jvWT4wrNeZw4uAXB5edXZ5eEA9Skr
         DMvOrK9HogZLAnn5D4A+HyAIvSAmDs6cgdw2tro8xOUck3lcOf4959ClK+nYCLKFREQm
         P6yYzKz1znSUGJ9ArEWR4msjjH5zFE8ObcpzhNg0glDNJePHGEWJ51k9GcgAkpTIsxJr
         rn7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347327; x=1797952127;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y3YZTGwDgF7nUxjBF7QQZo24XwHx9V7e3fqsIxIWiT4=;
        b=qkMvXyoWg7JEKg0Xhwy/YuOn7z0i5leXKjACj4jx1+PWYwQjbD+OQh+XTHgvyNFT54
         ACfrR8D2otUK9z3P80S7rAfACBf1Zczy0ryFAhyEe11FEJfdGFnjIbXX9KsN/AyWIGdG
         pYo3KwQ/W2xYsu+JmeeUUUHh0uNhuKFYozDH924GCRLezK/s5/cHyC4R7g27BtSfNt7e
         kn1xdCkvdb8G5sIDAx0s8LCT/ovbhQj9sb02ueFW4SQzUC8PGmovJM2gEg0VwicDTc4g
         cwYCkklyMWlXwiLeVDtTXDf+CyNU0x2i5jnKwXKqh6b4S/ejVD2RG4mZG0Mz+8X9VIbL
         AL7w==
X-Forwarded-Encrypted: i=1; AL+hErGuzR3kA9q936ZE5qmop7+2lc6DcG989VnxwUUYO0aL+TBsTB7EyXzjJgSWmCycVE6nXpunn4WvYFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoDfkmHsd8ZOQegmGI0hhesG0G43u3m8hBTozG3/4z+6es21gw
	pdlckUs7j89ZWOzmDnhUnDdpUeQPqbaSh7BxWfERKeOpjOLQ6Q/d0D/PvM4+Y+R1wX0/59gdhLO
	resUHLbX/UHvxPZwyaQNcBfnxzsNJ6FvWyUv9u6b9EpvCasWqXYTa76jxHefPqLQ=
X-Gm-Gg: AZFdTZd9G37HI7VTsHd2KaYDCnEsZ7S8JrlSRtHamSxVLE0Xl1++K5nMBkLlRnaZzKf
	xhKP3zj5j9479cejg8Q+Plcv2oFTOc+zZoB2+jeeFWEf/QfSmAZYHAKR+DkHeu4tlLDfB7/UuFz
	pBp93gCfayBpi9vj41feovgJfj96/Fq4kLO1lih6l8KW1nhtQ6J8MO/2pSIoLOD+ejXauIBNnWa
	PkPs+wyG0VCaKuGnHzbQK96oE+0YsV6diU0ck/tocK3+Lh0D/Rgii7jlNHPQZKS1encCSLEhc9a
	SLz405jAnSYF8HLvP/qrEd4oIgJ4VyELl2SqJEfHCAuqL1EBU8TvgDHTdkFsXrxdGT4M9mUyKtt
	03XbTUZ4iPPu+F+3ljC14YlCEAYdcVWC/iPJJ60nWEnJpyiq/tflUj257SJOw6m17u9eDCWA=
X-Received: by 2002:a05:6820:4584:b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71dfa0f39f4mr2352457eaf.1.1797347327257;
        Tue, 15 Dec 2026 07:08:47 -0800 (PST)
X-Received: by 2002:a05:6820:4584:b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71dfa0f39f4mr2352399eaf.1.1797347326782;
        Tue, 15 Dec 2026 07:08:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657893123sm70835666b.61.2026.12.15.07.08.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:08:45 -0800 (PST)
Message-ID: <45912bfa-feb5-45bd-a5ab-3797c777da7c@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:08:41 +0100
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
Subject: Re: [PATCH v2 07/17] drm/msm/a8xx: Enable CLX feature on A850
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
 <20261215-hawi-gpu-v2-7-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-7-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX8hC4odjimOVc
 qXLcNH89Dx6pwv+opQVCZVOp9kmKu1Qgf9q1bbHJHLYMxtKD4IVFbiwZq8n8g6Bhcva9j+KQEut
 HAbt3MJdaiWZzmitQBLqbug/oUd7ox8=
X-Proofpoint-ORIG-GUID: 4qpfIHlYeEx0zdPHDEiBvshkn7babQNn
X-Proofpoint-GUID: 4qpfIHlYeEx0zdPHDEiBvshkn7babQNn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX+0cUOn+nx/4o
 cr1fVi9LBhGs761U7ukKmg2M5PSwEmBBlwxvGMOB0LaBNCvb+MvVLd/Tx9Q2NAVc3eRUl7W+7e4
 DCKO7Nt5zkuQvSMgwlgDO7YYCcSioWuXs8g4SpX1dlXFhYMh5OUmkUY0zrW9JxJqNHHgd7Ocaa/
 P3l6n9nEq2yceCdnPANLV1mPm3RauSTXFjuOZevCbPfZjeXsfqQMv6KZVvA+5FNXiybIyrDGpdd
 i9oZtfJ+DKiLM712Ot7xEdvhDgrfozaDJDW4Yc7Cy8sV3lI7CcVOzozmH98DvZBiZ1nmySqZ/Tt
 xzRAys6Nf1hhHyJDwN5RJrW7Rt8zR/zpwMLyJSMN1/Y6gH4KeaMssT7E2pvdE+ZRk/eCfey49Vy
 6Y4neJtHEsOHzVNDa4fd0D5wXHLu3myHmoGqTJ2fZ6tY2euAH9m+wQLYduw6MQegiwUHgw1G6nj
 SklybjIJmtANBci/wQQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b215800 cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=RGxDf7idCGiR7t-Ynk8A:9 a=QEXdDO2ut3YA:10
 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> Add the A850 CLX domain table and the IFF/PCLX limits table to the
> catalog. With the HFI plumbing in place, this enables the Current Limit
> Extension (CLX) feature on Adreno 850.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

[...]

> +			.sid = 0xC,

nit: please use lowercase hex

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

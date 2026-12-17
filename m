Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514713;
	b=RbzjwppnF1JQOPUhMUmf8z75M6GqIoOsOHojtsURP2k3CvTjnasfiI700JpcWVvCU1wv
	 nIpaAofTsyimu7fS5QKHvZHUO4esbGyo62NetNwQouVLNUQ7qKMT4zTvYCZeVMyG13Zqo
	 +3vtNXn2ewA8J0YWE+CwT/VZtCyFfj64efwfJ16UOh+rLVefUxCxIHUyP6kH3n2q7YxqU
	 ZT5GE3XMgsDsHp2q8SQ0lWhRsbhfyPsGu8mzACpnh4O8qx1WI0+0lAKBuV55HCGs3/zJk
	 mL0RQefHNn+9sWNUQL00j7BYDWZoQyzeBqo2sUNRo70qpF93qhCd7VhIpJzg8997/fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=;
	b=bmCEG4ZrfnvDPRtpEbD8D+Wf7pI0cIGG07m4m9nRejLv8wN4AzBYqWfX60PUqE5AMhEk
	 TG0i/OApj3oNkoPU1BhbEdeDEHxbg+rzU7eu3R0jZbNMQYoDOQx5/wB1vtcUsPBVXbAvg
	 7TSOtAYG38Qy3+snGjUYRXDrEn1aH9TIplte4NW6+OfMKLx0MVz4zkLLfS+qVh9bX12tp
	 FY/mHgSrgcfJS+m8SC0tGEalloBVnEAzeDaFUcgxi+xKHnGc+dH9kO9zEE6E34LK/oELm
	 JqAhyQSsqhywOIlUjzL+33uqTeMOZaSxvoHn75YXixfn948iZmLxg06lETlkkvp6aYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QKsd+yZY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cStEMUdl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76197606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76197606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QKsd+yZY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cStEMUdl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQa3g4090551
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:38:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=; b=QKsd+yZYhIN6rpKS
	iov5tG4xEGwEXZX/3STlsOsr1kYXJKX2MGphHQNdQHa86vmzixf/H3lyCEOnIgip
	mNmkWKLxbigaDWC6a87jUx1AqMUB7tPSQSE1Z5IXN84rOzMnxuENgsUk/gIPto3b
	2hac2yzBzNTQ2P4bn4oiipSGU0o0C/By1ksr1R7CykGs0mFbtavEoWfTX0RSiu09
	11uK3OFkznjgIAn20I4UyCU18Y68ToV4kBSa+vXUnWzeC4vFgGMoirO8OQdCH0CT
	tRk/iBKAsEomDuBBq7u/7zPskICla8RL5k5I16WciIGq+bxKRngkazBFua47nxty
	LTsJRA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce8ugw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:38:31 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc781089b9so16877137.0
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514711; x=1798119511; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=;
        b=cStEMUdlU078fNozKH6wOUG12NlugoXR1NEd3/0sl+SPp+BTHE0VppoVPM7WqWDIkR
         xxhYUvjksTCqIj9VayDyDyGXuxs5pkK0ZRj1bPpIyd/sXDqEcWLc28AaZr60aiVxgAim
         2MmWb1oxudXaSH83lp6AaiCBckEtIt9qjcF4zEsWYQbZ0DKrnHN0uA6H0HPkniu0/1OB
         4sHVq6eBJRpK8QqEgPKZ85SQGgOfKY1t+pzeAPNzA3Kcjmy/UDh7nKO/69PNQiIWQOaK
         QVzHZFz90yKpi0yY56CvAWum6sIeopf6Rja7P4gaMPcW6bgd5aKusi/IvWlgK6GabxmN
         OXxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514711; x=1798119511;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yBOb7/lE60y07sBRwZHDxF75FjauN4n7fborKCnDtyY=;
        b=SUfHvk92bBb+QV9EtkvOAb3ipgjnWUI5Ppp/hL52Bt6IYy7w+NO9UY4sHRzlh8Dzaw
         fNw8HEODzKeGvch8FTJUzxaw7Ew4ynnh84G31aUyKhapuFQQzR82qDdrh60Sc0sVlSuk
         E8zsf46aXAfM9FEsVcPKNUBhJbT0IVnJbC4dR1Am+Qs7rREuVOc0TIzVESwvsV1LT7pu
         3VoDo8VrmbPv0myBjEDL3/6kXSyIL2qhmudYcE/z6BvM1gfCQuQHC/+is0w9uJEM36DI
         RJYYEl3t/vLeyrULB3CtGd0+/O8SyfqFqgqiP7nvAd3V2w9dy9VPXfsyGUHyu4zc3FNM
         dLTg==
X-Forwarded-Encrypted: i=1; AL+hErF2OATVb0jYLvO8vUEI9iZw7n90JNz1pFa7u/MOd4EmM44xaix/zGc0wnEoh7Aysh90GFsI/GChmVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfBIWkFQw8SZ01776p8Bg/MwuHdNKZ48v8WKE3yJiQ7bS4sqFx
	y7vg7bnpjHE2cOkbzl5TegRXLdNcnA8VKPF5MzjwlOPHbNGJ3fdOAjotg9Z+dImpwRNjUP/Z754
	ROIBU5/OAlPw3X56jywXRJlEw4yUFnWvsL14E80EnotN+WZ18OKgwUCpPQszfj7Y=
X-Gm-Gg: AZFdTZcLHCG0uPXA295IyTUyh4I3MXCOdSVo/svGECYyTXGYZwGO6GoCV83D+FXV3oE
	/N6QuWMDCfHZ5oLIWBlRQj7UmkInI23CtKr/shbcBu437giO0SNAKengxbp5VdEzUD8JOcnhXWx
	eFpgxjMhffPn4iNYVOCsVSL1EO26VQHdf5zToVAT+9pggMSNFyeDqIg7EwR7FN9105rvYzu/iYl
	0b1qB0ZfaXf4Xxu0I9XAIX/SXFiXk4g28r/vlTfOYiRNncXXBpNklkqnToTMjfNSR1vTXY8yWCO
	TN3GKal/iEKHPWBIeWmmXkuVfVKIKwhN2H38RyYw91hyXCAdg3vTDEG0Ergx+D3TSN6Lfd734OD
	dKBremjEO8CeKEcqdFrim4gO9JWL6EoPZrcFZMUXwkfYar4Tdnck01vtGHUpol22am3I1W3H+Pb
	AmfpPA2A==
X-Received: by 2002:a05:6102:a213:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dd6c1ab75amr457186137.2.1797514710710;
        Thu, 17 Dec 2026 05:38:30 -0800 (PST)
X-Received: by 2002:a05:6102:a213:20b0:7db:1f42:1139 with SMTP id ada2fe7eead31-7dd6c1ab75amr457168137.2.1797514710272;
        Thu, 17 Dec 2026 05:38:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650edbsm2843995a12.9.2026.12.17.05.38.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:38:29 -0800 (PST)
Message-ID: <12ee505e-b913-4c00-a37b-c2de85a14885@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:38:26 +0100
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
Subject: Re: [PATCH 5/7] clk: qcom: mmcc-msm8996: enable runtime PM
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-5-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23e5d7 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Y0N--b1nxQ2MQVehcAEA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: msVmxbKBYbGOxSOITVvgskqnkrNVixhL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX7W8Wt4BDUVib
 nOel4tMlsgkLpgNaxF1ViDgSApv7lkoe50EJmwJio9Fhm3TJlZRhp9TUz9EH/xu+sMae+ReNF5a
 1cAOOJDKuEYKncVFBD2z1MXKFgL7nmE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX/f+usn4/gFvf
 F4kAcbQFbiwEhht+5NPW+1arp42UkM9wt+BspIZONbh3NTvkGPyPSlqx75ogvXMxH9MODTudlh2
 GGzOaczE+7QJOkIU7vF9QHS3+c4V4r0D7akxMPj2I56vcgh3A4+IzFPIFzYkoFqrGVzaxW7eiv+
 sXjHjUOAyYWINkhBBH34iLrj48rL8rVqn3GAeBG1HoViyJOyNNnPMsQyTZKDxmLK++gcPj9U+ij
 LYDbhzKXvBhY1k6Q4NvqCA2NpAWTSBs7341B1ut8lK9FRJqPnRw1k3LKtyHXQYvF2zQ4GrwJfnh
 allbv01/JQH2iQRZeV5dbXZrL/QZ6lwfS6nvPXewXiblIPQm3gAcxM3nrXCwqqvgax6vR/BerUT
 0cIdyLftQi+yRYCPhsrrmjbSD7tz4U1OO56IJP76/suLGamC7BhqamRBD/LdFgTuMwKBHRwYW1k
 XOd11KSeWMui6W3npaQ==
X-Proofpoint-GUID: msVmxbKBYbGOxSOITVvgskqnkrNVixhL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170054

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> A performance state the video codec asks for travels up from VENUS_GDSC
> through MMAGIC_VIDEO_GDSC to the power domain of the MMSS clock
> controller, but the controller does not use runtime PM, so it never
> holds that domain itself and the vote does not reach the CX rail.
> 
> Enable runtime PM for it, like the newer Qualcomm clock controllers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

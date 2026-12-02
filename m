Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213901;
	b=ryckFf/s6+DF1fxioaxYijkNcboIUBupSaNAunxp2sUAKYvww9qJHxmuK5UOGNwLhJJu
	 qodaRkW3aifDt4EtZv/nvulnV7tlHxPtYmjdnOrHuo+VqylwNh5PItie+U1ps7lE6kJ15
	 i1VmtumVyeXitrybYyhZK3slbC3Bub/JvWxhMZ72UXsH0ebNhffr5LkMWh1RXeybHDPKM
	 awol93nB1ZCkz585SkfZQLHNY6cqSBa6zZsHQaxQWqc+onTG5acZbv08YCycyr4iXYLJf
	 dWoqI+nT1cytu7wjOBdY8YvqUHWTqWqm2hw0n7n5oR7OukzsZd0ZDJT5jLUHQjOt5Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=;
	b=jqxRe04DjKFnCsReZIwnMeu3ACREAed4RPev7LMuxmmVIDtMMtsSAWyHs9R7RjYtKojO
	 hIL3XI0r6+uF+sIZB46Jqa0nth7etY8h4Rm/F5qY7bz39yHBQdYCRJStEv3f3YAqwyHiH
	 pmzl78lMjwXenFEgRXenPHIEO/PhtJInIXbTmdREiCkUqh6wsk1sFBZSoiUyFBsR6CiQK
	 gsu8PqRFxnIuPnIjUzX1zPUkxWMreyiOpEvAjClKZSSNMRYbFEGjiNvTE/RHXLyAX75HF
	 x2YnHn8B513QSKvB4dxfa6EA5E8XxPY20QLlQc/GZz5O7cA28HrKhkenvWoEzhsi+aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afZIfq47;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kJWAsdh7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2769606A322
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 12:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2769606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afZIfq47;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kJWAsdh7
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BQ7Ak672626
	for <linux-clk@vger.kernel.org>; Wed, 2 Dec 2026 12:18:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=; b=afZIfq47ATvGk0KH
	dGsZLVBfSbagyLck7jCEfh3mlTZ43Y9jzL5sTge7UElS0TON9nb+g/vpeW1VDW3q
	mPob/GKC6AWMFmvEiSCQ3gvWaETgMCfH4x2bvjMLCxFYPbtyn/qJAvdp6PZFkJLw
	uZbrSTqcGX/3z3jNbyzk8VvFKYP9dN6BSF2ar7qC/cchHlS5kFRX0Vl2g/e/JSkD
	FDI8bSQVBstK/uvxj4q3GfL7N2TvZJvUA65XrFLdbHC/xKtPt/5qQHW6+rOt3ITk
	SZylLI3NjSgqP7Mv6Ln7y+3syaq9Eyk3wuREqy1k+TqG4yPAMxJOSHljfxHE7vgG
	zz+9JA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm3gj5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 12:18:18 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-943fffbc5dbso110222885a.0
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 04:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213898; x=1796818698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=;
        b=kJWAsdh71CysEjoG+eIS7jqYntUAVGVmBxXWqTh/xKCsclAtWvcACDw0yOeRmaHzc0
         I7jKVIusIb6fwSxIMRrEncPoZ79eePd830bu6hmdy5sl2QQMOHXlmO+5rkdgLam/6oBA
         qBWJiRndRYas+aD/QW8GwcCQmWGm8cRCTgV7wK10nT6Fi1T3txuzakvohhPqaUGz4TAT
         upxJwfxezuRnJxbbR2b8a6ivlIDlm6tba+0Dsi7rf4s3zbuYvHnhT7etN7tsb4VRmDm/
         ymLG5mGzoeYnexf5tLQGBvZMo8+UYaUZu7fHO/LfcWsekxJq6yE1PiNju+74GpHDjU/+
         K/vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213898; x=1796818698;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=;
        b=LeOlGFE9Pe/OIxulaIvo7sFA6JYbMiDVqOFTSPSaHV32uDdYyXnFqUjIjcdhVW09XC
         P1GP/tANpLc/gsh5iAUIKDhpYrN8h4T7+imEgg88NMIYL/QqYhUf+rtnGTeWTBajhP6t
         dAcJDnPmcxT2Tu+KYabfPOaUpDHpk5V3AoHl+eW4k2nJu9zP2CR20fC9FW3h9L5SC3Ew
         jHmiZ2W4z7bAWXrK2NX8a/wt/5qhqVG50+sReWYtnS1W14H8ZAEGA2hYQqFfz6W48op7
         2vD6SIwSHRMhQBQiROpJB1g63Qbtc6ocPt9xYKUPYUIeXe+1cehxcYrV9IIJUV+SpIT3
         kw4w==
X-Forwarded-Encrypted: i=1; AL+hErH3T8QVkPEW1alPU1JuA+zL2Qg+Hc2vW9INtGGSRiZdaEG5a9Z2s8awCoVgmh2ndQI5MYVow6k0jzM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FBeG8R2JX7YemN4UL3nWhU+SjCjtLP5oTF3tMJ1dxjmJZdev0
	iH5SdG4eJ8gzzNRgd9nF4EBSg854QPLoNFk0SXBAg2BRDYSJzf38yn9pSFs+v8pXyF5P/9TV32w
	QRyW+6WAE6pfqMrKl21A1VS52wdD58TKVTxZlSK12RG9obGgcrZFcwEHxFGmzWic=
X-Gm-Gg: AZFdTZd743Gyr7RuEA+9Tq7re+sQcKZKaOTyKtkJ3iFHfB9L4wBiTUT7q5jcv651vRh
	ohIQUXY2jSODWx6Ijm9CD9uaylaz42/yJZlWRrA1Y+lJYCrj+K5tlRuCaE474tv83mOZSdYO0+R
	BfgUdB/p2UiZNDw0Pv3PoXgJAKyV8t/yNKoI8crK025qoXeAj3P4n0neu1TI0ajZLks/zrouiB4
	xO6Qh5t4l5PUXPt75aXlyqy32+SMLaCDEkvSJGqcODIWVdDLOo8GumQiyEbAYg6E4JkRaR4R79A
	Ub527xEHJREi/MToPmqxhXprudNUeReXmKONurFVOKhoQQkveKMChJVN1s5a3MHgZh+npLTfiob
	E2Lktv57wygL79sC/Mn5zfPWjM24vZ1mstX4X8DQufETtHjynX5DooKfsPJbF3a1s5qxP3g==
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7558734185a.4.1796213898140;
        Wed, 02 Dec 2026 04:18:18 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7558727485a.4.1796213897681;
        Wed, 02 Dec 2026 04:18:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1342699366b.23.2026.12.02.04.18.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:18:16 -0800 (PST)
Message-ID: <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:18:11 +0100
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
Subject: Re: [PATCH v3 04/10] clk: qcom: gcc: Add configurable PDM XO4 div
 clocks across targets
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
 <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfXzPS0IG5d2kGr
 7knaBFE+XwLWbxqvG4BRxMZKCMZ8dND7v4eSGHTMse20DzzxdTCiu2CvB/gAjX8qJs4gbFZr0vc
 XU4gRay1Ni9Fr5QzfMLBvF9bGMxYNec=
X-Proofpoint-ORIG-GUID: x4SAPjtBu810fXLFkVPg46BqIcEPgU5H
X-Proofpoint-GUID: x4SAPjtBu810fXLFkVPg46BqIcEPgU5H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX4ZNuv1HUID02
 sOGp7Z6B6ieh/jETkoicD0pG2t8aI2YLPZrkf4Bw8WthL+dChNK3vKV6Abo8CfxQp7/2f2PW+TO
 cqI4oCU63sD+OdOdsdenekLr71TZhNKymoC02rxNPmZAhD2zzcWt/F+h6AecspVdyFTJe/GRbOz
 8NS6sUTg/Q1nWAqb+HU28n0waf3kCnJzjKzrV/+P6SN/1BvO/s666rYXXcF8x1gTrvKvqXlbJOC
 dStVgpTf029425uzmyKPcDgqCR38h8coJj2+gA2zr4gnAjLKXZFolt8yFWnmDTCDe/vkIvd8JpK
 uAVs7d55XXl1LL7Z104cNCK4EClaw1lEZ26IOhfmQl/EozYpKg0k83ofUfA/og2ALjHEPI1BUdw
 yUPkaI8GIWIOciFsGBRc4doJusYfTpU5AN2kl2AhAun7h7B0qgYz0bBhP9vVFYLXTepSvQ8qSMZ
 WdR/3qovCrDukxlrn6w==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b100c8a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=rkni7ciD8VbCVJYVBPIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020048

On 12/2/26 1:15 PM, Konrad Dybcio wrote:
> On 11/23/26 8:51 PM, Taniya Das wrote:
>> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
>> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
>> Shikra. This lets GP_MND select the supported PDM source clock rates.
>>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> --- a/drivers/clk/qcom/gcc-shikra.c
>> +++ b/drivers/clk/qcom/gcc-shikra.c
>> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>>  	},
>>  };
>>  
>> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
>> +	.reg = 0x20028,
>> +	.shift = 0,
>> +	.width = 4,
> 
> My robot found out that on shikra, the register reference claims the
> field is only 2 bits wide

And on talos

Konrad

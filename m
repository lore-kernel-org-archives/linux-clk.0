Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337652;
	b=2280m9kYVhXP+FOzty9xa+c0XLVkHPKuAqc0YOBwmKlYSysKE+kfpHsH+ZqjeimyTnEw
	 lPj3NYacFJ39pyM8/wjI8t48uBgV4BAYE1ShEmb8UVCkUzKRiN33MJYx13+EAUyJ8tPWv
	 Uo0rthLrP4YioeHWwfXfIIUhh7kw1j0Afpm2EnrAKmcqPQIhSm0Mn/eCwj8kEDvYLf+xS
	 BrxWXywiRsixbUZN0xdue51tvqHnqxq8kW3zwpzMrNSWrG3NZSfF21VFB+F+BNDsGAZbP
	 J/Nnh1tJGMbATBDnrcdBU+9DfA7daRA6wwPHG3ssENH+IDlXro7nnu39Xu5hrZ8bVhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337652;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IJIBhgGeEs7tUmyrWAXIc02x/TdLt+iiYWZCCZ5NPYI=;
	b=Hd4OMNJT+qP9ML13fGcU4oxvxsYgwSuzsP62N0w+FOAkipEVa5Igclw1N4g8qfDQstBu
	 C1JcGDCdecwUhQcNWlAM/65z8x2AanQovo3dYhJVJExLwh2JuMVUdBzKxYk+d5MJBvmDc
	 ++lS0QMGN5EmQJnE/unDOtZF7X04INF/4ZQQZNfZEOQ1saRPd/PCyqkTqP2z7NDVZCjMQ
	 aBZszQhGNOBvzk2Q67Hh2eDjhf9AywA5nVhUw4wyn5wFtLcrQ/NEHfHttUgvjmVGHsK58
	 ZI/LGmC7uCbInogDD/S7S1JB7Kmu8n+umYBFmBXzf8UTJvidilni3anCOAymEB9XT/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZvyE2eo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dXfit21f;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E08606A32C
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 12:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E08606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZvyE2eo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dXfit21f
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9NqL22932534
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 12:27:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IJIBhgGeEs7tUmyrWAXIc02x/TdLt+iiYWZCCZ5NPYI=; b=jZvyE2eoo59zO9zG
	lU5Ao72Y9aHn12lpQxB5jv8TPoupOFMwRaeVd2RUR/6FWetT2U4kIklh5TxrLWYK
	gBDMH98OgA3953Mvd7nJmSLiYPTUwe298IuP4Xh2z70yX7KZ3rrxEzQw3q86bYfm
	XKi6+wgn5IQojmoh8RuRL66TyqCMkoxRHAP0OyhfT6qNBwsfXV8azHsI7D0GiPvL
	F2M0gyoFP38trVTvVGQrSKoEKPG4LHs9QyfE7SahEgWeSCm3pFRZSjw/H1jVaZdt
	Pnp3CJhXMQ6llPwtPLA+8VhdrDancve30uI+I4tlqyZaRqtaQSQ/7Q9EGlFHYk5C
	fBLVIQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd529d7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 12:27:30 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602cdecf95so784541cf.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 04:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337650; x=1797942450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IJIBhgGeEs7tUmyrWAXIc02x/TdLt+iiYWZCCZ5NPYI=;
        b=dXfit21fzZvezdNbhggMEdJcGm6i0TyUFFMcnjURoRy1rcTHUucF/PdCRxz6lKbnz+
         sP8P1Oa2XHZCMr8N0ozQYpY4Y2bGAy01yzipX/oNsvXE7ZNH8ckc3whOhwrbZoFG9r2z
         uyo04cRn3qwStoqqwcZk+AxuSMnsA4cLi2NGlm/dxuJFiS3FzNLZka/VNn5svWhJLhfd
         uvURl2O3fYVf/agEyrsOxRqQoitM/avkUbIjFVCr2rxsSYD0YxbVLWizOSEJfjE5OKtq
         Vth2g2YVjEKlU8YipUkWsWlJ2QV8WKwD9e46NiFVPEf9QMJMVfupm+caEGeSmfyVZOWu
         0+6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337650; x=1797942450;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJIBhgGeEs7tUmyrWAXIc02x/TdLt+iiYWZCCZ5NPYI=;
        b=gybyNtfZT9aaxnfcxMh5vk1Rsoo4/EN3LwhaeznM4y5+Xeic0Daf59FMrGWA//7JKm
         W6ewMvndGgkitna6Pzzw+K1H9jL1jENS/bGkCSJQKAkTDPkh+uS7RhNJgH4gqOzUfxUu
         Vc/gAF3BOAD82o81bH3yd1+EAcnZpy/0vPafX2NW8cRltuIKcAfvKGoDEWFP7dU6LBOM
         YEOWm9Mpw6QEjT6EdIXVn6Z0oLV7TVfKcmYWWegJ5IGJDD4iIIRGWvJwv1da57aZCEv6
         vEp5v2+soL4ER9cyhVOjMl70sUqAvB/4bJm0GeaEtA8MNAW+f4zOfc0egqsaWhWd48Ys
         Q6SQ==
X-Forwarded-Encrypted: i=1; AL+hErFiAVmcQQcbfg7pQnFrboOsTlGr0Jfr0NHeFSQqBJ/1opkKSuqdFGUwu0kH8BPmtrWsQWaBNLCBAek=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZpWFuv9WxF4fnDnyaJBApNHoaF2vuo7RzDAd1+eSOpO9+81rx
	jfL2pdNgNN5yDxH9EszsprEPluybbmffgPcOHBJFSud+ZnXMAtdllv5FyM2i6M9nNP7N69zXJP0
	GiMw8hsfLzssyyREJIo8GZ8sCc5vn5m77u4ZXAKi+p6dpFqgkgR/BGsNND5atyqw=
X-Gm-Gg: AZFdTZcGCwx+vu/M0cS7Fgj9aaPMJ/t7Vfx4Z0N7jEFinwANZvZjBSnpaarS7QlWIiX
	PywGwNgXyFV8zDyVi4dK0GU7AdkEVtkkyai9fh80GTbi0TJVaPoOiOlIz7io3JF9RV9SlBsipS8
	TeygZFNG8N8wLcUppVYvkMcPgiLBxe5YSSd0XUr0C1iiKC+eZysuIue1QQNU318ZfIc7HJk7co3
	sD8Nici3ODdeEAjSUwx8rPm8pjVcAjtJjUBbI94nIlbtlNHwJXqgd9eq4QIArKnLDowcGWsvqfv
	xFR1nX+Ht8j02aVQAZrrr1JXDhMX3usWHXY6FrY2Z9UT+s5eTSD0DhrmoIRyT1Bo3UiWbpagHVP
	RCIAYax6bzVSUSAHWdSVUnTCUAbCkVjuY3ga3NcMauZ8HrSTjleoeC8aFgZO9Bb7eGAkLKwU=
X-Received: by 2002:a05:622b:3c8:b0:560:369c:1a62 with SMTP id d75a77b69052e-560369c1fddmr11461211cf.1.1797337650121;
        Tue, 15 Dec 2026 04:27:30 -0800 (PST)
X-Received: by 2002:a05:622b:3c8:b0:560:369c:1a62 with SMTP id d75a77b69052e-560369c1fddmr11460741cf.1.1797337649639;
        Tue, 15 Dec 2026 04:27:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d3914sm52694966b.69.2026.12.15.04.27.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:27:28 -0800 (PST)
Message-ID: <54166774-d513-4bc3-8984-725ef02986fe@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:27:26 +0100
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
Subject: Re: [PATCH RFT v2] clk: qcom: clk-alpha-pll: Fix the rate of Zonda
 PLLs with a negative alpha
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
 <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
 <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b213233 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=UwdpKx-fOaSEFqaQeXcA:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX/B5VNBkWR46x
 4ijG4B9dd+sNMhtG759tZ+Bkksq25Mh0hyywRmyTbDUi3zG+ZcO5KCmyqbtpZQdfvDueEzV/p+w
 hlD3EYdTI2k+5vecwx/GV3qyNv9RVLjawFYBuTP7CM8rvld68C/6rUy2bcj6c42HC9LgRi/ARt+
 5FeIBSbbAwSstb2QZU4EgA3Q4JB7J95cRWSpQPL2XLxY+3u3Mi4A0AhE3dYuudL5rbSzi74CY3k
 9Vaxd7WKw0OSaEe95I4ukEH1BYqBy26EUHIjDbmWK32v8ZfGhmd8Q4oy91Vc2AINkXQRz7TQ40t
 KLb6X5Pc0B33EhLLw1ExRG3g9AlbVzeBxVSzyrb8sZIVmo9K+/5xAZ7eoze9MRclh5WqzWf+QNs
 MFMAuwAgvd1drtiBRApp+bgfprKU0dE8QZV1/ItlODdt6INIiyWbkx63E4/gMWfo41Kw/4yjDJe
 zrwWpu2/gz2QBSB2NGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXxlCKnJy1wz+X
 XOctEYzZEehBmwwESP7oVSV4Bf4cTteN0WEwAQGaXAE5n0iLNxa6MPj4ooDeF8+/le7EDbCwrUM
 myJpScoModNl9M8sWXoihQSaANXSoiw=
X-Proofpoint-ORIG-GUID: 8sGDIXe10V0DxHoV_I9rtOZ0iRY75SGa
X-Proofpoint-GUID: 8sGDIXe10V0DxHoV_I9rtOZ0iRY75SGa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 12/14/26 10:47 PM, Abel Vesa wrote:
> On 26-12-14 15:33:11, Konrad Dybcio wrote:
>> On 12/7/26 1:12 PM, Abel Vesa wrote:
>>> The alpha value of the Zonda and Regera PLLs is a signed fraction.
>>> clk_zonda_pll_set_rate() accounts for that by programming L one higher
>>> whenever the alpha value has its MSB set, but both PLL types use
>>> clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
>>> For such a configuration, the rate reported to the clock framework, and
>>> so to all the children of the PLL, is higher than the actual one by the
>>> parent rate.
>>>
>>> Add a recalc_rate operation for these PLLs that takes the sign of the
>>> alpha value into account. Use the alpha width of the PLL to find the
>>> sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
>>> alpha value, which share the Zonda ops.
>>>
>>> Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
>>> Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
>>> Cc: stable@vger.kernel.org
>>> Reported-by: Sashiko <sashiko-bot@kernel.org>
>>> Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
>>> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>> ---
>>> Tested on the X1E80100 CRD, which boots without new warnings, but does
>>> not exercise this change: the registers of gpu_cc_pll0 read as zero
>>> while the GX domain is off, so its rate is reported as 0 either way.
>>
>> You should be able to test that on an x13s if you have one
>> (camcc pll2)
> 
> Already tried.
> 
> The OV5675 uses mclk at 19.2 MHz, which comes straight from TCXO.
> 
> For camcc pll2 to be used, it would need a different sensor.

Get crafty ;)

- F(19200000, P_BI_TCXO, 1, 0, 0),
+ F(19200000, P_CAMCC_PLL2_OUT_EARLY, 10, 1, 5),

Konrad

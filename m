Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515174;
	b=DnQEtcUkgD/rMgUdqQcbmnh0Y456mfcWKmNoOGqPHdLOZ4T09HydQOUoX0FeQskhX6li
	 VNBQQUwEmzWieL0VSCIsFhrJrhQ+VPgf150UPUZxo3rTFLJymWHVOn9f1FoxEeVGGwCQF
	 plyYSr2/b58WEsZmnIz/pTrx4zhxfopGnE4t9LG0RSUALQs1FpRwf4mvsTsS32paskhtv
	 k8NXSz8VpjvBE+MwKbDrlaDyTbnt8PiJcNHddjZ5zD5CEPro4DgzIX3tDFoICyO+0Ge7t
	 9WBTRaOWPlkaJ2BwnPbrQK3+VyLt6qXh4uYQKoQPc+dZiNzFMEJKPlNAuw98J1yYx+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=J7AbIdEfh/OW1tLa30hB3V6aWPHXwROIpXt5FnTk2MA=;
	b=wGw1HL2ULHVIlcI9foDXlcSSKqF8m7TpCqQwwfvrs6ywQnsiFf+tSdjNOo1ot1nW+ZUq
	 VS5OsykH51xz08smC2XNSMECAWvKBIqQdDq6bTfOUxm9NZ3+d4cwOlShBCBm9ScIfuDdj
	 sf8IcsSkF7d8WyzPGm0QFTdCmlyb52y73rS4jyg81gb0NKwgNa+qEfuAUYp2geD+L/WVI
	 j6r6ZKMquq1BwgCvLyuqlBP4U1PJnyosV+JWcaYX3bHd5oY360ENZSvyXpBhgjPEhddns
	 Wc+wVhhKD/ZduATijy4KKANcy2DCSIg1H6ryC3XHgnYQ7b/u8qijKDYvwAD1w3PWR5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3gC8syz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ep5nHc5r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78298606A329
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78298606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3gC8syz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ep5nHc5r
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBR4Lv1023418
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:46:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=J7AbIdEfh/OW1tLa30hB3V6a
	WPHXwROIpXt5FnTk2MA=; b=n3gC8syzIWHFxI+7ETJFYE+GzCR4MCnOvxIieyJZ
	0i4XwsxRBRdRH4veEVqqspO1Cn9Ti5iViLqwnJC5Zf+GNVbtGRvDnK2gA1jQ2cal
	H1eks58qIdolX9MHoNiujMfXk+djjXl7ANpqp4UVp7mDYS03xaJ31haGtrgiRkxf
	es9LDYhqHgP4TayuRTKrN9q6es3/PCgDUM9w8dWTmvET9C0CNJKxy35wDbvN3T3e
	froVKcUomM0+aAbpPqvdH3j6SH/YJopWXRG0VGIBKYfm569kgFktyJDptQ/Lvxh1
	26kxMwjcogCAsblQlWO/q9r0TaLvg4tbAqrG5JnNIeruUw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3tp5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:46:13 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1baa3f9aeso562487e0c.3
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515173; x=1798119973; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J7AbIdEfh/OW1tLa30hB3V6aWPHXwROIpXt5FnTk2MA=;
        b=Ep5nHc5rjHdIPCZmoOJpuCZsB6qVoD1etzEMtpIF4bKO9lR4upY8QfQVrfHxqy7cEx
         wI7ra26PRq2b0e6y2WPla7r5IWFooT1g+iW8aNHFejAhEwcFY1I49KCoYBoQl8VhtU1X
         M2b580FxQTNo+hfsLVhX/YO6dTwa1k1kWO91vRqn8E+6oPI+PUv/FsgBDitVde8Up77u
         AE95oyuaPUOsXtZpfyhTMQvq4kvIwzo6PDgR2TZjXeRL2xNTbYAq+xQuk7ZNujGsRDD2
         CYLgsihfZ7Yq3j1scvhmvJoQI5Ckj0Fj1Z/RiPRWXDqVoYsFugKWwztG5Rave6vP2Wm1
         TbKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515173; x=1798119973;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J7AbIdEfh/OW1tLa30hB3V6aWPHXwROIpXt5FnTk2MA=;
        b=lsDKY75gMqiduj1/nL49+rpw0yz3yo+eKYsV/ajPmAlWYI72ARlKJ3Q2Uzrz/cycmQ
         Ib9VF4e2F4if29mhpEXcnZWNLPvx2iMEIwcjeb2VVcs6d8CaFgI4n98Lgo6iR+8J/5l9
         joN/i46p9uiU5j+Td8d9Qvl21wtKCVHSGaK7Fzq2euisxSVUTLuZt26zbzjK+Ce/4HKq
         7gquUYfJj0HOd/CaXcSK3cdUpq9SODuXqKPhedDglf03VcJWNOrz+PId6ItaofsMLc1I
         fKUl9kqihsgUoYgExR1XlDe+QUr3Uv264OscA8pL2x/I4eoITGAZbq+Av+Rx9Ql/OVHD
         gymg==
X-Forwarded-Encrypted: i=1; AL+hErG0+fDzV8NJgAhEjWKDgkG8oSOJsZZwlZzGl/TH+VeTAOHk5Kr4nLbLkYbVbk7M0omrx54vmVqkEyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uElG+IBrtTixftuSsbt4ivEKTor9Nh8YboFmKbLkmgsl5jD1k76
	NmlyKwdM9hfFvXxlelwXy/StItRnb5Guj/Vp+CpO2/1vbJuFs4UXvKuNkk++A/CcdA+dUf10c48
	EXkYDE3B5nyYP5l28HjEpY9O60uVPyYNV2l8Ykyes2en8L/d22ek+KOg9nIQ8AlY=
X-Gm-Gg: AZFdTZfoXpt0TNEJQqXeMldQgTUmGe2TgtKd4M5Lfk/GuXpNFi5VKSsoBUHCGe5q1kw
	jZUIj9Z2k6P5l3iQEToGNJFRSKCIOEMcQFWIE/J/FT7q/xCYnQmIYFh5kP+v5MpNzfSaUGZP6bL
	c7MpPtPB/MdXELl+x3vbh9S/HYNvfAwXBoTThwdxuOG8Lm+xsK24O6VPdSHESz3bLL0M/MbE44C
	Ql0M0B/ClR0JQa/auRjMOM+bKjdGRfnCAOxL0X1XnP3I5bih8huEC5sNIFFFJwMr9ViUZzVP7EL
	HQQ9QT/sNXy759ks8Yl5/QQA2j0s1vKI0v2m8hRs4N6YP36+CGTYpzm/cFKLANkESN3NwkwTII+
	rGHJtPhzz36NmJyb8K1UIbiJx2B7AfhXv6HCpL3r7XyHdb0YVxqnptsk4STT47CclkHihM0m1fe
	4k
X-Received: by 2002:a05:6122:e46e:b0:5f0:875:15fe with SMTP id 71dfb90a1353d-5f1bfb7d0dcmr714523e0c.18.1797515172543;
        Thu, 17 Dec 2026 05:46:12 -0800 (PST)
X-Received: by 2002:a05:6122:e46e:b0:5f0:875:15fe with SMTP id 71dfb90a1353d-5f1bfb7d0dcmr714478e0c.18.1797515171984;
        Thu, 17 Dec 2026 05:46:11 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm12569109f8f.31.2026.12.17.05.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:46:11 -0800 (PST)
Date: Thu, 17 Dec 2026 15:46:09 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 10/12] clk: qcom: videocc-glymur: Add support for Seca
Message-ID: <jcnaegmnnbq7wjuafhi2fafykpj3ugfjrnbbetklrz62yxmdet@szupchvxner7>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-10-9ecfc2684fc9@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-seca_clocks-v1-10-9ecfc2684fc9@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 5eykt1Lk6K_SeTZ4GcjVHplQ0P2QwsMg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX7duqYXAN1zLB
 vv66tH9SZt3ae8CXkikZNyENx4vMlN7Qv3obfuvi/3hMI847NOfL43KvzcX0gVO5ebMWzqMBn5+
 EsUVOse9XPV/pw0QyjRjJzjwbwdFOcwRa2JGxw2h23yYVzrTxGRY+IMgG1zQgWA58KmBWIJQmu+
 hkKAWS9RC8tDYaE/VF5DjVsfLU19az79bhydM2wz1YcesYxtHLRVcMN0R9HH5p4s8PoYxrGIlZW
 L+lJOOp/gTTDFU6UjqABPpm7Csu23dJ/gdcUXGWmENm1253kkHiinxmUTTkC3tVSRXG0wnjL+pF
 cibq8w+DjChM3KdimwYlr/NKA9oXlSOcujsaruH3YZL1nc9KxXLVv6CBH3df6hHdjTXoZqGJ8zL
 FU+irD2ed35EnY+1Ht2lFYEN8/au839mf395cEMlY2J8zr9xHsEjKRCFUm3oD6ikljdXj3zi8sP
 fFQtdVifVNaobPrT+iA==
X-Proofpoint-GUID: 5eykt1Lk6K_SeTZ4GcjVHplQ0P2QwsMg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXwfOKC/ELySP+
 5+pgTrymU6i6r+nJ50u2M8Q6+cc3kLeXzDmrgHcyyKH/UOj2IhFzC8vuQXtyU8gwcydKGHIRq+o
 2uamWKxKUDkoG6DrkbpjfBDi3fKSHLs=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23e7a5 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=uSIwgPZ6QGnc4qaO15YA:9 a=CjuIK1q_8ugA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 09:26:12, Taniya Das wrote:
> The Qualcomm video clock controller on Seca shares the Glymur video clock
> controller register layout but drops the MVS1 path and drives PLL0 as a
> Lucid OLE PLL. Reuse the Glymur driver and apply the Seca differences at
> probe time, selecting a dedicated descriptor.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/Kconfig          | 11 -------
>  drivers/clk/qcom/videocc-glymur.c | 60 ++++++++++++++++++++++++++++++++++++++-
>  2 files changed, 59 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index b728ade0e3edbd65feb42d9c7bdc6a58dabd8c60..0db68115a9ff45f4818be10693f5d53a71363ffb 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -363,17 +363,6 @@ config CLK_SECA_TCSRCC
>  	  eUSB2 PHYs and votes the QREF supplies of each path.
>  	  Say Y or M if you want to use any of these PHYs.
>  
> -config CLK_SECA_VIDEOCC
> -	tristate "Seca VIDEO Clock Controller"
> -	depends on ARM64 || COMPILE_TEST
> -	select CLK_GLYMUR_VIDEOCC
> -	default m if ARCH_QCOM
> -	help
> -	  Support for the video clock controller on Qualcomm Seca
> -	  devices.
> -	  Say Y if you want to support video devices and functionality such as
> -	  video encode/decode.
> -

And then you remove it here. Why?


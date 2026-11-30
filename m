Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019932;
	b=rQ0hXi7v0KvXd6vTbeiM6W0/6NT+G8v1bnT00Ur+mxsONYbGHldsG9NE7Gt+/OJGyVMG
	 Y364i7fDuUb+PLhvHmoTQV03oqp1/4J6T2W3cU+rdy9UjiyTJn68CHSLOmLatKo23mRwU
	 ri/P0mWniTX8ATLyqsVjN4nCn4RCeiWYpYJyyB7D/rGs0ucsKkvcGTO0e52rFbQkNCmML
	 YampRhC5mHNC0SLD8tzW3WYKv0Bn1iBSfXESSoB9O4SvDt1rLanEaijm1m/p5oaVEETt3
	 zFmujQlE4WITGHpFu2uEAKndTZehrvUWjqGc5tCbAaoLNl/iGGwPojD5rZzjuYqrbTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IhppyCvfH6OUAId/hBJGbFpesLVFPjcHp+IjobLO0IM=;
	b=sqvKlYoHa2PqJEIUMjbSLQ/m/IPmm3aAmm0AM/wf9L4LTrwN0xR9ekKWip6ibTFgd8Ud
	 SwMZtEXLYnZiRqvig8EvQM3tFtsH4LPXDQqgOZ5OWu39IYMumblfvi8xntO9bpfQt4ZKu
	 wHMbDNoolSJ1tBzbV7k7e3jAUmKiXOS4rnZB4WKRvfoFkTP9BvkHmRS2WfVxxM4M6NIdI
	 CQORmK/sZfEF7PabA4Rjktvoo8pC9nN/Wz69/wq7Ncd2t4CtlkIZDVs2wQvDEgSmf8Cfc
	 IwMmGDsnLsAuvrq7TsDD9Z6rX8igbihCxeGzLPLGX0phDnP9f2R4Ys9UZUbqvY3wO7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSM5XxPM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NASSMHhp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB424606A32D
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 06:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB424606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSM5XxPM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NASSMHhp
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GLVN2653317
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 06:25:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IhppyCvfH6OUAId/hBJGbFpesLVFPjcHp+IjobLO0IM=; b=YSM5XxPMcsZqLTRQ
	tKW8z4/4qOA/UvVRzcumKUPoOKUP6WsIkMa3MO5ROTMAa6qFDqPIOpuNzoqymql+
	GB/N6keLUVMYYR8nsdB9cFMeuxIiriT262+S5R5m1Uf2uxovO/99OKVD+IuxPcn8
	ysNOxFUtnccZWutt44FlS3eu+dRioBxfxeleW82LUgyOdVOXKMxARR1PXdFMCB0P
	c2vv05FxSpjpNyLGYALUKaLEpJqrkj2cIq/1bLhDf1cFYrUgMwql6fGAw7MzjpUK
	NY39r26qLFcEXy36yJbIK70qaXHWz1VaoJFMEAuUm3qn8qU5mSnGMA/6HC4X9znF
	utBk8Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnen8dy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 06:25:31 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so2244330a91.1
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 22:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796019930; x=1796624730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhppyCvfH6OUAId/hBJGbFpesLVFPjcHp+IjobLO0IM=;
        b=NASSMHhptIay7WoEJLox7KU953IHHqP4uG6V3bBtK2BLDYOkDGtYElMNGs/uteI9di
         4PwbsW7lUB7tLBNvJKuD41YSBGjlcQgA6po2GCrs3V0/R6vpxy+1eCpyxRzo0kOKkN0M
         EXcu7sYIgPGDvena1i6nAdLjL9z5YFCWRIsoZeKWYf6i/886+iw1WrNTI9pi9EhVVEsD
         O4OAkuLRhJqrN6/+TR26+inM7Fq0I3b8LlEL8c4iMTDiwPNhQJLAZ6Askg4lo49k65Zh
         LdUP++UZaGbLEJivS87o9xUIw6y5+FWQALxrE/KKmdB4T6MAn8FE0yqNWIPr/zoHdzy8
         JOJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019930; x=1796624730;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhppyCvfH6OUAId/hBJGbFpesLVFPjcHp+IjobLO0IM=;
        b=uwtzbcgSIV6BhShj5Csy1TfnymXkk9JnUAtkvY+zL/osN0mxhuibcRQnrpG32cd7iN
         R6/YhMNAfr8Q6+Vb1zeEwBEot1dibpPreQcn0Ys7BTWBeghs311ED6aUk6FNC0OVxDBq
         wdrtYn7UB7iEicMTJyt9RCz+C3qC0IxDV8YuWQG7ia8Rh3es6k9K1ios1st2JNDB9TVR
         WtuFOqf4+WEh/RUL+1PZYjZNIW1cyflpSAnHogmlOnt9WZ9Jai27FAhgVURRuZHUY5wj
         0v036hZB/FYtrmOoKHqRMOo8cw3prIogvwzAXj8Tffv8xkJoaRhMqmdp/prIiI778Df+
         KJVQ==
X-Forwarded-Encrypted: i=1; AL+hErHXexHVI5+aqtlWuDkhefPRu0ASXrju6EK8m/jfZZPCQlxwf8UtB+Xm/Gqqc+E7sC6YmXHPDmFIg94=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VJ1KzWPo46O844RvcmMRTmsDoIfme0Uj+0Hip+FOzAkeFAGLl
	hrntUbF4/vcHt+rZer9OnG+YKh88NZYnxmWahlKFoGSGX/TZ/9LE/luD8+/evtkrsiCETJuzQss
	GAdqiXImT8GfCjsuAEIoPU65opA8TG2EJvxTyjgyIOrlprFDTjYjGjTNO3lD2J7M=
X-Gm-Gg: AZFdTZc9ljkeM15PkS4CBohABTcMsAfKKkz3f48OIEztsdp/w1X8dUwgO/iYZFyGKHp
	UbhcLhRYfRzkEpvtzf6DYLzQvtmA01Fg142Jt+bZ8zTAK5uQTswgsQkVmG+VUemQs7ZN7/DAIxf
	uj7IL7JXWd7ity+mdNkgY6D/cwUEuodR+H9UmBcgBlOsw4QlFbkkBZr83Dhwr6bgtX7JXXwPfh+
	GpFhXlkBTksnH1fgNvkXyqpYj+z1G3d9rUPt8lc9wUId1j9pkC1t13T6DvJTcTN/Jc6R8S7rnYM
	K5jD9gHSAZM3TTzjnUhb6aWDqGIcaPCrBvzEybllYb0a5xj4oGgobTQriYy722nULGhIjeITJWp
	3ou4IM5B4HXeNgRA0NHjsUBcF8ioNJZYsgiVzLLyq677rBgGJSpfgobOCP+yNR2vC1/Stas3sHz
	75QsbS3g==
X-Received: by 2002:a17:90b:1802:b0:3b0:9f53:e8a8 with SMTP id 98e67ed59e1d1-3b41c959dfbmr31695951a91.52.1796019930398;
        Sun, 29 Nov 2026 22:25:30 -0800 (PST)
X-Received: by 2002:a17:90b:1802:b0:3b0:9f53:e8a8 with SMTP id 98e67ed59e1d1-3b41c959dfbmr31695936a91.52.1796019929943;
        Sun, 29 Nov 2026 22:25:29 -0800 (PST)
Received: from [10.217.216.47] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm50803918a91.4.2026.11.29.22.25.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 22:25:29 -0800 (PST)
Message-ID: <363a8b32-6f11-4da4-9f67-c7f34599ba8a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:55:23 +0530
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
Subject: Re: [PATCH 6/6] clk: qcom: rpmh: add RPMh clocks for Seca
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-6-1781298e658b@oss.qualcomm.com>
Content-Language: en-US
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
In-Reply-To: <20261127-seca-clocks-v1-6-1781298e658b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: zZ6-hkjk3s2fTv9zgBiKJPLPWkyzvWb_
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d16db cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=XUxELRk0mu9mbzZc008A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfX+bTVHUoyT6/b
 9MGTzJpogzYxl7pqsflFedSAvElPSBlYJvefr26E3n5t4a/+N9XPvUe+sipNfhtScX1B12uu/F6
 gyqZr1fspp/6/D8gzDcp9DKF0BJJTrT5wOiD+huKCtvZUMwokTWvsdtTLKxqMfOpuvxrwe18VYX
 j5D0eMoDEYzbJtgXpQJYwDRKNPQiaMyGJTXKKTmLZnRNpaN6VMNk7MiD7IcWKHncJH4UzFH5alF
 kFg8PDKesMy96OR4ZhUL68sqlPeQfEYAqMzhrN5MftPACN1I9WPlXja+x0elI/+MaUshcO+0J/2
 2vqY4hFkU+pzC1Mg79+OYKT6x//zDotd3iO9KGRms//w+GQ1ymw3ZRqE9KrtyFF3ZlT5dam98bL
 FvBNY0ow39yKCh19oSgSxMo4jto8llVu0Zz+kFii0/Xfmo+8YkmSa+FQlNsvQp/ZmX4p7OukTee
 ZN8ikRwXw+dp/VzTDkw==
X-Proofpoint-GUID: zZ6-hkjk3s2fTv9zgBiKJPLPWkyzvWb_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfXwT0p+sE5G16k
 Ryo1C4xB4vsNa+F2fIhUafJUpkXg52lzpAIXD9A2ZlzmcH06yBN9JBJ5IAH2qfg0g7bmf63/RuL
 n8LqQlt5L94zq2fHPPTq3hEiw17/THs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300025



On 11/27/2026 5:11 PM, Bartosz Golaszewski wrote:
> Add the RPMh clocks present on the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/clk-rpmh.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/clk/qcom/clk-rpmh.c b/drivers/clk/qcom/clk-rpmh.c
> index 68640e5904a6484a37d48124f9d253d15c9602e7..178f39ca3aef8bfffcde2b7065884d1408eb24e1 100644
> --- a/drivers/clk/qcom/clk-rpmh.c
> +++ b/drivers/clk/qcom/clk-rpmh.c
> @@ -994,6 +994,21 @@ static const struct clk_rpmh_desc clk_rpmh_nord = {
>  	.num_clks = ARRAY_SIZE(nord_rpmh_clocks),
>  };
>  
> +static struct clk_hw *seca_rpmh_clocks[] = {
> +	[RPMH_CXO_CLK]		= &clk_rpmh_bi_tcxo_div1.hw,
> +	[RPMH_CXO_CLK_A]	= &clk_rpmh_bi_tcxo_div1_ao.hw,
> +	[RPMH_LN_BB_CLK2]	= &clk_rpmh_ln_bb_clk2_a1.hw,
> +	[RPMH_LN_BB_CLK2_A]	= &clk_rpmh_ln_bb_clk2_a1_ao.hw,
> +	[RPMH_LN_BB_CLK3]	= &clk_rpmh_ln_bb_clk3_a1.hw,
> +	[RPMH_LN_BB_CLK3_A]	= &clk_rpmh_ln_bb_clk3_a1_ao.hw,
> +	[RPMH_IPA_CLK]		= &clk_rpmh_ipa.hw,
> +};
> +
> +static const struct clk_rpmh_desc clk_rpmh_seca = {
> +	.clks = seca_rpmh_clocks,
> +	.num_clks = ARRAY_SIZE(seca_rpmh_clocks),
> +};
> +

I see the clocks list is same as nord, so can we please use nord as the fallback
compatible for seca, similar to how maili reuses the hawi clocks and this change
can be dropped.

Thanks,
Jagadeesh

>  static struct clk_hw *hawi_rpmh_clocks[] = {
>  	[RPMH_CXO_CLK]		= &clk_rpmh_bi_tcxo_div2.hw,
>  	[RPMH_CXO_CLK_A]	= &clk_rpmh_bi_tcxo_div2_ao.hw,
> @@ -1155,6 +1170,7 @@ static const struct of_device_id clk_rpmh_match_table[] = {
>  	{ .compatible = "qcom,sdx55-rpmh-clk",  .data = &clk_rpmh_sdx55},
>  	{ .compatible = "qcom,sdx65-rpmh-clk",  .data = &clk_rpmh_sdx65},
>  	{ .compatible = "qcom,sdx75-rpmh-clk",  .data = &clk_rpmh_sdx75},
> +	{ .compatible = "qcom,seca-rpmh-clk", .data = &clk_rpmh_seca},
>  	{ .compatible = "qcom,sm4450-rpmh-clk", .data = &clk_rpmh_sm4450},
>  	{ .compatible = "qcom,sm6350-rpmh-clk", .data = &clk_rpmh_sm6350},
>  	{ .compatible = "qcom,sm7250-rpmh-clk", .data = &clk_rpmh_sm7250},
> 


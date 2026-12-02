Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198780;
	b=NBnLba8KJcAyB8EZUvjH1qKZlCQBpFPZUUBy0CHAAYnFylV6hwN4eDjn8H3mu9C32ZQf
	 0leGGmczCw2sBD/NFKIp7DxUOKgBRkzoukCb2Qxn1hXgfyQOLzOoO615qroar1l4EjNX8
	 L/QW7jhanAe/Pmf4jswbSDPNuW9D9LcI1B01dloLeAcHZC+BB/GlA47ziQuUm1zd48YQm
	 MNT5tWNz7PiwYaVPDIgzQoV2COjLo5eENoDoSVhtT+OBGDZEH1i5IE4JOsqOtcDQODzd1
	 KOm7RF7zzN7zLvp0CpUSpALk94nHUBKobfuujRvO2P1+8Gvarjokeysy9Bcfx3vd5JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198780;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vdPeOEaewpg2Qop/r4VVl3Kfx2kKUqnhazvPVVCfJ2I=;
	b=H9dxLnhYNJRPCP/KGGLOj8fwdG9prl3s7ntWU37KUh7BQOAKhUQ3f9uAM6qYXwCRTcFO
	 ZxmVC0y6t3fESkTNMvPhJwG9VtrodhsdSB45UFGDsgKfTXijPsUfl8a5CAnh/DyqsYgEP
	 YbQM6k8b2p8Y8E4SaH/7V2kyGJ71hcbbv0sk+Kw0oh85wJmC33XB/UNYX+ApqanIOcP61
	 IHpgez4n+LsfvCeWs/T2MHtDp+aYyU6aeZRW0+Nx7fBgi7KmIVxE/DQS4HYxdTQqA97uW
	 Ec+js2ZjDYdC7RPumP6N4AaEqHNP44N71UQ7/EI1r2D8+A4uEUd9RTsYFoPOWFZoWOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RAPDEfXw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fja2i5VS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B64606A325
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 08:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B64606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RAPDEfXw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fja2i5VS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2KV854615
	for <linux-clk@vger.kernel.org>; Wed, 2 Dec 2026 08:06:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vdPeOEaewpg2Qop/r4VVl3Kfx2kKUqnhazvPVVCfJ2I=; b=RAPDEfXw4avDYvaK
	6b1D2eSoZpSS4VcEXRzWhh43x9lTRAr8qZjVu5+a770h2CimK8N3j448IGcnpyea
	5D00MllLUOjTokxtXhs9l5X92Pm4zdb4Cetc4mvVihEOugacWP6d2vVUc9hJtCxL
	Iu4JXiHW7T1GLK04lukq+LccJK8BkWv1LAllRyUhv3OeIpuUIagkGSVaes6RzIGu
	/cHquCrHoOkyveaLaJj7NYV8sSLC1iSswRPAIC80hvzfTKCLbi+VyHhUbCxCunhX
	TeqZYrJMLzOmQuV7mu7jLVFhiIht+Y3WSZt4OmnHwIm/BDhoflBKBzCJ4g3NzCmX
	b9qahw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyahad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 08:06:18 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a079256596so9277314b3a.0
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 00:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198778; x=1796803578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vdPeOEaewpg2Qop/r4VVl3Kfx2kKUqnhazvPVVCfJ2I=;
        b=fja2i5VS5UYtb8jkr0A9eNAMVQwcU4IwUECnfqVX8YDVbi/QF65iB6P+kgBGWdrpc2
         3mYBKIJwpiOPjJJ5vNugUCfq793odaRvoAATEqh46KmuHz5z7vkc79s6da+ALJYoAsGX
         rU/EschLpAfTQc13taO/Ox0QI2KIvFQ6L69OiZXzlCKwOd4uvEgc/5JMQbqUXBmO46yE
         0tj4Tc/wJfPU5coBu/hduynOZExas8HreXK+ZolFfjGVF/JeEzSoGpG6rt9PRHVYpWTA
         XEHzr+OWsdhIQMXgnixL0gweYwdlde4qgSZ2lKlpoUBKa+Dip8lhxheiIXsoXLVv2IK5
         NmIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198778; x=1796803578;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vdPeOEaewpg2Qop/r4VVl3Kfx2kKUqnhazvPVVCfJ2I=;
        b=I9WLhnMPXG614gveCX7OAyP2YFFhi0XTec9KB5NSd4V2yL+uiE/mqJkehlvJv78Rk9
         WofRXmIsDJv8/O2n4+B8prJmT0b8OL0jNH4t9PkUvhEnVOeT1+n35hKRhoOP89ViA5gJ
         jTM0O0HCG3M4dhj7DI/DLnFsF7HzlYKwHVmD8QhMKSCEcHDB1xySkwXHSEayDxLjGq1/
         ziX4F0siBm2Ajiyp8caCyRHDLvvc7x4Mpkbn+2x/6+2p/7E6bzegg2xa//RzM05JHeZH
         +EuIKb8ed61UQ4nYwBWbALgpyyiRd1/9FRkxpLeuO3rxLXGODIMkhsfjg8PpIHpjRbpd
         48qg==
X-Forwarded-Encrypted: i=1; AL+hErHKqyNZKagmDd94UAK/nZudd1lZctU2m7lF0naypVJOxvBZam6FHAVh9jvHXlAT0fUrWp0BJBw4aF0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8B36veyTFeErGicvm4OJFP540KRNoJJyvPnFf5+6Y3c9AREUxY
	T7hzGtRgJUciJlvIlJ3qzWeFnHxmvUIR/Vckvw+tAxy+3DmgytkXlHySYTzZVMpnaRwtbpG2h5D
	G3fKFeIq5gd1kfiS6+1fKonlbEZuhbMmn1qTFLpPkYK1SGxsXmgMnu8sxHBAun5I=
X-Gm-Gg: AZFdTZeh7MRQ+4qZXHAmCG4WpaLfTLlyUTKQiEP9k751JmURVAyIUnqRsd5ydl0FkEV
	Vrl0C65IxlGvM9vj+2fytKy+XePQ4QIMqVuE/hbEGo2wbQyqxPblRNI2yZdAq6qjRkyXn4h+z/+
	vb76HNy0f36TpzLU2YEJ2788cohKK95mxPexiYyvyAgzpm6lQX39OkrYRHYelMoGQDcikwejkir
	/WD+qcfu+xO666MxgykGICiMoTU9v4dub4TDw4gzH6cj6ZUVXcgglazVfEbxZvYcgs7kBHxw+34
	GkEcBaLqHwjp/Q5O+JChcXDiKbDMw8af0a2sk3VUiIV4HVYtxcfy9kx8RceOPaTnopmfJ52xZlK
	adS3apTqDz95lgwaAEQkUtz8d3lF89gCiMxvBViwRvPExCk/rN0ZAwiUTjaQynpRALdC+45aoWq
	6443tCiM3QWNyyul4giglZeYE83SDzMKZ2xxlpEA==
X-Received: by 2002:a05:6a00:a117:b0:8bf:cc92:55c0 with SMTP id d2e1a72fcca58-8c87ca5202dmr35049599b3a.37.1796198777707;
        Wed, 02 Dec 2026 00:06:17 -0800 (PST)
X-Received: by 2002:a05:6a00:a117:b0:8bf:cc92:55c0 with SMTP id d2e1a72fcca58-8c87ca5202dmr35049575b3a.37.1796198777227;
        Wed, 02 Dec 2026 00:06:17 -0800 (PST)
Received: from [10.133.33.228] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d329855224sm9544036b3a.38.2026.12.02.00.06.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:06:16 -0800 (PST)
Message-ID: <3d91105a-2643-46b3-9448-ad92690ee03c@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:06:10 +0800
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
Subject: Re: [PATCH v3 0/4] clk: qcom: Add NSS clock controller support for
 IPQ5210 SoC
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, netdev@vger.kernel.org,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com,
        quic_leiwei@quicinc.com,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fd17a cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=wCSeJuCzoy4qADlHsm0A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX6bhriWXMMhz/
 jn6+/3XZurW+lQfxvHarHU9Ro1qEGCp59l+rH6wz9+CR23o73CaUpzHh040lmTfKzbIEJP6D85u
 yJqbXcEH4T7aDJksiC4I1N/ElyJxuAI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXwn+cfNOVIPiC
 YLqS11oRBgWBdmDL6iviI4koaJK+9mcMLndSL1cdn6BNAguE3UqMVQv9qPfHC3WHlcvSueKtaTh
 ymUtH6RAF/gppy6NHlLqxdPLTOwxFtjN5KZWLcCu5GYgLyALIe2ddM1LH0GWxP3vSeH5FoauV98
 dZhDPQmfeb0wXKubLTLW5MUhQlJqNukI3VrPUSW6gS2kWeteO/DGH4MHSZZLweFzwbdO790j34E
 HbHYnSbOAem1m+BpjlY4xnJuoIrw9vrqs+YfbCxioqisFLYCQq4GUHlyaSTSehnPHt8ODmu+gI8
 FooiAWpdWOMOrNXYzunWaU4qpq86TpAv/PkXuWMbVWSxYgu4DedNYtqEpAPrrHqOnLsa+GYbx0B
 Td1CGhW2+mf8mKbmCSfsg5KzjuVFK97QnKVl4IKMGsYykAcCaSa16TwlHB0w+4zh4ABiVfbXLoD
 h1Qy33kWKJi1PJRacTQ==
X-Proofpoint-ORIG-GUID: EX9X1sFGBsj2pskeI144PIhT-iZraDVt
X-Proofpoint-GUID: EX9X1sFGBsj2pskeI144PIhT-iZraDVt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032



On 11/16/2026 6:19 PM, Luo Jie wrote:
> The NSS (Network Subsystem) clock controller on the IPQ5210 SoC provides
> clocks and resets to the networking related hardware blocks such as the
> Packet Process Engine (PPE), the six ports, XGMAC PTP reference clocks,
> PON, EIP crypto engine, and the SoC-integrated EPHY (2.5G Ethernet PHY).
> Its parent clocks are sourced from the GCC and CMN PLL blocks.
> 
> The NSS NoC clocks are also enabled to use the icc-clk framework, enabling
> the creation of interconnect paths for the network subsystem's connections
> with these NoCs.
> 
> The patch series is organised as follows:
> 
> 1/4  DTS: fix xo_board parent clock to ref_48mhz_clk
> 2/4  dt-bindings + clock/reset/interconnect ID headers for IPQ5210 NSSCC
> 3/4  NSS clock controller driver for IPQ5210
> 4/4  DTS: add NSS clock controller node in ipq5210.dtsi
> 
> Changes in v3:
> - Add patch 1 to parent xo_board to ref_48mhz_clk instead of xo_clk.
> - dt-bindings: Move minItems before items for clocks and clock-names.
> - Drop CLK_SET_RATE_PARENT from the XGMAC PTP reference dividers, so
>   setting the PTP reference rate cannot reparent the shared PPE clock.
> - Collect the Reviewed-by tags.
> - Link to v2: https://patch.msgid.link/20261111-qcom_ipq5210_nsscc-v2-0-7e2c1dda3ed2@oss.qualcomm.com
> 
> Changes in v2:
> - Use RUNTIME_PM_OPS() and pm_ptr() for dev_pm_ops.
> - Rebase on next-20261110; drop the CMN PLL DTS patches, which are now
>   merged.
> - Link to v1: https://patch.msgid.link/20261105-qcom_ipq5210_nsscc-v1-0-d4fcb5c32b51@oss.qualcomm.com
> 
> ---
> Luo Jie (4):
>       arm64: dts: qcom: ipq5210: Fix xo_board parent clock
>       dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC
>       clk: qcom: Add NSS clock controller driver for IPQ5210 SoC
>       arm64: dts: qcom: ipq5210: Add NSS clock controller node
> 
>  .../bindings/clock/qcom,ipq9574-nsscc.yaml         |   47 +-
>  arch/arm64/boot/dts/qcom/ipq5210.dtsi              |   42 +-
>  drivers/clk/qcom/Kconfig                           |   12 +
>  drivers/clk/qcom/Makefile                          |    1 +
>  drivers/clk/qcom/nsscc-ipq5210.c                   | 2201 ++++++++++++++++++++
>  include/dt-bindings/clock/qcom,ipq5210-nsscc.h     |  106 +
>  include/dt-bindings/interconnect/qcom,ipq5210.h    |   18 +
>  include/dt-bindings/reset/qcom,ipq5210-nsscc.h     |   60 +
>  8 files changed, 2483 insertions(+), 4 deletions(-)
> ---
> base-commit: 84abb955b1015477aa11a96e2f3ac1b938b77f48
> change-id: 20261104-qcom_ipq5210_nsscc-fe4b2c8d4d18
> 
> Best regards,
> --  
> Luo Jie <jie.luo@oss.qualcomm.com>
> 

Hi Bjorn,

Gentle ping on this series. All patches now carry review tags.
Could you please consider picking it up?

Thanks,
Jie

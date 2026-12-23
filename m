Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015817;
	b=lIQ/wLtMMoYn7jFFQ3szQ0COMPBKl/Q6jlaSl/Qv1s1z23zs5ETaY+PTD9EjH4PeDF8o
	 ydEAPq8KtT0//I5DUL0GmFs+4WbpmcRrT0dpZOK8ZSdJukKTPFRxxwyU1BHn1CfEPE8UG
	 JOqGAjs9fGLbTLWuxoXaBC690uATto57mYqG5zsTqaihoB0mHaNT0p3PHM0zGYzzveBCP
	 +xKFkyVPk4LcPcrRwJ8TsnX4M/f3A5AYtwBfH/1R7h4trUBXfhLzJp7kyMEds8GygyNwu
	 Y89fG+xV8Ox267DfyHi+Dl2B5O9u3zF4NHw32oR1fjmlKOXIGaQ+/O+594kQS0azM7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=;
	b=GHmlDJ6YAL9G6E0U9+5JY7jkI66qllJIQsTvFNdmsUPG2WvCGrY+3b+/OHuGftU7kOQh
	 fLhZTn7G9h6W5jRuNiRNOyKaXeEYQcyzDmP69/ftdo36S/+/4vI/Ql5Hb5VVLHVi7tGJ8
	 Y+TyiYsYcf7wprKiBhp4AO5O+ZBUf3QXQQ5oXKosZl+EnGEEGpce5iFXzf2xWEJpqUDaf
	 T7Zyogra2wnQY/YYia42f80rTIEmNHulw/2VUrP1cjYeMU09CgjrExaQfJwfXByFlPYcu
	 vn7nZ21lbO3z5rrEwlCh+J0v6PPapM6vm87QyBVGepKGlDqeWdma56r/2/arI5j4iNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GVKqwGIe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JS1Tx1e4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AF1606A31A
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 08:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GVKqwGIe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JS1Tx1e4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pCAd1019775
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 08:50:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=; b=GVKqwGIeZIOrUg91
	GBooDWkRFZcVl0Qyp4SV0J2Lsork+i46iKw4gXTrkCTYjkVF//Rr8NH3O3SPMgei
	shrAyimu3FEPQ0iMsT1O/NrwU6IS/ntBPOX/asHN5yZjJ5Ss0f5wlK0inpMVxG1i
	V7ZWs/xbJ01kyQj2+0WlbFoPGAmek5082wsBF0Xvr2MF6npkRJtgAc6uZGiawsTA
	SSBiQAGmXJ3/OosDSoMEe+Q+mX9joHlFd74Wf49bQIE1QRrCamp/OkT4+SDuVTX3
	k3m/IXEuxU1W5ZnOxg2hlGZTcTvPQk+pOTOmiO4vIt9jniZcZ9LNdYe6YK+mSf0E
	5qfUJA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1rhx4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 08:50:15 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso2133165a91.1
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 00:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015814; x=1798620614; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=;
        b=JS1Tx1e4OsCY7DKz5bR1+E5kZkPAo4pgmj2hPprZW8Kbs+th8nYADF8/bnVpmyPaaa
         LvMi19BJx62j6fravrqAl8ivrn4aCuRgJy90PuwG4mI82YKhrqlKVToGkhmYkij/Zr98
         9GzuO1zRd9OHQgM6MMQNqq1822s/Kn8u4U1ZZ3rVLhXscNhqu7Dg0o52ibsSVqTkvaON
         RLfg7aeaf9kS79U+QmIUp4cHAUgemZRJSp3k88ydCw21P+cDhwA1l/ewRkIEzZCg6Xhj
         S3L8lmDNCtBbz8hhPBphib+Cl4AAGxYNdVNf/7kLcbc7sxokNMYuYnXeevweehFnTJIC
         809w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015814; x=1798620614;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=;
        b=lgbMugJddByWy9xSA2WZCj6WXZfktd1nQx2nYPOmQdnLjz+KdQKtwoA87YTUWndjOq
         De5me53ad7mtHoF37eZhyqrIwo8sT0mccZObmLiytFyErY+jL5BgxD5bW+I8Hsnlk0us
         jdD67fkAUxLb3E17JFW4U/TNahKgLBGJA+yDjKjadT8GRJfC+3F+fFeY8cPxuIFqUbEf
         fE8KT9L5qrOmoiDpo6JBWQEoW8WKFMGJEFlsygYCewr8se4ZD/gTX61ytqmxRLBIAlpe
         sSfTp2R8xOW9v/kkWTBWItTPw6CO3RzK4wOGCAlNqFGva2ceix3nYlgzsq89oJ0DilCm
         P8jg==
X-Forwarded-Encrypted: i=1; AL+hErExAT2h7Ny5vM/4LaM5apT8y3MLrc+89mpzjCb66J9dTvGBBKtyY/v+cBkqOdTzqvk/Uhxna/GxE4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ+e7yr6RotjVhhZ8mPAQWNLL70Bt8rToQHDQuzkOb+yBKrrdn
	/W/yfwprPGd1Pq8KOcnUMv1CZ0zKoRfcVr/P9mbSoSDj8t+eXVhTjWswuWmZbgWcfbvaFiDLROx
	19DSi8bMe1sunHXs/DRNwTvmUGrwgVE3WyrdNuk9vBF9zxSJZ53Z3SdmWGOx2yHI=
X-Gm-Gg: AZFdTZdQNLsEN5VnDrklujA3GXTbXrOLph4rJTHg3ulcJ3wuQoPl2DjL9NGfI0Ud97I
	44p1WG5CZIOa/UP3tHC235bdhlJgvPvaS9pCwwEKoS+/90L9UtafqliVx1zg/rmpnSQnj9J1Wev
	NEvFpFLGcqm6lQoDz29Pql6mck8gP9J47jBZZO6CscXFDAH4gsuqqQMW0g6jQ2eM4cw3j80klY5
	NKvSPJ46s4g6Y5nxBUUpAv7l4m+q/Vf6Vo7cZEhF7CNxYHm9WOuP6bcn2dpHbtu+T6mqPo3cmN5
	BD6H0xQkww+7QvBrOiwLQxj/bRIJnvjok2DUXlvXLnFCuffQbsbzWq2xP8EVQ8+PcKnu7a6Y+qL
	yVwlBkbsfBFL9a3RMdoDP+/pEO1DozavQqeV1UsQbSHdmEzAG3IDWXLTLab7sNtw0tm2lAKhq1k
	3wewNumayupCdiYu5KqgrZV9wPib88zjoyIroU5Xea
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr4265916a91.51.1798015814566;
        Wed, 23 Dec 2026 00:50:14 -0800 (PST)
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr4265892a91.51.1798015814067;
        Wed, 23 Dec 2026 00:50:14 -0800 (PST)
Received: from [10.133.33.204] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm5172258a91.13.2026.12.23.00.50.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 00:50:13 -0800 (PST)
Message-ID: <7dc137cb-7c17-4e6f-93b8-612a7343d9e1@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:50:06 +0800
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
Subject: Re: [PATCH v3 19/19] ARM: dts: qcom: msm8974: add the IOMMUs
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?UTF-8?Q?Micha=C5=82_Szczepaniak?=
 <m.szczepaniak.000@gmail.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Ws16nBN0Sd15vQuNSe216A4vwMrseh1O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX6b7sZt1sweEZ
 ebv4XIZYR1Jnmwx14c8nmf6Y25flsnHBkJjDWnuENF9JqTiB81NpdFLKQpoAhc9nNsmDxbA4JDI
 r24rfyR167VIY+kfqKtRtLW9BlTFWCA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX5Ep5RH9joxKx
 KYPwWb/WT8eLNwHV5dabs6YkVn3GcDa+wuUn47tlda4BIwF3yk0AypdF5xE2UzTIRAnmOz9cGgk
 0uka0rjd29BiPYTZMDufmHtOFVERcW1FHKzA8DEw9XBfZuzUDSHyfaBfGTinCAKo3o/sH7XeQR/
 r+9iHKT10cAaKoTSPRvttjM2+xg6WeivieuIwoYbF+J6RNsTYOW5u0uDkjgDszVSvdRfLTre1Pl
 xkKZukr3YYuVl1YEznirO5BiXVl1cUA50xd96YV0s0ySSluQ1s64e/xP8Z05Qf7YWnnEqyrdDwM
 HbXVtE/9PgaitMXd8JdRJdsuYXfj6u24zSUbxQTlb5/EdPE1N2ZS4yIeOqhwiEx3+nyoiwxVIEX
 MKZ52uWPhBg6JS5y/1rqXQtARLgWpj+S8Wr3jWVWQ+RPg6zjyuIinnfefLVytWE+UwaTiw+XwqH
 dkT8QH3mz0YsyHW0NhQ==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b8b47 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=lmcUDJz8gdgzC2CIjksA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: Ws16nBN0Sd15vQuNSe216A4vwMrseh1O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230032



On 12/23/2026 8:17 AM, Dmitry Baryshkov wrote:
> Since the switch to DRM_GPUVM the drm/msm driver can't work without the
> IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).
> 
> Describe the IOMMU instances and point the GPU and the MDP at theirs.
> The display and Venus IOMMUs are TZ-secured and follow the MSM8916
> qcom_iommu convention: ranges points at the context bank array
> (base + 0x8000) so that context node offsets equal the context bank
> indices. The GPU SMMU is OS-managed and is described as an arm-smmu
> instance.
> 
> Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 +++++++++++++++++++++++++++++++-
>   1 file changed, 73 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> index e405cf754c57..6b50782b22d6 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi

[...]

>   
> +		gpu_iommu: iommu@fdb10000 {
> +			compatible = "qcom,msm8974-gpu-smmu", "arm,smmu-v1";
> +			reg = <0xfdb10000 0x10000>;
> +			#iommu-cells = <1>;
> +			#global-interrupts = <2>;
> +			/* context faults are signalled on context interrupt 1 only */
> +			interrupts = <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;

Context interrupt index 0 and 1 are both <GIC_SPI 241> here; shouldn't 
index 0 be SPI 240?

> +
> +			clocks = <&mmcc OXILICX_AHB_CLK>,
> +				 <&mmcc OXILICX_AXI_CLK>,
> +				 <&mmcc OXILI_GFX3D_CLK>;
> +			clock-names = "iface", "bus", "tbu";
> +			power-domains = <&mmcc OXILICX_GDSC>;
> +		};
> +
> +		venus_iommu: iommu@fdc84000 {
> +			compatible = "qcom,msm8974-venus-iommu";
> +			reg = <0xfdc84000 0x2600>;
> +			#address-cells = <1>;
> +			#size-cells = <1>;
> +			#iommu-cells = <1>;
> +			ranges = <0 0xfdc8c000 0x3000>;
> +
> +			clocks = <&mmcc VENUS0_AHB_CLK>,
> +				 <&mmcc VENUS0_AXI_CLK>,
> +				 <&mmcc VENUS0_VCODEC0_CLK>;
> +			clock-names = "iface", "bus", "tbu";
> +			power-domains = <&mmcc VENUS0_GDSC>;
> +			qcom,iommu-secure-id = <0>;
> +
> +			/* VENUS_NS */
> +			iommu-ctx@0 {
> +				compatible = "qcom,msm-iommu-v1-ns";
> +				reg = <0x0 0x1000>;
> +				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +
> +			/* VENUS_FW */
> +			iommu-ctx@2000 {
> +				compatible = "qcom,msm-iommu-v1-sec";
> +				reg = <0x2000 0x1000>;
> +				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +		};
> +
>   		sram@fdd00000 {
>   			compatible = "qcom,msm8974-ocmem";
>   			reg = <0xfdd00000 0x2000>,
> 

-- 
Best Regards,
Yijie


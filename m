Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570774;
	b=kpGuk6G7KLLVgZJz7JgrK45fTN7ZlcoR9D4VfAlS5aF8/y4njZ7d7XEgOyFrtcIAmqfL
	 j/Nsn/uBw4/VJanq9vjEwDuMFmqNpNl8LdZDFSBWK4rvXFZVEXuzKOUNu05GWzvkP1GPB
	 u/KdcvAg1PQYuXiFX7wAKGiyg9D+w7irDimsWF8R73LRo/rg1Egl+1HdKbngKfTtoONbC
	 TVDzYF7DdGmOpg6Pw9+y4bx67f8LUC8b+ShfMlw7SbZCmWScY+/XpsjFneamBERwAxuig
	 VTu4guqia2+GHtvf6GgWQKh15HNAlT4UTfx3NpTaz8snkx14KTqdhDhArk3iCrFlGfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=;
	b=VETHybcnuom63o4e9cZ6zbqJPt1CPphHzEkaIm6CsXHbfl4M01Cf/jHWoBuoCZNj77hT
	 xc+9VjULFqdVAnNcJoMX1QQIibzeqedWiC6bPjPT1Je9k9M4s7HEQODwrr/GAQ4OmX4jt
	 G2WorbZPCNjbFW7q6AFignYDZxo8/iad5wwQwgfyEhul3gys/2W7uDSCyBuhhgQaa8kpI
	 5kP30y8ab7ZfpMJ+w8XvqkRLwuw9bQ7heeQUwUAESU9zPYPIO3Bco0brcT9fmjKGWSMRR
	 T7XeSXis4ZoqswRavB6CxkdbTSt6+wT2dXBTZx9jbW4xCsO7ny8OU3/gve7Z6ZPgcjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSAMHeDY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MwTbs3pT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16274606A31F
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 18:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16274606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSAMHeDY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MwTbs3pT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBS7V3516122
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 18:59:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=; b=YSAMHeDYyN1F/dnK
	NJIxAa2pY2WqnIAUSsZoKg5wS+YPzAnRCUUL1xeFllbJkFk9kh2qgyEFJ1omF3y8
	VSicHODU+3zO+8LxgLlHEc8CHckKW5bRReyF/cN+p7YfhsF9HLwvvVs5TEAABkhI
	7bE0ygmtty7yAzV8YCRYmmcwhFBZa1X0ZIylowN9w6XauSmIq+gLZXNSE+PW6F4p
	lYw9BxnoxwpaekABSxU3xJm5FDKl5joB5pXIDan/uGeqwT7Wjb5QXjGzYOBRa850
	R+b3gh9UUPbaub89uhoo/2iOByPZmJwfGljKR75cBIycdUh5BYklgkq8BhoebCZM
	UHz+KQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qkhk7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 18:59:32 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d322fbso977592085a.3
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 10:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798570771; x=1799175571; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=;
        b=MwTbs3pTLg/KOclpkiktpHhmzKMhoPcM8sTndtfjPdO2cffHOCaLr9PSMh79M11pIW
         W0tXBfpZ74YIHhnJVmZg19MdPkZF/86R3txgB5j/S542Kt0A93//5sEjQuJKFUatsvJR
         iDlGu+5PtgPieOfvLRmTRmxjJihxq1zh73MM6vtEWdaqSS6o2p/bQJnvv/XUFlJ6anbp
         ekx2G/OO1n1EyBJYYw81yWOxzTvDggGMQdPhQuzkyhzK549JMPp9Zh+gFlTRceU5lWHc
         7VDf8mkl1eR7yEJLcG9xEskl9GXzlrzvBwNAKztw3OAqigpVVQOXGp4PkvAG3OBv5MHe
         SIgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570771; x=1799175571;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=;
        b=RgxAGrt2aaf0kdXJOhDier/Ysi4Q8ZOViTnzPUhE6o9oUin46Ov4Ht4IMwFbGJwWYa
         DSVOssOBdrDywZoSuZuzu/sRZfVc9cTHlg0aNjD2Buu5q+SV8J3QP3dhqtuFJAMtg7FS
         1l/ivRpXSDeyyxFCmg5/i7Y60A1Gc5hhhjCivH5oQY1ePvSWyGM2wYLotNJLYrNvo9Xx
         n2vkQT4m2qRB0xU8JHFbtHy1eRjiInv9OiNA9MUACBPC0jEUvOOFugd9nvS1ONrvGwdV
         mKgko37xv6zOFLGS0BOZpPGZXUhAtzlCtVxWn439NeuZQxTUarMpj3LAPXDJgKxRpTL5
         VGiw==
X-Forwarded-Encrypted: i=1; AL+hErHxob4D0NPnZ5H1nApnigirXS7aAoqWb7kBdVoPGbV+iMZaQ++DHI/+4RFsEPuBudSqp0giXX1YZ1Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM4OeEA2bqBxSUBlj/EBO6RNWVy24qKVaNdPxeaCOMsGx8LO5x
	RMbxHz60hphRtc4aLZkYNrS4eg46gf63FzkDBKCwGyhbgDIyD4kZhulOnMY5rh4xhH9AHZcdwfl
	ATKHgZYFBa7bMllBXIvwaBxmRUQiaEYW+fsIuJNSRLyHCIDQ/pH3E6D1qaQWc424=
X-Gm-Gg: AZFdTZcets8q088ip1P3mEQX3n2IFmfkh45AycrgJuOEEGPR8KjLAaAdjIOkqAKP9Es
	k2WEZahZDX9GOylf3srHrZMNbSdE2oVHgHv5CuyvypE+WbG/gS26yaeFG5wpWl8EvbrVc9kmRi/
	dnYA6pJuAUL2g25U2QhAFhCq9g7YMMNd+kM9X3j3nW+SwR/MY19NLbtWwi3ZocFJTuUaZNLFwx4
	WbPQ89UAoJFo5scI+4/dgIXXIR29qFNfpl13x4fp89gOzWH46sVRRrrwq1CifKxb/lfNzzfJcQb
	0f3853JVf47G2seHCWpS3tkN+kc4fzNaCa82GbUUjQuHmhCYDjGUu4U4cYH6iqBs6Xn4x8t6OMb
	Kg7QP6L2QT1wphEG7rSGVmLxk6yKnJJhPzIle2GjPtE0tOl74VjgUxt6xfXSK/V/C047eNXu0cq
	hiGVU8pW5HBYu1Zk6NGTIHWgd5hitYSY6FkVi+coi5vZMTWMV/XCTW3lL11H358yCiHxPnlQZU
X-Received: by 2002:a05:620a:4150:b0:95c:5f1f:88b7 with SMTP id af79cd13be357-95c5f1f8a41mr2649075285a.20.1798570771196;
        Tue, 29 Dec 2026 10:59:31 -0800 (PST)
X-Received: by 2002:a05:620a:4150:b0:95c:5f1f:88b7 with SMTP id af79cd13be357-95c5f1f8a41mr2649070085a.20.1798570770611;
        Tue, 29 Dec 2026 10:59:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5f8815ae7sm1709533e87.15.2026.12.29.10.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:59:28 -0800 (PST)
Date: Tue, 29 Dec 2026 20:59:26 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Yijie Yang <yijie.yang@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>,
        iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?Q?Micha=C5=82?= Szczepaniak <m.szczepaniak.000@gmail.com>
Subject: Re: [PATCH v3 19/19] ARM: dts: qcom: msm8974: add the IOMMUs
Message-ID: <gyrskvh5zu45h3w7qdmdlkm5qjyv3osmgmrdknmbq6lwljhdt3@z37bk52my4b4>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
 <7dc137cb-7c17-4e6f-93b8-612a7343d9e1@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7dc137cb-7c17-4e6f-93b8-612a7343d9e1@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b340314 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=YoQQDMMg8GFRObDApBQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: AuBzyb-lWB9CKua1Nsf-3fXIdl7kefX9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfXx3dBHToykegy
 YnFfwtwjycGtJtjDpJeZUJ+njgXqdo4xzn7fMNQ4S6XY4QSmLQ5JtXVfLoAivv8HySjhtebqynR
 zRpr7FkcXRR5fKLprawAUYqyCStY4HgLwbYGyCIaFw341wM8VyLR1Q65RLYb10bs35ofCdl6WvB
 4Zw09llJxMOdIycr0cVdW48U7g6ADUs4n/PeBD3TV4CcderG5/GsIK2tESI8jbHNUPAqXS20+tP
 FwiqIbyRYrmcwDmmvVAZTx4xMaixr0G8UaR33fEnrMyqqUNwoF4LCOhPJXYZRDSdukK3wv/OCfN
 mras8paS3liKphLcOqbNYi3+PCtq1I3CoQwIz8AWAKkAxA1Ywhv24+bt42QX6Q3FxVcu/rGNo80
 P+FGdT/RcEAVrmqF694xZ1kB+ckPqNUHUiVR7qvxavjOaKoYRY0TvbTEwevw6tWdqSG22a77v9Q
 gRZPYdfYyv+qkkTp7gw==
X-Proofpoint-GUID: AuBzyb-lWB9CKua1Nsf-3fXIdl7kefX9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX+X8V2hKjQACL
 5yEfDAb0zdOhqzP0rCrTOd3A8Pj6G68mg6KvXT0QvKEwMwkTYIXxXxhY3tyL4lOvYGSuIIO7z+b
 vFKuP8ItbWcEiHABRb8h7nHu6x8bkXY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290075

On Wed, Dec 23, 2026 at 04:50:06PM +0800, Yijie Yang wrote:
> 
> 
> On 12/23/2026 8:17 AM, Dmitry Baryshkov wrote:
> > Since the switch to DRM_GPUVM the drm/msm driver can't work without the
> > IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).
> > 
> > Describe the IOMMU instances and point the GPU and the MDP at theirs.
> > The display and Venus IOMMUs are TZ-secured and follow the MSM8916
> > qcom_iommu convention: ranges points at the context bank array
> > (base + 0x8000) so that context node offsets equal the context bank
> > indices. The GPU SMMU is OS-managed and is described as an arm-smmu
> > instance.
> > 
> > Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >   arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 +++++++++++++++++++++++++++++++-
> >   1 file changed, 73 insertions(+), 1 deletion(-)
> > 
> > diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> > index e405cf754c57..6b50782b22d6 100644
> > --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> > +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> 
> [...]
> 
> > +		gpu_iommu: iommu@fdb10000 {
> > +			compatible = "qcom,msm8974-gpu-smmu", "arm,smmu-v1";
> > +			reg = <0xfdb10000 0x10000>;
> > +			#iommu-cells = <1>;
> > +			#global-interrupts = <2>;
> > +			/* context faults are signalled on context interrupt 1 only */
> > +			interrupts = <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;
> 
> Context interrupt index 0 and 1 are both <GIC_SPI 241> here; shouldn't index
> 0 be SPI 240?

Yes! Thanks for catching. I'll correct it for the enxt revision.

-- 
With best wishes
Dmitry

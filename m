Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347920;
	b=zSo7oDsrBGFsEGDana8gVPYxlGaH1puW1iiGg6sFv6amkfBltX0bmMYKuOpG+GGlAcL8
	 gisfQL/Z333KgG3WDNrPwA3D23HYD3kLrT5Gr0TBj6qyDNycnSdN00BlVeUvXTIa7JpeG
	 PEQXftW8nR7MGcvH3Tp2s0+LrLqg6BgRGmjm4lR5OxHqtlj0LUjNXeUbkTjg7hPegdZp+
	 xU5Dqf3Oyn6l2nvpyAkdkQgA3ls5xl/d6ECAIDOILIeqL3jYByuJLxvfmWTZssj+95KhQ
	 Av65DHiZGQpjlraFD6xHnK0acYu000+/uTZJnXQ9Bse8vynwCRHwdSksvJzdTs1RwuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=;
	b=OCOlSlHeF66jKvmbdPb2gnKL3Qg/5L3h9bKAxhAbm1/sVIHpcxMzDYxPqsxCqqFnQ4By
	 Cc6w1AqEgrWf4Um/qf28NC+yFkHszWw9FvMQHrjB2uycjhpIPbfoOaMCg1loB2G/hKHEk
	 evjGnWrC6oAGujrPfrfRrX1kOvCZmXA1M4ocwbY9P0F82PPyle0upaPyF5jpuMrDYspPU
	 yWoOYIwN24srW8RqRfDYj9OAr1uUNpS7ldbTIIj7jEja9iZLGjDwscT0I9nGXNuxXVHR0
	 BhiZCba3DSWYDJL2u8U2CKEBvx9U6fyq9Ofhf6ulH4/ADEf87KaKjS68TOjukRXK3og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mr39ML/X";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OShhJNF0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3987B606AE02
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3987B606AE02
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mr39ML/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OShhJNF0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFE3nq02188018
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:18:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=; b=mr39ML/XSHDQMhSf
	eADw0O44OH1/su86ZY2BNhXrNBNIkj2xUaAZZif/9K/vdDl5Z3SHzdT68J2yKqpP
	96RM2dvJmojB2WbVTHr13H90FxdmP+DR8uphCym7nrl1oOUGnI/6XpfbUJVmpqp1
	Um+VuNlD+Q+9+hHF470lYnKVGRX+7E3z7GNaqvOJc9VUvU2djhpMezcLsBHHuGCV
	b5X/4n/sMQ0Or7Ep9zLEdpSEIXpl1YVzi/5JxToUlj2O8iDpsQJwmenz5omR+a9D
	RDZ2gRWT+lGJ9VbkQG1IPwgkypXNU1qrPw2cgpRpc74uhm7QiLpD53ibgSRSF3oH
	nJpOSg==
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy8b08-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 15:18:39 +0000 (GMT)
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71dfcd9fa83so71441eaf.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 07:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347918; x=1797952718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=;
        b=OShhJNF02m73R9UXx8Si15GdGXlKRxeq32trSnsuMdQv9AclBDIzoMq+DczcM2z7Ko
         K0RGgCEURVFAVfRmti8KNSg3gmQgrUMa3K2bb8+BousWoY+H/l0KrBb4jzPN/3iarG1Y
         MTMHe9qvYHMy4MtkaQG5rFRl7yN4ZyGnkjgphx9FW/GXTPvx6N8W6vB/RaAxlgeT4uhf
         UaJwKxuU2Cq/xbI2qX+GY/5UwIQes9ZA8UYJ5xMXu9Ug+mGaoEhb/AwXN5ezwAMoTMJm
         sg2Ei8399RUOOcqs+h3DgicdUfhUrlifUuI8GRVDewG+xgt2ANAmUp3VxRJZwnaRdqry
         41LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347918; x=1797952718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=;
        b=kxdPyYZop3CIVHAV4Fo+Oanum2vydJDRlDjWV8pZ4EO+dG1p/ykB+6QgLzQZp5VVwY
         wr1lqDpUuJ2qDgD9Q8XRvy9tVfps1fb6ssInIma6NIbLALy3CEkOXeeFia6kzfpp8R5O
         glB6rnUY9TjVMFLXC4uLT/tMpSuJ8lg2yC1F331vHiZni6ODh3fw5ZwgkgfF20b3nk0c
         zNBk/DqDrglf6HHb9SCjNGSlCR0NXYUEC44YE3MXXMYEDJ4ci0z30LDRMXxIZADX1qv6
         FJ7y8s+mxm1UiQmEtD6l84K+YUt+AkwmmURiYYxaP4gKg0hLs2n2Z36frwg5wKvi+833
         Zw1w==
X-Forwarded-Encrypted: i=1; AL+hErEiNVr+O9ptSGew9ak1Zs+BRQaUZjOXYmpA63l1cR6plE71WJsPFw9a0nvR1v/Pj8UDPLS2AZAKMQg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdESZkQ+X4Fe5RWk9AGffcUvlq/sOGaB4m5DQ6ZRkpE1stbRhI
	DBCGCzR6IgA/vRiKqAKS1ujGS1mrMDbUdeCSG9jcp/Ti5pu6WTQtAlVjgdxUM0P1BAs2nyBmYot
	mBVOc8yHk5po43dDRRM0Kk5EAs+/fPYcjipzW8l3+fEd7FGQ6xpfioLvlR8pFq6A=
X-Gm-Gg: AZFdTZdwVl/JTsxCPG9tFZUEejoLQEBgtK+oMZ3eJog1gqLt+cpl0Ig5mPkxtSmWRxJ
	bVXMZz/3+vsZgZDBkkf2xUKK0wTG36hMWeX0hdCEoy+ojzUiEKM45WY3KyvNZoiQ4tdZFHwOe5g
	MkShu041KWFaMPTEXwEc/mcr3MYCQGgnJmxKYHE6D733GIRZI6iXEA4a4QxfQ2rKd0VYA27pAso
	cbITwFayasPs6XXxdtPn/MKHNHdbaP4/VklEmj1LqvPq9HRwHu5fSZkTevYHOxHPEM36b2RbkV6
	y31uzwA00pQnvbivST5i9gY0VnmHAOzrK1KhAaqKHYWoHwqVWeYW/QGfjNontRE9DwW9zPSkKaq
	8X1Gjlt/5JJTdGwt0z4kOjlaCqObJTIaPf4mdVVi4BcC+WDzKUx0yX8hg9rVpuJ9J9y0+4KE=
X-Received: by 2002:a05:6820:a1c8:b0:71a:ee8a:5d26 with SMTP id 006d021491bc7-71c52873cfdmr16434174eaf.0.1797347918292;
        Tue, 15 Dec 2026 07:18:38 -0800 (PST)
X-Received: by 2002:a05:6820:a1c8:b0:71a:ee8a:5d26 with SMTP id 006d021491bc7-71c52873cfdmr16434095eaf.0.1797347917621;
        Tue, 15 Dec 2026 07:18:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578919fasm72347066b.51.2026.12.15.07.18.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:18:36 -0800 (PST)
Message-ID: <3be6b24d-2711-416b-a378-d87bc023fedb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:18:31 +0100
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
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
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
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b215a4f cx=c_pps
 a=wURt19dY5n+H4uQbQt9s7g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Ga9M1qVIIShf2dQ37SIA:9 a=QEXdDO2ut3YA:10
 a=-UhsvdU3ccFDOXFxFb4l:22
X-Proofpoint-ORIG-GUID: HUGAGcrePB7Lntpkd_psBJReXHBxgPe0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX5iIeMGKDWawn
 dJKMK1b9GAaOJCoYjIWKvXeiQVRJYwE13HMWphMzIzxCIfhi/xGsjdWnzcjRmQiLZEgXJ8oCLEk
 TbTqEyQZRFGV+1+VCT3yhTELzJFJOgDrzyKR7kVUoKSr5WGi+P2iMIEPnhVkufzFZQU1NDcVS79
 QemiUMAsDKgOiocS+Pz25CtBrPCgxxfW9fwGO47gyerihKZ8kdocdUxeESnCzj/lhlqBMzcorFQ
 0d7Wo0oFhnnh76xGqLrJHUV2e1LPyVbfmO7QLPVNQ7StnIvycQO+h+Q3GZpIDVm4XlVMrGQ8PcK
 h9Z4Zx0WD+YRBK3x4jFmSSc1vm27Hsof9UY3zl+VQw7SGNZ2s3eGuL6O1Y2tsEtGY1q/xYxfmZH
 OwjlanN+qULCx5yPMvzrmYg1XvI2GbzSEh4mntfRbGhKLWWQziQZxhdwARx4+XCPNcFnIO9aQ3D
 j7LQaBiCEKVGNwoaYNQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXw0d849FCUVGJ
 rCfWiRg2iSHoeNKfG8aUUZrEB3zeRK0SQMaN23oZ1xqYPaoGQbxuR829aszLg67ffdp15hoFdcS
 J5ibSvsnHxDkLMKBxivAsraP7mhFIgk=
X-Proofpoint-GUID: HUGAGcrePB7Lntpkd_psBJReXHBxgPe0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Taniya Das <taniya.das@oss.qualcomm.com>
> 
> Hawi GXCLKCTL has an additional GX Malu power domain at a different
> register offset from the Kaanapali controller. Select the Hawi-specific
> descriptor for its compatible and register both of its power domains so
> consumers can control GX and GX Malu independently.
> 
> Fixes: 96352d319e81 ("clk: qcom: Add support for Hawi GPUCC")
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

[...]


>  static int gx_clkctl_kaanapali_probe(struct platform_device *pdev)
>  {
> +	const struct qcom_cc_desc *desc;
>  	int ret;
>  
> -	ret = qcom_cc_probe(pdev, &gx_clkctl_kaanapali_desc);
> +	desc = of_device_get_match_data(&pdev->dev);

Since it looks like a v3 is coming, please add a 

if (!desc)
	return dev_err_probe(&pdev->dev, -EINVAL, "Missing match data\n");

below

Konrad

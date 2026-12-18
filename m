Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582736;
	b=v6J+J/YhnpDdP1pO8hv/XE6wvOwxwL3mCXWRJVIHlIFGmv9cALEAYNtPmxuTl/Ati1KN
	 hVGVFE0pp7WJjQPOO2XGVUx+Zy5kdYL9JZUmeQYGAJylY/TOLLr6G/816oyD2CV3m2M/Q
	 vg7x3bVlki1fnsv07c6pRiePD+EW8uK3zZ1bY6JAB7dJZtyvtL8lf5CT8X86uRHWlAZ3Q
	 x7TibBBW6pzh9yf8FukhXadeg79meqCMP+c1C80f01c/s9DccCdm376FAPuhb4Xs5Bxf6
	 R5L3rqdc6WB5xMgdLdQQipPwOXg/QuKhYfkoBV8Vgj1tztwCXQ/9Saf0PEMIwSrGFVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582736;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2/3xTaFxLfvfOaYmHcliPXSaMUrxtIED5DPln6cG2co=;
	b=3ZpQsYtPYV6YJdZlun5dI+pgpEAXa+IAn+fHmXIeVDUC7kt8ryF8rsi4VRYbGDZqo01u
	 FFQUtAYj8HuV5qSZNr0YfWWldZzmHyAKma0wOvlM2y04nIR2wKNPT4fjTOqOjqJ2vpo2u
	 Y7MgW7qM1z+x64yaZZJREg+gTVJxHKptC2htvpUHKgmW9MTb/PYjQvVqxc5CLmAAwVqWV
	 DKoYpyLzG9zakFBjbktFy6IbIbT2ZIsz7ofcU5+PQuVdRKwdLUiR8LMlnqxvOy0knlWBs
	 vnOYcskKbzQwjWPTGCfEiUTd7tp0PRTlJJTl565wQynZWWWUPpP6EI9gKbuLn24Ea6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TYPa3Xrp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWzhUqba;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4109606A32E
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 08:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4109606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TYPa3Xrp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWzhUqba
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QIG4924878
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 08:32:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2/3xTaFxLfvfOaYmHcliPXSa
	MUrxtIED5DPln6cG2co=; b=TYPa3XrpQGeZOCB2c0NBFjxl+7Kdix1KntxciOIs
	cwVyekkTz8e4Dyhh7EgGmFc/4InSeE0jL+Wz7zzV0/3Q1wt7lu/4hSayE493dEVG
	RsAR4IdJPcRVxX0JZSY8QAxNTMOLy6tghh3rZqetg7lotAIPumwyjZbV5/YMVFNP
	SBpffJ5zAM5EuQzbTjOFReVs9MGfxq/t7vvdtN0n1A406bphSbttpgaHqlYXRfFS
	OhiXz6mPO3qzIWsT5uZpdZRDbIhC6v3DkiHbLyPWspaXiJYUNSzLfHxxm9NYtad4
	UkyCkZGkbnrshjY6YDD1qS9sSCy5uQ8m5QtHW5O3nXMerA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5htp8f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 08:32:14 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923c287b30eso30897166d6.1
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 00:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582734; x=1798187534; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2/3xTaFxLfvfOaYmHcliPXSaMUrxtIED5DPln6cG2co=;
        b=VWzhUqbaCGGW0+ElGNuXUrrEtDDL0mdoPiD3CXVsUosqckNpuZxx4I7J2qrOhRkcp8
         jGJFGbPBCiT2QzgHq7Oi1pc1TIqVSMhAe5mklkhf9vR1yvn23WWL52n7v1S1Si8Lmh5n
         Cw49Z4+lB8QY5yJjJfwLIvKbBnqCfOBNUPK0afi6CIz7bzABHn+8oodZKe5FN1nskzmS
         eBialhPNkLRllHzZaYmPkeR5EiwFtYTK0aIcBFfolHhPHqMM1dqsUWFm16sKhWtaF0Sq
         O7KWbMcM0rnPU4GtIksy2MIv2p7NcUgfi+B8+X/r5oFrvk0AVqsJKPQ0r/7kXvTnRW7S
         PYPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582734; x=1798187534;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/3xTaFxLfvfOaYmHcliPXSaMUrxtIED5DPln6cG2co=;
        b=EWFrkcykZjsQQr8rFGDGkhqcgjX1kYZQ4nZfBF483ZdgjgAVOvdC0S3LcRAwLKH/rC
         mrNXH4LmFA4L1vjxJnCQyTliCEo+cak+fDS/fyN11GgOLA+z3U8mRVaz8rsgCxfPzwNs
         GH0u9mZGYuhE4VFXD5TnGad167gqDZiLcn6X3JNUUsD1LOu90wcsrp8hJZNf8EbQgScx
         wfqeTAAf4m3OM030PQQD734R1vGSVX9TTRl86UKBRabALQGp+487tvA2smfGi71FIm/s
         GT8rWSAtY+TwupL6GzKwN4l4xjyGMfVqJr0SLCBc4DRGEmriBrdncfJRcfN0cvn0E0sZ
         YhvA==
X-Forwarded-Encrypted: i=1; AL+hErFbmYMf5L/k29nhIV8XrJJvzIMUiN9s7JWpJv9RI8g+95uKI3UfIJ0OV7ew7ubiN6GPUPX1C2DMd2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGub7/dhIrfFp3tYFLXREm5wFHRj6cjzCyLK+AV7mIJe2z3QNfH
	aSaYlOnpRwghpffXxpfG/MFLkdFUrqDlFfUY8EOQJ92ZG8bsm/J/p1ErSQ5VxWiCptH6oP5TegO
	zITt2VnSvIPKBHmbItB/+B8x+EQFee7Ks2frm7x7U0vBQwoS51LHxRUua8sRAM+c=
X-Gm-Gg: AZFdTZf0VuekGtp34m210leXkZ2oRaQBLnVZIZdzMR5O6W5xsKnRcz4737DGW0o4lyF
	9ygx6QemMW09tjipGuvBxzofEUiMS4gMZgMANjY8i80Qc7UgOvBzr7I2YvgOWrr5Aw0zwTRhhOE
	G8O5MmTq7md9qzbsz9vdFJsiISEIWW4X6vqNzge40FR0IKTTeA7i07VAlPxv3glWKiYbPcdxqa3
	Mv5uDR8nqy3+UtNhenwGlugUJ+1a+vPH4l6ADCZ5EjA4Wz1oMfDTD+TnIQqvrWj6WZ1C0jGDhaK
	RMD85FJN3fgYymda/txUTx6YBkrcGeNx5N2+839mYf/plBGAnh6dCY69q0FO2BIWrhRXN6pReR7
	4GJuAQvMov2fqjanD65JS0mpTf9pyVvcSW7NCGDQcOpbO6tfRRa2pQ0Ss9DVfwu0WQnWJaVH/dR
	0=
X-Received: by 2002:a05:620a:a813:b0:947:832b:5527 with SMTP id af79cd13be357-94f11b01c44mr694976385a.42.1797582733848;
        Fri, 18 Dec 2026 00:32:13 -0800 (PST)
X-Received: by 2002:a05:620a:a813:b0:947:832b:5527 with SMTP id af79cd13be357-94f11b01c44mr694973585a.42.1797582733169;
        Fri, 18 Dec 2026 00:32:13 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm18146279f8f.24.2026.12.18.00.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:12 -0800 (PST)
Date: Fri, 18 Dec 2026 10:32:11 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH 1/2] clk: qcom: gcc-msm8916: fix the 3.072 MHz I2S clock
Message-ID: <tg7g6wb7stnrueb6g5pyhn4lfoalba5je4ovghpbvjdqza2lm4@mfxxvhrxvrwr>
References: <20261218-fix-msm8916-i2s-v1-0-7bdff80d3d1a@oss.qualcomm.com>
 <20261218-fix-msm8916-i2s-v1-1-7bdff80d3d1a@oss.qualcomm.com>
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
In-Reply-To: <20261218-fix-msm8916-i2s-v1-1-7bdff80d3d1a@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24ef8f cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=It5EtbB88StjUd8BbtEA:9 a=CjuIK1q_8ugA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: DAKBjhm1t_ULoscYjLNyMMqEP3DOfjMe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXw5B4a6GFczV4
 oPGo67jFFpuZRmN7cIUwz+gL5XVoV9VTdk6iyfr1/UVdlcBqw5AG9MKWHYXCHuk2ackScPu09mG
 Nv1tDzjfLOrqRE8s6CJqij8Iw6tHOpHR/pkg1m3ouriK00ZmGIUB/vDZbFoFNy3hccvwTb96WwU
 DITRRId+bahOKpJVTcABtv9OQL0l+p1/xanDEnbyvUjbk76jQlQfuuWiIB9b3kV7Y/1hiS4fiYa
 5kdYerwvbk0uHcKUeg8h0G165ONlUhd1nLbvzNwlN52JSol/9z28iuMQnb4Ttt9JVkhLUxX0VnQ
 RPdAD4Ggw1auy5D6mCi+fdpS686BQzVg+X3Fx0lZSl0NMTmh5bG/NaSR62KMOWfhBYp4cG3Y/0R
 XCHEa1jvjSWtdF2V5J/OPEfdb17AYXrJmAgZozZ7zil81U5vvzDW/Cgu1yWWz2M4afeu/IbNMbX
 V4CU7RaEVVxSXa88hbQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX9ylhNyr7PuAM
 qbDTPmaDExL2x2auS5VaV7jyokQu7HioYQlcTbQ5wtQUEb6nwj1BaGshrsDfhOREHUNwq1Ar0J2
 BiMrERAQnhfGjM5k0LH0XjEW6jiKBJs=
X-Proofpoint-GUID: DAKBjhm1t_ULoscYjLNyMMqEP3DOfjMe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

On 26-12-18 04:59:36, Dmitry Baryshkov wrote:
> DB410c plays and records 32-bit streams at 36 kHz instead of 48 kHz, and
> plays 96 kHz streams over HDMI at 72 kHz.
> 
> Both need a bit clock of 3.072 MHz, for which the table has M/N = 4/5.
> That is too close to 1 for the MND counter: there is no suitable D, and
> the clock runs at 2.304 MHz.
> 
> Use M/N = 4/25 without the pre-divider, which gives the same rate.
> 
> Fixes: 66d76e92d34c ("clk: qcom: msm8916: Fix i2s clk rates required for mclk")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

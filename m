Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812611;
	b=V9tGl5dC/nbEuuaMWNL6z6MXQBNPZWR6Dux1GjnLx2sHWdrypmguOIlUPcK/bEkQ2SHr
	 aFXAwzWr2sHfMCB6xf4lRl97W2qj/L51JBX0wtGARHJkdvbDb2C0iUvySYkpX6sutaog8
	 kQZrpQGeMsa235KuDc8xA5ubXZBiVXDDo1FvMnJhi0Pov2iGFsLQFB8uYzVGxzu0Od+Uv
	 jLgoZGHSqwVF0giurW4DIx7GIFUUQnTg+5LwvPXMr2rWils9/U8Ub17ZvTFdi567lRhqM
	 e2Bw2SU7uKB/PXpPGRl+fgUbBpJ5BvFbH/sNBKYzu68AntbcJbUQgBbsrCny0Fx00JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AF1o09hO+0x3D6N5zejuHkvJ/fwR5CusQVNEGFEjin4=;
	b=PZCWx4ujJSw5x7ps8rzqwEzumWdISnFkQmC7hBH+JaXFztS9HT9fdQSGrgo/l01e8a4F
	 BHIXAL3cuKkVHD/zOSJOtifYOVXNJomozykaZH50xuht595IKbssfNH93O1UKactDGWSK
	 xVckXNFM4VPQcUaa98mlHIQ3oCiv2p9ra4UqNbuQ8lY/nP7KeIsAQvvcV0+7RCq2UtDik
	 R5amNnEnqUeDQDNqMLHDynNfmMKIlwnEYjLEDnBjU8ApYNRBONpIYghtBKy3Az6b6SEFj
	 IOB7tPUWuJnWwc62zm2Cl6/JNX1ECPW/FdQ6YYAe9l99qO+ZebsA7aGE7eYvNKF0Qhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ti7WZiLI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y+TjybTL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9725606A32F
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 10:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9725606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ti7WZiLI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y+TjybTL
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASix3960253
	for <linux-clk@vger.kernel.org>; Wed, 9 Dec 2026 10:36:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AF1o09hO+0x3D6N5zejuHkvJ/fwR5CusQVNEGFEjin4=; b=Ti7WZiLIAAAn/SVg
	f/xdvQ0z2ukq5QFOm1UV7E38IdXwIU4McaJn1sRka2PogRP3NDAST245yETQzOQo
	pcx8IsREOkybY83Er/6R0yhvXZFyCWmRIeT2lsfkxcKlZJSvAYQGTya0KerCeuEy
	bwYf/l1iIKrtGZaczFozcW/eMGio7GvwkIOzsPBSY49lSZCe+oGAToHomAtgqeyu
	EZNzMdPnVVxXDKBpKk/bLp9qs5K0+m62a7XX736y9f6E7sL06zus+1UKsiba3vVh
	riCw2VWHDkyjwdi371kuHxEVkmTdqNbuOUJWRmDb6z7bazbx/Fbkrc9qiVoSmPSw
	JPdMmQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh2xcd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 10:36:49 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso1528571cf.2
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 02:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812609; x=1797417409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AF1o09hO+0x3D6N5zejuHkvJ/fwR5CusQVNEGFEjin4=;
        b=Y+TjybTLuVN2fxdLcQgfTk+u2QPrekbvUNohhqClbgBYZRelCvFnW/mTdBxRLN/EMW
         4j3Bu+aFkwjMf8NaZo/MaLbbyPVQRelMiupu+h+WiXah0i/pGsDjy/sn2sDXIdybsJZI
         2Zf1xf5PeGkj6dvLI/9ZhbSfmqIbituNxV/TdC+mD2Xz1EAtgsFHNP3LcztHIqNktitH
         U3tMBLU1aGncpl/700A4JGMCq+y8Dn2HcHDHwtSpLCSnYRasDuNNXU+0/ptBJf14TyrL
         H2jXMUFRlbHS9ciOQVDTjPNfALrdkszypmFKyOCyN0ZBGL0aDt5rG85Ik95nHAK1gugh
         jviA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812609; x=1797417409;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AF1o09hO+0x3D6N5zejuHkvJ/fwR5CusQVNEGFEjin4=;
        b=urGQ0o4IcMUVyBFDJAu5iFHvIQcu4jJe1IaPmaAaNjeDE+tuiFItrxMGdXVBrK+jjx
         vO4QoSgFUid0VonXrXCbdSpyxA0maEdoH/lFz5VttmE3ZZ1U5NF9R+NlRjYhjHd/yR2Z
         HK35FxEm0PJ7YX2DoEuOdG/sU3EIerC0DWziQGDTDynrZptbVyR44/TC22O8a4kxRjMC
         V4/Vo4+3y6eZY/Exz43BqXXN+N6g1dbLs7yjE+sr9geTCK76RQ2bZIqOhMpERHyaunGT
         FTbKEci6jK5td9ChOmYPStL5giDm5SoMKdTc+WlYst4YWcMcMwbrdu+o1lNxEFrU3S0e
         YcMw==
X-Forwarded-Encrypted: i=1; AL+hErEDnF0qcSq2+O7EI+WZH37HJbbXWPjTwplNZ8vrAEIPk8N61dtcPQ3RcCWoXRgPW+pMuiONT0Y6gT4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+N15gGVetqrtWAH32YHfTuquOz/C6eff8Z0MWteI2QaEYgd+wS
	YsjlrKDuWOTdBdHbcPx7DXuAe9ukJVLEkAG3cci7OMNyf56fBqUwN40kYWfSBL7rJgrgXwGMgRi
	4r+pvlpEwLw7nQUDTeAxBLE9GBhGrx9yXkFOlZlyn47DvX+ejkerFRVY3ywxTCWQ=
X-Gm-Gg: AZFdTZetz/9e4sJUbCG4efqy4sA4bZ2M5foYrdkKumhbrfTyTmHPJawuUHBJGgusaE3
	fJWe3A4qM6uTTFyYpo8UoeaN6YdDf/czU7SZW1dU0T6T+BQX8QdHm0f2KTzhTE9EhkgGXf3mL8G
	A0+LW/c9266x0Ujcj5yygdAGB10qzGF/dnKj3a4k4SQskB4juEkug4A5H82rJv8szTmPCb7ts7y
	we+r9PMTjnrWWnO+tgLmfsyXcyb+eqVA0QFb+WD0hA2aqRP3onUAz36SFdMkQJtt8SiYWhga336
	JxxMhDgJqjLRC6uMtDHi6uqItx+ZQNgD1QTCEO3D88SLrIOXdCugaEDGid9+hgZxVgas14RXa42
	5LISE4MU9jDNfFLqaMJMk7MbqPiEC8fNOuoSEAbCe68Pzb/slA0xpOGbxGqJ3S/jz4qO7vQ==
X-Received: by 2002:a05:622a:e4dc:20b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e850776c3mr9464621cf.4.1796812608856;
        Wed, 09 Dec 2026 02:36:48 -0800 (PST)
X-Received: by 2002:a05:622a:e4dc:20b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e850776c3mr9463941cf.4.1796812607926;
        Wed, 09 Dec 2026 02:36:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c10919sm66174766b.47.2026.12.09.02.36.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:36:47 -0800 (PST)
Message-ID: <4fec9ad9-e6ce-4005-90ff-7f8bb679858a@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:36:45 +0100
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
Subject: Re: [PATCH] clk: qcom: gcc-sm8750: Ignore PMU gating of PCIe0 master
 AXI clock
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Melody Olvera <quic_molvera@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
References: <20261208-b4-gcc_sm8750_pcie0_pmu-v1-1-c3b030c5956e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-b4-gcc_sm8750_pcie0_pmu-v1-1-c3b030c5956e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX9hHfETpvAnqr
 Se0On9mR2/+OAHt3EbYOR8EG28ukhZ5EDjEwCOrX5RROkwXvm1FyOV3npOnQkebZi0lZ3ZPzJJC
 migHQhtNCBHHk0IhLBTbbmviVcRZ/LXLRLAiT7FIvBkKzdIU1CDdx2nC270df4cLGmZha923AFB
 OICvKE2N5asjDDd/1HBcHyGEY9s6Y+DwmPYo57XpPjL5C4Q0vS8o65J5YcRAsBrdyg++CWkzJvr
 yez1tlgBFg/aPIAApOs6/vWGfWNqDtkxbRN3pG/UzHnhoY4VSbW9hoLxyAaUdnYton1I6FA/Jx9
 +YWj3qAM1HHCTb1x/HqHnrqQG02EZx+sFnMuvuJQnFp4SX0f4ExR93A0O6L2b5j+nmfQ9Pr0hrK
 KGs/0TI524kj1ySfvLe4UU2yY9SzHBoyN6zbHyii0uImHsXf5n0fLBQBLWN70V0xNm9rSztZXOI
 WpzAXDuEkGXX0H9aXng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfXxS7FeHIofA9g
 fvKJon8KCqEw+swlAKXhtHW4ivzO4RT0NKNV00EEUQZFQDddwQbsLuWhRPtAzNFzIYAbf8wvSUF
 M7v4K4jzobph7LdIobGyjHUkcxrh8EY=
X-Proofpoint-GUID: jmQwm2AQ5dsS949Lmy0vea9CUkt50P_M
X-Proofpoint-ORIG-GUID: jmQwm2AQ5dsS949Lmy0vea9CUkt50P_M
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b192f41 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=4jJeX3SS3eWmX4V5KPsA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090039

On 12/8/26 12:33 PM, Krishna Chaitanya Chundru wrote:
> The PMU can gate GCC_PCIE_0_MSTR_AXI_CLK on its own when the PCIe0 link
> enters L1ss.
> 
> Reading the link transition counters of the PCIe controller through
> debugfs while the clock is gated crashes the system, as the controller
> registers are accessed without the clock running.
> 
> Set IGNORE_PMU_CLK_DIS in the CBCR so the PMU does not gate the clock.
> This keeps the clock running while the link is in L1ss.
> 
> Fixes: 3267c774f3ff ("clk: qcom: Add support for GCC on SM8750")
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-sm8750.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/clk/qcom/gcc-sm8750.c b/drivers/clk/qcom/gcc-sm8750.c
> index 80b8ec119c55..0144d9f5fcd0 100644
> --- a/drivers/clk/qcom/gcc-sm8750.c
> +++ b/drivers/clk/qcom/gcc-sm8750.c
> @@ -3206,6 +3206,8 @@ static void gcc_sm8750_regs_configure(struct device *dev, struct regmap *regmap)
>  	regmap_update_bits(regmap, 0x52010, BIT(20), BIT(20));
>  	regmap_update_bits(regmap, 0x52010, BIT(21), BIT(21));
>  
> +	regmap_update_bits(regmap, 0x6b030, BIT(21), BIT(21));

regmap_set_bits(), please add a short comment above like:

/* Set IGNORE_PMU_CLK_DIS to keep the clock running with link in L1ss */
regmap_set_bits(regmap, gcc_pcie_0_mstr_axi_clk.halt_reg, BIT(21));

Konrad

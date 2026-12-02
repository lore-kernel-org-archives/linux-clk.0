Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213738;
	b=DSkuQzpPToe1WQhQJD//1nTXS+ZhnLSOBMFKXHw1oC01FGnvgeqEKMix7cTAcJ8pJ4n4
	 F5u+/QB/1rmfvQ4vZCEWWb7d6VqbyGGbI5Inhmak+ofDRf7Mctz3X46XpEhgCkRhr7fLZ
	 r4+JfMgmXYrVvjYX2LckEb/P3oguZvArjJQr2OvuU77Q7eEtuhV1ldXE1pDmVbCt5h3SS
	 YQhpbAlbLR07rlEZr3SckjReCFwXzncRA2D272QcA22gZpk14qZ5iy0mzYpjZKREvC1Hn
	 WBxc7XW2T3EE8Nqpe4vDJ36GmGOpZih7zECgJA+Oye5ed/CA0wcv7PpIy3Am3q40BGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
	b=QHiUUGXf+Im0B0+pIejTIKItr9eYBDAgZ41FzhvHRE12MhAxFv+KF/FdaPTA1UqBC9h6
	 VHFLuM8DK2Qx/v+z6g+Ex437rM1O6UKTs61gE6xzXS++0k6tqyQRrbN2g7hA9QrN/cpCr
	 /j8WAGeXV84Pfc6UDsOQpwuWcVI+ZcIt0oBvpc4uirBzUx8YOW2JGZgx96TG4S+KSADVK
	 h23tYio5BqluM0EevWITqQbolDkIv2CFCZYQO6jDcDxBTo+9Fu1iWTi8wcniCYpv6w9uk
	 j4JrgrGtwjnPw/h1PdjUye5OeaXFJM/x1NEj5ZrwFlIUrjcAorm4kp7o99WiqMIdLsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Us5G0nWz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L15qFess;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1F4606A322
	for <linux-clk@vger.kernel.org>; Wed,  2 Dec 2026 12:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA1F4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Us5G0nWz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L15qFess
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Br8FN1543783
	for <linux-clk@vger.kernel.org>; Wed, 2 Dec 2026 12:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=; b=Us5G0nWzESAcMilc
	+LbH4zg2p/2T2xyBBBPZg6Sr18x8LvZ2N8MOKRaD6KSr58Nu4Deql2qZo9NGUWnc
	lfOzuDzPkecljmH+CFfz4uOcPDyKxmhd9LL5uIrxEGf4q3s8V1AVmAI4MSpIPPKy
	zbePtnE+s2FxoYI/5Hy5955G6WJ3foQawZhKxMjpYnYb3K96zRgrJs6wq9zASzCY
	qRtbYI8u+az7VZK9kAA7xTxAJMe9nQzDV+5xNcYct38EDnUVpOcUoA0K61W+nlmi
	ikR4EiC8cV2IRnwYyc9HrFNngQDiMWGvPXo7rSjJWba7JJfOzC50DTja00AQIq87
	rTA+Vw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq0308-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 12:15:37 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94965dfec53so129263885a.1
        for <linux-clk@vger.kernel.org>; Wed, 02 Dec 2026 04:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213736; x=1796818536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
        b=L15qFessEfomHV/a2L+H6FfpF3nue7FofOICLrOp+DitayAAlD/ps1q0fudBWwupPW
         LcUD/y17Kyqweb0Exi93DaziKObU3h6/+S+AGD7x7aX9UiVTACcXEqaVDvYv8bhnz4cq
         GBCqHyDMIKtFbTpkORUhdC+ZS0S9+KIOnsebAboKC0aGjgUBHbFILhOwx4D7pTxT+lT4
         srlwpvvUSUuFKPDvhj6cIKTqvXYR887RP207VaMxHvXaOtsg0V0KeqSC5Agx+K2+sWb7
         hdxZYjq6LHCxgd/j57ru8vS7Q+qpyXf6sw+aE/rg4ml72zRaZNOl8lX0QB4a7iHSHQak
         FxFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213736; x=1796818536;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
        b=r1ujAV10LvSag8PuLLsx+bQ9Llu+IrITiokl0vM4FSH6g6pzciJoJTMIID9T4WIQHr
         KSeaMCAnQAA6/Wg/6xTupm6T/bTvmX6DvTopmT3A1fPN3C2pBxMz6AmWRq87m6mAFZge
         v71ENH3NDu0Gdnyon7KlSjJFtr8C588DWiV3JkiYJuMFuq9JleNEi0OGvi1QqpLbKzGr
         2QEMcz2QPJyBOg0uwRr3oLO0jBnM/QLEgwrzugGNht6xr5psPODnM+yZERBwMr1SAoRv
         YfeeqoLyb0BakISqYbaXzgW6B7BHvetRcpkR8Pw98TqAKo4vYLWKyL1Xyk/xoXQTrXn9
         AyFQ==
X-Forwarded-Encrypted: i=1; AL+hErHUiIAAk63gGfFxyxueBX/kJCuHosJOeDDzx3yO+fZxdjj0Fj8p75be9OdXbmpqmIS/eSJoc9sRQYQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gvx3p6SzNGjaPC/ybnY/D+MvDWfGH+ol259QEiaZfonr2xm/n
	FT3tI5K3KtLG/CekDOcXXDv2LsN2ogkBW4TDwgUQjtVRcu15qnswTNRCssnwXXVgNw3VFG5uCxp
	dUWCppbo1dqjVRUkC1RnWnOT2+5ALFnGND0QsNhcOF7vqwhXfpDhGwWvqUH/hkWU=
X-Gm-Gg: AZFdTZea2UYIwx+7u/nFgZOi6UPRo+MFTvQDX/YsQeT6d9m7zGfXgcshYGlNHu2/9da
	Xv+d5DTeJW+7yM36HHj48iNc30tWYCixFuxNOm0j8BMm4FYJf1LQpiZafE1ys8d+RoTHC84zNJM
	vZIWvHU9gb/ZQiE+Oc9NcBTtLiNg5m3y59tkmWFRIiMvxhZ8QQqQTAab6lw4J82huOdsGfDB+wk
	tOV8MdUwXpExenWocY23TDAhFJzSLAh1XZBdrtKFnmEvjoZ0GQv0u5m+W+id9+FKhkhf190dvGG
	EQ4uh3o7rUJI1crAU/AwfleW9muNgU2oCnhuEGLJ9SsFYfzWaKF3ut1XMFiegliZx/J/IiKyDcr
	27/e4KyCyF441tp199I7CqglHphyE6uaACeC/emwgv2748n980xSkvrar35q4WrXMI+qRlA==
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7322642385a.4.1796213735962;
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7322632485a.4.1796213735416;
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1342496666b.23.2026.12.02.04.15.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:15:34 -0800 (PST)
Message-ID: <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:15:32 +0100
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b100be9 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Fd0jXNLfNPL6Mm0AG3wA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfXz/0tc2rYuHlG
 jNZv5Edo3zLY7evZynqtBTCOAfPbWjZC0iBWjaFlgU/vDGiqSK3yWFNtJz3QmyE+2QatV9Z76BL
 AHBoPX0q6uctmRE42yIF4nf/Y/whc28=
X-Proofpoint-ORIG-GUID: PJi9yDfqIh4l5eRDXRuweW2T42K22tF-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX1L5/f8oSdNfJ
 Eg5VfgaNEaLgUObVu0NR/6j1BEBGAJkg+EpYtjdOxJ/jN6cIANNdev2lo3tpYQDJjVrYyUXY0va
 ayLxbqzLC6WlHBjiGkl8mI+DWL25fWTFdwrH9YRIYuAQ/bcazlpDvMOjw048qb+wIobnuU/esaH
 CZl5f+TNoEw+SpcEjR53mnctJ1dbRONi2cCqZa4fOq/fufmfjWggi9ZX2FZvuzo8OEOukGZ9B5B
 6THqtWTvodpsVLc5SJZUiZZlswx6Z7AtZMpR/nDQ+8Elaim1unAOfB/Uns7DQCBeVsi2gZb1w8t
 CELxDAdhCsdz3iSErpSSxGtAsQkr52eup4ACbI0A6NqshJlxMZN9OhmNtGEFxIr3JEHBTD6HnVc
 GpSWfSD3+tB+Uze5YPSpBJXUSuVF9evNiydlt8DWTZXCYqH4texqkXVRLiy8Y2P9Wrd1+98M1NJ
 Ig1YZFAW96kY0PSi6LQ==
X-Proofpoint-GUID: PJi9yDfqIh4l5eRDXRuweW2T42K22tF-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020048

On 11/23/26 8:51 PM, Taniya Das wrote:
> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
> Shikra. This lets GP_MND select the supported PDM source clock rates.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

[...]

> --- a/drivers/clk/qcom/gcc-shikra.c
> +++ b/drivers/clk/qcom/gcc-shikra.c
> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>  	},
>  };
>  
> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
> +	.reg = 0x20028,
> +	.shift = 0,
> +	.width = 4,

My robot found out that on shikra, the register reference claims the
field is only 2 bits wide

Konrad

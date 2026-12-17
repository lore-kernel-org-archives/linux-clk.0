Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514840;
	b=lnrydwKYL06VyTjbyuadWjvJ7NwOlAUB8s9R8rxmNfbV3cJVXIT3yi4I+mS6WCYxYzUX
	 YAI3PHjzTnJkgTOYdHf9OLeQSRqlWwBoW8etawAg5d54ackaA9+0+zeKeToYliDxXeo/X
	 NO3xJR/Eru+7QBp3x9+y78xl8+Shie1eTJQjLnCcKHoHguC3+xQA2YxIy0zumdwug0bQh
	 Rda5ArUUzlxvf1HWIPDghsWnuZj+9aiMne7lS0ze6+lYhIQNMXOgNzHSt1d43eMu0DiHf
	 HOCSwhYjd0ZmcV+eKU4V0XgXvBd8PzBTVGlWGF+6PK7k0QgHSVVTtQT9dbIsE797ejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=;
	b=oxlvoE5kqgCjm3tQw+/icAKYt/+WQ6JVgfHlrtEDWidwu5413kOCSeyiT9XlBYQ9oarT
	 qm5RVEeDOuSHrDsklmCvu2OegdT9yMseoZorPe/+6hl2xj0kfKWDgNum8GOeQwSwuxnLx
	 /KwtotwIbshpw8o9cCqd2Tr8ngGbgrtpBCJ0uISERPrglN65PmRr8OBX4ncaBz4hRpdZM
	 EZJtx0UcxH1pQ1LA+BGd30oJGlhP12QcsTjRtORx3yG5O2VQG7oAixZFKMxnyQOWFcqfm
	 K8GmKoJFwLh37ykjz3Xjm24PYcx1XQM+cayEUF+U9LAaKKwIWGP+feE0AIOYKdXCeIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bp8yISjC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E9St5rud;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D5E606A323
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D5E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bp8yISjC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E9St5rud
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQVU1392395
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:40:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=; b=bp8yISjCyMDfUqIm
	jtRKh4oeXz5KlhsD6ySTHs6b5wPzODEUvu6sPglHul97OERmK6DTJrF1RPQ1twEU
	hNjdILsHzTBKSXepr9nsHNBnDw2R5AXXSsaGLX3/h0+nj8eS6U6apd9FRb1j2ZiH
	3D8OXe6QWfcjGGcmvu3GduLG/ULqXPfEMCcq6kZcspDlWAHDQ76MluplXlUAb72c
	3jPrvN/6FGHMuWT4/srEO7ZvR6beTpZBzazBVKImBzVflIH7VoX+4YKfDfsoiBs4
	fokMQTiTGFFXnj4v91Vk0i4ytzT9plQyjzjoI/Aor2n1qKCAnW5Tc5O5SHy5NPMH
	83Rf4Q==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunrpn8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:40:38 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-77f133855b9so23298137.1
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514838; x=1798119638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=;
        b=E9St5rudikbgBnlo+QsK6axfEqqJ59rlVFHIZMkw6iGkoL1fLd99RIoVU5kuAqxw9/
         nknyydaTW+wfX9pjDNWCCdsqBAPwa5SvAreKXZC2Za8DBJ05C4Wsapgf4DCKj4xz4B+8
         oU3kL0SFYkA3Jfn7uFLizutwq53MTlkLRn8NGyLzcueeRDsXqZ7TieFbCTP8mtT0XO1r
         zAKftLtkxfZix5l/jkwq91iDnFm3OXYuTGotC6Kk8/CqLW0oW/UhOG5ADLpHiptNGtgU
         ZNtvD8gwlzbjTpdOAQsZpI8mxYlEMV8aOlZjzv8NaC5KsrKMt9KVB8QH/wRtd0MGGMdH
         qOjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514838; x=1798119638;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h/66+UfcePxScfzkMqFYYymBN71XZk424DskERTgNxo=;
        b=wz++B0ojXnW9ITEXwhTehyyTEsxNpUcur5zqObdiXpPkeVD1fmyVpJf8DluKGVQbvr
         9KA0j1weKPYT0PrxRx2FuyS9MpcoqT1HFjLKf4VltonaN0nVFEJrtV+aJPQkrxek5wpW
         sA37Zyfv29cqsFpWwRp4EJGYB/Gs2XmaCd8E2EEa7kCYj0vnc5QHETf5w7oYCsRm+g+/
         th4VBtTr4q6L+f/v8Ou7u0ImWkglRimJAm03I1ZyqAVTBV42fUKyDLFE2S5ULFVTSnGN
         3ykQ0OkH3p7ItjHQDJ2SCPEzAhljvOiN9tpIKmWjOd2JhkhQudfPxcElkEiAqG4yVIRV
         zqGg==
X-Forwarded-Encrypted: i=1; AL+hErE2R883tiLiRGcX7UbGvT87z3hwmzmJwgmHO42oWhSKyjsNhiS4hq+Lrm/iHyYaVK1aCOaAfIYR9xU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGG5b4bapMb0E30G8obTsczcQFH0zhcSWQgouHAkZ+62wVVEm1I
	AauNuv9HTU21ElsvzEwU0oVIGGnKGbc6bLTvSJZM3LlTYAb3EojWxUVPma0tFpMcL6mczmszz4z
	EGHf9Sz9TafSx9nZJ9/Y0LjLy0HH1rfwQP8ppJhai0F3UA5GABBEiWYYE+GjATXY=
X-Gm-Gg: AZFdTZe9LNslXIPsB7tdyW31t1VWUknWBlkJbZCZkmbp1sUilr2S8n/0xtSTHV8JESs
	pA/mfvgrvvQMCg3KbDgcYZIUj8XEFjCUknEq+L9cAgD3+xo7XD8UvBdT6wkdmiKy8DEQ8EYXzHd
	NesQXAHgLuJ9tGEZVVOGvnxwCKPUXTK+kEX7cokNgRtJz8gdwHICmTbvxJD5WZTS3xT8ya77GPP
	9Roh98xAaJZh0iUEmZ9TLYoaauOM9l4AMsxut8P0uvBpuSnzTFNgI8BfTOcQW1yYuLd1f2RISjp
	c1eHQn7RkNPXfKEDDVXF2DxOX4rAXW7rtTsbjSojXnd3lr9AahO/kCiLp3aqqq+RRBSJKYuyHyF
	7twL55VL/20Yg5B9bujbq04PMTkq5XGop9uBGr+qaS1FTPDjM5bGcP8C2Ul/ETYOeOTL9Eyeog+
	KljjAnBQ==
X-Received: by 2002:a05:6102:912:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dd6bd4e181mr487619137.0.1797514837575;
        Thu, 17 Dec 2026 05:40:37 -0800 (PST)
X-Received: by 2002:a05:6102:912:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dd6bd4e181mr487587137.0.1797514837035;
        Thu, 17 Dec 2026 05:40:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4305f290sm625472a12.28.2026.12.17.05.40.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:40:36 -0800 (PST)
Message-ID: <c2dced84-49e1-413e-974c-395250d2d1ef@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:40:32 +0100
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
Subject: Re: [PATCH 7/7] arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
 <20261217-fix-8996-venus-v1-7-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-7-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX8DMYgTa/zlUc
 JvjHbgohm+4FtoNw1tyr6bN/INuUZXgDe/5xxZdMKUpB6gQH7DJGKKVxdflAAaJKkxwFxuoazUG
 k4KUnB95itazB3uCVBcfmig6P0pgmm4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXwf0JgagmgHOV
 Koh1Eswmig9aOINvyGcr/W2XOx9YKmLK7D7aRas53FoUKAgWuSU3EoLDfTyPiutysZ3Lq8SlJxn
 rKMYT43o90tYCHwVX+ZizSuNoodDQPGGKwuJMUFg0LpFfv8nEOLx1blJG2cfo0a4KIuw+Ovp5+c
 6y2baVsWy1ZslZe5J6Zj8eBwYsek8Qc1H+x1Hb8mEToxtLKcYQ7fR9zVN+nEnB3y6U9SB8Kc6AI
 6YDY2mJugKLhm9fzGy4S88C9/IvNhdJqhD8dNcqsrtByhW2CD0p/PBgQidKcq3Llx70FYrOS7gh
 FNoYXNZ53TiD9B2WmDJ+2Du/MXGnPvhWTPG955NrSHcGtPE9GGhN+sF5by/O1ayhBCxQM53em5d
 RY7FiPnCn0vHozOpr+jdnzAarcA7vYbuydIPd9D1LOC2ydKGKeUSo1b/4rsua4yUBOLaR+WODV2
 1AJ+ZrKx7XAWij/9MOA==
X-Proofpoint-GUID: otfGgb4Hz-5j-0NNnlVTaSmNLNRlgYzm
X-Proofpoint-ORIG-GUID: otfGgb4Hz-5j-0NNnlVTaSmNLNRlgYzm
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23e656 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=9RjiKY80woZDA-fvT_oA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> The video core clock tops out at 490 MHz instead of 520 MHz while
> decoding 4K streams: the mmcc node assigns 980 MHz to MMPLL3, the rate
> used on early (v2) MSM8996 silicon which was never used in the
> commercial products. Both the video clock frequency table of the MMCC
> driver and the venus OPP table assume the 1040 MHz the PLL runs at on v3
> and MSM8996 Pro silicon. The 520 MHz and 346.67 MHz video rates are
> MMPLL3 divided by 2 and 3, so both come out lower than the rates the
> voltage corners are voted for.
> 
> Assign 1040 MHz to MMPLL3. Its only consumers are the video core and
> subcore clocks.
> 
> Fixes: 4558e9b31909 ("arm64: dts: Add msm8996 SoC and MTP board support")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/msm8996.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> index f1050d528957..6c5acce82a7b 100644
> --- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> @@ -962,7 +962,7 @@ mmcc: clock-controller@8c0000 {
>  					  <&mmcc MMPLL5_PLL>;
>  			assigned-clock-rates = <624000000>,
>  					       <810000000>,
> -					       <980000000>,
> +					       <1040000000>,
>  					       <960000000>,
>  					       <825000000>;

Do we need this in the first place? Shouldn't we have a
clk_alpha_pll_configure() (or similar, with the new driver desc
stuff) do it at probe time?

Konrad

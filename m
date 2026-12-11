Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997468;
	b=pjdF41sIEfAg4LcNtu9o8fTFcvMiKTlBAhxh5OzyWFGTTzDR6/wQrjuJ7+m60uWKW8Js
	 xaD34av5P2HVLnE4if4Wsb4r3sx7xQgLgaCtW+B30Ksw+63/5k+BMd/zKRB85Sqp6ybgO
	 Tl5443G0kFc44xk8WfXbcj4N3jminv3vAPRd2QSeCFObvBVv8rgEOL3ejnexnKpIkCJz8
	 5shj53rKWqKfOup5sfZ4EHMp4PT/r5MZum3rOHaP3JVi/+cE4MMlS5LhxLEDPKS9zt8VT
	 fhIIFxnsmpI6Lsoe19kLux0+YEMw7YEAjeVnnESJ6RIAAT4wnK3m/ea+bLgYLHO9DOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fZsrlXNYrCF9WN4+qmPbJOz5IVW90MGkmO3mM5kHhEE=;
	b=sXSu268kRDuIwXM2gYr0M/Jrc1mX54voBOs0vn3rA3SDn1jRPpDWr9yLLD1yJf5M4EvE
	 +NjZUxUO9wStTuRv2gw6maUtKxa9cbVrGydIXtIet+RvYFNk//zryQvl3+KOeF6KwvSPd
	 E04vOglo5vYO/VW2Wji81u/JlYRmBObTaOE8JhaA/pnTc4gVttfbfEd01UTp1LEd/7kIq
	 AgP73qmQrgOQ/ORbdRpMVcbEaElooqxD4Bg6aUnaJnlg13v7x5tQ5iLbA3V65HB2sDYk4
	 bopQkQnJM+oXfT1xSR47PaZbQJqxnq/emiYRSXm3LR8yM6uybxqpVuYXcTKWYbAteRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWMz7j+V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvEw6+p4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE374606A32F
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE374606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWMz7j+V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvEw6+p4
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pBQu2380282
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:57:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fZsrlXNYrCF9WN4+qmPbJOz5IVW90MGkmO3mM5kHhEE=; b=AWMz7j+VfGSwql8F
	e7MNX5KcJQ3E336KKw9Oo+fZ+J0RrOoit/cHon4ipbztxhnxW+EA9s9CPlMc9WN0
	qa841bUSEh1etjCQ3u4OnzBeLeAtRH/E23CX4RmXFT+E4nPvezA7snDYBfSE4Vqa
	kP2ej9r4NdvnPk5pBcG/LpOwIkGgzcWoJlpewzTdhot7VgE1SzoOrCrS4yK9yppW
	ue3Q8xw1JFjNwnYpJWVtVq0qUxYtwgee3QW5KRDOpwfVxDLHTyOgQi0TJglLtGG1
	6AMqW+l4gnsvpeMZMDVAe1Qghm+mkSq2uD4zsvqcBN+bIwoFSEdm4J12OudbDAGZ
	JHauiQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbamqr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:57:47 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55c4997063aso1738811cf.2
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997466; x=1797602266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fZsrlXNYrCF9WN4+qmPbJOz5IVW90MGkmO3mM5kHhEE=;
        b=dvEw6+p4+0YPXmGexmpdAGE6KAGSL7i7BTZGAYEG2dG6KxQbkhRJjA2q8kWKuKkkCF
         tJ4FERKEyspNyWiuX2dX4/xkCpGmPcTuErTyPbhq6Stynyuyj+XzbnPF6zbMoT4WZIQp
         Vzqut879PF8XFxXRswwumjViAK4yDksdvpOui58kgf7Z6Rl/pjpudHvbIbAJoMaOAgL9
         7HQqOyvCBaS6KHjecft0z80EvmnXSmLbKNDzYQMjXdXv+7xCHLDAjoCQhyO5dYqAQhlI
         qeaXT4EHTspzcvvfgeq0DUNcCXfvX3cBeP1tWH8MuuSGE9brQsN1nwAfgFJALm3vcrPs
         lrZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997466; x=1797602266;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fZsrlXNYrCF9WN4+qmPbJOz5IVW90MGkmO3mM5kHhEE=;
        b=feyVbUIMc15LjHU1fp+X6/01iv7YsUryurHnXGZCevpNXAa9ZYoOO3na9w58evkoEo
         gfC84Yu+aCaxMtFDYvO7IjkJ16SZ5Op/B6ETD/a7sK6ZU3kQS5D2aw9hF53BJKG4wpdO
         SmLzmHarQq+PPqT4zcJ2aKzogi9n0YPfzINuI/GniPJC7HTH5N3q9rdiGHsTU5XM4DIS
         uHmZQVELfWIpTmN/FZgDt/wRCpkwizK0rOY+SDCsefCx4v/895kazoR5Kjk5EtdQSloH
         HKRbAZXZbZfdOkLCe4qCht+e6har8dx+EwPgNcSHr4fuehz9HT6L32mUdUCWdmfna+sL
         jQ3g==
X-Forwarded-Encrypted: i=1; AL+hErFHKHBxs5VBN/avTCxHmhBUqEiUUi+zLQSMtmfdwsBtTPyP+14nFWL6mHeM33cthWV/3GiHf+94Rb4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9V/JwBy7/TAqadEgD3RL4nbi7qp4R3SA1nHhXlqT4X3ZtRA5pW
	KX8/mLW556W6Yl2bymvGukItqMJOCPwF0jSGYt48V+lJn2PMhA+chDpRgdpO5FvFIafgiWGTSzX
	0chP9ANvOHMKv/P4Hp6IDKik9XzOiPz674S+7+I9MAJrDXydpDR3ql0zbzc61Juk=
X-Gm-Gg: AZFdTZdbBIkd9DZG7WIe+G/f3w0WI2WtWDEJwQkEJ648LJmVkQxP/O6+Y/gYseaRFnF
	+5bNR1V4izPPpZimCDBhlQzsja/ugvjm9uhbSNFFqhq+PVnVGzCjlXj0ZJD94dvLW7KHvSHfA86
	to65zc+PPBz/8Jj2JfLgIoUjRcMbWdHf+UiaN2Wv+dFlGT+o/TTqKMkjo3+by2A5ulAZnkJ3ewm
	HfDx3kSz4DBodMU7+k3S1XXrUy6QyrTaQOypnyfW39rghaFbC4rVvaUlC+pomEVQTqp24bfPMvv
	Se/wVf9JGT0TwrW9DjwF0nUY5BR44GS2x2WuyKQ/dC30L+C3BNwup/6Sg0l5VENTJnEss8Zq8BI
	95mh1I98ENXCqYi/XQpXcr15X5LLNxDkwtkIEtSF6JYi3EQ+RjsbR6mt7zNM8On1KmXmsiok=
X-Received: by 2002:ac8:7447:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e990c4881mr47430331cf.2.1796997465997;
        Fri, 11 Dec 2026 05:57:45 -0800 (PST)
X-Received: by 2002:ac8:7447:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e990c4881mr47429781cf.2.1796997465329;
        Fri, 11 Dec 2026 05:57:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656703sm83908266b.5.2026.12.11.05.57.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:57:44 -0800 (PST)
Message-ID: <b38d0605-ac6c-4d9e-8939-ce4bbcb42da8@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:57:42 +0100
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
Subject: Re: [PATCH 2/2] clk: qcom: gcc-qdu1000: Add sentinel to GPLL0 even
 post divider table
To: Vladimir Zapolskiy <vz@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das
 <taniya.das@oss.qualcomm.com>,
        Melody Olvera
 <melody.olvera@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
References: <20261125213433.1438537-1-vladimir.zapolskiy@linaro.org>
 <20261125213433.1438537-3-vladimir.zapolskiy@linaro.org>
 <67b17c55-e87c-464d-8c1d-fb015041be2f@oss.qualcomm.com>
 <ec5e728c-e266-4df2-bdeb-6564444a7222@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <ec5e728c-e266-4df2-bdeb-6564444a7222@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX7olS6fYav4CN
 TgLI6s4nCUQqa/SeVgAx2B0ZyEWzV8aa4lLddnXmrNcblKJyAh8EyTTCmofir4UspysdnV1Npy7
 cxr1KIyGyAk2Sassg3rFPzymDgF5Nj4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX9ffNE+eD+jd7
 6uh9WCGHnuUjr8GdFbx8HZatGRwhZq5yTKj7lXLgXCjlwEivt5y7xYvBOnyeO4n8qyoPUcCJDMN
 QQhO7J/2RUwTCQo5D6RDVZXGUYTW8R8o9h3e/tQlq2c+vw/VCy3ljzG9RJjisP44mvKMFWlAwSZ
 A+41ly4hQ7eiLpYm287e/jwKmLQ6GZXcbwEIFYNj7BwHADE5BYrgOxtswh7ejXa/dvWHjWZ+UMx
 FlgPVwAlRaNF2SP2DcVrnYdZV7VXKB/VnypnxjoBWUd/qzW7S2wWiOu+J9y4SIqqfDmGflhAwBX
 LQuyXn6R5fE660TG2S+QnnGU5G19OkHB9sGo4L5LUthq548/UlwrEOaZX6qsJjcGb2X74jVCiMV
 Em1Hhqr8vAe8B1R3nJmMQF6eanQ0/GHzXEqkWCrGuwWtc8ulRBbJDNnRu4VXtVVaOdZKIHvq9zG
 XFOia5XNMCAQYc9IiOw==
X-Proofpoint-ORIG-GUID: Fu_DkAoVP8lkaSvLT63OG1vsFQU3wLd0
X-Proofpoint-GUID: Fu_DkAoVP8lkaSvLT63OG1vsFQU3wLd0
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c015b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=dwaqYXz9oP8b3tjgNXEA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

On 11/27/26 1:03 PM, Vladimir Zapolskiy wrote:
> On 11/27/26 13:04, Konrad Dybcio wrote:
>> On 11/25/26 10:34 PM, Vladimir Zapolskiy wrote:
>>> The GPLL0 even output post divider table is not terminated by an empty
>>> entry, the table is passed to divider_determine_rate(), and the generic
>>> clock divider helpers iterate over a table until they find an entry with
>>> a zero divider, thus they may read past the end of the array.
>>
>> But there's a .num_post_div?
> 
> That is used by driver/clk/qcom/clk-alpha-pll.c internally. In fact, and
> in my opinion, it might be better to remove it and to rely on a sentinel
> only, if you also find it wanted and acceptable.
> 
> And if you look at clk_trion_pll_postdiv_determine_rate() or
> clk_alpha_pll_postdiv_fabia_determine_rate(), then, as it is stated, it
> becomes clear that the table without the sentinel is passed down to clock
> framework functions, and that's the critical problem fixed by this changeset.

Right.. sized arrays are of course better, but reshuffling
half the kernel (57+11 files use clk_divider(_ro)_ops) just for
that is questionable

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

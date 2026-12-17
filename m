Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515980;
	b=TjdVbP0MijQZymlPw+BEAmuA0/fi2hACP3hM2fkbV23SPgCLr67zbigtp+CsPNlmOAdR
	 IEloi+RfXjncJaZfupQRCHVFGOIAKT2Z9JgIzw5lGNLf1qClfw0B2cBE6Ylz5zX/6kK7y
	 lcy7ntylzK+72v4Eams8rlAKTlmlf2dJebj94gTy2jf3qlOfShR5CgA9UlITh6GSUlSfk
	 QVQcP0MVJ0MGh7HLqJi+Kb2wKh86TmirCFrwL8d+qYjJOIrcA3o/6wUplm7XL4LukZ8lE
	 t494DVnR9a2W3awePtZz1vgAYgLSSW4HUtBTtgWUWr1aTp9xhPn8/pfKiTr9+MWQF+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=;
	b=1YK3PuBbs9PEeyOaBuJ/9YGSjNzcsc3uW0QlZ1Gwi5HyXqloL2rF8PUgadtWI1S0GTM9
	 CXfGQGoQlEoPMAmE0i36Bfo15aa3ctyofD+WX+b1nJ2BFpMu6E/jmGsEU5nwsQGqYdxlh
	 mRHLfH7T7tTuNEU3FaCBtMWK/B6kEWU36ZUsh7E9xvxk9yd7kvNlUN1XbOWMH5x1ZnFv/
	 xK3VWZuwAXs7AjTJKhmmtIc6yibQzxqD37sw1BdFx2m48tT3fUZ6hgS+Uuz5eO49BNyM4
	 sfGdXB0J8pNZ/K9svjWDU/FOcyLdaAKq18Q92NHXqhow8e5Y/TQqaXPQBKuY8Z8GiPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHYYVoB7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eKOlPTAJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF26D606A32C
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF26D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHYYVoB7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eKOlPTAJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQPwI2912896
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:59:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=; b=DHYYVoB7y3kwyVse
	414FVZ5PvG/BC04Zp+rXVKf0lJcQ8bdWrwXrNvxaXhnvVhPMdu/FndUDTDrPsTOU
	BXPqXebpE8s+JLViXsdnzCPRtiTSCF5gKyr6tz/qD9Y6LtcyrqNMpIlvpELMz6kl
	mTyyGf4AyWd5lHtCSd/QGtFEjKRGBXAv6JjJaVKyHhCkaYlnjqiLCtbRNk4hQTaQ
	4kkseg87/TlcHZcw2SakYSjuUQs7fykpkvKUoh/5gFuNAiJGUA4eaXAN0HMR22Zj
	jcEIyiFjB1gdArojfmRYiv8y2N6Qko/jZXmijfKgPrnwM7ijEI6beMtZ/urlcKsB
	dQ7j/w==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxmjps-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:59:38 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so50082e0c.3
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515978; x=1798120778; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=;
        b=eKOlPTAJ7c+VO+wEE+K7mvIFz/oYpg3zLlru/7lehuqlGXycmrlJQlycPg3czN7TjA
         tZC7EQUx3vzNxHzCZy0VyDr8r9m41d9z3PM8HI+eu7Td7BGKWAlb9nVxxciUwrP0JLSx
         dUtt+0aiC6kNf4S9IVvXOzvRj59nF73qRK4+72OrfLehN4R04r6c3G8iE1+uq+HJ/vPc
         b+fBewaDtf4xIX2AKJVVy/eiV6gl2wdZ4ZGkQbWhlWg/YUUkN74SemQi0qxWthu5T5/x
         rj7pvbdj0QR6TQOacA77bnLM9TALilJzoeYqaafEtFCppmxu2C2YuNzFQetadwFlY0X6
         m8Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515978; x=1798120778;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmbuR/B8JdiK2tjrog3s1YmSO+uY7K4gElhWOypib0I=;
        b=D49PSLXebNuiZ3ONDwxUYMfxbsSJUr6IATy07GpiefB8jHfi5lIHdb9YguQImnf/fs
         Rp1ls8BwFHTInUy/2EqDJGwNpdA/uc011htQgWfJ8BlwO2P2y0EWiiStQ1dGdSL1mguC
         ipXiiGOSP3m5gxSGW+a7ycEeRNbu2FdCK+idJhTWS/z9KfC/mEehqHPxmvD/T7Sd4fso
         /Wq48k0qlI5AgyWkBQZH9DQU3N2UE0g9FrFbC/JvsYFHlVjE7IUEKbG4ExnhCERcGBY3
         OcyWWhSNyloDDHwqX15sJ/KkJOTshrMTlj9F/moKb12/vQvRRqFvlCiQutoNd/6bL/03
         ZGqQ==
X-Forwarded-Encrypted: i=1; AL+hErF8A6nPCHNfajHUxkcMAOUWVoGtYYQJMwDIxS7QmQGrTG3RbF8HxSo/9vFyo+mllYEvH1s82SCx5nQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG7njcyOHsSK3mU4ljtrSeR3QPadIvYGwo16rU8LAv5qQ7lTYx
	VMrd0bxxSDZZo9NOETHf/ummMyVwsvKeAyGhc4bXh82iXkGp1Z8LKXJbhUb/aXEQF1TaDFmZfsZ
	zFh36XVaCraWH/O4buWRmTcdwrvl5RQbEyWSjhqfrlmvrViaJBX4NOSTojV+Nbl0=
X-Gm-Gg: AZFdTZfS/GzdAtRfQFmDdysn8Tdj7CcDfyrL5vseWmaG7cnm/QwesDHSAsEoFjAjjnA
	V7v+2TgbURt7H7gSZpoCQwuea2djaLMyQrYnuadIVLIf07OI5qK0aoctzjeXmuA4EDyEmcLGPDY
	KQlNLmxSqP97I1vLcH8kuSssCs2tUl6nf5CjRNQp0zdZevR3jrk3DFqhN5Ubn2dS35Gm8ArDkfo
	BinXGOy8Zc5IY3nOJtwSlBpTORfqKbGRthY0fmnvFv3gkCm85uD8BdgBJb+9QlRfkgmDdZ6s0ST
	m6RseC55s5bRoEfVp6qUbFhpvoyIWL86hueGkjgNkn+Kpb1j5JRZuoYeuZ668BxvVSI3d8D5anI
	h6q4wnqX3+BfHbiUEqdo4mHMcHzTpfWBjKbjPvvL6KLvsjvbZwZRvXhROCHp17GhGBp7Et73NkF
	Qkijm8BQ==
X-Received: by 2002:a05:6102:8491:10b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dd6c309e45mr527088137.3.1797515977934;
        Thu, 17 Dec 2026 05:59:37 -0800 (PST)
X-Received: by 2002:a05:6102:8491:10b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dd6c309e45mr527067137.3.1797515977503;
        Thu, 17 Dec 2026 05:59:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm2244754a12.10.2026.12.17.05.59.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:59:35 -0800 (PST)
Message-ID: <a2d99d6f-2247-4e64-b45e-682af61087eb@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:59:32 +0100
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
Subject: Re: [PATCH 3/7] media: venus: vote the CX corner from the venus OPP
 table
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
 <20261217-fix-8996-venus-v1-3-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-3-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: CBOnPtN14_kz4zthdtZWLSrnwwM15GZB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX194SnQ7Fdogh
 b0KBS/ibkMevqnlk2btu0TgIzo9zDhYl7eF/QLdc4KgrDVO3m9LopFPe0o0Hb2HJh7wglKmlege
 K3OJQjVTq1ZeDYZl33RQ+/4XSs25ErY=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23eaca cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=t7f_R0eKAGQQdc0g3wMA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX6MYdaNGCsFpe
 UeXbov0kWYT/Cf4E/jct1abzMF7iCO6I1jaADdq00Z2+wA9r55FE7sT+wgSnPKra9BNJMk7Ha8h
 smS9ZMe+QnADocIrGb5LsPieJ+gcmmUaPc3UbZ6zXyYFAs3lj6mys0H9Nbsj1P3IwV1YbwCuxov
 6I97/tal1xLfPAgyk/3vxr6lwtsRj44wJsPV7Jyu6nhI8MEKEGZeza0P8FyFPtd8NtgygLjiIIy
 R/arNaKmJFBlFBKmxFRqAlpv5Ytu1T6l8A8nQn4UFZpAOWPSOPnfjN2uPu0t/1zadWbt+4AJd60
 lAnTRjWVwbtWmOztFW5YMPVa7JZjIHqCn6ZziycmaNksvbzO3CCZosQNirugIBF1dtuV/aB4poU
 pjJxjK41k/6mPwEL3a7vCUalM9rTqbPkKzmjim7NqFiyETQLdFpXiYZfTguFk2Z5sToUic0e4Ml
 KI97OnM4u0GkZllb/bw==
X-Proofpoint-ORIG-GUID: CBOnPtN14_kz4zthdtZWLSrnwwM15GZB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170055

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> MSM8996 casts no voltage-corner vote at all.  core_get_v1() only calls
> devm_pm_opp_set_clkname(), so the OPP table stays empty and
> dev_pm_opp_set_rate() degrades to a plain clk_set_rate(): the venus core
> clock is taken up to 520 MHz for 4K without anything asking for the
> corner that rate needs, and every genpd in the chain reports a
> performance state of 0.
> 
> Consume an operating-points-v2 table in core_get_v1() so the OPP core can
> translate the requested core clock rate into a performance state.  With
> the MMSS clock controller made a consumer of the CX rail in the device
> tree, gdsc_register() turns its top-level GDSCs into subdomains of CX, and
> a performance state requested on the venus device propagates
> VENUS_GDSC -> MMAGIC_VIDEO_GDSC -> CX.  This matches downstream, which
> votes CX (pm8994_s1) for the whole MMSS clock tree and never votes MX from
> MMSS at all.
> 
> -ENODEV is tolerated so that platforms without an OPP table in the device
> tree keep working unchanged.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

I hope we can make a switch soon.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

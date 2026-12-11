Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997492;
	b=GM+6IAK6BCscZUdRjbw3jSVHEII3awSvfFkfDltIEw0k9TGSKvHjbXPoANqL2hKqKcP8
	 hnQ2aj/yXhmXJ0YcRGN3CKx0f2M0faKWIZF2DQSIJaRk5+stNgvRoELLF/ADlV2IYpYBW
	 XI+F7aFM7cpGrsOLg3bde2/ZP6EnklJOP0+CKee7U18zJ0buu3FJ8j3krMPjEotPkPJRN
	 uYm5cp+yrv9Ex0Sla/wKUZKDAuLcKXHTPGe4JAGAXLD6I/YlSrR+krGjlIIDbohS07LCg
	 6xQvI/05TlPvI01jzx6ttbje1t+2cW320x53a9QW9txpD3wMFp93Mfpq6fIqnCvcVqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a9wMeYoN0PMyuQdAiFDhBePTxlnCVwagJvaUAiBrnDk=;
	b=VPcQntzZDOL/AotdoJ1Xg5/rBDlFp1wLaTofSGHut0mZbncJKpsM5AYQ7S+vQ5Jix2Qn
	 bt5B3h+tfkz2z00+FQQfnGLjJh2EiszUXPLXLFpLnnwIbXvwFSErv83sG5oS7xZDFRVt+
	 1ls/axYk8MNRoMDeEyLMNAFv/FutNidTDO9DyrgNbxD9ABn+aCmqPt6bLZ0LLP9bGyUMJ
	 RsvLEn94EPY7nMpiStfhOIa9905X0wZeLn2I4NXaFEliedFWkBsnb7GkkGqm+CxPFID2O
	 ZvXix7sRm89YqB5SSD5jzqVg0LJk3g/5oipIpH9coSq4NXVfV/gNrWz3bXYKCyCMeTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jdrYI0HK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CHMDpP0a;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FB6606A327
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16FB6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jdrYI0HK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CHMDpP0a
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pnqE904601
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:58:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a9wMeYoN0PMyuQdAiFDhBePTxlnCVwagJvaUAiBrnDk=; b=jdrYI0HKD4+QFXhB
	ROcHLJ8sVugYMRjlPpAqqynYtq10dE9aEOA0xg+hnl4e0kR8f+qtbAGptvAkUe55
	ClVdGedYPbjI/963UMk74+lif5kCR3/Rxl3Eo0Vr1NxGmVOKeb+FdUykxxCHyH1t
	rFQsBudL7KYg+UQQ4paFWOS/SUA4bgfOaFVjnTt0ifkmJXsSbGDD9NlicVuHltGN
	Ez+P/72z3S4Fx+MgJUWMBq/ih8eI/4px/5Vxs4iCJvMFxnZQ70+zVkRrK9E7ClS5
	+9ThxEEMTQoFEY52CINg9xXCzLyzGadf7PlmT5Xz4jDsPSw3gU3SGRQ/8v7H47Fx
	O6dMfg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpane4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 13:58:09 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3ad11f50so2079041cf.0
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 05:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997488; x=1797602288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a9wMeYoN0PMyuQdAiFDhBePTxlnCVwagJvaUAiBrnDk=;
        b=CHMDpP0aYgrF8B0SSOZr8D/G5/k+QFKCMbDUM0lLeWWUt8QpRHEVzjGJn91Ss5T/H/
         v+SDllMu0XlgKLZmgzxxKDpbs+CYEhMxBGBnfRankwvJ89dfoAhyRsstOtN5NgU2CKtm
         FTd5rbiyqU7R0aRvc2Q1Ja9iDOu+FQvcwJ+n2C9fSHkPNnIghfLpRkDEOhWyiJk2tU/b
         PEAXrAFWMJfdrSWCUp2j2U5V8Mnic6Hut4/8F4Li7a79jyMq3URFnmIcy8ab204WuQaF
         mFvMUxxqO8WJV9byixPVu+qu0imGverkIIdqODNN8UTi43HScNG4lnP169hwP9g1szlA
         Oxkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997488; x=1797602288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a9wMeYoN0PMyuQdAiFDhBePTxlnCVwagJvaUAiBrnDk=;
        b=quejrboPGLKFGqz4Fp8A7RZkmwcyiJOkabtPnTlputwVERYJYGb6EqAwsAM2a8Y7gO
         1tPCTvHgal7rompougnyZ0dRNW4yiI9zwtTedJoKlyykicQtFTWzEBZup0gsV+PT0OCb
         Iynlrsv82QuSBA/tfHvLa2MpM7m0jGufXCivOhmo8GddxKVqLWauCJaIO+lKi8BMtrsq
         GBzwcPX8ylqoS2niTBQktNQzhxvtTb7Y4KL9j5RvUl1XmAWaxyhrH106k1GtnvugGyTC
         kO8XJWLpDz5HTbMq/t7I+SZyfUDhAfzIkz2KbdG3p96K3nP7S7XalEz/nRcMyBm/wE0w
         DJxg==
X-Forwarded-Encrypted: i=1; AL+hErEu3seUSpyQXYthSV/qRuV+3lelJ0E9KPiWF/SOp3jpRNuGiQCqobhSDLzPMi+uKulquV4o+kbzITQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JvhRi9r7IdUkGtt7GP3NMelkhlt85swlm8PPkZnXwdEoUXNR7
	U2Z8nUyEvmmZIBsJdIPSYonnWWpk+moZT9GvH6VXuKhy5K6LufSC5SjMdyUNrR3Hk+Oc4y1ISxo
	LOw+qKzuZ0W1mQEdl0SxmEVsqz1QOHiXvOBMNULq3QcFNrSLmmceBS6T8RAd1hss=
X-Gm-Gg: AZFdTZdLYs8/iUBFLa53C9HQVF43rmZll6pBYhXqbWipNJde1HDyIQHESu7wShFPuO0
	/aKNoRuPAXspVgX/u6hWnk4GO6z4a1ZmCLiJsUKJAP5rXE4ThmA6p6P+G/F796lS4MW0qsyEWxH
	EOBsjzKeQvMLNpO9KWVIfMBL2x3E47dcnQ0u9+nuDFV0/HJZ1enuZ7FEHoZzFTV/YEzre35ECPs
	KK6HfsfDqWdcs2/BarU5i2Wb4l481pNc+NdiaD8gdtdeyNl7ThN3VuvjjEPKsyBU9lnTHaVW8+u
	lnfnxzn2tmEkN3YhRQ82zHFV7ssAn20c3WwEKzfgEfkr+YnmDc7M8nScf9zCERkM7iqaY7N+MQf
	fCo41YVw1pC9RNBRhZ7bKgJ0zBcHl/cwuwq/waMwVM0btc2D97zP7scRquf9+TFx1d+i8IFY=
X-Received: by 2002:ac8:5f47:0:b0:55e:67e9:be7 with SMTP id d75a77b69052e-55e98e67d97mr65935881cf.0.1796997488269;
        Fri, 11 Dec 2026 05:58:08 -0800 (PST)
X-Received: by 2002:ac8:5f47:0:b0:55e:67e9:be7 with SMTP id d75a77b69052e-55e98e67d97mr65935191cf.0.1796997487730;
        Fri, 11 Dec 2026 05:58:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d098560bsm83581366b.43.2026.12.11.05.58.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:58:07 -0800 (PST)
Message-ID: <9520f895-a222-4f11-9c82-3afb64f8b714@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:58:03 +0100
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
Subject: Re: [PATCH 1/2] clk: qcom: camcc-sc8280xp: Add sentinels to post
 divider tables
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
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
 <20261125213433.1438537-2-vladimir.zapolskiy@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125213433.1438537-2-vladimir.zapolskiy@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX+yF3dNveom8u
 l91CTUrICglX/w3otU9EmpuLifowlOZEIhG8lZN+rG/VVXXHNL5TaKOYLMY/8SoPVT3jiPfOYq4
 jNn+5uG1iEAtsm3dRVCLgcLfv1G5ulI=
X-Proofpoint-GUID: iLiI-YfWTtn1Tft-DBEqUEsL8U8vx7MT
X-Proofpoint-ORIG-GUID: iLiI-YfWTtn1Tft-DBEqUEsL8U8vx7MT
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c0171 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=q3b21Yqe-SLSUWmYFpsA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX5GJiyH53XNWD
 6tP93tduq5D6i8RsBGR/3PtHz2f2EZHRmadY+gmaSEysL6xw/bsGBvZRbQemM0JtVLs3q61l0HZ
 XGT9hdVQRYYS801eQUBn7g9T/WA2izvlcM0K/ZrGnWrOuufv16UlM/1JeeJ96/JGa6zLTU70hsM
 40OG2rkg3P40N58aklehqjnbb0KXbEOXVT/4RwHqA9liDFUcBTX1TqiVGpBgNPlU63U5Seidq8r
 5K3I/Tw5GZ4Qcm1pCNlV+qh5axoUgiTnqGzUOHQWpKO6z/79wijBDVVXQvNVpawOWBD2fyWT+NH
 OGuhQBJIGEAVFH8HEL8il0rgMWuex4s9mc6WJm4KnE9srUpre4tr8vxv5Tv5mqDsLc0Q91w7D6E
 At5HpSLqrOC8IGP5uzhB2TATJfCdvWPxFfMw2NS7vTPuhAbu7RlFVSQpiUO0It/fYbdR992ji8G
 Hf0m0wkGZ53ldEzIM+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

On 11/25/26 10:34 PM, Vladimir Zapolskiy wrote:
> The PLL post divider tables are passed to divider_determine_rate() from
> .determine_rate of clk_alpha_pll_postdiv_lucid_ops, and the generic
> clock divider helpers iterate over a table until they find an entry with
> a zero divider, however the tables are not terminated by an empty entry.
> 
> This may lead to the out-of-bounds access by setting a rate of a clock,
> which is supplied by a PLL post divider, for instance a rate change of
> IFE, BPS or IPE clocks propagates to camcc_pll{0,3,4,5,6}_out_even
> clocks, since the RCGs and post dividers have CLK_SET_RATE_PARENT flag.
> 
> Adding the missing sentinels to all post divider tables fixes the issue.
> 
> Fixes: ff93872a9c61 ("clk: qcom: camcc-sc8280xp: Add sc8280xp CAMCC")
> Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

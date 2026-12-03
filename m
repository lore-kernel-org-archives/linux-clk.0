Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334935;
	b=GMeqNensuxB8GRq9hLCBRc4qqWzhv0ShBREfjFsPVAZd9UnWNutJKzAAkBx/4/uF7mG5
	 j7mXdSi3E479ysbPLC6mfBeoJwl7wcULt44kYgT9HmO1hAG1QHUinx7CZoN/ZxpsHWfVC
	 8nr5QmBGgi7NFABrLJUoGwro2oz7bip7xtjgjvJ90FeVSZP2d5GghjSSjxxuwTDSt7cU8
	 uhhgb7V8aHoKaUOjkggqTijlKa0M8mkOHcx0r+zN4LFrOGabLWKxeAl6J17DjwRs2LnpU
	 OmS2R5nFVONP0l+v4haW8KFapBE4tUcvWGqu2vV06aSiC3QkjmzzKE6jTadvpABz2RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334935;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yjjf90xrulkOUm+hBheIjJV62AJqU8pDBZ7u7CvQ0Ds=;
	b=lruEujy/NRQfXnpEdwfwHqguMGpe2Z8xY78nkpGUf6YeFsvyiyxMQ61toe8aUoLUjdyk
	 /Vd22f1WPbvbKnHMPluhaQRRBr4AmiPYaw/abj5eKbBwQVaA/Q22Jqx1KR0hqRa9CuJT2
	 np1qg/I3vwl6EZCSLYKhjtwVv4+gf0ObVlzr+mCty1vXRJQ4jtMKDwsTG6tiFbIUXrF3r
	 IzXDjH4FNU3++Tl0yCE+2IwY0IkqE3HZEGtUS6lZ7EO4SyKl9krF/hleqbQ+SLPSjKXGj
	 eol7CDZAMQFZNcsTKlZ4fPnogHrCt6iPyBYGQ1Sut2Ta7b6ktF1ZGFpouLJTSO41eag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EptJaxs3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BDVvRcyL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EEF606A32C
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 21:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3EEF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EptJaxs3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BDVvRcyL
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6GMI1682723
	for <linux-clk@vger.kernel.org>; Thu, 3 Dec 2026 21:55:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yjjf90xrulkOUm+hBheIjJV62AJqU8pDBZ7u7CvQ0Ds=; b=EptJaxs3IOaNYbze
	oCUMPe/YFvawgOvp+EnCJ2H4p+hsPkwIL0a1hKM1tz5xBVMZWgqmQt5Zk3EE5dEm
	DhyEbA3MqtlkqaHO4cupI0XVYHhVy1UZp74xMDUIWHdQkBsOPfa+x2Bt/BKmA0Qx
	O0B4qCFNj8vGQFWQJrH42KwAtvngozINgzx4hDfafor4PihZZnD8rhihl14xZrcJ
	Qp82GFKg9G2bDOJR/Ugm+Ng85nvvTVfmZ0FQoPuCKubqffoQ6T0AenYI7/Dgxu3I
	GpumtyGJUefWLEh1nr7pgwp6TCdj1FWWOCeJmxaZvJRG8JStqBEftn8/hqCI2j8w
	rxjlIA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg21r4uk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 21:55:33 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so73178a91.3
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 13:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796334933; x=1796939733; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yjjf90xrulkOUm+hBheIjJV62AJqU8pDBZ7u7CvQ0Ds=;
        b=BDVvRcyL/w5HL/bWaVwa8b2Br57G/x4obU2TGaTbSOevTLpjU0LUtD4kqdBgf3Rxg1
         fSWZoJUak86BR6bja3OO1QXm+VaF+zfdPnZTDBgZqgay4wE2Pi0ieuGeobdue79c95ZW
         NRS7/jY2wtSyVWdStIurnRBhFOdeud03UurrOZ7PsIzcTIaQouDkyV73TYJ6qDuH2hTj
         t865VGYKNBl5/0dDr4PXg1jsS8ll6gtABH6avECJ7l9ZAfycHcI7zhokP+Pvwqhy+nh1
         ee+zNms/HrAduQGLF+aofG6DryoIBiTfm7P1JmDW9PqwMBE1t2QyU4tJZgmxXjQBwfsB
         UByA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334933; x=1796939733;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yjjf90xrulkOUm+hBheIjJV62AJqU8pDBZ7u7CvQ0Ds=;
        b=QpESh1zHiuWx268+Hr8WEz9je+EDBgN12YpapLZe+KPZyvUAahyC/CiAL2v7tr+eAd
         ud9pcDk46GJFdn/5FAAZGkxZVpXhN6YQz7yb9ollF8aKwEqRmQJPyYXDkeFOmrOe0Vyw
         J8v9uFqujKMKizIarBKDvmqBYDAltL8bHmTF6KyipEsK4MAAhmmUuZCjuqp+CPSw0dGL
         n/Eq493dytpAlpsNfSM22Na8jz1PYb1+jNvSQR6uhgzckfWUbqWl837f0TKtweIU2dNG
         19yozGvsg8eDSj1YZWp0tzZhLYRRln8+yviP7o2FLaY/TqJAflgnVWpyZ6+cphffWX//
         iSQw==
X-Forwarded-Encrypted: i=1; AL+hErH8P1FeYw4jY+q6kfzmm5P348KKeaOk/f8LUOa0aFr9+O+G7tzOa8tUBH+aXXhtthT7O4cbJHhn7kE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OQlrYIFHHWBQ5jHbC2mOFnTia3XqCDBQ8mzERqqGOVW0UNSau
	T5f+w8jsWbEL0hjjjgDuASO/amwgP76I+XcG0Q9DTVFf855IFLeJ/dJOVhEchRQqyqzOiVEJQ3q
	+MpjaMPtqTKD1j3QPUDwXOwehKGypWFuvqJ9q2CAJ/MkeR9GZH7OMOeMfpKAuofw=
X-Gm-Gg: AZFdTZcSPtcSnFeA2jiKrAiqr765uL5OgXYUf4CNHGh45fOhzJS3Ds5/zWeFzpHWDhA
	S9pC0yVMMXTV419RAPSPmbWv1QakkW5FamaDMHtpVn6TLIA+Yn06lYyIKS2KKfB/Jji3WJPaB05
	KJQ1vHpKi2NuKAT1wNI4PyqkDvcD9mgd+dm+Ywh9rlEKq34NL5OsOdsrY4Ui3smAbBvxuBt4BTw
	AO7X1o3IU/eaXtKw4qV/qcZDQLnVx39KjF3dU2FLu+hkAbGDtXy9RLicd8GMg9m20uS8z37PGmg
	n2vzistSh7mlG/V8Tbo+oyCzmBmrstHlvY311H6EC7T1j0Jtc9uU7d7qLgDutuNfyF9q8sipU/b
	/CwAgI/WwvAVzqApbT0U5t5L1f275cNJ9SF26B/aQMerR5YfaNM8rYXYwrLG9ysSHd5gBvXs4Kv
	9ui/YaIYPssb+CQ6Nd7xG9JqFGOMAfmofCm5IhCIU=
X-Received: by 2002:a17:90b:2ecb:b0:3b3:acea:46b6 with SMTP id 98e67ed59e1d1-3b41c95e795mr43801522a91.58.1796334932826;
        Thu, 03 Dec 2026 13:55:32 -0800 (PST)
X-Received: by 2002:a17:90b:2ecb:b0:3b3:acea:46b6 with SMTP id 98e67ed59e1d1-3b41c95e795mr43801501a91.58.1796334932335;
        Thu, 03 Dec 2026 13:55:32 -0800 (PST)
Received: from [192.168.1.8] ([122.177.245.224])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeeec18sm2539a91.4.2026.12.03.13.55.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 13:55:31 -0800 (PST)
Message-ID: <7c9ef6d6-3014-4d9b-a676-01c58df291b0@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 03:25:25 +0530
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
Subject: Re: [PATCH] clk: qcom: gcc-shikra: Register set_hwmode_dev callback
 for USB GDSCs
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261204-nord-usb-gdscs-v1-1-254a035965fe@oss.qualcomm.com>
Content-Language: en-US
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
In-Reply-To: <20261204-nord-usb-gdscs-v1-1-254a035965fe@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfXxOhUErkERjpx
 bzfF/+B+fjW804k+Se5wc+i5hsBMJ1L/7Em3fEQf231e83n+G4lgMgiRQGBaKu5d0+Q8S1Cij9c
 pTd7VlZYASVMII9kLAcQFiGwXmekmNAvgLk8KGkdGfzNnAbgDDqEDxvajHFIA/H4ppVgrOzQsvP
 7bJLMan8WvNX1Sn88u8yOZm309isMm7BtZ3GqmpuRQa3Uaw29CP8r80CHNIjm1nSCqW8mH+1y01
 KZClIynZUQI90X68U5s0nuvzNb54TLCzghvzj/tEInVhBsP6xtM9rY2cENhH4Xba7Y+zx090ONa
 fyZi+5t0MHcHJOyaZrfcYB1XKqNBknfQDAbxR5XeWLfECbC05UP5nE8cRKMPtbzabN/C+4PtpDv
 /61WKGiMVDBMB/Kul2/EwaaMCmZnmx4m74zXaZwhbAPIdSdxHh+KH6haIuxRkp9OfYz1SvKp9rN
 QtRZATP/eAxPADrTDrw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX37Oo39Dp2VWQ
 IgjJ2kIPWlw1QYYU9AweOJ0o6wXkIcl0IK4wSV35mooeqhMRIO//FGz9cc5N+IG/ELps2IwXZgG
 zNeivxKmmCvI6YQXs1RNcUfvSYlaB2o=
X-Authority-Analysis: v=2.4 cv=Nr9E4MdJ c=1 sm=1 tr=0 ts=6b11e555 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=+ByU4qXqoMMfN2DNRaUv8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=18noLn4LTzFGT4vU5qIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: hS_7eMUdvUWNokmpPLjaSmXP1DzkEgA7
X-Proofpoint-ORIG-GUID: hS_7eMUdvUWNokmpPLjaSmXP1DzkEgA7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030087



On 12/4/2026 3:21 AM, Krishna Kurapati wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
> allow the USB consumer drivers to keep the GDSC ON based on the
> requirement in USB host mode.
> 
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

My bad. The patch header is incorrect (its nord and not shikra). Please 
ignore this patch. I will send a v2.

Sorry for the noise on mail.

Regards,
Krishna,

> ---
> Following up on [1], this patch has only been compile tested.
> 
> [1]: https://lore.kernel.org/all/20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com/
> ---
>   drivers/clk/qcom/negcc-nord.c | 5 +++++
>   1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.c
> index 68ce4d6278ba..8f6a8cc8edc7 100644
> --- a/drivers/clk/qcom/negcc-nord.c
> +++ b/drivers/clk/qcom/negcc-nord.c
> @@ -1706,6 +1706,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc = {
>   	.clk_dis_wait_val = 0xf,
>   	.pd = {
>   		.name = "ne_gcc_usb20_prim_gdsc",
> +		.set_hwmode_dev = gdsc_set_hw_stay_on,
>   	},
>   	.pwrsts = PWRSTS_OFF_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1718,6 +1719,7 @@ static struct gdsc ne_gcc_usb31_prim_gdsc = {
>   	.clk_dis_wait_val = 0xf,
>   	.pd = {
>   		.name = "ne_gcc_usb31_prim_gdsc",
> +		.set_hwmode_dev = gdsc_set_hw_stay_on,
>   	},
>   	.pwrsts = PWRSTS_OFF_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1730,6 +1732,7 @@ static struct gdsc ne_gcc_usb31_sec_gdsc = {
>   	.clk_dis_wait_val = 0xf,
>   	.pd = {
>   		.name = "ne_gcc_usb31_sec_gdsc",
> +		.set_hwmode_dev = gdsc_set_hw_stay_on,
>   	},
>   	.pwrsts = PWRSTS_OFF_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1742,6 +1745,7 @@ static struct gdsc ne_gcc_usb3_phy_gdsc = {
>   	.clk_dis_wait_val = 0x2,
>   	.pd = {
>   		.name = "ne_gcc_usb3_phy_gdsc",
> +		.set_hwmode_dev = gdsc_set_hw_stay_on,
>   	},
>   	.pwrsts = PWRSTS_OFF_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1754,6 +1758,7 @@ static struct gdsc ne_gcc_usb3_sec_phy_gdsc = {
>   	.clk_dis_wait_val = 0x2,
>   	.pd = {
>   		.name = "ne_gcc_usb3_sec_phy_gdsc",
> +		.set_hwmode_dev = gdsc_set_hw_stay_on,
>   	},
>   	.pwrsts = PWRSTS_OFF_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> 
> ---
> base-commit: 3010f4b0fcca1d50f850ac6524275435d5af3502
> change-id: 20261204-nord-usb-gdscs-de8fa4cbc070
> prerequisite-change-id: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406
> 
> Best regards,
> --
> Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>


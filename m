Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337138;
	b=LMbZFTg4TjYp7bBGpdECUNB3IW7wJMsb8MnYQNCsRqBrA5zo9+OdZF2vx6HIob47HQNR
	 SgBvTcnYm38nYn3tWgImfPciOteqqJ8E4H/QEq8x2eCLe6z8XUnvYFMe7Of6nCkO09If4
	 yM2gOztYuJ4/hItSpLfkBLv6Zh9v6GPiZjd4th/52RRP1CZj38NTFEDQNsqbwNXGKme/m
	 5l7/nYtrfPpBzDLExEY7NdO/V2avyhqEm9q6FjSBYEB7Stm04+Y7uBzCjLaQvFUgkSRYw
	 bquCqwiNk3WO5zZzoAMBIRP08epwZfDe4L2yHbp/OTs7LWrVHlcPfrw6/hsq7xGDpHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BBpDY9yZ7GKy3oRYBolSCyXQ3e9nilPGC9aR16HuPRE=;
	b=oSTr0iKzUWXORbfi2PGN0TIwPCec3OZMlm/T7x6BC4ODrnu6KzHCY2A9b1N7hi7aU3pt
	 X9RRd/1fPJujn1GjcxPKwDWWEhiTUDeVUBTmo7GkP3nqOhWIDoR9n6GhrtipmX+21oqDG
	 PC8qGSjYY3+eAIajmKK4rHC9VivVJ6aI418dCcPIZ0yltpARqxkD7B5G6xZ9mdxXXxAxC
	 LgrfCBIpuV2PM1JcorEdP0Umwk8aOpNnSWjOlkIL5ihUPCJqissLrm66kNn7nFDJ2N3BO
	 1wl4qgoQAdiXFnZxU/PnoCkCZVhdy8+rjE3CoaXqb1O/cvkCjXWU7g8clX27klMuJ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWTlnE3v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G2kpyU6c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8217E606A321
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 12:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8217E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWTlnE3v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G2kpyU6c
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7ck8x3917482
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 12:18:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BBpDY9yZ7GKy3oRYBolSCyXQ3e9nilPGC9aR16HuPRE=; b=AWTlnE3vOKO1h8+4
	L8G/AZVu32KH1zgLIAHNLZGq8cXeop1umM4U1VoL1lxwUyTjZZtyr2BSNy0j1BSO
	EVMjkImqdXH8pF/5oyZg0C2L2JIUUqh8HKe91HqvIesRJk5xRM/HIBhrz3JC68Q/
	wWO29V9XrVz3xYiG2p680JYzd2xLX4zkewOKt1Xk6wKmrH5evmOlahc19LOzwFIN
	xrat9wjKCT+K9RaT+heUgjKtiF0AEzPAmcxxv7cBXTwPHvuzmOrOk+pAge1SsPkF
	Rs21z4KaZjusk9jgVRYyrIcVK6m0ubfmEan4PMklu1BWBMRUXIWBr1OhynWk48JL
	AtzHwQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgsanw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 12:18:56 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso665616a91.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 04:18:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337136; x=1797941936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBpDY9yZ7GKy3oRYBolSCyXQ3e9nilPGC9aR16HuPRE=;
        b=G2kpyU6chPo8ebAvhG5TQTd4zW0ULLN6WH5vhVVQ9yDx9nZYMI1vLTDTedJzMxhK8u
         +7FLd9Hahwz6Fb09gdrbCmm67K15pLjHQk1t7YAItl6uMF9w93r7S0nJSpu7WZcIiGvq
         gQYZ8eKQRl7CfBMqtswaaaBUeg8c+juSOlRcPUyCZb6J79bQ89O1S22L+/p7kUQcBz0j
         V35eSJIgUxMatkM38jooTQ477Q39G7p3JkOtCD/DImteYXPFPDrOF1NjBERJ543bur2n
         bwCTSTqRwmDU50FoVL4RrGKOABndov7EUUP/MQxSBHnIa4MHxRMfw54xwLkGKcOISh75
         hu0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337136; x=1797941936;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBpDY9yZ7GKy3oRYBolSCyXQ3e9nilPGC9aR16HuPRE=;
        b=uZXiMVNdJNj9LTvTTFUscKWDSSDph+NVXXuLrqRm5xTZ5773esPaA+cKSIolf3v56f
         jVW2BiUwfytc4cfqSRaPRcXDZ9x5IuBY3fo4F2HNIaNDWD9SgjiLMWAsSXq05IlyqGHg
         ZqRk39jAYVxGcA22XtAfkWm1K8HETDl5DKFoBqTxpsYi3X9FMcpItWpnWROYv6uU2SMQ
         0UVwXQnP8prls974FWv8CHuAf5xRvVImdZNd5gKI+Tk8pzgI7oh5rtiY+iGj8UmLLpd0
         Pvs3XHKxH6flgX4W7FAd3h0AG7nbiOffxNogBHdRbXhle7X7J0rTRRkgiU6P7gn6ACxi
         JMbw==
X-Forwarded-Encrypted: i=1; AL+hErFqSmQYD8zxVEbvoI5oR9KsfJ2EmCNizDHmzdC0YPWZZ89X3g8w1Kb5bFIPWMfs97qOUtmWpMjajrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqj/U45xugOX2qTlZAq2DFsB5NGRCtU+pTVe/k4N0InAlhrkgB
	ElHMDPenKPfxqB0SLr+y0FNqXI3Mn7oEJM/8t+SKsFpynNkK/kkpxdRotQA+VBLIPS7NNAvnR+a
	4f1d2GtsVVadoy+dAZ1qYhmsDnrgPSqqGJTFMbQdKitasyj9NniCkRZEkeNzU/1D6XYJq30sOOg
	==
X-Gm-Gg: AZFdTZe2W7BJejznwnU/ySniR0Y4/QJ7+zBOd73/i/IHqaUmLcYz4oEbJ6tNZHyK6si
	IJyZB9IZHjexhuPmk6QSAhqtleQbgvxMtNQrS5HRWk0q2ElAag5uMp/pZbfjvmxlvfXzR1S59/E
	UFXVWGVFh3dQBLESPsgSDZLQpkoPHxJZHDjEmD/MKJro+I0qMMOhwdMMPx0Qg9sz720yfjBhRvO
	CI3vnYXDY72jAUQIs2IMm9deNwDASnfCEeSTXqMqAGubeXVQZekMGc/UN1DVhwrsaYi0PXgzqls
	BMsJaSxMZ7ayqWGV80E6IUf2Em00LjgiIMeGK76Fzug8+Ca5n88cHol9IB1HuGaWWqxMTZ/TR31
	yOBDYugMWqq70hrfiFrw9+g2eo5mEMwbEbu1Pft1IWskZy15Fcpe8uyaZH2unFowU/7/4CHcGcq
	TA5l4SlZfRIZM2ONIzu6EP9G15UACs1UJxjMKeoMBxQ6kGHqjnH2OWqBnr0anioxezNQ==
X-Received: by 2002:a17:90b:4a46:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b8ea01166emr7896292a91.60.1797337135430;
        Tue, 15 Dec 2026 04:18:55 -0800 (PST)
X-Received: by 2002:a17:90b:4a46:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b8ea01166emr7896254a91.60.1797337134891;
        Tue, 15 Dec 2026 04:18:54 -0800 (PST)
Received: from [10.79.117.95] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm4013036a91.13.2026.12.15.04.18.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:18:54 -0800 (PST)
Message-ID: <af21b2a5-dca4-4ddb-97be-233a324084f6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:48:49 +0530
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
Subject: Re: [PATCH 2/2] clk: qcom: tcsrcc-seca: rename the compatible to
 qcom,seca-tcsrcc
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
 <20261215-seca-tcsrcc-fix-name-v1-2-a2106e51f378@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261215-seca-tcsrcc-fix-name-v1-2-a2106e51f378@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jYPwl8mGXLT4ATYof4x7o5VKWG9tuwoS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX88sWFndf6zQp
 Y+fPbGXNpIfr2heJt0y1dEOVODQGBgpW1m/Tjezij8MD9zuBQ+VFKj446HEKBf1O5WNdSn5gMVp
 BRe0n2jSsbXuQ0ZgpnZTHGeug9ZyU7k=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b213030 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=IgCXStm6BVK3_8f6X38A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXwq5moukrWHuS
 7NiLLecym5YnK0xdFOK3fdHzQsx4AhrIZuEWFPjgDyHuHYggZEirujaDCM05Da8IoL0yVBPWycd
 o93X6prG2GGTUiQuXsBougBJpBYZNMNGulA4yYxxnXjVkEiKQekkxS1Zmb/L1+q7oAzyMTUHnOc
 dAlNIYPHU3LCg1wUqJf+jcP6TwxkzJiEnr5bc1pJUBL4/7Kp4H/G767sR+bxPqfO7HyFdERs20P
 WTCRzLO3+5FMKelAKYLCSwbTaqBR5ueJOtgiX8pHTQZRGflrPVF7ODIkL6zMW2Jey9cIGAvZKyj
 08K+0+PM/RBeHIjdk3FW8LiMDSeJZddOUm1767ccUbaYm2n4mtCqFO2SDKqDaXIYzujefUjuQQp
 xXV4I8PPk8WXHsSup6nkzQtb5dC1hRymlefLBjW2RzOjft9p8bzRD8V0oN/43YSb4SRAquS40jA
 ykAdOU8Y1Xw6qvO4jiQ==
X-Proofpoint-ORIG-GUID: jYPwl8mGXLT4ATYof4x7o5VKWG9tuwoS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150048

On 12/15/2026 2:17 PM, Bartosz Golaszewski wrote:
> The binding now uses qcom,seca-tcsrcc for the TCSR clock controller,
> the same as qcom,nord-tcsrcc on Nord. Update the driver to match.
> 
> Fixes: a222eaf811c9 ("clk: qcom: add the TCSR Clock Controller for Seca")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/tcsrcc-seca.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/clk/qcom/tcsrcc-seca.c b/drivers/clk/qcom/tcsrcc-seca.c
> index f24d9d2aad69df7fc89e43fb35426ebd3493bc1b..d9b23ead16978653c3852e76cbddcb800ec8d82c 100644
> --- a/drivers/clk/qcom/tcsrcc-seca.c
> +++ b/drivers/clk/qcom/tcsrcc-seca.c
> @@ -121,7 +121,7 @@ static const struct qcom_clk_ref_desc * const tcsr_cc_seca_clk_descs[] = {
>  };
>  
>  static const struct of_device_id tcsr_cc_seca_match_table[] = {
> -	{ .compatible = "qcom,seca-tcsr" },
> +	{ .compatible = "qcom,seca-tcsrcc" },
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(of, tcsr_cc_seca_match_table);
> 

Reviewed-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>

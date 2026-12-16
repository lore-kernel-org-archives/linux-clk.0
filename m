Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430948;
	b=mYSzwHhFl2efkSOeNSmGAxYzqIrYohgCGLjGDCsH1WhQATZlyg3YPko5tgKBPmu+kSPb
	 BLoBjXAdF6474vvAcCOymwpi1rLr/9lmw6j6N7b5TSr8JsMuZ3ftuS9KiJf2YPqM2x8i9
	 8b4yGqXpPXHxwqIjxWTUNAjOPWD5nhSBHGto4fQ9OeESUdl9RxrpZbFUDGCWPyOLZnRVZ
	 zpQ/eBcY2prmqzkDRQY80LsgHOAizE5mH2dsluvnWHWHng+dXeDtUut5L43rK2iI1shbd
	 4JUsQPIkbykXzJz+H9x05T0W4h9zS22T7wzeDY7PGhidR0UcdI9Vl7FxiNOXFHtyBFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=;
	b=p/022sDb/Axldlheus5R2qhTQrAp5+/zt5hDAhrzDXXvFuqmwHOWFauxiJL28wkmm9Z3
	 GqcjbQczoqdTnhBd2y21c/rWXKt3eOLZB9EhARPJiH2gJ25yGJflCgca9BxaU+7xhb14B
	 mYq8sl5Q3kAKf9ToZwHCG0Pw81HzCoS9Rk5sxX3Nyy2DupBD2nbOeXqc0lcmgWTlNEF1k
	 6Fqo74K5tJXFySXSILcaQKzMbLvI8wFeQdWlA6z8zqaO/TB/FROm23pQ001n85Tz4o69C
	 G5VRDTb8E1nuXunnB3UEJjpLrmN3IYjXM4YTfPNLcg3/fTU1HQdAwz9Uvydx0oaIj4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ALMmgZ6g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gd0nKk3E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C18606A321
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 14:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C18606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ALMmgZ6g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gd0nKk3E
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbQ5t2030978
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 14:22:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=; b=ALMmgZ6g1tJjBI4s
	U1I7bO+YJ5odaaUwhT57SEjomm+kQ7WpSymGiuWJ/rkQGcNoeYP8BenMrc4D0dUC
	Nuu8YUKXQJ9dR7vsuISfzXDnPKrT/CEZqW9RsJlt/csf1OCpasME6l4UFNqrC8MB
	TxQ+7fJEwA3hhhuU4TF8kwK3RY9xYuR4Rg645aSHGrwNOoft+/knLwSrVVVJVvMg
	clfQzac4vqYDhbIxUtfiIWMib69nvpTTmpfLjMc6qI5vfcgsAyloxefy9yGxPJMt
	PDujzJoW2JNsuVadbwZnp/Jxk8in7L7UbTcIPDEm7ve4WYxWQ1ii9hsBtN9GVYj+
	8EHIKw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjv02-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 14:22:27 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f01662579cso136818e0c.1
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 06:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797430946; x=1798035746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=;
        b=gd0nKk3E7j3dZe5p5Cs8hsyPLWEoEhwGuSkpGpVsIo6j16fRYSLpgJgAggjT+hQ31n
         Vum/89RDqZthFsuqHa0DpkpPtBr00Ws4Ys73VF/RjUyXF/FMAB7WVYJ7oXZdNugoK+zA
         3/XBf9PFUJSAFfic9UzPDTWOTUPek4ifRLB9iktrY6pHjDF1HT35amDYEWJ/Z7KLaIGw
         EQUdbza2tXETd96JyxOgZQDaQPWcp+5flhtIle+KJTg04PwOfF/9CjWLBdj+FEgGb7SZ
         HbS733zMFO+o9plNXc70CvSbwGNqurSYUHAzV+v0onpY2JQy+KvJQjUgLHwBLXxWKqji
         8XzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430946; x=1798035746;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nL7FuXEaqOOPZIH9lCMZSHgbhZG5oGlNxaChw/OvT60=;
        b=xkBFZyNVBgsGj79peDF7bRVi8QOU1lsBQB0c3+m3ZG8rrikSvogwi3RsuP2NPgdD6a
         8ZvQwUVj/gFjeFyp11qTcIbsRzEhgSpx9raeOfHelxkvWx0cP6okj8bW758rm3q8qS9M
         Hh6R1DotXIG4EUEaA4CWZyJZT/bJjd02LoiwpwnGxtFsOYb+vMs79AlYvh+euMpXiwtQ
         zEBh3CPlRGblPS+s2j4c3exLodhTpa+ulRN2g8AMUsUpS9EToZAEldeko2mhRca5CyHM
         qW4RWwYTtVicbvMv6xgAk+cLyrm2XIOVzHHzHZpwqKhRZVap3UU9Z+5KdpsDybZ7jLOi
         liOg==
X-Forwarded-Encrypted: i=1; AL+hErFuhdZ/FSFWxwnzduU9nFpHIg9qp4wqrcviR+5B50yipKJiaYnfH1jQnQGVPVt2GN77TSXSpiz34Co=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIJIXkzrI7F0wq+gfcWANaq/4ovsgr40CTJfrEC/PWs2805eam
	mAgUfwFMY1J8Qbs3fKdmGEFnmoVGPGZDABnDdwwiNgFQYkfKLRNDV8CZGwfFSzQV1QOXXMt/mm4
	WNf88fD+lzsbHHM+QlfUe/Fj1AzTnSe8H8KolPYb7Jhbo7eES3HMEcByOnZxEGf0=
X-Gm-Gg: AZFdTZeEk6HDA2FygZNBZj39aZ+ef1AxSTh157Pwz91DkNVHjfwrQvmDfhJ7G/6+k2l
	Z8lzkmrGA+utaGIUZTdD9s1Dxz18tnmtNWRASiPR7gf5D6Kvp22/vgaapWwsoLUrjMY+mZHFub3
	nkTX0uYWGbIpwwslxkM6JXPQWdTaAZCQDVN15w8OGfJYA/58Zc3iojgT6Dcig+XZPlW9HstZGbt
	HboiJ/9FHeGejvVEXoq27ritU6sPA7oChEX4kJoQdWp2IRehyE/EmN1tVaqc6pnpiI3ZtZToo4d
	j6UKFWk+Cgp9+ySWL1utPlbLtinAocH7OYXf6kjFEA2UpvKnyfpwtGWhdcBm6+RY05Y5UXWxAAP
	urFcDSbdpkeIK0gJJXz6oF6oHNhW+upaNASk/N3H14aEndzAds+VByYZb3/iog9A5VHbUZBquiy
	2kB7cyZQ==
X-Received: by 2002:a05:6122:8705:b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1ab2f84d2mr1671840e0c.0.1797430945915;
        Wed, 16 Dec 2026 06:22:25 -0800 (PST)
X-Received: by 2002:a05:6122:8705:b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1ab2f84d2mr1671780e0c.0.1797430945388;
        Wed, 16 Dec 2026 06:22:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1201sm82701266b.31.2026.12.16.06.22.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:22:24 -0800 (PST)
Message-ID: <5e00601c-6075-4e48-ad31-0bb0d7ef66f2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:22:20 +0100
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
Subject: Re: [PATCH 6/7] arm64: dts: qcom: sm8350: Add SoundWire and LPASS
To: me@fromdisposition.org, Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org
References: <20261104-b4-sm8350-sound-v1-0-4c872df294fa@fromdisposition.org>
 <20261104-b4-sm8350-sound-v1-6-4c872df294fa@fromdisposition.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261104-b4-sm8350-sound-v1-6-4c872df294fa@fromdisposition.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Tkq1nIW7wjfgSBi5n-3M9Rv6lCUFwUnV
X-Proofpoint-ORIG-GUID: Tkq1nIW7wjfgSBi5n-3M9Rv6lCUFwUnV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXxSjZD3NTat2k
 v7JFycsEWFxF7NREoCgubBvITRtfMV0K5cE4154atvd/vPfNAdwiUXJmq1bny0RlsvQUnYjVomV
 Yhwa9A0x4aFHAikGAARaCn4usRvbOR8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX3zTCye4K8aQE
 3UJDPgLvTU3/EK+mZsz+g6EX7xh+UoK/mhytqNChsyZb1sXP+6SQqqv1+4zBc/9kOEvqcZdnnyH
 ha2rz8e4RdQ5Z1AKjaL6vwGhgMYbOh4lAhWbKFu8XLLm+XBP3gWl62mpb9prOon0yXp1wmQK1XT
 SGb1xGQH7FQvdvMsAqiuE3N82Lpc/IwqgsIWc9SFSTxIaLO0IMUCvqUfXpupQf813TfepPbgpvC
 nhLFmdXuASxZM3Pp8slZfN+C6mWW6kGoS4bNkdD7O7KXslORvzLqoB5i6V+1Wah6tN/WzBCEjcJ
 TR8aapqm17aCBnYkZ5ZHtHBZ7JT4wPZHPBbb+CJmxWBUf/rqCri1G09BrLpZUn5O3SL3bggquXg
 mnc2kiQvYifZW/LaA+sWT1tb9/HodO92lDm5PgF+GaMh1N0zVkbACWagYN9RzHhYKP9fhOlBlLX
 fvr99BFpUOUD4B63rOg==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b229ea3 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Tt5JBQAfAAAA:8 a=WrP8Flc5p2rWmA_N4ncA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=kpHMOrJS8sLNr5ru0mYA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

On 11/4/26 7:07 PM, Demeter Barna via B4 Relay wrote:
> From: Demeter Barna <me@fromdisposition.org>
> 
> Add the LPASS RX, TX and VA macros, the RX and TX SoundWire controllers
> with their audio CSR resets, and the LPI pin states for SoundWire and
> the DMICs.

[...]


> +		rxmacro: codec@3200000 {
> +			compatible = "qcom,sm8350-lpass-rx-macro",
> +				     "qcom,sm8250-lpass-rx-macro";
> +			reg = <0 0x03200000 0 0x1000>;
> +
> +			clocks = <&q6afecc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&q6afecc LPASS_CLK_ID_TX_CORE_NPL_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&q6afecc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&q6afecc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
> +				 <&vamacro>;
> +			clock-names = "mclk", "npl", "macro", "dcodec", "fsgen";

Please keep 1 a line

For the sashiko concern, it smells like both pin 70 and 130 can
be muxed to the same GPIO.. downstream chooses 130 so perhaps
we should do the same.

I think it looks good in general otherwise.

Konrad

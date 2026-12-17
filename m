Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515596;
	b=gyhhf6EHoJ/durTwJtXNw8AaZ4XsdnQK2FhvxIg32+y/fmAMeIJmMHvjRkh1vBX37Yjo
	 NR4/0a/9aeNqTv5lC5X9KjRWmxQNgSWo4t0GDsmyeQs4zacCaWvLKtB/vYIlTsYTy/t9g
	 VC84uyGwLlWwMO3h1sF9JguHCqzflDo9SpHqg8bTlKlUB6Sl0jBnUkoik6qeggDcVanhq
	 OQxXutaxptYh6SF7VVL3K2u+dk3MBYHRiWxmJ+pLWVPp8V8WKmw9mHMUKzSOyK8MVboVd
	 A0BIHsmx0fzNC6VG+K4curnr8cv88Pb8WPCC+LBHTdiXtLsSHiRhqtg/hHajcz/duPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=;
	b=AxPpqd9Zx4gBlqb4GotzLUtJfN0uMMVvYMlihcvwpOnGtHSYouQKykKdnKsQP06Z128D
	 3crjEQqs097WwwRHiSlG0+TMnd0JYgm4yd4yTeeb2yTJ5BY5QdCi0v69QW/m0GMzCScy4
	 2o/NNpq4X1ZvvpP+tJyCyhfAVfo+LdDx5ujUzdkENL0EFO+e9m9zUXb2h8/+HqsUKKMsW
	 J54s8eJ7FYX6d7K+fK8Y6qcKr8eXE+CdZqj0AYRgOPGTUKGGzunUq6tj9Lml38Zd4u/zh
	 ozMD5fNc561W7bsKfjrO0bqrrGJE6pdEgV+vtFCAH8nE41SI/UoV+cWwnpU7TSrOXsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTVG3+S5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBlfWpdc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6A1606A323
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6A1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTVG3+S5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CBlfWpdc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQcrl3295497
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:53:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=; b=fTVG3+S5/lNnfakA
	b2iqJe4bhTlcxnpGVn5hcA2JlEJGBaLq2c/2i+FQs7EWQghcOni18WlFx6yMMg+I
	b+/VevQkFsPk9Zsz8t2N7BdqQmHovlsmubbRdK/R1EZzB3lkPHGNTAjFFA8BUABO
	T6PVBVnrbG2aRATTa4GrWme2hYkqdP0OdnBfhPlB70KxhtjeZaEcxhmTXVQFJtYQ
	u0fYmfJS1UTU5xzIbUKEUjcCasM0ktGBwGdiREMmklpxMQ60BjXNiCR64ioh+Emi
	hPRTMCnFuuXoyTbGh4iNX3mQCCNykMXSvfsHEaaglsK96/4kEh7wSCPP7aHe5WbK
	vH1aQg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e46cn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 13:53:15 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a17e55fb16so20313241.0
        for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 05:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515594; x=1798120394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=;
        b=CBlfWpdcghfzBkm+liCYHajDJRwjlEM9TUd5oO2RJRt1EgONo9Coo+sPbKtCK8sc4W
         cuR43dNLAF/UnIrd7yvwHCZaNNdMd6+MAr4VF1/OvKGlJLza+Tl7DqW6LokLI4u908MG
         nRlHnOK/PUiCC7GAG9GOPMWR5CGCEfkfaFmd3xLqCHzkzdc+CZp8oGqyo3/z4vZceswC
         sjT67u3KK7GwZJqJSc+ZISb4voWnDVooRrU2MwXN7Y8r57oVarH4XG8GHlIxVBT+5Pw5
         8TCDKrSO4p0otpLFZizrVe8Ia11abb+d9Uo6/qjSfnjsiO3ne6A7FATtW9r79N+Z3LdE
         CpyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515594; x=1798120394;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LKoroXd9Dpbmv2RZPde3TfFMBc+eWR8un4Cxl5IwmxE=;
        b=L4kK91qrOQC6QVfr/B6W4dxdFo9rjNcWtwlrUBOooWyYY/Hl0IS+tShwB/VwmInHr8
         G1YExO1UYjbYbjXLDJFX5zDp/UD/T5zDehf5acnLznz0JcKwRBXnZV9ifEETigGUDeNL
         F5BDPy2jJo5jS0I0cade+/A4WpS7j893E+IfZFJzD7U26Ul2O9/+Z8DIgu/2Cnp7DDx5
         tIiInn0v7N/gukq+0sqVuTu5JMKG3TkRx+XIvqtUltpZJfMObJoDJYEalnucnj6AoLcn
         dVOcRqMwB8lNIcJWNzXTp4JUvfp6mQyirytyMJoC4Kzr43KLuW22wLceI7mCdr19/d9Q
         Yosg==
X-Forwarded-Encrypted: i=1; AL+hErHJH0mVuSYp75FGsCKzT4tQ4AcJ/41sIwnubncIrsaaBEML/ZHaChGDkoWYe9KNDA+9AEbmzqQwRaM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsw0LDovswTGA+Wc1JggRJOhJthnSzUqds7a9+ZdQph7o5shYi
	lL8/7MAmdVvtVqUUG3F5YErpd67ySyXMlbf39z8f8WD0KD7+BjYyDhWEmEVnbDECL27rMHdblFA
	YO0U/cTu0aw57TfVPPpRPy1wS+sp4h2eqRgjhxAh5F/NOewOryIGEYVifPTuKSZk=
X-Gm-Gg: AZFdTZeWf1jOeFN/eoEZDSgC9v2kAYeguuXaepk2oBMiS5+gKoJjPOWy3qf5CGKq5ES
	FvUNdqsejwS64b35J3fiCYzETiAWcCQMCnnSE2s54iyruWeIg2bc15vOyqWJyEbD4YZSbwNAr/L
	CQicEREmcdLIXbCOgdseGcC/mmVhBLlm5GJvQdFmgFAjEpc5EnaAZYzf1Ph+9oEtLmgXMfkvJTw
	JQLN6C3OrjoZuR+2Fha/m1HFQAsFH5p+e7d5XNhQ2ipnprWn3++B8/rIgDKU8t0GA3gJX9/DUmW
	7HkmoRGsnTe9z4ihcv0le/U6/qL1dh4PboZ58o/fQB0qoJb5HaVam4j2ka1WV6weXZUG1FqGhIE
	AHqD44Gk1zoY7TIduZ0Mjaou9LZEP1+bOjvXwsBjQ4bNu79efgkfSvNmTz1DeLhDnnvgwPxQ8Qt
	ENuy8Unw==
X-Received: by 2002:a05:6122:4659:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1bfb53ad9mr529150e0c.4.1797515594314;
        Thu, 17 Dec 2026 05:53:14 -0800 (PST)
X-Received: by 2002:a05:6122:4659:20b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f1bfb53ad9mr529114e0c.4.1797515593850;
        Thu, 17 Dec 2026 05:53:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dbesm177202766b.70.2026.12.17.05.53.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:53:13 -0800 (PST)
Message-ID: <064d7918-7cfc-4d28-a371-8981b47a4abf@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:53:09 +0100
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
Subject: Re: [PATCH 6/7] arm64: dts: qcom: msm8996: add CX voting for the
 video codec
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
 <20261217-fix-8996-venus-v1-6-f84dc98cad59@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-6-f84dc98cad59@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23e94b cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=vn6dB1LK_0rwgivJaFIA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: PSzid8IfxIRlHiihYwB8j_e8fGCJU5Bf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX+My6WPqcTB2l
 uozew+FiyHH29v6l4PfoVUsD9ritlDB2VvOxNIiKBWAWZiFQdDeYQF809YISgqNhYqOvP1w2M9T
 cz/ISoTxE6OQJm5Fz49QcAZtL65hQno=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX5Yf7o8o2I+EQ
 YuIcudmgdIngqUgzwQ4Oyx6z+w2jo6eNiAHeKx6JK9ZyZc1u1vy2fd3zM6OS2sgjdoTe1Z8Ii0K
 a+3Hrvca/RNUhoVp9Swr2BUY0LZ279zogASH+dl3Y238WVeTJMQKXZZu9NhxmyUIbdE9iIMrW/i
 xVGd+tXp7qt012/7TddSSvUoKjrUxZLuOZDLb9/pvKN0xIavW25LESVTHEPniQRGPElwgNesaGY
 R3hN0ovDd9uyOHEnyxhiQiFZYeK1+rWvrREZiZzQv6EBfofrXV5ilRRwuujtsddEiITcNqF65V8
 1FeZeTqx+KXzh0gjHDcvCaORu0L1AeYMa0Qtt141p3VCMAMzG2kaAg8LsxNSTtlEa2aMG8mf7vr
 zpymRNnA46ljpXVyXqP10k/JGOCoFjZRT3p77I/4E28pHlpIEc4Ig3Mn3wDQ0nJZnOIp8J+Vk6N
 K1Xcjlj/Chv9EzXKX3A==
X-Proofpoint-ORIG-GUID: PSzid8IfxIRlHiihYwB8j_e8fGCJU5Bf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170055

On 12/17/26 2:35 PM, Dmitry Baryshkov wrote:
> The MMSS clock controller drives clocks whose rate requires a matching
> voltage corner on CX, but nothing on MSM8996 votes that corner: the venus
> core clock reaches 520 MHz for 4K decoding while CX is left wherever it
> happens to be.
> 
> Make the MMSS clock controller a consumer of the CX rail, which also
> makes its top-level GDSCs subdomains of CX so that performance states
> requested by the multimedia devices reach the rail, and give the video
> codec an operating-points-v2 table mapping its core clock rates to RPM
> corners.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

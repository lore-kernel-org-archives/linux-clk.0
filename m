Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679393;
	b=JDCc4oFCTY8BlKx+VZ2jKi8CQq80nKhnnoziQwAu6fAADs9SGb+PZXd5ZpI7R4RXgQtv
	 izVv+KfAjGPVKZumr3s4TZXH56FZ/ij5tJKbrcyM1rnSQF5YTVbVkM3HBke+GTJf6T2Pg
	 OmC4yz/GzwvH8AWyscAX1oc7CWqQ5oPlGoiIE5LwpWf6WK/xg4Pd85kbdwPNS6IPjWZ2/
	 v0MnG7MIVtVVqC6c9VKPb63dPYtx/6ooDV5aVJrcmZJhGhrtaHuZewSdOOXRBtbOu1wOx
	 JVjUAG1pWsVdjW9y4HIJf5mneb79LwgJmsyHjTDe6y5v7DqT21xDwOdX3vafJH48PWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679393;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=;
	b=Z0bq+TToRPxCcJDwertaZLiloNXoJcnMQ17DQkbZgckN9/TR/6AfSRj5nuxTo8UTEa73
	 k0W/vNGK95DGvlcJOANxg5/2xEufGl/n1zmzitFfChAc1aLA7ypKIDRHMu+/jyDDoGnjU
	 ezIU8mJQ7RneSwULKthNPRCmuoVh93hSTEzKtDZsE+ji2ScYPA99+wIDyltbeiuAWuQAV
	 2KLkBZkbJGjN5qtCibiABobqj6TOZhjzxh2lh/EZCB/aWhkaQH6GRSp2IIO5NliJnNrGQ
	 P7fohBHJAtGr2Ksf/UnII5CQ0nyMfiOn1M862+LWfC6vzuZfCsIp35t7WXIIKIyMAaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mG3AbWln;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Gon4j7p/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85335606A32F
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85335606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mG3AbWln;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gon4j7p/
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uSTi430326
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:23:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=; b=mG3AbWlnATLQ/UPR
	XilXaEg8S8n74HCrlUH4sEjchR821wvzAz5p9CuISc0UEJSdPC+hDSM9TLPRW4o6
	C/HODKf+MGys3lpT8mChHm6ARSN5VwvQ2iadbsT4PtsIk9mazI/u4+6IVQKEt127
	AusFKRSXHPZOYYiKMKwhxz6mv1m6YY5Cn/r5bTfuEvTolGgKL1FnzwoCIg0MevkJ
	1OwbcCzYLVtH6X6arnb80ai0bZ5dENNnj3MR055RdzVZx6ucHjpOIrMRg8PB2aPl
	wlj0n+4dSgNLlgpu9gAzVg0FPIJatsvntSSXYUO/uceep7aybBEz4coNJbtLT3de
	4FfOOg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrryn8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:23:11 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-550b1b21674so5167561cf.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679391; x=1798284191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=;
        b=Gon4j7p/pyG4GUGfgIksM5+eIpNfYguzOxXeaBEyJBs0GHSd7zwah2Ve8iCBgDr3t0
         N0DywiPMJWsoGxgx086RWcTzYtpGvZsNh3wHxkwpoF3VCUwXFBi3k5HVebwD/fWA51fo
         VQq33P4IhsKZc1WmG1pz01aOid1JahCM1lnNXPGFMbrv4H2JstYnMP2xz8UqsFUtd3lt
         IW3YkQrsud2lUnqGP25C+ro/+7bTcJ3YltRULKqmn9sDh64EXnR1MY4cWby9sIKn+Hef
         /ZmXRxDYz1rZ2my5xX4+DJLUQ6MKv+XiTc0ye3Vp3fWTuSK1fqf5/O/dR1mfTjG/LB/3
         2Bvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679391; x=1798284191;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYw/j9du+UJhZt3fautjJ3tVYoX2NKLKZE28q7r7UAw=;
        b=NI+MiuSlDQIw0ejK/vdqwzUwT/kCeGmW9GTH0HgdnJP11wAm5ey1fvzt64OK6k1pJ+
         qz9odcu9nXg6udtvlZmD1R1XtK1vSWmSGJFaRAho339dEJAoMb7ZIFTFHGkqhzKWGgYI
         JZCSwOgXMHL34ribAiQpMvTN2WoZrm2V3iTk3PCWSTs3vQQZhYl90GRfiVzuTHoDk7gQ
         TRHsmeV2Ms7HuzZr/lE74MRmoCtq+O2SY84oqzTDDQcFFTOfHZNVTadfOBCWKDhYrcP+
         1W2wXj1qHKH4wethqLBHzZdj6d2ph/DwVfisrSePK9xddYyzUNnMggqxPWrPQi1Zoq+c
         evfw==
X-Forwarded-Encrypted: i=1; AL+hErFeqh1bkznGKo2JEJSQendkwNoLYM58pi/5qJYkA8EqiW6ZT0WQaRPN/dpZfPaCxIVWFGju6l14sYA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKtb3+eNoAySc4Bh5dOtWFy5TGxsncxPeTDZrV5ot64sV+7LiL
	C4BYyZZJ7y11nqdvXw0exsAwhQKZJtmCzRWfDLgbtRwJWi6ma5KZXH97ZmsjuxC+e/ID4AXWlDf
	z+rekpk6OomYuaNMhSLL5VhpaQ2BWvVjAVBYkatMT8DzfskUnY4MSUgiFbX5kPeM=
X-Gm-Gg: AZFdTZebJ2d9l6YrStE3IZVUxe4cBcqXUUvIp451NpFdUBM0tTgyyEr15A6swDYnQm/
	a6SIbDBrDPfrsdQnem0hnJStV+r/l6n7Saj5smgGVhPD15CH7H8BilKCjTo7AtAgmRio4Y5enLh
	3kheiQk7yiDDi9es8jN91w4rudnDg4LBXD4TrDbMbMjXC7t/fqpVQloIW27Ubxa9hMSB7OpQP+s
	jXb6FvqIjpQIUGBB2f5kejNPhukN1b8X0wWs25SysBLKMUzxPj28YVE/G3giSfhyEICxMPHg2nE
	96dVp1S9cBYvPRGsHmv2It+yROkIZZc5SxK3JKMjdqRNdV9sHfN1ZvNcAfBfEkd8N31clYKKYfr
	vgn7CAPpB5jU1Bxg3bmeXj1pxHFdg9sKMKh/Z1qFQOzf/Nq7J+5L6m1HVAlaYl2LWj5cdMn+PAj
	GcTSV8Dw==
X-Received: by 2002:a05:622a:a509:b0:560:369c:1a62 with SMTP id d75a77b69052e-5606a620d9fmr24305821cf.1.1797679390828;
        Sat, 19 Dec 2026 03:23:10 -0800 (PST)
X-Received: by 2002:a05:622a:a509:b0:560:369c:1a62 with SMTP id d75a77b69052e-5606a620d9fmr24305381cf.1.1797679390413;
        Sat, 19 Dec 2026 03:23:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm34316866b.5.2026.12.19.03.23.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:23:09 -0800 (PST)
Message-ID: <339a6270-40da-42da-ad65-3b93598e28f1@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:23:04 +0100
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
Subject: Re: [PATCH v2 1/9] media: dt-bindings: qcom,msm8996-venus: allow an
 OPP table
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
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
 <20261219-fix-8996-venus-v2-1-ad8a4f82ac14@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-1-ad8a4f82ac14@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX0Ea9ssZ093XK
 imrrlOt7Oy9mYCp8rTirCWbNwmw65gmXi62BZvOHrF3ZQyAYnnCiey+M+vaPTA5vG5PTXNywqOJ
 Kceg4mPuUWYgpiCwHVobYkYlF1jxf6I/iL8p14nzU2j3jsXCnNsVI9a1UJjGxgsPc/R3uNXUD2Y
 +dcaJdz9CW5IAzaiQRaiZgfLMRN38tlT84ds+FRgKsM3buSkcD2p59HUeiceIvk7SzBmbNWBb96
 33QQfcoj3F/mcfeMqLYgyfiCEt2KWeZgq6GGEzAtPakbKXlJKK/FUw1lqyxkbSV3NFXV+PrWCwj
 sbNmBj2ivkyyk7Ojoy3g0CBM1MaxNA7kiRAhjQ0weDTz8QPYS3j1Xk1jf7RTcVmJtzS0U1xF15w
 SQONUwh+jgDocjrQ/0G5hDwlCRZkNWw1ruobok50m31ku6vK/HxzKF+/OAHyggl84xnGFCjRRF7
 U+z5uor7BAES2fsRLlw==
X-Proofpoint-GUID: nN9EkBi9OxIXZESGZzXBjOXdG-QTrYbU
X-Proofpoint-ORIG-GUID: nN9EkBi9OxIXZESGZzXBjOXdG-QTrYbU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX6cHTU1d4wOz/
 b3t1PinW6vzJ8ps/2aNJLkgCtqa6NQFlbWErzJjCuAAHjQxcmqZ/tut4WsRk+9cYyB97/8W4SGS
 7R5/5k6zvCaj/eBGiFUb3hRRaPRas7k=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b26691f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=kdJQrhbK8EyJ1XKeX2MA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:13 PM, Dmitry Baryshkov wrote:
> The venus core clock rate on MSM8996 needs a matching voltage corner on
> the CX rail. Allow an operating-points-v2 table, as the bindings of the
> later venus generations already do, so that the core clock rates can be
> mapped to CX corners.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

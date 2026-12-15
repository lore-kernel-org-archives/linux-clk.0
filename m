Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327983;
	b=3vezvlAtBpRN7Ff35DBGuXeFDlzUBZJA5Y1pkY1gutC/MsUiXSlu7NpHzNJw4ooulf8Q
	 bxTIG0OXHS4iZ6RdK+wRkjDmsbsik9UB0sU8w0pdverwpTCHK35Y131k4K7krS6U2hVzf
	 dK7dxSo2O9GyrRVr+/Kb9VZOvMKpbMNsHQvtJOGebip3rZ4oqmg7rGbJ6XgwxGVEmoMUj
	 C9JoXBZ9ZEPc8V5Bnvw+7qJ52LIKecUmuDkfQ4BM15L1VfnlE8TAa0qI1v3PyVYrtzxuT
	 HUIkkWbEWufEoekhfykU6NJESkbOaRMYVMDmWmRiBExuvSI+2TCCSL2nvJsEi0ufJ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
	b=Ow8EX3efg0fyBOGicRc+VuUg9HvW7aVd5+e02jff0pPOL9eE7MNWpdGcOhBQ4AuZuPWq
	 cVkSN2uJxhAvYR1sMiV67sOYOaF8v5ABxWb9TMzNDbkCjZ6BvNYOQI4TLK2FciwI3Ag4e
	 XKyuxIyWsQaZGCsEBvxbojzePUSgk5aJxXjz8VGO/OrJ6fHzulVW4U+lGDLFyHpHqdapL
	 VW+f1M16kP2Xvn/877lAvw3UT0h/hmehA8Pq17r9zdcYRo3KPOMvbREXPZFbLkt3ZrkeZ
	 M3dKVYmKAaN3GyEhL8PvrK6OmGdOO2qmmwpdwK9gUgqPMbQUTAnQfeRvjAbgEllIoTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+ra+lX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ly6YZoQn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B284A606A321
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 09:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B284A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+ra+lX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ly6YZoQn
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8nhQ04125905
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 09:46:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=; b=IV+ra+lX/dZqIsFH
	PXL1MpGpHUByZWEy0UZXK2joTrlC70FRJhrmGs6TgXFXvsWx5kQkkUqdMBgnTA9V
	ZlfolBUkOAe/4wHkZATXSfNkhWLt1j5ZsIidXhAIC4ZwByh1m/cj/27rks2Z9TDA
	87OXm5fy+HwAxdGQMc0JVWvI71LhEPJFvJCuSmzP6lhRT1bmA1DLX3hYaxFgSY3x
	MS0UnMmcv0QxhHj6yeaf/7cAJWbaYDzbNXEfzr33xI9n+ufGcuAjFZZ2JGRbekOh
	MYKe3BEzOH+F42TFxVJOAVT/d+fXnDCVIUFuGvHmAiM1Z2R3lfcbPUI6dezFTh2P
	wMxdjg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf20sm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 09:46:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b036d5778so17387185a.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 01:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327981; x=1797932781; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
        b=Ly6YZoQnUYlPq5uT4ztlZaodZDgMt1A0ziUluJ6rOgIKc0yGfsy6mn9WLMj7y64Gsf
         zxy1xOZ3H7lfOmavvDotDRD1qEZXvKi9TuiThScR+MJSvDknOqBQHR/3ILbr6cDyVp3g
         w7PfFQffcZMB6Ax4IawOVf5YaTUvQB62twEP6Sc4uWUNq1HbsXGLVB1f/PWLuWMI6wZa
         HhAFe0COGf9/kT8nhHfckJl7oHmvcLg/OMutVGjqREinftHhe3bqXBtLTZXCGQX18ePn
         qhOJVYqjBX9EEX4Kdtuklt0uQNQkmMIYu8EmiG7lURxjuK2SDVM3ESwuyJb1hK0Dam8o
         8wlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327981; x=1797932781;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
        b=BeqbO8J5BcmuTHHMYfA8ZuFO7XHEa/AgaQiUvubjIkU85yuGm1MqLBzJec3CMvejVt
         hBe/EKcy1B7iI5zr8o1f67brjZSkGXCXGDPZkYRa4NNjkWRAEOUNbxckgtvWsnZIPHwf
         43pYLD+M1JsAKTwOpXA317tE112X23FVtImmLpGErrU9U1zbxTMDcEubhWsaQ8/hwgnA
         xTxge8ZAhSyjG1TFCwbxvC5pkfsh/yIIRpR7A1y63KcY5wUdcqsgS0kJlNyf9uyMV8xo
         ohssL6afoj/bUDVog2ofL6Ctak9opSFq6KE+ER1RjlJIV62lyLHKLs0Zz/kGwxj4TwxI
         N1lA==
X-Forwarded-Encrypted: i=1; AL+hErH0pec9o7CYX61DxdhXDy1UQ58lCfGpGIa+kLUalhvfG1/dRgvVi5K7rL6BA/BzXqDnNy1lFkihR84=@vger.kernel.org
X-Gm-Message-State: APuU4Z+oAEGAV3GDTCdtNDVeWcjLFYoFMSBIdWViEAp5SpuAHw3YMVFE
	e2zUvHgo8nOTAUxNvvUu0L9aYSuSGlTs9Amel4ecnsAuyA9PyBsD4ypuo/WdFpLek0E0ATKdj1I
	7uKMaw3oPhw3Oq7HYoYzAW85vfGHRkOujmkQOLR2Hj9qIUp8gekuC8FfCJ1XFXS0=
X-Gm-Gg: AZFdTZfPIYv7kLauUM/ocv0Z9yQuLBAHhYlTuu3yV0CzqiNUjaBdN/VZaWUrWr2j9QH
	Qcv/VxS+Vm7Nfwfqp+4I4EH8bZOyU6n479yR849stAGpxpcul4xAXwlm4J6bbA5acWyV/XmxDvN
	aeoj1vuLLUmKxwQ4tVjW7vzatfHSQtX3uCMHce0bY7F5v4RyS1563r4EFqvYjj9vs8XipueXJZb
	4y7zXyLBUlf7PnI88iqJI0l+u+ToPRETY1eRxxFSG65OVLhAXM81YeLM+ypM4UBk45rWND7CcVz
	/7Ztn0gIezfR4n6FxjftknFFqWnOGsCCZtDQnhxRlkgzlTKGR+AfjQI5wT/03s3FOU+dzYw3oFg
	oIwtwnvuhki/OQa3rwlrfd4vPur70752+sdvWqOb1P2xLj6Sq3PTX7xFrCSC/GUY/2A+QgA8=
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id af79cd13be357-94cae6e6642mr247868285a.1.1797327980810;
        Tue, 15 Dec 2026 01:46:20 -0800 (PST)
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id af79cd13be357-94cae6e6642mr247865385a.1.1797327980254;
        Tue, 15 Dec 2026 01:46:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036263d9sm505404a12.1.2026.12.15.01.46.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:18 -0800 (PST)
Message-ID: <13ee244a-243f-472a-b992-1afc2a56f16b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:12 +0100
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
Subject: Re: [PATCH v9 7/8] arm64: dts: qcom: Add initial support for MSM8952
To: muzafferkadir@mainlining.org, "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b210c6d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=OuZLqq7tAAAA:8 a=NR863tVgglks16w-jwIA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-GUID: LpqBMily5tFENCknoPlxeJaHiTLoXX5v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX/9LldhQRaMob
 Bjli5l88eMVpR5dWCgg7d04XvBEsVAxO2I6U5a3IfzX9Tg4ojVmpuPBTNQwkOimNHiB2Y2cIB2p
 EMxWw5nSxFFDU8B72jmZOu6SCl2NhfmQk9JDYWPxFqFuWZ/ch+fOysBmtVHQJrsjRHzyMvlWyS4
 ebbcS5c0ef9PDn4Ol5HHsV4uTSZi2arc2EvzGbkxz80i3AF1hgajmvLxTYf3fUl9Q3qO5niTvdz
 5ThwoKkmUT5/99od2qAMcoxtiXNmKaTw3meJ1GaNybQ4T/GVtjzMQVJCNW2wpIedERcz//aeVfK
 kmB/74RiGk3PigG4sp848iEVJlVQC7QfPFgx5hc1z67xyz/DBfk6XBpXINGkxiD6FwqewekH4zm
 eNXUIa6sSjGEtnnv4KmDZDuPgISoVB5mjPQFsloiFO2GUlCdfS/QcvVVVJwZBLVd1+qEPMEauBX
 QoyCzer7vP1qzGvoQ/Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXxki5G2oD6Uyy
 22QdDLaDETAZOdix8ZbvRrTl/4rJp4dUxy6FfK6zTT4WnriChiaC+t4XgvkShruBdeGhoJRAr0c
 sHr5ghfmd5p3p9/dboFDL/Ng7ILft7w=
X-Proofpoint-ORIG-GUID: LpqBMily5tFENCknoPlxeJaHiTLoXX5v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.
> 
> AI help is used for calculating qfprom nodes.
> 
> Downstream reference for port is [1] which is very lightly modified
> version of [2].

[...]


> +			blsp1_spi4_default: blsp1-spi4-default-state {
> +				cs-pins {
> +					pins = "gpio14";
> +					function = "blsp_spi4";
> +					drive-strength = <2>;
> +					bias-disable;
> +					output-high;

The driver will assert this pin as necessary, drop this line
(also in other places)

Konrad

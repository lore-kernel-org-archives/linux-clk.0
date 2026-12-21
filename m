Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844515;
	b=ZD/1OXZOGbfeAbEphcWkx+KIr5ftL3QZN1/8Rx4ngLLs6M0BsLFCIpfcLNZvg2F5YiUG
	 G8ynHFoKfcibZZDKrgzykuAQPvChSzJQhD6q1UhzzpVhG1wMqp7sqe5buZ1HqkuISKuwm
	 lzfhCmq3IBTJhdEM4Jwi+wezGf8pXoJhxAM3kA8N4mDolmstfY0BWMsEMWI1KznCx69tN
	 x1EmTq6l+L4so5qdRFwIEsCHVMXLp5XF4SWRiVf9BBMsn/wz0XIQF3tCI+g8piszmKsh/
	 SEMMjOoDRdN/ykpy1w7KgHe9Qp04LcQo5LFeyswox7lmaHVDYMpHmUocKRAOosNzFzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
	b=C6t7AxOYndUyiZdTEY7kpLKHgMhOjd+0KQsN+MykA3eDmDQ4ieLQpe8SaXoPHPwUmcmO
	 K57bRpZN0+sK80ey66bM7DPufBHT8qAqkMaMmgV+xiklr0T7JTqJze665dr7RfjLxacCM
	 XipKHCfj4+qlPOFLO30gtOHRko9z85bJWULfJS54mFche7sZzwNAk7/Ho6J/ddntXlkPf
	 760cbamv/0hVFvJuvP2CLJEAGFDyDTbk1b+Y5Q4FkDVKI1ZPz1q80cKOrYd9PL3EcE8S9
	 zKhf6VOcdO2CNMJeQ//eg2NrW0gRs/fNy5YYAY2ABjDmj1m963F54GoFJdLm5OZER4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="eLY9UU/X";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QNrKgcRF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EA4606A338
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60EA4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eLY9UU/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QNrKgcRF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pT582790986
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:15:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=; b=eLY9UU/XxcCharKn
	NJJCwLUZFNg+zcc0kt6YZukjW7FRklZZFr6E0055By3zGMNFTB+mvH1vxmGJDzox
	53JBBiJdSFmY3LbuaMTH3RqQlwpTie0nsCDdF1QxdegGlOJXQxz+bt4dZa3sE205
	snWe1c13LH4Ymd25wJsNycuvgtJ3LqMSeVDNFWbiJHiqmeVQRw5Ecg2kjwnw6HRU
	MPCy7pbmcHSDC+SEre5W6TBexJvpz0QSCrwHEzBvCzmJ/HQUHGwsir6xMrLZAyEc
	8oHotLqN1JGkrpH+iW+mq5OzZxtZiRDX8n0YbpL+pUZGXYdgmRwutXcN09yzyspB
	to4WMA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qrjg7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:15:14 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9247ee8118bso1065146d6.3
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 01:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844514; x=1798449314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
        b=QNrKgcRF1khPCEDWu6ek8gPnwKrr4MKvHHgJFdGrDaOqaoscVB2daQqvCXWCJ0kPmo
         gBiexU5v67ZtCf/5hfAKF20/rRb9okmFdRYUr2kPDrkuefqmwMicC2aFLVbOPz0IyHH3
         ZhJS16ZcySNIIkal7CDEL9vMhRMiIfawsrcVHlJOUXZqcW7/VZrrBFKdFO1G27L9L2j5
         pOS7ZuaSY2+eeGE0lsYuojsR5cSdwsNaIFkfK55oimEeUKUZUNxX5DXVm0uDxTi2kgbT
         6FOYV8FV8qo31f+Wa/xPS4qMLJPwxQOyXZEtsk1YOvphNL8nywjw4F377W/S5lY3JhR7
         hPkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844514; x=1798449314;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6akUJ5bGNZa5fbrIffI+QB85sjS0738eFDX4SLXW/mc=;
        b=R82HLW6eLm4GezlmDXrzFN6FlJfA8g4rb+YMLq/lhQ5XVRNwtdALts3yoVH6pUNQr/
         5geWqMlp/4jzJUpE69Ts8AgbTrMcXGa4LcyPHy4xmuVLMG+eeu/LXfuBr9vRBIJZV4sT
         ySu6uAEID1eObjJydTA7oJoN4YojMDwWIjFWnVqQrDAvbwGc8XHTZ2RQuTyPRlMxXfZi
         jTRIAFx8YSIBScornHPGkRkTq5tfPG/IrWjcg72O3+ULSpqdwlhQjxSHQgBAGbbUxdpR
         ll5Zv1YuNI+gl1wPajWsM8jrt3H4ahyjgIPP7vC8CHhCQpXgJv6S6d1KZuD+XGt1Lq60
         Qk5A==
X-Forwarded-Encrypted: i=1; AL+hErH1w8cku/USZpS/JMVK+47R5RiJ2pp07ZawJVpzdIECR6US12rTMuYiIsXwaIqVNKm99hMVbO7cOpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnFB2oiHxJ2NDKPr2PNoGJZc3g862V8b0LjlX1em3auNhzCtLQ
	H5jBLGZcgAMq6izppgWLN6jGUOHLxW7j/1Q6quLzs2ODtol2M4cwIcOOkCPQy80etwYh77Htr0B
	gTm3o5RpGr4OXVLpwuf2TBbKwGTKTw8oaIt0JIy8KPx5DUluBrj96udh/Qo+3P1s=
X-Gm-Gg: AZFdTZcsp2ItldY9oiL/sqF+JLq0uJkzORYsmSprl0XMqWRcQYuYqEAnfZ9ya2vX0ex
	lyebT0oOADepF7cqxXLMor9Tnd5sXS850q9pRWz9jXEIs8xCWmJYGaexVoz2RiE47DrY6/RAq3l
	E0yHbunQZUV2voIu4n/WhXLMK5OW0dSBYdvnj8K+nbwurTBzlbpMWYg7F49QaWKib6rhKoEWDB/
	L+Sb9hdl0WVLgJfpVxWHWYtNvlGZa20YNe+3BAKPSr3LuVnAGyZXw4pbYOXlM9Gy5aidbWgacz/
	tOsuMqdqBqHyyez5ZRQKjulObYELjlUnjQkmi+UAC5I72CfsmInsjjN9xFBl2uqi8maTyx7Dnws
	ksi+WXcU4R8hRU1NX+mKddaZuwTlcl/7AqjB/qhhJHVVILoro9zS6KhmslNmmQU19OkDCQcfSHB
	Mflixrzw==
X-Received: by 2002:ad4:5f89:0:b0:924:9470:5929 with SMTP id 6a1803df08f44-92494705a5emr35480206d6.0.1797844513483;
        Mon, 21 Dec 2026 01:15:13 -0800 (PST)
X-Received: by 2002:ad4:5f89:0:b0:924:9470:5929 with SMTP id 6a1803df08f44-92494705a5emr35479026d6.0.1797844512725;
        Mon, 21 Dec 2026 01:15:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm764591a12.16.2026.12.21.01.15.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:15:10 -0800 (PST)
Message-ID: <85434ac2-1f64-4539-a7ba-a1ffee82d2d1@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:15:04 +0100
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
Subject: Re: [PATCH v16 57/70] arm64: dts: qcom: sdm660: use the SDM660 GPU
 bandwidth
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-57-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-57-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: eH06zZFYZxFmZTZ7DCis66kXnv4sPnT-
X-Proofpoint-ORIG-GUID: eH06zZFYZxFmZTZ7DCis66kXnv4sPnT-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX/CFZ0rEMiZ29
 Adx4zfjv1yAFp5oyRZrjXpoTRcDdx0vByWCpO0zJepCs54Yhe67NVGoIv8K8VUgdDj/73zh0Q5l
 C2muHeHG94i910VXSTqYNcPqKuQWLyQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXzeCsDajqWmpL
 bw5qkX0MFjfZv1Py0s+DJakuMpUzDv8GZOUDuhtQ7h4WbO+1hqwR91QdN7X+m0aXr1wdxt2sIPG
 iHJXJF9x9xxq0Yj+ntLedOV8Y5smGr07w4QArbxlw39qxbzMY4tPNF5sM0LRH38p8elds19dVEQ
 MpCMO/XR2jvDiItJEJ339p1LZWM9ay/Dv5ZkvmbSGeU2IM9Cjc3oSLueDZxrOLGMZxUZkOhmd8b
 o+y3r/7TN8F0IL0gBY8vQsBKOiSroInlRDRc4tI0d0rAaz4MnxscQ69g1fPd+5ss7sey1Cf+PDM
 WuoteKDGx1KVdCJzeo7VbxHjiU3WCW0t/DdmZx44h3l5Gl6bx36HE7B5nzZGmqmLCL2U4KGVEXY
 dm7UF+6/HbkJraA+qmWB3V10r6+YGGnvpzqVB6P3ld3TK8kg1zfE8nrKr1xqfCSDZYL68GCuF/W
 a/d+BAdA62z8SM8kFQA==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b28ee22 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=MOXV3xAwKPKYcOz0CJwA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SDM660 GPU OPP table carries the DDR bandwidth of the SDM630 GPU,
> which sits on a slower bus table: at 266 and 160 MHz the vendor kernel
> votes 2.2 and 1.6 GB/s, but the table asks for 1.6 and 1.2 GB/s. The
> commented-out levels above them carry the SDM630 values too, up to
> 5.4 GB/s where the vendor top level votes 7.2 GB/s.
> 
> Use the bus-max of each level from the vendor SDM660 table, for the
> commented-out levels too.
> 
> Fixes: 05aa0eb325c9 ("arm64: dts: qcom: sdm660: Make the DTS an overlay on top of 630")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

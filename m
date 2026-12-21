Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845092;
	b=dQP3hDmFm3PWPyyJv18QCTEQXx20eBrYyOcnRQ1VcbQZMt4ATtE9dGH0i9kuSmWwBMx9
	 bFoWHLLEPISgbBX+Vy3G0tNDokF2r/VN5J3ekeFm94iEuqs9oXYDOECXdxyZ+i5Iijf1h
	 C8Zk6wcmB69E58ufClJLEh9b6ZBqGq4pX7KCMDsuPNtwkTqUtNdRUjUIqQCtTmBaM2Ulp
	 rqf7RiP1fxSTRPqTKoquIs9LoXIHGUHWV1Jen+PFOOpW23OFF4umvMcE1/BZ79KCx2jLo
	 HKQrtHiMgqJpKYLi0ggn52E0W98dV1w/7ngWjnwNPsFSxvNMFIHesouBW9Gu1EWpUkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
	b=xRoOc+JNkFfdDzlP8K1UiLLoCcFJr/F1rjSfHYgZX759zTwhuy+SWyjDY7pab/zHrfQs
	 X8H+GtQHrHRCyFvN1GlgFniL/PilIWwZtCDoRm867/pJFEP2VnQFDEIL0uphT/9xb/b74
	 OadQ/CyWGuLwJYq1Bi9PI6/CdwbvNvUIrn2a376qMCNakUzEEq26Z3KZC4x8deLGuP+MA
	 ZzVUC9oypD1J+Lqe0cm2wseav3FnSWa7BkvFhhJg8vZ2KpaBLnTzxfUqfeDIafkpjwyMy
	 S7HJKdS/62H1KA1v3x46p4ZVBahTmB3S/yoiutJsWyfbmkVjmoj4h99y+28juo8iNTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KbyxxhI/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEBjgTnA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C58606A338
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C58606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KbyxxhI/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UEBjgTnA
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pQ0h4098069
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:24:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=; b=KbyxxhI/1NXvghG/
	UZY6us0sRAPL2+pLW3OsVPwUrfaT4OlvF4Zf2756wRzo1HWxNbL+fjAREsCrn8FK
	xqjvUgicwSedk7IikVvUqkF42MoyqDWM8O9b2w7/r7dWUdMVQuj0LjGTGQP0AYMU
	um84IDIcoxBBm3R9NugncRwA+zSHMxthlMMYbZbYJanF5B+jCDHlm7vfx0v1qqEH
	bkqE6fXTJQ/lk0HOYOyB1Vx4TPSHBkPzCo9HfT/lwTeYPXdGCHw1gNfH/q3QxEUc
	7RwQYhiTm7TTiqFUndizilLVcCXwlh+Xbwgrg5/YmiU59RGz1JN5U4azHzgted+C
	Al7E3g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpyuj0dvm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:24:50 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9533f80dad2so9608885a.0
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 01:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845090; x=1798449890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
        b=UEBjgTnARw6R66/0IifQlqIMBgufkkEJdlqBUmJf7LBQg7QaVg1swo9AQxX35dI+fV
         hBLl8Cs5f4qJO4UhwviGjYXFBUCToTJZkzKwurKXQJJ6jQM35xj6077hymhCxXfuWZvj
         OqIvQ10QBAD/HpE6dfZC9H/7HiMo+lv17JsB/2sHdNd6Of0VoL+zSSWsRWxD3gwtm+Bh
         K+Sx/em8w3uDP98wYw/Dnn0qUZEBLMXQWloornBlwU+dMbySOUswwf1CNKkk3X1N3/pL
         kK1SAnDGGBfKM2xaMuLwgmgoJuDXoSlFVsH2gRPWSX9wfBBjrBSDPkDQFKCDX+2ATBvi
         FH6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845090; x=1798449890;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fi3SMT4aScxO9AryVkCYSBpcjAE8a1lHHjqIF6PdF4U=;
        b=PMXULzNdw1QphFFiOQBnikTXoxYGtUzh3Q650CDc2VAlqBOkwY77nzGUEPZQ9MplNt
         3QGjfTDDlRkjOa8Rf5ZIoKYd9O/dXdAxfaDxrlaA1raCbBXs5gpi8DH8krdiA8TEL4uG
         CfJ0VAe8+AySO8qwK5CJXZhRJdCbelmktl55gsH6GPOTWy8yDLLlqu4Gi4MfmlT8Ylmq
         9CiFwvJ0LIZYyETYLVTy9fqw8Io9CYq8E7/Je210LN4Q2LYohdhQoi6FCDebdo6LZBd6
         rlwIx3a5zaggT0TWRJ+ykas7ZJ5Rqg4GN5t6bUHX/5xIkqwJD916oems4FsBvHigjcux
         D9nA==
X-Forwarded-Encrypted: i=1; AL+hErGF9UB1s/vWbUkoT3tyEelPDVm1MHhIuq/x7Xx9M6GYIfXU2PnxxuEhOuTSoW2ZL1I5hl9M3XtjTII=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzU6Ube8EVO9fIj1oSxvZourv6n+65s0R+t0h9Iw2pdeUjqm0g
	yT+SYUz8/bJVfmiluv7NSCTjIYTTo/anLHxY0zJ+HbWKaj1k1ccGtTmfiF/6iec5cBcRrr/ekI8
	NhaaaG+61RA6LKoHc1J7xyxwCYtfkxpaXKzEbNvnhLwJ81+7xLJbmr5k+FuYPUAs=
X-Gm-Gg: AZFdTZd14WpRzC+1FmDTwj6ev5HNclNGdqdB1ZgCze9yHNHjptYzkB9sD3JyHpWsYhm
	heANUQ1crcOrompCWDspxVfhBYpWRR4EWJCHywqLOD7yQQSj0Mxc5KoYVmf6cgkY/GtZBmr42cK
	IxsDC2h1nEmYso5M67nJpkz0XCOxL7cSqMf8luCLwMi9N9uPuLTpzTIr6vmLr2szMta/ZMHa0Ex
	dALrQANxz9VgNZnW6EOYHC0os7ELpoViEbjCTmmRrBl1K9ADA+PTEz4C3m/lyLMky4FLo1vy0MB
	jSGmk83H4Nbf/yMFd54dfxERnpguBPXDQcJdscYD8plxoeoplyeyOMPchWCdnU7X1Y/YH4qhBK/
	rYWpmxT0qAN5S/5u7bTPl9/gCPMX273f5EKrD/mZoHgOJ4dUReNdHXknC1lbkVpFqnKoprXq2/S
	mVG63Xng==
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr126086491cf.3.1797845090018;
        Mon, 21 Dec 2026 01:24:50 -0800 (PST)
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr126086131cf.3.1797845089405;
        Mon, 21 Dec 2026 01:24:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm159421666b.54.2026.12.21.01.24.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:24:48 -0800 (PST)
Message-ID: <73a81b6c-0ae6-488d-87a1-ec78caf744bb@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:24:43 +0100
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
Subject: Re: [PATCH v16 60/70] arm64: dts: qcom: msm8996: scale the CPU rail
 through the CPR3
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
 <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A4/5rKWG c=1 sm=1 tr=0 ts=6b28f062 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=zaS6FyYYpdT9UCeoIB8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX5KkOXkyxR16Y
 bJVDETiqkXqjUfLzUv+zpdr8TLhrY2ixEpH8m0GTly2m0Y0g7pAHxt5cAp1z8h6xcVY3B1/8RZd
 wRoaVRfIzPpVUy2q6BCgQ+DD4JFcbSTDdbIPa+d1MqcYhTGRO2hWcLWNa9oH28W5jwCy1/ii3ts
 VvItLNKLgGj+FW9F1R5y0LS6UPiDTAkwCTNeVhQAJrEbe/cHBgsc3In5vLpck4s5HmIOfXVJmVD
 oJhB0c50INsS4V0b9SU84NiBNjUGLwjgO3IiwqOxEiO/VMopBA0W8SYIxJdHjnCmyRJtyMA5NeC
 LajFI972cPjXXS8Mz4D3F6jHT0xOyCvGf7IkiRIxy/fR0Xd+B83gZ7fVnR3RiXAGz06AoQA5thY
 Q+MymAkYpI78bJ6f7Vwph8yz+8UGU6ZyG2LvAlU0FpaYXz4B9DE8qzKdRJXpoHrKkhriI8Et15p
 xvEuFofWPuOXDoqJp6g==
X-Proofpoint-ORIG-GUID: a6-iACnqksBnyMajRDWLZoc5zCp2e70P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXykTgQt3ElEJO
 /FbHpTpG+ih7xqwj+1Cvvc/eK3qe7Mnjf0jLU7M7EuiW7ZlIj5ZmrxNHTGefhkkWF9qQ0mSB3pR
 DBAY0BnAE+GkpFTe4L0DyL0y8q31aes=
X-Proofpoint-GUID: a6-iACnqksBnyMajRDWLZoc5zCp2e70P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 adultscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The CPU rail stays at a fixed voltage whatever the CPU and fabric rates.
> Several boards also pin VDD_APCC, the SAW-controlled PM8994 S11, to a
> single voltage, db820c at 980 mV and the OnePlus 3 at 1140 mV, and the
> MTP and the IFC6640 do not describe it at all.

[...]

> @@ -816,6 +869,316 @@ cpr_gfx_offset_voltage4: gfx-offset-voltage4@207 {
>  				reg = <0x207 0x1>;
>  				bits = <2 4>;
>  			};
> +
> +			cpr_hmss_fuse_revision: hmss-fuse-revision@13e {
> +				reg = <0x13e 0x1>;
> +				bits = <3 3>;
> +			};
> +
> +			cpr_hmss_partial_binning: hmss-partial-binning@13e {
> +				reg = <0x13e 0x2>;
> +				bits = <7 5>;
> +			};
> +
> +			cpr_hmss_redundant: hmss-redundant@24f {
> +				reg = <0x24f 0x1>;
> +				bits = <5 3>;
> +			};
> +
> +			cpr_hmss_aging_quot_diff: hmss-aging-quot-diff@221 {
> +				reg = <0x221 0x2>;
> +				bits = <6 6>;

This will need some sorting

Konrad

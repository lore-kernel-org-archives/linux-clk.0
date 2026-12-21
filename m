Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844392;
	b=GGgveu+mpDrydWHfK/Ma0zNX14Ss/evqqXPgSVOE4jaSmRYlFfta6I1ykM8aE771Xu3e
	 7YWHaMVqkZKXON9rZwk61SYTi4EhUmESebpcJRTNhqajtwx/twBb1TS2wpnjCF43oNyDy
	 DOJ40fubacg1CagCSdP7M4tr5QllHRx7D4Ly5phAcHs9EFLhrRbe3vVuJX2G45ZJjsh0u
	 JwpJtSt3gionptFu1w4RpI79nP0BuFuaVj9vyPjPCOJwceOD56glnXOszXYIEAJ+8q7B/
	 OUWlt0IYWGeC6ejfDZKb4cO/FRagXN8gqxbZsi3R3vHwyUyVZjnEo8WpoSIAXFHkkRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=;
	b=dhbmlPcriMJbcV+YJVle8FP6y2OG/uA2oFTwOnKBxETSZdtHDIs2qNkUE6fWJItFvgW6
	 3yUKccQQNPjt/a7n9BJg65SL1X7jOkpciVZLDL8kkUAYGPp8onVyvSL2QS9bmXBax0bTT
	 F30gkSFiSRGMrZZAE1rg340XtUuyddDW6qYXx3EFIt+IVYCMUcrivMwIOpisnNyLRJo1i
	 3pNch8lrdOTsmRH1HXPviwzYsIn87l7Jt8ChG3mOrkSzaR7kOcSJxl+tMp6nZ4939gffi
	 TLIA4TIluGq/zogMX+gVLzTL4DUpEgQDpjqx9fjYjNx7PF03ZgCCDo4EMCFHiAVpkyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jO3FyhDK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BExgTWHW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B33606A337
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B33606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jO3FyhDK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BExgTWHW
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p6CW2421070
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:13:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=; b=jO3FyhDKeaBYMwnm
	4PeeSAz0oQVbHnW+hk1ZlfdYoBUZN4/z6OrAcZHFrJkJ6MvMVe+bS2XHwgpjdd0f
	pyr9fwXYWQuOMx77gdBDK+vQEe0T3+lrxQQXZSzfBRUB740hPLW58ch1kk1OTOAw
	ra6CPFQPRw+r/2CL5KnvJeDBq+R6bCKkihmlR7wd43ohfO5PFjHSOmX3Zt+sMqQS
	PjWr1WeM7dm8LDPyGUClHGP5LdU+S3kwsdRXefz6FA2RlszLRnHMQ8y9PiAb2XTV
	b8VwF4nCd3RiBlok5rYO/p81bCnsg4bEdvbaaO2WZb7gvDIaehQJGssr2Si+mBvD
	UeCAQw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrhek-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:13:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b17eb5792so44532485a.2
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 01:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844391; x=1798449191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=;
        b=BExgTWHWk6JXZwT8puu/okuF2C9ERpUPgwLx+dR6naz4nbO49NLgOw0/eT0LxJ2NST
         2yulmQb0oXRYSfDx0/rVYvPthKraV9EmJe74GbUytADwUoCnJwp8Tz2vlQalKRg7idxT
         oJIziLtyqMI8uC2zJB4unlu0519yyzkwkIdPAgsdN7rrTkeUdYsckUwnigHwVgW7y3+R
         S8elFnAHiR2ipy7RheMx/D7Ac5Uy3JRZk5M7Y1yzsQJV3c3YmKGLfGe30d046R9GkkwN
         fwM4LdJjwiMxDSTbg+9CFkjzf8FCu+NPcp+QwT6VCi9kBjqQ4/qXqZ/BF6CbXHbc0jF6
         vZcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844391; x=1798449191;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SLvI5LcTt9NDazYxBFZFaiWjdKU7EmjVJlBEaWkAo04=;
        b=tlrTwdPEDScH2v8Fuhctnc68QlVvAd3Dh2CcsaU/MfTrWEQWpRflvU17paxjsB0iK1
         vWNPzwsLzbzZ5eUCezfP5FAbAaUmQiqJATqhY7ipWT0IoDMrcz01mtAFw7ChE0gGu3DS
         AzUssTpIfnVfmuCnHthuPi/CxDh4nw3iUutRtRYded9eJSCkYPP8UpkgZtt0nc5fAVTw
         VGAZOZgCzmnNE7GCkz0IbYpzLtf5/AYcmgRSn8gWx0bCIqyaqYStWHsr4suc3lA6rJy9
         rxDv7pPqGDG16cxXyekXIRevqNmBiUOggMAexD8KQ4EV0VW3UTEd7PGKIlie9Nsm1DnB
         Oz0g==
X-Forwarded-Encrypted: i=1; AL+hErHgJJjBOhCJrbytTpPbiSTeW08OLxuk3pgEZULuzXdYez3I9F+JkTiHQSvDTYy3INONKWEawDvvkUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHff1WngbFeb2sRiRwu5vjBzRHTzVwPIFQmwdPdj2e5kE2pc7nz
	aG37qY/Z03B5pvgk/cFrXavQXWJ8uTZXSplxIfcVFtGYD2Novr7GRPDcqhfL9PE07hSahOjkpkN
	nT9MBVf30cIYRGcaZGS9UhoTSP1eISrTxUXWcvIJ6wxRpnAiCRe+ci4Jt2k6jjXA=
X-Gm-Gg: AZFdTZcQTSIVOeV1umKX3po1xrZipHVSF3qCb1rQaT+XEIMBFJE4YgBQjpQ6DxdBaRk
	Kf3AoR/FHB56oCl1ZpgmjH0SLYFByJ0H3qBpPy0xS5I4VSGnTANPTJr0vH90bvRZXTGwg/Zq5NH
	de7ThJDoc11aBtQlJy9PgvoPLj27EVfGOk0KYnmGw2RQznWL/JgDkOnt68O0Z8gl4Az1h3zLdio
	3PZxqaVqw7FeArSuotgq2+MTms/yxYQeiLSwRYertg2u8zHVS3OF93ymLK83WhotDe7dWihhaQ/
	nr0QSw54/UADP52ClzaIio52WNcqeU2anVxCXDTw7OIZ7tjncmzZBTaApzo0JklG5o0z2qnxU0y
	jA9jmaSx5c2uqTaBDsRmQtypYEWYvSn0aubSNQw90LRVdkRpelPkD9hXdR62i9z/Ed3JSEM2hvF
	Gt0Aoltw==
X-Received: by 2002:a05:620a:8a14:b0:94e:49e3:9f2a with SMTP id af79cd13be357-951dd4bdad9mr1086925085a.1.1797844390039;
        Mon, 21 Dec 2026 01:13:10 -0800 (PST)
X-Received: by 2002:a05:620a:8a14:b0:94e:49e3:9f2a with SMTP id af79cd13be357-951dd4bdad9mr1086921585a.1.1797844389429;
        Mon, 21 Dec 2026 01:13:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce4434e7acsm1734540a12.14.2026.12.21.01.13.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:13:07 -0800 (PST)
Message-ID: <f344d550-03cf-4494-8f2c-d574d5b2d570@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:13:01 +0100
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
Subject: Re: [PATCH v16 56/70] arm64: dts: qcom: sdm660: don't merge the
 SDM630 GPU OPPs into the SDM660 table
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
 <20261219-cpr3-gfx-v16-56-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-56-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 8HBcXF7cmvwnrqkHHS3xlr2ybeys1FeZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX7oRzr7MTq+g0
 v1cVaZcccakAq8uZv/WXxDnRkHquyO0cfBe7x9jba9nzxSz7sijTJfgt3qtaoiRFTq13R6ftZ9L
 frfD6RQC3uGn02QFv0eiV4c6NIibpOY=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28eda7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=fdpKfRzaL-APqVu1oT0A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 8HBcXF7cmvwnrqkHHS3xlr2ybeys1FeZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX3mPrt9aJ4JN/
 LwBls45/hQ+wXXeBfyrtGqV+mWraEH5ghEHGLUMmVIC8kBNfy7xZmnJrlyxsWTbiyIVVAAz/T+n
 ZmAtLNAywCXMVJ6foBkauaZ63eJFvzHnroOhci3lTzTjDbbK6xFeuaZ5P4ZIleynSko5hNTlflE
 PN+qV6H3/uT2M+pJJmtBnQ57rVnXS91YWoaBMOH27uVryIw+FR8vJ6dudcpQ+ZOCCe/EY0tkXvg
 qlp/XImQOZdr3NKfXAVb7Z7sEULQEq8qirBWS/T6JS3MzEtcSKtICsrjnLs3vvUWLUuTddnvN53
 jateNrpzlkq27uN9Q9O+OW+O+3AWUlIq0xUS87ev5hnfdEcO1mTDp43Hgt6gqDisdtuyTE0A86a
 XkyIykqncsgSgG1gHDVHdjPVcCP/prTc8xLRUvNkH07qao2uRu7+N/IufuTL9FjdILFG+SIZJ1l
 SellDI2P9PqJ9im+i2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210025

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SDM660 GPU OPP table is added under the same node name as the SDM630
> one it is meant to replace, so the overlay merges both: the SDM660 GPU
> ends up with the SDM630-only OPPs as well.
> 
> Delete the SDM630 table first.
> 
> Fixes: 05aa0eb325c9 ("arm64: dts: qcom: sdm660: Make the DTS an overlay on top of 630")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

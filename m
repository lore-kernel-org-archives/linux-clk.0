Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843549;
	b=HT1NP7/vxd8P9BSrPMNp3p012Ynyg/qllfmoay24vCoTQyaBAR82NCfrXCiUVjl4fY1Q
	 JmO0BdPV8KjvH8TwgVdazE2G5zGGJZwa+Uyk9k3UCi5zmJKIlxPi8RHk78F8OViqL/b0p
	 Hs/BfNGiXsVkVRwCn1dv64PvJ5jmU7RCKcjMq1hGGZoBk7xTxBvHTNhLrWYPY2VPayUhb
	 SXF/JHLT49WQUKLymt9uymJ2wxtCBi3M6T2AfJe+yvz+u0SJtIBRvV2XfGBJyFUFBZgOo
	 w3krwOpKsqS24MB322PmiehlWTwmEiIB6HCfJmUaWmtOGK4hLcqgTd/GsNfXniR9Jhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843549;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
	b=Hz2wpP+vZKLk1Ix7F4b5Yl8nrUIJS9bFbkW6TpIDHrVhDhx/zbT3nRUE7w+jPvC9V8TB
	 rwL3MdnpMvDsnn+E4RDUN+1gnI0Ep80Akwz8Aw8acwpAdmu0aBjORuBgILQTUIBaJY5Oa
	 HF0Xv0VuaJdinukldnrWmnPnUYMu+gxzi1YTEDgTHAvQkSpN02RI7sZKwl0cRIUwaSeVE
	 eZ09H9rAYVZjwgga6rqTXaguhro2vv7R0jhq5i+UJHQdX7gyeTGjOC5N7qZi8UhK3wIoC
	 lQBA2ALmAPsS4vUXuR72iUgVst0zmrDvLuE/dUJ8eNOs92pzUH8li2895OlnM3zUBlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPjkkr9o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GTdxPWOZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5552A606A338
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 08:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5552A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lPjkkr9o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GTdxPWOZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pDvH2742582
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 08:59:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=; b=lPjkkr9oXwsUZe8h
	B/KN8zU0tvpIRxF7umIbyzMP12q+hIczsnBSzTlD+1f3cENr83oCQKRfDvv+ngYV
	/RvXTWlCuiDfABXANwTy05QtQJVOqiPuvnlQqTCgq0xTmBnzAiG9/yLJwly+PVIk
	Zm2mkwUSBwMyI4ZVK6Xe1G6+0O/5PdD0kS0rwwkcgbgKvE8WYlN+6mwXgFxjheTb
	hHu+eLcE3UPGx/RNE9w7SYPStngsoZYKIoztrYruSxBDGMGqJadzzlK2AYxZl4sS
	85RhVfrbdhfJzwdFz9mxkemlifDplndE+hDLBFoGzk7dZ0kB6ZuHvJi0KECONNKH
	9mxFnQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188gbj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 08:59:08 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92479c6cd5eso7851836d6.2
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 00:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797843547; x=1798448347; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
        b=GTdxPWOZwMQ7d68eSZnKteShmEIQp/ljtQYCGejkC8D1NOhC9fwKNkMUQ2taLhYLFH
         x02PN5ntgq4XIRuL1YUMYsRrtUyz0aKAV9BMhxyV/z/IRRqLfhqQGFjrNxihfsk4hL0/
         l5V4kzQvzfKJOqysCQRMtWFkj209Q30WuD6C+nGmkQYfy4sjEFubeh1VRZf7jM8P4g7m
         C7mNJDLlQD9k0DdsSexAkuFMmoWmlvsW5mPJkADiHWot/flNHB2oMUOFYQQ71QcqfPZs
         qIwOc0o3+Vq0z14jsLU3VwXFzsePKkGPSc8bATp5epZ5ONkbrWXkOvAol7RbFALggShI
         751Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843547; x=1798448347;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eytU7NEjK3f1PgQg0pordeuDqoCBfxGuitueNyEBCCE=;
        b=C65UQiz+GVc6aHIzTHSd1s+OiJic7cNdwFpnt5dQT1KIVmkVFV60QysYzwZCCaeZBV
         XiLX5j2gs7Ay+2TfhbW/HbUEmLlMqsdISv/uD/77EbJSx+A7w93cExzgUgsIcM80ooMi
         vgRbCEWbVYoJSnLuZXr2u23rbV33R+gmTBhORJH8tSqAERpa+RQC+r7Zek3Gb9Z+/OGo
         pvKzdz29jKJjBFrzwbyqY6mctmjLOMCJOKXYhyzNzz7EfkqSgOFxeXAzoMEXq94F5BRk
         m9zaetMpVbm/JEwyBZ0/N1XAI0qajwwLU/9iSAhCpBBM9vTRrHmqVrjjf5I9Kmrxv7Xf
         jOBA==
X-Forwarded-Encrypted: i=1; AL+hErHQmE0T0peL3j4LAXHOJVXGIKpCbvf7fV2NWAeGAK+AnRZ5MMnMAu44cBsWvh/u4wRifAHddvoFRUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsnDuJR80fQ3zg/D3yD36anKRXzpFBbVNKdLbfDV/lavlWFNgF
	IUJ6phQxSbX2FkeG1K2hT5aHgnvVSw07z004Y5D29lC8MVfXnfVB+XhYe58Xr8v51eC1hQYC/fF
	sy/L6KIyYrUZsob1ypfmubha5qvtQ8wxLG0pD0/3XBjI925htyZWSWEua2i3hQIc=
X-Gm-Gg: AZFdTZcfGkhzl5y3CuQ26Eo+cqTsRfzfXuKByKZOJqd5GMK9U6tKBi0EVSqOzA+sEJD
	FUpdMzhN+RWkaeIxFiwGp/0bIaXnbqdG3cLbSyCEQDZx26PRlKgrHr5KCnqUMkcMUtwpNbEpcpP
	pI8UuDjE8dFEz2HauON+1fRCe2B7emgrO5JdT8YlR4pMLKNgHEXbLRkNt/N+BAERlLteTHv15oq
	Pe9y5IX06NQEIdXiClxUe92SXwaSqrQFoLBHcgSjIDt9nMMbqOUElggBT4KSRE4RKWItZqfP31v
	jgmVpmzfQqBgCiU49gcVLJm3qC87YJ54/Gcl2Ha4GiYDET9F9QoWGpN4sbN+70qUDrU0KNrVspg
	rpkeaI5biQlPt700aZ/89EiRpxqQyx2gwgYpcXbwLB31u95YNaTjBFW++/abCD0S7u6JnhtOgQc
	sPsievWw==
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr125171801cf.3.1797843547474;
        Mon, 21 Dec 2026 00:59:07 -0800 (PST)
X-Received: by 2002:ac8:678f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5606a50b7c9mr125171301cf.3.1797843547006;
        Mon, 21 Dec 2026 00:59:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de26sm160027666b.77.2026.12.21.00.59.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:59:06 -0800 (PST)
Message-ID: <8843ed29-a5dc-4954-93e5-86ca96b6af42@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:59:00 +0100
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
Subject: Re: [PATCH v16 54/70] arm64: dts: qcom: msm8996-oneplus3t: use the
 MSM8996 Pro SoC description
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
 <20261219-cpr3-gfx-v16-54-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-54-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: xJO7VTSwStnY3tpN0vWX0z_Es4om5els
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX48ck3JMbv3lR
 hZEY4xaK2qxcujItvB0y08fYxbtRDeywqjquE27elk1vO0+LiGNhQj8NGZtD7VDwRX1xEmJdhYv
 dY4qlshcobNo+n1XGdHHVOf8iJibjGw=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28ea5c cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=9vQWrh8b_uGCweR4CpEA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: xJO7VTSwStnY3tpN0vWX0z_Es4om5els
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX894OwKLSGxWR
 iI4yarUvc1v5l2BfbjrLCzefAQ3tqypA3lBasxhBWaEguIfZNE5cQDAlWK7YX950j4jYxuTmoo3
 B7gBaMoxSdng8T5tQiFxrtn6knnoLje1LIwEcFugba7VwAxz80eIPdadMSeCLxAqbBz+ZJHizaH
 OpwdcStGd+f8z3XzU3EJa8HQdpYIwDhAgLF4ve/lm0X1lUDRhrrvE5lB8cqo5xKMLavIzdmu2y/
 AkAc6d0OTfwfFGgx08ScJCRUMGSdpkVGEjpVoAnLS/cslJdWIFpBPZbHv4duT+g3wdzz9AS+bTr
 Hz+OO3Wk6a1X1sZPXk/uzZXfK0m5zIkagPO+SCaneYd7yqiKPwYVYYfLb/ZevSDG3DAhmxi7ejM
 Sg3No964VPiOMdVZUumMUcM0xN6TZrGjtxwMRcCqlm0rm+vLMuYbQhOfbpTdNCSjSwhNMc73kwV
 9o6q23cvTkTnesSZO1w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210024

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The OnePlus 3T has an MSM8996 Pro (MSM8996SG), but both OnePlus boards
> include msm8996.dtsi through the common file. On the SG SoC IDs
> qcom-cpufreq-nvmem puts the speed bin in bits 4-6 of the supported
> hardware mask, and no MSM8996 cluster OPP has those bits set, so the 3T
> ends up with no CPU OPPs at all. The non-Pro CBF, GPU and CPR tables
> are wrong for that silicon as well.
> 
> Include the SoC dtsi from the board files, as the Xiaomi boards do, and
> have the 3T use msm8996pro.dtsi with the matching compatible. The
> OnePlus 3 output is unchanged.
> 
> Fixes: 5a134c940cd3 ("arm64: dts: qcom: msm8996: add support for oneplus3(t)")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

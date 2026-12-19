Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679275;
	b=Fkh+FV5qmlZxMux9A91g69LMFNl/ax146DBkBxw+t1iXfeo+Mwh+qKV9f9VLxnXumGfW
	 6/CAIdnJiQANvFYYkuASPx3BckC9Auf1wZv5Cvl5MFGu3IASiNhxQSIVMXlyIZXl2djN2
	 Ynbyb1H5wuUaiQrVZjLtQMx1fAPHBJeylBZeksqzSGgSvDgsLVyNqZUWmxgK9y20YGwou
	 YHKDAxZ8zblqqbUQktlJoP1+wkTkSGyAn7HUpChRpBpXIJ+TwUPw09UF7Nj9/tki6Rymb
	 WXE6aQXj0HNQMabuAjYUVclWM5ob6oXuJ6sUbde16v7NSswFg1L09n4KbV9UtbEsEZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
	b=5TWl8e7Mh4Rq9faFCF1KYtgsGmJhBU8skTqSDnNuqiJ9PAlzM8F9TRBSy128girQw0ML
	 ItnyGhlCjBIMW69nbLNCExAmWkAQA0pgLwqilzEVGzHufgZhG6CPokp4HpyTYpHnWP3K8
	 I0CRrpXHGaKEMpz+3/889hV73+VYGIkPpoDoeo13j6mpwzC8D85wYqacF/hRuT0bwIJ7Y
	 KEN+eEATXjtPJXHB8CMg2Oax8WVoN0HlMKUyLW1AAM1Uae1AOPBk2rb+a7DOEQ/eGbV1A
	 +0m1Pwz9odhScn3vv89hqhXxxFx6luiLCPw9wpGH2fa0BeSMPknXoFBVZj2AgBSIHdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lWtlPF1K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZlWYPJJW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01654606A337
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01654606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lWtlPF1K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZlWYPJJW
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tnKE3004136
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:21:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=; b=lWtlPF1KnCmW4w/m
	lqTVxvfMAl/yJOPvqNieLdCmHlRZcB0sCtVH0vyzx77ikkzCEOC5lB9uvoHUonvv
	9I/h0zZFYPTcTeKI/Rf5QCX3yMfyccAKvKcHG6TGTerSZeQfCSkTZqQvTqm2ul3u
	pxxT6PS7ce1WbqKX1ljBzDteiKPdwxeZnuESsieFYNdXAdkOhbQfe49KZlCTKaeP
	N/lbDfzsCtkpUvRVqX0g8rdiU0SAM6MeGWjfu+Af1ocRDxanOuqsa0ZcBoArGQFF
	CuJcx9Nke4iIr4yxOU2V0eBmFwPS0iBDSFnNRcBbsXGOSy+g6mAOTTGFK66kNBKc
	9oHmhw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rjr0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:21:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b3ed724ecso84157385a.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679273; x=1798284073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
        b=ZlWYPJJWDAQSDzffc/vsKQfAZpWHULA0YGmDwLpQxiXXG+194n3F5ybyfcPUxjGrpa
         LGVGoKwoc1kQR3kB6estcRPIasxrbroogCz57mBJiJG3a+AQyoz6oAfoS0Cka5ium5o3
         EZVKzA/yaSunWSzvyFWVH6g+oYr95gD/Fzg3TGKN7mNY9Ulmv/YlCSZ+40rRz9V4L8gh
         op6fuNcYNATU2imUvmd5ds57KotBhW1XKpsOReLWS+D5PdZHlwyC8W1QrpCWAzMS1Uje
         a7bnuWWmV3LArcn5shXzVi5Ujg9w4EcpEGVcIjuLbSz5Cz90h7p1cCE/IRIqAhbtd8oh
         /Ahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679273; x=1798284073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btu054LWzsccsi7roffo/nXJrUe+FX1Tubd5dsobE/o=;
        b=1ihq+BhKSi9MHMQQ7ksu7SUuM1mqkUWzQkhuevJBpOHzpwVpfd9seJP/6Tqsd6RBx+
         y5PmfPs6Nw4y1YOdrbkJ0E6vSONlj3d5/95EG3ekXkDTngpUJLFVYzlLUvLwQZq9djAM
         GEzFq2SfR+2EKc8+BSAUkvss1bo1B9ViCXfC9sZNnAEau4sA1IWhGpBDoICy3ahl8CCs
         gEWf71UPGUA/AQE446xVGbaoCpUK2paMdOHPLtMUFHdZZY1nSAdk+jKALSSpbhW8588d
         wb8+FI/r6sTK+9B7pD0Wf2VbqyiiyACdvT0ASDEe1oz7a0cyNA/DmOPrYJgCE6T61rve
         3b8w==
X-Forwarded-Encrypted: i=1; AL+hErHd5/+9N741Icnng6uy4Wj42QrAFGEAP17/xy1NSHVskqZZxUPK0+Fm0VSSfEjTx2Tv+Eoj2I1oZeQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxj6sqydjpQ+gHEF5+5IeAn2EHhApYeqVhPTfnylOot8Yg6oj/
	ceuki8QyX/4Ot47/sfsEuKnP6gatouXCdGl2cvh0cYYeU7TYNeYRRzbFP+waiehjsnY349eXM3g
	UqO9i2uGO79ajtK3MJjKpszlD/rtULQtyWRcHgdGKKCzeiQWunzWH7F+xv4nH4yk=
X-Gm-Gg: AZFdTZeeiLngufUY1r9Nyqdq3DqfmwVheoQ2smoqdNcDrXXZkaGoHI1mkpQIeOHjYV5
	CFhssZDLRubYyevDySvBaUqxdg9hPBeHpBCYpb+Cb7LpS0Vdy6DkfyPvWAfrh/v0wocEu1ZuGmR
	fRUN5XcaipFsc9jU+eK0kdcx5tJCEbpM5U7SD0SV/otmnGFswMT9IDcw8JnNdLz8+lZlRkvAcD+
	CNNs/R+EjEb1dEgpHmlBnd/qAUMs3wsNVseTmTgwgEwQHciQcADol7yH6wBglqKqksjUCcQY3V/
	QfnI89gtXBjNEmDNDDeANLoCaMtAfDIasWOrhSnfYjqxY9/XkwLgBNfcjxgPRZzu6Elb8QFGBcI
	hxdCQLdCLBJL4AremyGhFiwmjCHCoYb22ldQeF8/KfNPzovoJJPBda+uFqYNfoOBElFV9QaK3ke
	aVgO1+vg==
X-Received: by 2002:a05:620a:a996:10b0:94c:b6e3:da79 with SMTP id af79cd13be357-951d70c2667mr220958285a.0.1797679272899;
        Sat, 19 Dec 2026 03:21:12 -0800 (PST)
X-Received: by 2002:a05:620a:a996:10b0:94c:b6e3:da79 with SMTP id af79cd13be357-951d70c2667mr220951785a.0.1797679272370;
        Sat, 19 Dec 2026 03:21:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440391sm34062866b.3.2026.12.19.03.21.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:21:10 -0800 (PST)
Message-ID: <01330752-de5a-4a4a-80cc-eee784a79ada@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:21:06 +0100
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
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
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
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
 <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
 <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXwHXCvQ8fEWgB
 Z56PPiK25Y/ufQsX3G3K1t3vNfgUS8RGv4f8jNBC6XpMHzxLFMeev1fi27gstKbx7h79idvo2/i
 mN10CTOTfKJ5fSJm2jijxwHOjxKyHdA=
X-Proofpoint-GUID: 0i5CLAh36wLhh8DfpwFn1ISz5N9Vsep3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXyI6AVII4oZSr
 j7YkvcpAUsJzp5qSsr4joZc1EQ7nBR7GhcUCwH3Oy5jYAYeJJDxye0QUVLPNct5xvlbp9ZXKJW8
 u7rm7Xy8k2KDv4Qs1dt9Gm3wX/sdjohMBxHMNvLUP2iHyqz+IqTcRHH+mNLt0kXbGv0TTA3HgGI
 rl88DU6hugPic4xoF44I8rFsZySheQoHbctY+8/qf7hV6Hc30zggKymcoUoUhEWVswFBZ7noHYO
 u3XcpFqOcWTbLpup7aQy/3bCms4HpPZ+0V7S0xxUeRD616PSmlnZveifai93V4AOeoDgb4gEv1X
 hYufSlH3XL/rlFlqbMC8fEbecFvSQRagXScs2DVsPwijttWReAOAGsx2hFOtgxlnbFs+U/9b7PO
 pzfJF0SdCI2Ub5rCNZ6+JHyVO/uJvPQh0w8DfdpL3FfshtoHTfwHAkNxvMdSfrMv3etYqOsZp4m
 rwYZ7+zQp58BkGYWHcA==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b2668aa cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=hIxHOQqClWfih5GIPX0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 0i5CLAh36wLhh8DfpwFn1ISz5N9Vsep3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:19 PM, Dmitry Baryshkov wrote:
> On Sat, Dec 19, 2026 at 11:52:18AM +0100, Konrad Dybcio wrote:
>> On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
>>> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>>
>>> Drivers can read the SoC ID from SMEM, but not its version, even though
>>> some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
>>
>> I believe 3.0 is pre-relase and we can drop this
> 
> I didn't really care about v1/v2, but I don't remember if v3.0 was
> something used in wild or not.

I'm fairly sure it wasn't. Run through your devices and I'll run
through mine next week (or after Christmas?)

Konrad

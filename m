Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679154;
	b=2+VKfeV7QMehM9F8rhzY1CHrOpPC0MOsWyXtepKM1vFIdQxcBWC6JkQ+0MyMkS6HzItQ
	 l3hq5ErHALmvc/TtKt/M/pmfDqa8v9UrgqqYP5QEwwB9poMlyyRccs8Jj1CMOGzbktVLV
	 wZS6WwmKGGzHXt0Z5ZypsWaWvbHu9OvJH4XCxo/WX7D2v0ueVKcvnjtnCT3WLC/1AIdP8
	 Hk5rUY85bOUXTd5SdLXikzcz2bALpnVrel33hFEhm8CpxW2x76UcZPOZ9688o5o1EXEQx
	 lExr8EmuegqR/FMruQfUdNg2d+masDSUDEMZjXaPSDSBXZ1wYMXJPbmGJqORnobOVuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
	b=wMuvvQ55tNLNPenGkuWFPBzIgfN4bXFv4A4w2yC6LyLhAEDHekyktu3AmKz/23mFnk/Z
	 SZTa3iMEoKZUW7XnjqVXo3P80uTEn8HmeujAg1szAlmRTQDez3lnXyHM4bCTdJ1WD/iBR
	 kt+u4Fy5gtb1tEtfZ34RYMs7A24nad74FbGRsH54VebMPpR/Frn2L71ot50W78yD+ozMm
	 +gKkyx23xfuIT7wYgRj2NWwtgTDx3tAgp2OMVR45zequxXID/N8e2x85whppZN74Awa+x
	 Je9W/68x+n+ye1r3Fwjm0P5ItxSJRP5B8YjbFoGT085VNx8nmqT10Ozex2oNdrm77ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STXh0im+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3mg7f4T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BEBB606A334
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BEBB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STXh0im+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3mg7f4T
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uhZ41582332
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:19:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8zdYCNymRG8+csWuN/eiLPDS
	YNhymLaA5GxguSDXOMQ=; b=STXh0im+q1Ix2wdWKNcWXr5OMDTk7FEnVytRlABd
	VEyFEURDJL5TdRHnv2XlUBihYIGYyI7jaiXtwEDylhYnlhPgWQ+wY0bHhetf01r4
	gPqcXVbGyIIGGGXyrjiRMqhw4wAhiN9GeXAYkRMMB48WZIJ3jBAbXN8ZzsVbz8YU
	XAAKnLnEnVDazKYGM4HnriaaQyiOqfHieeK9mjZZhZy0B4VmTwTmWfFe+XDyLXCA
	GowS2RMWG5Ig86DrQ+qzNdrQki8YLe+b2dOArkGb4vIXt2EfhHqceCi4ViRMxuF7
	BDQ4Mw2P4zrQ0h0CsPI1OXFPz9fd/5tTFh+msfCCJFK0Rw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgygv74-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:19:13 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso731704885a.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679152; x=1798283952; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
        b=N3mg7f4TB88Cr6Z7RZUv9EeE+U6hLiJX5x4oZDU2VdU/p4XyREMeAfQedGtCMHkdhX
         Ojp5an6DPMsWY6ZiEL5OzcTaKIXwwlOgCz9O7Vr8H4RUlgWnWsmVAT9Kg80U6wTS1S+G
         6VAKcaMWwF62H5KhglzcwFB4VQMgaG02HPX26KS+XTUTJT0Pr1YCKYCOMkvQw+bSiEUT
         W/W+WuNgpjEnA2jc5G05zBlBrFXUDeHdRECZ+Vo9yuNpwjCtOEKOy/lxidyAdikrQs8y
         vFSc5virL3lAvI9fYPT8pKWtKgWTwbja9CBclvmPkDe1Ma3nQZZlT678xlLPSss8PQNk
         E+BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679152; x=1798283952;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
        b=eSJwn9IXqXt2RfiHS+NbZlSrUw5N9eANwIxulu5X3Embt2yMZE2AlGNmlODW/IL6IC
         vZBGBjMnJw7qjIn6ECy+r9/cMPHYkxv+kacH5YufoMD+DMHwtxCPjh+fTYi4kragZQy1
         1BVkEaltWFiU26uXJOjyNj69ZGnTvZUpy4YCzkQK38dUqJ478WDnhODc71O9X1BfhVAq
         +19rSpNrpmujayZE/XBsDVWQr2x2lUTkvJhjpJDhLYkMwJOPT3E+JC+vSvD7ug5fIht5
         gaaQa6APQ4Bv+bxb0Cri5aJ/Jg+PlAUoNsqjBDp7T+3qObVDD3NSQw/S6FOf4zZkY3bT
         rHEA==
X-Forwarded-Encrypted: i=1; AL+hErFzZK0LCnl+7P+wbLEQr8SIWk5345A6dw6Rfof/jT+MBzcU2ClTeD2v8YjoySxWj9iLIh2rN1zhmZs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4DTHkYlfo7+lkTGrE6qP20hOHRVIhlke/wfXe6qwot1BBGuSo
	5S0xqe0hehBpc6eAZAOGoJ9k9xxD2Ve1UsRt51Wm1Lh3KklPTGXPmuKbqa4K5oDOrZfcUts4iRe
	rQ78GmfK+guBDKoBUmLGOabjk+lnB2oghRCH28Z2PCNey4mRmWKEf7uM7LgXKTVY=
X-Gm-Gg: AZFdTZfudHkTIEUCnEPttO3JNXVVVTgtTYE8LR5u1ZcpH20X0DdFSUwfx0qK5KkSoKx
	dDlFJuYOUcXVZMhyf+fJU0YMs76gPrsP7w03p200OpGD9MAbO/e5aJQB6xPh1kMUKeToCxL56xO
	3uVaqIdzj10sWjjQqp4WfxzzQ+VGt9FuQD16++za+q5Iic5yPThW7HrN1VAjrCnNyA77fGhKoB9
	SjpCD0YOMyD6nY3ujcwUATfsCUmJiYHdb6oQNcPL08H+7HwqJKf3gXgRDzGRYiOEFsRnFOmsoQ/
	nt8Sd1CsCsKbt4Oi9x3lp7W44GZNkTnkhNcGWiiIpUkhNkWNlAw7oIWDtKr7o/4pi4R7nCd2g7B
	nubT6GQdVZFQIDWXtnLw+QidGzT56yBwO1GIMZyBewsZTqYnLvGChZPuVo2yceIlVi7kry3Ffvj
	3S3X+FVZN1gXYajpUFhtLTs+xuclEbmBzBh20oDj4vDMJaZHNbU2zR4xwM003H+KS+9nShwUn4
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id af79cd13be357-951dc72b461mr242063085a.13.1797679152484;
        Sat, 19 Dec 2026 03:19:12 -0800 (PST)
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id af79cd13be357-951dc72b461mr242056285a.13.1797679151923;
        Sat, 19 Dec 2026 03:19:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6842sm313327e87.6.2026.12.19.03.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:19:10 -0800 (PST)
Date: Sat, 19 Dec 2026 13:19:08 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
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
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
Message-ID: <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
 <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX3lIOvpmFoa1F
 weumWi5/EgMgxP1B2x8qNg+lka8UyMcavFLdRqo+/CDL2bkJtNxyFpaSk0RQNO/6ytdFhPDePT4
 GTy1Xl880TBPAvl29NVtvkjtGw/XxYI=
X-Proofpoint-GUID: w8DzWQAY6jbdt0_T59u7vhh4adwfp3Eg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX0ckdJM1L6cfp
 R7pQLhPOEm8eetaR568fLG7GHNajxueLRO1ibK6S9iHlf08+iNlNKeyAi4qXBOStVjHA5PvP5jV
 tkT/aYwAFoXEeq2ffQQlr06n8WMo750XTlO4rnN6/1tVKt73rjRkXhFe9xvJSnV937ofvHnCaJb
 S0vchUsKcVf0gCh6WImhQ7a1LJhMA2St1L1bp4rakYnCmFXXG0OXkkmkFXqBfKHJ1AUDNwyM6AB
 CXIjxREN8tRDQzoqG+vCMsy9motEI828KD1Y4Inc4l0BSshTMov/yPL36K9GRgpLXhCQ+BALAJJ
 MgAz2G2Z4LNykYxpfkJ61BaRd/pzcBk0Hw+fFMvdMpvxZhbbnWyY7FaMZSNm0sMfOJfSPV4wiwi
 wyKssG1pFjOAzT8z9FI0f+/psix1d4OkC5aGmw+/FJZ72mGQPtoY3JJTWPf0mMZfcY9tesQUOZK
 aPQ6R7ifSesLcOsrvWg==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b266831 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=b6oOg5BEd1VyfTopL0gA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: w8DzWQAY6jbdt0_T59u7vhh4adwfp3Eg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190044

On Sat, Dec 19, 2026 at 11:52:18AM +0100, Konrad Dybcio wrote:
> On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > 
> > Drivers can read the SoC ID from SMEM, but not its version, even though
> > some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
> 
> I believe 3.0 is pre-relase and we can drop this

I didn't really care about v1/v2, but I don't remember if v3.0 was
something used in wild or not.

-- 
With best wishes
Dmitry

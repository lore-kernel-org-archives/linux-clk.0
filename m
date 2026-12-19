Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679832;
	b=YG3f5JjPJucW8JIYbpvj3SxFt0Nt7sKCe4oAjT/sndgyusLUKvVLvuBiBZS6Fek4t9C3
	 eAIEJXAUmR71Z/t7cMRkbclUldpSEn+lFXF8QIvrwVvrwDQYwcI+CggGgMKb/VbkRH4zh
	 Ou7Fs1r1KbPAAXGbY6CgSyGJwCbm5WDgD7Mc1ixA7yd7wBfSdRF3nsqURrGukFTPI8Ml4
	 /zFMPJbyUGFgd3scE1lFjZ99kqzuXZdumY8ErrMDKZMGk5xaCdd6CvPhubSTX0V3lRjwg
	 9/wYJoRsVXTsRX74L2ycfQqkd2TAa3eGnbPcHMtnaUkHUI89dlAt12tIUK25awMesEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
	b=fXCuIy/Uc+Ilr69hq9EqEO1JY5zd2LugYA9qXBo3bQyPnPb+Ddgd6RYCaXLftMEVvkyr
	 YTF0ud4U5etfyfAFArfK4JixmrjTX8/pI+WpB3u0lCEN5SchnAvpTPACnw8Y1pNAA28hX
	 mDu4AI+0LuNbBTZzbctUVmG+rBdQy0sKC9aaZMepOktxqtzpwKdDYYuJ7ka3M0CqyVSJL
	 Lxawzq7NiBs32SoOuRxRCYvFvSfnNuW3mEsAuwzp/yYIf5tqAitlYeLPwxgBzcafy3aA2
	 sXo81WOBgnwv/UBBVGKHajSrw/TQTDI4ivh6tXUCzY1QxIfAiIhf0gAi7lx6uUZnnxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkq2Eps;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ih7WOaZT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C4A606A32F
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C4A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkq2Eps;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ih7WOaZT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tt5g3611367
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:30:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=; b=LZkq2Eps99vLfWri
	Ik9TUKFVOMCbP7AUSOFkRGDRYpckatHKCDFE6IvExpVnKMe/1FHsf0sqt2zp8AGn
	23SlzDrMgyekN7elfV+aBWx8IaO3Av7pRnBPKxVIVvKd7isQ7X7wxlhWBYT+R4+/
	fk9VcDnUWrRdNrQcjh5UNlcsw+Ht5RA1jh1bkyGTAzVnqvdpC8wB1Qat/v3ceBsW
	zl0TJ+KC5/qYiVdw7UMty80qAY1hcyJyM8gKYUd/D7do6PdGv5IDwU9LAtnCAfxw
	lavFCGWXi53Nsta6FQa130f7nXtHqWkh4m3hWk1hitoT2j4q/ync9g7dkwAQXQ0r
	ZJWdNQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8gs7c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:30:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94ca150e6f0so74066385a.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679830; x=1798284630; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
        b=Ih7WOaZTDnuLOwNGUe4HbwiH1VKzx24nhfnzg9scHb3/yXhbIi9rBa1XK2USG3OINx
         JHKQVM/ga9eqwhSlp0/b8nk505fyn3i7gpBZhjSUVkMdbTOh/DVjYxvA3rxQB8hoeKOO
         /mI8xMARUIXvzU5YBnMdu67bHjYdNS82CyMUUldo/rcSTItDHdDrS6fYAFN5RtwwhtIa
         I5MbKWkZpyiCxXQ1fzSVS2CIQu0ptIlCPP5YLU0eHdYD21UcPE/6nSnR6xfPU6/HThB9
         Z8eHNJLKuW508nXyarQDdxMDcRSZhC7wFKThI24umxv4Ilm2PeJqvuMYI3YNV3b1OLCe
         3C7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679830; x=1798284630;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
        b=NRFKSjDZfZdnDk59wD12I7A6XpQKx/RUeKw0DAlRJkp60Pa89Jz9zB8HnRPpi8vsjH
         ihVfnyMUL9LbMq8LAqOVThUmWeZ9uClLkhW0MRIfsi9uoJQ21FVS/lHpjDgjT3s9Jk0Z
         R45DaWTALTE33JiIh/431VR/U7uj5YQpwV2P35Vn8lxtFllHpZ5yt4HU5/AsC6u30tQN
         RoMTx8XI5nYLaDnMd7fDpXviaUZKm0rqzcdBTpKbs6MlLz+TrhsjKeLooXZN1/6LB5LR
         oiE715i88Ax7NmSj9f/hrhaJebXd0RbMn6wF3nqmQYXm8vydRQBVOXdsduMEtYvw5eA0
         4Nhg==
X-Forwarded-Encrypted: i=1; AL+hErHcXYEyq7juSH+eos0LGxUQ81qIuC92Nd07+JgOdyB7E5YYnHw0C5k380a0/h1p3Qou7Whv8FfsAvw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC33BMzh+VGuiLczTMPs68qww/VvDdJqlqV9k8BiGiURRUuq/2
	4m6Nk4aOwJawt3WU3nvABinYhQR5oNUP2aTLMKIDsssuhIGbnwTfVS69QuThkoYKrSg89oBPoS9
	pYTAIdqbK0R5I1b4EuR59JNdeLsyQ0XopwCfwlOSJF3W5bWFc0dzJuDz5BArfcuw=
X-Gm-Gg: AZFdTZfK9aECp7r4PRsG/jUGlBE6VLL8ap6FxIkGbLdH23zMyQCUu1pVgx/6iGnbY67
	b7bNvz0be6Fko7gLLPDaHUakCV+RnHnl0vg4rtGETQECRcckmxb0VZQv4hBB4AlXbRvtk7WK+YX
	dWMEhJVCPSNXbtwLesPiPYogomk0dAkiA+yqO/fv/e5ajxZEhhcEAm5mNJj2QXlbMuSGguauPfC
	+tRpd6xUI/PsvLFlABDMFFvZjYuQ/KBqH3rl5kn2zrsMDi/q+37lkfm4ybUmi/MBHX/QV5XFNCI
	WX5iI//aEHswfEzC8uATINZrWxYx4JrAwASmRs7Z9Vfzw8eNt4uakP8cgpuwUv6Cuk7UwL/TpEg
	uSG8nKQcBnfmG9wh+JyUSaYWc84VKT25mFYvT8pTy/6pSm58XjV7qjZDwWOItUQEYtwmOJH8yLg
	aqhWfs9w==
X-Received: by 2002:a05:620a:574a:b0:94e:49e3:cc15 with SMTP id af79cd13be357-951ddda0c7emr280372685a.2.1797679830142;
        Sat, 19 Dec 2026 03:30:30 -0800 (PST)
X-Received: by 2002:a05:620a:574a:b0:94e:49e3:cc15 with SMTP id af79cd13be357-951ddda0c7emr280364585a.2.1797679829625;
        Sat, 19 Dec 2026 03:30:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce4434e7acsm344781a12.14.2026.12.19.03.30.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:30:28 -0800 (PST)
Message-ID: <ca42ab2b-dbe9-47e7-8e94-1c0f22e712d4@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:30:20 +0100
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
Subject: Re: [PATCH v16 23/70] pmdomain: qcom: cpr-common: Make the quotient
 fuse optional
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
 <20261219-cpr3-gfx-v16-23-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-23-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: AE3dAfpFdyYZb4vVLXYduO7J_at5cdNW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX+vf8Pu6P1gOl
 rGHe9LBsVn1WM3WDrXcjS+3zNIiCpYsTwIwU1Y57Nvh1qzjvH6j2YfD2weBiDZXb7aupXdrKQtp
 i2lBYTjiA6D8c18AGSM66uJALb+beQM=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b266ad6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: AE3dAfpFdyYZb4vVLXYduO7J_at5cdNW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX7a9GM2FH1W5Q
 QkTnpROxm0JBfCq6P0ip4embVve2q5CW9M+uxECzQSjcuJ0nhgTyjj73oj5GlDUrPMRNXLp1agl
 /0KF6NfSDB+KKiF5W3MEJ7iSndCYy8O6UBAEwPVMXeTT12+qKyKK9ligp0YzGL7OrA70izlrUSp
 SHHU2jrDtDakz0mUbP/SVb0bV60FAkQcTLGhNcdgRcgIX/3SLIogWUX0fJU+bnyypUXUAdowaPT
 aiEC9tmwVrG8DL8lTt/yqthXti+mPZkBV8fr3OOIcVBmZPPLTlAd8M4GweW441FGCr8Kj4Yw5mf
 Ox9CnmZT5EEPpq3X3t4if7gliojXwCQ20a60thgYaIYn9w0tSSODFb6mwCj289ruF88k7FGhlx2
 /n3X/C5foTJwjdYMP3if85MX13oCGN+lI16G3BvgH+MZRbdLDoyXOPxQtmVS4uXRy1HYdNbn9Ql
 pDKgYn1nolFMb9sie9Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Not every CPR rail fuses target quotients: the MSM8996 GFX rail only
> fuses its open-loop voltages. Skip reading the quotient when the caller
> gives no cell name for it, so such rails can use
> cpr_populate_fuse_common() without declaring nonexistent nvmem cells.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

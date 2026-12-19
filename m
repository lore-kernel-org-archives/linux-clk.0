Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679789;
	b=Z+iKzdWWBIypTEWPH6vQHmvgO7mGeEyQAc0eOa9IQB1NdytaGNQo/4DaKZOMowY3p/61
	 wtpZmig2AERXkzGXQJHE3ze24r0NAj7aj43S4UVyzh7+/RQx/FUq1mU8h3BeGcGLkWEFx
	 ef7+CSMIE7T4xTajrGSzE/2W3vTf3eGrW0wZ97LQDDLi5BrMkoCHQ1Z/NZe15klEBbitz
	 kBISPrTGesNsfdchKXPHYnlavOw02Je7zwt4nP6XsKt7aaBNySoGQflzP3G0Ku0ma4lrl
	 gB/3WL5omHrVLpsSMNxNanPy/YeYSm8SIo4uBH6grIz9bGJQfYcbl1+VeyBKwjiK9dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
	b=DjDHh3ew7XtK0zVOmc0PJwxh2pMsRHZ3qikKbI4J/J+vehRx3+eevkWbq2/s578yshxS
	 pKVr947g/Fz2wNRVvi+lA5Xo/3zSy4ZCIVk/jbZzdkIvF/CN6AXwQ/czU5AZmQH9OZfno
	 nXq9lvR0BNLELKzevo1/AtRiFDktMNIfsryTjogCus2iIk/ZdQGRo83YN1sqrzOL2oXIB
	 7RzE1QwlYwmOsWVLjBzKvwHi/Um7nT6I8J/yLXofApArdAjdABFeRJsrtLOvdjI0OeVvT
	 oMChc1eqinbUiyIVZPTVAVaxVjiVvOzE4uVDaddLgvvcx3B61SID6hv8OsVb1dXCVsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6K7xRwL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XM/jVtYD";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B46606A332
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B46606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6K7xRwL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XM/jVtYD
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tqo71804667
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:29:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=; b=d6K7xRwLlAzlfxrM
	G+pYuYDfyN3kCzIbBgQTDvsvRwlpv3OrKLni1NJv4PjcGbCzL9XQIf8g5OlyGTkC
	9FBG0VjVSyudkxTKCySTZDa0x5TYhxoSj0dTfGGaUiH7PRUfTlodtkG7xg02fU+D
	PSdt3/o4+tSysUQEUNsxIR8lKjOKvVdKitkjDPP/FzKWWJXd4Nrh1lnbOCqjqi+c
	hKe1B926bPGdavum4qLb+dtrXGJsWHXM+34aEoyYCcxWrYoovG74lQJGxCMbN2U4
	6T2vtDlf8fS5FjV14NSg/WCW8zyVQEtxqfIBj1ueoVwkL7jcCKjlFEGTlCWEXfhm
	I/QgHQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ugtgp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 11:29:47 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9247b059404so218976d6.1
        for <linux-clk@vger.kernel.org>; Sat, 19 Dec 2026 03:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679787; x=1798284587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
        b=XM/jVtYDqcHVCBtAbduHkyYmmmBXKnSaftlBNF+iavpHh4BTTQeOs7fP78L3dyEEji
         3FomdO0a71KjWHoiOWcvbtWw/HFXyTlXwtADoMbThVlrlmkCbzU+UiD6UsTKxoxOQJSO
         QTmUdapVYomM2CKbiCwCHKPfoKDxgh9ujH9zrIzqDxR1swUOEIGVjjbMqdcLQfKYEhES
         VgJhI7O6/+xtprWuyN2ydohtIbNFX1aEUf/KA+H/moCDck4RR2AE77LslzOE2+YgepWs
         taiUsjThXR8/FPAqv3bhS9w0oeRRDzxNCtuaSmFwsW22UP5km9UHhUPSH5lNF8hML9t6
         UGHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679787; x=1798284587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7zopSfeV5Qhi7W36D7JcUAmCtR+dhGP3HWniH6NwadU=;
        b=zn3JujVhsUjpuV3++1lqtNb3I18iX2diem0o/yfijkafYWx6TAJ+C6AXmxnqaHGRCz
         AwB3fhS5owkRknN6o8gADC3f1z34Vw60qMbqrWBwZ0p2ZmiDJF7XEAEmx0nFP5D34vDL
         5kimMWdB4lsnwcGCZRUUUJLfwR78hRy4HuQ6InpqlJLNn4bmGWLQqToKYh52Xcnsx6vV
         bM5a1+VgoPsoDfAgr6/bRcrmGzr4KxGhKKa4Tx8UUwBm5fFp8NMV/3Hji5Ya/OEjowXK
         EJLVOqhjqlc7vtSs28Q2+SGc9hTwcPSI0oKrZnKZddT8xv7rNHy9YaYWBQeNbmw1m98s
         PgZQ==
X-Forwarded-Encrypted: i=1; AL+hErGcbOE6nuS8nd26S1iTP4uO13RJGt5aq1F0kRS6Ds01XW/qjNLLAeaSZnsvUMY79wKOd/8OOvWHiRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEsUijzBgvUp+bSWE7NZ2+JR1trQzQ3QYdmMgV3YQrC6fgFHlD
	CDhKYCpQy/vtimKzrayHI1aNx6RnbdnHPtRy0iUjHPOwVgyBlrefSSxJFVttxBFIV0RbcFIud9+
	gXq2IBd1QvEEJYgDmXW1rimON1yVzq8l6HyLc45Fqz00pTsxgcXGIfE+fmK2G+oU=
X-Gm-Gg: AZFdTZePRiU5p93dKFMR/DqtjHaP7Aqv9U8MfmXfAGVDQQQjrWPKG+xIBe041PJCaea
	Sc4NI6Kk3aJpWPfOR0h3y/z+HGaOCv9kG+SjtMVNcvvJs9mM3RXiDlm7V5iBCAbCiAg0NUku57z
	5bdVLMOEcSBnHaB5suUgWdxUSzPZv8riXxwaYZQ9BIv7CRL4BFkf7uYGUWZWtVgBfbPTLPS3BDb
	dopAWPvejbBIrSK9Liq9FQKwpkl1f73fOsWL4VKBv+qKw0RoC5kwf4MFtx6OaBSBfKZaqjPmolT
	TKijTbWk2hh/hqfjVblaGJxxEVPaXDkYD5lzqmi7F85VgF2craCRDOmcnPux8ppcLCggFktv55f
	0KNPRz367pPJukPEd+NUJfN7X15a0BAkgQXaYsGYc46b85CsnujSp1I453d+R+QuN4kDAVZql3T
	jCpQ5ubg==
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr25096941cf.1.1797679787510;
        Sat, 19 Dec 2026 03:29:47 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-5606a47afc0mr25096311cf.1.1797679786968;
        Sat, 19 Dec 2026 03:29:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm34411966b.17.2026.12.19.03.29.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:29:45 -0800 (PST)
Message-ID: <710a5f9c-caab-452a-96af-f7805d4b47fe@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:29:39 +0100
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
Subject: Re: [PATCH v16 18/70] pmdomain: qcom: cpr: Constify the ACC register
 sequences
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
 <20261219-cpr3-gfx-v16-18-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-18-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX0CqDJlv6yy7S
 /hhXFO9OmeFCWSmyt+QZOTtct4yQmWn3Gi5CNj1FCsVNFXLAn3/C0EYoEAVr7+QX7GHsHubOmSJ
 YAHfgH4zMyHX0ubsY7hNt1eT3HMeRAjhllZBMxP2R71btcQ/grcDNN16hRML7vOxBVG7yNA6rK6
 y7Qf3IKJUpeZPppIj183R/Y2C5zQEQV7BJ0YEwxeplEZfCVAjvzlWZ0ud0lMstFoGl5/vM2WJP2
 yGEU6bP3LoFhUXB2OdC8tOtav5WDpbJZsEHrh8vPx3pvtT+XGRRh7/+0P24ScVDXiFHVihQUTF1
 H/XENQUQwhTg/UX4JCDLmXhCQLZyW5zNORofabVa41lsD2SkcOFBJmXFU3bZweSeqZaFLVZmvux
 2FlKuxcVp4sXYLmO5hl+OgA5rAYJjfOJN89ySeT2LLt2b8mXjShhuoULDqRWpm3SQlWRc1D6FgB
 l/H2rCO3c5CnkH1jfBg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX+3z1petMG2uU
 vgpUOcLZ6CcUNdUI15Wt+vogkxmOb1yW4ueJKmw6YOojhqA8YCQrSs/UhxTyPywjf0mfsSLIVhc
 ByOupPHCMeE3TFXs6ksl8Rl/XpwDfOA=
X-Proofpoint-ORIG-GUID: AhbL2gOwrvARbzMkmI3EnTRHcFLxUmdf
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b266aac cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: AhbL2gOwrvARbzMkmI3EnTRHcFLxUmdf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190045

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The ACC settings are static configuration tables that are only ever
> passed to regmap_multi_reg_write(); make them const.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

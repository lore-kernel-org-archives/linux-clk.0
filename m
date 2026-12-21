Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845440;
	b=3kEsW3hDCpNkDmX7g21NyeB+PNbwt0gva6HLMT3upQKF5LJLAV3MekEY/Bi5CjapvBHM
	 yVvLiHku9QwVf5vbRmcnaJBy0e1eLijMwML3naJkmPFE0DvnnrVHjG/1GsqCnL+8A6du8
	 4xpV4UEsqmmGWF81x/uTHRrNu5bOWksF5UycKHrRsy1Bt18lwJUvJpAYKpE+2wQ7mxfe7
	 kdvYeOLQwSr5aw47JH/w5eFk2hxAmItd2acPMO0QN2rGhtM9T28fB2nbvX+I1q9agZvf3
	 y4d0oibGPLsx87+NdBLV4cvxuuhivqrJWWb2Ga7taVxZSepel7GZLqn7c1kh2OgpM9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
	b=Mo8nNweWbNujPBeVYxr/s1t4IpUNc1Gyh2pxStNpg/tL8CenRbIxldos+S+zDTyUrsiF
	 g/ejeU6uV7PAWlWn6wLi+BnfEtH1JWhNrzTZYwbuvgae98PxmEv7+wB8vL8Qd2IZiTjqQ
	 fuNrgVVvXMZuDUAwPNgqs/laH8XVSo81tPiXv5Gfl6hAtT35gsenK9kwaPS8NTnXYt2rQ
	 odfW+7MeqHXnHM5D0PltrfOPjZEIN0MT1n7k1DwnFwUGH71XceSY+6VnqLAGYRAJ5dB4V
	 /ixwb72rXAdKoBTup87fkzMPOPIeGV2NLflCWvo19JCGGar3Rmr2NiONqpj2FqcG/ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dgu35qfy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=At2bJCWF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBCA606A33C
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DBCA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dgu35qfy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=At2bJCWF
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL8jlde911354
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:30:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=; b=Dgu35qfy7ttNDoNJ
	i4SwIkC4gLCSdJby3AzNgVrMzYQ+Es82uVRFpGFiO1/i3b7eVRujneCuK6m0I1SM
	+0KBfmJJsI/fxXZ2AcMcqASyZsFvcGk+YBjfsknvsYOw0Ii+bKZUSLU+SMqB1nYl
	oGJzlh3uLU7RGUtY/LN9zlZH7DHqFgq7ghdsXokAtX6G84oXWRmvn2FwiEq+rBkb
	Nsgw4Xkd5eqwZxLZTfDJp9cAjlvdARryaM21frtBAWSfK296xPKWvycsrFzl+qKu
	AIZ72Q6kCf4qcEm39vVCdaU1V10GHTQ7AkmHu8DWuho+Pb+dBNeHVIoh+lSPF5Cb
	DaoTpA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx85hu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 09:30:39 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b17eb5792so44768585a.2
        for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 01:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845438; x=1798450238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
        b=At2bJCWFoqytQXW0DYwitCmPkZZUGo933ERtxgnC/jiORjx66GJXIJPfpRbU+nyADe
         RPOYs76GBsHvDwwwXDx8XWiPKxtzTx5zSIalgiypWu3vmwSge10KyC5yIEF7r7pFIMmm
         SexQBeej67+ijF71MivF8JWQLs0Vas/g8SEhGSUixW0KfpSzDb7aAwwzbV5qetjUmYw+
         O9tNG7ioKKpi7waY4hGE/9COpkmkvuY9qaiQtWujKaIVHu1JVld+3M3NlrEPf8WzWnIz
         qDwlQJVZn+kWo3QdN0vsRTLK3Z1m+ziU89AqR8HVXZV6EjHXb5XRnhypBXv0moi35ucq
         9FNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845438; x=1798450238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kx4UqDD28esV1u40FHaX5NeJovD1/W1QXVC9n5PvIw0=;
        b=GSEDejwJiI1CmAgOWBCKQtBzmmdJA2ytXSxkccdE2IFZL+/jIxnCMAvXtcIw15ewjX
         Efiuw4NSMLYcOp/I9iy2PnCwg1z8soEUrGZ9Lf48VobDV952BosH4J1P1+uIwe3G4riH
         l763llgi1XDHFAzeTov66fmHOAs6Ome3YIDsiZWU76M+l6LsE77Hi/ctd7nFYVjz8Mm1
         tThS4q4elEFg84jplB3R0ATGr5hv7uo1qShO387C2xrq8z23TdJNXthWCGk8zORFMJzR
         5o/Ndr0WQ3dKhdZiOJVlg5CXMD8awA2qUB45enOo2hkXSmG4xaVQJd56ZD3SouInGNEN
         57hw==
X-Forwarded-Encrypted: i=1; AL+hErH8OqFa75vHIol5vvAzXqWICibxeuvCfyYVGW0zD3l+MduDc1miXKZD53RLYc3KpjW1P9ZaPjMlb48=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyLRCQU3+YPnL7kogz7RQ8VqqIE3Bg4AZwZmKTFd5TdhcZU72n
	cx3SZLPTW+HHCyeuTuaJXyLP+sNMsAfsvGKUrXo+LnWWByUs82TiCUpWaR/idxuUzOVezPalt+l
	03PWvqIsWRE7ydu9kX5I3u9DJsA6W9zfkQ543OL+3iPwEmIfV2xDtojyQyZ3O2Es=
X-Gm-Gg: AZFdTZcFWgnX1VY3FoOUpxIkrKHJ4Q1YcZnTcGfHm8nIMIBfagkxl+57HVqevBYS/Na
	jWo/zfMvAdUykwqVjrlSKDKivxpTeUe1nmYxt2GdCyFJ85GTZYvjGyWUAB/6LqolS6FV4HgvObK
	SgBGzmxB8OxsR1PCWY7M6zHvsHUbLMfSocFFsMJNVMLHtx4Ye4NZO2cwaYKAUwWaKbypQ7APMsq
	XHezY0mTmoLaysn0rzsh6zTW2sJtgCENGpa3ho360oZz62EfAue+Qds6xU01hv6xSG1q2LDpi85
	teMeeV4xV0ceIrPCGhBnOM977lezO3aXuo5BXx5eF7WxmBqYQUWfud4O01zYyAn+sTitKzm54HW
	RwTAJ4nprsheCoVPqBlq3EJQN91oYfQeokZHnh7JTouP9k2cDBELgb5aK5dMIGnRv8Ghh4pPaZf
	c1Q+Jgag==
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148600291cf.0.1797845438114;
        Mon, 21 Dec 2026 01:30:38 -0800 (PST)
X-Received: by 2002:a05:622a:578a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5606a3cb5e3mr148599411cf.0.1797845437401;
        Mon, 21 Dec 2026 01:30:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca64dsm157774266b.15.2026.12.21.01.30.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:30:36 -0800 (PST)
Message-ID: <c0919ae2-934f-4463-b11e-19135b4b2a0f@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:30:32 +0100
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
Subject: Re: [PATCH v16 67/70] arm64: dts: qcom: sdm630: add the L2 SAWs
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
 <20261219-cpr3-gfx-v16-67-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-67-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXweCK34+TK35l
 MeCRvAF86JoeokkbOf9mX+/ubCn6XtmMRrb9EbOznXz0iBWP1XzbX6vSMxc7/mVp29GLnlf9fQn
 gQR+YZvQ/KS+wg5jnZw6cPudJqpj3f0=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b28f1bf cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=ve0KNXPnF9S20QlUtVcA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: ifee4-xTMcc9xFGofHZwnyo4S8flUn2A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX04u4Dz8W7G7a
 Md0vP6qDDDz4dMbAWe6lVrEB3ao3AwAFaWiSfkG0aaU3RQEDYc1JnYTmo/nVABb9IT4nCRPeFBF
 p7QXc34XeJXpB8W0IQQ3sZHJDXt9EPusWpYArgd4GQWLo85h96aarX/5XFK77IttHGg2LgLZ0Gk
 rqjR307kRSeLYqneRGcBxnT6DOk+bbM9M4qdN3JJyAbQNC1di86jc+jB7JTQ0NittTGeAJyU3iY
 7WCJgnoo03tB+zTZVNKF0vUNd+hoViA3RGusGMgrueQxJXNg3i0wCQwCmcaPdYgBtHjjMhKMADS
 jgsrWCIBEU6LNJ9KZcHcm5LJWGIHCKmdUsItIunpfx7C5q4+tv3MH2QIm7XsrSc20j01Cf4/sRf
 XWpvhPZ4qXweBGi7TM1hem2iqzV59/w4IAr6gjiQRGK8b5PUH9v6jEoFK2FgDSbRLLYKsOM4yKJ
 Xt7zLEsMxsbq+RZoI5w==
X-Proofpoint-ORIG-GUID: ifee4-xTMcc9xFGofHZwnyo4S8flUn2A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The OSM drives the cluster voltage through the L2 SAWs, which have to be
> configured for AVS. Without them programmed, the clusters never leave
> 300 MHz once the OSM is enabled.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

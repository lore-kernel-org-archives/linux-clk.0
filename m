Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359828;
	b=hTtrvgKA4iF5qi+AqoOW82Gy+UQHjJkJx7XVZinq38uM5gUcyDi/RCTOhuK8nLcoFBJY
	 roZBRaZ2vV2CUs5FOsZJ1m0R2EGFOhA0aSiMouAqhkdw2DdXqhxb76abPcm0QhPisFeig
	 LSov4tIG8Vcm13FYMoHg4Bfy7t73Q4UhE90HASLtvgzKtb7jR0yAvjcGwHRuXIwNukc9/
	 hmpD6ayW90u4F7aR7nRHdoMeHDLShYU9GVmY2YpGqfozUWMhN2fpDb2NuVtLwB+3xBIh4
	 Pz8obdevgukXDHo0MKkL1TFr/dv6MSde3rFIBQSC19q4fmsImp7LesL4hwY7/C8kCrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Iyu9ws48A5uO7gkaE3gKxY+CEqzlucYW5kBXRxyRXdM=;
	b=fe4P5erAJBWjEzf7kTPdIAO2TN5bhgo5+PV0pQG9V28DyCZr8LnnUQOAEE/Lp/EX93hY
	 X9mij4yK3OeuGNyVA77vXzXrOK4ThRQFeEprKkZg7KEh9FeCyntKfa3f/t+2Q5b4R1tuq
	 ZV+gWsdTZvTUVEv16nYyyb7nRqJzqALN3YFcFejNP7s8hdjw2OER6egoOaGm462/DvWo0
	 F2Sp13gJkGnV/z7vBCokBbMYxHtdVAFcZAQoh32qnQ4J7ZQvZr8+xtPGxmfH9seVOes0N
	 WgjfyxGP2+IGGhXoeSczpDWFnSpWp5cPGNFKwHRS/O6MovcI8qt1eCEWXLVs2drruSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kMP6y8fO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJ6RJuOn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2178606A33A
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2178606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kMP6y8fO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJ6RJuOn
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwMQO4031804
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:37:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Iyu9ws48A5uO7gkaE3gKxY+C
	EqzlucYW5kBXRxyRXdM=; b=kMP6y8fOYhZcPrCb/zz3uZR0naix9lO/kcVCH3P0
	61m124bnOJktxl5/BBFCIoPjDquNLO/GVPWbDwB8WaNP+sN6p7mdeuVSLLr2xrVQ
	CyPPZNFbw1FMvN5lO4fliajYG7MCWDv+dt9BmR0OT2VwJok3SGA3hPHLXOvjI4Mr
	uknGZhRgFP4N9XhZMXZksDIupOgKfyijKqh0KTd1nZeCCJPq12p8qoRvlW+YPGoK
	Iq4NYLjf25ZHgMEF8a7QzAMSm23yUkcYVxU2LMPD9JxKV/fj9Pg1qBRDXELKeWDL
	Yr3quC6/9+IMUwLrBfafc2n69cb1D0PgxO7P97aU4m7GvA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabxqs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:37:07 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7b206156cc6so717289137.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 10:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359826; x=1797964626; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Iyu9ws48A5uO7gkaE3gKxY+CEqzlucYW5kBXRxyRXdM=;
        b=ZJ6RJuOnrYeNJ42vG/o2wLeHLlonRwoiHf3KNlKtQTVZFLrCEaYVDYrPJfyDkGOXTO
         8SGNGF8nm5Ashvkqrn7+5pyLpnylAUOhHQ971qeT+047e1Dh0pLbeihEK/nnUs0YGNb+
         Suz5uoyD+nMdJFSfCVc44+D39Lg2YCTPcqaoVvtS0tfRtTFA0RzwRstnreRz4jzM30nF
         6WsYsSaWCaDUioIaGDfFM0Gi/RwmTuorRhJfoHYlElg6uNYbvnFJC7dLZrv9j+IJtZ6x
         408wyBL398hVgphdC4ez1VhoAnTyqaPBydGGjoxzXSXJpeuTvuSiuryg4oMznpFeIL2I
         4xxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359826; x=1797964626;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iyu9ws48A5uO7gkaE3gKxY+CEqzlucYW5kBXRxyRXdM=;
        b=PP9Yg/fM/16c8cBbB1QHMqWF0K88dR6MrUyOOs9gDmCFw7gw63TpT1Q8SpvvLPDD7m
         0zi5VW+aisA7/6RcLXYx5VUIqUObpF8YtxVlXgGGU8ZhW1yrypGmwf+CqHDUvIut9vku
         oBNCAYPv5CI4Xbcmeb7xtw+y6QrhYZZ5zjfCblisrITPvkZXfT8TRE/XVn62ADKymWi7
         VATGiO14jvY+Eq/dQaGAkyigKzbk4MHPJs+egxxel9qw7OZ8CQxN/AFIVXqnyMLhiduz
         Na0qIJJKsFdv/yUlY+SQuJ++OAa7M+ydzmk68DAsL2BxQPWBCH6uQ9++uySnNgQJI19j
         k4Cg==
X-Forwarded-Encrypted: i=1; AL+hErGEfKnpOtBhNsRpC23Mut8o61iu/ASCkzqgu1ymIh+rB4I+5774iVkFH1Q/+g+wSA+XinXLE/TvC9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsQUjOMlQFBoSaXaWC4SLHNwbxGbGX+PxpoLm9d+brFdzJv4cp
	dWp9Kul0H1UhPLHDZvPH6wKfqurdCtBz+8u/AVRhtyYgYPkYdr045EVANDLvs2zCkpnxHcIV00L
	hmzb5DNLhSxrUNN8hy0ohV3SUpfxeWCxwz964HdddVJD4z6a1WUC6xDuXUDn7ZWc=
X-Gm-Gg: AZFdTZcFNF64XhjztdT1rtjocMCBWkoBXD2kGWoANacBS6GuzSsj2XhGz8raNvzpqqP
	G/01/mW3B/dD8VO/K8XwZMQHqUeyXI1DpJQKDgYqiHnxDOF5etp38VpiQtX3QxPuvnIm/K0fZ9E
	o2LZhpDmisveBqL/35pS/D5xydgeBCZzeaCMI6O1SNSpzG15vi6PF2s8xa9er/wUn4uNFqW5vGV
	JqYxd4bHP5bEtkFKDbco0/QCJsnXDllbixD76BP0v5tECXuUKCa6Yi//8uwDnuptnh1XNtP63tm
	BfRS0mlpfyhvGvdy1ACXwz/nd3yNPL3x+MuJwiKOSyhEW3MoY/ro2u3fAd8wJYyDYUog+p8okeH
	Oy4YCclbyF7DAZq4eLaQWQ18+Qq9GtzV4M/ADlap4nYAlT8ThJCQiCCR8Usrvt1d6Szou4nF0
X-Received: by 2002:a05:6102:a202:10b0:7db:177e:825f with SMTP id ada2fe7eead31-7dbcfe6501amr253336137.3.1797359826079;
        Tue, 15 Dec 2026 10:37:06 -0800 (PST)
X-Received: by 2002:a05:6102:a202:10b0:7db:177e:825f with SMTP id ada2fe7eead31-7dbcfe6501amr253320137.3.1797359825522;
        Tue, 15 Dec 2026 10:37:05 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm163347f8f.10.2026.12.15.10.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:37:04 -0800 (PST)
Date: Tue, 15 Dec 2026 20:37:02 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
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
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
Message-ID: <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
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
In-Reply-To: <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX5+bXhLcIxnl4
 vM6FT3wFXlvVEj77asfCkkGTJwMycWuHjUFbVA3nPQ3yBc4FuKqIlVwhwbpdUKyrS3KwkUt0uuV
 6sirmfWHfPtNP9MMlPNBrY6sEUYiU5s=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2188d3 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=tzBPL-TomHu0MZ3JZtIA:9 a=CjuIK1q_8ugA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: 9548CytnOvfQWsWsWXlVBJ24oBwAiv8S
X-Proofpoint-GUID: 9548CytnOvfQWsWsWXlVBJ24oBwAiv8S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX6KLXOqn2Q6AG
 wm34Dp535oaEF/E7mO2PWs3CBbLlpGhPdB509EjLgHQ2Z37GXj2tjABz5WiNG83uwsvW16NHFJt
 WMJJPNryNvGV7oQuJxgSHL9dw9dhU2yR6JNHECY1WJHyjHch0nd+pvITwxuIuIYorWw9nz4gEQR
 GE5qcCxbhxDUFepYzQF6EA8b9h8eqgtG8VQ6RF4CzRvWQ81ggvl6/CW4CxLoInUUud1PBhrHrXs
 wJgU9XSZHG9PZTEfao/yx0Q8lCthG28/9sq8yeIL62Da9XT2DAzyell9JOaxekU93wN0914qWlP
 TplB3xw3Hx3OIX7hIuhsIlFqsw1W1qFskrWrRq+bYQWvXpG9vSYbEM3kXDAUJz4zfbllY+iwwPR
 Z02hebi/Ol6PgoiXhw3VvcYAJB7LglMm9Ov8L+6OQodV1gMlOZAZBiswTpifDq9a+tnFMyURHbz
 DmSQMIT4zdgx5H8/U+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On 26-12-15 19:00:36, Akhil P Oommen wrote:
> From: Taniya Das <taniya.das@oss.qualcomm.com>
> 
> Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
> Kaanapali fallback compatible so the node is bound only by the
> Hawi-specific driver descriptor.
> 
> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

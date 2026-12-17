Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479782;
	b=u3k9igWXusFT44gdDIa7BZe6OA3aq88NEWTzykQBrUWC3m5cWsw1v2ILpCSNzHHt0EkC
	 OW4N6112JPFzYNL25fuxJCb8zcJkbx3VuHjtotV1/rn9ps2FguvTndmT+OrFQvJsYPBph
	 WYLFYzC54cdQZGu2/a2IxWD8QsKbiTDPycWZWPeMcPWJCG3a99eAQtlVGOVwkKRepek8y
	 FMiaxU1rUJUfD1PW2TDOUz2BxX/DoCq0pum58GaKqFNlId5+rCE4+tNh9W5vcm3zpiHtT
	 zML78Uwsciz6eAzlCe0bSpKHRV/zv0w0NFwdeZVAFqPN9TQ0Ub7yqDLEEd0oT2kjqkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479782;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Z79wkktouViRH/XF8Tu+73n+KMlEINptCvxfj/7xJA8=;
	b=Jage7wMcMPzOsHH3wSirPoiF5lW1tHwsWwGjOvHvFkYq/oixdJfrwu85SIls3p+joWba
	 a0gSdQ68SIKbDvGMoWw2ugK9L2SSuduw9hNej/dBa26zo2yagpe6iuOY+S3BK491YxEVv
	 Ta5ApVMXAKBCE/3GFCo9euek0AMEhtDF4K5AaxpabLzou6SEMr3/QKuwFmYmcxPbA4g+l
	 g129eisJnUJaL9byMMvnWGViw5lXo7r5JrP9J0ITQF7p0XmbMtwqa8KapKxCD3s9Yl8YT
	 cGCwpMrYDRRU/1XprVJeT5/Udd0KNi3n0yYqDRg3Sr/LzKSYkx5spsQYJchFuFJ/sTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cyzxWW39;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mf82ggY3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18883606A321
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18883606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cyzxWW39;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mf82ggY3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bAaD3529023
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Z79wkktouViRH/XF8Tu+73
	n+KMlEINptCvxfj/7xJA8=; b=cyzxWW39tM7W8qTFb+MadjS7/9Gc0IS4m3oSQL
	/rSdB48dQ/pbAvv38JvgvJXUrmBhuPHJjVs1Z8DiBx/v4iajHVDonJt0anyAMBEr
	AN7nA+1isY1JYooiCklWyk2eykCY2IeauK8LWHnr3LddAoo7Iy7v8NKUMtNps+jE
	GcFiIuBbeATxziGvGKMIR50YWRMbtqqqU6Nj0geeKVwTPa0HQ9C/E8qUIWbGmKtm
	Od9S00emmumUM8D7MmULiBAD/OnyyEx4NJuAjQHdnQVhEMx2SDSyjzWXfSH2Ltb7
	8vJ2ZOPFedrP6yHLvelu3n7YzGtau8y4VNlJr3eUO9YZ5d6A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h32hs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:21 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e052d513b9so243925b3a.2
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 19:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479781; x=1798084581; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z79wkktouViRH/XF8Tu+73n+KMlEINptCvxfj/7xJA8=;
        b=Mf82ggY3L806cscxxs0SkqkvxflSs6faaUsqmkm3m4M0qVL/FqDVmoBF79//bk1cDR
         xLY7N/RfVGlQdYEWlN2ECIZ27RzSQpDrjED9R+4IsgeAr0FPqkKgrVQpIvgKSyN6lQ6V
         vh3nzheE/144jMtTZ9eHLIpMfGZ7GxL7Y5jaEAtffddR5ulvAp/IhSwgZTBtXuanB7am
         bSzE8YD4ytN/gp4yUIKGsKiQa40rUum1JAyezru1/EPvy5k+7asbFprkq+POoko+9tdB
         L9xSrzdvbcBWL/nFtRu71v4Vckl6RJGBkxvBTK6Vix8vaXl13CSwFTXb7DMXpHBLaP91
         8biA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479781; x=1798084581;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z79wkktouViRH/XF8Tu+73n+KMlEINptCvxfj/7xJA8=;
        b=fTnWWVX5Yp/DqjD6ei0OrdwYpGV8rQtvEWxJjGVPLARglB2SZq8Xp2CkANswj0HZJq
         zKftFR2tnK+DNFxaOZSnO+EEfkJUg2SnJ3l4umUfR5YtoFr0V1WLcVGP0SBS2fPw3o+n
         MCK2ipsqtO61GD37lPuJm1FVBujJkz7pnW4hhu3iYoo2o3ceoFgVMqtA81NrNjngVgPk
         QalZVuORF1f2Fjd6w3LhbHPAZNFs5x6gnzhRwsn0J/CLqZ/sVxz0lC5Q0U96XZaKHkTl
         /UXF9iRTTVC4ZhIyNlHnQHm4s+b9qSpoDlSFORswNYbq9CtIAq8afDZTLVF2DfQ+Wtsb
         c7Kw==
X-Forwarded-Encrypted: i=1; AL+hErF3GIoIzTLY7BdsN3H+w5ZBblc6RxQTjPh7Pz1H1+YBX1xKe0DgtRQFILRwmyVR93Uc2YmcwEc03IE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs8Apkc5TghYGry1A8gXt1fHXOONzrQmbQSzS4yQHqKylyxq4c
	vXrR0SYe1niSzQCpa46ds8Fn/ONKCrzfrixRQkN6aV4z4ZLhJtyYCNNO4aVD/9gQ/AQ1hiT1CnD
	3HjU6Py1a/P1utipBYWsE+r4SnKep2VDq3mQZc/iRPOTpQgO/WNxc+zVXI4BpDcU=
X-Gm-Gg: AZFdTZe9dV5J1QI66kx3clRaJgnefqV+Vr4Tk/TBAQwzPBtdgTarquhCGe9MR4K5bbv
	5M9zN7rNGNnpxAKS4di9RKhynDAlfvpm82fGuSkTQuK/fiR2J4gluGG6AJqEuz1OeaOsIztIt2V
	LX3/PVrWfPd7EegpfR3HO3YNnbtCAacCtViACk+BvrkHaoyXXXO/Fb31EhOILszAW1iD1Q0tCKM
	R63XkBTxmlrORlqktEVoykYj65Xqk/gvhuz3cSk1qWHzc3x8G6C38I1rTKcIofC3HLK+p9ZHhQt
	PrTJIeQO6UBqxDJRADHmWk/Cxu/5XpWZvr4C1LrxCLcdxc9We8Y8Th/ZgV8GsiZNGBDXaoDafsx
	1hICD2M61OAhntIlc4aNntcAFpZGncRY4MFB9sXa1pPs05jzjnTEChpCnHKiXpPiPr5gCKclzvX
	eu4d4eNVJc
X-Received: by 2002:a05:6a00:2e25:b0:8e0:6d07:f113 with SMTP id d2e1a72fcca58-8f210eeb203mr364988b3a.56.1797479780507;
        Wed, 16 Dec 2026 19:56:20 -0800 (PST)
X-Received: by 2002:a05:6a00:2e25:b0:8e0:6d07:f113 with SMTP id d2e1a72fcca58-8f210eeb203mr364958b3a.56.1797479780003;
        Wed, 16 Dec 2026 19:56:20 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:19 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Subject: [PATCH 00/12] Add support for the clock controllers on Seca
Date: Thu, 17 Dec 2026 09:26:02 +0530
Message-Id: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFNdI2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3eLU5MT45Jz85OxiXSOjZEsLIwOTRDPLRCWgjoKi1LTMCrBp0bG
 1tQA3o9cpXQAAAA==
X-Change-ID: 20261214-seca_clocks-22c98204a69a
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX3BkQlmgGbXSR
 NmpByiyHGf5eZT8XNUQ799b0XHNGUfV2vBH9fxPZGhpIahO9i4k2eiWq0viCas2NdUydv+lpYlv
 VhI3vfjAblXcB8P44+PLM1qD/9J7hM8uC88dxgVQ33lvCsUJmrkNIIribzzixXYvxcf7QBCAIxC
 KdjEc06Mg6RTCLIaSidLcvik4g9Pqo/+XbOHtf8caqlzhc6a0r62DBWaRy0Yrbb8z33ZCmSp8do
 7gqbH10s9SYRzWcLd4gul/+Gy3e1V5LLjUsZ9ZKl6ASnu0IoxC26+iODFwX4R+0coZ8kNOvSKZp
 /YAA0C9bgJWe8CP0pGJAdYLx+4cGl2n7Rpt8b6EX+R02MZjStc6zDleIrpvdREEeTITdKfrkyxl
 PHjzIkzBjoNKHBLKzcAhU2WBYQA+EHU2VFm61nHTA3YxbvveZWQEILloCi+FuyiIwwuyGmuGwbt
 A/rulu3+1qp7IJVSk6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX4U9y0sGTbbaU
 ny1oKH68mXMskWPbk+YFfg7aPFF7Sdy/hFO3cZjkZWHhEpahQzG52oEV47BfUX8xyJRS3uhg5H0
 Sv9Rek6hgqh9Gu15pCXv2s1u9jdI5wk=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b235d65 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=_lMsuQ49BlvBWuxhxV4A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: 1g0rRjMlugjorHttr2MI5Lxsj2Pr2mNY
X-Proofpoint-GUID: 1g0rRjMlugjorHttr2MI5Lxsj2Pr2mNY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

Add support for the clock controllers on the Qualcomm Seca SoC.

This series adds the DisplayPort RX, display, graphics (GPU and GX power
domain), video and camera clock controllers for the Qualcomm Seca
platform.

The Seca clock controllers are largely compatible with the existing
Qualcomm families: the DisplayPort RX and display controllers reuse the
Nord drivers, while the GPU, GX power domain and video controllers reuse
the Glymur/Kaanapali drivers by adding the Seca compatible and patching
the few differing data fields at probe. The camera clock controller is
added as a new driver.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
Taniya Das (12):
      dt-bindings: clock: qcom: nord: Add Seca DPRX support
      clk: qcom: dprxcc: Add support for Seca DPRX
      dt-bindings: clock: qcom: Add Seca display clock controllers
      clk: qcom: dispcc0/1-nord: Add support for Seca
      dt-bindings: clock: qcom: Add Seca graphics clock controller
      clk: qcom: gpucc-glymur: Add support for Seca
      dt-bindings: clock: qcom: Add Seca graphics GX power domain controller
      clk: qcom: gxclkctl-kaanapali: Add support for Seca
      dt-bindings: clock: qcom: Add Seca video clock controller
      clk: qcom: videocc-glymur: Add support for Seca
      dt-bindings: clock: qcom: Add Seca camera clock controller
      clk: qcom: camcc-seca: Add Seca camera clock controller

 .../bindings/clock/qcom,kaanapali-gxclkctl.yaml    |    1 +
 .../bindings/clock/qcom,nord-dprxcc.yaml           |    5 +-
 .../bindings/clock/qcom,sm8450-camcc.yaml          |    2 +
 .../bindings/clock/qcom,sm8450-gpucc.yaml          |    1 +
 .../bindings/clock/qcom,sm8450-videocc.yaml        |    2 +
 .../bindings/clock/qcom,sm8550-dispcc.yaml         |    2 +
 drivers/clk/qcom/Kconfig                           |   19 +-
 drivers/clk/qcom/Makefile                          |    1 +
 drivers/clk/qcom/camcc-seca.c                      | 2595 ++++++++++++++++++++
 drivers/clk/qcom/dispcc0-nord.c                    |    1 +
 drivers/clk/qcom/dispcc1-nord.c                    |    1 +
 drivers/clk/qcom/dprxcc0-nord.c                    |    1 +
 drivers/clk/qcom/gpucc-glymur.c                    |   47 +
 drivers/clk/qcom/gxclkctl-kaanapali.c              |    1 +
 drivers/clk/qcom/videocc-glymur.c                  |   60 +-
 include/dt-bindings/clock/qcom,glymur-videocc.h    |    1 +
 include/dt-bindings/clock/qcom,seca-camcc.h        |  149 ++
 17 files changed, 2883 insertions(+), 6 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-seca_clocks-22c98204a69a

Best regards,
-- 
Taniya Das <taniya.das@oss.qualcomm.com>


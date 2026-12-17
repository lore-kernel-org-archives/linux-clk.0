Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479842;
	b=UxeIk2jaC3cqN6Awu4tp4WIjcrsCVTOOsoFtAsEmv85p99RtYQL2C0dq2e1J8RWe6HXc
	 EuD3tKZB1saFqtMso7SNRwMukzZheITyaZGusDa5E9bNPKQNzkKTDHZFH78mY1lHZLs/I
	 36II29RsS+pFUG1Q0NP/HyT4tHQ6a2v1O8ck6RYtD711JYpMsyr9CKt8w05jJ3gGH8E0m
	 khswYNrVNtYFHOSfG4W2Hs2tFA1HaV+xUdh6UUTSa68N3bNhXgdXx8MNZsgGtYG02eiIp
	 eult8gizsSDVZGCycRyVi9gdn9OarAgI8A4HWFr7FrV540DZAOW8ciS24BWUuIS3y9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WJnEWM/XeZzi28zIWBIggRMu03inpxtyiz3DDgBktFE=;
	b=i4iPNyRVXzfpM8Kz9OuylonlXqEfWpEf+WKw0uROYiUjCshTsAW+9/I89G5H6Jhwne8Y
	 +nsT7wusuzj+f7u2UPuiWTScVm8ymHoENjOcE+jAqUEXldrJRBywfTXepPvX34G5mLL+F
	 GARD8k0yPlIqsRJeNPOAScKPQkMPmIX2CHaY8vnAd+XNMg5rg2n1SLwcCZQPADNub40tw
	 1l+81qyYpuudy9CjwgmKsiLScHlABPD0+VVyh07GOb9+W0Wm3L0w0uMSA+i3FZdUq0GPC
	 7FPNm7m3x3ZUvf6QPhERk13yREK7EfYzs3SV2o98HFmDvLVNcMgEOLneda+4K0Tv85Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQRgjYsT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHr6q9uT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B964F606A322
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B964F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQRgjYsT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHr6q9uT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bHWk4158240
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:57:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WJnEWM/XeZzi28zIWBIggRMu03inpxtyiz3DDgBktFE=; b=QQRgjYsTzG8Nd+5/
	HazWcT6ea2rxsjys/x+qvkJGaU6gqixrCTJu9ZIxUoDqkVIm6rENHWfQVXbOeqol
	xr9OeO8bz2otbBjMbGUtS/Lk447bo46VAVKaDaPxYszcSlBdZSVb0o5wl9fg0B65
	lxgev9Yv2WC86CfkdGi3B5ZMeWqD/8cQC47faOxR8I9nde05iYh5DKmwLbfvPu3z
	BH4llHOuZQLzAJXxQtViI77P5E9dm0/Nlj2CW8hA4dmGsun+JdsvLHrqkj1SzzIu
	4EqzhlEgeMnJDFo2Z1Hl456UhDKiRi4cP0aP5pMii4vNOOXL9L7/2YnDKLKaOPVu
	/xD+4g==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn1q8v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:57:21 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd65070d3feso203093a12.0
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 19:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479840; x=1798084640; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WJnEWM/XeZzi28zIWBIggRMu03inpxtyiz3DDgBktFE=;
        b=QHr6q9uTzKzcTFdxBB+MM/twFNJ9nahE8TTRGiKQE4WYItXwF+LsYMJGIhhIMLiIK/
         Bd8qZPdLQmoMSqS0woDbp6phVb+2vyliw+/JfW9BCvfHmdmM5xVqiiKHEHYQoEthB3TE
         b6GaFgBkaIX9CzWWN9NE6/KEKMhzvDRPFbsvHlLUJwUYQfz/VR+gkBq/Z4ScFoJUBezJ
         aC12FZDud9y1r+Ghh7xid6c+Pw2hrXqq5DNNiq+lQNu775XeFi7m+12zP8HP6onokK/1
         O76dkkgg6juM0N0SpxUGkHm9gGr7g8c3HOYu0xPKC/5Tplthsk9tiHkeGHeJxm73O8yU
         81oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479840; x=1798084640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WJnEWM/XeZzi28zIWBIggRMu03inpxtyiz3DDgBktFE=;
        b=uF7d3mZTurnocHm41BM7eDI8Dn8nTcyz7UNZZKtjfB11ZYHNh/xJ10VfszB+fkrQyY
         4473A6LNgg1SzOZcC2gC3DKWkv2OkUCkwxKcg2KGccGjEe6YwsCAOsJ5TtTmaxoiLqFB
         CVaITq7hT6z54OOy19CPmwX6H/ouHujgWYF3k8pmMNNs6H4AomncEM/+pTUCDbIiJU7V
         dUc6M9Mdu8iSHOqLTxXMpBj2yrIw7st5x/SBX+vFjIwW5XfB04YxsG+EcrtMRPVAEeAu
         fg+FG8njFhvra5nX4qHLKvNxSLxzokyhzxPTbIs3Rb50tBexZieAmIXdprNHfVVuHMTt
         iCTw==
X-Forwarded-Encrypted: i=1; AL+hErHISPX6yBSZO9kFm4pAJyXglbNeUq6Zk15PY6O7NxD2CFfCnVfTe0B2W+Y8jEa2oETi2nOYwSRnV1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFK2u0ZfKVXAsPj2IrJsOQSjMPOHiba1qu8PYp/csbAOqij48Tn
	SC8UWu8Q2dUs4PMWB/QHVpq8D5P86gv7t8FisCP5JCC2Y0DC3hj+sxIse+8TxPMBCNAbqJwIqb7
	XgMcgoJPcWGYIeLrMpfrJvOw2xUczB/dyUb6RYoFfbXH09EqANwO3aCAj8fuBDnc=
X-Gm-Gg: AZFdTZcsRzA1LC3LUcQ7v4oVnv5OP/KnZLnfvLkH7bYkA1TvCljRXhsTsCKp97UCQHC
	fd5lAkkJdGlYMfTcvPINhKv/JjgPc9swnX3JSSY/6ag9sRBTHYsfW/2DMfxmECeJv608rg6hjOu
	Qm4ywGpvsoz+BLAjh3q+66KclbRigrSdWIc8os8I0o2s+PEIhcIlOH1qayBjr7w0xd0xGtlu6zn
	P/RCy+ojLJlgIvFagyGzR3167p06lm3XoioXymNC+60D9p89WqcQlPoDVrq61Nl1lNwRmca+iP8
	ot0OKErP3kG+oRWljE28XTARG4aoDVCZXoE8bDys9QWF63Y3bnyfnrtF9PrFpzKOm0OAdjAIDBg
	PykxZeDIoj1fwbSy8X8uWBrxZXEH0tAAsh1ykxRaA5hbAFuQ4Nu38buQ0Ns3wO5saQFcWhPqAsf
	vHbfu6IW+9
X-Received: by 2002:a17:90b:3b43:b0:3b9:55ca:d7e1 with SMTP id 98e67ed59e1d1-3b95e2e2ddfmr1257472a91.5.1797479840187;
        Wed, 16 Dec 2026 19:57:20 -0800 (PST)
X-Received: by 2002:a17:90b:3b43:b0:3b9:55ca:d7e1 with SMTP id 98e67ed59e1d1-3b95e2e2ddfmr1257434a91.5.1797479839466;
        Wed, 16 Dec 2026 19:57:19 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.57.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:57:19 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:12 +0530
Subject: [PATCH 10/12] clk: qcom: videocc-glymur: Add support for Seca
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
Message-Id: <20261217-seca_clocks-v1-10-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: Lfs0tjWpkcQI3BShSXDc8MXHPXsqc8GU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX5IxNjH5LPq5E
 RzHWTaOoKGcC4MqbAwphQeEjhBZy6kZzJufB28N9+OJPAiak5obwUuXz/p+WwwE2Z5E/ehXpKzP
 ZShymnDztY6QR3s265kUW8dVhDOYTLjnF1F/d+py9zmlnwm+SBz+yhP8qJcMLRB/7ILX3T3u090
 XeR1KetuuiOS2Q7i8IC/daQlY8QTN6wPWHk3o5OF3+LRLIaYX7kaQwabvyxyKIZDS+QQa+fiDGv
 QsR5ho2I6aTW80pBX1P469jsbbHNLktzT0sP+qPBcXqM61njwotiRJjK8zJoEL/Lti9XyywqmT3
 wuDJ+bt5sv4BaEMQBpnvNsmXCAefTa42TIKGPOh3X00s6ETXqiQkbWqy4YaEIn6OpFILk/nUMw6
 uU+mGK5o255wL0m+429wljr8YvudLTOxAqm9BWQwcPz6SaiZJioqt8Z7K9BuMZAXYWwxcUE90DF
 FUMSyaJJgOFsAvsvMXw==
X-Proofpoint-GUID: Lfs0tjWpkcQI3BShSXDc8MXHPXsqc8GU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX2OjQpFp1uEGd
 WcqM6zL950jUsH5mFX/Zsiqx1jqQBh/K67h96tRr08qKJv9nxVmE6HTRQxHMV26Ib/W9pZxyDVJ
 E8S15JMyTErLhaVswY5ZubKrws0/Fh0=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b235da1 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=1Zvk9ZobB5JXWrxP0pQA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

The Qualcomm video clock controller on Seca shares the Glymur video clock
controller register layout but drops the MVS1 path and drives PLL0 as a
Lucid OLE PLL. Reuse the Glymur driver and apply the Seca differences at
probe time, selecting a dedicated descriptor.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/clk/qcom/Kconfig          | 11 -------
 drivers/clk/qcom/videocc-glymur.c | 60 ++++++++++++++++++++++++++++++++++++++-
 2 files changed, 59 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
index b728ade0e3edbd65feb42d9c7bdc6a58dabd8c60..0db68115a9ff45f4818be10693f5d53a71363ffb 100644
--- a/drivers/clk/qcom/Kconfig
+++ b/drivers/clk/qcom/Kconfig
@@ -363,17 +363,6 @@ config CLK_SECA_TCSRCC
 	  eUSB2 PHYs and votes the QREF supplies of each path.
 	  Say Y or M if you want to use any of these PHYs.
 
-config CLK_SECA_VIDEOCC
-	tristate "Seca VIDEO Clock Controller"
-	depends on ARM64 || COMPILE_TEST
-	select CLK_GLYMUR_VIDEOCC
-	default m if ARCH_QCOM
-	help
-	  Support for the video clock controller on Qualcomm Seca
-	  devices.
-	  Say Y if you want to support video devices and functionality such as
-	  video encode/decode.
-
 config CLK_SHIKRA_GCC
 	tristate "Shikra Global Clock Controller"
 	depends on ARM64 || COMPILE_TEST
diff --git a/drivers/clk/qcom/videocc-glymur.c b/drivers/clk/qcom/videocc-glymur.c
index 2776140de3555d27b388d4235d0530523b8f8590..eecdef657ff9a86dafe93a6989fbd95e0661b929 100644
--- a/drivers/clk/qcom/videocc-glymur.c
+++ b/drivers/clk/qcom/videocc-glymur.c
@@ -534,16 +534,71 @@ static const struct qcom_cc_desc video_cc_glymur_desc = {
 	.driver_data = &video_cc_glymur_driver_data,
 };
 
+/* Seca drops the MVS1 path, so it uses a dedicated clock array and descriptor. */
+static struct clk_regmap *video_cc_seca_clocks[] = {
+	[VIDEO_CC_AHB_CLK_SRC] = &video_cc_ahb_clk_src.clkr,
+	[VIDEO_CC_MVS0_CLK] = &video_cc_mvs0_clk.clkr,
+	[VIDEO_CC_MVS0_CLK_SRC] = &video_cc_mvs0_clk_src.clkr,
+	[VIDEO_CC_MVS0_DIV_CLK_SRC] = &video_cc_mvs0_div_clk_src.clkr,
+	[VIDEO_CC_MVS0_FREERUN_CLK] = &video_cc_mvs0_freerun_clk.clkr,
+	[VIDEO_CC_MVS0_SHIFT_CLK] = &video_cc_mvs0_shift_clk.clkr,
+	[VIDEO_CC_MVS0C_CLK] = &video_cc_mvs0c_clk.clkr,
+	[VIDEO_CC_MVS0C_DIV2_DIV_CLK_SRC] = &video_cc_mvs0c_div2_div_clk_src.clkr,
+	[VIDEO_CC_MVS0C_FREERUN_CLK] = &video_cc_mvs0c_freerun_clk.clkr,
+	[VIDEO_CC_MVS0C_SHIFT_CLK] = &video_cc_mvs0c_shift_clk.clkr,
+	[VIDEO_CC_PLL0] = &video_cc_pll0.clkr,
+	[VIDEO_CC_SLEEP_CLK_SRC] = &video_cc_sleep_clk_src.clkr,
+	[VIDEO_CC_XO_CLK_SRC] = &video_cc_xo_clk_src.clkr,
+};
+
+static struct gdsc *video_cc_seca_gdscs[] = {
+	[VIDEO_CC_MVS0_GDSC] = &video_cc_mvs0_gdsc,
+	[VIDEO_CC_MVS0C_GDSC] = &video_cc_mvs0c_gdsc,
+};
+
+static const struct qcom_reset_map video_cc_seca_resets[] = {
+	[VIDEO_CC_INTERFACE_BCR] = { 0x80dc },
+	[VIDEO_CC_MVS0_BCR] = { 0x8064 },
+	[VIDEO_CC_MVS0C_CLK_ARES] = { 0x804c, 2 },
+	[VIDEO_CC_MVS0C_FREERUN_CLK_ARES] = { 0x805c, 2 },
+	[VIDEO_CC_MVS0C_BCR] = { 0x8030 },
+	[VIDEO_CC_MVS0_FREERUN_CLK_ARES] = { 0x808c, 2 },
+};
+
+static const struct regmap_config video_cc_seca_regmap_config = {
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.max_register = 0xa060,
+	.fast_io = true,
+};
+
+static const struct qcom_cc_desc video_cc_seca_desc = {
+	.config = &video_cc_seca_regmap_config,
+	.clks = video_cc_seca_clocks,
+	.num_clks = ARRAY_SIZE(video_cc_seca_clocks),
+	.resets = video_cc_seca_resets,
+	.num_resets = ARRAY_SIZE(video_cc_seca_resets),
+	.gdscs = video_cc_seca_gdscs,
+	.num_gdscs = ARRAY_SIZE(video_cc_seca_gdscs),
+	.use_rpm = true,
+	.driver_data = &video_cc_glymur_driver_data,
+};
+
 static const struct of_device_id video_cc_glymur_match_table[] = {
 	{ .compatible = "qcom,glymur-videocc" },
 	{ .compatible = "qcom,nord-videocc" },
+	{ .compatible = "qcom,seca-videocc" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, video_cc_glymur_match_table);
 
 static int video_cc_glymur_probe(struct platform_device *pdev)
 {
-	if (of_device_is_compatible(pdev->dev.of_node, "qcom,nord-videocc")) {
+	struct device_node *np = pdev->dev.of_node;
+
+	if (of_device_is_compatible(np, "qcom,nord-videocc") ||
+	    of_device_is_compatible(np, "qcom,seca-videocc")) {
 		video_cc_pll0.vco_table = lucid_ole_vco;
 		video_cc_pll0.num_vco = ARRAY_SIZE(lucid_ole_vco);
 		video_cc_pll0.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_LUCID_OLE];
@@ -552,6 +607,9 @@ static int video_cc_glymur_probe(struct platform_device *pdev)
 		video_cc_mvs0_clk_src.freq_tbl = ftbl_video_cc_mvs0_clk_src_nord;
 	}
 
+	if (of_device_is_compatible(np, "qcom,seca-videocc"))
+		return qcom_cc_probe(pdev, &video_cc_seca_desc);
+
 	return qcom_cc_probe(pdev, &video_cc_glymur_desc);
 }
 

-- 
2.34.1


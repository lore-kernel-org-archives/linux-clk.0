Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479818;
	b=3o42LW/fuSAve2LhqDnqGe05ExDbxOy4rK5kooG7YNqytWgetitb0zOxwWBZ1nL2hiEo
	 pAEglj9ypmAZyCLuscpJu3jBnmJaNjiLCURvJSpvrN+WyG0988wwRSYcYYiLDfJHxaPzn
	 ZTGJwqwTW8XDpJ8pD8NsXBEWWCYdBEeRzvo3YrJo47QjfbVJqn8ShVDquYKM/QmFcI4oy
	 6VMxG1qa77MtYh02FRXTUn/xdfzLr/h/CZYOTxjWCiR/AGBL+4Z63Ek2r3wjKXigs76U0
	 Zt2i7QmU/h3s2OUAhZ+AJDfQtniPnObRr7YEhiJ1xa2r8L3rezymoozY6Md5pZSXi5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pRMb8BqUpkAxJ82g0TwjqN3RFvR/gS3ZyvbcJgc+E6U=;
	b=qNViw88FGjd1pRXfxrPdYaC9f+is0EjvJ967TYBn1sJGx4ExNytZ6i4VQfJh3gC/EUAR
	 Q72s2vJQiKqrt8Ycr6PdYTl5zCLDZpuv+/R8Uu+O5Lr0gAhoF47ilo2a4Cl6gGwHxmPgZ
	 mXWtui+hGC5Z7ByRkJ9efvYJ1RVGsL4jyGyhJPGuU2O4N93zm6nCOqEb3Y74SmCD8fa9s
	 LB/Q+qnwUkVr5LKq9CgV8NSi03PxRFDHLYpHrWvBjnRiBJT/cKzTiwpw8YS14LAZXkUni
	 9BHQ67VomEl1/Hqe/H6BYwQL1SPW4gMUVSKe5OPajZxGN1+Y5Cm1GpLjx4VilD5b2Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lceiHkCd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oo7OKFG6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A68606A31D
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lceiHkCd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oo7OKFG6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3avB41317709
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pRMb8BqUpkAxJ82g0TwjqN3RFvR/gS3ZyvbcJgc+E6U=; b=lceiHkCdcw7NuDjh
	wrUSlqVqvi/cFDKp4kEpfNkCOBHzQOhEjxBNIw3fSn0wKtQN5qE7Lc7lgbo2QLQ+
	L9/t+0Ld2bi/sC5vRCwJFYBypANVMy1gYFiYLTVvhSvwMGOqYt7yKWzH/ugnid5Y
	pcPL6JlSC5fbRojieryOXtRNnNgnbqWgTqXccp3A/fcJzsPzG5M9ARekKGVoX+Mq
	E5tB/QkSrs5FO4qIgHIIDCa3IREfQ6HKLrdmPl7tso4iHzhPDe3emM9wOxtFKmzs
	Itv7aaxkTGM099pN+5wCLCAuLQlh4Ni+/6BCEC3UlpY+0yPpiw9D+f/PKpygesw+
	hod0SA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cgqj4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:56:56 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0bd3dbdd1so198195b3a.3
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 19:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479816; x=1798084616; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pRMb8BqUpkAxJ82g0TwjqN3RFvR/gS3ZyvbcJgc+E6U=;
        b=Oo7OKFG6IJ/PLKpAW3TPDnezeY5+p5dnlvQc6twrSXL/0q5UViZgRuriV/iMa1I4Sp
         Ewhz4a03VyvytXMZgJIfdP0DQ67UCUT/YSKJW9MMwG7hTIUTJAPGvrr1zpQAXX3jB62c
         hu8n//LPEkL7sGBo5fk8u5leJeVnpCD0Swl8qKv8Yn10sq1O9TOb83du1qPk4kwtr8JC
         dLlnx/TOahKzIzIuZLlV7mhKVTilKhJr5qqp8iSBAIY4WFtB9OaIjLTMzrdqDEgWBXS1
         mfQ7WA1HdUYxj8C5EoAUyXjRFMI5EfjRnXpXO1YF3MdbxH0RsfM4Y+0hFkPgygvlQn9T
         AXKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479816; x=1798084616;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pRMb8BqUpkAxJ82g0TwjqN3RFvR/gS3ZyvbcJgc+E6U=;
        b=vRCSmrpoSOwh4R5mwq97zMKeV8J+y8CA/Judy0Y3KfFPwciVEpHRBjlr1Cb50Uj62Y
         09DnSUT/aXXAHUG+VDxZOa36s9w8phMzgsF1/dy5+xsHtbxlrjbZi+G4OIu2lBG3E2cm
         YQrZBPPlrxp8V0gcnECvC7jEtY8AzjhtmcKmVLNfjLBYaU0cyRWRMFM9OzMk4GCJ0bgn
         9hfDC182I/1jXiSf7d83f00FdpJfFbYUfafnacRWunZos5vVe18Dx1vBo3YBVWNj0/vG
         9C7FVkKXsBFl57L1j25etVLSGuTIRcToUOpxIWe9noXl08lbMFXPebccEooEEYVL0TRK
         1kfw==
X-Forwarded-Encrypted: i=1; AL+hErHSywUQucTvP0KtjwuQYgBv0u5A7pVy38XcHkEfVkadBCN+5VgWr6suNo95jsgfbF1yBGu5wOAo/rg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHadC1l1gVZB6aK9/2TJqm8Hy7jkihnogS16L07blD2MpFJ72m
	3IjvmHaEcsyEgQrVImEK0y57aIQXZo1MokIunyDJ4RkvLygVx9LSg1BjxIKV2WGie6G8epjmT7v
	POwcaUtkPEyetkA4CYD045R9xNnsYRLglWfhfQe9F/9BF4vYlmY1Izkn0lzATiM0=
X-Gm-Gg: AZFdTZewgipQVszO2zZ+xVUqtok5Xr43oEUZTgZs94y8LrzlDBoUjeHU3td8bfCTBeg
	pMOyAtuLqoIvnCYRmr0tzTuFHlM4ePn02EvqdlG6qC+o2BOONFmhnFofK5D+Kaeo5II5oz1Hk2R
	gB69fFbPCtL+0iX6VE2IRKB+C4HZpdJSkH1SKUHkv6uHyRSxvlOJOK1EOrcWRDvZHhlvVtsbpYz
	/Y/YsKSVVNm9eWOJ3/t312lu4dM5nvlQedwsuQAroGluFYIVancp/TqybTLP1cQkW6BauqEFXWa
	ERGFkKtxHzdHBE1m9Ll3q7HgqjMrTIyBk414ONTPlibw1vvHf6oMrNG6ppstheF76Grykk5Wyay
	pPTl6m3GN/DFqr5fRFEqXyWjWg0naXEVQjkWq4/dLD0HYc5RIDEGE7RQ4zfAaHeuRtNisQuMRqq
	NR63finabK
X-Received: by 2002:a05:6a00:23c4:b0:8e1:ee85:22e3 with SMTP id d2e1a72fcca58-8f210638615mr372381b3a.44.1797479816208;
        Wed, 16 Dec 2026 19:56:56 -0800 (PST)
X-Received: by 2002:a05:6a00:23c4:b0:8e1:ee85:22e3 with SMTP id d2e1a72fcca58-8f210638615mr372356b3a.44.1797479815724;
        Wed, 16 Dec 2026 19:56:55 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:55 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:08 +0530
Subject: [PATCH 06/12] clk: qcom: gpucc-glymur: Add support for Seca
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
Message-Id: <20261217-seca_clocks-v1-6-9ecfc2684fc9@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX2KOqXMj1UKjW
 KAraY65PrDoUEJBFU6hOJ2olGjkcjshu09mbhlSSUKzJLX6gDj1oe8qxrcH5Big/IT/KiSR5VSz
 X4D9mpcHDEhEpyq8Q5C4biSkwdWy+X8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX2GL5+SirgTH4
 G48G8ASQyxFzu6ou5KWReppek+CYYPNzWgMI1sVOHuRB9tTZUHmuy8tX9i1KwIxaFGtCHmoZMMB
 KtPhFJmeMQWr6JsLxfssfANq4Ogdp6+NeJPIBuBGgnOi7bi3UB4ECo7nFYpWcDvlb1SN7URWUpU
 C8l8FLz5piZZ374waw/LkN+wA1EoRt8uA6rHIpIThaJYnFGj8hMo1BtDBCZFwpHrMrjHZQbPZ+B
 5fcdy/XqXmt96gP7Jt7DniZ7lAMDgd+0B5t8x8ACbb09bb8svENc1WfaZazMRQxC0tYRGCWJ6vy
 o3DVft7zxeJsl/6JWmdY7cXyO/+GPP7qVxHK/teQX8PTbCFZzHRasLLPyqURHuQnSkU1wLjKwlr
 IX4SdAxYZJUbVZHaKpTsnM5wTN0V8kWnHp53aZ8ygGNg+JSwQfoZFH00Tf8P5qApdquzaDGdmmX
 a7AtxfPy0R0voGzmkvA==
X-Proofpoint-ORIG-GUID: nH4m2BYYeuJ4rT_l9UwCk3WhB2aLl2iT
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b235d88 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=xCqXGAKYBxlD5hM5eicA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: nH4m2BYYeuJ4rT_l9UwCk3WhB2aLl2iT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

The graphics clock controller on the Qualcomm Seca SoC is register and
topology compatible with the Glymur graphics clock controller, differing
only in the GPU_CC PLL (a Lucid OLE PLL running at 1050 MHz) and the GMU
and HUB RCG frequency plans. Teach the Glymur driver to also drive it,
applying these differences at probe time based on the compatible string.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/clk/qcom/Kconfig        | 11 ++++++++++
 drivers/clk/qcom/gpucc-glymur.c | 47 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 58 insertions(+)

diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
index 0db68115a9ff45f4818be10693f5d53a71363ffb..b728ade0e3edbd65feb42d9c7bdc6a58dabd8c60 100644
--- a/drivers/clk/qcom/Kconfig
+++ b/drivers/clk/qcom/Kconfig
@@ -363,6 +363,17 @@ config CLK_SECA_TCSRCC
 	  eUSB2 PHYs and votes the QREF supplies of each path.
 	  Say Y or M if you want to use any of these PHYs.
 
+config CLK_SECA_VIDEOCC
+	tristate "Seca VIDEO Clock Controller"
+	depends on ARM64 || COMPILE_TEST
+	select CLK_GLYMUR_VIDEOCC
+	default m if ARCH_QCOM
+	help
+	  Support for the video clock controller on Qualcomm Seca
+	  devices.
+	  Say Y if you want to support video devices and functionality such as
+	  video encode/decode.
+
 config CLK_SHIKRA_GCC
 	tristate "Shikra Global Clock Controller"
 	depends on ARM64 || COMPILE_TEST
diff --git a/drivers/clk/qcom/gpucc-glymur.c b/drivers/clk/qcom/gpucc-glymur.c
index cac51de20b2950733d6d48ceb14e60d6181665ab..de44626266a7fd3d72c8e7153222da92a4e519b7 100644
--- a/drivers/clk/qcom/gpucc-glymur.c
+++ b/drivers/clk/qcom/gpucc-glymur.c
@@ -592,14 +592,61 @@ static const struct qcom_cc_desc gpu_cc_glymur_desc = {
 	.driver_data = &gpu_cc_glymur_driver_data,
 };
 
+static const struct pll_vco lucid_ole_vco[] = {
+	{ 249600000, 2300000000, 0 },
+};
+
+/* 1050.0 MHz Configuration */
+static const struct alpha_pll_config gpu_cc_pll0_seca_config = {
+	.l = 0x36,
+	.alpha = 0xb000,
+	.config_ctl_val = 0x20485699,
+	.config_ctl_hi_val = 0x00182261,
+	.config_ctl_hi1_val = 0x82aa299c,
+	.test_ctl_val = 0x00000000,
+	.test_ctl_hi_val = 0x00000003,
+	.test_ctl_hi1_val = 0x00009000,
+	.test_ctl_hi2_val = 0x00000034,
+	.user_ctl_val = 0x00000400,
+	.user_ctl_hi_val = 0x00400005,
+};
+
+static const struct freq_tbl ftbl_gpu_cc_gmu_clk_src_seca[] = {
+	F(19200000, P_BI_TCXO, 1, 0, 0),
+	F(525000000, P_GPU_CC_PLL0_OUT_EVEN, 1, 0, 0),
+	F(625000000, P_GPU_CC_PLL0_OUT_EVEN, 1, 0, 0),
+	F(750000000, P_GPU_CC_PLL0_OUT_EVEN, 1, 0, 0),
+	{ }
+};
+
+static const struct freq_tbl ftbl_gpu_cc_hub_clk_src_seca[] = {
+	F(300000000, P_GPLL0_OUT_MAIN, 2, 0, 0),
+	F(400000000, P_GPLL0_OUT_MAIN, 1.5, 0, 0),
+	{ }
+};
+
 static const struct of_device_id gpu_cc_glymur_match_table[] = {
 	{ .compatible = "qcom,glymur-gpucc" },
+	{ .compatible = "qcom,seca-gpucc" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, gpu_cc_glymur_match_table);
 
 static int gpu_cc_glymur_probe(struct platform_device *pdev)
 {
+	if (of_device_is_compatible(pdev->dev.of_node, "qcom,seca-gpucc")) {
+		/* Seca drives PLL0 as a Lucid OLE PLL */
+		gpu_cc_pll0.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_LUCID_OLE];
+		gpu_cc_pll0.config = &gpu_cc_pll0_seca_config;
+		gpu_cc_pll0.vco_table = lucid_ole_vco;
+		gpu_cc_pll0.num_vco = ARRAY_SIZE(lucid_ole_vco);
+		gpu_cc_pll0_out_even.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_LUCID_OLE];
+
+		/* Seca uses SoC-specific GMU and HUB frequency plans */
+		gpu_cc_gmu_clk_src.freq_tbl = ftbl_gpu_cc_gmu_clk_src_seca;
+		gpu_cc_hub_clk_src.freq_tbl = ftbl_gpu_cc_hub_clk_src_seca;
+	}
+
 	return qcom_cc_probe(pdev, &gpu_cc_glymur_desc);
 }
 

-- 
2.34.1


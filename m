Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479847;
	b=A4XKUzd9Y/i4Cp/9HDlxgQYqWKiSfRHNHg0bjCZbyR2RG3okKjsv1p2eMT1WwqdcapeG
	 eY54XelaoEuP8ZhFiSpgiK+Ou+KDJPMoKixpnzB3zrB3GI0sekqtpWYTHJbG1CZqMHYfe
	 yR71z0PdDI+P2KmBjngPGaolWODvTyBftTCy0nK9rQrpj/O05yGhR7eEzllbVgdXunP9u
	 /OY0N+CfkN3B/6oTumo7sPsvbREMIcg+zPrCqTyTY0gRAccGk0CRah44Lxis905yOHX74
	 iBrlt8FvaBrLnm2iP3L4vEiLmFbwlc8v+uVYEjxWpibGKe01nRXCFEqeiBbH++SZqIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FXCbHsyMSBG6j7qaa9DVIn6oROF+L7O8YmndRC4QJ+I=;
	b=JoipAK04t0lZuQfRUL3sofYUfBJ3Q9eHhBsy7Y0JUBhCHWCTORSxf1Nt9NnjNsjc4BMZ
	 HNFOgGH7gdZzWtg58hC2yd5RMVaQpQc5sjcDTp9xvxykCCiKJF3xritCVLPbva9PpnCUL
	 gcxdoE6f7bAvU8Q1LLAAaScOXyU4l9j1B08EhPH/sHKobo/qp6HYLpwPijOmMLQy9jrLb
	 zznlCpJS0otDWE0DsIsJ2L5y+0QYeU805oqaCc1PL7HEqp2d4xMoa8grjKCprzExVifWw
	 Yrcm+T1LeJriO+T60uX2mUtzCiaUyoV6bSV4VZwAuiLXaklYy141GjyXSdr8VDd/pdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jCvgT83c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XpK4u02J;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70304606A320
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70304606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jCvgT83c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XpK4u02J
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bAMf3529034
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:57:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FXCbHsyMSBG6j7qaa9DVIn6oROF+L7O8YmndRC4QJ+I=; b=jCvgT83cWWRoMV7D
	YovmjJdOSKIOenhcISFIUNno60q8tyqYTymjyLeayxCUsIKLNFSCYb40JSmASWo+
	SLnQlIcEjY17fizRyUaHKdZLHJ5RQYpmy3KIXj0pqBHsCNrvA7dZf5dVRodnw8aH
	KWzaKGBCVKq9z7iy4poaPM+iA3UmA+S6vfKymhMzjlzI/ubSH8PqRM+USHELhhzJ
	N5weupytbpUtgaj+WbFLoPdZJisc1xilmRcRCBmIEP2LQqP2rNTNjvRSeBWVmyR3
	/P4wtmPdDA5sZ4lR5QsesUAgVat7R/oKyldOyFt5y8/n9NMaE4p15nvkWT8ESOnd
	iloKjg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h32p6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:57:26 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so365997b3a.2
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 19:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479846; x=1798084646; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FXCbHsyMSBG6j7qaa9DVIn6oROF+L7O8YmndRC4QJ+I=;
        b=XpK4u02JX98aMafqWf+DCmSKHpk1LYb4IL5G+nxAy2LJU5mhjM/Nmhdd2Jvioi+31c
         PQZKSrEc99yLua6xxZkv3Vbxoa/aSxTUyxCBQqYW56YaPW8dL47iL4xW2MrkNUg40U6Z
         0E23R1AWAmNazcqQHrhG+a+XqTiRv7oA2hzVqh9wIkARtd932EMvb5CLVbXjs3Fs/uNf
         2F7+3xZJ4dtyGFUQU7Wha1tk/vszuLLIKPxOqGUICdeAYt2ctYTW6lBX9io8Nv/mMDxE
         yoMrXT91cD+QGrfjiD3jT1BHKHCLWsdN0ezNbI2dHWdUCX3Ar35vJKoiYK5a9BMU5Psd
         O6eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479846; x=1798084646;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FXCbHsyMSBG6j7qaa9DVIn6oROF+L7O8YmndRC4QJ+I=;
        b=aT7ZV4ey7Y2MBl0MCQPIrcGd0++v3FlSWKZ/tNpceMKGb7nl7oH1+jAdlcnVGzE1Y+
         tLojDQEwWQ0c+HtxFEhMWWjhyhOFVKLcW0FyrsCOZZ+jc+iD39FmY1wMpH5YqTDS05lg
         e99cxtnOQoPvwgVHee/7raoookK85QrfL29TarL6PYMXCjtDtPSV00MGGqugXbkSMaQm
         UE2OZKdl9GdDDWngbHywTQS6i/kfMSXQw+crEouetci0rBgctPkZ5Y4XFZGT8FfbVegj
         WjpgGlMrNgImvl6W4Bbm1khvDPRpwAgt2JmGIX3RKj1q4iz8BBTQhn6neyz2jVX0x6Gw
         T1ug==
X-Forwarded-Encrypted: i=1; AL+hErHsbV3L52QupkEocglZGdHuhD/ui+iIYVDaTOXPIToMqLIDzLtSXsRmfHV6KAB16hSukltU/I7710c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2PVaYBcjJirf0MQXPRH5Tz/fWxodV/BeVH+sgDj1miY9659Zr
	p8vhlb8Os1uFqPnzXQXKSyVeZmpn3bHRvFyMUDN33EZlTyQQ/RXqnRU/+XCpj5oC3BKofFl5k/G
	Y4TYovoLGPtg9rxR5Wq/RdZZPpSfCBLzj6QK070jXaa/U/ptUhNa4jjRw14/hJq4=
X-Gm-Gg: AZFdTZd/azptdZGc5kOOKM6Y/rqDgkjfVA7OcRbWoY+b+KlVo0lcxDOfu1PL66h/hh7
	b8e6T4K8iHNy7aV6Woi5ZwOfTvQ+R9hUvPE7zxX5T4kQcSAEsZbDrqOUXN3Fa5C6xfu+TJwKwv8
	IG22bDP4PbR99ZTaUZi0GlaKd7vmB0cOGbhzkNtLk5Kf5kvu17NoCe+qu/UKPfC3NpCQsS3fVk9
	lKGZprV+u/BQvXJ7bABrUYwIIP5F/cOKf+F9F5svm98CVpBcbe8kW2IBuAYDGJJVf8YcywcfKlq
	bvRtWnZJiwPZA67zZdvGx8KuSPP0IbJqEYJhWciFogu2kGhpmrE+5trrH6Prp3pT7+ko8XH1EEd
	zkCRDpD2tb21yQg5/oOL85kav9eGuPqNdKGbeiTA1V8jLGD3g4eFuFA/ga0+r+f2a6+YGp2A1Cm
	WNDtqItVtM
X-Received: by 2002:a05:6a00:9286:b0:892:a8f1:c53d with SMTP id d2e1a72fcca58-8f211bddc97mr360190b3a.22.1797479845967;
        Wed, 16 Dec 2026 19:57:25 -0800 (PST)
X-Received: by 2002:a05:6a00:9286:b0:892:a8f1:c53d with SMTP id d2e1a72fcca58-8f211bddc97mr360154b3a.22.1797479845410;
        Wed, 16 Dec 2026 19:57:25 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:57:25 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:13 +0530
Subject: [PATCH 11/12] dt-bindings: clock: qcom: Add Seca camera clock
 controller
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
Message-Id: <20261217-seca_clocks-v1-11-9ecfc2684fc9@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX0MSXwqNm0yFg
 xhwBTrLZ+TG5nEn431iht2Q0RT20rutDRVt4CXdEuC6XsttqPwuJcf+XI0+fMFZgRC42ho/zeM8
 teqMUOAAJdKEydtsObiRx4XbiYgNU15gx4MCW1sIs4nzFDCxOuNscuMFUqr1OYtloHzCXDrXTS/
 +0Va6mZ7N5mE1FP0t7w16XEIfyRYsva1/9uzabHQV1D+5RR+4b4e/a6PQVxn2kvIa7ytWDON0ut
 JFnoH7kugdEPxfStnVf2z+Bk9Smrxgz2R6g3sFPFv9lKOFHqMgoVfbdbK5N/TQRjaWtfeqKSww8
 6R8zWxs/735R94boPEE/svAKMphjXhJ3exQAnmClG/jMsfI04ItWhYNV12AUovfhUsx4OtUqYfb
 7iu1mmOFQ6+b6FoJTDV9zY9XOL94ujj5MgEgPhHRrdFF39pHeGA2ufw746CUNZ8aUNmDESDgwrK
 ODDQ7C7TbMbEZ+nPVfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX9qVvCPJUCu2h
 SCT/AxcBBWlP3RUx+LCQz1bopJjqijwHSQrQlbG3hhnx2uCENsg/H6Eg30uiSIttj+TBYp6qOIU
 LSf2Q8PXjm8OLtQElCMhvjsusi9kFkc=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b235da6 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=CDOyA1h3TYcBKN58chYA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: e6iA6pipyeze1jZ5IMVHinL7Ku_PoR2W
X-Proofpoint-GUID: e6iA6pipyeze1jZ5IMVHinL7Ku_PoR2W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

Add the compatible and clock, reset and power-domain identifiers for the
Qualcomm camera clock controller on the Seca platform.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 .../bindings/clock/qcom,sm8450-camcc.yaml          |   2 +
 include/dt-bindings/clock/qcom,seca-camcc.h        | 149 +++++++++++++++++++++
 2 files changed, 151 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8450-camcc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8450-camcc.yaml
index 64f5002931f24003607349aea3ce366f5a8ec369..b4b7ca03df4a01e7914d1c9264258c3b3ab0f52e 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8450-camcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8450-camcc.yaml
@@ -20,6 +20,7 @@ description: |
     include/dt-bindings/clock/qcom,kaanapali-camcc.h
     include/dt-bindings/clock/qcom,kaanapali-cambistmclkcc.h
     include/dt-bindings/clock/qcom,nord-camcc.h
+    include/dt-bindings/clock/qcom,seca-camcc.h
     include/dt-bindings/clock/qcom,sm8450-camcc.h
     include/dt-bindings/clock/qcom,sm8550-camcc.h
     include/dt-bindings/clock/qcom,sm8650-camcc.h
@@ -35,6 +36,7 @@ properties:
           - qcom,kaanapali-camcc
           - qcom,maili-camcc
           - qcom,nord-camcc
+          - qcom,seca-camcc
           - qcom,sm8450-camcc
           - qcom,sm8475-camcc
           - qcom,sm8550-camcc
diff --git a/include/dt-bindings/clock/qcom,seca-camcc.h b/include/dt-bindings/clock/qcom,seca-camcc.h
new file mode 100644
index 0000000000000000000000000000000000000000..a4cb3aaf9e08f34c1b9f88c01e85146e6939a886
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,seca-camcc.h
@@ -0,0 +1,149 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef _DT_BINDINGS_CLK_QCOM_CAM_CC_SECA_H
+#define _DT_BINDINGS_CLK_QCOM_CAM_CC_SECA_H
+
+/* CAM_CC clocks */
+#define CAM_CC_CAMNOC_DCD_XO_CLK				0
+#define CAM_CC_CAMNOC_NRT_AXI_CLK				1
+#define CAM_CC_CAMNOC_RT_AXI_CLK				2
+#define CAM_CC_CAMNOC_RT_AXI_CLK_SRC				3
+#define CAM_CC_CAMNOC_XO_CLK					4
+#define CAM_CC_CCI_0_CLK					5
+#define CAM_CC_CCI_0_CLK_SRC					6
+#define CAM_CC_CCI_1_CLK					7
+#define CAM_CC_CCI_1_CLK_SRC					8
+#define CAM_CC_CCI_2_CLK					9
+#define CAM_CC_CCI_2_CLK_SRC					10
+#define CAM_CC_CCI_3_CLK					11
+#define CAM_CC_CCI_3_CLK_SRC					12
+#define CAM_CC_CCI_4_CLK					13
+#define CAM_CC_CCI_4_CLK_SRC					14
+#define CAM_CC_CCU_FAST_AHB_CLK					15
+#define CAM_CC_CORE_AHB_CLK					16
+#define CAM_CC_CPHY_RX_CLK_SRC					17
+#define CAM_CC_CSI0PHYTIMER_CLK					18
+#define CAM_CC_CSI0PHYTIMER_CLK_SRC				19
+#define CAM_CC_CSI1PHYTIMER_CLK					20
+#define CAM_CC_CSI1PHYTIMER_CLK_SRC				21
+#define CAM_CC_CSI2PHYTIMER_CLK					22
+#define CAM_CC_CSI2PHYTIMER_CLK_SRC				23
+#define CAM_CC_CSI3PHYTIMER_CLK					24
+#define CAM_CC_CSI3PHYTIMER_CLK_SRC				25
+#define CAM_CC_CSI4PHYTIMER_CLK					26
+#define CAM_CC_CSI4PHYTIMER_CLK_SRC				27
+#define CAM_CC_CSID_CLK						28
+#define CAM_CC_CSID_CLK_SRC					29
+#define CAM_CC_CSID_CSIPHY_RX_CLK				30
+#define CAM_CC_CSIPHY0_CLK					31
+#define CAM_CC_CSIPHY1_CLK					32
+#define CAM_CC_CSIPHY2_CLK					33
+#define CAM_CC_CSIPHY3_CLK					34
+#define CAM_CC_CSIPHY4_CLK					35
+#define CAM_CC_FAST_AHB_CLK_SRC					36
+#define CAM_CC_GDSC_CLK						37
+#define CAM_CC_ICP_0_AHB_CLK					38
+#define CAM_CC_ICP_0_CLK					39
+#define CAM_CC_ICP_0_CLK_SRC					40
+#define CAM_CC_ICP_1_AHB_CLK					41
+#define CAM_CC_ICP_1_CLK					42
+#define CAM_CC_ICP_1_CLK_SRC					43
+#define CAM_CC_IFE_0_MAIN_CLK					44
+#define CAM_CC_IFE_0_MAIN_CLK_SRC				45
+#define CAM_CC_IFE_0_MAIN_FAST_AHB_CLK				46
+#define CAM_CC_IFE_0_PCP_CLK					47
+#define CAM_CC_IFE_0_PCP_FAST_AHB_CLK				48
+#define CAM_CC_IFE_0_SCALAR_CLK					49
+#define CAM_CC_IFE_0_SCALAR_FAST_AHB_CLK			50
+#define CAM_CC_IFE_0_TMC_CLK					51
+#define CAM_CC_IFE_0_TMC_FAST_AHB_CLK				52
+#define CAM_CC_IFE_1_MAIN_CLK					53
+#define CAM_CC_IFE_1_MAIN_CLK_SRC				54
+#define CAM_CC_IFE_1_MAIN_FAST_AHB_CLK				55
+#define CAM_CC_IFE_1_PCP_CLK					56
+#define CAM_CC_IFE_1_PCP_FAST_AHB_CLK				57
+#define CAM_CC_IFE_1_SCALAR_CLK					58
+#define CAM_CC_IFE_1_SCALAR_FAST_AHB_CLK			59
+#define CAM_CC_IFE_1_TMC_CLK					60
+#define CAM_CC_IFE_1_TMC_FAST_AHB_CLK				61
+#define CAM_CC_IFE_LITE_AHB_CLK					62
+#define CAM_CC_IFE_LITE_CLK					63
+#define CAM_CC_IFE_LITE_CLK_SRC					64
+#define CAM_CC_IFE_LITE_CPHY_RX_CLK				65
+#define CAM_CC_IFE_LITE_CSID_CLK				66
+#define CAM_CC_IFE_LITE_CSID_CLK_SRC				67
+#define CAM_CC_IPE_0_AHB_CLK					68
+#define CAM_CC_IPE_0_CLK					69
+#define CAM_CC_IPE_0_CLK_SRC					70
+#define CAM_CC_IPE_0_FAST_AHB_CLK				71
+#define CAM_CC_IPE_1_AHB_CLK					72
+#define CAM_CC_IPE_1_CLK					73
+#define CAM_CC_IPE_1_CLK_SRC					74
+#define CAM_CC_IPE_1_FAST_AHB_CLK				75
+#define CAM_CC_PLL0						76
+#define CAM_CC_PLL0_OUT_EVEN					77
+#define CAM_CC_PLL0_OUT_ODD					78
+#define CAM_CC_PLL2						79
+#define CAM_CC_PLL2_OUT_EVEN					80
+#define CAM_CC_PLL3						81
+#define CAM_CC_PLL3_OUT_EVEN					82
+#define CAM_CC_PLL4						83
+#define CAM_CC_PLL4_OUT_EVEN					84
+#define CAM_CC_PLL5						85
+#define CAM_CC_PLL5_OUT_EVEN					86
+#define CAM_CC_QDSS_DEBUG_CLK					87
+#define CAM_CC_QDSS_DEBUG_CLK_SRC				88
+#define CAM_CC_QDSS_DEBUG_XO_CLK				89
+#define CAM_CC_QUP_AHBM_CLK					90
+#define CAM_CC_QUP_AHBM_CLK_SRC					91
+#define CAM_CC_QUP_CORE_2X_CLK					92
+#define CAM_CC_QUP_CORE_2X_CLK_SRC				93
+#define CAM_CC_QUP_CORE_2X_DIV_CLK_SRC				94
+#define CAM_CC_QUP_CORE_CLK					95
+#define CAM_CC_QUP_SE_CLK					96
+#define CAM_CC_QUP_SE_CLK_SRC					97
+#define CAM_CC_QUP_SLEEP_CLK					98
+#define CAM_CC_SFE_LITE_0_CLK					99
+#define CAM_CC_SFE_LITE_0_FAST_AHB_CLK				100
+#define CAM_CC_SFE_LITE_1_CLK					101
+#define CAM_CC_SFE_LITE_1_FAST_AHB_CLK				102
+#define CAM_CC_SLEEP_CLK					103
+#define CAM_CC_SLEEP_CLK_SRC					104
+#define CAM_CC_SLOW_AHB_CLK_SRC					105
+#define CAM_CC_SM_OBS_CLK					106
+#define CAM_CC_TOP_AHB_CLK					107
+#define CAM_CC_TOP_FAST_AHB_CLK					108
+#define CAM_CC_TOP_IFE_0_CLK					109
+#define CAM_CC_TOP_IFE_1_CLK					110
+#define CAM_CC_TOP_IFE_LITE_CLK					111
+#define CAM_CC_TOP_IPE_0_CLK					112
+#define CAM_CC_TOP_IPE_1_CLK					113
+#define CAM_CC_TOP_QUP_AHBM_CLK					114
+#define CAM_CC_TOP_SFE_LITE_0_CLK				115
+#define CAM_CC_TOP_SFE_LITE_1_CLK				116
+#define CAM_CC_TPG_CSIPHY_RX_CLK				117
+#define CAM_CC_XO_CLK_SRC					118
+
+/* CAM_CC power domains */
+#define CAM_CC_IFE_0_GDSC					0
+#define CAM_CC_IFE_1_GDSC					1
+#define CAM_CC_IPE_0_GDSC					2
+#define CAM_CC_IPE_1_GDSC					3
+#define CAM_CC_TITAN_TOP_GDSC					4
+
+/* CAM_CC resets */
+#define CAM_CC_CCU_BCR						0
+#define CAM_CC_ICP_0_BCR					1
+#define CAM_CC_ICP_1_BCR					2
+#define CAM_CC_IFE_0_BCR					3
+#define CAM_CC_IFE_1_BCR					4
+#define CAM_CC_IPE_0_BCR					5
+#define CAM_CC_IPE_1_BCR					6
+#define CAM_CC_QDSS_DEBUG_BCR					7
+#define CAM_CC_SFE_LITE_0_BCR					8
+#define CAM_CC_SFE_LITE_1_BCR					9
+
+#endif

-- 
2.34.1


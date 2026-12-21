Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833744;
	b=dOaKb/UpjCi81RAwMi1JT+B0fQWECRV/IVkm2fa35KArQKcUq12ksanLwCjRxlnSnbli
	 2rw7a1bn1Dx446oO79DMaLjGYrWJ2WpTaVSbDZmOkKywXh6ygkJFO+UgoAaUjG4YHQbRf
	 CTTfpnCPiPQPJiBvk7xAy07Ql1rBzLsF7eNIZQPXh0DCfwQJaMj7FqrQbavfjqbo72VlX
	 fkAKfRJd2livm177/4O6qoJRV5rU04oz+x/+xyJ1yNiLpjllu514r/8lhZc5RMxHv0fJw
	 MOcEhM9/Xf6yFX04SCBoq414n2vVnr0/sd4u/TZA1jIBzhVSjxMvG5idTuAtAlnMf2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=;
	b=PbwInvLREnqrDcltJpep8+mkS1wrav97OrfsDFfX8AZKvjsQscUjHrM3608p7Qv/tC4J
	 MoH+j+UgexIQHakC/aloD3sNv89i9bIk9afuRwaIPQ1PBKWA/nsA7efHKdh6V9m+X1732
	 q7DOMizq2J9v4St5rMWVLRtOcUsrVxDNLTqSpe08GIG4H2cz8mp/qywtPUJxLDqIhOJ0b
	 Ql4CKfzc+dTN1wy6ILuudPOdv6m9/892msZI6jD1Ix9cN4DuF/hYXY/sfI9NLt9/vefO5
	 5LoQIfHXCR4eUBw+K5a+CDL9IQtdBu61cGkoiZoOLFQVa9/kHCm2kZs0pFQHbluObIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFLHViKV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJ4ZRNcd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12320606A339
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12320606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFLHViKV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJ4ZRNcd
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4agAn2309490
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:15:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=; b=oFLHViKVzoplXH+q
	q7iz3YGUIAnb46vwUHBkxMit3opJDlgBR7/ZgRUR7AUFVcU4PNous4OpT/A99JSZ
	LkzAJpZeOdCe1LK8XBXKC4glrW8uDcnrELoBJOH4cKDfkNDZXYQxchLIOhbopiVt
	QH+8diEkgoseVX8zxdAnSJSVvP364wVfmu3J+ZBmB/pPF546Qs4eCzNCzNIbOlpm
	kKgbOLf3nG2OWYnx0KgtFVHL6kgFXi2R6UFrLsWBCM31w0UQ9RLh7uSjLYV/5ckP
	GyDE2F1324nKZLZ+goelCTzNNzPzqxsEdi/qsfx3vcNfYm077hIy2ipq2qfYbaLJ
	K7pjEQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmew9n2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:15:42 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0ac2d8225so36983865ad.3
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833742; x=1798438542; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=;
        b=UJ4ZRNcd0LOP4v1YC6fVBzE8UqhsFNpPyTyDcNymsBMDwnVZ2w0kFWAZ3w9Fh0iBah
         xvuhjkACwPBCisqRsA96PZ1I6NVq3zPubgv6aGQYRdppiAPBl12JSZs0cjefzrdCbExW
         dAESvqGIWwoJj0JeNECsXdAKGWEpZ9FoksDA9P2zWb8w2SrWg2WWf8AQ2/HNCZl2dpL0
         NJoNEXYhiyGjFmAbfW2WTFE9IgTkfDsF8xQUGzRcnTkJvUawJ9FsoX5W3WxzI+/2PdGH
         oLDdS1OT+Mui1niTKNp97DvWnFz1NAeveIZDZY2C2SVnJpnlfNULRwUqSnIc2iSRHjsN
         54oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833742; x=1798438542;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ik1vujCgrECJlOM2U1P1AWLBplw/LJriYtldV3SXR9Y=;
        b=T+eeCgQsEb7sGDhaDQTYDCvmaY0V3zSr+HJ9wolAMt5wKmUP04LeHBZGY1wj7uiLHY
         pzukIDFUTCK4S0Qsy4n2IhX3c+qFJVdrIVJVcnl2u4dD7hivRoMqFaJeNXJTUBppmwkZ
         7Y6DFMB3ip7F/ijp6RQZQUZAyGlN/NHGLOCgxyAzcPuwAcYr4xSs/1Hs17K/r5sJ3CyO
         hBbDDI+so8HQYeXeMJ0ccr/kPr1Qud+YQ1FkQUhKYa2NCO3AibS4nRBDi9XF7Jc8y4y6
         nPW73uzmkrlSvtazSoJaLYMxRzeFnZeanJUkUL3FcyRstn4FKercTGWwkDOnkJWSSYSz
         lTxQ==
X-Forwarded-Encrypted: i=1; AL+hErE/pO8dFxEJh0bOywXIlyGEmi/kyQJjbWCY9YdSByefWfsPCc7X38Z/1QJ/Dc5F37qPpH5hv5BdaT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUF8Pc8G5JFbxNtk4sKVfUYxWdoHQ9nxPINq1CQashptFiSkfT
	YX+ePv7SsiCsTw43feihoBMLnc5OZG17oXl0TMxBtEJ2oeYad1XO8O2zudj+qoojOdfgZqOtJKA
	DpfLYybvA8a5LN9J7WED9eUfvm+J6uxGNS+vJarRLA8MAkSfGuDTUSeSyUQ2qhCU=
X-Gm-Gg: AZFdTZfCYkWrqs3/nBGohLI1FzCzv+gJ0n/F/EA141kzqD8EaQDPX14LN8DR3jLpGVv
	lMFE13Myy/UmMUrGUp45Ddl75kclGfwAg04Iul11g3kwFO/eIKv5XTjQdQAOrpUSMkn+E95p8Gh
	FhaXg8it9ZA6zw1oo6Nz39R0bQLCfiU3BymVboUDxkzplprpfzIO3DUssqBi3iOR0qTQ7DLgs2e
	P9UNrk7c4HpmmU+5gSpT8+JvwEeU8wBBkNPkRYqMPPbx6nRw+rrYONzlODO/2//I4lSJMJfCEbj
	K2QxRTuzhQPGsl34AoHDpJOZCACAZQftHMew0WFxDOmOL8tLG0F2jQF4s/LNEaEvr61UZMkINyQ
	FI76UMpYqcI0yO03Jg8fP9Ef8q5fQIqa67DOnm9JW2aB/7/qWJV5TL5L/vJuapkRLr0yrKT3k5n
	Nu74SLdO7F
X-Received: by 2002:a17:903:37c6:b0:2f1:6c6f:a685 with SMTP id d9443c01a7336-2f590da8d08mr52211465ad.39.1797833741761;
        Sun, 20 Dec 2026 22:15:41 -0800 (PST)
X-Received: by 2002:a17:903:37c6:b0:2f1:6c6f:a685 with SMTP id d9443c01a7336-2f590da8d08mr52211135ad.39.1797833741306;
        Sun, 20 Dec 2026 22:15:41 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:41 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:03 +0530
Subject: [PATCH v4 05/14] arm64: dts: qcom: qcs8300: Add GP M/N clock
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-5-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-GUID: RItWn04d-2wNj2ysWH5U0W2WqsdSHHa9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXwPhiWsXOOcz/
 e8TEqNsVMjpQHhgqARYiyyLIPo599cvEH/G5inxPbZhTcfC5jZb6DXR+8ztaf6aqKYqZ9yeulE+
 MS5XpIQiZ7HOw8PbNz1v+LDeJL1PptSdnhIrEyCpg0lbXVtH3FVNZOZw2pvj0tfTMUTdWPtNuCY
 U/vdzG4nA7KLocpNhLtP4sGA7NX5AoRpsuRToHEnzKXTr7HqgsnHwLTJFEAi3yOICc9B2LKDMnV
 PXR5c1XEYM/y6WKb9jVMHYbcG4ZEi0wz7PBxAkGqGN4fp84bqgmX5d1xL/AhNnUKBH4MLcnpvhn
 3xOefEFlkoYk5bYfLmk8S5RB4PVfcDm1ODPungykxsdmdaNb0npVGR2CS4ePpUL1t9+4sCT2bDv
 MH8InKzCybwNKEr/b7qHOjju7pB97cyOgrBGV7YRBsMP2dQGEybwaOa1CTWsnrrZfhxa6Iec1xh
 VGip73R+a6trTD3DHjg==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b28c40e cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=Ue04sXPMQslyJZwQyKAA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: RItWn04d-2wNj2ysWH5U0W2WqsdSHHa9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX6VnM4BthTljJ
 dz0WysUNEberamjQNY1WsX3GHReXy7Ypd3pPyOSc70+0+vTJNNaR/tGFnvA0Tin85MV2bEWk31B
 pTHZEhSufPDvAihQtop6ZOnG76I6os8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for QCS8300.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio32.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c72e46af1e0ba4a249a77e6490311..1c903b145a841a283f64f632912ec572257e9627 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -4947,6 +4947,20 @@ sdhc_ice: crypto@87c8000 {
 			power-domains = <&rpmhpd RPMHPD_CX>;
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,qcs8300-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x088d3000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		usb_1_hsphy: phy@8904000 {
 			compatible = "qcom,qcs8300-usb-hs-phy",
 				     "qcom,usb-snps-hs-7nm-phy";
@@ -6513,6 +6527,13 @@ dp_hot_plug_det: dp-hot-plug-det-state {
 				bias-disable;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio32";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			hs0_mi2s_active: hs0-mi2s-active-state {
 				pins = "gpio106", "gpio107", "gpio108", "gpio109";
 				function = "hs0_mi2s";

-- 
2.34.1


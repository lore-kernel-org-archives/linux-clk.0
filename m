Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730450;
	b=2DKJaZRJmnIAyUUI7MIIQIpPMOu1LCfKk7jUOhIDqlV3GhFQCymzgenDrDRTrrKF1S0k
	 amYfiOcGXIi/+A+Yq7fA1MjA/0BH4wupSyqS5w7I141FVJ5BwbuP5FyL5aZAdbxvdgJce
	 gWdOjpYa1FQqSkyhMHyNelZo08nTEGwCHaV5VDnXQ/C99FcFeYF0ncnmDQq1plf6O3iHw
	 I5vcoQ4vibdW9Wx+3MOfQIqV7uGEueR8JP33kORavDNpqrDnY1aWZt+sma+xpDjIiW3b4
	 LlWruPC3AdZI9GOisk7QAmvA3gB56xrfEq/LBnsyIR7yz9cHrmKWhMBAH8Pt+3LT6tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=;
	b=eMehliVdCUtLkFRWTrBltmSTMWel88SpbPzpUGsPCjbxeNV7VEGOclT1f9BW+6L6wHTd
	 kn/LcF9uOnTMUbJQNFYczMFhb+Gg50hBK79vi5rLSpzHvpwt8ynGrzf4djfGCP06e4RAk
	 bT7tFACLP5Bn5KSiQ4bY6YxxfCXpNj8lTEBFYnB+e8IpllVUysjlKV/xUdajEPh4XkEr1
	 RQBfYXNbWzifJEOGvcMrzlU1W20JllYkQl8IA+PWIf2NaafgPnpYnYlTBFDa+Vx4cjFCa
	 qmaY70eGHte09BZ/fgidgEiFll99i2uPasVGiGa5+dDR4DauSye6si3ZyMcolZQm9pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LHz+xL1u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZ5vxMgG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FF1606A68C
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55FF1606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LHz+xL1u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZ5vxMgG
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCgACK2173088
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:20:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=; b=LHz+xL1uYxah9k1g
	HmWKlCSwwTI9Hkz0IfPMlPIJJU/L6DRsHkl0UyyhnquboR0PCIAMfW/8VJ7zAdik
	TUJ04LlOiF1gMwmfcF1GibM6VOAsWrA0eECl5Y816VNc+dqlN4+UZYa43x+qBcI6
	+uTYCphT1Xi5rDWaUampH4i7qPPVgmbpB1E1t1ow7ONwqiispOsmUAVcx5dqJdQn
	WYh4wpjiJp7ECUR90CNpV9E6foGIauEepOxRLAT0STkKM3cZTqGnPrySbspOv+3V
	WSBtZEcRgPRRlHx06PX9exxjbk9ShehyoEgw6OIpZrJiuaSEzDVOTrVZAP6/Jx0e
	MpTrQA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfhujy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 15:20:49 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9534bc86563so1072503785a.1
        for <linux-clk@vger.kernel.org>; Thu, 31 Dec 2026 07:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730449; x=1799335249; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=;
        b=jZ5vxMgGjUAxP5IPpGpqKNCmPAQquCLAAel58ky4sqQr9NywV3tXzzoJiAEbv6O/xO
         D/qZO3FdzzCW9mq1BaPqv7IEAbvwBJ6/kMp/VRmra5Og1+GfXCBVUU4cEYwiTYNLMh8f
         NlPQ3qxuX00p08IUOw6YDcjUHA9HnhhOHI4qTN/1NyYYjWNa9S4HV4T7ZcHs8WA7KDIg
         2JATUUegc7EqveLSKuLpdwwq2LcIZHMwAnE3H1yVxlRurYYrdQ3XU0GpkpxZnRXpJp+E
         3hLwNcREc0aSTjXx6lF1s4KQWHl4mu+Ub6U5PZdYEOBWS83azvUtf3RoYt/mttRUnbIH
         89sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730449; x=1799335249;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=;
        b=cf/ZdCyR9YGS1crKjF4iaSVyby4XXkmHPVD5aQ5lJrhPdK+izADuEr7Dy7QrkJZW4M
         Q7qk3WEA3HioKF3yS81+7FJfujVEzviJAUXOoeV0Grmun1ltZmGkRuH8By23QEuXPw2j
         7KUD2aukuyIAbkF3OqREQNnhlNRrUjZEWVJuB81g2GrsoJ+lZtoLdM8mbA9xLkTPu/KC
         FjKXyK5j/xigYLHUfJSUucAsxLa+1wbuBHOmFpNvswjGTA3p2FIHbGWHakYvXlyrwg4c
         w1GXsA9wPmj2hyIgQWZ2iBvUN09enYaH6vOlzL+diCZ7fFUer8CLdUpkTQZbe7E6YKYi
         iRvQ==
X-Forwarded-Encrypted: i=1; AL+hErET3frEgBQGOrcv6A0tdwwTXNvdsFfXWLL6KVNK+R405j81ios0rgXJvIVW5JGnQ06Y0286UyAZGtI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzG3/S9c/UIIBiivxGssGAj3Gkbda3YmoZ3j8WWcqjqRT118dG
	1ufmgTqhqrwN+e67ImZ/zsPmf2wYLEADc6eLV0ZtygIya+B1lJQO4MA80NG6yt35mX+smXsqQef
	Xt1chZB1mX6XFZQOx8UjjPV1VRyeLtZFSbHTUBCWxw26dfYfVUhZl+N2JA6o9OR0=
X-Gm-Gg: AZFdTZcnRCU8OrvnVa0F5aKtmPetaenkBncV7F35CfCQ/GPN0M+cofJ9LhWYYti90gf
	8ft+FD+3qHp8/PkSYu5aOGCc0wT+I/YkAgu061glZwC/AJ1xUWeJkaS7rbr+eS8MTHhKhZP+War
	WliIv0rjOscvKg8hbyjP9q/RpBmPYn0rCJYqPaNR3lm94UxRRs1GCCs/Tx2JEg2tvkQpefBTVHa
	LZ0TnEL/UFTOJYwyt/gRAQyD23uAC5J7nbFfbsTuKkqAqUcIoQt5NWpYCoSKANREcNAqv689cuE
	Yr/8tlkVd7ama7BR3aWRGA4j/G1DyVeD7MpR4NnNA0UIuViouBGBEwclFn8GKYVMGZ1Qmb0c38k
	Rn+2XNcTFIoedDZrwTAaK9aANAanFKifZo3JLkg8BUicDjarQqMc8F/f/eohZC04vCvSFmJBVc/
	+ZI5PMj6WGsTTD+rx0jj778s8HjReCAhn/XV2I52vIKOEFiaD7XwYr3d1lMLbd+vZN2UveCTsK
X-Received: by 2002:a05:620a:4506:b0:93f:17e6:6ee2 with SMTP id af79cd13be357-9562983dfb3mr5140933085a.6.1798730448613;
        Thu, 31 Dec 2026 07:20:48 -0800 (PST)
X-Received: by 2002:a05:620a:4506:b0:93f:17e6:6ee2 with SMTP id af79cd13be357-9562983dfb3mr5140926885a.6.1798730447979;
        Thu, 31 Dec 2026 07:20:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:20 +0200
Subject: [PATCH v3 7/7] ARM: dts: qcom: apq8074-dragonboard: enable the
 HSIC host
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
Message-Id: <20261231-msm8974-usb-hsic-v3-7-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1982;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=sRkbT4F1d/1vC+U9g/w0b2nuDYxttY9vzg2u2aa1hV4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK+yXEcf4wSKSiF5SSvgImZsWuHmiji/ceI0
 nGGtNotXnmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyvgAKCRCLPIo+Aiko
 1S/rB/0T8K+XoSXaP1HrMpR2ReAyOQnt7MTzL3ZUmWd+Q/vpINrXDmu1wd6YZoUbMQlyq/JeJih
 LmxSuYmaqGaRaFGEAFOzpRRe1MHIueojdYjLIZJYcQ47ZRQOOC8L1K0sDCwev5lvnHJozTbQXQl
 nxvDJ/y7d8HHu3Pt5N1NAceRnXo9GdtqsT74J+pjjwaWsUhWOEPXepdGeyWusETDOnHSc06dVE1
 6e2d9uqm1GMmtFedWr0HLpOXxT5lNf0e75hO8BypJISW9eLtDca9RbuYuPH/XAunk0BS+iIwXWv
 D1BR7ZP1jT3gBnEA2tSmUEro9l55eWI4bjBtczXl4xGgOtD9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: X6EGJZBEWugX9dKPgjNyKB1recU7pOgA
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3672d1 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=VFyZVMh9rlY2QtTs7IkA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX7fTRZArNwAXP
 4NA8ZYHhjmmNaEbGSg9q6F7NRwBOdqoCCXsptCYoYdvsrx9lTj21F1cELN2LZzJ0O4xbdmp2KxV
 W7BpgQdSRTDyD3mDKuuEWoAjR6SMNUg=
X-Proofpoint-ORIG-GUID: X6EGJZBEWugX9dKPgjNyKB1recU7pOgA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX2n7Ir9oVHByt
 /dlSNNfX16jWShXNF1WTX3pl8rHKuMk882EmGEEY8BeClrYMe9WrMVLvzq5WJFKFZwjc8MZ6zJk
 acDoT9M5B+RYErIVCW4Kt0CPkN0cprA/weCJBnIHf+fb4y27Cuz09Enu7mHEUFCcSZY25lehalB
 HdQ+r4KNpteX2jCpb3DLIrkYv/k4zQBB2u9MaWStdXVqaI9oI8Gfm0p8AXNXhAqb9vpm6jeQc1i
 00kSFn1v4pscHhWNbUl7t8qipJ1i5/ilPsdmHvMocK0y5+zZvF7j6TXWJIfSbhhb2l2rBxwXrA5
 2FjY0zlWXaT3ee9L0HFH1ScfB6WW1bMII78ZO+swo0tQqB33nvItI5+s3QYZi7f6vIADg548KDS
 VbkSos6BWvLV0c5S5y7H0Ou+mR8IbRKaEtShPY7uRX6CYQLBrvaoYt5yfM0qRZ2XGvYn7rTRXzB
 83F9CY3bXw5zStlBWMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310060

The dragonboard carries an SMSC USB4604 HSIC hub, but with the HSIC
controller undescribed the whole HSIC-attached part of the board is
dead.

Enable the HSIC controller. The USB4604 hub isn't controllable through
the I2C because of the board design issues, so reference it as a simple
USB device, describing the reset line and the supplies: VPH_PWR feeds
the main supply (VBAT) and the 1.8 V S3 rail the core regulator.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index 96d8f7eb6e86..acf1bca818f6 100644
--- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
+++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
@@ -208,6 +208,14 @@ &mdss {
 };
 
 &pm8941_gpios {
+	hsic_hub_rst_default: hsic-hub-rst-state {
+		pins = "gpio8";
+		function = "normal";
+		drive-push-pull;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_MED>;
+		power-source = <PM8941_GPIO_VPH>;
+	};
+
 	msm_keys_default: pm8941-gpio-keys-state {
 		pins = "gpio5", "gpio23";
 		function = "normal";
@@ -548,6 +556,26 @@ &usb_hs2_phy {
 	qcom,init-seq = /bits/ 8 <0x1 0x63>;
 };
 
+&usb_hsic {
+	pinctrl-0 = <&hsic_hub_rst_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	/* SMSC USB4604 hub, standalone mode (SMBus config not usable) */
+	hub@1 {
+		compatible = "usb424,4604";
+		reg = <1>;
+		clocks = <&rpmcc RPM_SMD_CXO_D1>;
+		reset-gpios = <&pm8941_gpios 8 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&vreg_vph_pwr>;
+		vddcorereg-supply = <&pm8941_s3>;
+	};
+};
+
 &usb3 {
 	dr_mode = "host";
 

-- 
2.47.3


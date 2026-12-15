Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360724;
	b=I75xm/04kE9e3EemIPkGzeIg7l/iv01Njog8H8Ux/DPnl/ElimfpEsyGhkl4skmwcqUR
	 QkL5liQKrcy8IvHkrihNA1Pqb2e86epfyVNkpXu/KM2zZw/b/XuaAzabipbi3kJSBXZRr
	 7XPvvo6DqiIGV0byMdUbTdvk/f3LSAAHvYHqbRXynoRZPO90e7npJFC0bNdiVmBX3gR4B
	 JFkEbMZczVk8EMRw3bEhLyuFhC5/zyW5U8yMvWwTIDA/IIvValC5RJm13zsdaODsp1Dbl
	 bkF/8ad5NZEG8M8y1OYWmvgnHkuIo1oalJYGqvvUmVu3Gj5fF2sQ7b1lPDDo4q5dD8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360724;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZIoN3+s28hzG4KOh+7LXbvao2Hhl6eYWyws1F6TDjz4=;
	b=FCzRGGebR6oqjF7OjhWVsLOK21JlFl3mCBfAi7oeNK46r8xTGBvsWMmQrJZ0i23YZfDr
	 3Cd1qBxOd+/wk4RkpsdHj4FWw+My+aEosOPEoaV0+e3VigoiY5z/Wi3F7MDtorvWTzmeb
	 kbabN2USGKfVukrua5PzENZV/kt4qXqHKhZsjlYq2PEmjG0xtSsJWTXig8yCIsFY1r+yw
	 ToiLrmBeP8hB0VfCxRT+cN/ulVm0bJ02BmzMoknDFD/FiSRZyiF2lBwXeOoJP/8bcnf8E
	 P5MTbVWonL8aNWETgQ+JHdhNklwLW/Ljso5I4rril7h70iMq/rZn2fG6hJKqDC42XHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LwyY62jd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yvgrp0e8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4E9606A337
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F4E9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LwyY62jd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yvgrp0e8
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFIe7uN2028761
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:52:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZIoN3+s28hzG4KOh+7LXbvao2Hhl6eYWyws1F6TDjz4=; b=LwyY62jd/bgNP1rp
	SSjUFIt51RxMYop4eVFRP0VeB3SUUDyQ8HQjCfRxx34//ZCxrwDIntc1CaJ4lAw5
	XPNgtsdoJuWXV6J+u3GVZ+bABbFblVYpTDfhczI3I6xMIttFw02jDygEmJDl6X/y
	OZ4qfjWfKwKTeH/QuZXknhEGSmHKIaIpiI66FYZ1jZ5U0YpCYxA4c09cqOiCRe/g
	erj3jPTrZirbqYpza1P4cipiZB4AjwsjYyf5S7sEv4UQFZ/CXpAe7Ro18WPdnULK
	gdoY08jpNA1HHVC0tev2CobCO4S0RZjsCvkIPN5LLcnCkir3dpOvi9+5nnjHOL5y
	o5FFjg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f01dc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:52:02 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dbf67a45dso13636361cf.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 10:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360722; x=1797965522; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZIoN3+s28hzG4KOh+7LXbvao2Hhl6eYWyws1F6TDjz4=;
        b=Yvgrp0e8uW/lyyTjA4iAF34dz0VOXO+bTtYwB8OwxQIpxd2xMfb8X6Xz3fWrF2IynP
         ADCXU4Z2ACS5CXnI4DT5meOEZHpw42sPYHodVrcITAhGDjqe2mlGyAh37XfunFiMpWVC
         XSJu1P2gPpd2F9hkFvWTdcCpTXoCguLqw+PBzwPS55S7YEy4oSg1nvoRhNEhjP/sLvMW
         YacqQkUxmNgBN0Boh7ZHkx04nciP6HaEqwOEgVnP+uDiXnC3yyfeBYrlRLGav/xsppwl
         zcny96Eh1DtOKA8SzS+VXGO5Laa9Ua9i1OBlX7aW1CcymioWzMD1/ZxHozTRxbyxC601
         eRAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360722; x=1797965522;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZIoN3+s28hzG4KOh+7LXbvao2Hhl6eYWyws1F6TDjz4=;
        b=QRx3Ymv8WFcEyRVmVlGbrPkmoyOAQLjFKlryIJ3P0+JPwiKGMQvTUlzqAX/B4v1chL
         hMdy2yGgXo9mugJDzIqZJ7y56IInLP6+0RsFYZDC4fv7rFtkarscBynzEk+wknGmZURF
         9IGDWEKF46LCnOuI/hpbOXEndO62Q0b4mDEjjVGaDJTcJV3hUCn2noQWvvxWwWSP1R7I
         CNgTaaEa4NkyxNVrU7CXepP5xypsGfS2K7dXgxV+jwXKg6QR4xCYljKQMmjr3n8QNpdD
         eh1u7cH7SUSuAvHL5V+J9FrgIav7VxccqGPRfsNC9aN809iwVjS2Gcsv9XT1kC62S+/s
         hq1w==
X-Forwarded-Encrypted: i=1; AL+hErFbMB78oELK36f2g+IFDpyi8Q+JSOzWsSl8kAL0L9HCxq/psAF028iwkgIPkbv7EMco99lc5j246AE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzSLstDB/LwhTEIcwmGGDH+Ft7LoBu+O81/3loc4a/7RfTlSBj
	hAtABzKtWiy87LyodmZGd/RidzxoU/iX4zzvIM3w4AgCig8EDXCmgSh4zAOx9127LAbgr0KYmzV
	UWwv7ncn0ai3RXlCKXcBBDp75HEwz2v8u8T6rq9HeFggmbIdtZ86QDo6FzkQWDec=
X-Gm-Gg: AZFdTZcE004HljGV5+9v9txCUCNPPEcPk4k+g27NderfxAN7fEmcOtLCzcVaf+FqpE3
	u5ZR2upKxnLl5kN+kXigzUv6HAo3Zk8K/vU4XhsB+fG4JfaQ6BpnoiIAgyJcSejC4muYMsI9hhK
	JCg/pCcRwewf/252mldZxSoQ9GANoUp3l/03hEnfqulx0/WVYE8CWx7noT5JBwyR1Zb9I9SOM7R
	xggL9bOIotEpSKrzzqQrP/MBtIG3v4f5xFeVh+fFM5+a2n4j2Ds1Uod2brOBlcdSZ5rVfej8nTQ
	OTadZTN8x0CNtM+A7MiV4uBIuySmrTAYA6ZP958nNl9XaLhE3mkyAZczkwWEGMcps+M+a4dfm9V
	pJKdmMjWSC1UXvGScqSyhxbpGUx8CIB3fndFCVPREmdrFsUHHPzxcPfI1rfmzEBwmppVFwjZLkA
	weoqs+1lt3VbQGLK4PKgzk5JnDZyqnFmolVdoV7nG0cHMHYjpdFLTbD/1x3oirku7wYFeV7NH/
X-Received: by 2002:a05:622a:5446:b0:55f:5dc8:ba18 with SMTP id d75a77b69052e-5603dc95ad1mr4911071cf.16.1797360721442;
        Tue, 15 Dec 2026 10:52:01 -0800 (PST)
X-Received: by 2002:a05:622a:5446:b0:55f:5dc8:ba18 with SMTP id d75a77b69052e-5603dc95ad1mr4910641cf.16.1797360720834;
        Tue, 15 Dec 2026 10:52:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:45 +0200
Subject: [PATCH v2 8/8] ARM: dts: qcom: apq8074-dragonboard: enable the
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
Message-Id: <20261215-msm8974-usb-hsic-v2-8-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1844;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=D/G7mgspmYbCoZtnPQ3DtBfVhOCXX3B+nx1Xa4IgrCw=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Zij/35mP7O3Vayt8R+ltctDbEIVP2TGhPTeJApaE+k4
 6TmRxM6GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjCRJg/2fzrL/lxdYqd794Gu
 rfWsQ+e/3XPxfc8Wu29PTUBx7vLYNRmMt+xOvVlhkPQ4eUZM+O8H65tm77u/ySuJ51TWzr7EyOD
 KNKs9dTemzNmc1+019+IOTu4lC7vvPJZZ0SofJH/WZIW6uMh+drcNq5kr53qyLs0snhzfwySy4/
 6lZ9ki6ofjxSNfiD26cdN7rb/59MSKrN72UOMWa/aNLRKlxsVL3u9VU1D6d7tOJMrwxFY3rbRUk
 a62NWntxsKFOeuM/jIXWBcc22/J7Nq5uVHZ0DJn37/XTBkJZm99t3cHdZ9dtM37lEqa88lzhezW
 rvozblZxWMSucrNUysnYLXV9U6u7RKzTJRuzzoodb0oB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: GXsroiEOLr7xFUCMLpVFL7FZ7Izp0bhr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX+Y/Btu5cBBDp
 Ls32IGpKAj9rp3lQ6+oYE4K4dVGK667qMopGOruvkvNjQmzC90zS+P3HjQuS47AlBtjgi+309uR
 MTSdlQWetvzi0DNNh8ZGgGM6rL73I6YYwayArkOHqYFi8MdawnLVGGT2joQRn9M29QZwjugAbrr
 B4oHFIf9kgJegbKrjBQaOi4Da+LD95epaIYE9BGlH/tJVrjNJjAwZQG9E6Oc7pOtdGdTssBRdHK
 ksfYFyqgBwFp5KhmvYd0ekZOaeJHbOxJ6JD76PZ0v7N3ijigt8l8fXsUSE14WItl44zeIKjs/qR
 KT6aNfYGxK7BJfaHiswzt5xm/MgAuNxeNiDrutiCtGmWW+5DDzCz/SKGlAQXVG105lVpgvIOmE9
 Qvs6hbTiYPLThvOF9oIxMrNZzn3nHwjcQr7/KjglomQMgZ9zHNgq7UP3SbTeEeeoOmv1EZVQOom
 nuH+M3Ob2solKKdx92A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX9v1CDxC2hLwV
 vyEAMLTxzMizdY9YcIxrkUa6thEMqRc4nwz93aCZ8cF6vGc0Yr6ypzlmubEsuZbJVaN+Xg+cAll
 J7JvIAtDpP6yiUyeFKEWxd8Hjh6oEMg=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b218c52 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=VFyZVMh9rlY2QtTs7IkA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: GXsroiEOLr7xFUCMLpVFL7FZ7Izp0bhr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The dragonboard carries an SMSC USB4604 HSIC hub, but with the HSIC
controller undescribed the whole HSIC-attached part of the board is
dead.

Enable the HSIC controller. The USB4604 hub isn't controllable through
the I2C because of the board design issues, so reference it as a simple
USB device, describing the reset line.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 27 ++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index 083fd8fa0aea..02183b37ddbe 100644
--- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
+++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
@@ -158,6 +158,14 @@ &mdss {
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
@@ -487,6 +495,25 @@ &usb_hs2_phy {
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
+		vdd-supply = <&pm8941_s3>;
+	};
+};
+
 &usb3 {
 	dr_mode = "host";
 

-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392242;
	b=Ufa4+PFttbd9tsGBsNsNfAp2iG+NmFegx4hNEjFFd15czTnaja5tVmcjIJFsEI8TJq98
	 ue76gSu0OTZ4Y5fySINLwoYaXP5gb+vGs8Z3FfkuXRy+b/47HeEeWzYwsc1QJ0rlHS0kb
	 dZzEEXAYF7nlKijMNEDwlUyzpqLLKdWNipHqffUAzc8eByq6A/8ipHASO83JQUUZPRmpg
	 QiCTtT1FxEfm1lhoLy5fH26LTapyH5vLh1LADA5urOPQYAoli+OBSNy7bTx+JmQPS/quJ
	 r1PfcNy2Rqvj2eDbR8RGjMP1GmQdVYNx2jdNl0ba+Xa1Fhe286NJf2nJRMKl3dun2YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eetss0JreCRXGqf/SbZZdBUmZGxMb/JUJ7E1CY5tuoo=;
	b=CoRacvgXtKdwogyGndxHul1eWkbd2ZmdXSXolvQfIfALQ3C84nFSubKBUdn/1j055ZKw
	 045RI7HYtSabXHV3rJWE60aeLiBC/G+flbot4CLv1gIH3MsA+EJKOeSS9/rkMQ08uGSZJ
	 UAh187FkdGDwgt5fHZKiTA/V3B8Dw0BGa9EF5Mh7aF2oNILwo1+cEVIWpPhO4FPCB5NzH
	 YVyE/YdKjd9pf+omInkVjKoWImuArcDt1WqaN/PTNFeCeYTMKeCP/Eo7RZQzuAdSNsHcb
	 zOXqHVcbPc1eqDI07vRzbnPmyOBW9cTieOvxl46LVrxoZLJwGRESq6U7UR4r68ETdOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Dya/nD65";
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09F7606A33F
	for <linux-clk@vger.kernel.org>; Fri,  4 Dec 2026 13:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A09F7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dya/nD65
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so414139b3a.1
        for <linux-clk@vger.kernel.org>; Fri, 04 Dec 2026 05:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392241; x=1796997041; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eetss0JreCRXGqf/SbZZdBUmZGxMb/JUJ7E1CY5tuoo=;
        b=Dya/nD65DJGK3NOwWYgaAba4cGuscs3WFCdyjE2knZRt5i3u2kr6GNNxuVyxEqWmXV
         g4OQKrEZsCCwBuMJHo72ibliyATynWJeiJdP44lWt47VfRd65GJWK76UrOXI9sZzNs3c
         Q8iIerl/vDGmj/VubmSKoY1O/UDAkXSZW1HmNdaN+EyguvS5q0aMukc0wuXvuVM6rlFj
         72XTdiTWABqczLl33EBGa9UjaJMONUVPoH7KiaJTBLSEjxzIQq8wint38pp//kAU5tLk
         vsYux6EnSZdhKLMaV4hgjtUOrRoXVTwjEKQj5xxaKU3Xn6kabfPbQXeGm1NsBWNwGlAg
         bvfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392241; x=1796997041;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eetss0JreCRXGqf/SbZZdBUmZGxMb/JUJ7E1CY5tuoo=;
        b=TTGc4g/IGuLD4Ma/h6Jz7amFk+6hCLtHAtG/aTiElrgIfI2rJAQ6CyUcUtCr9AVqhR
         xrHMpWnrBBFQP3xFJKCe9TaOTm8gNYSx2286CTTy58c2h79mFRkCxT/A5034JtvGoU/9
         x0RIyb6mJ5yVgWti8sYOOy+YCy+WgMxz26vWYBPEMVek3dADMWH0AapMqbs+pHU9tiLt
         gz1Jq3p0zRwpTklx1bgg16nbSCZY8n954JJQccB5dlfHwDvGIzTm5CKfY9BKM16dXuru
         y/a91fNAQNlemsJPhhCU4ob4JEqHbZ+GzwKxEYYvk+sl4iyS+0sEFN7MXsjlJGD2/ViR
         TJ0A==
X-Forwarded-Encrypted: i=1; AL+hErHGPq0kfeOYixGqiMqv2rz0bOalBjdpiuXpksY61rocTq6KpPIYknpRxfDv5bRkAn3XPGiK66vhEBM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qifAxfnl3nVoIrWsJe9jszf7VMUmR1oHdT+Zokww9LLz+tF+C
	sTtsNx4VmuvuPrLE09i5JqfmvtlnXfnIgUrRJKyya284bnJhAv5sGmg3
X-Gm-Gg: AZFdTZeO90PrSp4b2bTJxDw7s+mIsDdq+LBiItLVrH/8N+d85kX5e3zSbO1OS+GAkzl
	BGp8/X/WCad21xY6UllnpIShdHGvOTAngYPjFwlEVDJi0cAVv/wbSR1Qx7fm0JNg5d74MVQblwT
	CoOhGXYX+wXkXRpDr0is4tW1QNTsxK82v6t5+aKovWvnmeDgXk5WIbnkmOv2PINT6fZhiwC0g1l
	Y4WrcgSuQ2eDrZcXfJu7joDMMWPk/IIJVeAqZEhJg7TSFRNPrfkyNQnYILooLIGUbpZtiI11Afk
	pzdXvudQZ8J1mfwlutSNXOZbTQJKg1ECph5W1XTYYfW4Fc/OO81eWlGZTd66dMQEA2zFXAxDc5A
	T4txBSS9XBNC51Z0Cs+j4OrY0PFcq2Rms0LXoiDo5XAXQxeWvFPVWE5MpX8TpPUTUWswBpz2/sj
	KRe8bCXciV3n6d+8rCbYJ8LuSjgbTgB6M4Nm8peZ6DSI6PKOmwVqTxCiOiVrQUcHfX0Cy9A2uD8
	eFoZgD/Lpi1Bu8eX8H79Ml145MoeFkdTCQmbnO0NOtxEDIgjpcfSsEeMiTa3I3UHgaqvozfph8d
	34CUg9bMVChPpzQmDXODVA9c0sxr0luqjUc=
X-Received: by 2002:a05:6a00:b4c:b0:892:fae5:f979 with SMTP id d2e1a72fcca58-8de2e7c3d4cmr1938663b3a.55.1796392240815;
        Fri, 04 Dec 2026 05:50:40 -0800 (PST)
Received: from [127.0.1.1] ([2404:c0:aa07:ccec:f361:9a05:2119:fd16])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1588796b3a.48.2026.12.04.05.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:50:40 -0800 (PST)
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Fri, 04 Dec 2026 20:49:55 +0700
Subject: [PATCH v6 3/3] arm64: dts: qcom: msm8953-xiaomi-tissot: enable
 front camera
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
Message-Id: <20261204-xiaomi-tissot-lkml-v6-v6-3-385bf76f42d5@gmail.com>
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 Hikmah Gumelar <hikmahgumelar@gmail.com>
X-Mailer: b4 0.14.2

Enable CAMSS, CCI, CSIPHY2 port, and the Samsung S5K5E8 front image
sensor on the Xiaomi Mi A1.

Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts | 59 ++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts
index fccb9c4360cae545b52fbff06bc5ba024a62da75..3fe1a2486bd132bccbaf18d71dbde93a51cfa2be 100644
--- a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts
+++ b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts
@@ -76,6 +76,57 @@ vph_pwr: vph-pwr-regulator {
 	};
 };
 
+&camss {
+	vdda-supply = <&pm8953_s3>;
+	status = "okay";
+
+	ports {
+		port@2 {
+			reg = <2>;
+
+			csiphy2_ep: endpoint {
+				clock-lanes = <7>;
+				data-lanes = <0 1>;
+				remote-endpoint = <&front_cam_ep>;
+			};
+		};
+	};
+};
+
+&cci {
+	status = "okay";
+};
+
+&cci_i2c1 {
+	camera@2d {
+		compatible = "samsung,s5k5e8";
+		reg = <0x2d>;
+
+		clocks = <&gcc GCC_CAMSS_MCLK1_CLK>;
+		assigned-clocks = <&gcc GCC_CAMSS_MCLK1_CLK>;
+		assigned-clock-rates = <24000000>;
+		pinctrl-0 = <&cam_sensor_front_default &camss_mclk1_default>;
+		pinctrl-names = "default";
+
+		reset-gpios = <&tlmm 129 GPIO_ACTIVE_LOW>;
+
+		vdda-supply = <&pm8953_l22>;
+		vddd-supply = <&pm8953_l23>;
+		vddio-supply = <&pm8953_l6>;
+
+		rotation = <90>;
+		orientation = <0>;
+
+		port {
+			front_cam_ep: endpoint {
+				data-lanes = <1 2>;
+				link-frequencies = /bits/ 64 <420000000>;
+				remote-endpoint = <&csiphy2_ep>;
+			};
+		};
+	};
+};
+
 &hsusb_phy {
 	vdd-supply = <&pm8953_l3>;
 	vdda-pll-supply = <&pm8953_l7>;
@@ -169,6 +220,7 @@ regulators {
 		vdd_l4_l5_l6_l7_l16_l19-supply = <&pm8953_s4>;
 		vdd_l8_l11_l12_l13_l14_l15-supply = <&vph_pwr>;
 		vdd_l9_l10_l17_l18_l22-supply = <&vph_pwr>;
+		vdd_l23-supply = <&pm8953_s3>;
 
 		pm8953_s1: s1 {
 			regulator-min-microvolt = <870000>;
@@ -302,6 +354,13 @@ gpio_hall_sensor_default: gpio-hall-sensor-state {
 		bias-pull-up;
 	};
 
+	cam_sensor_front_default: cam-sensor-front-default-state {
+		pins = "gpio129";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	ts_int_default: ts-int-default-state {
 		pins = "gpio65";
 		function = "gpio";

-- 
2.47.3


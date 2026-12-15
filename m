Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341704;
	b=e11ujs1S9CZUqtHokavg7Cfq8AtjjDjdBLQICxkBS1K5osJoP6fQlLO0smShVg1AdEj8
	 kCEqjGGgIH9sGMSoRQuZfzloSehVLc4kA9UjRgSzEJyrsVb4LAeS5ZQMzvjWh+qZvodfb
	 +yFQ6h3qQxLuaEa/tsR6uE7O5KC9Vv8jqIX7OOHUKcA6NubdXrlxWahtHiMa0TevCjjsg
	 p71YtW+H86gLxorIcU4dUU+qV0lvtOuc0k8b21GHCjwiPmZzdCBsCqurn9jnm7MXK9oXD
	 J5FYUYd0lOdSU/Ur51SNU+aneSHH+kRuILsPhWL5WsFbgEceFfz4tpk6QHWjMrE3Y2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ysQfUeenYrOsGk4+mjMlsCcwILDaYRhV1M2QFtDaU6I=;
	b=IpNDTEwM6gpnnemZQd5a3mZ0U/uTnKJ62/JX+PK5GOl+9oJK1ausO8ywowQMqO2Niilq
	 Zkn3Dx96RRUCZ6ZdOnKf7Y6zMZqOdlC5Gf4BoZrTidnFrI1OKbw0p3EODGRvrDXeBE8pX
	 G9GPK1gNFpKb9rmoQIKHzdnNgnzJ8floYzjle+yHPC+5+XmwQApneTLjGb//cAKOKEIR8
	 7WiCX6o1wTeBLMeQNwgN7fhaCJ0f3OsDC7SHCSBHDKFFrUhWDAct+CLHQLo4WcGPRS2CE
	 nLpUDUhPKcPfPvPXONFl5KbgFzmdO4eBdGJ7ZdUv6VOBkFlDlf0uORx/BUjMdh/ugWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohFRxZUY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ix0BfrFj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD95D606A321
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD95D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohFRxZUY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ix0BfrFj
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ZD31263495
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:35:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ysQfUeenYrOsGk4+mjMlsCcwILDaYRhV1M2QFtDaU6I=; b=ohFRxZUYyTisCIMg
	0x3r2iaB6rduL1IoQ6u4juIKjH8hRKKSXAZnM7LrVvdc27ZaYxXn5Dnqj+7IRjLM
	lfVZD9l424PSDzarZ2UIgAGnJhW7atmo/ijjuYKxLbwUaz/Nksv8AC+/RPyAOLiS
	xYQv3XGtD9zIC+8ksLgXu2yhSHZYTpPakspimWN9qDwu2vV7ogov5XLYE8QjdBC0
	Cf3afzrgZzYzuzszMtfi1xYyUaDjMzTPjp4SNzkwvsB3odR9E1iYX20h0AUR5fSm
	+WxsMyPAo5jhXo7nus1E+vdvWphccYXocVsmbmFr4vf3DUxGLewgUgDch/q6Yuml
	Oc1p/Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf31u1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 13:35:02 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so767512a91.3
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 05:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341702; x=1797946502; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ysQfUeenYrOsGk4+mjMlsCcwILDaYRhV1M2QFtDaU6I=;
        b=Ix0BfrFjKyIFTsVNLbe7a0jLUnWk7EMuFypf+ebRnehn18gFCSks7PfgHcDl2nkRsT
         sm2dPLSCkKIe2h3YMH/4LvJXdCQ5cBBck/mN42BNIQ+Rv8DMdTZHXMv3PyeJORSW0pw6
         hIFjvHlARnEtJmCpOy9e0X2/AoHxhy7QK60+bWK6xRMkuhTdh3W7ljDyblyCx4df7Jc2
         CmogcIprgEf/3Xd85JdVzdSP7JVK/akr9d9Kut/lxoSe/WRHcg+mOFfVZ2lUmU8+J7KN
         QOCzVIK1D3ftMPTW6HLAY8R2yZraa4/49LCgLvrvaPgx2pPYjlIVlRFCd5qqQYar4TFy
         NhvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341702; x=1797946502;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ysQfUeenYrOsGk4+mjMlsCcwILDaYRhV1M2QFtDaU6I=;
        b=USUofptucAPZ6ZEcfI4d76+xeoqHUYOP21ZHYCu2t8hhAxdtmqnRj7BGunMoLVAO23
         mU1vsthOhkQy5pkTlmryE2eTUCxyFrdu2BPW53DNQ9PfUlcgSFygUyyuE4QWCcFkqwsl
         Up/Ee+iKpwmlZWgpSAWeoExtyLw2W9tyxDhTTeikrBJe9K8O3id7Bng7TrDujEh4XvaG
         5k2ck9XuSaV2JOVVyw8gvVpuu3DWzyTDc9HqSI2JsU2n5IwjJgyp0MftdSuyedbZfYeG
         nhN2Qcf/Kx6qTEhMwWB9pJ67H3OKIXy7UKEglzpFrb8Lw0rX4ycDrl6WLvw2eKn43nkE
         pVyw==
X-Forwarded-Encrypted: i=1; AL+hErGK5c6f1IagmgoHZUB+DWeX4d2f3oWwNynKCc2zKSwHeRixaA3sLWtpNzijUnaaEG8EkJJi6WC9u2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrIwnt77eTXzVxXojvInf6tBfd7557MFKhMYKxOrVieGMVJMOU
	e3oCsVhcXNM8zMok4aXVEmQa5YNzjd/XcaeXzicTsKlAt6qpKrTDchIGfvxx9xDdFjllkb5JNPf
	sbGWdcFntrXeSRCX/bNI/Nvh8QWZMfqrmGsT/FeEa6CTz4sL9D09M6a5XUYCOkUNvDMW2rws=
X-Gm-Gg: AZFdTZfAfbbnOj6T4o6xjXva3rsTifXRw/LtA0mAv8unldRkYI2xNh7enUFGXtOaBxW
	r4TTWb0FDhKsjM4Ox/BjBCSkXiyUVGxxme2FpV4fXzwTEKM8b/M5VT0KUr+6hHqxnmpzD1K2iio
	OY5MV4leFJfV6S5ilH4Yi3iIypmUAeCdUTrKRGVqKXRwNKvXmrtR0FHuskuJaEvu7yvF8elsCCr
	uCDexfb7Jc/XzRKWKqmWEkteovDOHs9oT9I3Sfz7UFBqcp4HtBnasjV6baMbL03AcnKWWu0fzzN
	HBNtQO8bkJWDFithx4xYBMVcFgolm3LYUxWR8wd/vjvkgMXecHaiIE1evopUiyhOV/OwDRvkYut
	FgpQWHoqwUCS0td0qEtLPf9BSGlMJiVxSe0cNAORgfe/XXjoeJOgw7fDeS6AXD5DI+KGqbM2U/Q
	==
X-Received: by 2002:a17:90b:17d1:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b931af3602mr1811571a91.14.1797341702104;
        Tue, 15 Dec 2026 05:35:02 -0800 (PST)
X-Received: by 2002:a17:90b:17d1:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b931af3602mr1811336a91.14.1797341696936;
        Tue, 15 Dec 2026 05:34:56 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:56 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:41 +0530
Subject: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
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
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=7409;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=QQ9KHVAGfXnNfcM1u3abYws3jtO+tAi3MZguVKEFpvU=;
 b=Fv+Tp9eeIx9PQwx0tqr3Ht8p4gXloizcGqUad+Ukx0D1F6jVmNOx7d6fYbzkjt3nPvlalSt4L
 /VTTJgPOSWSBNG217VAo4DNEF8yHSLtr9+sJsEGCpeZSgGzdKwaN3g0
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b214206 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=XUNVTBDge4UIHmuBCOsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: pkYoza7MS-o7bsqJm6HNuxP-j3D8le48
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX1WSr1l2XxXJw
 rSh4gdu3sCoU7UlVQ0T7MpZXbnz4tEK7c6IUKIgP1yiStpYt3NndEMuF0uX3spoNskD/+HYy0Z3
 sJ3S1w5LyLyyKJSbV5z1jXio/jo817Y+LO3ogwe2zc62EGoTRp6phsbcUGkGSaP57LvQ3Cyl1cW
 iUaDG4QJT9f56IrVp8ng0I76rh8ajBBGg3wsJrp3jEsc0GLhLYePs5rE4RdIboYLM8iIIEZUn3t
 fjZ/vuMfTZkXHZgkAeBvgzebMJ6ItvPDq5DLAsLC0vvwPrG274+GxFWolk4tMXhvZA5kppqDHao
 AQWDQqfnYdzcfARDIoeoOQYh7jrU+gipKZrbdo0wCnAO3Pi51hRh6Z8HmRdgo+D1T4peeFanFkR
 co1LZDu3djoKYZuif+9/BvJeDVE25OiPrswMtdwoHhmv5qkhv4W4K3YhgzevyOECkXAUdJRd8xT
 peqApH8nWWASj6uvtWw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4A22/IwoAGnG
 35GJ5v8IkNF6vL/6aJocI+xkWG3WsygZCSni/RcdFhs3ON/9wxHYg4nXbCqZffwmCRSMS5sjgyt
 f1+3TY6bpaQTrSjXMbD8Nyar/vVbIbM=
X-Proofpoint-ORIG-GUID: pkYoza7MS-o7bsqJm6HNuxP-j3D8le48
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

From: Haritha S K <haritha.k@oss.qualcomm.com>

Unlike the CPU, the GPU does not throttle its speed
automatically when it reaches high temperatures.

Set up GPU cooling by throttling the GPU speed
when reaching 105°C.

Introduce a passive polling delay to ensure more than one "passive"
thermal point is considered when throttling the GPU thermal zones.

Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili.dtsi | 166 ++++++++++++++++++++++++++++++++++++
 1 file changed, 166 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qcom/maili.dtsi
index 2305ca2753de..535146abd4cd 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -19,6 +19,7 @@
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
 #include <dt-bindings/soc/qcom,rpmh-rsc.h>
+#include <dt-bindings/thermal/thermal.h>
 
 #include "maili-ipcc.h"
 
@@ -6575,9 +6576,17 @@ ddr-critical {
 		};
 
 		gpu-0-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 0>;
 
 			trips {
+				gpu_0_0_alert0: gpu-0-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-0-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6590,12 +6599,27 @@ gpu-0-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 1>;
 
 			trips {
+				gpu_0_1_alert0: gpu-0-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-0-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6608,12 +6632,27 @@ gpu-0-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 2>;
 
 			trips {
+				gpu_0_2_alert0: gpu-0-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-0-2-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6626,12 +6665,27 @@ gpu-0-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 3>;
 
 			trips {
+				gpu_1_0_alert0: gpu-1-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-1-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6644,12 +6698,27 @@ gpu-1-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 4>;
 
 			trips {
+				gpu_1_1_alert0: gpu-1-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-1-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6662,12 +6731,27 @@ gpu-1-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 5>;
 
 			trips {
+				gpu_1_2_alert0: gpu-1-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-1-2-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6680,12 +6764,27 @@ gpu-1-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 6>;
 
 			trips {
+				gpu_2_0_alert0: gpu-2-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-2-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6698,12 +6797,27 @@ gpu-2-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 7>;
 
 			trips {
+				gpu_2_1_alert0: gpu-2-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-2-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6716,12 +6830,27 @@ gpu-2-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 8>;
 
 			trips {
+				gpu_2_2_alert0: gpu-2-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-2-2-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6734,12 +6863,27 @@ gpu-2-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 9>;
 
 			trips {
+				gpuss_0_alert0: gpuss-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpuss-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6752,12 +6896,27 @@ gpuss-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 10>;
 
 			trips {
+				gpuss_1_alert0: gpuss-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpuss-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6770,6 +6929,13 @@ gpuss-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		mdmss-0-thermal {

-- 
2.55.0


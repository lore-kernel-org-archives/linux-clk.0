Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360721;
	b=zXc8SQ1a4TVJ6p57otwFjdRtxtw7rC6iak/9BNZa1QMIrR++t+WBut5F9v+xwqvy5+kZ
	 sN79aGAOs8uw+UTOe+fRacDTBNqQXJF2GDGlxgBaCRbA3DUgVJEoGoISw38WFGrD+M8gS
	 lExYSFQxxG7Nfyz9+o0MjSt+bNR5x2z/PMrY7/EjIoKHzPfcZIcIsrYIOwcr9+5FJQxRk
	 wKk2w7a6rTagWc7GnQ09D836uZnl83LnYj5MqUdVXrSextZxWjoXDwFda/BIl52lxukaS
	 TYiTibMOSDn7XBtHWoTYDcbPL+Ctkm3PerI2iet02HLHAqamoK6aV765fgVlReQN5xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eA68OnAmRMwt6Oa7SIgH4rseOSK8cOsV7tBxmJKNmq4=;
	b=GJG6BxT70Df3/BQUlsftq6zzrUV3EcO/rlnM00jHjw83B4UXuJq0PWAxwPtxiF+bmYuF
	 m/hk8ilzdYOVx3i5vkaUZZx6bOjh8B6bu5EBZYmTXDYC5YcvFn+jZOPIAC2dILjQqWUnl
	 y16QEUBprORwY/V3xWo7bt8WCAS0ZyV+k5JCbFwDUMWGfTcP6YMfUwJfwE97lx1nLkczL
	 fT8+EkOUY4AtZeLNjTpxCgYHnSNpPEqGNUYqj17vGWOtdbO9jy79In8rzSdrt39SHof9x
	 JbcOgE4S+mX/49TxGf8c5XdAivH6sKdUw8qVQfXQdD0A/Hy/MsRhS5GnPULYNmR/Jvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DeuI6Ukd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XSkR6Y/F";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72409606A32C
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72409606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DeuI6Ukd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XSkR6Y/F
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwKvW1406959
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:52:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eA68OnAmRMwt6Oa7SIgH4rseOSK8cOsV7tBxmJKNmq4=; b=DeuI6UkdhqsxbyQ2
	pBDIdJhKy1FHniCCZR+gGZjbabV5LLF5PejGd1vfmbLDnkGiTOpFdVAxjvWZ7hPv
	I+g8aBX8+eViRIIN19QqY8EacGs8QfFvjH1jLbHeP2KpE0tkBRF8TAVeuDrUBCI+
	sGjGw+wWbxc6MUm8ZqRIvQgn8lrnlmkEMCROA+AS9ypFz02li688yaPgWEHqu/Fz
	ckR3xHYWbhxKIlrSpl+VxNXASEJltTEepl1sx2xTFaNtnkhCqb+0JhLFpaN2HZff
	JekopIZEaCzzHa/0t5V4ptx0ZoZ+w176s1Ce1PMT9h8O9040oMeZ38/Wlypl3w4w
	0EEPGA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bdrj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 18:52:00 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602c9d9e1aso15847841cf.2
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 10:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360720; x=1797965520; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eA68OnAmRMwt6Oa7SIgH4rseOSK8cOsV7tBxmJKNmq4=;
        b=XSkR6Y/F9qSmPRCKUyoNqxkTDvdh3ZuFyQFdXtrmQPQXROhqDUfbJE9xbFXM+tmbwY
         ZcaX8QAsVSWb/4tqiH9E7B+qyn38fh5A6LiZGv+zaF/JpsIT11Bc/8zA15k34VAAViaj
         lDJbaYTR9LEwByhUiSX1aNREEwtKTqPBEhpVwbmOTIllur3cAQDk7vT0fNXO/dS5eH2+
         YiAQsJPdpYrzJx7g4rOHxXTSeqTeOX/NnqhWgmgtA15XtEUWWBq6LHfcssFL0sDZuHDU
         Ca292hMD0ElFVf8D1N3f42MLIoC0VxFseG7Lfln4tEkD4rmm3B7zCbOm6hQkL+Hjx6BK
         mYXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360720; x=1797965520;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eA68OnAmRMwt6Oa7SIgH4rseOSK8cOsV7tBxmJKNmq4=;
        b=FO8kEbixAIvb7vSjXaZl/pKUyffIykPnnqLe2DJHwMqJ/AkqQwLMF7YoZl/AXgq5Dc
         /N32PEQ5obcmLc7KdJ/h84EV59nU9HbDOEVwAipo4U72MBB4IyK+GeVIv+NZHq+FIdFE
         a8gUY6Nc4ZI+EhKX2sm9dzmf9tKkIzRB2xjgr9n9I/fRbS+3Yiu/GF8f7B5iIHQegzfA
         5HEvcs/MQcrKfKfCGwTwb2CmaeiF5QKiuZ8kZANTtNom1M1x3GmFBbGkoC/2NAIo2LIu
         1xQybX+8PQ1X7+HjWjEIpbnpPkvCo/g5Bji+cl5OkRwu+sauG+ggjv22nNaeM5eT+Kc/
         tRsw==
X-Forwarded-Encrypted: i=1; AL+hErF82WJ95iTSmMXxvIKoMAxzcaA7Y0yBiUxjzZrlbdZQrE0Za4gG1OtGICvap4XBK4zR29YCv9+tazk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2VUxaxHaabZ93418zGBTUou68018da6i0ECPhf9fvpON4RiuP
	M8UG3bWYNFNEPyqxKtfvK8peFLKYD4bcwhYOUvGRKDZkg56keR8VvYBf2m2jzDppXPyz1tGJWP7
	JCbm1UvUk9n0v5viu8glqC8Cjo1/7UByXrPLl8nUwqNafR6JVTdegV/u5BfxZPXI=
X-Gm-Gg: AZFdTZc4ZO8op85Xn4qzVMq4WpVnzxRr8N8AP7gbRrSWilKOZyttVLAixseV/uuS3w3
	ghQygE4ZG8p9KhySPqu3b/FtOJ7xpTcVRa0UYcUhDVhXyBorjMc9OyOLycXyNZ7RFxmkc/qpsLD
	N3z0qH7JBYBZBh99Pm9TD/eqVxLOEYd9y90Obe3U7A3Pto0AyYWmAtmfvnBblp2I1LKXhfeRUjb
	U3aa5vPyUwj6cxEz5iuac0VP+BLr6cPuJHH9Tel1qTzoNW7H7ap70stFaRL/EeTyqmNItVs0nD8
	xJS7ztBK9OQyUjBe6Q4tpdDFRWSmnqLf8tZxzYsq7c93RiK60G0DxBBNiwyXaQia0AaAaot51Gr
	yDDhkWgdnmDUYCiOOYpxA18/kyjkJ8BZ8+5n2yvmlz6FWka3APfUbhLdY/FLswHtF8bjsGbC79o
	C/8fII8mLWc1Qc8R/8m0jHK4F9NpIyuEhIP631eB10hkc7nkfOCRrwFPWKzNr0oeBZoxT/8HtG
X-Received: by 2002:ac8:7646:0:b0:560:2144:8d5c with SMTP id d75a77b69052e-5603dd2a4a9mr3980221cf.71.1797360719720;
        Tue, 15 Dec 2026 10:51:59 -0800 (PST)
X-Received: by 2002:ac8:7646:0:b0:560:2144:8d5c with SMTP id d75a77b69052e-5603dd2a4a9mr3979831cf.71.1797360719193;
        Tue, 15 Dec 2026 10:51:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:44 +0200
Subject: [PATCH v2 7/8] ARM: dts: qcom: msm8974: add the HSIC USB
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
Message-Id: <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3343;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MZjPOCH1WK7uz4ZHwyK5vabvVESnMhNHdS8z8qMJAdc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw+LOnHoNsmgCrgD8qm8iZ1La7Q7D3I8ukup
 nkNIuLfAU2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPgAKCRCLPIo+Aiko
 1bmOB/9kt/vsOJUZWYVZoeG9QmdKj2GN5xr1D7JaYzsWlW+ADuW2MOay328Vde6NV0MtceC0nHb
 T5ILFILohMmPBmU1Hqpl8qgohMVyrtIfTPxnrych6Jzik9H95NNTPPF9IcgDX/KqP+l0snKhLLK
 Ri+jgb3LXFPdeJoe3j8vhhXUovW6VuGRAZIg4JAPQQc+fjREzi5DiS+FKb9fHDpMT+s01kaiTl7
 nMrQ3gZRq4vJH2KPdKhY0LL0Fv8y+iO7A0RniBmdz2la4G0HO0m/HxtKlg/d5JU0rpMxXk7QoBx
 RMsT1wcDAF22TksUu1ZQttLUuA27QF92+qJ9mjnYZSdD2zNq
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX8VcChOdgUL+H
 Tpa1lnvDLcDiuji7L5GSaxU3/uj+DDzkgv0xgUfg3ULOkjMpnfS2A1zs+dxhmKHhN4hVASCapk6
 7JXQeaYGCC5TGUVs675UHmBuhcInLHb1EQbXiSkt+W9oJ0GTwm2j9UZCHk7cEX8CS8HLMzUHTap
 dV1I996w0A2Ka45LQ/ylMx+FwPMOqNqQo+b9XQKzqNWnIRagkkHhedjWjcc4k1aqKQjglcZH3hG
 qQTs4PrC6EMg8CFImPL6sXpdGCW/QAZOfMZ4f5iu2aTqdZ9b/qm2d84gxr6WTvWSwDNS36cFTGb
 /x+SaIN8z+t+YFyRX0W9pU4qnHHXDG+o3e+bAt63Pq3ppm4UeQNdJfCxGDvTEG2/LjL+IFHxuGs
 f574lg0fe+BtudtySmFiL83opaj6tZm+j+uYwk+NG9DrSbU+5cyhnACIfdXKktDHJ2Lk84ov/AN
 Bb7L96JBmH2zvcMA0Hw==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b218c50 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=5Fa8TnEhGjnZuDuQp3UA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX2okD3f2jXrMy
 pteCWhbCrdRMcHBGJVzq7TpLgI+uZXA1gs1i7csU4sh/V2xSk+RXoNi5toWoCY3quCHQYbvHeGs
 PSEyFh2ySpLB0/NyYQOMmacu71nxNy4=
X-Proofpoint-ORIG-GUID: Clfmmk5a1sevCLxHmdNeNUyWqmiK2ZNz
X-Proofpoint-GUID: Clfmmk5a1sevCLxHmdNeNUyWqmiK2ZNz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The MSM8974 HSIC USB host - a third Chipidea controller with a
dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
described, leaving boards with HSIC-attached hubs or modems without
upstream support.

Add the controller and PHY nodes. The PHY is a ULPI bus driver present
inside the ulpi subnode. The controller requires the VDDCX corner at
nominal or above while operating, as voted by the vendor HSIC host
driver; the vote propagates through the USB_HS_HSIC GDSC and the GCC
up to the CX rail.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index 4c7a46e92d13..6cdfb92ca729 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -779,6 +779,50 @@ usb3_ss_phy: phy@f92f8830 {
 			status = "disabled";
 		};
 
+		usb_hsic: usb@f9a00000 {
+			compatible = "qcom,ci-hdrc";
+			reg = <0xf9a00000 0x200>,
+			      <0xf9a00200 0x200>;
+			interrupts = <GIC_SPI 136 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 148 IRQ_TYPE_EDGE_RISING>;
+			assigned-clocks = <&gcc GCC_USB_HSIC_SYSTEM_CLK>,
+					  <&gcc GCC_USB_HSIC_CLK>,
+					  <&gcc GCC_USB_HSIC_IO_CAL_CLK>;
+			assigned-clock-rates = <75000000>,
+					       <480000000>,
+					       <9600000>;
+			clocks = <&gcc GCC_USB_HSIC_AHB_CLK>,
+				 <&gcc GCC_USB_HSIC_SYSTEM_CLK>;
+			clock-names = "iface", "core";
+			resets = <&gcc GCC_USB_HS_HSIC_BCR>;
+			reset-names = "core";
+			power-domains = <&gcc USB_HS_HSIC_GDSC>;
+			required-opps = <&rpmpd_opp_nom>;
+			phys = <&usb_hsic_phy>;
+			phy-names = "usb-phy";
+			phy_type = "ulpi";
+			dr_mode = "host";
+			ahb-burst-config = <0>;
+
+			status = "disabled";
+
+			ulpi {
+				usb_hsic_phy: phy {
+					compatible = "qcom,usb-hsic-phy-msm8974",
+						     "qcom,usb-hsic-phy";
+					clocks = <&gcc GCC_USB_HSIC_CLK>,
+						 <&gcc GCC_USB_HSIC_IO_CAL_CLK>,
+						 <&gcc GCC_USB_HSIC_IO_CAL_SLEEP_CLK>;
+					clock-names = "phy", "cal", "cal_sleep";
+					#phy-cells = <0>;
+
+					pinctrl-names = "init", "default";
+					pinctrl-0 = <&hsic_gpio_state>;
+					pinctrl-1 = <&hsic_state>;
+				};
+			};
+		};
+
 		usb: usb@f9a55000 {
 			compatible = "qcom,ci-hdrc";
 			reg = <0xf9a55000 0x200>,
@@ -1701,6 +1745,34 @@ tlmm: pinctrl@fd510000 {
 			#interrupt-cells = <2>;
 			interrupts = <GIC_SPI 208 IRQ_TYPE_LEVEL_HIGH>;
 
+			hsic_gpio_state: hsic-gpio-state {
+				data-strobe-pins {
+					pins = "gpio144", "gpio145";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				ctl-pins {
+					pins = "hsic_data", "hsic_strobe";
+					function = "gpio";
+				};
+			};
+
+			hsic_state: hsic-state {
+				data-strobe-pins {
+					pins = "gpio144", "gpio145";
+					function = "hsic";
+					drive-strength = <12>;
+					bias-disable;
+				};
+
+				ctl-pins {
+					pins = "hsic_data", "hsic_strobe";
+					function = "hsic_ctl";
+				};
+			};
+
 			sdc1_off: sdc1-off-state {
 				clk-pins {
 					pins = "sdc1_clk";

-- 
2.47.3


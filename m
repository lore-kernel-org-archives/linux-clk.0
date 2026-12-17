Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479835;
	b=UcuQ7irMPM+G58jegndJ4JTOQDV2PsjSyO1P8DT3zrnOP13bnWoRMtHOSj4vZYpmyZ0X
	 FNo7FqS03U4yRMeLy9s5b7bP9nxhVVRAL7gM6jCo8O4SZ2k6ePlqdpTzkjl3Vvl4Cns27
	 XG6igOACCb3JQ0T5/uCN9MnSv+9VRmGYXy8uXw/os2nvlU65HIxgLf/UGft+yuOy4iPxv
	 4K0iBmbkf7kzWRqTSG4WzQ/X1TCgjd2VoxRrwEIOpe+5qzwbiXRq6mh1y4KSmV/RaE1UD
	 S587/o/KBIPErWpG9CTmotI6o+9Wi5folQBcNk5gK/FMW+WG6guqypkxcA1rb7lR3Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UWyXv7gtcCnpbR2k8YrqCTDTz6tChghXPqdbq+JNqpo=;
	b=C11fRVrzAu9nugtei8rtxjtY9JyM1im4+atRSKJxyetmyVy/iY2n0lTXjG94j7e/A1wm
	 ObzfHl/7f/PIkuFxaUBZoNqpqZczy01PkdhpCiA59VJ/qNSYyirH3aHDXNp96zXkz5rth
	 0WyMtGD6YK/U31VfsHJBg/drB3TsnklYPCCtteIjmSz9e7YoU06JlCz3mJ/EpQPYYccWX
	 +eC+BtZowwTRERt7ATclFm5x9N2nmdIYSKoN/kVFIPxJrhO8GBls7clhhsyADA1rjVfnM
	 ImRjHdZWqF1qbDtkr85mEDLm/6f4KqMmbRzCq7v6rD2YgRESjQVbvaB37nu69JoapHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULgnS2XJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WafD4D2C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209FF606A320
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 209FF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULgnS2XJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WafD4D2C
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bHTh1849692
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:57:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UWyXv7gtcCnpbR2k8YrqCTDTz6tChghXPqdbq+JNqpo=; b=ULgnS2XJODhwQAhk
	d8d7nBUmZxCfZrdO2k+IDJiE1ExRUH9aNDX5qJVUGKk5rTAIZv0B10SZT3BdfqAr
	81h0aT+Ub07fRRgZPtflbHgNevNEhGE4tCUs9dIKk8jaf3LDnhlA2Ul0wf01ZD+a
	fqAmAcz0nokvsl4F3bpErAeg55+FJxJYtLwj6ON9asnty2c33mEkqNHD10fmGBQ4
	Vyh0f7v27/G3APG0kqP/TTKjnQB44ic0mvqMfe4zKLFQnQq51xp9qtSPovs5FTNA
	SWsGSpwzaHuKmKlJwfT/6Ba3RpkmTgPvyCju/ihFnn0apKIgxpY+7LcYiVV9v8Uz
	OesglA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxjbk2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Thu, 17 Dec 2026 03:57:14 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e052d513b9so244492b3a.2
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 19:57:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479834; x=1798084634; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWyXv7gtcCnpbR2k8YrqCTDTz6tChghXPqdbq+JNqpo=;
        b=WafD4D2CRfdGh63xdFHWsJ5KEAvIyLVmRxHrBYCPv8KVBx5McA7hSEMXwN65zn8CYy
         0Yq+2he0vMpOGTwBuAmmr3f2woKQ8e3MWAGRxyiFiG0989W6Ahkos0HX4BZ1XPL0rVdZ
         9oNxjczbyz4hEhNZe6ygj67A04OVSvOROj73MplLcDgCK01+ON+7AtiSJfGEhoO7AnvO
         lQbELXSsIUymTvU1jYcONqjbUzmeUM1wBLIL0EDQexrp0ODWj/VmNcdMCbaQzFGEZDU6
         VnbfoVR+y+KhA1HJhgABCE8Oktg5WazRyjByVUgllYLEPyI50jqoibWuryAcqiF9hFFa
         zVBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479834; x=1798084634;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UWyXv7gtcCnpbR2k8YrqCTDTz6tChghXPqdbq+JNqpo=;
        b=pOO2UaZxNVT58VYlmsEAbVZIfzw3lefIzFRJkLfY6lbHq93Ov1nawx6Rosbwckuv4n
         rWZyXLrsHc9OAIHoohmJtMqUAbyuxwWwlDdG0L0tk0fC/EiqfMSj8yUIXjQHycbFNNUW
         sl5MGSbs/CCGbe8QTrwJsS/PzpOAIJKgrXEFJ6JpflU8QPn8/tJpvoBlkOJ5QKXB4syj
         /MGMR/q6RcSMzPeRS0Kecp2xt5ak/8iidey4/O93/syRNeahp854YTE3EN9olNKm3eUg
         9CiEeAVIucKR/KVsMeDgA/Xz7mwpEZJK4ZIST6WhsBwFQD5SV6fPq3QCzqHwMFr/eu++
         upVQ==
X-Forwarded-Encrypted: i=1; AL+hErHXWkAtywVKDL0tL0hmukx+jl/pcvQ6KTNec+VtQLvcUCU6BkIDgn/xWeYLO4QipY3qeZo0MjDBsFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uENjosOACW4u8Ne143Vc1SsIKanQ4q3RQWg+g9Ugo9XS2MRYLhr
	mNgjsS/OvFBvgjmD3uV2FObXI6/gH9NXDpH9JcpsiTv3HO6E4kdW3lz4fE9QcMG3EBDrK8zW5p6
	QxI3IKkn1MeP/SHEggVh32MlYVZ7boOM612UihIe50k/M3p2+JPZKDm838X7h+2Q=
X-Gm-Gg: AZFdTZdmrzpH0AKI3gEc5okkxkpefC6B05T7y9/ZemAgZI8UrktOUv1qqRdfzTH1Ugj
	jjP4etNqlSS0P2AsF+IcBxiGRzEMx+ie7ntiPC0xAZLMX529dM325Cv/5F6Q3ptBhlPKtDTapCZ
	m9HVLNyQ74S92+lOq8htC2MBE7dzCblbfrrOgfTpkn3+K8mT19tXs1K7aT7uTiFsStykUAdCrB1
	ZKFBktvrSSt1VIJDRg5ZGkPAuUBbgt6nhWp3aoLxP3EFK4o5CbMEMskmetv2MRJV6NQK0sl67Yn
	AR9fWxsofq059I5dKhsda4rC9QUhQw4NLzugDyUVCbNGBMZScP8oivOZZzywMy68UtNh1S3GPDu
	Jt2miulT794r3j3K/RwQeK2xQfP5GNIAwUWlWwlQd3MdcUdkTHuZzJB763bKw7N0CeG4Y6cxDkN
	upYeYH7NHU
X-Received: by 2002:a05:6a00:1991:b0:8dc:b7d9:5f30 with SMTP id d2e1a72fcca58-8f2106261f0mr367129b3a.36.1797479833941;
        Wed, 16 Dec 2026 19:57:13 -0800 (PST)
X-Received: by 2002:a05:6a00:1991:b0:8dc:b7d9:5f30 with SMTP id d2e1a72fcca58-8f2106261f0mr367102b3a.36.1797479833501;
        Wed, 16 Dec 2026 19:57:13 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.57.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:57:13 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:11 +0530
Subject: [PATCH 09/12] dt-bindings: clock: qcom: Add Seca video clock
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
Message-Id: <20261217-seca_clocks-v1-9-9ecfc2684fc9@oss.qualcomm.com>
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
X-Proofpoint-GUID: 2_5ULQWoyCWm5dS93mHNVE94YOXAEkLI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfXyVTtmEstM4an
 3EmgC3V4zEOIrnXaA/Zaysvsw3DOfwpFw5k1n19wNqUPuqRVrM+yOSN6X1+ba4nPgJ4RwISoY//
 ec+mAe6do8S08t9EPqpZlEwfN9b/jhc=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b235d9a cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=GJGMotV0f8UMwZIcXioA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX/P34wvf+C472
 rHMDZRNCeNWCJEQ5uWUNYFuoMI+w2Y8Ml37jzaheXKV8lPRkElekBIfwo3RoOot9zXp7Ct/Et0O
 +MHQ8gm6O9shZCunkaGSOK1dCTRj0a1X5WHiy0O8tIrVqrZUhhSkCR88UKPd284AT7jYBh6zjrP
 zcbZirDsjAV1JGZ5sftxUupcTgYWYQHckr12XWnrFFEoMnHmOH48Yb5eD9aE3jsLKczD/hZfXOd
 7TD+z9+VnUlzBj1UHtvcHtPTn178Utu8CCcG3agywt3y1jvyiLciVaGl1L4YvpaTYeg1DIib2zy
 kTpDwW/WyoWKIhpqSZY3JWQ+GdInDgLBNnpaU9V+aC1cJLoOHBMHuwHIInxZUZlNzujZinwPHEy
 0doQv8RSJJe1eNwmGkC8V9OCbln2BWrBdNWKuALFEZm3UzeiI6j1F54YF5PLiSLua1FRhImP4eP
 K4SYJp40o8+x4Eu4Jkw==
X-Proofpoint-ORIG-GUID: 2_5ULQWoyCWm5dS93mHNVE94YOXAEkLI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

Add the compatible for the Qualcomm video clock controller on the Seca
platform. Seca reuses the Glymur video clock controller bindings and
headers, and adds the reset for the MVS0C clock.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,sm8450-videocc.yaml | 2 ++
 include/dt-bindings/clock/qcom,glymur-videocc.h                  | 1 +
 2 files changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8450-videocc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8450-videocc.yaml
index 02d0a39ccb3d051c38446243547524290cd1d1e6..6f19801e2b761ebb416ac411baf600fb035bc5ba 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8450-videocc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8450-videocc.yaml
@@ -35,6 +35,7 @@ properties:
       - qcom,kaanapali-videocc
       - qcom,maili-videocc
       - qcom,nord-videocc
+      - qcom,seca-videocc
       - qcom,sm8450-videocc
       - qcom,sm8475-videocc
       - qcom,sm8550-videocc
@@ -87,6 +88,7 @@ allOf:
             enum:
               - qcom,glymur-videocc
               - qcom,nord-videocc
+              - qcom,seca-videocc
               - qcom,sm8750-videocc
     then:
       properties:
diff --git a/include/dt-bindings/clock/qcom,glymur-videocc.h b/include/dt-bindings/clock/qcom,glymur-videocc.h
index 98c0debef8fa9d67a2fb86a0e42d6e207ad89c09..8a57222bd5859b48b03a8eb2adb49bee4c64e659 100644
--- a/include/dt-bindings/clock/qcom,glymur-videocc.h
+++ b/include/dt-bindings/clock/qcom,glymur-videocc.h
@@ -42,4 +42,5 @@
 #define VIDEO_CC_MVS1_FREERUN_CLK_ARES				5
 #define VIDEO_CC_XO_CLK_ARES					6
 #define VIDEO_CC_MVS1_BCR					7
+#define VIDEO_CC_MVS0C_CLK_ARES					8
 #endif

-- 
2.34.1


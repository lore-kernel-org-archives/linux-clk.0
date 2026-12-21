Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833725;
	b=Fk1iH/6nEFhyH8ht/WWUzSGDcpc8Bgovn/aEefsPF/L/uF2UAAmSRX6+yLmJKwPhXecY
	 imlirlqPeKPkXnj9CF7vmqPqlt9Dr731L8Gqv91qa+8Iub7rf9cATFCWFpyB5PrYbAa1z
	 9u3hA7hRDtsT6dMt1tuGt7nI8oUXkWhex35QxFKTpcBGXAZZQCSdwgo7mucded4wqtiuH
	 z4sP9/0H6jDE1MGL1avbJvEEm6u5YVEq1JfeaBJRH9E+wj8Q7wFGY6O9RTyooSeonbEqo
	 hLyrTUTXkl4pFzjY0tkScJlUV/dQquvf2o/Brq7tBCh9AfazAjzDl+RGkEkJkuVwtfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FA8c6bcxRW5IW0XSWLOMI+GMQ/cJmbLTIXn7e25TlpM=;
	b=iczd9Gi/caRZiLZFAtJ20kKO1UUDi3JM8BlwgpsqnlGXSfR/ayZr+TyYFlsoQDdmhayk
	 Esj1mWYdyh+uRGLg90PANjORNhBYCIo/QzrKsHfRuAYQrEd1H7+KUvmUrg1Uvq7cXLY2K
	 ljhTa6JOt9OD5zIJwInNUJ6kugOEm/FHfNgRwwwLpsvU/H2pOILs4SAQ4s5MyPF7X2KDI
	 Uiptyj8Fd75TbfZLFrMm+H5eCmfAxAnfPltM5CFqwduSSBX2nxWH/UygEFNWSa2jI55Tk
	 FCgAFVS4jfq9c+ms/JLnCwvyXE/ILAR6YJYzVxG1tkYg+5VFaludrA5c31KuFW/D9bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VOSQcdqK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBK+QH6y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A172606A333
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A172606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VOSQcdqK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBK+QH6y
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4acoo3666189
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:15:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FA8c6bcxRW5IW0XSWLOMI+GMQ/cJmbLTIXn7e25TlpM=; b=VOSQcdqKuMN7SRww
	FycOmxDsc5HwxkPvctow9/s1ikvR7lX6GiQx3JEOpXmnFNb/TsN7sgmkM1VgqNME
	UdjoZyaKsHIrYH1vBqHeiMYlvMioqrUsz/33DDypqPwzoOfm3ABh/vuBn9e070iD
	2tx1m4WGNW8gHrXNb8jnBJFi9PvTcV/eQk1Tb1zxoJaWT51hF6tkbe0+z+NPd8rg
	BDLMgwawfXiPrNbbRAzxuZJdBhIosYEm+G09i5HyN5s5ET9Ohj2PzxP00mD4KpZY
	nJrGbYfmAlE32uHstBQ8DhoAukwzsz6QOTP7tWUs03KfmMF4RlAKS/G3Um1PNkwO
	n1dVeg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nw8ft-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-clk@vger.kernel.org>; Mon, 21 Dec 2026 06:15:23 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f58b5fe292so15150445ad.1
        for <linux-clk@vger.kernel.org>; Sun, 20 Dec 2026 22:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833722; x=1798438522; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA8c6bcxRW5IW0XSWLOMI+GMQ/cJmbLTIXn7e25TlpM=;
        b=jBK+QH6ycSP0O2N1FdMn5VlXNk8GjsMkDQuROxKWbdbyvs0F8+mZCdXyP7x3zHfWrK
         60qHUCW5x9xb0fayW0BD/fjCbtZlLGRir7tqHBKb78GjRcBHmrXAzVgMf4Am0SMtfJbC
         QXW9oLz2WDeM+xFmGbD9DpbJu1XSVCyPVom7jxqTkIVlsCw2HVpwdNHRYwNESN0IZPfx
         ok/53BjV80AAJUZy0gw8FIfHC4kguuQsOjtk5AEbHdnrFgxsexmQySk5hFrHq9OIz1ZJ
         IvLrdR5cvofVtsz++fE74AN1jgmjWCf/mXPJeL708PzbwIckAcVGlM69t8vSpI3sSqvC
         zSOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833722; x=1798438522;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FA8c6bcxRW5IW0XSWLOMI+GMQ/cJmbLTIXn7e25TlpM=;
        b=BpPjrttODu4p51zMqzyO3yQiFvyenCFtWndL2BEgwqyRVsXcmORPVDOkLxHkb+PJdF
         qwAPN47rmD+x25vlof7DyOm98G9+mcydteCbFBoyD0DY2sm+5Gtp6rn/reqcUlghLYK6
         nATLI2/th5Byyyj0FBWGxUg+mzy640sptc0ipJUpXcdpGr9AK9IrsNhznU9hMgjbTqBU
         0ORrvfblhVlZinRvYmGqnbLpsWnOcUD5cKw4MH0DK/XYdb3Xp6NL3yvouEAt/M0NAZ0I
         627HOSYEaRoCeZMPuZD7qDjjaHqr0i48v2uzQx+O62qnRE9JFzcub1Lmgco9ttb9XWoG
         aunw==
X-Forwarded-Encrypted: i=1; AL+hErHCUWFCPaa0Lm1wgeR0cSMw4jRSXmDzC1Q7YCXfIeCi1AYn3rqbisuSc8qkpsGq9JFUK0oidNrI+js=@vger.kernel.org
X-Gm-Message-State: AB4q+uErNrRdvDuvs+1u3lkZIy191E3H7GbO8TMvJmiLp2E9439b7Up3
	8X10GKr/TOmsHW3ov3IhoUNhjDjaq25Fuk0lcg5laIvbadM/QMCp7+bTI3jVHxLiZW1FG4fQ/f7
	7ZDP0UZVoraK/xd8PIB9Y4v/btadNJYmAvlf3/v3qkenqyl5emEIK25/Ip84PhL4=
X-Gm-Gg: AZFdTZcMXYmWmZNTnokzH48+8s9q9Ocu3GYafBCaDsF8qsr2achbZJIDIZWG2Vjdz4T
	PfNpIISQcPTD58QE6tJlTDfB3t5s16Ufi/S41igvjRNnVk4uo7xsGAxlDiT/+srqQFNAlve8ioo
	ws16Daq+BloAeQ0iOBc1emUf46yhPaEzRqJWKrwWug6VeLi+o0tPJ/Ru/CxMBqPmQI81sTbpnrm
	cWGrScSKWip6VIw8N/wK7bcKll5FvufrNiJiHVqKJ0mPCIZUGNPyjWkxQG0glziF4Wi1bbLULQ0
	MbiFP1JekTygMRVzL/m516981ZCs1xFEMWJlKmzcUfC6IjoInrVGl79sEqDVbWhhQkoQoe+Tn50
	yszwAy1k4Sf4FNKRFFbIhAvRpN8wqU9y4A1LclFYkKmy1zRODrZODgeo7WT07Fnx+ziMe+HpB0l
	NVTKhM5mgN
X-Received: by 2002:a17:903:2cf:b0:2f1:3c0f:bafc with SMTP id d9443c01a7336-2f58089195cmr41054335ad.18.1797833722089;
        Sun, 20 Dec 2026 22:15:22 -0800 (PST)
X-Received: by 2002:a17:903:2cf:b0:2f1:3c0f:bafc with SMTP id d9443c01a7336-2f58089195cmr41054115ad.18.1797833721597;
        Sun, 20 Dec 2026 22:15:21 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:21 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:00 +0530
Subject: [PATCH v4 02/14] dt-bindings: clock: qcom: Add PDM XO4 divider
 clock IDs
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-2-48b583f54dd6@oss.qualcomm.com>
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
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28c3fb cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=thhEltCaV4iCnVXgZfcA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: RPauCW3qEfadiY3LWxln4g9ehzVXuj8l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX7c4hfniyogDa
 nK1WE1kvrSY7yCyzyuayeP1JD28wCOkdcnZkTAZz+92NMLTTlpiFlCAhsM07lMdvUdBqRRNmCgb
 Ifl78qH5RYQKwbrTQOYnHcsWtXITJLZoDI9WKzlaf3e2HOpcx/MZYk9mO4p7BgrKLh5yaQX5HKi
 C2+1eoD7AsEYa4tDFVXDqX2YVf2EF0lrptITjjpWaEwhlclleMxrIuMpTN/Ffj3RQ2woomWXnXm
 JpkwpzJFkRa7f2cNsNk3n5Bu0jCtKvzyAYI0/3QGQu2ohNhncbCZvdMaGKPny8uXavKjf2MNINc
 fcre2gupMRTNcNTtOd9GEpMsVQs16j5WuChHt87Yabebo7h8+8yyamQ045cALTmpVcte+uuijd0
 Q/HdyW+HAwf9Z1QQ3aoMHi1aejGvonOzK7i9zs6+3vGmqReYialyqC6js/2LaCBmx09PTG9mE9C
 EQQzwX+t2Fg+n13Kx7g==
X-Proofpoint-ORIG-GUID: RPauCW3qEfadiY3LWxln4g9ehzVXuj8l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX69P3dhPUzfVE
 5zOJrUcX6evB9c4Aj3fB0csY+QgWib5uxhK+SrCaJ9EPQuDb5VhPPZYLroGBiIIoeQRX5hoqtVo
 9cjYpEQd5/b44opCTWMZshvhEri+RPU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add clock IDs for the PDM XO4 divider sources on QCS615, QCS8300,
SA8775P, SC7280, SM8750, Glymur, Hawi, Kaanapali, Hamoa and Shikra.
The corresponding GCC drivers use these IDs to register the divider
clocks.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 include/dt-bindings/clock/qcom,gcc-sc7280.h    | 1 +
 include/dt-bindings/clock/qcom,glymur-gcc.h    | 1 +
 include/dt-bindings/clock/qcom,hawi-gcc.h      | 1 +
 include/dt-bindings/clock/qcom,kaanapali-gcc.h | 1 +
 include/dt-bindings/clock/qcom,qcs615-gcc.h    | 2 ++
 include/dt-bindings/clock/qcom,qcs8300-gcc.h   | 1 +
 include/dt-bindings/clock/qcom,sa8775p-gcc.h   | 1 +
 include/dt-bindings/clock/qcom,shikra-gcc.h    | 1 +
 include/dt-bindings/clock/qcom,sm8750-gcc.h    | 1 +
 include/dt-bindings/clock/qcom,x1e80100-gcc.h  | 1 +
 10 files changed, 11 insertions(+)

diff --git a/include/dt-bindings/clock/qcom,gcc-sc7280.h b/include/dt-bindings/clock/qcom,gcc-sc7280.h
index 3d5724b79bff18a858bdbb5c1654c5174e8cb23b..68dfd6616ce4b1c1e41f11603be639685301129f 100644
--- a/include/dt-bindings/clock/qcom,gcc-sc7280.h
+++ b/include/dt-bindings/clock/qcom,gcc-sc7280.h
@@ -192,6 +192,7 @@
 #define GCC_WPSS_RSCP_CLK				182
 #define GCC_EDP_CLKREF_EN				183
 #define GCC_SEC_CTRL_CLK_SRC				184
+#define GCC_PDM_XO4_DIV_CLK_SRC				185
 
 /* GCC power domains */
 #define GCC_PCIE_0_GDSC					0
diff --git a/include/dt-bindings/clock/qcom,glymur-gcc.h b/include/dt-bindings/clock/qcom,glymur-gcc.h
index 79ab3e35342375f418c8ff9d3c4a7f84f0db97a2..be6572aa71d383fe5f5c3a94aae32d884fc7e356 100644
--- a/include/dt-bindings/clock/qcom,glymur-gcc.h
+++ b/include/dt-bindings/clock/qcom,glymur-gcc.h
@@ -451,6 +451,7 @@
 #define GCC_VIDEO_AXI0C_CLK					441
 #define GCC_VIDEO_AXI1_CLK					442
 #define GCC_VIDEO_XO_CLK					443
+#define GCC_PDM_XO4_DIV_CLK_SRC					444
 
 /* GCC power domains */
 #define GCC_PCIE_0_TUNNEL_GDSC					0
diff --git a/include/dt-bindings/clock/qcom,hawi-gcc.h b/include/dt-bindings/clock/qcom,hawi-gcc.h
index 6cd7fa0884f535efce90b60997662ca90cfb9b7e..e98032596bd62968ac47b3663682982f251c8835 100644
--- a/include/dt-bindings/clock/qcom,hawi-gcc.h
+++ b/include/dt-bindings/clock/qcom,hawi-gcc.h
@@ -195,6 +195,7 @@
 #define GCC_VIDEO_AXI0_CLK					185
 #define GCC_VIDEO_AXI0C_CLK					186
 #define GCC_VIDEO_XO_CLK					187
+#define GCC_PDM_XO4_DIV_CLK_SRC					188
 
 /* GCC power domains */
 #define GCC_PCIE_0_GDSC						0
diff --git a/include/dt-bindings/clock/qcom,kaanapali-gcc.h b/include/dt-bindings/clock/qcom,kaanapali-gcc.h
index 890e48709f09f7b5ff898ffc05264dc80385763b..1b52b83eeb5a7577aad749a6fd66cc9e14c9fd90 100644
--- a/include/dt-bindings/clock/qcom,kaanapali-gcc.h
+++ b/include/dt-bindings/clock/qcom,kaanapali-gcc.h
@@ -190,6 +190,7 @@
 #define GCC_QMIP_VIDEO_CVP_AHB_CLK				180
 #define GCC_QMIP_VIDEO_V_CPU_AHB_CLK				181
 #define GCC_DISP_AHB_CLK					182
+#define GCC_PDM_XO4_DIV_CLK_SRC					183
 
 /* GCC power domains */
 #define GCC_PCIE_0_GDSC						0
diff --git a/include/dt-bindings/clock/qcom,qcs615-gcc.h b/include/dt-bindings/clock/qcom,qcs615-gcc.h
index 9704091636b87108a2a8c5ccc4a6b293829d8272..cddf21466a96a2990f1aaaf7c655fa6a4369ccbd 100644
--- a/include/dt-bindings/clock/qcom,qcs615-gcc.h
+++ b/include/dt-bindings/clock/qcom,qcs615-gcc.h
@@ -175,6 +175,8 @@
 #define GCC_UFS_PHY_PHY_AUX_HW_CTL_CLK				165
 #define GCC_UFS_PHY_UNIPRO_CORE_HW_CTL_CLK			166
 
+#define GCC_PDM_XO4_DIV_CLK_SRC					167
+
 /* GCC Resets */
 #define GCC_EMAC_BCR                                            0
 #define GCC_QUSB2PHY_PRIM_BCR                                   1
diff --git a/include/dt-bindings/clock/qcom,qcs8300-gcc.h b/include/dt-bindings/clock/qcom,qcs8300-gcc.h
index 3c674c7baaba91815b13450e647b41053bd7330d..cee26f50092044f4a0b4cead6f669f0ccf7343c0 100644
--- a/include/dt-bindings/clock/qcom,qcs8300-gcc.h
+++ b/include/dt-bindings/clock/qcom,qcs8300-gcc.h
@@ -196,6 +196,7 @@
 #define GCC_TSCSS_CNTR_CLK_SRC					186
 #define GCC_TSCSS_ETU_CLK					187
 #define GCC_TSCSS_GLOBAL_CNTR_CLK				188
+#define GCC_PDM_XO4_DIV_CLK_SRC				189
 
 /* GCC power domains */
 #define GCC_EMAC0_GDSC						0
diff --git a/include/dt-bindings/clock/qcom,sa8775p-gcc.h b/include/dt-bindings/clock/qcom,sa8775p-gcc.h
index 01f54234963d6a531926103f8658307d4e0662f2..e101c9b565d650495e63f5f97b3458375d0e85ec 100644
--- a/include/dt-bindings/clock/qcom,sa8775p-gcc.h
+++ b/include/dt-bindings/clock/qcom,sa8775p-gcc.h
@@ -257,6 +257,7 @@
 #define GCC_UFS_PHY_ICE_CORE_HW_CTL_CLK			246
 #define GCC_UFS_PHY_PHY_AUX_HW_CTL_CLK			247
 #define GCC_UFS_PHY_UNIPRO_CORE_HW_CTL_CLK		248
+#define GCC_PDM_XO4_DIV_CLK_SRC				249
 
 /* GCC resets */
 #define GCC_CAMERA_BCR					0
diff --git a/include/dt-bindings/clock/qcom,shikra-gcc.h b/include/dt-bindings/clock/qcom,shikra-gcc.h
index b86f122e7a9ba0d10c84aac954626eb9caaf0788..be04ac3099e22e240430db3703733f39664cd8ad 100644
--- a/include/dt-bindings/clock/qcom,shikra-gcc.h
+++ b/include/dt-bindings/clock/qcom,shikra-gcc.h
@@ -223,6 +223,7 @@
 #define GCC_VIDEO_VENUS_CTL_CLK					213
 #define GCC_VIDEO_XO_CLK					214
 #define GCC_PWM0_XO512_CLK_SRC					215
+#define GCC_PDM_XO4_DIV_CLK_SRC					216
 
 /* GCC power domains */
 #define GCC_CAMSS_TOP_GDSC					0
diff --git a/include/dt-bindings/clock/qcom,sm8750-gcc.h b/include/dt-bindings/clock/qcom,sm8750-gcc.h
index e234595d7f42d60291d60d7dcae6c6c8cb9b9925..cb2f40a704cf82d668577836b2a8d5756c1e7642 100644
--- a/include/dt-bindings/clock/qcom,sm8750-gcc.h
+++ b/include/dt-bindings/clock/qcom,sm8750-gcc.h
@@ -178,6 +178,7 @@
 #define GCC_VIDEO_AXI0_CLK					168
 #define GCC_VIDEO_AXI1_CLK					169
 #define GCC_VIDEO_XO_CLK					170
+#define GCC_PDM_XO4_DIV_CLK_SRC					171
 
 /* GCC power domains */
 #define GCC_PCIE_0_GDSC						0
diff --git a/include/dt-bindings/clock/qcom,x1e80100-gcc.h b/include/dt-bindings/clock/qcom,x1e80100-gcc.h
index d905804e64654dc8d01ab20eb1106cebf6e54b0e..015fbf083429b32a1a408d9c42bbbde6f436415b 100644
--- a/include/dt-bindings/clock/qcom,x1e80100-gcc.h
+++ b/include/dt-bindings/clock/qcom,x1e80100-gcc.h
@@ -390,6 +390,7 @@
 #define GCC_UFS_PHY_RX_SYMBOL_0_CLK_SRC				380
 #define GCC_UFS_PHY_RX_SYMBOL_1_CLK_SRC				381
 #define GCC_UFS_PHY_TX_SYMBOL_0_CLK_SRC				382
+#define GCC_PDM_XO4_DIV_CLK_SRC					383
 
 /* GCC power domains */
 #define GCC_PCIE_0_TUNNEL_GDSC					0

-- 
2.34.1


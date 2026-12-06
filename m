Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534137;
	b=DXSWyZalPuYqc1amJz34buUxAX9AGhwhyKijJy1tkAca3d42pVMFcC9ZeMVGEeAVEzLq
	 fGjQy6O/cB66x20MGjHE+Hw/IZGeZ8mEYqF+T/P1Dsh3NWiBfz6GnjGO+qcZS58chGWhO
	 DQE2O9R9mufmGVwP1tnwqxzlBwa6swkm+XN+KicI9R1Hg5Yq5BIFl9zyQQ2o9LaT4rTyx
	 IT/SiH8MioveSwACVe/mwZEDFnc90xQHogqY0INNH5Y5X+IJtp+DOVFeSpSe/Rqbs4Rmc
	 Efk0XWq2lxC6hRdHoSIt7aO+Dg6fWcMedqnkU+rJdjDi3+qz86eaCndeOTJHsUqGbgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=FoTrO3z5IJYWUUxKXcN4NoJnVjQSQRF43iX87cBbyEk=;
	b=Upte7T03TXcXqGZwcUwR+EKmec/kRPB+0R2eTIvVYMVTt+K5Dd2rZXy/A7gK8I9ULH5O
	 dF4wUwiX3eFdSt0GG3Ix1+KSS75nE/hRP97UhB8TPG2/nl9QkPaReg91a8ojWOj2grbDK
	 bfxDOBF5b/IGerACycXgJD4UOHbBtfmLSUByBV/Hlb8FO9SUC9nGDaidZ0gxIQK2Nhpl6
	 /hD4WjH1H/XDq9+6JBJtPrZBeIzKdLq7n7ex7borANy3KyJ/vuQNPRDQHH67/WY+e2Ubd
	 iHOhuSeXqR7mGjrP8cCYXeEzhu87KeF2N6zRV1ZKVlBiToYXaM7jKVdWUMHvBJ4j21Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ejl4rTdQ;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D484606A684
	for <linux-clk@vger.kernel.org>; Sun,  6 Dec 2026 05:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D484606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ejl4rTdQ
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf36e63so3370692eec.0
        for <linux-clk@vger.kernel.org>; Sat, 05 Dec 2026 21:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534135; x=1797138935; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FoTrO3z5IJYWUUxKXcN4NoJnVjQSQRF43iX87cBbyEk=;
        b=Ejl4rTdQehH9pVGmUg2Y/GISduv3dsSUUlgOHtkGkUnIjjtFIHAtJxWf2dMeAg+MXt
         8nzybU/tI17V/a+DK+3QPd93P3YTNPoKDg+2C95Jl071W8iA2e95QZBSifVFVbI/ZsDH
         IkBT17IPvfp3PErToLnr7rPEDBDDlr7rWTkKDYGxMGkr/OvaIeY7pZwzxvl+tEjxi9+T
         eyofe/Y32g1MD0IwA/k+0gcsY9eeBBvLgbSteh4lgTKogRUMhdkkmXc/WRrM+l6emciB
         cFLvJmVvQG1QCgsWSlrfEyu+4B4t1osrHwwFTttt6iIedAZteKwDJHyr4V9ewCKj3zem
         fCfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534135; x=1797138935;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FoTrO3z5IJYWUUxKXcN4NoJnVjQSQRF43iX87cBbyEk=;
        b=aJX/Gdb04uMNlMjdEuHlIcWgGj1Gym5ph5LG2MrFbCmSBxf6w/kKO+6EJ/fVgZMSWA
         HPKrl9buajgCp5vdjUDpvmRBK4t731BoYfGl7NqpDa4183Kbvst/OR+nFVBYfSYqyGWv
         kv2fLR5COM3H9UxzEiMz/C4xSSyqomjiktD+gy5P8mWzKxuTLL95dxXOOL1dHIF64xcU
         jVnAdjBJkyfMKdUxSCRO+p1EgJA4tIERNiUt0HcdjFvoOS4Sz2o29CnT2USaRC6TyWgf
         kCSAgSC47k1IKWHDoRE+aj1Lzp/cNrsdG0t+C6P7R/gYwQc3d9giEizWnEpcIphz9+ck
         gd2Q==
X-Forwarded-Encrypted: i=1; AL+hErH4oG9tTkKw62jysAoi0oqznA4a3PSoqj16nFgw8BDHizDBNIrnwUEDTmsHajNhLg5HDo2SOgtS6Ws=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0kfrX6iqXV8bmYARXOxj+VTboAnIxhPGPJwJuoG9ta0t1fpq9
	D5nd+9ZPTo/8z7i9rYNN1SXf5qBUWGVP1rdEOty3jMZh36PbKUX66Jrc
X-Gm-Gg: AZFdTZcjBncirUoGsMyuh5SA3RooIU+sxwH2Ks98ex8jjNHsPOHf+ZxjqgZ4b07nwfb
	tvr2ipV0pEiE1MHi6EYop8YZOpQt7+I0/CWNdlk/I+mXyfdlWkILMRkE12/3PqvZTlcd7eMU9fM
	EN6JxwAb+3jz18Xb10x3ocJ3CkBBNIHdrvxJTbpSQY0fHNXQxVhe/u9sdnp1Ct8et0tyzQdtSf3
	OnFdVLNJ2BpECGf6ARB7Yp98QpGkxVR+pWFLXFZqDpfW7SXGzanR9J4HC64bb6X2qS57ZPYkr8n
	U65QxuAqgHLpLqhlVIi/OKCLvCOx/uDi0s9sSlq6ynjaWUlwAEEUACh3CU/mK9avxFgAlGmqKmj
	TPPr7lHigPuuLR09CPlJUj8Pqku4dWKRS+WLqb3GfWHwNc/41+41Pj4M5nsjCaKWPldv9QvQC3j
	Yu8AM4vmULRhNZWNvAruWVTCYOl5DTEOgDjawR+8WvbX0FegqAymbPaWsgmApLKjdnbhc17IDM9
	vsafLM8N4CjHH82G9YTNwGQC5xyXN/13EbZOr23RSkT+VC/LdW1dt1sBpzNlv49mUmDEszGWRZj
	Op02TnKonJZbfx/mOLj/JcNTvMsrteeWnW/3UTH3d/sOpyDk6PWXavu7KpP0iXNZS6W9+9hnt4S
	SRI/4otUQiWNmKcm9KZxZjWf1veJvkQ==
X-Received: by 2002:a05:7300:b590:b0:387:435c:c225 with SMTP id 5a478bee46e88-38752149c19mr9642437eec.24.1796534135015;
        Sat, 05 Dec 2026 21:15:35 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:15:34 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:12 +0000
Subject: [PATCH v18 1/8] dt-bindings: clock: Add SM7250 global clock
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
Message-Id: <20261206-sm7250-v18-1-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=7996;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=0Z+il6GKSbYmKN52Pey+4LdJOilT4Nr01vtWPdQbLZQ=;
 b=ODjlweG8B44ApM+NYt1ruC2t4cq9ltVkhUYh30xDVugLF/dDuNCVTTdr63Nx92DTU8bXGOaD1
 IL6PwOgoH+8DTR5WI/1+PeX8M/cjWA90P5m/FAjxwFJlyultMM+rENc
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Add device tree bindings for global clock controller on SM7250 SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 .../devicetree/bindings/clock/qcom,gcc-sm6350.yaml |  13 +-
 include/dt-bindings/clock/qcom,sm7250-gcc.h        | 163 +++++++++++++++++++++
 2 files changed, 172 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
index 098a108b8..b0ec4af4a 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-sm6350.yaml
@@ -4,20 +4,25 @@
 $id: http://devicetree.org/schemas/clock/qcom,gcc-sm6350.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm Global Clock & Reset Controller on SM6350
+title: Qualcomm Global Clock & Reset Controller on SM6350 and SM7250
 
 maintainers:
   - Konrad Dybcio <konradybcio@kernel.org>
+  - Sreeshankar K <sreeshankar0910@gmail.com>
 
 description: |
   Qualcomm global clock control module provides the clocks, resets and power
-  domains on SM6350.
+  domains on SM6350 and SM7250.
 
-  See also: include/dt-bindings/clock/qcom,gcc-sm6350.h
+  See also:
+    - include/dt-bindings/clock/qcom,gcc-sm6350.h
+    - include/dt-bindings/clock/qcom,sm7250-gcc.h
 
 properties:
   compatible:
-    const: qcom,gcc-sm6350
+    enum:
+      - qcom,gcc-sm6350
+      - qcom,sm7250-gcc
 
   clocks:
     items:
diff --git a/include/dt-bindings/clock/qcom,sm7250-gcc.h b/include/dt-bindings/clock/qcom,sm7250-gcc.h
new file mode 100644
index 000000000..ae81f445c
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,sm7250-gcc.h
@@ -0,0 +1,163 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2018-2019, The Linux Foundation. All rights reserved.
+ * Copyright (c) 2026, Sreeshankar K <sreeshankar0910@gmail.com>
+ */
+
+#ifndef _DT_BINDINGS_CLK_QCOM_GCC_SM7250_H
+#define _DT_BINDINGS_CLK_QCOM_GCC_SM7250_H
+
+/* GCC clocks */
+#define GPLL0							0
+#define GPLL0_OUT_EVEN						1
+#define GPLL6							2
+#define GPLL9							3
+#define GCC_AGGRE_UFS_PHY_AXI_CLK				4
+#define GCC_AGGRE_USB3_PRIM_AXI_CLK				5
+#define GCC_BOOT_ROM_AHB_CLK					6
+#define GCC_CAMERA_AHB_CLK					7
+#define GCC_CAMERA_HF_AXI_CLK					8
+#define GCC_CAMERA_SF_AXI_CLK					9
+#define GCC_CAMERA_XO_CLK					10
+#define GCC_CFG_NOC_USB3_PRIM_AXI_CLK				11
+#define GCC_CPUSS_AHB_CLK					12
+#define GCC_CPUSS_AHB_CLK_SRC					13
+#define GCC_CPUSS_GNOC_CLK					14
+#define GCC_CPUSS_RBCPR_CLK					15
+#define GCC_DDRSS_GPU_AXI_CLK					16
+#define GCC_DISP_GPLL0_CLK_SRC					17
+#define GCC_DISP_AHB_CLK					18
+#define GCC_DISP_HF_AXI_CLK					19
+#define GCC_DISP_SF_AXI_CLK					20
+#define GCC_DISP_XO_CLK						21
+#define GCC_GP1_CLK						22
+#define GCC_GP1_CLK_SRC						23
+#define GCC_GP2_CLK						24
+#define GCC_GP2_CLK_SRC						25
+#define GCC_GP3_CLK						26
+#define GCC_GP3_CLK_SRC						27
+#define GCC_GPU_CFG_AHB_CLK					28
+#define GCC_GPU_GPLL0_CLK_SRC					29
+#define GCC_GPU_GPLL0_DIV_CLK_SRC				30
+#define GCC_GPU_IREF_CLK					31
+#define GCC_GPU_MEMNOC_GFX_CLK					32
+#define GCC_GPU_SNOC_DVM_GFX_CLK				33
+#define GCC_NPU_AXI_CLK						34
+#define GCC_NPU_BWMON2_AXI_CLK					35
+#define GCC_NPU_BWMON_AXI_CLK					36
+#define GCC_NPU_BWMON_CFG_AHB_CLK				37
+#define GCC_NPU_CFG_AHB_CLK					38
+#define GCC_NPU_DMA_CLK						39
+#define GCC_NPU_GPLL0_CLK_SRC					40
+#define GCC_NPU_GPLL0_DIV_CLK_SRC				41
+#define GCC_PDM2_CLK						42
+#define GCC_PDM2_CLK_SRC					43
+#define GCC_PDM_AHB_CLK						44
+#define GCC_PDM_XO4_CLK						45
+#define GCC_PRNG_AHB_CLK					46
+#define GCC_QMIP_CAMERA_NRT_AHB_CLK				47
+#define GCC_QMIP_CAMERA_RT_AHB_CLK				48
+#define GCC_QMIP_DISP_AHB_CLK					49
+#define GCC_QMIP_RT_DISP_AHB_CLK				50
+#define GCC_QMIP_VIDEO_CVP_AHB_CLK				51
+#define GCC_QMIP_VIDEO_VCODEC_AHB_CLK				52
+#define GCC_QUPV3_WRAP0_CORE_2X_CLK				53
+#define GCC_QUPV3_WRAP0_CORE_CLK				54
+#define GCC_QUPV3_WRAP0_S0_CLK					55
+#define GCC_QUPV3_WRAP0_S0_CLK_SRC				56
+#define GCC_QUPV3_WRAP0_S1_CLK					57
+#define GCC_QUPV3_WRAP0_S1_CLK_SRC				58
+#define GCC_QUPV3_WRAP0_S2_CLK					59
+#define GCC_QUPV3_WRAP0_S2_CLK_SRC				60
+#define GCC_QUPV3_WRAP0_S3_CLK					61
+#define GCC_QUPV3_WRAP0_S3_CLK_SRC				62
+#define GCC_QUPV3_WRAP0_S4_CLK					63
+#define GCC_QUPV3_WRAP0_S4_CLK_SRC				64
+#define GCC_QUPV3_WRAP0_S5_CLK					65
+#define GCC_QUPV3_WRAP0_S5_CLK_SRC				66
+#define GCC_QUPV3_WRAP1_CORE_2X_CLK				67
+#define GCC_QUPV3_WRAP1_CORE_CLK				68
+#define GCC_QUPV3_WRAP1_S0_CLK					69
+#define GCC_QUPV3_WRAP1_S0_CLK_SRC				70
+#define GCC_QUPV3_WRAP1_S1_CLK					71
+#define GCC_QUPV3_WRAP1_S1_CLK_SRC				72
+#define GCC_QUPV3_WRAP1_S2_CLK					73
+#define GCC_QUPV3_WRAP1_S2_CLK_SRC				74
+#define GCC_QUPV3_WRAP1_S3_CLK					75
+#define GCC_QUPV3_WRAP1_S3_CLK_SRC				76
+#define GCC_QUPV3_WRAP1_S4_CLK					77
+#define GCC_QUPV3_WRAP1_S4_CLK_SRC				78
+#define GCC_QUPV3_WRAP1_S5_CLK					79
+#define GCC_QUPV3_WRAP1_S5_CLK_SRC				80
+#define GCC_QUPV3_WRAP_0_M_AHB_CLK				81
+#define GCC_QUPV3_WRAP_0_S_AHB_CLK				82
+#define GCC_QUPV3_WRAP_1_M_AHB_CLK				83
+#define GCC_QUPV3_WRAP_1_S_AHB_CLK				84
+#define GCC_SDCC1_AHB_CLK					85
+#define GCC_SDCC1_APPS_CLK					86
+#define GCC_SDCC1_APPS_CLK_SRC					87
+#define GCC_SDCC1_ICE_CORE_CLK					88
+#define GCC_SDCC1_ICE_CORE_CLK_SRC				89
+#define GCC_SDCC2_AHB_CLK					90
+#define GCC_SDCC2_APPS_CLK					91
+#define GCC_SDCC2_APPS_CLK_SRC					92
+#define GCC_SDCC4_AHB_CLK					93
+#define GCC_SDCC4_APPS_CLK					94
+#define GCC_SDCC4_APPS_CLK_SRC					95
+#define GCC_SYS_NOC_CPUSS_AHB_CLK				96
+#define GCC_UFS_1X_CLKREF_CLK					97
+#define GCC_UFS_PHY_AHB_CLK					98
+#define GCC_UFS_PHY_AXI_CLK					99
+#define GCC_UFS_PHY_AXI_CLK_SRC					100
+#define GCC_UFS_PHY_ICE_CORE_CLK				101
+#define GCC_UFS_PHY_ICE_CORE_CLK_SRC				102
+#define GCC_UFS_PHY_PHY_AUX_CLK					103
+#define GCC_UFS_PHY_PHY_AUX_CLK_SRC				104
+#define GCC_UFS_PHY_RX_SYMBOL_0_CLK				105
+#define GCC_UFS_PHY_RX_SYMBOL_1_CLK				106
+#define GCC_UFS_PHY_TX_SYMBOL_0_CLK				107
+#define GCC_UFS_PHY_UNIPRO_CORE_CLK				108
+#define GCC_UFS_PHY_UNIPRO_CORE_CLK_SRC				109
+#define GCC_USB30_PRIM_MASTER_CLK				110
+#define GCC_USB30_PRIM_MASTER_CLK_SRC				111
+#define GCC_USB30_PRIM_MOCK_UTMI_CLK				112
+#define GCC_USB30_PRIM_MOCK_UTMI_CLK_SRC			113
+#define GCC_USB30_PRIM_SLEEP_CLK				114
+#define GCC_USB3_PRIM_CLKREF_CLK				115
+#define GCC_USB3_PRIM_PHY_AUX_CLK				116
+#define GCC_USB3_PRIM_PHY_AUX_CLK_SRC				117
+#define GCC_USB3_PRIM_PHY_COM_AUX_CLK				118
+#define GCC_USB3_PRIM_PHY_PIPE_CLK				119
+#define GCC_VIDEO_AHB_CLK					120
+#define GCC_VIDEO_XO_CLK					121
+#define GCC_VIDEO_AXI_CLK					122
+
+/* GCC resets */
+#define GCC_DPM_BCR						0
+#define GCC_GPU_BCR						1
+#define GCC_MMSS_BCR						2
+#define GCC_NPU_BWMON_BCR					3
+#define GCC_NPU_BCR						4
+#define GCC_PDM_BCR						5
+#define GCC_PRNG_BCR						6
+#define GCC_QUPV3_WRAPPER_0_BCR					7
+#define GCC_QUPV3_WRAPPER_1_BCR					8
+#define GCC_QUSB2PHY_PRIM_BCR					9
+#define GCC_SDCC1_BCR						10
+#define GCC_SDCC2_BCR						11
+#define GCC_SDCC4_BCR						12
+#define GCC_UFS_PHY_BCR						13
+#define GCC_USB30_PRIM_BCR					14
+#define GCC_USB3_DP_PHY_PRIM_BCR				15
+#define GCC_USB3_PHY_PRIM_BCR					16
+#define GCC_USB3PHY_PHY_PRIM_BCR				17
+#define GCC_USB_PHY_CFG_AHB2PHY_BCR				18
+
+/* GCC power domains */
+#define UFS_PHY_GDSC						0
+#define USB30_PRIM_GDSC						1
+#define HLOS1_VOTE_MMNOC_MMU_TBU_HF0_GDSC			2
+#define HLOS1_VOTE_MMNOC_MMU_TBU_HF1_GDSC			3
+#define HLOS1_VOTE_MMNOC_MMU_TBU_SF0_GDSC			4
+
+#endif

-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232675;
	b=aWzBrznGxnBfs6bR6bAvCTByMrjncOSnTldeZ8D8w928wDG6mu+HyOvQafV8QZcU6zqf
	 Yd5QQ8ywxtoKwW2jROsZwH+m9BQl8F/MXhfQC8WrY46QeWZzIScP1SLA/NYUw0YwKhu7x
	 xDS06mjpKT/qDO4DKUAkN96SARdDMgyUyyTDe1OOeYiBcG5wLQzt8x73WtNt9Wo7N93kU
	 94EGYdVQ4QsKeM2pGH6vgf704bBQa99o8WFl9z8QpLett06buvLHRqaQJUvlCWsQfd7tZ
	 l9Ua0Ft0hdGQHgLDwL+TVMf3HgTH6ykfrldl8+77p8jn0aw4slcGbBGLAkyx3/T5gOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232675;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=ttWFBJvwv5mg4tTkRT20hxB59KKh9phXKOMzUtqPB2M=;
	b=kiIas50ax6Mp7AKJolqVihuoWtz/79C0SdpDYJoUhlJz6rBlF7CLKWpm+9+XvUsEYCSt
	 0IaGja3U0m7CBwAUfo3EccdpwDkErN0aSIP6Ub0KTLRpeiZNsnK89KXnISvoqSzSfqwou
	 RaDP0d3pDwks7Vm2SvaGryEJKTLigFJDFKdfE/P6OYY5YzVebc1i0wjDOsxozZeuXEy0c
	 XSfm4RiH8tpF4DohKyjdTKCwRxsCvoBBt1MZc+flpB8zvXZT5wYtEwrgusex4CShSvWKY
	 WFj0VUYeYuyTIATiSLgYzFKkfKTPpLrBpbccoMPTy2DUjpIIi4O19+CGRtogCTDI3lA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=dHO9fU53;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10495606A31D;
	Mon, 14 Dec 2026 07:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10495606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=dHO9fU53
ARC-Seal: i=1; a=rsa-sha256; t=1797232650; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=ejgJRB0hJoz7edLq9oOnSKkF0ingtOB5gZVUsfs8Flrhcr2f4v6d/Uku66j5ZZ6PwJg10XBZe2Jl09glkAgLC1nihXRfJOE90t/SArgp2Lh+DX4NPVh1bozH1LlYn9CaNo/NOjU+VqTqyDEfqSinHBv1iZ+l6ArXBYMhIzPA4yQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797232650; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ttWFBJvwv5mg4tTkRT20hxB59KKh9phXKOMzUtqPB2M=; 
	b=bUxnQgOiMxpVq4ZxP5NQHc5netU8jKD17xQkgnNjjUZn+JPfUS9zOHCsoY5Ht8BrdphN2C0lAWqjtXoAzJQWMaxEiDVmnEMKEeAhGAwpHRLdoAwivq84vM2zLj96w4+fDo8p/VF+3PMvaKuyy0rZTvCKHH9ojJIyOME3vxhvIUk=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=dHO9fU53+uCtqCiw5F0PaKi1IQeozNa9c2C9yE2+bWTADWVf7s3xSRv+PgzqZ1SlkuJmcxGvqSkYKv1ncbeaSTLWE5I5b2ngYxd3SsTDzHF8UfiQp+v9JcX+Gzvsg5s+MQrrGdqyy/+jT1Dyc0BBwVIjnVfjnq0GS3AK4HI7hEM=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=ttWFBJvwv5mg4tTkRT20hxB59KKh9phXKOMzUtqPB2M=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797232649345723.6083441992731;
	Mon, 14 Dec 2026 12:47:29 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 07:17:19 +0000
Subject: [PATCH 1/5] dt-bindings: clock: qcom: document the Camano Global
 Clock Controller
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
Message-Id: <20261214-camano-clk-v1-1-46819cc1f5fb@inferno0230.in>
References: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
In-Reply-To: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add bindings documentation for the Camano (e.g. SM7550) Global Clock
Controller.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 .../devicetree/bindings/clock/qcom,camano-gcc.yaml |  70 +++++++
 include/dt-bindings/clock/qcom,camano-gcc.h        | 222 +++++++++++++++++++++
 2 files changed, 292 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,camano-gcc.yaml b/Documentation/devicetree/bindings/clock/qcom,camano-gcc.yaml
new file mode 100644
index 000000000000..c5f76735c117
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,camano-gcc.yaml
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/qcom,camano-gcc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Global Clock & Reset Controller on Camano
+
+maintainers:
+  - Aditya Choudhury <mail@inferno0230.in>
+
+description: |
+  Qualcomm global clock control module provides the clocks, resets and power
+  domains on Camano
+
+  See also: include/dt-bindings/clock/qcom,camano-gcc.h
+
+properties:
+  compatible:
+    const: qcom,camano-gcc
+
+  clocks:
+    items:
+      - description: Board XO source
+      - description: Sleep clock source
+      - description: PCIE 0 Pipe clock source
+      - description: PCIE 1 Pipe clock source
+      - description: PCIE 1 Phy Auxiliary clock source
+      - description: UFS Phy Rx symbol 0 clock source
+      - description: UFS Phy Rx symbol 1 clock source
+      - description: UFS Phy Tx symbol 0 clock source
+      - description: USB3 Phy wrapper pipe clock source
+
+  power-domains:
+    items:
+      - description: CX power domain
+
+required:
+  - compatible
+  - clocks
+  - power-domains
+  - '#power-domain-cells'
+
+allOf:
+  - $ref: qcom,gcc.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,rpmh.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+    clock-controller@100000 {
+        compatible = "qcom,camano-gcc";
+        reg = <0x00100000 0x001f4200>;
+        clocks = <&rpmhcc RPMH_CXO_CLK>, <&sleep_clk>,
+                 <&pcie0_phy>,
+                 <&pcie1_phy>,
+                 <&pcie_1_phy_aux_clk>,
+                 <&ufs_mem_phy 0>,
+                 <&ufs_mem_phy 1>,
+                 <&ufs_mem_phy 2>,
+                 <&usb_1_qmpphy>;
+        power-domains = <&rpmhpd RPMHPD_CX>;
+        #clock-cells = <1>;
+        #reset-cells = <1>;
+        #power-domain-cells = <1>;
+    };
+
+...
diff --git a/include/dt-bindings/clock/qcom,camano-gcc.h b/include/dt-bindings/clock/qcom,camano-gcc.h
new file mode 100644
index 000000000000..aa58c5673934
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,camano-gcc.h
@@ -0,0 +1,222 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2023, Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) 2026, Aditya Choudhury <mail@inferno0230.in>
+ */
+
+#ifndef _DT_BINDINGS_CLK_QCOM_GCC_CAMANO_H
+#define _DT_BINDINGS_CLK_QCOM_GCC_CAMANO_H
+
+/* GCC clocks */
+#define GCC_GPLL0						0
+#define GCC_GPLL0_OUT_EVEN					1
+#define GCC_GPLL4						2
+#define GCC_GPLL7						3
+#define GCC_GPLL8						4
+#define GCC_GPLL9						5
+#define GCC_AGGRE_NOC_PCIE_AXI_CLK				6
+#define GCC_AGGRE_UFS_PHY_AXI_CLK				7
+#define GCC_AGGRE_USB3_PRIM_AXI_CLK				8
+#define GCC_BOOT_ROM_AHB_CLK					9
+#define GCC_CAMERA_AHB_CLK					10
+#define GCC_CAMERA_HF_AXI_CLK					11
+#define GCC_CAMERA_SF_AXI_CLK					12
+#define GCC_CAMERA_XO_CLK					13
+#define GCC_CFG_NOC_PCIE_ANOC_AHB_CLK				14
+#define GCC_CFG_NOC_USB3_PRIM_AXI_CLK				15
+#define GCC_CNOC_PCIE_SF_AXI_CLK				16
+#define GCC_DDRSS_GPU_AXI_CLK					17
+#define GCC_DDRSS_PCIE_SF_QTB_CLK				18
+#define GCC_DISP_AHB_CLK					19
+#define GCC_DISP_HF_AXI_CLK					20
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
+#define GCC_GPU_MEMNOC_GFX_CLK					31
+#define GCC_GPU_SNOC_DVM_GFX_CLK				32
+#define GCC_PCIE_0_AUX_CLK					33
+#define GCC_PCIE_0_AUX_CLK_SRC					34
+#define GCC_PCIE_0_CFG_AHB_CLK					35
+#define GCC_PCIE_0_MSTR_AXI_CLK					36
+#define GCC_PCIE_0_PHY_RCHNG_CLK				37
+#define GCC_PCIE_0_PHY_RCHNG_CLK_SRC				38
+#define GCC_PCIE_0_PIPE_CLK					39
+#define GCC_PCIE_0_PIPE_CLK_SRC					40
+#define GCC_PCIE_0_PIPE_DIV2_CLK				41
+#define GCC_PCIE_0_PIPE_DIV2_CLK_SRC				42
+#define GCC_PCIE_0_SLV_AXI_CLK					43
+#define GCC_PCIE_0_SLV_Q2A_AXI_CLK				44
+#define GCC_PCIE_1_AUX_CLK					45
+#define GCC_PCIE_1_AUX_CLK_SRC					46
+#define GCC_PCIE_1_CFG_AHB_CLK					47
+#define GCC_PCIE_1_MSTR_AXI_CLK					48
+#define GCC_PCIE_1_PHY_AUX_CLK					49
+#define GCC_PCIE_1_PHY_AUX_CLK_SRC				50
+#define GCC_PCIE_1_PHY_RCHNG_CLK				51
+#define GCC_PCIE_1_PHY_RCHNG_CLK_SRC				52
+#define GCC_PCIE_1_PIPE_CLK					53
+#define GCC_PCIE_1_PIPE_CLK_SRC					54
+#define GCC_PCIE_1_PIPE_DIV2_CLK				55
+#define GCC_PCIE_1_PIPE_DIV2_CLK_SRC				56
+#define GCC_PCIE_1_SLV_AXI_CLK					57
+#define GCC_PCIE_1_SLV_Q2A_AXI_CLK				58
+#define GCC_PCIE_RSCC_AHB_CLK					59
+#define GCC_PCIE_RSCC_XO_CLK					60
+#define GCC_PCIE_RSCC_XO_CLK_SRC				61
+#define GCC_PDM2_CLK						62
+#define GCC_PDM2_CLK_SRC					63
+#define GCC_PDM_AHB_CLK						64
+#define GCC_PDM_XO4_CLK						65
+#define GCC_QMIP_CAMERA_NRT_AHB_CLK				66
+#define GCC_QMIP_CAMERA_RT_AHB_CLK				67
+#define GCC_QMIP_DISP_AHB_CLK					68
+#define GCC_QMIP_GPU_AHB_CLK					69
+#define GCC_QMIP_PCIE_AHB_CLK					70
+#define GCC_QMIP_VIDEO_CV_CPU_AHB_CLK				71
+#define GCC_QMIP_VIDEO_CVP_AHB_CLK				72
+#define GCC_QMIP_VIDEO_V_CPU_AHB_CLK				73
+#define GCC_QMIP_VIDEO_VCODEC_AHB_CLK				74
+#define GCC_QUPV3_WRAP0_CORE_2X_CLK				75
+#define GCC_QUPV3_WRAP0_CORE_CLK				76
+#define GCC_QUPV3_WRAP0_QSPI0_CLK				77
+#define GCC_QUPV3_WRAP0_S0_CLK					78
+#define GCC_QUPV3_WRAP0_S0_CLK_SRC				79
+#define GCC_QUPV3_WRAP0_S1_CLK					80
+#define GCC_QUPV3_WRAP0_S1_CLK_SRC				81
+#define GCC_QUPV3_WRAP0_S2_CLK					82
+#define GCC_QUPV3_WRAP0_S2_CLK_SRC				83
+#define GCC_QUPV3_WRAP0_S3_CLK					84
+#define GCC_QUPV3_WRAP0_S3_CLK_SRC				85
+#define GCC_QUPV3_WRAP0_S3_DIV_CLK_SRC				86
+#define GCC_QUPV3_WRAP0_S4_CLK					87
+#define GCC_QUPV3_WRAP0_S4_CLK_SRC				88
+#define GCC_QUPV3_WRAP0_S5_CLK					89
+#define GCC_QUPV3_WRAP0_S5_CLK_SRC				90
+#define GCC_QUPV3_WRAP0_S6_CLK					91
+#define GCC_QUPV3_WRAP0_S6_CLK_SRC				92
+#define GCC_QUPV3_WRAP0_S7_CLK					93
+#define GCC_QUPV3_WRAP0_S7_CLK_SRC				94
+#define GCC_QUPV3_WRAP1_CORE_2X_CLK				95
+#define GCC_QUPV3_WRAP1_CORE_CLK				96
+#define GCC_QUPV3_WRAP1_QSPI0_CLK				97
+#define GCC_QUPV3_WRAP1_S0_CLK					98
+#define GCC_QUPV3_WRAP1_S0_CLK_SRC				99
+#define GCC_QUPV3_WRAP1_S1_CLK					100
+#define GCC_QUPV3_WRAP1_S1_CLK_SRC				101
+#define GCC_QUPV3_WRAP1_S2_CLK					102
+#define GCC_QUPV3_WRAP1_S2_CLK_SRC				103
+#define GCC_QUPV3_WRAP1_S3_CLK					104
+#define GCC_QUPV3_WRAP1_S3_CLK_SRC				105
+#define GCC_QUPV3_WRAP1_S3_DIV_CLK_SRC				106
+#define GCC_QUPV3_WRAP1_S4_CLK					107
+#define GCC_QUPV3_WRAP1_S4_CLK_SRC				108
+#define GCC_QUPV3_WRAP1_S5_CLK					109
+#define GCC_QUPV3_WRAP1_S5_CLK_SRC				110
+#define GCC_QUPV3_WRAP1_S6_CLK					111
+#define GCC_QUPV3_WRAP1_S6_CLK_SRC				112
+#define GCC_QUPV3_WRAP1_S7_CLK					113
+#define GCC_QUPV3_WRAP1_S7_CLK_SRC				114
+#define GCC_QUPV3_WRAP_0_M_AHB_CLK				115
+#define GCC_QUPV3_WRAP_0_S_AHB_CLK				116
+#define GCC_QUPV3_WRAP_1_M_AHB_CLK				117
+#define GCC_QUPV3_WRAP_1_S_AHB_CLK				118
+#define GCC_SDCC1_AHB_CLK					119
+#define GCC_SDCC1_APPS_CLK					120
+#define GCC_SDCC1_APPS_CLK_SRC					121
+#define GCC_SDCC1_ICE_CORE_CLK					122
+#define GCC_SDCC1_ICE_CORE_CLK_SRC				123
+#define GCC_SDCC2_AHB_CLK					124
+#define GCC_SDCC2_APPS_CLK					125
+#define GCC_SDCC2_APPS_CLK_SRC					126
+#define GCC_UFS_PHY_AHB_CLK					127
+#define GCC_UFS_PHY_AXI_CLK					128
+#define GCC_UFS_PHY_AXI_CLK_SRC					129
+#define GCC_UFS_PHY_ICE_CORE_CLK				130
+#define GCC_UFS_PHY_ICE_CORE_CLK_SRC				131
+#define GCC_UFS_PHY_PHY_AUX_CLK					132
+#define GCC_UFS_PHY_PHY_AUX_CLK_SRC				133
+#define GCC_UFS_PHY_RX_SYMBOL_0_CLK				134
+#define GCC_UFS_PHY_RX_SYMBOL_0_CLK_SRC				135
+#define GCC_UFS_PHY_RX_SYMBOL_1_CLK				136
+#define GCC_UFS_PHY_RX_SYMBOL_1_CLK_SRC				137
+#define GCC_UFS_PHY_TX_SYMBOL_0_CLK				138
+#define GCC_UFS_PHY_TX_SYMBOL_0_CLK_SRC				139
+#define GCC_UFS_PHY_UNIPRO_CORE_CLK				140
+#define GCC_UFS_PHY_UNIPRO_CORE_CLK_SRC				141
+#define GCC_USB30_PRIM_MASTER_CLK				142
+#define GCC_USB30_PRIM_MASTER_CLK_SRC				143
+#define GCC_USB30_PRIM_MOCK_UTMI_CLK				144
+#define GCC_USB30_PRIM_MOCK_UTMI_CLK_SRC			145
+#define GCC_USB30_PRIM_MOCK_UTMI_POSTDIV_CLK_SRC		146
+#define GCC_USB30_PRIM_SLEEP_CLK				147
+#define GCC_USB3_PRIM_PHY_AUX_CLK				148
+#define GCC_USB3_PRIM_PHY_AUX_CLK_SRC				149
+#define GCC_USB3_PRIM_PHY_COM_AUX_CLK				150
+#define GCC_USB3_PRIM_PHY_PIPE_CLK				151
+#define GCC_USB3_PRIM_PHY_PIPE_CLK_SRC				152
+#define GCC_VIDEO_AHB_CLK					153
+#define GCC_VIDEO_AXI0_CLK					154
+#define GCC_VIDEO_AXI1_CLK					155
+#define GCC_VIDEO_THROTTLE_CORE_CLK				156
+#define GCC_VIDEO_XO_CLK					157
+#define GCC_AGGRE_UFS_PHY_AXI_HW_CTL_CLK			158
+#define GCC_UFS_PHY_AXI_HW_CTL_CLK				159
+#define GCC_UFS_PHY_ICE_CORE_HW_CTL_CLK				160
+#define GCC_UFS_PHY_PHY_AUX_HW_CTL_CLK				161
+#define GCC_UFS_PHY_UNIPRO_CORE_HW_CTL_CLK			162
+
+/* GCC resets */
+#define GCC_CAMERA_BCR						0
+#define GCC_DISPLAY_BCR						1
+#define GCC_GPU_BCR						2
+#define GCC_PCIE_0_BCR						3
+#define GCC_PCIE_0_LINK_DOWN_BCR				4
+#define GCC_PCIE_0_NOCSR_COM_PHY_BCR				5
+#define GCC_PCIE_0_PHY_BCR					6
+#define GCC_PCIE_0_PHY_NOCSR_COM_PHY_BCR			7
+#define GCC_PCIE_1_BCR						8
+#define GCC_PCIE_1_LINK_DOWN_BCR				9
+#define GCC_PCIE_1_NOCSR_COM_PHY_BCR				10
+#define GCC_PCIE_1_PHY_BCR					11
+#define GCC_PCIE_1_PHY_NOCSR_COM_PHY_BCR			12
+#define GCC_PCIE_PHY_BCR					13
+#define GCC_PCIE_PHY_CFG_AHB_BCR				14
+#define GCC_PCIE_PHY_COM_BCR					15
+#define GCC_PCIE_RSCC_BCR					16
+#define GCC_PDM_BCR						17
+#define GCC_QUPV3_WRAPPER_0_BCR					18
+#define GCC_QUPV3_WRAPPER_1_BCR					19
+#define GCC_QUSB2PHY_PRIM_BCR					20
+#define GCC_QUSB2PHY_SEC_BCR					21
+#define GCC_SDCC1_BCR						22
+#define GCC_SDCC2_BCR						23
+#define GCC_UFS_PHY_BCR						24
+#define GCC_USB30_PRIM_BCR					25
+#define GCC_USB3_DP_PHY_PRIM_BCR				26
+#define GCC_USB3_DP_PHY_SEC_BCR					27
+#define GCC_USB3_PHY_PRIM_BCR					28
+#define GCC_USB3_PHY_SEC_BCR					29
+#define GCC_USB3PHY_PHY_PRIM_BCR				30
+#define GCC_USB3PHY_PHY_SEC_BCR					31
+#define GCC_VIDEO_BCR						32
+#define GCC_VIDEO_AXI0_CLK_ARES					33
+#define GCC_VIDEO_AXI1_CLK_ARES					34
+
+/* GCC power domains */
+#define PCIE_0_GDSC						0
+#define PCIE_0_PHY_GDSC						1
+#define PCIE_1_GDSC						2
+#define PCIE_1_PHY_GDSC						3
+#define UFS_PHY_GDSC						4
+#define UFS_MEM_PHY_GDSC					5
+#define USB30_PRIM_GDSC						6
+#define USB3_PHY_GDSC						7
+
+#endif

-- 
2.56.1


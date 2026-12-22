Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797910918;
	b=UOuLTMJzLDAumOSK0P/uh7Jthhd0HN/kfmvnJiEqdrdvDbxPTxC8GUCCmFyOsUkNJyWN
	 6DOEbYoYMgmaIxXC3jezeyBX42A9UILO63ajmKFkLwaAKbQIbZQdc8AzldCDtzxlgwt4O
	 brth8ldtHAiCq+bVm3DhDPmCmEQVJ+VLZI+n44TXkGEAtItJHpruPJiTjw6e40W6yU7di
	 UEK4zVOeF9oNpLOm3b83+ZrB1V9n8DrVLCU6nvUVodVfbP1RWELJqnnPfFeq8pm7WkkVf
	 6M/Nuk5rjwuR7tWPjeSr4rorUA8YtP1xQmSE1ezVf9Lx7+14OSrQ86NGdM/WG1PPPvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910918;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=TuqRvm1Cdzlv7TMe4g68zBlc/rc7zJYskoV/pFStpbY=;
	b=Vc5h15YN/CXj+c1/i9anA0BE0Bhg0q+/uC9CSrpZonhr43+1GfwtaAYy3CcBpSYOh+x/
	 16jqhI2ZQkrsbabzPve6dOFTAXGJpx+dk9KQFBzCycWwEqq9rUsYidTQcBK20SfS3srps
	 hg0SxPCMP+L+vKrffoklZ1TgkapZjc2OssmFH05ElM0hhqa//Oao4FinfHnEy32qqmwOt
	 i0ZxFflqPkItjDkMxQmGpd08Ri/TvseFICq1WGAfWTTLAsslZMNQVsOPZHPJlcKzk5iHY
	 Q6UU9Yu3vX9R9JVMlhUswKx3EuBy1mIW01eyMisR2jjwcAV656pOEhDh/AMWDRPTL7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Im69opk8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6637A606A336;
	Tue, 22 Dec 2026 03:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6637A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=Im69opk8
ARC-Seal: i=1; a=rsa-sha256; t=1797910880; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=eIHTqR6KNzrGygiEh/jFhngS8+GRzQyP5sujioparTUn6zgSfprvnBQuQV1k5RxccnZ3bfGtRnZpF3TcC3fstIcKJQHiE7lD/K+K/+zHZY9ZV9R4N+a804ZpibNApofyyNaeTZw4Wdr1FvrN3FBn+Ga6NNr+GVHHWnFbjyDKjHU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797910880; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=TuqRvm1Cdzlv7TMe4g68zBlc/rc7zJYskoV/pFStpbY=; 
	b=GSUDDpBP4XUfHlpXc+ErYcHSg+E/0XpYCWpMTuiVsowOeEcJl0GZ/OtLimnGZtPYefCUVHVNFujwvPxoQBHVR2FoVYMxmea752cQbDiBWAxIgyZz/43zPGAO6atV+IQStWvuPCB31w5sb4um6GHZVAPsukzT6r8Ye7mREicm79I=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=Im69opk8GUBBHPyrdivjRdeZU2kTwWwoT30RNaQnrGXmWMYN8g/Su1LThvSzw7xZbJN9vIWJ6oJQry9FwI/cK/CYhI0SRrxgll0jocBfzLJl7nT60e2UJukYIwZFMaGygI8d8nLXJFJwx5CeaqQj3gj7DyRPW+DMZu81T4O4CXw=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=TuqRvm1Cdzlv7TMe4g68zBlc/rc7zJYskoV/pFStpbY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797910878693914.8348595147961;
	Tue, 22 Dec 2026 09:11:18 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Tue, 22 Dec 2026 03:41:04 +0000
Subject: [PATCH v3 1/5] dt-bindings: clock: qcom: document the Camano
 Global Clock Controller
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
Message-Id: <20261222-camano-clk-v3-1-da92da0af85d@inferno0230.in>
References: <20261222-camano-clk-v3-0-da92da0af85d@inferno0230.in>
In-Reply-To: <20261222-camano-clk-v3-0-da92da0af85d@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Aditya Choudhury <mail@inferno0230.in>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add bindings documentation for the Global Clock Controller on Qualcomm
Camano (e.g. SM7550) SoC. Reuse the SM8550 bindings schema since the
controller resources are exactly the same, even though the controllers
are incompatible between them.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 .../devicetree/bindings/clock/qcom,sm8550-gcc.yaml |   8 +-
 include/dt-bindings/clock/qcom,camano-gcc.h        | 222 +++++++++++++++++++++
 2 files changed, 228 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8550-gcc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8550-gcc.yaml
index f9423aff5dea..a67b52187ac3 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8550-gcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8550-gcc.yaml
@@ -13,11 +13,15 @@ description: |
   Qualcomm global clock control module provides the clocks, resets and power
   domains on SM8550
 
-  See also: include/dt-bindings/clock/qcom,sm8550-gcc.h
+  See also:
+    include/dt-bindings/clock/qcom,camano-gcc.h
+    include/dt-bindings/clock/qcom,sm8550-gcc.h
 
 properties:
   compatible:
-    const: qcom,sm8550-gcc
+    enum:
+      - qcom,camano-gcc
+      - qcom,sm8550-gcc
 
   clocks:
     items:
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


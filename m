Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893132;
	b=V8t79fGQXvSfVSNIyJq5eCCIsyGxx8+vazpaFwf8SGzVmg1Ty6Qw8utsSII0I24iXkF1
	 anXxpSJFCTJam67cxnB7q8CzIpoltBFjyc+VLx6iL7PkqYrApHfqoq+MCJTU4QzIVYNyv
	 x08yA1vMbqm5ibF/QNwoqSm8XZrXxm2s+4iR+LsGmYyalNvhgWEY6E1Y845Muto3WvD/h
	 JdpeY+4afSloSHhSMDkOd+TaWNBtS3S23m8hTNFrUn5qaKwSj8+LW5gZsktR2pA3ydjHj
	 n4pPdlg/am0i/Uzq5rKpqxkTB04CeW21EMB14Cmb7b5g/xp30fWuAWdjw988OIRmZ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UGDj2E58eoa9rAQjmjESfMUv135LV94/Jm36B/POSEg=;
	b=OimzlWW1q5tqMVv/GujlwljHABVz5Ixazj/k6jMCs1gjdZCn+yyerl7LJd7ac/cQnxIQ
	 YOIiou877QOD90cosODY29nwd7Ng0psrk/E9k4SQyXomnprZ3VNUHjDlU65oDrQxdz4Qs
	 +DHtnsITgS/jlMGLKl2gBHYHMopt+1XcXu7lnRx04BcAHBBdmKZRvUCidDbuPchJ8748m
	 D3YBOtJAAiCMjzlg2ulHeBm0xHN/lQmjBGPLvzalBQzijGofNDgmT1TiLzPfmQhg085ln
	 b+GeO5kKQWO8A04bSYyhVnIPN62epdwZGIW5hSOjqRhTvz0C4RiYs2GlixbhiZNiq1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qgiflnpe;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9C2606A339
	for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 08:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E9C2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qgiflnpe
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so352288f8f.3
        for <linux-clk@vger.kernel.org>; Thu, 10 Dec 2026 00:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796893130; x=1797497930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UGDj2E58eoa9rAQjmjESfMUv135LV94/Jm36B/POSEg=;
        b=qgiflnpeG4y0jaz7FckUGYnChXLWCT/bgG5zMInYUGVTcMObJmBOKunB5ijMSZTIZn
         /M530v/KsVp7h32Fzda5x8OKho3Tctpj0EClCt2s9qQzz4ArSEpgmblPJgDP87H310HR
         L5cIsqXPjPXzvKdkh+zAR2HmwWvcirV3KWgZnwVMkDIVDDpjMA0RTMvd5dLkxwKEoyLO
         TSKQN6hTRlc96N7i2iqtoFT57oD+dsH9AZfgvBfemfnAg8mqbmwVtfaRIhhm3ciXcr5X
         UGtZeSpOkb5Bn7ZDBJtQ1KeAWhZ5Lj68FisxfFTbgi2eGQWlTx0MK9cLJetcPe6f1T0I
         07rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893130; x=1797497930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UGDj2E58eoa9rAQjmjESfMUv135LV94/Jm36B/POSEg=;
        b=1HsaDTDHvXe1QF+oWa37/397VrSh+Wkq5QNyPB2JELOF3l4RNq4g6KjvYYO+alfW+N
         WB3EM+R8xaeFaNX+O0hvOdqhuoEoBOQvq0n8RupA48aav2vP0x7XvMuMO08O06K5AjZY
         xYniTfil5jea2gd2Fbwcqz0K/7dZiHjuNXr8q1GBsnKwNHXYsLMHu8E4pkA4WcCQckki
         GafbhD9sX8VL0QGQWLb2llJCCkNBrtMS56Ct+rWky/xnTMdif8nWY55oFKvUG6N9IKQO
         jAUaRNZn3lbFJZwl4gkFnNQUBPM43gzi2sUgcBiAd10UUYWc3PLf6wvzXVVYm3NXQITZ
         QJfw==
X-Forwarded-Encrypted: i=1; AL+hErGVfZNh8goKKXqv42wZEpm/+SPM1B21WdtMya8+dSI8+MPEQBO5tnF0G7VTI5XIo5apGIAHu8xhhxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS+bo+1ZYyEAjJEUoeFxJgUH3+xN4kimcIgKEgtTsoM3YtnBoB
	SsC8TkfCheNXtt+zrVMehIH765xC15qNXxewMuQQ74EVkLk8+r472p6M0EZoqvnZdj0=
X-Gm-Gg: AZFdTZfuPqsdxZGATR/tkL/sol8ODjp7uxzimRB4IuQot1gR+OkJHkYUQO1hRqB2cpj
	R+yxfqMmDmk6SJiPBDCPhAN+69jqbDdaU9kPK22d68ZmF2DR5DGW6BPpcSYeTOtHx6HPQXTSDks
	y3FL7mpzyhcZZoFrYjphV6k3Gz83/RQ93Fo/t7tplHtcFgvHW6N+TorzfocP7fwxQlikOZLTJt9
	Is7x+tIYMgemqfso0pDwhREoKr1SS08DNUrj1UC3p43/aPKUc5t06NKGJ2HAQ2elkDHHW8gxIF2
	2PqerIhyBsJej4pffnFfHxckI0OwLwSsfSr4n2/2Pqs/PnVvXb3CFR65pXkdpbpG0HpyAaax7m+
	nt78WTcyfi5cEWXa1HqfT+/6UNVKZZUPbmKptARiA7thgb04ijJRmZDcV1I5FYS91Xgx5Z8VfVQ
	foNRVtuVJ8SFNhJfP1KexSz34YyQjjzGI3mp8kXnCU+G/9M3Rvr9/kIvOlOxbVVMgdvkwbCL86z
	mmhnFt62ldHt7C+uuTVxShLaLs881hyurwMo2JZEIwjaBrLtdNrK2kgtO4ioAEoXdkkQp0rEMJ5
	zXH7ZrYONw/NfiFqBkSceuICzL/lMLQRy6YtUmynLCGqmfqqvLM=
X-Received: by 2002:a05:6000:29c8:b0:4a6:4862:28fc with SMTP id ffacd0b85a97d-4e0410c270bmr6534907f8f.7.1796893130144;
        Thu, 10 Dec 2026 00:58:50 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e22346a2e3sm2557537f8f.13.2026.12.10.00.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:58:49 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 09:58:45 +0100
Subject: [PATCH v4 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
 audio clock controllers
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
Message-Id: <20261210-topic-sm8650-el2-clks-v4-1-6f67aecea077@linaro.org>
References: <20261210-topic-sm8650-el2-clks-v4-0-6f67aecea077@linaro.org>
In-Reply-To: <20261210-topic-sm8650-el2-clks-v4-0-6f67aecea077@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9089;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=6S3wbOjw5JpSy+PSiEiHItyorlvy1vDhydLJddA7iMk=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGmnHF7vCYehKLVMdUckclTzVlnnsTlhD/Rm2oY0a
 jbiaonKJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxppxwAKCRB33NvayMhJ0cMXEA
 DMFZo9BYgnRFcwGOd6NPgIApl7QiJX/z7p2QjCtVHxKOfKWo30HkidpLQ8Q20/Phg63/d6FEa4crWB
 HwZZOQVUgxzqdnmxfKl87UAvgeVrVeQEnVIdTramJb/sARzj+JCUG+7d9pUHTLr3iX31MtBViXzxl8
 oxxz5SDQSk0mqpA+TXxmP2vXqdidoEYtcAtQJUWoKInQ/nNNHFHYa/B4OZYKsiO5Ng/M7DwYafLTv9
 zng/aOJc4tl9V47ZXb+SuGF9nH5D1Fz6mumzTG5+hQbwD5wBNZPC2bUAqpJnNVm4FTk1E7BtBDMtR5
 DaunEdYLJRM/GMm/C3rtgGByFoebTtfHDC6XNEGfHjke5N/AtBHfIyUa1FzlivLD0mRjEZ8HyTQIH+
 sei6Z0nuRRosbRfAAIxMFGGZlic8wQiJHH1J8XfRvAEJa/LDuw4m2Kutke+Y/wCrakJkdVIjUsnlZK
 JKzfPGa5pkVglC0m37vZYt+B9hFH77EKMsheLBtt5NG0olY/dXaXbi95app78yaHbYw6+nsiNJ3GR5
 2PL1XN0S1WB2xa+fHh4KBWHndsyYreZAmZ2d2V44+WeKaFH8QA4/SL/28iiXpAfiCoABkgrYR0MSXg
 3bQX1Z4js+lPSJe71cyOOtPP1EMYf1qIi7t/+jmIxHHSkIbvi4S6kXeCViwg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The SM8650 LPASS HM, core, audio and AON clock controllers need to be
described to drive audio from Linux without the ADSP firmware.

Document these clock controllers and add their clock & power domain ids.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 175 +++++++++++++++++++++
 .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  47 ++++++
 .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  30 ++++
 3 files changed, 252 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
new file mode 100644
index 000000000000..de8a621da007
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
@@ -0,0 +1,175 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/qcom,sm8650-lpasscorecc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm LPASS Core & Audio Clock Controllers on SM8650
+
+maintainers:
+  - Neil Armstrong <neil.armstrong@linaro.org>
+
+description: |
+  Qualcomm LPASS HM, core, audio and AON clock controllers provide the clocks
+  and power domains of the Low Power Audio SubSystem (LPASS) on SM8650, used
+  when LPASS is driven by Linux instead of the ADSP firmware.
+
+  See also:
+    include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h
+    include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
+
+properties:
+  compatible:
+    enum:
+      - qcom,sm8650-lpassaoncc
+      - qcom,sm8650-lpassaudiocc
+      - qcom,sm8650-lpasscorecc
+      - qcom,sm8650-lpasshm
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    maxItems: 3
+
+  clock-names:
+    minItems: 1
+    items:
+      - const: bi_tcxo
+      - const: iface
+      - const: tx_mclk
+
+  power-domains:
+    maxItems: 1
+
+  required-opps:
+    maxItems: 1
+
+  '#clock-cells':
+    const: 1
+
+  '#power-domain-cells':
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - '#clock-cells'
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpasshm
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          maxItems: 1
+      required:
+        - power-domains
+        - '#power-domain-cells'
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpasscorecc
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          maxItems: 1
+        required-opps: false
+        '#power-domain-cells': false
+      required:
+        - power-domains
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpassaoncc
+    then:
+      properties:
+        clocks:
+          minItems: 2
+          maxItems: 2
+        clock-names:
+          minItems: 2
+          maxItems: 2
+        required-opps: false
+      required:
+        - power-domains
+        - '#power-domain-cells'
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpassaudiocc
+    then:
+      properties:
+        clocks:
+          minItems: 3
+        clock-names:
+          minItems: 3
+        required-opps: false
+        '#power-domain-cells': false
+      required:
+        - power-domains
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,lpassaudiocc-sm8650.h>
+    #include <dt-bindings/clock/qcom,lpasscorecc-sm8650.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    clock-controller@6bc0000 {
+        compatible = "qcom,sm8650-lpassaudiocc";
+        reg = <0x06bc0000 0x38000>;
+        clocks = <&bi_tcxo_div2>, <&lpass_aon LPASS_AON_CC_MAIN_RCG_CLK_SRC>,
+                 <&lpass_aon LPASS_AON_CC_CDIV_TX_MCLK_DIV_CLK_SRC>;
+        clock-names = "bi_tcxo", "iface", "tx_mclk";
+        power-domains = <&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+        #clock-cells = <1>;
+    };
+
+    lpass_aon: clock-controller@6e00000 {
+        compatible = "qcom,sm8650-lpassaoncc";
+        reg = <0x06e00000 0x30000>;
+        clocks = <&bi_tcxo_div2>, <&lpass_core LPASS_CORE_CC_CORE_CLK>;
+        clock-names = "bi_tcxo", "iface";
+        power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
+        #clock-cells = <1>;
+        #power-domain-cells = <1>;
+    };
+
+    lpass_core: clock-controller@7b00000 {
+        compatible = "qcom,sm8650-lpasscorecc";
+        reg = <0x07b00000 0x58000>;
+        clocks = <&bi_tcxo_div2>;
+        clock-names = "bi_tcxo";
+        power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
+        #clock-cells = <1>;
+    };
+
+    lpass_hm: clock-controller@7e00000 {
+        compatible = "qcom,sm8650-lpasshm";
+        reg = <0x07e00000 0xa000>;
+        clocks = <&bi_tcxo_div2>;
+        clock-names = "bi_tcxo";
+        power-domains = <&rpmhpd RPMHPD_LCX>;
+        required-opps = <&rpmhpd_opp_nom>;
+        #clock-cells = <1>;
+        #power-domain-cells = <1>;
+    };
+...
diff --git a/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
new file mode 100644
index 000000000000..1e37ea2cbef9
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
@@ -0,0 +1,47 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2021, The Linux Foundation. All rights reserved.
+ */
+
+#ifndef _DT_BINDINGS_CLK_QCOM_LPASS_AUDIO_CC_SM8650_H
+#define _DT_BINDINGS_CLK_QCOM_LPASS_AUDIO_CC_SM8650_H
+
+/* LPASS_AUDIO_CC clocks */
+#define LPASS_AUDIO_CC_CODEC_MEM_CLK			0
+#define LPASS_AUDIO_CC_CODEC_MEM0_CLK			1
+#define LPASS_AUDIO_CC_CODEC_MEM1_CLK			2
+#define LPASS_AUDIO_CC_CODEC_MEM2_CLK			3
+#define LPASS_AUDIO_CC_CODEC_MEM3_CLK			4
+#define LPASS_AUDIO_CC_RX_MCLK_CLK			5
+#define LPASS_AUDIO_CC_RX_MCLK_CLK_SRC			6
+#define LPASS_AUDIO_CC_TX_MCLK_RX_CLK			7
+#define LPASS_AUDIO_CC_WSA_MCLK_CLK_SRC			8
+#define LPASS_AUDIO_CC_WSA_MCLK_CLK			9
+#define LPASS_AUDIO_CC_WSA2_MCLK_CLK			10
+#define LPASS_AUDIO_CC_TX_MCLK_WSA_CLK			11
+#define LPASS_AUDIO_CC_TX_MCLK_WSA2_CLK			12
+#define LPASS_AUDIO_CC_CDIV_RX_MCLK_DIV_CLK_SRC		13
+#define LPASS_AUDIO_CC_CDIV_WSA_MCLK_DIV_CLK_SRC	14
+#define LPASS_AUDIO_CC_EXT_IF1_CLK_SRC			15
+#define LPASS_AUDIO_CC_EXT_IF1_IBIT_CLK			16
+#define LPASS_AUDIO_CC_EXT_IF2_CLK_SRC			17
+#define LPASS_AUDIO_CC_EXT_IF2_IBIT_CLK			18
+#define LPASS_AUDIO_CC_EXT_IF4_CLK_SRC			19
+#define LPASS_AUDIO_CC_EXT_IF4_IBIT_CLK			20
+#define LPASS_AUDIO_CC_EXT_IF5_CLK_SRC			21
+#define LPASS_AUDIO_CC_EXT_IF5_IBIT_CLK			22
+
+/* LPASS_AON_CC clocks */
+#define LPASS_AON_CC_MAIN_RCG_CLK_SRC			0
+#define LPASS_AON_CC_AUDIO_HM_H_CLK			1
+#define LPASS_AON_CC_TX_MCLK_CLK_SRC			2
+#define LPASS_AON_CC_TX_MCLK_CLK			3
+#define LPASS_AON_CC_VA_MEM0_CLK			4
+#define LPASS_AON_CC_CDIV_TX_MCLK_DIV_CLK_SRC		5
+#define LPASS_AON_CC_EXT_IF1_CLK_SRC			6
+#define LPASS_AON_CC_EXT_IF1_IBIT_CLK			7
+
+/* LPASS_AON_CC power domains */
+#define LPASS_AON_CC_LPASS_AUDIO_HM_GDSC		0
+
+#endif
diff --git a/include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h b/include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h
new file mode 100644
index 000000000000..2849729a2e56
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h
@@ -0,0 +1,30 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2021, The Linux Foundation. All rights reserved.
+ */
+
+#ifndef _DT_BINDINGS_CLK_QCOM_LPASS_CORE_CC_SM8650_H
+#define _DT_BINDINGS_CLK_QCOM_LPASS_CORE_CC_SM8650_H
+
+/* LPASS_CORE_CC clocks */
+#define LPASS_CORE_CC_DIG_PLL                           0
+#define LPASS_CORE_CC_DIG_PLL_OUT_MAIN_DIV_CLK_SRC      1
+#define LPASS_CORE_CC_DIG_PLL_OUT_ODD                   2
+#define LPASS_CORE_CC_CORE_CLK                          3
+#define LPASS_CORE_CC_CORE_CLK_SRC                      4
+#define LPASS_CORE_CC_EXT_IF0_CLK_SRC                   5
+#define LPASS_CORE_CC_EXT_IF0_IBIT_CLK                  6
+#define LPASS_CORE_CC_EXT_IF1_CLK_SRC                   7
+#define LPASS_CORE_CC_EXT_IF1_IBIT_CLK                  8
+#define LPASS_CORE_CC_EXT_IF2_CLK_SRC                   9
+#define LPASS_CORE_CC_EXT_IF2_IBIT_CLK                  10
+#define LPASS_CORE_CC_LPM_CORE_CLK                      11
+#define LPASS_CORE_CC_LPM_MEM0_CORE_CLK                 12
+#define LPASS_CORE_CC_SYSNOC_MPORT_CORE_CLK             13
+#define LPASS_CORE_CC_EXT_MCLK0_CLK                     14
+#define LPASS_CORE_CC_EXT_MCLK0_CLK_SRC                 15
+
+/* LPASS Core power domains */
+#define LPASS_CORE_HM_GDSC				0
+
+#endif

-- 
2.34.1


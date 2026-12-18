Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588178;
	b=YYjBiOxCRs56temJMdKGvX7nGeIFgtAspN30UxnpuowFp225A8qZcgcZy8JIwij88TJz
	 8us0tlCSVkJ91ElKZfdK3iJ4q8fL2DMzflMv2YuDWHVH/1UprmjBdfjsnrluUsf590rY/
	 4g5PO6QbwicJOnkgwJr19qFcwgZtz1BLabP+vrG9MjOwCx8UkaJg2HnQUXqTLGD0IdzZ7
	 zVfGSPkk8RkhzodFxjFKEjyzLbTDl9OGDTSmoOj2u9Lg/0kYAV7A6WZV2cdP32sSm79eX
	 CVVDDsrAB/GD8VXgvBEfIKSOEcFjQ5pjqShDlYExJ+LY7QPcyc33ktIu8OrteolENtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=owZkNLcRt/cEeGBHLhtn9nk3KJFpRbenytrkM99nsyQ=;
	b=aYAxHMrO0BvYExHwx/FNXn2Ub0m08d5sc9IKfKdJKfPNgwg2VwIaJ20rs66FZVppMGbY
	 sRxe3XQhIYLuPtBTCb3VjrKsMtXLS/4hYF6HHHzs3A/Q4e4D7M5XZotEoCGsZoJ9y49uU
	 b1BLaR9+vD3FeY+cW+t56eZ+Md5bMOY7Atj5BSMnbowTGlkCO/gu6l3NUrgv4MG4rWG3C
	 1xtbNOOC+AWWRmCpK42nugeChHRDC4UCPGmmUnxdC8JQPKsTVLf1VS62v93MoqeheIHsH
	 Zm5mK7iAvLEI6QoDxI+AqwxjrQmPl/2NIkvDWt84ngbEG2NjsBQt7O5q7KWc0HdINnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RvqXpfiK;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0261606A334
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0261606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RvqXpfiK
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so15352775e9.2
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 02:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588176; x=1798192976; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=owZkNLcRt/cEeGBHLhtn9nk3KJFpRbenytrkM99nsyQ=;
        b=RvqXpfiKUTcQSWV9zkLLp4qtOTrNIWBl1RpHZ9ljgRG6c40TIjzJnZDapvljKzhG6J
         GPWBpMNE5bI30wPbM8SX9p4DdceHSoOpg7h7SI8+t8z1HaeXN5b7nw0rd1LXUb2Mnwx9
         Od3MRRlI9GYO5/4sZsbyuI/SaD0P+pKZu4OJiqH+SX6rPgpaXUEyJY7k2cow9PK/6gry
         JoArDj3PY/WQsJxkpmXhgBqW770BpU9REBEmTIFGr8YS0MFExCryM6wJy6g5/w5BUHQg
         9hT7imTiBy3vWgT74MnQ+Waziu2va32sotiV93JITDCCSMIbDiw1YV2dHepagVc6QVKQ
         x6zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588176; x=1798192976;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=owZkNLcRt/cEeGBHLhtn9nk3KJFpRbenytrkM99nsyQ=;
        b=N6CRX4HyRuIhI0mmoWywa4uTpj6hI5VUKgZ5wpm+hBTYHrBRKPaUqgdUp6SeIptnnW
         ccwuG8LEc5MGTQ+JkBRQ9Xwoy+GlAmy+T3iYBja1cvxng6qz5NSEoDNQ++sCNqNEq91S
         JX5/WoMy5sBaWn5SVW5KePEzJX2pyTmxegsMX1PmgHsBniNvIZXaTHGGH87cuYzfDY3u
         +3+TqPc6Q0NA/0cl+N2kfsI+e5ZJYJjqSwHvpCadokFZG/1sqFRlSpS7NeJ4FNtQWPfW
         apeBrTnFnvivp9qCnt5FvE9ieRe75uLUYbMRUF+jKRQ5B4QNxKn4zA6DcIBKGlt182Ut
         d+dQ==
X-Forwarded-Encrypted: i=1; AL+hErGOze3gyKLOwYnldT/kXYf3/ojz5KOgqecQi7Am+VVgVty39vL7llZGvt4xzC/JVayB29Q8jXJB9tU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/wpEX8966gl5fJ2avVh5+CUMzU6PrMYayrk8v5w1Kiqp8iO1a
	o30vBW/SnD/dPyJ8LOHZ3zx3edRZyXSsQK5kl6A04/0yldEx9xT2/CSvfnGtYYx+Mj0=
X-Gm-Gg: AZFdTZdzMKc0AAChZpCSTpF8SW8gYyBfvv1WkAzXQ6m25/uFX44g3fLfJBrdozfZ8Od
	kf7qL5p6Q+0yTDcNwP7M8I5mutqVmgb3a6ZAOZj5uUdzrEfWBKIs43fpetpLW5QBnbpLFfXFxkM
	U3vP7PNl6wwFlFfQWelAuTIcjGMK+HMqqLYp+TbX1hR02ONkv+Bq5M9gN/2ILXqhwYnx+oJJ1as
	5D/eCc45XxnWTkxBCXpynInTSy3WXBCeoUo8lA4qi/OBVFVrK52D0Xz577LNwUsKhW5NOAAtt9a
	iAx5BGnYGVSa1TRNlXnYnA4XTCWo7ErHACOoqU012UBVImP8wauZ/VBfZOt/a7IHayTkMfoDfnC
	YUBeUlVPbVYsiwnNz/9iKjTzJMZrTDbKe+IheCHS4xpexFAzJbpD432JuxzzhnmzVDe8Xmv9+VT
	gexBwstSWYAp/vNRe27LxAfis1OYShzQQLvyUk/aT+V1HNGtNcS9hiLDC4Xo9Q60XCymrmm9H8n
	xt7iKX4+a4Hi1RiqLM1jAj5z2sL9++K74vcMiFICuTmQlhnGdIbOaLUxbH3HG8OR+z40IeuxbEH
	mRiZHjOm+RULEPqU5R0foJS+hJdHg7BDa1U0NxPvR1Hv/RZHwjvdt9o2LURy3vFavQCRY1M=
X-Received: by 2002:a05:600c:4f45:b0:4bc:3209:9983 with SMTP id 5b1f17b1804b1-4bd9df46e2bmr83539035e9.3.1797588175827;
        Fri, 18 Dec 2026 02:02:55 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm322785765e9.10.2026.12.18.02.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:02:55 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 18 Dec 2026 11:02:51 +0100
Subject: [PATCH v7 1/2] dt-bindings: clock: qcom: add SM8650 LPASS core &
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
Message-Id: <20261218-topic-sm8650-el2-clks-v7-1-c1dd880dabb6@linaro.org>
References: <20261218-topic-sm8650-el2-clks-v7-0-c1dd880dabb6@linaro.org>
In-Reply-To: <20261218-topic-sm8650-el2-clks-v7-0-c1dd880dabb6@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8987;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Qzk19abQnhAJNLUT3ksMSHgNORW+KjnUaRQpygLjV1g=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQTMjEC0MlTB/FwhwPtThpn7kSVwV8Dd37uu04zM
 1lRxO4+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUEzAAKCRB33NvayMhJ0bB+EA
 DIpd9kE5TVsgsnCVUO0AqupCDJ+O8A+Gg4y9GUx4V5KRcSpty/MsyRoY6g52b34BQxV4vrDd4iKjBL
 k4yWmmrf3v07GR5f1csIYha8kZMwt7aC0N9mCMfmwECagcwnUzGVb7IbwYsZqyQq5lDgxIs+CWmpl4
 CEMYXY13hZpegcgKnJ+C1KCUpynu5yAJ3N6RET1xGJDYE9vZUGcaMV/DnO0dsUURn9QW5YdzGGE0nb
 B+BDLsS0/ohFsOQ2xPjyy3ezWRmtrLHJA3dotvIKeT4B0/NbHBsDRwrJ22RJmZWS7KDemetLSZt2dV
 U1QojOkLDXCeuwu6e6Y7Ukw7eDTnvziUySiHEl+k/iMm6vOealSHhsjrS1Hd4wOXrkZz4zxub+TUJq
 bsE0k0f0FYJSDuf7L7DzMuIq0qNviRZPiaMGePYC09ulfbvhX8bJ9CcZtsW3RXqgVwt/py+62VdBqX
 +VFjT2B3PPHf7+8kBcR1cHR4YL3ikRu+3xt0UMnBEsNdlNmtRqKyZbL5V/9CjD7LpS+36CuY+qXzqh
 +VAbud5jCh3rqhUUveErpiMoYGNq7ie7Lq4JqkhWm9fYRAJlGT9+WrcyDlonDNpwQDORjtd9oZhJdi
 8StxHS02JzDArTIxRQv78CmJXCD6mdQ9gv8mYiiYEW7Fi8HhHepDnoYhQQmg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The SM8650 LPASS HM, core, audio and AON clock controllers need to be
described to drive audio from Linux without the ADSP firmware.

Document these clock controllers and add their clock & power domain ids.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../bindings/clock/qcom,sm8650-lpasscorecc.yaml    | 174 +++++++++++++++++++++
 .../dt-bindings/clock/qcom,lpassaudiocc-sm8650.h   |  45 ++++++
 .../dt-bindings/clock/qcom,lpasscorecc-sm8650.h    |  28 ++++
 3 files changed, 247 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
new file mode 100644
index 000000000000..deb51ba4c7e8
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8650-lpasscorecc.yaml
@@ -0,0 +1,174 @@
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
+  - power-domains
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
+        '#clock-cells': false
+      required:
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
+        - '#clock-cells'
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
+        - '#clock-cells'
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
+        - '#clock-cells'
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
+        reg = <0x07e00000 0xc000>;
+        clocks = <&bi_tcxo_div2>;
+        clock-names = "bi_tcxo";
+        power-domains = <&rpmhpd RPMHPD_LCX>;
+        required-opps = <&rpmhpd_opp_nom>;
+        #power-domain-cells = <1>;
+    };
+...
diff --git a/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
new file mode 100644
index 000000000000..96cfe041d3dc
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,lpassaudiocc-sm8650.h
@@ -0,0 +1,45 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/* Copyright (c) 2026 Linaro Ltd. */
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
index 000000000000..68bcff789be0
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,lpasscorecc-sm8650.h
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/* Copyright (c) 2026 Linaro Ltd. */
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


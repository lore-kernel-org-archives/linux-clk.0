Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417194;
	b=BcXtivBGhn3gPELW+sAhIAHbTI3ApU+FriF7RYgX7ZkSo0u2F0lmDfsSM/4hdBYlCLtT
	 BegSuAf64CEuc0f5lX/QnuUztNB3rT+NfqVSqBy65ac6DmpMcfHsS5hY6+Usb9sCMDVNo
	 p6k5WiH+egnSWU4jabRFM1zWMmRqf1FzopsoG/tttT99G5deDVcnMtmAgce3A2uoE4jOU
	 AtuG40JraW1b/OPOVLgQf/aYMexChSgxWri52A0cUUg35LLKtJ+dolmHYNeXTh3vxHKNL
	 csne3oYcIBSYGCai2+W9HR7dtFEWv1SAujStNGv+cZNeU7XwM3kYHIidWU0LCOHAPsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417194;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=1dIniH0BbYWHOYBrAWPtgq4GBoPaPyJDY8XHeV02C08=;
	b=5rn5Xbrj1azW7Tw9Bc6k7OgzWb3X4T6tN8qVXp13nhFcf2Iac8XgowcVHQvZLj3L0gNo
	 Ix2LMdh0RqJ8Andkz3q+Srl/Ou3QtBIqp/OWaoj9rWDp42jewNPqnZzc7cDC4yoIc6yJP
	 pEj/fEnwncZndPn1iXNm6oesyoBXMa6MKTDhW0tj1XObC+frkZgJow5go9mhQrM0bUkZ9
	 r0+NcMJmLaSnuAgikF/9IqQXcrRWnuGwla3SleDppiNtQpGW5VW4lOeZA3JrVrBy3yvdI
	 a9EqsSpVvT3IFjeUEnhqe9+HyJO58RcLYiWKVIzi2cwhOCIeeczdK5xXu+WvQ8rftEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xBCxAf3l;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32AB6606A683;
	Wed, 16 Dec 2026 10:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32AB6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=xBCxAf3l
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C6F174E419E0;
	Wed, 16 Dec 2026 10:33:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 871D860887;
	Wed, 16 Dec 2026 10:33:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AB744103C1F0A;
	Wed, 16 Dec 2026 11:33:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797417191; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=1dIniH0BbYWHOYBrAWPtgq4GBoPaPyJDY8XHeV02C08=;
	b=xBCxAf3lsEERcScJiaBmLsIqy9YXShJm85YzKW6rACOk6FEiBYoRwicqACXjrDknjVNWgQ
	7iyd3BAPb8HwPySKFFLVHx+sw4V2oynzr0QybdgZ0V8pw58kV2QUtKes/9nnR8XY7pYCTU
	uF1eYJN0VexjYs5YdJ87HG35n9VtW4s80hvPNPFTr6+ua/sT5AyOVd13dpcnuYz+pnEJhP
	hlwnUZQ3WA8ldR/4ufa/4h5z87/teDcH63C8OwRHHVxCCjE0jS9axw9A5PiZK1jCm0djNr
	mYLlQ99dcKID6qDp6oFWiUDUBi4s8GTWFaFt09+vEOk6g9dH2PKoKZQGCjhdtQ==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Wed, 16 Dec 2026 11:32:42 +0100
Subject: [PATCH v3 2/4] dt-bindings: clock: add Metanoia MT2824 CFG system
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-mt2824-clk-v3-2-676473df6f0c@bootlin.com>
References: <20261216-mt2824-clk-v3-0-676473df6f0c@bootlin.com>
In-Reply-To: <20261216-mt2824-clk-v3-0-676473df6f0c@bootlin.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Add the devicetree binding for the MT2824 CFG system controller. The
CFG block is shared with non-clock functions, so the node is described
as a syscon and exposes the clock gates directly.

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 .../bindings/clock/metanoia,mt2824-cfg.yaml        | 62 ++++++++++++++++++++++
 .../dt-bindings/clock/metanoia,mt2824-cfg-clk.h    | 35 ++++++++++++
 2 files changed, 97 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg.yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg.yaml
new file mode 100644
index 000000000000..e77da5460de8
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg.yaml
@@ -0,0 +1,62 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/metanoia,mt2824-cfg.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Metanoia MT2824 CFG System Controller
+
+maintainers:
+  - Jun Chang <jun.chang@metanoia-comm.com>
+
+description:
+  The MT2824 CFG block is a shared system controller, containing system
+  configuration, clock gates and pin mux registers. The clock gate
+  provider consumes the platform clock dividers and exposes one gate
+  clock per peripheral.
+
+properties:
+  compatible:
+    items:
+      - const: metanoia,mt2824-cfg
+      - const: syscon
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: platform clock divided by 2
+      - description: platform clock divided by 4
+
+  clock-names:
+    items:
+      - const: pclk-div2
+      - const: pclk-div4
+
+  '#clock-cells':
+    const: 1
+    description:
+      See <dt-bindings/clock/metanoia,mt2824-cfg-clk.h> for the valid indices.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - '#clock-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/metanoia,mt2824-pll.h>
+
+    system-controller@10010000 {
+        compatible = "metanoia,mt2824-cfg", "syscon";
+        reg = <0x10010000 0x9e0>;
+        clocks = <&pll MT2824_PLL_PCLK_DIV2>,
+                 <&pll MT2824_PLL_PCLK_DIV4>;
+        clock-names = "pclk-div2", "pclk-div4";
+        #clock-cells = <1>;
+    };
diff --git a/include/dt-bindings/clock/metanoia,mt2824-cfg-clk.h b/include/dt-bindings/clock/metanoia,mt2824-cfg-clk.h
new file mode 100644
index 000000000000..b646498cd0a4
--- /dev/null
+++ b/include/dt-bindings/clock/metanoia,mt2824-cfg-clk.h
@@ -0,0 +1,35 @@
+/* SPDX-License-Identifier: GPL-2.0 OR BSD-2-Clause */
+/*
+ * Copyright (C) 2026 Metanoia Communications Inc.
+ */
+
+#ifndef _DT_BINDINGS_CLOCK_METANOIA_MT2824_CFG_CLK_H
+#define _DT_BINDINGS_CLOCK_METANOIA_MT2824_CFG_CLK_H
+
+#define MT2824_CLK_GPIO		0
+#define MT2824_CLK_DMA		1
+#define MT2824_CLK_QSPI		2
+#define MT2824_CLK_SPI0		3
+#define MT2824_CLK_SPI1		4
+#define MT2824_CLK_SPI2		5
+#define MT2824_CLK_SPI3		6
+#define MT2824_CLK_SPI4		7
+#define MT2824_CLK_SPI5		8
+#define MT2824_CLK_SPI6		9
+#define MT2824_CLK_SPI7		10
+#define MT2824_CLK_I2C0		11
+#define MT2824_CLK_I2C1		12
+#define MT2824_CLK_I2C2		13
+#define MT2824_CLK_UART0	14
+#define MT2824_CLK_UART1	15
+#define MT2824_CLK_UART2	16
+#define MT2824_CLK_UART3	17
+#define MT2824_CLK_LVDS0	18
+#define MT2824_CLK_LVDS1	19
+#define MT2824_CLK_IQB		20
+#define MT2824_CLK_DPD0		21
+#define MT2824_CLK_DPD1		22
+#define MT2824_CLK_OTG		23
+#define MT2824_CLK_MSHC		24
+
+#endif /* _DT_BINDINGS_CLOCK_METANOIA_MT2824_CFG_CLK_H */

-- 
2.56.1


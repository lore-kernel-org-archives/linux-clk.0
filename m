Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587284;
	b=Cs2lDpG0/xr7DVr7kp0ueVbliiZhhZOPFf1fC9vWZbWFFD6HsHjJ3bEuPfQWxNRPJims
	 iR+p7+QamOaOLaCrOHJP++jUaYRZqzsK8k5qq071xteb5rHg/vXgfTwuXGDWeY7ZGS74n
	 3TfIniqfvKg8Nuwtt82uhOoQh6442ze+AfquMTU158bcWHtcTZSEDQjpoOK3OjxZ89fNQ
	 qITM+gnS3lZXAM5e1riwIIqrg5m83psVqH486Qj3CtI3CxKQykQSZ1qMyPxZROkqvKFUM
	 u/EhfATleUOLdTtekiIXVbgbW4Kwq952akTyO+6fZ3U/P+eT73xsoBspBDmWLkp7T+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587284;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=/eHtkIhvhiDyFwT/dcIZPrsw+5IXeNxovUdvzAukChY=;
	b=s+O87d4trpBH1fQ/C8wD9MbX93zCvTRYL+IjNy55qjKnFAysXsjQci9C1aRB9M5xSLEB
	 dhF1Wx1aKu/rS/fG+DU3k1gs4cGiCEaRijX2P3L0OvATASA3g4tAiWwnoQXn0uE4s/20W
	 GEGBn9pv84q5kSM7P+R1igr2HUzoj3pQUK8oybu8eKtoCQrtmlhcgB+ymo2+ytSNAlBzY
	 10/ZGzq6TovcwA9fn605cWMjuTyb30l0DVi2rPyHeLlvIhs/uT324RfQX0jZWU6y/fS14
	 ycQ4QLw3IlZEDjlDLA3sKt+MwM7+00uVsWx2/Gu2PUoI4CmA9MVxIIiNCftqPzFRmXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oSZBLBV1;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2A4606A685;
	Fri, 18 Dec 2026 09:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2A4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oSZBLBV1
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3F2CF1A1B1B;
	Fri, 18 Dec 2026 09:48:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 128166054E;
	Fri, 18 Dec 2026 09:48:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 71D24103C1CE2;
	Fri, 18 Dec 2026 10:47:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797587280; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/eHtkIhvhiDyFwT/dcIZPrsw+5IXeNxovUdvzAukChY=;
	b=oSZBLBV15t96JWdTUVIGaSNe+k21O+Hr2+4V7nFamr6V2nwQ+MWMWMvKfvqBvbX2amM/vI
	WMwrcMj8znkme3QgpxOffZe8E0Qa/8AaqbpxgRQfgN1l/3+kMNRk7X/Vkzd34v7yaRHCai
	oiH0vmgGJnMWcoNR2YJ4zOtotGCKHQnocC6qQebqi2Cu0TCP28X2OrNlA/5IdgN4FP78/u
	uOrLNmRto6HpaZBj27jdM7ZRp3Js9IQ5iSQayqqzp5hlcrPXkkh2uB+RBdSGoLro0TKrTM
	/eNJ8AtsSzCuY8BSwHo9F2zkREdQYxmqDT3TyjSAg89yVNAEn4xOkIuwQPDcOw==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Fri, 18 Dec 2026 10:47:09 +0100
Subject: [PATCH v4 2/4] dt-bindings: mfd: add Metanoia MT2824 CFG system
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
Message-Id: <20261218-mt2824-clk-v4-2-e0b6d7f79c2f@bootlin.com>
References: <20261218-mt2824-clk-v4-0-e0b6d7f79c2f@bootlin.com>
In-Reply-To: <20261218-mt2824-clk-v4-0-e0b6d7f79c2f@bootlin.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>, 
 Lee Jones <lee@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Add the devicetree binding for the MT2824 CFG system controller. The
CFG block is a multi-function device shared with non-clock functions,
so the node is described as a syscon and exposes the clock gates directly.

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 .../bindings/mfd/metanoia,mt2824-cfg.yaml          | 62 ++++++++++++++++++++++
 .../dt-bindings/clock/metanoia,mt2824-cfg-clk.h    | 35 ++++++++++++
 2 files changed, 97 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/metanoia,mt2824-cfg.yaml b/Documentation/devicetree/bindings/mfd/metanoia,mt2824-cfg.yaml
new file mode 100644
index 000000000000..3289040537e9
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/metanoia,mt2824-cfg.yaml
@@ -0,0 +1,62 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/metanoia,mt2824-cfg.yaml#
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


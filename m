Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900293;
	b=wRGugWnuzqr4i4aWaqfWJmpdDDTNHTUtfF9LvgJlsuvuIKeqfWrHaaNA++V1C7VsuAFM
	 iFlZEskZRgLOdcVpxvb2jHxSZbnv39ZK0VEU0l0RdkvGMqpWJtS7boeEqV+zolB6kZi25
	 CXG70jpEqwD5l2IuT8POvk2V1KXxd+q4QXDmTZjIcYBsoke6Dme2YoR+vSackCLRdG6/j
	 TzRp8/L/1wwoM6XQ9Yn6Gcn9y629D+LkVTl/jY4M+LP5QxlFJ0YM6679L1h306pJyk//p
	 J4ZcUUAG+hyC7M4TS4tMZOMcS+ZHpaIy0PwhFfKeU/BWZiJRPC/SjqonWeXBdxeVG1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900293;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=I7f+cj0hKHB+T2AhCQpT2b9VhPI9cFUgODteJBISCTM=;
	b=I1yGGbBaEMMBOQGgtKv8ExBhwfU5xSB9GqgNIj2EFAZFPf46caLWon7HZajzmeJyAAvH
	 QjtSBXDae3UlcMNZxJTnnWxgKQFMlmXwTbemMIz2u1XhjDuA7dn/8n9qrc+8E0d42vJmQ
	 HkqOY2cw4+aO/KwLky2Mv0kG+9Gww2QSINqV7E3NVtVzlju3oGJOnx39a6+eYL1DYPcXG
	 dzf15bKfgOEqUEXnO3YqqhOkLeOHyO6T6Dx3IhnyhTJCEbcwss3FEe3rg1dBZvwjOPbf0
	 Q39T0MCGFuVk4ugITfMgcIXABHelDm8Pg/8n80HkjXQvS+RPz5FrSjVxvoZze1vFBhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RilEsNxK;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BE2606A323;
	Thu, 10 Dec 2026 10:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2BE2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RilEsNxK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9E32EC08CBA;
	Thu, 10 Dec 2026 10:58:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 28CD5604ED;
	Thu, 10 Dec 2026 10:58:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 446B411ED225D;
	Thu, 10 Dec 2026 11:58:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796900285; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=I7f+cj0hKHB+T2AhCQpT2b9VhPI9cFUgODteJBISCTM=;
	b=RilEsNxK+5g4ymZBGrkMLqbhMGn/rK3VcY+KStPEDv4LnWTpkozjz+ePsqN/xsP67MC/xk
	c1vnaInV89mBobw9Zusaaic3FXadFROcxqqDkhDdUwxfhF8Zqa8xCwgWiRayIUAw1eTy6s
	Iu0qcRFeFUxGd1mMrbhqcoVacgrNj1QmilnDOEKRAId2O1kO4u3jYXRXxj1a0xFoGY7OoA
	4Dj/k9x8viR3g9COZR2gykItz/O3NRLbjIrqI6eU6sC/PnuX5CYS0dtvbM0mWCjlrSDMKX
	fV1UbZjKEkAb3HTh4H46MgM9O5YITe4oDEMNQhn/D5laYC6bF/PrxhvPe73m3Q==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Thu, 10 Dec 2026 11:57:32 +0100
Subject: [PATCH 1/4] dt-bindings: clock: add Metanoia MT2824 PLL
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
Message-Id: <20261210-mt2824-clk-v1-1-3b9858947189@bootlin.com>
References: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
In-Reply-To: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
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

Document the MT2824 PLL clock controller. It takes the external
reference clock and generates the platform clocks (pclk, pclk/2,
pclk/4, and the PLL out3 clock). The rates are programmed by the boot
firmware and are read-only from Linux.

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 .../bindings/clock/metanoia,mt2824-pll.yaml        | 55 ++++++++++++++++++++++
 include/dt-bindings/clock/metanoia,mt2824-pll.h    | 16 +++++++
 2 files changed, 71 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
new file mode 100644
index 000000000000..83ad8a08fa20
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
@@ -0,0 +1,55 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/metanoia,mt2824-pll.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Metanoia MT2824 PLL Clock Controller
+
+maintainers:
+  - Jun Chang <jun.chang@metanoia-comm.com>
+
+description: |
+  The MT2824 PLL block generates the platform clocks from the external
+  reference: pclk, pclk/2, pclk/4 and pll-out3.
+
+  The clock rates are read-only; the boot firmware programs the PLL.
+
+properties:
+  compatible:
+    const: metanoia,mt2824-pll
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: external reference clock.
+
+  '#clock-cells':
+    const: 1
+    description:
+      See <dt-bindings/clock/metanoia,mt2824-pll.h> for the valid indices.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - '#clock-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    ext_clk: ext-clk {
+        compatible = "fixed-clock";
+        #clock-cells = <0>;
+        clock-frequency = <20000000>;
+    };
+
+    clock-controller@10040000 {
+        compatible = "metanoia,mt2824-pll";
+        reg = <0x10040000 0x20>;
+        clocks = <&ext_clk>;
+        #clock-cells = <1>;
+    };
diff --git a/include/dt-bindings/clock/metanoia,mt2824-pll.h b/include/dt-bindings/clock/metanoia,mt2824-pll.h
new file mode 100644
index 000000000000..2abe657eff4d
--- /dev/null
+++ b/include/dt-bindings/clock/metanoia,mt2824-pll.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0 OR BSD-2-Clause */
+/*
+ * Copyright (C) 2026 Metanoia Communications Inc.
+ */
+
+#ifndef _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H
+#define _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H
+
+#define MT2824_PLL_PCLK		0
+#define MT2824_PLL_PCLK_DIV2	1
+#define MT2824_PLL_PCLK_DIV4	2
+#define MT2824_PLL_OUT3		3
+
+#define MT2824_PLL_NR_CLKS	4
+
+#endif /* _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H */

-- 
2.56.1


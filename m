Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003221;
	b=XhY2pCNNst5U28h0ZRNjfFEq+kqYNohjOqeXR8w3hAMwrm30uxOi4jF1tHgBC/oLQ5ve
	 kkkbkaptQ+IAVwxfZYTyHi6XOFmeykG4TeyIJ+Oqf9VD9XZ4zycCz+Geo8gFok+jf9+jJ
	 fIJZ/RKBedilZxcbYMKPUMVKqN0NjMsPiG5PuqaUkYh8PBcAee0BM/mFfJRGZ1CJKsAa6
	 mp0/SSd6YSNlUTgA+JqLkSM2wvrNQWnPJ1LgY3D7RnFj+VOxz54GUnMiPmYCtloYoX6BC
	 66+GDG0rlQgCG8zsb8ENWeZqTn3r0JbH0SIrWpCYbljXW6wvPB2WyYrxZ3Q1P673+Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3PLbEEgw7R4V3HsLbebbA51BslleT5+o5hfuCRT0l6Y=;
	b=rTK+6W9oXekbLlUK9Kw2xbz3stzPhuikq0ybjl7jB962q8gUR9qRtxVXudYhEczHUv4Z
	 gCmV9XhHLjyau7kdbGKKZNJnA+SeNOQ2kRQVRdqLuFYTig1eLFlGssSWduw52i26BWtEc
	 7goFzp43Y+vk5H6AnCQ9OTUWwF+XmHN7FhDTFw4aDO8TDARRBvz9sgdHxTdRY50YVNAGQ
	 ad19LxxeI/B+/tDT4aFAEta7FaamugAF+YXOJLbXcjmWsB42g97PYFGg+CO0lQ1JXvWKn
	 cyOqxTEQEhy5lOGtg56+gJ37qR4sOiwjYSjd3BIKAbQlTrXgQtx2M3pSt+KNh/BGkZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O/w47slD";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CFD606A329
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 15:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3CFD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O/w47slD
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so6022425e9.1
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 07:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797003219; x=1797608019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3PLbEEgw7R4V3HsLbebbA51BslleT5+o5hfuCRT0l6Y=;
        b=O/w47slDeI0shrotkzDIjaUFYvaZf8bfE9CMC5RCtOpJ50cYrGu2d5qVaySfSq10VP
         SPOy6xm7dEPPccx51Bm3zx/y/02iRFXVipJuSDfa0R+HKSbn+/U9pk+iNFkzhPBdqyfy
         ZqqIVMfqE7VaPcaGuFqQ/DQvmjTJg8pliJ/GshUd6nRHbi0eeI17rW19KgN3IDMv4a6H
         DzkV6dLlTQSfSBQXRhjfa747zXsLZLLl15Dk4VuwOTJExtxn2Mo/ed3fwN/G2aY0cYAP
         uhq7/pPHMxly2Zqc8sMSeHwQVSkcdPrGF3VI0GMb/BaAGgQHuBe/pYgVaU0QSG5jfMVq
         1e3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003219; x=1797608019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PLbEEgw7R4V3HsLbebbA51BslleT5+o5hfuCRT0l6Y=;
        b=l2bmGFF39BdqiGkuClJAETpnEIvlucoqsQ/xM433WMrCdVYxdnN/1CRsOrqeNgwsYR
         /KE6TGYADKBqCklpK9dgNLxA/9+YWaWA8bme3+fxtPYKttMhNWqr2ahSk6xGOoA7FVeA
         TIDibEtSqa3nde9QbtLejuXwff2sDKW2JtdsdaUf60Cg83CmwgTtQnY/bTAmiyOcBvvn
         uH90WYeq2xNXReaY0uPY6kEKPScr+vg2NChVLD5XST2X2CdC3MX65zHn27c/zQMl/Qmh
         UHGgMEYGDAlVnSnvwIuhi6R/BVJBAY9D2qotbUzA07Xi9Ig+L97Wi2xGzqoFjkx9M0mi
         t0gQ==
X-Forwarded-Encrypted: i=1; AL+hErFjSdhuqaaJvl0VnKUO0MHQWcloXE9Dzk5FES9738dpbyMi5PxJDrEBolSzZ/+AT+xLeK5izOH+oJI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yTEnroAoxkUSUE59TwaBuE6oW1ptam+52telW1ZUKmEGBqx1W
	08pNyBeo+GIEx7KRKcBxJ9Hj/Ek1Vulj1K9cCfWEBC4QX49geWfSmxjt
X-Gm-Gg: AZFdTZekg7VBwcSi1H4uaDeMqXdiArMLcPhfWHL9VHCqfkgEuBmIzz3ESu0GuV7E36P
	Ro2OaufgClJ9kqqJVCrJpJripB2xWIpEGtCcDvnqSO8a5nHNqji8ZCsenb+nAi9YsHNjp2g/bj7
	CiZz9RpMXrJEdSFFJ2voWGSJHN8q0tUeWUrQjUqwJzVoS+v05Vf4FK8o02N9Kynwo9BBCppRGEz
	1uDyAlHycDCdM1h22CmyrqwE3v12QrSNP+lkX/8+dnr/zbhvJf9kiVqSttgMYswL4HCp9E27Z84
	lTx6HZ9IpTrIut7ktYWpH3qEpLkjCSRH54MJONWWOPKKuHxKhv3eHW3iGfxXH5YhSRXrPSCAhlm
	6qriwuCPZlWj7Lp55NEhRCBw0tdVyKg+gK4OxYGgxkEVgRoctaX12gft2uqkDTIa3FlMs8iPYfg
	rnp5dLEZdicDNRYWUwX7gwd7c0ZZxCd/oOeLKnlVOnHtgsTiz6JVj74v/XHFJjpsm6r7r7c0kAT
	4QIOONrU5VDJ6roovdWU9rxRJ+fu1nwZNzoX4HsNKKdtGbbXzefrsbsdymgZ+UYKsFQnTdDVjCE
	TSC5eGduRBIi2CutrM0ZIoZii/YIM+kTyUN6JqjDGXqtcYVlHWw=
X-Received: by 2002:a05:600c:3e88:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bc27a543femr62869595e9.34.1797003219116;
        Fri, 11 Dec 2026 07:33:39 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6613466f8f.49.2026.12.11.07.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:33:38 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 1/2] dt-bindings: clock: Add SigmaStar SSD20xD CLKGEN
Date: Fri, 11 Dec 2026 16:33:35 +0100
Message-ID: <20261211153336.1657776-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The clock generator (CLKGEN) of the SigmaStar SSD201 and SSD202D makes
the clocks of most peripherals. Each clock has a gate and a mux that
selects one of the MPLL outputs or the 12 MHz reference.

Describe the block as one clock provider. It takes the MPLL outputs and
the reference as input clocks.

The ID header has the clocks of the UARTs, the SPI and I2C masters and
the EMAC bus. More IDs can be added at the end later.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../bindings/clock/sstar,ssd20xd-clkgen.yaml  | 79 +++++++++++++++++++
 .../dt-bindings/clock/sstar,ssd20xd-clkgen.h  | 21 +++++
 2 files changed, 100 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
 create mode 100644 include/dt-bindings/clock/sstar,ssd20xd-clkgen.h

diff --git a/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml b/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
new file mode 100644
index 0000000000000..5afb12e98e1c4
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
@@ -0,0 +1,79 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/sstar,ssd20xd-clkgen.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SigmaStar SSD20xD clock generator
+
+maintainers:
+  - Angelo Compagnucci <angelo.compagnucci@gmail.com>
+
+description: |
+  The clock generator (CLKGEN) of the SigmaStar SSD201 and SSD202D makes
+  the clocks of most peripherals. Each clock has a gate and a mux that
+  selects one of the MPLL outputs or the 12 MHz reference, some of them
+  divided by a fixed factor.
+
+  The clock IDs are in include/dt-bindings/clock/sstar,ssd20xd-clkgen.h.
+
+properties:
+  compatible:
+    const: sstar,ssd20xd-clkgen
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: 12 MHz reference
+      - description: MPLL 432 MHz output
+      - description: MPLL 288 MHz output
+      - description: MPLL 216 MHz output
+      - description: MPLL 172.8 MHz output
+      - description: MPLL 144 MHz output
+      - description: MPLL 123.4 MHz output
+      - description: MPLL 86.4 MHz output
+
+  clock-names:
+    items:
+      - const: xtal
+      - const: mpll-432
+      - const: mpll-288
+      - const: mpll-216
+      - const: mpll-172
+      - const: mpll-144
+      - const: mpll-123
+      - const: mpll-86
+
+  "#clock-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - "#clock-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/mstar-msc313-mpll.h>
+
+    clock-controller@1f207000 {
+        compatible = "sstar,ssd20xd-clkgen";
+        reg = <0x1f207000 0x200>;
+        clocks = <&xtal_div2>,
+                 <&mpll MSTAR_MSC313_MPLL_DIV2>,
+                 <&mpll MSTAR_MSC313_MPLL_DIV3>,
+                 <&mpll MSTAR_MSC313_MPLL_DIV4>,
+                 <&mpll MSTAR_MSC313_MPLL_DIV5>,
+                 <&mpll MSTAR_MSC313_MPLL_DIV6>,
+                 <&mpll MSTAR_MSC313_MPLL_DIV7>,
+                 <&mpll MSTAR_MSC313_MPLL_DIV10>;
+        clock-names = "xtal", "mpll-432", "mpll-288", "mpll-216",
+                      "mpll-172", "mpll-144", "mpll-123", "mpll-86";
+        #clock-cells = <1>;
+    };
diff --git a/include/dt-bindings/clock/sstar,ssd20xd-clkgen.h b/include/dt-bindings/clock/sstar,ssd20xd-clkgen.h
new file mode 100644
index 0000000000000..cdf709820da8a
--- /dev/null
+++ b/include/dt-bindings/clock/sstar,ssd20xd-clkgen.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/*
+ * Clock IDs of the SigmaStar SSD20xD CLKGEN
+ *
+ * Copyright (C) 2026 Angelo Compagnucci <angelo.compagnucci@gmail.com>
+ */
+
+#ifndef _DT_BINDINGS_CLOCK_SSTAR_SSD20XD_CLKGEN_H
+#define _DT_BINDINGS_CLOCK_SSTAR_SSD20XD_CLKGEN_H
+
+#define SSD20XD_CLK_UART0	0
+#define SSD20XD_CLK_UART1	1
+#define SSD20XD_CLK_UART2	2
+#define SSD20XD_CLK_FUART	3
+#define SSD20XD_CLK_MSPI0	4
+#define SSD20XD_CLK_MSPI1	5
+#define SSD20XD_CLK_MIIC0	6
+#define SSD20XD_CLK_MIIC1	7
+#define SSD20XD_CLK_EMAC_AHB	8
+
+#endif

base-commit: 417432d5d21879d31b198426adf54c10e27e5f96
-- 
2.53.0


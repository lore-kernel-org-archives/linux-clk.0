Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412893;
	b=v5mceLoUaTLHN/swzrBZHzFTVBbBUK30le6mu0T521W0aiZZxUyaeLIZJIzMa5BluLvb
	 tGCymYIOCHly8cZGsubmjPifUZFEUXRmtg9tjPqPYvg71PPxl/zG82vCHo9Du49iXr3XF
	 b7Q8Ruah6/6UcEdsZZJecZutWO60SAvkVlOrsnpJHLhfEF1G2JhemBSgczyHrRyNQYQf6
	 O0iynUsEhN9zlZo5WcG8dv0ZA6jR9OTBaZPnZsVrTA/xtKBMDQt0B+nDjriUYo9EDtL8w
	 zXA0BOfZ4TW/v6DJEYKpkrJxE1duwY7YkKKBtWCw85OovUQUr76OKhQawPmeJmzr3Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3CI3DiAPEbvFBg8Oe78oAhKe43JyGdtqBuWme+gj9zI=;
	b=Y+mkJuGoMvGOyFav+2AU6dx3cnEzUariEgGWkzxQ8uWLN964ptWVcabLp3PuI+Nljtvh
	 L88gscEu7dgtiYJ+v5yRrNu5PsS4PmWr8+bnDF0kqx+ht6R9vL2TPnARGxA9dEy1ZHbTy
	 BM2oT5EfjdFSRtTrQFHk03SX97swz9sAdB6ss+SK6GzX1C3Y0lrPeD+UKkWu4cTi/IDhZ
	 gdkn4QDpHGh3Fp5TJ4/KEmQRX01P1x+nwFLUEmngJIxPFIjXc8lA3dfn87OQ9SJ6bjxY5
	 a7zxOpM2QoxZJ0wcWEcLlnbM5vMh6+f4E7/Q5EHMntWkBEOdNvc0t/yyP9Qj8fd/PrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2zVNbZD;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3539606A334
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 09:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3539606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2zVNbZD
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so17363025e9.1
        for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 01:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412891; x=1798017691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3CI3DiAPEbvFBg8Oe78oAhKe43JyGdtqBuWme+gj9zI=;
        b=k2zVNbZD0HIokdy5TNnakrMdyRxaoxTfiaSoLTYd9Ul5wg23kXnp0H4CE9POdnuXec
         NqFm4sBbcn/f6wJ1TyzV+I7dK6wwv8HFlP5pP5PWELDfk05Zz87bXq6cF3SkoI40Ly5o
         5Rfn3hCDEXXeS33n7dLkQDigE//N0Ra2iXCd1KH3oT3h53UP30CXGu8fsuH6J9wCnNt1
         T3spsBWeUFCo6ikoxk5jNKX/av65D8NIwHAiDyrc/6XRXh5XULmNCgOHT1t2bvEIHrKy
         1uu2Vv0XTMWohPttAWPxzG62QgdsGapDyXjZ5y6mki44htFHjPp/SxjLWPmlbh7XTyYn
         k4qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412891; x=1798017691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3CI3DiAPEbvFBg8Oe78oAhKe43JyGdtqBuWme+gj9zI=;
        b=iBb2zo9IT09H9SOUEIWf974lcfdr9sbODicb22otbAaUb01wQt2s76YlIWQlMvcn2M
         9wx2/k5hd3N13v2DgS5K641Dv08bLteOonqtgeuhOoxzgWVRxqshjDQQwl4EPWjDhzid
         sjwhlVfeCshet9/CWEHSRO+dTnKr3H0+BbuYYjGJ+yY5DnZRGtG6gbjFBYpuWbzFLbbw
         f3Qit5HtGgWM9N+YhRTBS0jB/MbuQE10L7U0yq4r/rLQABVAkRfu9fm7a/ApzAF1a8YP
         CSDBVcfk/KKtPPGDQOdO8vuWbV9rWG1vMoa6su6jx6mVWQ3QpAMRHNMk+EuQMRdvObxs
         5wCw==
X-Forwarded-Encrypted: i=1; AL+hErFXfSOPZbk/DnPGMWMz5wERWbHa7WcQ/k8zxW/a3y/wzg0BWkNJX7cMYWMCpYBZ1v6PbYfWD+P3Yfo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPpTfbQ684oFeZYLoGRtDxf7YtF9hVrfy2K4rk73vs7EBQuRkA
	dWB5dtCsepAdudNVlRrlJVgQJjwyaAG60oFjqBiLtpBOvNHDQdOOizRC
X-Gm-Gg: AZFdTZdmmfDtXt0D0mpiXGsfghhZ6yuUX58JjE4Qn64vWl8BmEDxq1zo4RsIheg69Oq
	GudfxIAsEKLPuTmCJaNOkgU6AotOKMZFRLZessP9+29DuvzoGBaG7tqXnRNrAXMzowKFRZIKhjc
	nUUeprQcsHKKp18W79xPyCvOiSUpU9qMfn0haC3klHDPgWbHW0n4viYa/otESXpqjL3CP3Ji3UD
	pJbSN7bm0hKwIZ+GWegpYCdfJokndK45kUpOEORdGGcP+rpa10K1Q6aTwaf5tZGWg/nugE6FLKW
	b89viOWQ9+BWXOnJS0DXLuGUrCm9krgvuLjm9KPeJZs4adLESlG1I811qqpxdyMBbvtVySNqJiD
	v21QakDp8hZnIDfqu13+efCmYIVmFt+u5o2ED0A/2GGCSBAFzn3rDf7BJALEfiKIlVtTiNKqL8d
	b31NhTWZz2j0IqMPVt/pK5OamLjvPyExrZ/MFA6rjbyLKnlLzrAIPa4mOr3msU78/KicXoNKr8P
	pfvccS8X6JVYNCbZZ3z1RAEklEIQcBLprDhrYAWSEIYUuPsyWvQjH29aQ0TJRwrIFFUfywPJhpj
	F4w2hUUgAwRi6saK1M9bVvnrP3vxPrfO9UVrhuKNsMGAabaPBfrGcXobOoePrGwqaUT5C0z+g04
	=
X-Received: by 2002:a05:600c:698e:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bd936aba30mr34472865e9.15.1797412890797;
        Wed, 16 Dec 2026 01:21:30 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327a1dsm4292427f8f.34.2026.12.16.01.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:21:30 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: clock: Add SigmaStar SSD20xD CLKGEN
Date: Wed, 16 Dec 2026 10:21:26 +0100
Message-ID: <20261216092127.1096401-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216092127.1096401-1-angelo.compagnucci@gmail.com>
References: <20261216092127.1096401-1-angelo.compagnucci@gmail.com>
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

The clock generator (CLKGEN) of the SigmaStar SSD201 and SSD202D provides
the clocks of most peripherals. Each clock has a gate and a mux that
selects one of the MPLL outputs or the 12 MHz reference.

Describe the block as one clock provider. It takes the MPLL outputs and
the reference as input clocks.

The ID header has the clocks of the UARTs, the SPI and I2C masters, the
EMAC bus and the memory-mapped window of the SPI flash controller. More
IDs can be added at the end later.

The compatible names the SSD20xD family, like sstar,ssd20xd-gpio,
sstar,ssd20xd-timer and sstar,ssd20xd-qspi. The SSD201 and SSD202D
report the same chip ID and differ in the DRAM in the package (64 MB of
DDR2 and 128 MB of DDR3). Their device trees already share one dtsi, so
a compatible per SoC would not tell them apart.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes in v2:
- Add the clock of the memory-mapped window of the SPI flash
  controller (SSD20XD_CLK_SPI).
- Add the files to the ARM/MStar entry of MAINTAINERS.
- s/makes/provides/ in the description, as in the driver help.
- Explain the family compatible in the commit message.

 .../bindings/clock/sstar,ssd20xd-clkgen.yaml  | 80 +++++++++++++++++++
 MAINTAINERS                                   |  2 +
 .../dt-bindings/clock/sstar,ssd20xd-clkgen.h  | 22 +++++
 3 files changed, 104 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
 create mode 100644 include/dt-bindings/clock/sstar,ssd20xd-clkgen.h

diff --git a/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml b/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
new file mode 100644
index 0000000000000..d479c73db23dd
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
@@ -0,0 +1,80 @@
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
+  The clock generator (CLKGEN) of the SigmaStar SSD201 and SSD202D provides
+  the clocks of most peripherals. Each clock has a gate and a mux that
+  selects one of the MPLL outputs or the 12 MHz reference, some of them
+  divided by a fixed factor. The clock of the memory-mapped window of the
+  SPI flash controller can also select the memory clock.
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
diff --git a/MAINTAINERS b/MAINTAINERS
index bd762641de1df..0ec8c35e772dd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3346,6 +3346,7 @@ W:	http://linux-chenxing.org/
 T:	git https://github.com/linux-chenxing/linux.git
 F:	Documentation/devicetree/bindings/arm/mstar/*
 F:	Documentation/devicetree/bindings/clock/mstar,msc313-mpll.yaml
+F:	Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
 F:	Documentation/devicetree/bindings/gpio/mstar,msc313-gpio.yaml
 F:	arch/arm/boot/dts/sigmastar/
 F:	arch/arm/mach-mstar/
@@ -3355,6 +3356,7 @@ F:	drivers/gpio/gpio-msc313.c
 F:	drivers/rtc/rtc-msc313.c
 F:	drivers/watchdog/msc313e_wdt.c
 F:	include/dt-bindings/clock/mstar-*
+F:	include/dt-bindings/clock/sstar,ssd20xd-clkgen.h
 F:	include/dt-bindings/gpio/msc313-gpio.h
 
 ARM/NOMADIK/Ux500 ARCHITECTURES
diff --git a/include/dt-bindings/clock/sstar,ssd20xd-clkgen.h b/include/dt-bindings/clock/sstar,ssd20xd-clkgen.h
new file mode 100644
index 0000000000000..f0a978297cd92
--- /dev/null
+++ b/include/dt-bindings/clock/sstar,ssd20xd-clkgen.h
@@ -0,0 +1,22 @@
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
+#define SSD20XD_CLK_SPI		9
+
+#endif
-- 
2.53.0


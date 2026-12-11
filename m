Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.166
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796976235;
	b=zP2VxnFxjUPGfMPEr7Ztw8G6hrDdoeMznuAXIq7/vbjd0lvFbrf7YAZBtyscmL3QQ6Fz
	 61M/hXmYSyK9yr49B0h9mMO/8lf6HkJqkvRQGcwUSCMSY7xn8aNiKKBPnZyr5pzGwSU2Y
	 2R/UIaXi1XYeACrXMrFjtTUA6LF0AlFcXqPZ38AhmlGen3QBVqZx9FrUDfvCHk3Otf6mk
	 mPT7U35evcNdd0XmHQyuy4cEzxz/QHB8iH4hEvkGjQ+Xb35/XM5qngsf5YL1hs+ZraI47
	 V2Te2Fb6PKiccklSJDJOKQSP6FuBfPyJ+z1Q17g6NXGpvqF8k7F+VMhyiKgrnipoWow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976235;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=SZQCw31QT7HUfblG5PZsCggHBZUOTe8oGgniIKHzUzY=;
	b=qwwg7di3we4d8IiFkqMpZoiagaYOruzBHMwu3ZkJwMzZsCZwUTRheAlHN3e+pMZgr1Yd
	 8qkClQu8WSkt0i8mVG6cVcSF7aLgBerXBw7yzgBir/2K4yAsS8TIBZot3OHER/L3WU/lF
	 PFwNk331Ah9v8T03JLeVb1nbq0V8i4TS5ccYSEO5pYtR/9FUhs1+hi8XU7gQX4FNlUQ5a
	 xWruKDo9Ig9zSfwJ8NRs8O8ZZ/CN+yF3O+V7NDxoJ3o+eTqIIH3YyzwxlkEfDrSTOoFIb
	 Yww3PdMxgMwNSJpqUmFiKiu4ZOtaQcJ9XBV8dD2crYWNOhGqK9nlMCD2ocVCAnYq02w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=UIH6tHkQ;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=VfDFGpYw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.166
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6179606A327;
	Fri, 11 Dec 2026 08:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6179606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=UIH6tHkQ;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=VfDFGpYw
ARC-Seal: i=1; a=rsa-sha256; t=1796976212; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=eEABh2yIUR/9ktcMMJqPFMMyV+8aHkgoG8uhMk5qUjcbgImAOZwhhEEG11ZtpMITHY
    +Wel4p+p+ZZ+F0nZREZXP0kKeiAMhoi3OGtKe3lik0/oDT130sLNvyXNV5hLA+drUN6l
    LDRUYvjSaAEFzlaWze5oATSrkOlpJ07e4mJAijBNgFkLcE8FM32FTTmCe3aeEy+hzA3G
    Vi8yFvi9uCFh+yt6cYXbgH4UBAAahi1v16lM2PU7JvCRrske3N/TzYCG/Zl8ewHOfVz0
    1R4umzAMtPzdQ+4kKTChhBESwgUyOK+WYVdaqq0kgJvdtl+cOLxBhSwMx8eT5ZwQHTHF
    thpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796976212;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=SZQCw31QT7HUfblG5PZsCggHBZUOTe8oGgniIKHzUzY=;
    b=IYVAVNv5HV7Ycj4H5IHwHEzUFQVysjp32FtsL4beQgb3ZvN6IFMrohzG5V0CPmoAxV
    cwSk6uW+hymyojBs4AZ69X+66cB/ILzwSrxNFrFLny/VCIgp/6B8L9leCyE+ZvfA6JJE
    zEuFv9Rflbi9VID930309cZFgyw437woUAtvCxTNwdlY0oT1+4gsD5I70Dj/q2C4wWgP
    AhsGbNcYrbb1IEcvRRi5LPJo3IEJlrCGlcNW7kmx9mnx6IJCPg9RrMNXmsnDjCvi7zCn
    SL0YdhxBgPnF11uIW4xD5xlCRlh8jVKRnRPsP15g37jaR3Mk3g2UkRpnYXhalV8/fJx2
    Mjvw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796976212;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=SZQCw31QT7HUfblG5PZsCggHBZUOTe8oGgniIKHzUzY=;
    b=UIH6tHkQrRcNsBArUf9NyusV1gHljMA8kwW2mHtcC6ZgY2xl7bqxpNoc/lxW62O0G8
    WeLd43rI/tYB1Y8T36GbHrhh9P+XdETHgYvVzH/so1RBn5ofoQdDkAIJKRg1idNDtH0n
    M1xycj7H68If8ZrzKgV/qZLK58QEiUT5EKYvnwEn204lXCSuEeCFJgo0TGqHYQVGzJiv
    bizycI67BCX9AcrQVeAOtiZXtYv4NEAjMn0bdhZ4ALJFcgU3p2KUPJxUexz8/YkXnXTt
    U7xqLulpCLK2tkv9diC5cEyk9+hp7iPqyz/7SNRE8YeameyUGHNvOk07azmr50MXadXF
    l5pA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796976212;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=SZQCw31QT7HUfblG5PZsCggHBZUOTe8oGgniIKHzUzY=;
    b=VfDFGpYwdcji99WuzHuPM9oAqWNEpgu4OahWuSf+W8MEwRhPhSSJRuiHX/G2mNanwo
    85StT+O5xJSKcj7GomBw==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrViJoKy8iN5rYnMCCUAK+Wp7VtGhfulp2WrHiB"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22BB83WG3v
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Fri, 11 Dec 2026 09:03:32 +0100 (CET)
From: "H. Nikolaus Schaller" <hns@goldelico.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	letux-kernel@openphoenux.org,
	"H. Nikolaus Schaller" <hns@goldelico.com>,
	Paul Boddie <paul@boddie.org.uk>
Subject: [PATCH v2 1/4] dt-bindings: clock: Add X1600 CGU support
Date: Fri, 11 Dec 2026 09:03:27 +0100
Message-ID: <1b42257e96beae7582996bfd2f379bcdcccbc6e1.1796976210.git.hns@goldelico.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796976210.git.hns@goldelico.com>
References: <cover.1796976210.git.hns@goldelico.com>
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
Content-Type: text/plain; charset="us-ascii"

Document the Ingenic X1600 Clock Generation Unit, its input clock
requirements and clock identifiers.

The device tree bindings and clock identifiers have been developed
and reviewed against the X1600 Ingenic SoC programming manual.

Co-developed-by: Paul Boddie <paul@boddie.org.uk>
Signed-off-by: Paul Boddie <paul@boddie.org.uk>
Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---

Notes:
    Changes since patch 1/4 of the X1600 SoC support series posted
    on 25 October 2026:
    - Drop redundant "bindings" from the subject (Krzysztof Kozlowski).
    - Remove the comment describing clock ID numbering rules and
      driver initialization order (Krzysztof Kozlowski).
    - Document the clk12m input in addition to ext and rtc (Sashiko).
    - Extend and update clock IDs for additional peripheral clocks and gates.
    
    Original binding patch:
    https://lore.kernel.org/r/13abd95aaab56ce5c9dc565db7f0198162b0c166.1792955907.git.hns@goldelico.com
    
    Binding review by Krzysztof Kozlowski:
    https://lore.kernel.org/r/20261030-zippy-crocodile-of-enhancement-9fb0f0@quoll
    https://lore.kernel.org/r/20261030-dandelion-mushroom-of-tranquility-1b04bd@quoll
    
    Sashiko review of the original driver patch (2/4), specifically
    the undocumented clk12m input that is defined there:
    https://lore.kernel.org/r/sashiko-outbox-184383@kernel.org

 .../bindings/clock/ingenic,cgu.yaml           | 52 +++++++++++---
 include/dt-bindings/clock/ingenic,x1600-cgu.h | 71 +++++++++++++++++++
 2 files changed, 115 insertions(+), 8 deletions(-)
 create mode 100644 include/dt-bindings/clock/ingenic,x1600-cgu.h

diff --git a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml b/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
index 509df06b9c9d8..4babab0d06321 100644
--- a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
+++ b/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
@@ -28,10 +28,49 @@ select:
           - ingenic,jz4770-cgu
           - ingenic,jz4780-cgu
           - ingenic,x1000-cgu
+          - ingenic,x1600-cgu
           - ingenic,x1830-cgu
   required:
     - compatible
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: ingenic,x1600-cgu
+    then:
+      properties:
+        clocks:
+          items:
+            - description: External oscillator clock
+            - description: 32 kHz RTC clock
+            - description: 12 MHz USB PHY reference clock
+        clock-names:
+          items:
+            - const: ext
+            - const: rtc
+            - const: clk12m
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              enum:
+                - ingenic,x1600-cgu
+    then:
+      properties:
+        clocks:
+          items:
+            - description: External oscillator clock
+            - description: Internal 32 kHz RTC clock
+        clock-names:
+          items:
+            - const: ext
+            - enum:
+                - rtc
+                - osc32k
+
 properties:
   $nodename:
     pattern: "^clock-controller@[0-9a-f]+$"
@@ -58,6 +97,7 @@ properties:
           - ingenic,jz4770-cgu
           - ingenic,jz4780-cgu
           - ingenic,x1000-cgu
+          - ingenic,x1600-cgu
           - ingenic,x1830-cgu
       - const: simple-mfd
     minItems: 1
@@ -66,16 +106,12 @@ properties:
     maxItems: 1
 
   clocks:
-    items:
-      - description: External oscillator clock
-      - description: Internal 32 kHz RTC clock
+    minItems: 1
+    maxItems: 5
 
   clock-names:
-    items:
-      - const: ext
-      - enum:
-          - rtc
-          - osc32k # Different name, same clock
+    minItems: 1
+    maxItems: 5
 
   assigned-clocks:
     minItems: 1
diff --git a/include/dt-bindings/clock/ingenic,x1600-cgu.h b/include/dt-bindings/clock/ingenic,x1600-cgu.h
new file mode 100644
index 0000000000000..d852c45d8d934
--- /dev/null
+++ b/include/dt-bindings/clock/ingenic,x1600-cgu.h
@@ -0,0 +1,71 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/*
+ * This header provides clock numbers for the ingenic,x1600-cgu DT binding.
+ *
+ * They are roughly ordered as:
+ *   - external clocks
+ *   - PLLs
+ *   - muxes/dividers in the order they appear in the x1600 programmers manual
+ *   - gates in order of their bit in the CLKGR* registers
+ */
+
+#ifndef __DT_BINDINGS_CLOCK_X1600_CGU_H__
+#define __DT_BINDINGS_CLOCK_X1600_CGU_H__
+
+#define X1600_CLK_EXCLK			0
+#define X1600_CLK_RTCLK			1
+#define X1600_CLK_12M			2
+#define X1600_CLK_APLL			3
+#define X1600_CLK_EPLL			4
+#define X1600_CLK_MPLL			5
+#define X1600_CLK_SCLKA			6
+#define X1600_CLK_CPUMUX		7
+#define X1600_CLK_CPU			8
+#define X1600_CLK_L2CACHE		9
+#define X1600_CLK_AHB0			10
+#define X1600_CLK_AHB2PMUX		11
+#define X1600_CLK_AHB2			12
+#define X1600_CLK_PCLK			13
+#define X1600_CLK_DDR			14
+#define X1600_CLK_I2S0			15
+#define X1600_CLK_I2S1			16
+#define X1600_CLK_LCDPIXCLK		17
+#define X1600_CLK_MAC			18
+#define X1600_CLK_MSC0			19
+#define X1600_CLK_MSC1			20
+#define X1600_CLK_SSI0			21
+#define X1600_CLK_CIMMCLK		22
+#define X1600_CLK_EXCLK_DIV512		23
+#define X1600_CLK_RTC			24
+#define X1600_CLK_SFC			25
+#define X1600_CLK_CDBUS			26
+#define X1600_CLK_CAN0			27
+#define X1600_CLK_CAN1			28
+#define X1600_CLK_PWM			29
+#define X1600_CLK_OTGPHY		30
+#define X1600_CLK_NEMC			31
+#define X1600_CLK_EFUSE			32
+#define X1600_CLK_OTG0			33
+#define X1600_CLK_SMB0			34
+#define X1600_CLK_SMB1			35
+#define X1600_CLK_SSI_SLV		36
+#define X1600_CLK_AIC			37
+#define X1600_CLK_UART0			38
+#define X1600_CLK_UART1			39
+#define X1600_CLK_UART2			40
+#define X1600_CLK_SADC			41
+#define X1600_CLK_DTRNG			42
+#define X1600_CLK_TCU			43
+#define X1600_CLK_OST			44
+#define X1600_CLK_PDMA			45
+#define X1600_CLK_AES			46
+#define X1600_CLK_APB0			47
+#define X1600_CLK_HASH			48
+#define X1600_CLK_I2S0_RX		49
+#define X1600_CLK_I2S0_TX		50
+#define X1600_CLK_UART3			51
+#define X1600_CLK_INTC			52
+#define X1600_CLK_MIPI_CSI		53
+#define X1600_CLK_ARB			54
+
+#endif /* __DT_BINDINGS_CLOCK_X1600_CGU_H__ */
-- 
2.56.0


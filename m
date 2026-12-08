Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750521;
	b=H7dLet5e+Q1BvxmWDt3lqqmUUTD9xG7zhC3CjX8Uorjl66MI4yoeb6tQoKqL4MHnDD4Q
	 rVxPZkMBmI2fmAKQMyGdIjK1/8KAPaxeiBuA0hB7bYDdQjPcMW6yjB47/EeBRReTW+x49
	 71awTWi3dIkuuA6ktQJaW7QuLbBo7r9LravNL5eYXI+N0mbALZf6dDLDOzk1YscB+Es9f
	 T3WLr41b8GIhFF0uceBTgeuoyJ1cOB+zD7RzsptmhixOgposZTSRUcEilrEUPvMIO1des
	 Givk0Fi9ZaARf78i6orJ3MAXNrxbHj3tO3NZg1sffhBoPJ1gQ95KRGy9lpS5gnJiu6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750521;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=SZQCw31QT7HUfblG5PZsCggHBZUOTe8oGgniIKHzUzY=;
	b=Eb8sS8garE+ANMynePHDXgJq8tUupd4c44LScB+v9LmDc1PM0YtYmNBcAtBheqpMg8Zt
	 +28dSbCgFvdddHrJSHtYAjgzOh+y6YwAujMi1nyje/52IowN8xMwdwv49ycn+E8LN/efH
	 Em8W0Wa5pJMiIwi6PVJfZSNeGBPgvZRzqw5l8GlS5f5AhoCI6gAA2D9ciasGFg/c0ZABu
	 F553HK4iSLSO2/quPKloL9X+T9cszJkADeuiZFFDXUrF9ItArs3folR7jVbW4Ga+w6fVY
	 tCooTLBYpA4O98yOKkcL0KymGdwPfHxS6RLzfatofiEtg2+qN3JMmPev2beiL/IvCQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=QlxKeAWo;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=krzBNVnF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB55606A32D;
	Tue,  8 Dec 2026 17:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB55606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=QlxKeAWo;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=krzBNVnF
ARC-Seal: i=1; a=rsa-sha256; t=1796750496; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=QPiq3+lFuwKzwXDo4yM8EPe2coV5qgZ1+0Vh8Bo42pSdSgYyu8Z7qUyxSYgn7echcR
    tGbQUHokgxJtlQLrKRq4Ag7x2G2W1BJxMnzVLaUhcv7FrynJzQTTrW6w0GnSUjCDy+Eb
    9M0LksjXkM7X7Pk2EzopjCTAfTaIwxZgWf0DBgW+GRLOG/uNW2WpMZLMy6lfqak0YynW
    x/eF+JAUQNSU/Zzbmq7Q+FGCPPUuSAxiz4VrCgUH1ylnp0J1MJxnEqmxS03xIeInnSYf
    /akzHOvy02X2mOx2MUdVvs8EFvCyoR1lh5XTQaQXYoZiKGZ0vUkGnyStKmNsRSlWeeRl
    VZvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796750496;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=SZQCw31QT7HUfblG5PZsCggHBZUOTe8oGgniIKHzUzY=;
    b=SwJxj4L8Wm86Borr/oOeyBzIUzjpjlZfuDOj0uaVaAfA0K6v3UEVM1DMIRy0zltROh
    Cc/N8YRgeu6VfbzeR2yohnSMV1R39+CbQLNfVlKaediW/3oNcKdbZfqsEBxTWQy+8Sz8
    tRreTTletmKNspSHSCFsJCzeKY9Pv49Shhl+HpCmnn9QgIRXHvXVYkxsFpdtWFmkCAY0
    1jMIZBPGe0UQgDiLeeIO1kgsb3U/QPlcFhHAFCgnUdmgMtPuEFYVKfWbJa1RMPg5RCgE
    PP09UsYzh0c6oZQZS6pL7ppMsq+fkKnZeUkrtT+DaIxiMs9Xbq9JusbnvtRA1P59hZMz
    gRuQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796750496;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=SZQCw31QT7HUfblG5PZsCggHBZUOTe8oGgniIKHzUzY=;
    b=QlxKeAWoB10EdiOXCFko0HRUCftcQF/mH1aQ/1AIB+p36zceaLs8VB4/smSGJSft4l
    DUWl1mNrfMtH0kGS1fDqoHkAOhweDuthaUzDA+ewUDtBAqBF2r0o2KaW8+OmwfVI579J
    N0ff4JQaGhKc9AZPH/ySAgWhradmflB/esQJ58yuehN8bWPbwHqiuW5dMyy+YBUzD/Wz
    Yy/wjHzpP19QfS1mZZ8PX3jUAowPH5d1a54AKQ7RSpmOpHoFaEseIVIx1R/iTTZtEhy4
    Z0s7+FmbQEvxynxdTqdCGWfNWVALkvXVvpzrbrhFS4dz7WV0O2Dv9Q2zyVgL6KmWIMDi
    PYVQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796750496;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=SZQCw31QT7HUfblG5PZsCggHBZUOTe8oGgniIKHzUzY=;
    b=krzBNVnFJ0cEGpNnzrCAWvD8L8xKApMRmeTNGXheRI9xk1JAkCdSIp4RwCPRhFPqk9
    to/n8/dpIe5RzrVlrSAg==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrT0JpZy8iNhzIDQiLvrZQQRMqiU3GIDqhyrsPf"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22B8HLZ4Dv
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 18:21:35 +0100 (CET)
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
Subject: [PATCH 1/4] dt-bindings: clock: Add X1600 CGU support
Date: Tue,  8 Dec 2026 18:21:29 +0100
Message-ID: <92a73e6f1a28165a4d780579e11143604771d6b9.1796750490.git.hns@goldelico.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796750490.git.hns@goldelico.com>
References: <cover.1796750490.git.hns@goldelico.com>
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


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516005;
	b=fAx/TS2lWwBF5G6k6JOBtqjbIOlkvbfRRYfKYpy6NjjQDmnt4Pov7Yf43UGf6a1a0gPG
	 082RjUqYxjcLhZk1VOvjcpHNRZCb+ORxX9o6amzR93NE5hKz1tPd1Ghm2s0UhLCPD5Q6J
	 zi3kWsH2TCuwWvLVZz2ca4KRHFjqZ+XiBKMV44HYn9vp1HE1I5Q7WtBwIcFkAk/37LmqM
	 WfS68+OqFWGV4hNGVcJpM7omIbIwHyWMLSocCyOqbi3qA5ZOI2NCcopC83phQOWB525Ww
	 M+VbGKmbKxaFNQhUBERbR7rUr0O3sunfeW1pHZmgVOd6aLY3XcwSSyZDVooz+Tz6kFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516005;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8H93iqmjNuaoZuxzRHFhnf1HwoaiI0dRoCqBR3uHi3s=;
	b=M45TwpqsQhMPFNCFh/f21sSaYbnt80gYTz0OexJ482HSc7VvF67zNzigPcuqE2aVFcAH
	 sgH0jZU5w7YVJkvYN3hr4aCwoV3FnJX5sI226K5d2Ji8yy/VB39qaqgfjoOHgIAbbtzsn
	 mFeMzxqfGxAAWeI0H2G5w6MC/CUVpK+NXaWwnaeWptu+7GQwDahM21Skt70yFv9EX7mzX
	 NGLEN7Q2EI3Ao+ZPP7mD+HDKP+IElxUClxe/PPiuvDNGEPsfOyj7ch7gqAj39rK4xUqSy
	 RhRgSftq9ekyammtoe58AfIfpGEAI8qnEIJBerzWz3gmZNuMqYf2C6QGg/bq2cQ76pA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8ZZPvlw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428B1606A333;
	Thu, 17 Dec 2026 14:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8ZZPvlw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516004;
	b=hem025ywCSy5F2waKNOG84n+OF7arFz+hvgFBXpWlsdJ0JQxR0jewnc44nSZJSZw7Zfp
	 M8BuKRx9gQeF0dWtW55zhgB63RXjrrix/Ylaq4q8BCkDjlOaoJnhgpeu9LZ/hpbxWWyGR
	 7DDPfwNI5yDR2o1Lnxzo4xarSq9MvH31rE18dx1b4hpGq5oEyY0I33b/CllcRW43wPJgZ
	 tcfTB6AhR5D0XM+DYtiAfIp+ezOoBaPLpcaxKbNSllSO/g0MQC/KCgzs235g/JQkycu+K
	 qp1HYyFJopyrpGpUg4SoVybf9wY5TbodnwtFlW3W2TbLq8dSOwpPfO3KW4hcZg0AF3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516004;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8H93iqmjNuaoZuxzRHFhnf1HwoaiI0dRoCqBR3uHi3s=;
	b=2sVOIXIOuc9u/OgcUUaBjsTR+6E6UVpeZtG/RIWClnyw8VifgHuxRgwQHlT4pCj2f/YU
	 avMOKyqyXmoLltItjZArkuwohrxp39WhIgQrjNZ1oQ+ZT5T0nvHhptdzQpYGHvCOM8BKB
	 LUZkAMPP2HRDclrUcBN29avDNzj6yBD32JARFr3hY402vfvoEedrcr4Izi9GKnD/DOrVU
	 ElreN2tWIBAy+wn+iESkSWDkWXkGirY4ECazdv7emnqJZf/Cxp+9i0Y/0qKd1Vk6uWP6n
	 ltRirf5mgFItkGdFSQ+BegkA6tx7Lw2RmfjCB6m/5LtvhXs23tckmum2RMZSqaWc2Xw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF2C21F01565;
	Thu, 17 Dec 2026 14:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516004;
	bh=8H93iqmjNuaoZuxzRHFhnf1HwoaiI0dRoCqBR3uHi3s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n8ZZPvlwxCMBqyJBi7DSdpFp2jO91uLkPbbCqpWVlcoviA+L7mmmRN3wxkqWmq3lT
	 7EOAmfejq0UMnP1BnBH8GGIGvZegmEYSI7/KLlMiywx0fmqIVzMJoiI08cSZSwj/7/
	 TEk0s+UlxPcWWoQPCuhftNU2KteB0yOhpdf1Pi4lUR8XILVpPlcdPYpNFA1JXGOK5B
	 ZLj5MYDmt/SQuzxcBkyGNhoQJVIVGkmw0VB4WlhD0fe82ZhnL4fIrQQEC05gvV2EHP
	 IyysRyVBK1ny7mbqNUS7wtXNkwwlKYYgQkS72WjxS+k9Z+VeuNl4TfgJoXJV2DPriq
	 8Fi8ErCwTCEAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6DBAB54CD9;
	Thu, 17 Dec 2026 14:00:03 +0000 (UTC)
From: Liu Yufei via B4 Relay <devnull+lyf98405.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 22:00:01 +0800
Subject: [PATCH v2 1/2] dt-bindings: clock: hisilicon: Add Hi3516CV610 CRG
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
Message-Id: <20261217-b4-hi3516cv610-clk-v2-1-f51053c3d8b1@gmail.com>
References: <20261217-b4-hi3516cv610-clk-v2-0-f51053c3d8b1@gmail.com>
In-Reply-To: <20261217-b4-hi3516cv610-clk-v2-0-f51053c3d8b1@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Liu Yufei <lyf98405@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516001; l=5252;
 i=lyf98405@gmail.com; s=20261028; h=from:subject:message-id;
 bh=p4mf+eRIodcA88xlfw+jT2nFFWAdI3fAF/jgK8/5N6U=;
 b=zKoB/WGYI8MTf77aYv/pOZD1E7VYn2nojyaICtusJBykkarx3H1Z3XGqmVSmhwP7vdjfivk+z
 Rl6Rcn+Q1+GBbugTDFuJ7NsCUw6GNLzos9wp/WyhAB+iju0LSCXdR3V
X-Developer-Key: i=lyf98405@gmail.com; a=ed25519;
 pk=lc+pS6pGKgsSIrWd9Plh5gs4dnZRQT6qkyv+hvAy7hs=
X-Endpoint-Received: by B4 Relay for lyf98405@gmail.com/20261028 with
 auth_id=1873
X-Original-From: Liu Yufei <lyf98405@gmail.com>
Reply-To: lyf98405@gmail.com
Content-Transfer-Encoding: 7bit

From: Liu Yufei <lyf98405@gmail.com>

Add Devicetree binding schema and clock/reset ID definitions for the
HiSilicon Hi3516CV610 Clock and Reset Generator (CRG).

Signed-off-by: Liu Yufei <lyf98405@gmail.com>
---
 .../clock/hisilicon,hi3516cv610-clock.yaml         | 65 +++++++++++++++++
 include/dt-bindings/clock/hi3516cv610-clock.h      | 84 ++++++++++++++++++++++
 2 files changed, 149 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/hisilicon,hi3516cv610-clock.yaml b/Documentation/devicetree/bindings/clock/hisilicon,hi3516cv610-clock.yaml
new file mode 100644
index 000000000..e9648cb8b
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/hisilicon,hi3516cv610-clock.yaml
@@ -0,0 +1,65 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/hisilicon,hi3516cv610-clock.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HiSilicon Hi3516CV610 Clock and Reset Generator (CRG)
+
+maintainers:
+  - Liu Yufei <lyf98405@gmail.com>
+
+description: |
+  The HiSilicon Hi3516CV610 Clock and Reset Generator (CRG) provides clock
+  muxing, gating, and software reset control for the SoC peripherals.
+
+  See also:
+    dt-bindings/clock/hi3516cv610-clock.h
+
+properties:
+  compatible:
+    const: hisilicon,hi3516cv610-clock
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: External 24 MHz reference oscillator
+
+  '#clock-cells':
+    const: 1
+
+  '#reset-cells':
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - '#clock-cells'
+  - '#reset-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    osc24m: oscillator {
+        compatible = "fixed-clock";
+        #clock-cells = <0>;
+        clock-frequency = <24000000>;
+    };
+
+    soc {
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        clock-controller@11010000 {
+            compatible = "hisilicon,hi3516cv610-clock";
+            reg = <0x11010000 0x5000>;
+            clocks = <&osc24m>;
+            #clock-cells = <1>;
+            #reset-cells = <1>;
+        };
+    };
+...
diff --git a/include/dt-bindings/clock/hi3516cv610-clock.h b/include/dt-bindings/clock/hi3516cv610-clock.h
new file mode 100644
index 000000000..f88a5906e
--- /dev/null
+++ b/include/dt-bindings/clock/hi3516cv610-clock.h
@@ -0,0 +1,84 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2026 Liu Yufei <lyf98405@gmail.com>
+ */
+
+#ifndef __DT_BINDINGS_CLOCK_HI3516CV610_H
+#define __DT_BINDINGS_CLOCK_HI3516CV610_H
+
+/* Mux clocks */
+#define HI3516CV610_CPU_MUX		0
+#define HI3516CV610_FMC_MUX		1
+#define HI3516CV610_MMC0_MUX		2
+#define HI3516CV610_MMC1_MUX		3
+#define HI3516CV610_UART0_MUX		4
+#define HI3516CV610_UART1_MUX		5
+#define HI3516CV610_UART2_MUX		6
+#define HI3516CV610_I2C0_MUX		7
+#define HI3516CV610_I2C1_MUX		8
+#define HI3516CV610_I2C2_MUX		9
+#define HI3516CV610_ETH_MUX		10
+#define HI3516CV610_PWM1_MUX		11
+
+/* Gate clocks */
+#define HI3516CV610_FMC_CLK		12
+#define HI3516CV610_MMC0_CLK		13
+#define HI3516CV610_MMC0_HCLK		14
+#define HI3516CV610_MMC1_CLK		15
+#define HI3516CV610_MMC1_HCLK		16
+#define HI3516CV610_UART0_CLK		17
+#define HI3516CV610_UART1_CLK		18
+#define HI3516CV610_UART2_CLK		19
+#define HI3516CV610_SPI0_CLK		20
+#define HI3516CV610_SPI1_CLK		21
+#define HI3516CV610_I2C0_CLK		22
+#define HI3516CV610_I2C1_CLK		23
+#define HI3516CV610_I2C2_CLK		24
+#define HI3516CV610_ETH0_CLK		25
+#define HI3516CV610_FEPHY_CLK		26
+#define HI3516CV610_EDMAC_AXICLK	27
+#define HI3516CV610_EDMAC_APBCLK	28
+#define HI3516CV610_GPIO0_CLK		29
+#define HI3516CV610_GPIO1_CLK		30
+#define HI3516CV610_GPIO2_CLK		31
+#define HI3516CV610_GPIO3_CLK		32
+#define HI3516CV610_GPIO4_CLK		33
+#define HI3516CV610_GPIO5_CLK		34
+#define HI3516CV610_GPIO6_CLK		35
+#define HI3516CV610_GPIO7_CLK		36
+#define HI3516CV610_GPIO8_CLK		37
+#define HI3516CV610_GPIO9_CLK		38
+#define HI3516CV610_GPIO10_CLK		39
+#define HI3516CV610_LSADC_CLK		40
+#define HI3516CV610_PWM1_CLK		41
+#define HI3516CV610_TIMER01_APBCLK	42
+#define HI3516CV610_TIMER01_CLK		43
+#define HI3516CV610_TIMER23_APBCLK	44
+#define HI3516CV610_TIMER23_CLK		45
+
+/* Resets */
+#define HI3516CV610_RST_CPU0_CORE	0
+#define HI3516CV610_RST_CPU1_CORE	1
+#define HI3516CV610_RST_EDMAC		2
+#define HI3516CV610_RST_MMC0_CRG	3
+#define HI3516CV610_RST_MMC0_DLL	4
+#define HI3516CV610_RST_MMC0_SAMPLE	5
+#define HI3516CV610_RST_MMC0_CARD	6
+#define HI3516CV610_RST_MMC1_CRG	7
+#define HI3516CV610_RST_MMC1_DLL	8
+#define HI3516CV610_RST_MMC1_SAMPLE	9
+#define HI3516CV610_RST_MMC1_CARD	10
+#define HI3516CV610_RST_ETH0		11
+#define HI3516CV610_RST_FEPHY		12
+#define HI3516CV610_RST_UART0		13
+#define HI3516CV610_RST_UART1		14
+#define HI3516CV610_RST_UART2		15
+#define HI3516CV610_RST_I2C0		16
+#define HI3516CV610_RST_I2C1		17
+#define HI3516CV610_RST_I2C2		18
+#define HI3516CV610_RST_SPI0		19
+#define HI3516CV610_RST_SPI1		20
+#define HI3516CV610_RST_PWM1		21
+#define HI3516CV610_RST_LSADC		22
+
+#endif /* __DT_BINDINGS_CLOCK_HI3516CV610_H */

-- 
2.53.0



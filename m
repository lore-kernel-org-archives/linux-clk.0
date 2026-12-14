Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247217;
	b=1cE8D5Gh/reKHKfYSBr9G1x0F1SLZNP03PSMKYQJSe7TwAWesfWPOCokvhNO9oMYwfBm
	 5kF83gyQ5qJs8JOY58Hiq/iW/yDkrtkWxrrww47koDv4SCpSjGZHi46hyMIfU+n7pKb7k
	 JKC5Wro7w6JVcJQEmzXraP4/N6V4/D6Un5a2XPuEtbmj+ZrNq4TKGcmSfB2wyXpVpURPe
	 IYAdc5Pu6BRL9rRHaT7/CsGPoyRxNbVVStLCrkhT5yD4j58RdqGSZbW5Dc3E6AuNX1VLJ
	 XiVD+ojDNNurkKchhzGej2SkueJJQ0D4/dUOHSK6hyk8q9Kjr8pNM5VA4WIHJh5y2ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247217;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=31HZQTjYQWSYq/IeUrQpM5YpXGSmI32v0ZUrFW0ulIs=;
	b=GDX+geRDKmHmsvcjU7T/upCzuZ1SY9KKxM2/R80+lZ4sTfyBg31xV0hm1e63P5mBLzgs
	 dALsqeEixymQj4djOTAWXIyz5QABKgj5DiN0fNhWlToWy3qCiErtsruk4S7uGzAtLz5JF
	 2At1Ns172H+kU+if1lb8IZDQHWb0NfZbrJ4wIUs5hVf+3bG1tOS57SHKxfmtDj4UemcBm
	 o7Q4IQXCpw6/eXWQaNknH7EtlSklzeoFUOsahdwyIGtYOqE9QPcFE9TSivrMdx9c25m4w
	 rQw0sMzRSfeNOhqKTzYjhtJtElzW4Qc7kaD6lTbHM4u24CH4kdJmFi+WV2XTZcwtJcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyzUxqAz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD61606A6B3;
	Mon, 14 Dec 2026 11:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyzUxqAz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797247217;
	b=nLgfdB91XBcacejDfCrk4DOoYkHj6K0MYfdX4TJuA5t8Tsg6WJtKL2SmlutDXt6V3PGa
	 Ij4LgagkvaNdDGLVlcWWeecRX2LJ9bKuLVc9uOsCxSX3pUk0+5OyJ5OJvr/u7HtFe9g2P
	 FVWT3vIrMxLIxy39u/nriYubioBsY7ysKcwy010OEgP53StD6lwyKV3AERhm2cPBcwSS8
	 +6dEL4nHRCE1GcemkllUj7DyWiyR2T5fUrA5FkpZ24Yd2JyHChkUdOIqAYcwhg0QGoHRf
	 MgKq0SYVfdSNGcKNxCRSm/gu7sRN5KCC/eWmz+PYC1Ey9wujWhv4/T1d4LLt0mqf7/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797247217;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=31HZQTjYQWSYq/IeUrQpM5YpXGSmI32v0ZUrFW0ulIs=;
	b=b/pmSJQOncqO1sMZavNollSkyyd0/ANh3ia4mkFAZt3cV0rSmRLyoNAUbN+LkQeLf/pV
	 LinF+JW/hNzbiXb6Rl6cskS4da07wW/iFubAPvodK3W7TiJeKFq4Ho2bLungoFXxzw/H9
	 4Lm1XMvHWQRWFQ/L4qoQMOZj7bcWb2e3Foirk1B8lxvVtnbiOzRsTDma/VqUytXQxDtdk
	 ggyQSbZBFBx7msViOhCsiy6yWsN6C50RqCysDq2ZMD/UQ9dTXQZ8lA4Wi30hGaGAHrPok
	 /fJ0MRWrN4NLaOdlBrv6vF1Qjhzdr8kqDatiPeE0ZKIreeun8gfv7gU6MV0+nHG0aKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7BA1F1F01563;
	Mon, 14 Dec 2026 11:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247217;
	bh=31HZQTjYQWSYq/IeUrQpM5YpXGSmI32v0ZUrFW0ulIs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LyzUxqAzI/s35+M9sPI3r6vz+oUXvt/rTx9sYS+tJ+BMMaXCC0TVYtsnoo8l/kN2O
	 5t3TKoWsp1ho8ybgrL8WKCxoTwo+dSp1i/jyEjgEWZgnafJEqMwpX9tAzc+z6khUMO
	 TagxaYSaWOlxKXxR6GE74KB5zOT0+uWgKfraXol086jDaW/ecL1tNcjtmWKBdVKRd8
	 VLduMlytbJV5MN84f8ANeWsFI49igxt+IU4AZXLS5hQPWtnoFL/Jy8uYCF4cLYWP67
	 TlHqsCAiTL2foWpJiticeNKwz6qnT5UACw28nRREotH/XN1O5jHt8zWMFYIv7KTQ+j
	 g1qK6h/Oen7UQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0373B53B2F;
	Mon, 14 Dec 2026 11:20:16 +0000 (UTC)
From: Liu Yufei via B4 Relay <devnull+lyf98405.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 19:20:15 +0800
Subject: [PATCH 1/2] dt-bindings: clock: hisilicon: Add Hi3516CV610 CRG
 bindings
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
Message-Id: <20261214-b4-hi3516cv610-clk-v1-1-037f7a57bbb3@gmail.com>
References: <20261214-b4-hi3516cv610-clk-v1-0-037f7a57bbb3@gmail.com>
In-Reply-To: <20261214-b4-hi3516cv610-clk-v1-0-037f7a57bbb3@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Liu Yufei <lyf98405@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797247214; l=4962;
 i=lyf98405@gmail.com; s=20261028; h=from:subject:message-id;
 bh=Hs+9mLJ8acUl8iOJysalHaLtbUJYiw7aOjai8IgVs1s=;
 b=yXBcys4H2eLDk4TbKmTFfc+/gcm8Z7aFM0XZ3GY+t/1gIsUzejx7ziex1tOBtGuLtlsOAnxfu
 0ocPUT72mPID9flbT3sqzuur+r0dWawR1mIw/+NQM4MDDAsNbI6Spnu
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
 .../clock/hisilicon,hi3516cv610-clock.yaml         | 53 ++++++++++++++
 include/dt-bindings/clock/hi3516cv610-clock.h      | 84 ++++++++++++++++++++++
 2 files changed, 137 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/hisilicon,hi3516cv610-clock.yaml b/Documentation/devicetree/bindings/clock/hisilicon,hi3516cv610-clock.yaml
new file mode 100644
index 000000000..0201f15d2
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/hisilicon,hi3516cv610-clock.yaml
@@ -0,0 +1,53 @@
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
+  '#clock-cells':
+    const: 1
+
+  '#reset-cells':
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - '#clock-cells'
+  - '#reset-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    soc {
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        clock-controller@11010000 {
+            compatible = "hisilicon,hi3516cv610-clock";
+            reg = <0x11010000 0x5000>;
+            #clock-cells = <1>;
+            #reset-cells = <1>;
+        };
+    };
+...
diff --git a/include/dt-bindings/clock/hi3516cv610-clock.h b/include/dt-bindings/clock/hi3516cv610-clock.h
new file mode 100644
index 000000000..23601f020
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
+#define HI3516CV610_TIMER0_APBCLK	42
+#define HI3516CV610_TIMER0_CLK		43
+#define HI3516CV610_TIMER1_APBCLK	44
+#define HI3516CV610_TIMER1_CLK		45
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



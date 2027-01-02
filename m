Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798855597;
	b=oieaRVDNNfw6bRyH7+3kyJB431ujmH47gNu3NsNsUvxPRMaBeQa8qajEJoRhvqS4D0gk
	 1r07GcQxHUsCwIFWEV3lB/ceq8Z6AcN1a7fQMd+BpsFfGxbLUYSKQ/iLG/xTHXro4GnGT
	 w1aBLeS924v+nE99uvIgL3cCdw4WbilA0iy/NBcVXwwXpW5XlTwyofHCY1xDSMnuhLzek
	 eSCosbpUVDL4dcxAsYoVJAyAXN6sA2Jg7D5dJ1yv9ClyfIHUsVCbVnHviZxzF4r8Fu11B
	 3YTA4XGw/O8MWLZ5QXUfPlGABbLOMgOnU9OPLlndDT0RbsW2QwSnm5TVozkpGaD76Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798855597;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I7leszlCXOgEPonTCPBP35Fvi1L+sGpd/s5+SGINGks=;
	b=cDlBUTMBa6s9ZEAlK7BUuVyepUDnmes6sBG7rvpdAUH4BuF3VnWCXptHKAZgIx2/a3YK
	 32axAMb6WIxKJ7OuLlqx46set8HFT+GCU3+h6j6Wx55wJP7Ls3rcDKcwcTi4atYZncwel
	 Dzy/ftjvUOsS1soOn9IEUtUGhITnsEhQ6mjvVNE9ttyfD1ugTa/TTBrkB+TunZ4kSBCdJ
	 n89aafc9SbE3uAGa0hagRb7s6cuwOjcfOmMT5cUDLXiH05FwSGpTHC+Ww0Hatib4UD9rt
	 oGqLLSj6Un1q5SoTBRQN/opfEwFJT7G2YiHsJg9VYkQkXWHZ5WKASgTyY5F0X9tbfTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxkkRHO9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D91606A6A9;
	Sat,  2 Jan 2027 02:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxkkRHO9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798855596;
	b=2lelYEima05RQsQ02dm0eJmNIGa6gvYlFeY8xt42ExgfPTtFwzrX72xMVSjsj/O2ZLLX
	 erz90bPkHigY1GtZ12mCrNCembkcP6It+zwHLfAekTpBsaQd8s11U0aAvsD0vRYafjrMW
	 BmoDy9PNHfCxagfBHJr7k9NsY3/vPKRgNesst3QFNHPmjYXkNTlLPsUwwEkdHsmXApi9y
	 pz4NTvNuFPNRsvMchqHUYq5T+FmxaPcCDiWGjm3CpzToRTBg1czoGJ6yyiOXt2vHhJOwN
	 W4xIkv5Si4bDVIwHQXyXRuorAxAKARYlyN3KaN58hy9zhLrDCTk2eBkH+QlzbpyC/dQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798855596;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I7leszlCXOgEPonTCPBP35Fvi1L+sGpd/s5+SGINGks=;
	b=YvHRXJuCuZd1PmsabckenCopJ0Xr3S8Ohz2BwCFInlp+YAx3TKdFDHHIvIxPx9MAaviX
	 s6OaGXbvaOBb1FTYZaFDSmA89WjEKC2X55lpduGGzABw3DWOaFBqgTvMUQv6kf54Nt328
	 hoaU3P0g47v3+fJHxh7MPAtmAYnCccnqP3dyAlwABBFRFhIIDwEioBd46uVz7vI8ADAb/
	 sQNOvLeZxE7HLM3rj2TfrBwuC1GcJYZEVnfSG/6kpeejAooleNRdxeNhTan2caQaJl1U1
	 HPDqJ2QE6EVMAyon5kOZJS8Dl+C+iTUnfsRBkc5IefNDUOMGd+NAC33Jw+yNp/NG60A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6159D1F000EC;
	Sat,  2 Jan 2027 02:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798855596;
	bh=I7leszlCXOgEPonTCPBP35Fvi1L+sGpd/s5+SGINGks=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FxkkRHO9c9JsgD2G7vXJsZRDEuGhW6xOpap22/lDZCPWA3mF8my8hCNlBJ6+SQ8/2
	 ErAN5WN0b7SD6nRXHRZPspbcz31A+5stWljS2kNEZ9qdIutHlgP6IrJlHu/gS1Bjdh
	 +pLa65Nh2hukmL6+chl7BmNMV2TotPvKlGkAB4Uyhu1ad/mOzewCQtFZhqP+jnCvS4
	 Ar/POdSP15wloQrITQIcejMpHCOEwYIbBCgFyFL9bAS+xn4V+zE86Mi3rUp45Izr9S
	 jxV9f4Han6jVucCnkQQivX34q4zPn8xDiiiVyu6QfoD114LYgdD0p3Lew4jUI7EvDy
	 ubquGqhqoyZbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E2DAB593E6;
	Sat,  2 Jan 2027 02:06:34 +0000 (UTC)
From: Liu Yufei via B4 Relay <devnull+lyf98405.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 10:06:34 +0800
Subject: [PATCH 3/4] clk: hisilicon: Add Hi3516CV610 CRG driver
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
Message-Id: <20270102-b4-hi3516cv610-soc-v1-3-266fddf12163@gmail.com>
References: <20270102-b4-hi3516cv610-soc-v1-0-266fddf12163@gmail.com>
In-Reply-To: <20270102-b4-hi3516cv610-soc-v1-0-266fddf12163@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Wei Xu <xuwei5@hisilicon.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Liu Yufei <lyf98405@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798855591; l=17728;
 i=lyf98405@gmail.com; s=20261028; h=from:subject:message-id;
 bh=2/LUDHG+VbmPrC4ULxD2OeLZUEb8sLROxGX4VDhlfGY=;
 b=4h+Ok+VmEgdYJpwjWhNtYA3yqgNrUMHtGYM5CYduMj+FNc7IJWC1wIIrO7YRGG3s4Hwr5Rawd
 EAkIezmPUkkDpHWrZH3RdvW7ohGONHA3OPHbbITm+baYoX0SHeWb0Dl
X-Developer-Key: i=lyf98405@gmail.com; a=ed25519;
 pk=lc+pS6pGKgsSIrWd9Plh5gs4dnZRQT6qkyv+hvAy7hs=
X-Endpoint-Received: by B4 Relay for lyf98405@gmail.com/20261028 with
 auth_id=1873
X-Original-From: Liu Yufei <lyf98405@gmail.com>
Reply-To: lyf98405@gmail.com
Content-Transfer-Encoding: 7bit

From: Liu Yufei <lyf98405@gmail.com>

Add clock and reset controller driver for the HiSilicon Hi3516CV610 SoC
CRG, supporting fixed-rate PLL outputs, clock muxes, clock gates, and
peripheral software resets.

Signed-off-by: Liu Yufei <lyf98405@gmail.com>
---
Supersedes [PATCH v2 2/2] from the standalone clock series:
https://lore.kernel.org/all/20261217-b4-hi3516cv610-clk-v2-0-f51053c3d8b1@gmail.com/

No code changes since standalone clk v2; re-posted together with the
initial Hi3516CV610 SoC and board Devicetree support.
---
 drivers/clk/hisilicon/Kconfig           |  12 +
 drivers/clk/hisilicon/Makefile          |   1 +
 drivers/clk/hisilicon/clk-hi3516cv610.c | 458 ++++++++++++++++++++++++++++++++
 3 files changed, 471 insertions(+)

diff --git a/drivers/clk/hisilicon/Kconfig b/drivers/clk/hisilicon/Kconfig
index e70bcfa91..779532b7c 100644
--- a/drivers/clk/hisilicon/Kconfig
+++ b/drivers/clk/hisilicon/Kconfig
@@ -12,6 +12,18 @@ config COMMON_CLK_HI3516CV300
 	help
 	  Build the clock driver for hi3516cv300.
 
+config COMMON_CLK_HI3516CV610
+	tristate "HiSilicon Hi3516CV610 Clock and Reset Driver"
+	depends on ARCH_HISI || COMPILE_TEST
+	select COMMON_CLK_HISI
+	select RESET_CONTROLLER
+	default ARCH_HISI
+	help
+	  Build the clock and reset generator (CRG) driver for the HiSilicon
+	  Hi3516CV610 SoC. It provides fixed-rate PLL outputs, clock muxes,
+	  clock gates, and peripheral software reset controls. If unsure,
+	  say N.
+
 config COMMON_CLK_HI3519
 	tristate "Hi3519 Clock Driver"
 	depends on ARCH_HISI || COMPILE_TEST
diff --git a/drivers/clk/hisilicon/Makefile b/drivers/clk/hisilicon/Makefile
index 2978e56cb..f215fe800 100644
--- a/drivers/clk/hisilicon/Makefile
+++ b/drivers/clk/hisilicon/Makefile
@@ -9,6 +9,7 @@ obj-$(CONFIG_ARCH_HI3xxx)	+= clk-hi3620.o
 obj-$(CONFIG_ARCH_HIP04)	+= clk-hip04.o
 obj-$(CONFIG_ARCH_HIX5HD2)	+= clk-hix5hd2.o
 obj-$(CONFIG_COMMON_CLK_HI3516CV300)	+= crg-hi3516cv300.o
+obj-$(CONFIG_COMMON_CLK_HI3516CV610)	+= clk-hi3516cv610.o
 obj-$(CONFIG_COMMON_CLK_HI3519)	+= clk-hi3519.o
 obj-$(CONFIG_COMMON_CLK_HI3559A)	+= clk-hi3559a.o
 obj-$(CONFIG_COMMON_CLK_HI3660) += clk-hi3660.o
diff --git a/drivers/clk/hisilicon/clk-hi3516cv610.c b/drivers/clk/hisilicon/clk-hi3516cv610.c
new file mode 100644
index 000000000..2ce7abff6
--- /dev/null
+++ b/drivers/clk/hisilicon/clk-hi3516cv610.c
@@ -0,0 +1,458 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * HiSilicon Hi3516CV610 Clock and Reset Generator (CRG) Driver
+ *
+ * Copyright (c) 2026 Liu Yufei <lyf98405@gmail.com>
+ */
+
+#include <dt-bindings/clock/hi3516cv610-clock.h>
+#include <linux/cleanup.h>
+#include <linux/clk-provider.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/reset-controller.h>
+#include <linux/spinlock.h>
+
+#define HI3516CV610_NR_CLKS		(HI3516CV610_TIMER23_CLK + 1)
+#define HI3516CV610_MAX_MUX_PARENTS	8
+
+enum hi3516cv610_fixed_id {
+	FIXED_950M,
+	FIXED_792M,
+	FIXED_634M,
+	FIXED_594M,
+	FIXED_475M,
+	FIXED_396M,
+	FIXED_297M,
+	FIXED_264M,
+	FIXED_237P5M,
+	FIXED_198M,
+	FIXED_148P5M,
+	FIXED_100M,
+	FIXED_61M,
+	FIXED_50M,
+	FIXED_3M,
+	FIXED_1P6M,
+	FIXED_1M,
+	FIXED_NR,
+	EXT_OSC24M,
+};
+
+enum hi3516cv610_parent_type {
+	PARENT_NONE,
+	PARENT_FIXED,
+	PARENT_MUX,
+};
+
+struct hi3516cv610_fixed_desc {
+	const char *name;
+	unsigned long rate;
+};
+
+struct hi3516cv610_mux_desc {
+	int id;
+	const char *name;
+	const enum hi3516cv610_fixed_id *parents;
+	u8 num_parents;
+	u32 reg_off;
+	u8 shift;
+	u8 width;
+	unsigned long flags;
+};
+
+struct hi3516cv610_gate_desc {
+	int id;
+	const char *name;
+	enum hi3516cv610_parent_type parent_type;
+	int parent_id;
+	u32 reg_off;
+	u8 bit_idx;
+	unsigned long flags;
+};
+
+struct hi3516cv610_rst {
+	struct reset_controller_dev rcdev;
+	void __iomem *base;
+	/* Protects concurrent read-modify-write access to CRG registers */
+	spinlock_t *lock;
+};
+
+struct hi3516cv610_rst_map {
+	u32 offset;
+	u32 mask;
+};
+
+static const struct hi3516cv610_fixed_desc hi3516cv610_fixed_clks[FIXED_NR] = {
+	[FIXED_950M]	= { "fixed_950m", 950000000 },
+	[FIXED_792M]	= { "fixed_792m", 792000000 },
+	[FIXED_634M]	= { "fixed_634m", 634000000 },
+	[FIXED_594M]	= { "fixed_594m", 594000000 },
+	[FIXED_475M]	= { "fixed_475m", 475000000 },
+	[FIXED_396M]	= { "fixed_396m", 396000000 },
+	[FIXED_297M]	= { "fixed_297m", 297000000 },
+	[FIXED_264M]	= { "fixed_264m", 264000000 },
+	[FIXED_237P5M]	= { "fixed_237p5m", 237500000 },
+	[FIXED_198M]	= { "fixed_198m", 198000000 },
+	[FIXED_148P5M]	= { "fixed_148p5m", 148500000 },
+	[FIXED_100M]	= { "fixed_100m", 100000000 },
+	[FIXED_61M]	= { "fixed_61m", 61000000 },
+	[FIXED_50M]	= { "fixed_50m", 50000000 },
+	[FIXED_3M]	= { "fixed_3m", 3000000 },
+	[FIXED_1P6M]	= { "fixed_1p6m", 1600000 },
+	[FIXED_1M]	= { "fixed_1m", 1000000 },
+};
+
+static const enum hi3516cv610_fixed_id cpu_mux_parents[] = {
+	EXT_OSC24M, FIXED_396M, FIXED_475M, FIXED_594M,
+	FIXED_634M, FIXED_792M, FIXED_950M,
+};
+
+static const enum hi3516cv610_fixed_id fmc_mux_parents[] = {
+	EXT_OSC24M, FIXED_100M, FIXED_148P5M, FIXED_198M,
+	FIXED_237P5M, FIXED_264M, FIXED_297M, FIXED_396M,
+};
+
+static const enum hi3516cv610_fixed_id mmc0_mux_parents[] = {
+	FIXED_1P6M, FIXED_100M, FIXED_198M, FIXED_396M,
+	FIXED_594M,
+};
+
+static const enum hi3516cv610_fixed_id mmc1_mux_parents[] = {
+	FIXED_1P6M, FIXED_100M, FIXED_198M,
+};
+
+static const enum hi3516cv610_fixed_id uart_mux_parents[] = {
+	FIXED_100M, FIXED_50M, EXT_OSC24M, FIXED_3M,
+};
+
+static const enum hi3516cv610_fixed_id i2c_mux_parents[] = {
+	FIXED_50M, FIXED_100M,
+};
+
+static const enum hi3516cv610_fixed_id eth_mux_parents[] = {
+	FIXED_61M, FIXED_100M,
+};
+
+static const enum hi3516cv610_fixed_id pwm1_mux_parents[] = {
+	FIXED_1M, EXT_OSC24M, FIXED_198M,
+};
+
+static const struct clk_parent_data osc24m_parent = {
+	.index = 0,
+};
+
+static const struct hi3516cv610_mux_desc hi3516cv610_muxes[] = {
+	{ HI3516CV610_CPU_MUX, "cpu_mux", cpu_mux_parents,
+	  ARRAY_SIZE(cpu_mux_parents), 0x2040, 18, 3, CLK_IS_CRITICAL },
+	{ HI3516CV610_FMC_MUX, "fmc_mux", fmc_mux_parents,
+	  ARRAY_SIZE(fmc_mux_parents), 0x3f40, 12, 3, 0 },
+	{ HI3516CV610_MMC0_MUX, "mmc0_mux", mmc0_mux_parents,
+	  ARRAY_SIZE(mmc0_mux_parents), 0x35c0, 24, 3, 0 },
+	{ HI3516CV610_MMC1_MUX, "mmc1_mux", mmc1_mux_parents,
+	  ARRAY_SIZE(mmc1_mux_parents), 0x36c0, 24, 3, 0 },
+	{ HI3516CV610_UART0_MUX, "uart0_mux", uart_mux_parents,
+	  ARRAY_SIZE(uart_mux_parents), 0x4180, 12, 2, 0 },
+	{ HI3516CV610_UART1_MUX, "uart1_mux", uart_mux_parents,
+	  ARRAY_SIZE(uart_mux_parents), 0x4188, 12, 2, 0 },
+	{ HI3516CV610_UART2_MUX, "uart2_mux", uart_mux_parents,
+	  ARRAY_SIZE(uart_mux_parents), 0x4190, 12, 2, 0 },
+	{ HI3516CV610_I2C0_MUX, "i2c0_mux", i2c_mux_parents,
+	  ARRAY_SIZE(i2c_mux_parents), 0x4280, 12, 1, 0 },
+	{ HI3516CV610_I2C1_MUX, "i2c1_mux", i2c_mux_parents,
+	  ARRAY_SIZE(i2c_mux_parents), 0x4288, 12, 1, 0 },
+	{ HI3516CV610_I2C2_MUX, "i2c2_mux", i2c_mux_parents,
+	  ARRAY_SIZE(i2c_mux_parents), 0x4290, 12, 1, 0 },
+	{ HI3516CV610_ETH_MUX, "eth_mux", eth_mux_parents,
+	  ARRAY_SIZE(eth_mux_parents), 0x37cc, 7, 1, 0 },
+	{ HI3516CV610_PWM1_MUX, "pwm1_mux", pwm1_mux_parents,
+	  ARRAY_SIZE(pwm1_mux_parents), 0x4598, 12, 2, 0 },
+};
+
+static const struct hi3516cv610_gate_desc hi3516cv610_gates[] = {
+	{ HI3516CV610_FMC_CLK, "fmc_clk", PARENT_MUX, HI3516CV610_FMC_MUX,
+	  0x3f40, 4, CLK_SET_RATE_PARENT },
+	{ HI3516CV610_MMC0_CLK, "mmc0_clk", PARENT_MUX, HI3516CV610_MMC0_MUX,
+	  0x35c0, 0, CLK_SET_RATE_PARENT },
+	{ HI3516CV610_MMC0_HCLK, "mmc0_hclk", PARENT_NONE, 0, 0x35c0, 1, 0 },
+	{ HI3516CV610_MMC1_CLK, "mmc1_clk", PARENT_MUX, HI3516CV610_MMC1_MUX,
+	  0x36c0, 0, CLK_SET_RATE_PARENT },
+	{ HI3516CV610_MMC1_HCLK, "mmc1_hclk", PARENT_NONE, 0, 0x36c0, 1, 0 },
+	{ HI3516CV610_UART0_CLK, "uart0_clk", PARENT_MUX, HI3516CV610_UART0_MUX,
+	  0x4180, 4, CLK_SET_RATE_PARENT },
+	{ HI3516CV610_UART1_CLK, "uart1_clk", PARENT_MUX, HI3516CV610_UART1_MUX,
+	  0x4188, 4, CLK_SET_RATE_PARENT },
+	{ HI3516CV610_UART2_CLK, "uart2_clk", PARENT_MUX, HI3516CV610_UART2_MUX,
+	  0x4190, 4, CLK_SET_RATE_PARENT },
+	{ HI3516CV610_SPI0_CLK, "spi0_clk", PARENT_FIXED, FIXED_100M,
+	  0x4480, 4, 0 },
+	{ HI3516CV610_SPI1_CLK, "spi1_clk", PARENT_FIXED, FIXED_100M,
+	  0x4488, 4, 0 },
+	{ HI3516CV610_I2C0_CLK, "i2c0_clk", PARENT_MUX, HI3516CV610_I2C0_MUX,
+	  0x4280, 4, CLK_SET_RATE_PARENT },
+	{ HI3516CV610_I2C1_CLK, "i2c1_clk", PARENT_MUX, HI3516CV610_I2C1_MUX,
+	  0x4288, 4, CLK_SET_RATE_PARENT },
+	{ HI3516CV610_I2C2_CLK, "i2c2_clk", PARENT_MUX, HI3516CV610_I2C2_MUX,
+	  0x4290, 4, CLK_SET_RATE_PARENT },
+	{ HI3516CV610_ETH0_CLK, "eth0_clk", PARENT_MUX, HI3516CV610_ETH_MUX,
+	  0x37cc, 1, CLK_SET_RATE_PARENT },
+	{ HI3516CV610_FEPHY_CLK, "fephy_clk", PARENT_MUX, HI3516CV610_ETH_MUX,
+	  0x37cc, 2, CLK_SET_RATE_PARENT },
+	{ HI3516CV610_PWM1_CLK, "pwm1_clk", PARENT_MUX, HI3516CV610_PWM1_MUX,
+	  0x4598, 4, CLK_SET_RATE_PARENT },
+	{ HI3516CV610_EDMAC_AXICLK, "edmac_axi_clk", PARENT_NONE, 0, 0x2a80, 5, 0 },
+	{ HI3516CV610_EDMAC_APBCLK, "edmac_apb_clk", PARENT_NONE, 0, 0x2a80, 4, 0 },
+	{ HI3516CV610_GPIO0_CLK, "gpio0_clk", PARENT_NONE, 0, 0x4768, 0, 0 },
+	{ HI3516CV610_GPIO1_CLK, "gpio1_clk", PARENT_NONE, 0, 0x4768, 1, 0 },
+	{ HI3516CV610_GPIO2_CLK, "gpio2_clk", PARENT_NONE, 0, 0x4768, 2, 0 },
+	{ HI3516CV610_GPIO3_CLK, "gpio3_clk", PARENT_NONE, 0, 0x4768, 3, 0 },
+	{ HI3516CV610_GPIO4_CLK, "gpio4_clk", PARENT_NONE, 0, 0x4768, 4, 0 },
+	{ HI3516CV610_GPIO5_CLK, "gpio5_clk", PARENT_NONE, 0, 0x4768, 5, 0 },
+	{ HI3516CV610_GPIO6_CLK, "gpio6_clk", PARENT_NONE, 0, 0x4768, 6, 0 },
+	{ HI3516CV610_GPIO7_CLK, "gpio7_clk", PARENT_NONE, 0, 0x4768, 7, 0 },
+	{ HI3516CV610_GPIO8_CLK, "gpio8_clk", PARENT_NONE, 0, 0x4768, 8, 0 },
+	{ HI3516CV610_GPIO9_CLK, "gpio9_clk", PARENT_NONE, 0, 0x4768, 9, 0 },
+	{ HI3516CV610_GPIO10_CLK, "gpio10_clk", PARENT_NONE, 0, 0x4768, 10, 0 },
+	{ HI3516CV610_LSADC_CLK, "lsadc_clk", PARENT_NONE, 0, 0x46c0, 4, 0 },
+	{ HI3516CV610_TIMER01_APBCLK, "timer01_apb_clk", PARENT_NONE, 0, 0x4750, 0, 0 },
+	{ HI3516CV610_TIMER01_CLK, "timer01_clk", PARENT_FIXED, FIXED_3M, 0x4750, 4, 0 },
+	{ HI3516CV610_TIMER23_APBCLK, "timer23_apb_clk", PARENT_NONE, 0, 0x4754, 0, 0 },
+	{ HI3516CV610_TIMER23_CLK, "timer23_clk", PARENT_FIXED, FIXED_3M, 0x4754, 4, 0 },
+};
+
+static const struct hi3516cv610_rst_map hi3516cv610_resets[] = {
+	[HI3516CV610_RST_CPU0_CORE]	= { 0x204c, BIT(4) },
+	[HI3516CV610_RST_CPU1_CORE]	= { 0x204c, BIT(8) },
+	[HI3516CV610_RST_EDMAC]		= { 0x2a80, BIT(0) },
+	[HI3516CV610_RST_MMC0_CRG]	= { 0x35c0, BIT(16) },
+	[HI3516CV610_RST_MMC0_DLL]	= { 0x35c0, BIT(17) },
+	[HI3516CV610_RST_MMC0_SAMPLE]	= { 0x35c0, BIT(18) },
+	[HI3516CV610_RST_MMC0_CARD]	= { 0x35c4, BIT(1) },
+	[HI3516CV610_RST_MMC1_CRG]	= { 0x36c0, BIT(16) },
+	[HI3516CV610_RST_MMC1_DLL]	= { 0x36c0, BIT(17) },
+	[HI3516CV610_RST_MMC1_SAMPLE]	= { 0x36c0, BIT(18) },
+	[HI3516CV610_RST_MMC1_CARD]	= { 0x36c4, BIT(1) },
+	[HI3516CV610_RST_ETH0]		= { 0x37cc, BIT(0) },
+	[HI3516CV610_RST_FEPHY]		= { 0x37cc, BIT(3) },
+	[HI3516CV610_RST_UART0]		= { 0x4180, BIT(0) },
+	[HI3516CV610_RST_UART1]		= { 0x4188, BIT(0) },
+	[HI3516CV610_RST_UART2]		= { 0x4190, BIT(0) },
+	[HI3516CV610_RST_I2C0]		= { 0x4280, BIT(0) },
+	[HI3516CV610_RST_I2C1]		= { 0x4288, BIT(0) },
+	[HI3516CV610_RST_I2C2]		= { 0x4290, BIT(0) },
+	[HI3516CV610_RST_SPI0]		= { 0x4480, BIT(0) },
+	[HI3516CV610_RST_SPI1]		= { 0x4488, BIT(0) },
+	[HI3516CV610_RST_PWM1]		= { 0x4598, BIT(0) },
+	[HI3516CV610_RST_LSADC]		= { 0x46c0, BIT(0) },
+};
+
+static int hi3516cv610_clk_init_plls(struct device *dev,
+				     struct clk_hw **fixed_hws)
+{
+	struct clk_hw *hw;
+	int i;
+
+	for (i = 0; i < FIXED_NR; i++) {
+		const struct hi3516cv610_fixed_desc *d = &hi3516cv610_fixed_clks[i];
+
+		hw = devm_clk_hw_register_fixed_rate_parent_data(dev, d->name,
+								 &osc24m_parent,
+								 0, d->rate);
+		if (IS_ERR(hw))
+			return PTR_ERR(hw);
+
+		fixed_hws[i] = hw;
+	}
+
+	return 0;
+}
+
+static int hi3516cv610_clk_init_clks(struct device *dev,
+				     struct clk_hw_onecell_data *hw_data,
+				     struct clk_hw **fixed_hws,
+				     spinlock_t *lock, void __iomem *base)
+{
+	struct clk_parent_data parent_data[HI3516CV610_MAX_MUX_PARENTS];
+	struct clk_hw *hw;
+	int i, j;
+
+	for (i = 0; i < ARRAY_SIZE(hi3516cv610_muxes); i++) {
+		const struct hi3516cv610_mux_desc *d = &hi3516cv610_muxes[i];
+
+		for (j = 0; j < d->num_parents; j++) {
+			if (d->parents[j] == EXT_OSC24M)
+				parent_data[j] = osc24m_parent;
+			else
+				parent_data[j] = (struct clk_parent_data){
+					.hw = fixed_hws[d->parents[j]],
+				};
+		}
+
+		hw = devm_clk_hw_register_mux_parent_data_table(dev, d->name,
+								parent_data,
+								d->num_parents,
+								d->flags,
+								base + d->reg_off,
+								d->shift, d->width,
+								0, NULL, lock);
+		if (IS_ERR(hw))
+			return PTR_ERR(hw);
+
+		hw_data->hws[d->id] = hw;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(hi3516cv610_gates); i++) {
+		const struct hi3516cv610_gate_desc *d = &hi3516cv610_gates[i];
+		const struct clk_hw *parent_hw = NULL;
+
+		if (d->parent_type == PARENT_FIXED)
+			parent_hw = fixed_hws[d->parent_id];
+		else if (d->parent_type == PARENT_MUX)
+			parent_hw = hw_data->hws[d->parent_id];
+
+		hw = devm_clk_hw_register_gate_parent_hw(dev, d->name,
+							 parent_hw, d->flags,
+							 base + d->reg_off,
+							 d->bit_idx, 0, lock);
+		if (IS_ERR(hw))
+			return PTR_ERR(hw);
+
+		hw_data->hws[d->id] = hw;
+	}
+
+	return 0;
+}
+
+static int hi3516cv610_rst_assert(struct reset_controller_dev *rcdev,
+				  unsigned long id)
+{
+	struct hi3516cv610_rst *rstc = container_of(rcdev, struct hi3516cv610_rst, rcdev);
+	u32 val;
+
+	guard(spinlock_irqsave)(rstc->lock);
+	val = readl(rstc->base + hi3516cv610_resets[id].offset);
+	val |= hi3516cv610_resets[id].mask;
+	writel(val, rstc->base + hi3516cv610_resets[id].offset);
+
+	return 0;
+}
+
+static int hi3516cv610_rst_deassert(struct reset_controller_dev *rcdev,
+				    unsigned long id)
+{
+	struct hi3516cv610_rst *rstc = container_of(rcdev, struct hi3516cv610_rst, rcdev);
+	u32 val;
+
+	guard(spinlock_irqsave)(rstc->lock);
+	val = readl(rstc->base + hi3516cv610_resets[id].offset);
+	val &= ~hi3516cv610_resets[id].mask;
+	writel(val, rstc->base + hi3516cv610_resets[id].offset);
+
+	return 0;
+}
+
+static int hi3516cv610_rst_reset(struct reset_controller_dev *rcdev,
+				 unsigned long id)
+{
+	int ret;
+
+	ret = hi3516cv610_rst_assert(rcdev, id);
+	if (ret)
+		return ret;
+
+	usleep_range(10, 20);
+
+	return hi3516cv610_rst_deassert(rcdev, id);
+}
+
+static const struct reset_control_ops hi3516cv610_rst_ops = {
+	.reset		= hi3516cv610_rst_reset,
+	.assert		= hi3516cv610_rst_assert,
+	.deassert	= hi3516cv610_rst_deassert,
+};
+
+static int hi3516cv610_clk_init_reset(struct device *dev, spinlock_t *lock,
+				      void __iomem *base)
+{
+	struct hi3516cv610_rst *rstc;
+
+	rstc = devm_kzalloc(dev, sizeof(*rstc), GFP_KERNEL);
+	if (!rstc)
+		return -ENOMEM;
+
+	rstc->rcdev.dev		= dev;
+	rstc->rcdev.owner	= THIS_MODULE;
+	rstc->rcdev.ops		= &hi3516cv610_rst_ops;
+	rstc->rcdev.nr_resets	= ARRAY_SIZE(hi3516cv610_resets);
+	rstc->rcdev.of_node	= dev->of_node;
+	rstc->lock		= lock;
+	rstc->base		= base;
+
+	return devm_reset_controller_register(dev, &rstc->rcdev);
+}
+
+static int hi3516cv610_clk_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct clk_hw_onecell_data *hw_data;
+	struct clk_hw *fixed_hws[FIXED_NR];
+	/* Shared lock for clock and reset CRG register access */
+	spinlock_t *lock;
+	void __iomem *base;
+	int i, ret;
+
+	hw_data = devm_kzalloc(dev, struct_size(hw_data, hws, HI3516CV610_NR_CLKS),
+			       GFP_KERNEL);
+	if (!hw_data)
+		return -ENOMEM;
+
+	hw_data->num = HI3516CV610_NR_CLKS;
+	for (i = 0; i < HI3516CV610_NR_CLKS; i++)
+		hw_data->hws[i] = ERR_PTR(-ENOENT);
+
+	lock = devm_kzalloc(dev, sizeof(*lock), GFP_KERNEL);
+	if (!lock)
+		return -ENOMEM;
+
+	spin_lock_init(lock);
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	ret = hi3516cv610_clk_init_plls(dev, fixed_hws);
+	if (ret)
+		return dev_err_probe(dev, ret, "init plls failed\n");
+
+	ret = hi3516cv610_clk_init_clks(dev, hw_data, fixed_hws, lock, base);
+	if (ret)
+		return dev_err_probe(dev, ret, "init clks failed\n");
+
+	ret = hi3516cv610_clk_init_reset(dev, lock, base);
+	if (ret)
+		return dev_err_probe(dev, ret, "init resets failed\n");
+
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, hw_data);
+}
+
+static const struct of_device_id hi3516cv610_clk_match[] = {
+	{ .compatible = "hisilicon,hi3516cv610-clock" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, hi3516cv610_clk_match);
+
+static struct platform_driver hi3516cv610_clk_driver = {
+	.probe		= hi3516cv610_clk_probe,
+	.driver		= {
+		.name			= "hi3516cv610-clock",
+		.of_match_table		= hi3516cv610_clk_match,
+		.suppress_bind_attrs	= true,
+	},
+};
+module_platform_driver(hi3516cv610_clk_driver);
+
+MODULE_DESCRIPTION("HiSilicon Hi3516CV610 CRG Driver");
+MODULE_AUTHOR("Liu Yufei <lyf98405@gmail.com>");
+MODULE_LICENSE("GPL");

-- 
2.53.0



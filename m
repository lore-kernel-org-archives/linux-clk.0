Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632983;
	b=mDlEsp7dfhYXN/s8BSjopGL7nKuxzXIaGyWpc1xHbkVBsrZiuBhSvnquDEsfbP+7nFqh
	 wXOX74ILUUJoQKPZu31cR/cnp3YfO782ZQaINPRPbo5KUwOdlgWd71EPpsOZ2V15saTgC
	 qw0fQNiSZLv+YHr1Nv41Ahy7UkpTt1Rk52hej9mkZJijKt8BHhQwXgadVpFcQ+KA0Ujsh
	 Xv5oVrUbEpAjVa72CFeG9V2AtwguMjszVrxxkDtSXVOm7MqHLY+0D4unRUqj+rsVXHyIo
	 jazgRL5MXFxQ4wjNNZv314Fc8z6Ydrce61wJWA9ikXkWY3y80Cikoqnui2PbMbemwZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632983;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KBux6RrKCJSKEB9JVSqqlq7H9GMtnzS+lRN8iXOserA=;
	b=dC2K9Rb4vT6JaoqeXiZDBPBTWgRIAmTlz9qvHw9PSsJfXCedEXyy+FxVvT+JBAjwUAAd
	 9Khdmrx29WiVdEl8ObG1gom1cOQvbelIdUHnSrTz5kJZyzBAxMFpA5PG4i5ZBzyHWhJge
	 BWJ0/2WZyAEVH6uFx5uPxF6yJutoIso87adWa4fkWumQ6tZsyGjYQPR/Jzcb5iSmw7VP0
	 p+KVFGwROGpTfXDMhVsxr6gjgsBZCFKbgJQ3UjgWYnV2Dh+rIbVIYEyiY1180bRBG8CRI
	 AkDjoWSRHnIJTssIFd7uUdj9ZI0LSBlR4f5As3Gz3U4HM/ttKiyOcOMhH2Wy4B+1wOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1EYr4MI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EEC60A3823;
	Wed, 30 Dec 2026 12:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1EYr4MI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798632983;
	b=VfjPM+u43NFOquL7dddzCosZIu3DRsGzuoUR+acMzst4mx7x4EejY93yC1EP9FfJdNaD
	 WdAAHpCfO0hIsyJ+KjAq3TrpWfi4f6t6X6Y5ZQJASG06H7D+6EYKj7XIPF4cA9f3dml5L
	 IqHOTUe59LGhCe3NPitcH1Zojfcdtn7pxICOOxpFSw98X594QMiP9aWlZtJRHCNELgMBR
	 Juh/WQv70sKKARpMwGNxsEXrpsJs5GMVZKwjvUFamVy4TtFL91S0ozU5tz26Jg92D7GRC
	 cgS8WAvG3gJxTc4hrG00X+vr9fZPYCK+cFlGsHZWahuLuqSdNAoor8P1NuCTfinfwbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798632983;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KBux6RrKCJSKEB9JVSqqlq7H9GMtnzS+lRN8iXOserA=;
	b=ijEcdVzfA+5zcRhQ66E70gqnMc8zQt+BnqLhTeBnuk36idanQsW5Q4N5XpW8oQTk+utw
	 dplIATV6y+fHw1CxUnqzIm8hrpM3Q6zKfgIilM1NZW4OAqwtPpUwvPxdkcQdgTtiHKH0j
	 iTE8XOkkyb8BHEbIol+jaA1BeEZ0Ur9ECoQMLb6wSNN9gznd+ohrfQ+oeiMqZVS+p7TgW
	 2JhXdThfkYoGxTWeLM6JYGlkiUBtgrtpF1UnrKJB527I9CH3G9aDUeYaxeyDaK3F4rX2b
	 M1W3G8/vGd22fCbzAJQQk3atv8U6iG4h/d2JOXLF2V4d4UZLJfQno2Q5F7VML+C7h3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF7EB1F00AF4;
	Wed, 30 Dec 2026 12:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632983;
	bh=KBux6RrKCJSKEB9JVSqqlq7H9GMtnzS+lRN8iXOserA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=i1EYr4MIHaRuACuEJGLkN3hBjcnOsro8jjIyRLB9f5Zhl6xQdBtt9cM0QVmozB0bC
	 XJCZxsjCGxwtnLCN+Vqt9uk9Dzw+xB+kV+/iGXAQtMIXRBHFr55jERN+3NIjrqsKQh
	 P1RRnD+BlmFiuq19fWYbE+7G+tMiIKTZhJzTlAuC7Y7jPXbRJOCBaao9sboLMA2fRL
	 o1tbBeNXm4EV/F/O4UCWPY8EjWTpIk1DQFLpbpbh4xKH6tSH4ubaHytsvGUvaLxPhp
	 0MhWjtqweUllpaiMgjW3fXa9wDQI7gzQUDFvgRsNOMGFcW7fl10RbRjE4HVNefnTXN
	 nJuP/SY6TGV4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50F3B58B1B;
	Wed, 30 Dec 2026 12:16:10 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Wed, 30 Dec 2026 20:15:54 +0800
Subject: [PATCH RFT v5 15/16] clk: meson: t7: Model the PLL pre-divider as
 a divider clock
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
Message-Id: <20261230-meson_refactor_n-v5-15-d2400c9284d9@amlogic.com>
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
In-Reply-To: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 James Hogan <jhogan@kernel.org>, Michael Turquette <mturquette@linaro.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Arnd Bergmann <arnd@arndb.de>, Rob Herring <rob.herring@calxeda.com>
Cc: Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798632963; l=10378;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=8GoOcpz+sKfIKAKuek4y5Hzu7TQK5yqu530IQ7HcdDc=;
 b=b5dGKBIjTNsuTJbs+my1BB5k6vRLW5L6UHSxUVM142qbAVJ+hoFypNSlQfcS5fAalxxg69NOH
 vJOClEt1ZUoAXHXpCvck+0TcqAKX1qRAjcuspn3mC9j2yxXrs5IIyvq
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=zHUE+rNtH9z+Sb8au1/elWknjFQmy5QDVkBoxleuOIA=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20260415 with
 auth_id=735
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

The pre-divider is currently described by a dedicated n parameter,
although it is a plain divider between the input clock and the DCO.

Model it as a regular divider clock and make it the parent of the DCO.

Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/meson/t7-pll.c | 187 +++++++++++++++++++++++++++++++++++----------
 1 file changed, 145 insertions(+), 42 deletions(-)

diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
index 0a622f45fa36..ca170a4e77b8 100644
--- a/drivers/clk/meson/t7-pll.c
+++ b/drivers/clk/meson/t7-pll.c
@@ -71,6 +71,30 @@
 #define MCLK_PLL_CNTL4		0x10
 #define MCLK_PLL_STS		0x14
 
+/* Force the pre-divider at 1 to minimize PLL jitter */
+static const struct clk_div_table t7_pll_prediv_div_table[] = {
+	{ .val = 1, .div = 1 },
+	{ /* sentinel */ }
+};
+
+static struct clk_regmap t7_gp0_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = GP0PLL_CTRL0,
+		.shift	= 10,
+		.width	= 5,
+		.table	= t7_pll_prediv_div_table,
+		.flags = CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "gp0_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "in0",
+		},
+		.num_parents = 1,
+	},
+};
+
 static const struct pll_mult_range t7_media_pll_mult_range = {
 	.min = 125,
 	.max = 250,
@@ -97,11 +121,6 @@ static struct clk_regmap t7_gp0_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = GP0PLL_CTRL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = GP0PLL_STS,
 			.shift   = 31,
@@ -119,10 +138,11 @@ static struct clk_regmap t7_gp0_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "gp0_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "in0",
+		.parent_hws = (const struct clk_hw *[]) {
+			&t7_gp0_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -144,6 +164,24 @@ static struct clk_regmap t7_gp0_pll = {
 	},
 };
 
+static struct clk_regmap t7_gp1_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = GP1PLL_CTRL0,
+		.shift	= 16,
+		.width	= 5,
+		.table	= t7_pll_prediv_div_table,
+		.flags	= CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "gp1_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "in0",
+		},
+		.num_parents = 1,
+	},
+};
+
 /*
  * Compared with GP0 PLL, GP1 PLL is a newly designed PLL with
  * a DCO range of 1.6GHz to 3.2GHz.
@@ -171,11 +209,6 @@ static struct clk_regmap t7_gp1_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = GP1PLL_CTRL0,
-			.shift   = 16,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = GP1PLL_STS,
 			.shift   = 31,
@@ -193,10 +226,11 @@ static struct clk_regmap t7_gp1_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "gp1_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "in0",
+		.parent_hws = (const struct clk_hw *[]) {
+			&t7_gp1_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -218,6 +252,24 @@ static struct clk_regmap t7_gp1_pll = {
 	},
 };
 
+static struct clk_regmap t7_hifi_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HIFIPLL_CTRL0,
+		.shift	= 10,
+		.width	= 5,
+		.table	= t7_pll_prediv_div_table,
+		.flags	= CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "hifi_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "in0",
+		},
+		.num_parents = 1,
+	},
+};
+
 static const struct reg_sequence t7_hifi_init_regs[] = {
 	{ .reg = HIFIPLL_CTRL1, .def = 0x00000000 },
 	{ .reg = HIFIPLL_CTRL2, .def = 0x00000000 },
@@ -239,11 +291,6 @@ static struct clk_regmap t7_hifi_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = HIFIPLL_CTRL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.frac = {
 			.reg_off = HIFIPLL_CTRL1,
 			.shift   = 0,
@@ -267,10 +314,11 @@ static struct clk_regmap t7_hifi_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "hifi_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "in0",
+		.parent_hws = (const struct clk_hw *[]) {
+			&t7_hifi_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -292,6 +340,32 @@ static struct clk_regmap t7_hifi_pll = {
 	},
 };
 
+static struct clk_regmap t7_pcie_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = PCIEPLL_CTRL0,
+		.shift	= 10,
+		.width	= 5,
+		.table	= t7_pll_prediv_div_table,
+		.flags	= CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "pcie_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "in0",
+		},
+		.num_parents = 1,
+		/*
+		 * The PCIe prediv register reads zero on power-on.
+		 * CLK_DIVIDER_INVALID_ZERO makes the first rate return 0 Hz,
+		 * which gets cached by CCF. The PCIe PLL enable callback
+		 * later writes a valid non-zero divider value. Use
+		 * CLK_GET_RATE_NOCACHE to avoid stale cached rate.
+		 */
+		.flags = CLK_GET_RATE_NOCACHE,
+	},
+};
+
 /*
  * The T7 PCIE PLL is fined tuned to deliver a very precise
  * 100MHz reference clock for the PCIe Analog PHY, and thus requires
@@ -324,11 +398,6 @@ static struct clk_regmap t7_pcie_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = PCIEPLL_CTRL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = PCIEPLL_CTRL0,
 			.shift   = 31,
@@ -345,8 +414,8 @@ static struct clk_regmap t7_pcie_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "pcie_pll_dco",
 		.ops = &meson_clk_pcie_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "in0",
+		.parent_hws = (const struct clk_hw *[]) {
+			&t7_pcie_prediv.hw
 		},
 		.num_parents = 1,
 	},
@@ -624,6 +693,24 @@ static struct clk_regmap t7_mpll3 = {
 	},
 };
 
+static struct clk_regmap t7_hdmi_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HDMIPLL_CTRL0,
+		.shift	= 10,
+		.width	= 5,
+		.table	= t7_pll_prediv_div_table,
+		.flags	= CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "hdmi_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "in0",
+		},
+		.num_parents = 1,
+	},
+};
+
 static const struct reg_sequence t7_hdmi_init_regs[] = {
 	{ .reg = HDMIPLL_CTRL1, .def = 0x00000000 },
 	{ .reg = HDMIPLL_CTRL2, .def = 0x00000000 },
@@ -645,11 +732,6 @@ static struct clk_regmap t7_hdmi_pll_dco = {
 			.shift   = 0,
 			.width   = 9,
 		},
-		.n = {
-			.reg_off = HDMIPLL_CTRL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 31,
@@ -667,10 +749,11 @@ static struct clk_regmap t7_hdmi_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = (const struct clk_parent_data []) {
-			{ .fw_name = "in0", }
+		.parent_hws = (const struct clk_hw *[]) {
+			&t7_hdmi_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -722,6 +805,24 @@ static const struct reg_sequence t7_mclk_init_regs[] = {
 	{ .reg = MCLK_PLL_CNTL4, .def = 0x00180303 },
 };
 
+static struct clk_regmap t7_mclk_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = MCLK_PLL_CNTL0,
+		.shift	= 16,
+		.width	= 5,
+		.table	= t7_pll_prediv_div_table,
+		.flags	= CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "mclk_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "in0",
+		},
+		.num_parents = 1,
+	},
+};
+
 static struct clk_regmap t7_mclk_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -734,11 +835,6 @@ static struct clk_regmap t7_mclk_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = MCLK_PLL_CNTL0,
-			.shift   = 16,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = MCLK_PLL_CNTL0,
 			.shift   = 31,
@@ -761,10 +857,11 @@ static struct clk_regmap t7_mclk_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "mclk_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "in0",
+		.parent_hws = (const struct clk_hw *[]) {
+			&t7_mclk_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -939,21 +1036,25 @@ static struct clk_regmap t7_mclk_1 = {
 };
 
 static struct clk_hw *t7_gp0_hw_clks[] = {
+	[CLKID_GP0_PREDIV]		= &t7_gp0_prediv.hw,
 	[CLKID_GP0_PLL_DCO]		= &t7_gp0_pll_dco.hw,
 	[CLKID_GP0_PLL]			= &t7_gp0_pll.hw,
 };
 
 static struct clk_hw *t7_gp1_hw_clks[] = {
+	[CLKID_GP1_PREDIV]		= &t7_gp1_prediv.hw,
 	[CLKID_GP1_PLL_DCO]		= &t7_gp1_pll_dco.hw,
 	[CLKID_GP1_PLL]			= &t7_gp1_pll.hw,
 };
 
 static struct clk_hw *t7_hifi_hw_clks[] = {
+	[CLKID_HIFI_PREDIV]		= &t7_hifi_prediv.hw,
 	[CLKID_HIFI_PLL_DCO]		= &t7_hifi_pll_dco.hw,
 	[CLKID_HIFI_PLL]		= &t7_hifi_pll.hw,
 };
 
 static struct clk_hw *t7_pcie_hw_clks[] = {
+	[CLKID_PCIE_PREDIV]		= &t7_pcie_prediv.hw,
 	[CLKID_PCIE_PLL_DCO]		= &t7_pcie_pll_dco.hw,
 	[CLKID_PCIE_PLL_DCO_DIV2]	= &t7_pcie_pll_dco_div2.hw,
 	[CLKID_PCIE_PLL_OD]		= &t7_pcie_pll_od.hw,
@@ -973,12 +1074,14 @@ static struct clk_hw *t7_mpll_hw_clks[] = {
 };
 
 static struct clk_hw *t7_hdmi_hw_clks[] = {
+	[CLKID_HDMI_PREDIV]		= &t7_hdmi_prediv.hw,
 	[CLKID_HDMI_PLL_DCO]		= &t7_hdmi_pll_dco.hw,
 	[CLKID_HDMI_PLL_OD]		= &t7_hdmi_pll_od.hw,
 	[CLKID_HDMI_PLL]		= &t7_hdmi_pll.hw,
 };
 
 static struct clk_hw *t7_mclk_hw_clks[] = {
+	[CLKID_MCLK_PREDIV]		= &t7_mclk_prediv.hw,
 	[CLKID_MCLK_PLL_DCO]		= &t7_mclk_pll_dco.hw,
 	[CLKID_MCLK_PRE]		= &t7_mclk_pre_od.hw,
 	[CLKID_MCLK_PLL]		= &t7_mclk_pll.hw,

-- 
2.47.1



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632983;
	b=Mg1GzevJx/gZpn3BAKet+tF8lj/1JtNg1wFPziaDpYyifLH2Gm8eViiqqwcN5A354HoO
	 DR2Kk3aGcd6VINqayVBgCey2Rp2YRWJG+noLuiRhbJ4nJW5rfTG/pyt+3isKTnSNLHQ20
	 xsymw0w2xuy6Pr8OpiSF6H4bbvSoQyKNLcF8Saq9XVyx599Y1reMAZBD01WLMLK7zI/du
	 dpOPFUvVChw623yZQSXYN7L2RRZSQxzqynu5/Z5FHIKISTv0nBw1F51quykYoZSTG+/gW
	 lLtveeSxOEGPIFLYsvkCRcjoN/qtXMZ4MOSYagvJ9gsCOFBOfsJ2IqraEeOGw80CXig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632983;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nOZPnGFwCODc4sxCX8o3wOuP7ycTEqe+XWHRed4UTwU=;
	b=mgFQudVzAm2FWioh62ToI1tG6lfwgRgHDWoHyDHQZAkTtX5hfrv5LjyylzLc1Gc+xXt4
	 vxugJ9AE+kdNnerUNOVekmC2TISfLsDvQm+T5cn3aQUjfl8jSv5IbiWhWQxi7e4qGMnYc
	 PnTVVgQe/BujDYSRIsPKHKPzVzVRQiZWqdWjWBQ3sAyjo4+yAqjWCK6xMxGfkXgNP9Cz6
	 9FRnnj/ISRwUpigIhD9s4FaX7d1O1DF22cm4a9+jFnKzzi2tdEuVW3cjZAvjZwc73ZkDX
	 glV7eeK0CowxkmNBtYmI5rNft6vTsKIIpL6dYiwiEnqDsXBX+sJquhEgdCrWydbmbsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AM403mKV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58615606A6B3;
	Wed, 30 Dec 2026 12:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AM403mKV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798632982;
	b=o4cnCwvnoSN9s79HDPyIcMKrK7juHTyMtUlQC80FnQ63Tt+3L8O901/9r+RX3ARRpnpT
	 X/aE4CkjI6iaE/HL3PCjyHacicHx2kZdYtd+/nepbbMcjYIn6njXVi/XbSxGT7cgdB42Z
	 o5kALPEBm3P0uqmw+n0InurTT4c/N0F5g2+P8W0CeTms88KTAqyhFZqnmuApxomZWbZb/
	 VohEBkAqNxPI+5+BdIgg8tXjZKWGDUuLqaN02SZJ7TRSyyRDpi8bdL4T3CT1rmuLb/+h5
	 TOS/A18bzQwDg8b/68uyj4OHf//jR1KYSa3/iONB1VoiipIhf8UusD//61TzdvQ+ksQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798632982;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nOZPnGFwCODc4sxCX8o3wOuP7ycTEqe+XWHRed4UTwU=;
	b=JtLaOIQmMTbHbGPg+F7kEjc7gSVrxdKGPDjHbXUmswav8xk6r1rUIK6uXA0raM70zr/8
	 MQEU9ZOjAt9eWIYo2VQW5X1ykFuZhv3huBXoo804gVrv0NaE0YHsyoe76tuhLhAL5ecKk
	 R/02OcW4jMAG+9JnKoOIbBtAwcJo5FB84AtbBUhJaBdR8hd1oRpgSJBNinVp5vdEGWcf2
	 ZLgAEJffX6DAQNCSt/XcMZwqf1hw6U47L5pf5UgyGZif58Czr4jcMZrZFrMmTmK9+bsRA
	 DrVBREgrtAomIqP+ivI5903v/Xejp21/j4oKreXX5YlJd9iqHAg3REPE23z8nCXHgpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B958F1F000D9;
	Wed, 30 Dec 2026 12:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632982;
	bh=nOZPnGFwCODc4sxCX8o3wOuP7ycTEqe+XWHRed4UTwU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AM403mKVVC1KS1UlG1lN/1y11pO3YbqTQ49L1uHiQTf/x737RlOMu611NX9VmZ+cg
	 XzJ4Yv8k5kWnCpdLqwt0Qh/DpLf2PO3uMc5luXdmOOoBWpOp+CJUBpbxp0FiAkIW1d
	 cO4p4c3XYHe4tYpLihrSChr8VG/Yib0dlCRKd8ifqbdGx+lwL4nO+r10jazXArmX9b
	 eRgdw4PP46HLvS6pZ7WVC/KtvLgOOeDaoOPRFxsbdqJpeL0P9XFMtByofl0VFhhBSq
	 sPiY3/ohtRYXZChCAoKbOlD6+wXQdl2vFhbR5GJL3yJqjgvqk87oZglSXCq4DsOb+R
	 WotZi0X9jOT7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D9FC58B10;
	Wed, 30 Dec 2026 12:16:09 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Wed, 30 Dec 2026 20:15:51 +0800
Subject: [PATCH RFT v5 12/16] clk: meson: meson8: Model the PLL pre-divider
 as a divider clock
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
Message-Id: <20261230-meson_refactor_n-v5-12-d2400c9284d9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798632963; l=11195;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=2/5Tc/+CL5mVuhWsKpeES59unfl/9xV4BcLr1tACJ6s=;
 b=WmDioGDvo2F9AFT4L4ZHkmyVv8e4MnI0SWdAdRdy6iqvhStBs1yxshwx0ywzLX88wn2blkC0L
 UThocKQNOzRDGgRgEab10k0RRJDagr2nATAX7cHiN2svHGg6yzdHCY1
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

Change the gp pll table n to 1, so the pre-divider is not applied twice.

Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/meson/meson8-ddr.c |  27 ++++++--
 drivers/clk/meson/meson8b.c    | 149 +++++++++++++++++++++++++++++++----------
 2 files changed, 133 insertions(+), 43 deletions(-)

diff --git a/drivers/clk/meson/meson8-ddr.c b/drivers/clk/meson/meson8-ddr.c
index 0f93774f7371..6fb0efd86088 100644
--- a/drivers/clk/meson/meson8-ddr.c
+++ b/drivers/clk/meson/meson8-ddr.c
@@ -23,6 +23,23 @@
 #define DDR_CLK_CNTL			0x18
 #define DDR_CLK_STS			0x1c
 
+static struct clk_regmap meson8_ddr_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = AM_DDR_PLL_CNTL,
+		.shift	= 9,
+		.width	= 5,
+		.flags	= CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "ddr_prediv",
+		.ops = &clk_regmap_divider_ro_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "xtal",
+		},
+		.num_parents = 1,
+	},
+};
+
 static struct clk_regmap meson8_ddr_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -35,11 +52,6 @@ static struct clk_regmap meson8_ddr_pll_dco = {
 			.shift   = 0,
 			.width   = 9,
 		},
-		.n = {
-			.reg_off = AM_DDR_PLL_CNTL,
-			.shift   = 9,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = AM_DDR_PLL_CNTL,
 			.shift   = 31,
@@ -54,8 +66,8 @@ static struct clk_regmap meson8_ddr_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "ddr_pll_dco",
 		.ops = &meson_clk_pll_ro_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "xtal",
+		.parent_hws = (const struct clk_hw *[]) {
+			&meson8_ddr_prediv.hw
 		},
 		.num_parents = 1,
 	},
@@ -79,6 +91,7 @@ static struct clk_regmap meson8_ddr_pll = {
 };
 
 static struct clk_hw *meson8_ddr_hw_clks[] = {
+	[DDR_CLKID_DDR_PREDIV]		= &meson8_ddr_prediv.hw,
 	[DDR_CLKID_DDR_PLL_DCO]		= &meson8_ddr_pll_dco.hw,
 	[DDR_CLKID_DDR_PLL]		= &meson8_ddr_pll.hw,
 };
diff --git a/drivers/clk/meson/meson8b.c b/drivers/clk/meson/meson8b.c
index bc029c6ab622..974941f7f467 100644
--- a/drivers/clk/meson/meson8b.c
+++ b/drivers/clk/meson/meson8b.c
@@ -119,6 +119,25 @@ static const struct pll_params_table sys_pll_params_table[] = {
 	{ /* sentinel */ },
 };
 
+static struct clk_regmap meson8b_fixed_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HHI_MPLL_CNTL,
+		.shift	= 9,
+		.width	= 5,
+		.flags	= CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "fixed_prediv",
+		.ops = &clk_regmap_divider_ro_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "xtal",
+			.name = "xtal",
+			.index = -1,
+		},
+		.num_parents = 1,
+	},
+};
+
 static struct clk_regmap meson8b_fixed_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -131,11 +150,6 @@ static struct clk_regmap meson8b_fixed_pll_dco = {
 			.shift   = 0,
 			.width   = 9,
 		},
-		.n = {
-			.reg_off = HHI_MPLL_CNTL,
-			.shift   = 9,
-			.width   = 5,
-		},
 		.frac = {
 			.reg_off = HHI_MPLL_CNTL2,
 			.shift   = 0,
@@ -155,10 +169,8 @@ static struct clk_regmap meson8b_fixed_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "fixed_pll_dco",
 		.ops = &meson_clk_pll_ro_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "xtal",
-			.name = "xtal",
-			.index = -1,
+		.parent_hws = (const struct clk_hw *[]) {
+			&meson8b_fixed_prediv.hw
 		},
 		.num_parents = 1,
 	},
@@ -185,17 +197,42 @@ static struct clk_regmap meson8b_fixed_pll = {
 	},
 };
 
+/* Force the pre-divider at 1 to minimize PLL jitter */
+static const struct clk_div_table meson8b_pll_prediv_div_table[] = {
+	{ .val = 1, .div = 1 },
+	{ /* sentinel */ }
+};
+
+static struct clk_regmap meson8b_hdmi_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HHI_VID_PLL_CNTL,
+		.shift	= 10,
+		.width	= 5,
+		.table	= meson8b_pll_prediv_div_table,
+		.flags	= CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "hdmi_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "xtal",
+			.index = -1,
+		},
+		.num_parents = 1,
+	},
+};
+
 static struct clk_fixed_factor hdmi_pll_dco_in = {
 	.mult = 2,
 	.div = 1,
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco_in",
 		.ops = &clk_fixed_factor_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "xtal",
-			.index = -1,
+		.parent_hws = (const struct clk_hw *[]) {
+			&meson8b_hdmi_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -247,11 +284,6 @@ static struct clk_regmap meson8b_hdmi_pll_dco = {
 			.shift   = 0,
 			.width   = 9,
 		},
-		.n = {
-			.reg_off = HHI_VID_PLL_CNTL,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.frac = {
 			.reg_off = HHI_VID_PLL_CNTL2,
 			.shift   = 0,
@@ -279,6 +311,7 @@ static struct clk_regmap meson8b_hdmi_pll_dco = {
 			&hdmi_pll_dco_in.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -318,6 +351,26 @@ static struct clk_regmap meson8b_hdmi_pll_hdmi_out = {
 	},
 };
 
+static struct clk_regmap meson8b_sys_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HHI_SYS_PLL_CNTL,
+		.shift	= 9,
+		.width	= 5,
+		.table	= meson8b_pll_prediv_div_table,
+		.flags	= CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "sys_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "xtal",
+			.name = "xtal",
+			.index = -1,
+		},
+		.num_parents = 1,
+	},
+};
+
 static struct clk_regmap meson8b_sys_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -330,11 +383,6 @@ static struct clk_regmap meson8b_sys_pll_dco = {
 			.shift   = 0,
 			.width   = 9,
 		},
-		.n = {
-			.reg_off = HHI_SYS_PLL_CNTL,
-			.shift   = 9,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = HHI_SYS_PLL_CNTL,
 			.shift   = 31,
@@ -350,12 +398,11 @@ static struct clk_regmap meson8b_sys_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "sys_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "xtal",
-			.name = "xtal",
-			.index = -1,
+		.parent_hws = (const struct clk_hw *[]) {
+			&meson8b_sys_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -2035,6 +2082,32 @@ static struct clk_regmap meson8b_mali = {
 	},
 };
 
+/* The GP PLL needs pre-divider 3 to achieve the target frequency 364Mhz */
+static const struct clk_div_table meson8b_gp_prediv_div_table[] = {
+	{ .val = 3, .div = 3 },
+	{ /* sentinel */ }
+};
+
+static struct clk_regmap meson8m2_gp_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HHI_GP_PLL_CNTL,
+		.shift	= 9,
+		.width	= 5,
+		.table	= meson8b_gp_prediv_div_table,
+		.flags	= CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "gp_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "xtal",
+			.name = "xtal",
+			.index = -1,
+		},
+		.num_parents = 1,
+	},
+};
+
 static const struct reg_sequence meson8m2_gp_pll_init_regs[] = {
 	{ .reg = HHI_GP_PLL_CNTL2,	.def = 0x59c88000 },
 	{ .reg = HHI_GP_PLL_CNTL3,	.def = 0xca463823 },
@@ -2043,7 +2116,7 @@ static const struct reg_sequence meson8m2_gp_pll_init_regs[] = {
 };
 
 static const struct pll_params_table meson8m2_gp_pll_params_table[] = {
-	PLL_PARAMS(182, 3),
+	PLL_PARAMS(182, 1),
 	{ /* sentinel */ },
 };
 
@@ -2059,11 +2132,6 @@ static struct clk_regmap meson8m2_gp_pll_dco = {
 			.shift   = 0,
 			.width   = 9,
 		},
-		.n = {
-			.reg_off = HHI_GP_PLL_CNTL,
-			.shift   = 9,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = HHI_GP_PLL_CNTL,
 			.shift   = 31,
@@ -2081,12 +2149,11 @@ static struct clk_regmap meson8m2_gp_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "gp_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "xtal",
-			.name = "xtal",
-			.index = -1,
+		.parent_hws = (const struct clk_hw *[]) {
+			&meson8m2_gp_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -2920,8 +2987,11 @@ static struct clk_hw *meson8_hw_clks[] = {
 	[CLKID_NAND_SEL]	    = &meson8b_nand_clk_sel.hw,
 	[CLKID_NAND_DIV]	    = &meson8b_nand_clk_div.hw,
 	[CLKID_NAND_CLK]	    = &meson8b_nand_clk.hw,
+	[CLKID_PLL_FIXED_PREDIV]    = &meson8b_fixed_prediv.hw,
 	[CLKID_PLL_FIXED_DCO]	    = &meson8b_fixed_pll_dco.hw,
+	[CLKID_HDMI_PREDIV]	    = &meson8b_hdmi_prediv.hw,
 	[CLKID_HDMI_PLL_DCO]	    = &meson8b_hdmi_pll_dco.hw,
+	[CLKID_PLL_SYS_PREDIV]	    = &meson8b_sys_prediv.hw,
 	[CLKID_PLL_SYS_DCO]	    = &meson8b_sys_pll_dco.hw,
 	[CLKID_CPU_CLK_DIV2]	    = &meson8b_cpu_clk_div2.hw,
 	[CLKID_CPU_CLK_DIV3]	    = &meson8b_cpu_clk_div3.hw,
@@ -3124,8 +3194,11 @@ static struct clk_hw *meson8b_hw_clks[] = {
 	[CLKID_NAND_SEL]	    = &meson8b_nand_clk_sel.hw,
 	[CLKID_NAND_DIV]	    = &meson8b_nand_clk_div.hw,
 	[CLKID_NAND_CLK]	    = &meson8b_nand_clk.hw,
+	[CLKID_PLL_FIXED_PREDIV]    = &meson8b_fixed_prediv.hw,
 	[CLKID_PLL_FIXED_DCO]	    = &meson8b_fixed_pll_dco.hw,
+	[CLKID_HDMI_PREDIV]	    = &meson8b_hdmi_prediv.hw,
 	[CLKID_HDMI_PLL_DCO]	    = &meson8b_hdmi_pll_dco.hw,
+	[CLKID_PLL_SYS_PREDIV]	    = &meson8b_sys_prediv.hw,
 	[CLKID_PLL_SYS_DCO]	    = &meson8b_sys_pll_dco.hw,
 	[CLKID_CPU_CLK_DIV2]	    = &meson8b_cpu_clk_div2.hw,
 	[CLKID_CPU_CLK_DIV3]	    = &meson8b_cpu_clk_div3.hw,
@@ -3339,8 +3412,11 @@ static struct clk_hw *meson8m2_hw_clks[] = {
 	[CLKID_NAND_SEL]	    = &meson8b_nand_clk_sel.hw,
 	[CLKID_NAND_DIV]	    = &meson8b_nand_clk_div.hw,
 	[CLKID_NAND_CLK]	    = &meson8b_nand_clk.hw,
+	[CLKID_PLL_FIXED_PREDIV]    = &meson8b_fixed_prediv.hw,
 	[CLKID_PLL_FIXED_DCO]	    = &meson8b_fixed_pll_dco.hw,
+	[CLKID_HDMI_PREDIV]	    = &meson8b_hdmi_prediv.hw,
 	[CLKID_HDMI_PLL_DCO]	    = &meson8b_hdmi_pll_dco.hw,
+	[CLKID_PLL_SYS_PREDIV]	    = &meson8b_sys_prediv.hw,
 	[CLKID_PLL_SYS_DCO]	    = &meson8b_sys_pll_dco.hw,
 	[CLKID_CPU_CLK_DIV2]	    = &meson8b_cpu_clk_div2.hw,
 	[CLKID_CPU_CLK_DIV3]	    = &meson8b_cpu_clk_div3.hw,
@@ -3410,6 +3486,7 @@ static struct clk_hw *meson8m2_hw_clks[] = {
 	[CLKID_MALI_1_DIV]	    = &meson8b_mali_1_div.hw,
 	[CLKID_MALI_1]		    = &meson8b_mali_1.hw,
 	[CLKID_MALI]		    = &meson8b_mali.hw,
+	[CLKID_GP_PREDIV]	    = &meson8m2_gp_prediv.hw,
 	[CLKID_GP_PLL_DCO]	    = &meson8m2_gp_pll_dco.hw,
 	[CLKID_GP_PLL]		    = &meson8m2_gp_pll.hw,
 	[CLKID_VPU_0_SEL]	    = &meson8m2_vpu_0_sel.hw,

-- 
2.47.1



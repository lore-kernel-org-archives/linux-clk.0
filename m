Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901987;
	b=fsXGT9jbowHz7Qf25E8eKtFAnv4DzAyActrhXRFA/aupHuO7Yafo49OfopVy7d190ASE
	 9qwzhrw1Viqqcf3RFxaaJ39DBZM6ecK1A6aG17loHSj+DZxG8Z6EMoQrpKq0Lef4f10lQ
	 syjnYTna1Ik76UAAC45kf5MzcI7jmAPrJ8HcAOCAfVA610WyWuUWPweE9K3ew0JHZypSo
	 H/JPv6IImq3GWnS4v5WgrKGJOPvbGJnAkOYm7iGC+8WI7b7UZX+Yz4xHVE0N6v/knjew/
	 Zg5joFMoWrGV9cL54gmGIiMlvPB2iS8WLSHSfwYQjV9+zbzKHIQycqFbleKfrIADHoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901987;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2wPHBK6WtIxlIZ2bfShj8AQ40TUtlzAbI7t6RwPqmxs=;
	b=RGaGPt6QqLQFIL0DxWor4bCG7Y+R+I/JMPbDbpYJzXoksTNl6ia4q8Omwd20Lgh18VLB
	 w+thiyTfHRzo1ASJLTRrdsORoko8zZQZOvwIXayBTi9c/Vv9youj0Cf5l5WistA/1ZW0+
	 4hzoXH/9BWE/GSffIKX2ovwgvToxbaaPnWHX0fzEM5J1V+hfyX+9f/QCRT3azjZfME6PK
	 FL1PtlLpjFtSOe6QQFbzoUcsK7tswR9tE6BOXdpGztZtLs/zL3eXlToY1o+XFr9cP4YiZ
	 A9rRwC+aGm7UqjD1a6E3c3IWx3LZLkxMqLncaSqrfKfS7eWOGc8TRfeu4/ur2X8V/EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUIUyuhS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAD260A3834;
	Thu, 10 Dec 2026 11:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUIUyuhS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796901987;
	b=IxQelffp5CtFWPF1/k03Lb29SA1MKfTfVqCvcrBTRXZbnrsx3AdK3qOdM3m/HYV+IpRb
	 eJHTfMKX0+JCqg8fUyg697FwmMb/sqL2gVA+aYv+F3nWnCJYus7GgiVYiSK2nuThtxCM8
	 F4G97DaHHM2wlyMjN/IasJw5B3w6LPbKcGniF3Fho7AdEmuseE13bTiMd+imhQiDMEhIE
	 xAQrh/+bSgCngWyuY4Mfz5fOylnAQdl2XgIGOMxCxjzWbRU4eqkZ4CtkSjDQJ/Ar6gV+4
	 GUk4JUKcR4DfE8DcWwgPFAwlzTtH1UPQFl87IEkFWyliyWAxfPPoqTkfWKpZpxdqxTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901987;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2wPHBK6WtIxlIZ2bfShj8AQ40TUtlzAbI7t6RwPqmxs=;
	b=CiOrBoC6jGa+QDrCZ8yPnbXsJurvoCyq7+HbdCdEEQ1CnzM1agL0PevoxzOOgmeqPqJ1
	 IhX6Y0BIkL01emf3OGp5ZFK2zC6DxReQcB3aomndrCAMlG/3X23YXEREMcAquYIxV23JR
	 H+6VKgt/LI/1BOcJuuTqR4cSm5792J+ncH98T1kk5lCTwb1rKxrR4YmHmzKwlYcqKy1rc
	 CV0coYMhcP5X21koF6JA7Xg+hvqsPNrOr9GKtBmJJYoNKqDNPqPMUci7mbIpo/qyvetaa
	 trQ4uVR9ZztOt9OTSUyiwz5ECp0N7buawldn2fIwmY6R0P2WvBf2aaGV+MOkrDzQBDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 858F21F00A1B;
	Thu, 10 Dec 2026 11:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901987;
	bh=2wPHBK6WtIxlIZ2bfShj8AQ40TUtlzAbI7t6RwPqmxs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZUIUyuhSWnqWiJhW3T0mVoEPCyb532Gz6oc7/YFgUfURJrDtnaYt4P0X+P0Prn9pv
	 frrW2w9spBvOXJFkxQAFUHSTRNrAt6sPOP4mjItPQC15Xwyj4GF89QSbsHCW/7ROZj
	 6wOiva8Lr/tIYo3fFJEQLJwsxiVjBfMAuXmcyJm1fm1J3d5+C08m6KcySU69l3bvTb
	 Jo9JVKOu1z+fZYuq0V7a+MJXqIapUFvBndFckzoqJM1Lh4JgLhFuKU9V3EZm4iILfw
	 BQ8BVbQsLvS1D0KYaBC1h+uzMQpHyhWr6BAh6A4PsOCAUfvjBY1Ekdp2QLN3/jRhIo
	 bC17Gd2jR5Mjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DABC151F92;
	Thu, 10 Dec 2026 11:26:16 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Thu, 10 Dec 2026 19:25:44 +0800
Subject: [PATCH RFT v4 09/14] clk: meson: g12a: Model the PLL pre-divider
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
Message-Id: <20261210-meson_refactor_n-v4-9-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
In-Reply-To: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>
Cc: Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796901972; l=16871;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=WNDUsZJDhD7nOM/CFW8ASSDP/6+rMsYkBevTfhGcXaQ=;
 b=hLuckzbFjstScswE0p6sXDPHuRfkYT3LQ/ATuZ8MEBDHFLyl7WM9LUsu4l/QkidTDPgcIoHYQ
 /3mKImATZLtA44TqWAIu0V/klMVFsBdx1si5CguLXW+bKcMA/HW5Si2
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
 drivers/clk/meson/g12a.c | 256 ++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 198 insertions(+), 58 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index beed610e4a82..7aefbb724751 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -137,6 +137,24 @@
 #define HHI_SYS1_PLL_CNTL5		0x394
 #define HHI_SYS1_PLL_CNTL6		0x398
 
+static struct clk_regmap g12a_fixed_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HHI_FIX_PLL_CNTL0,
+		.shift	= 10,
+		.width	= 5,
+		/* Fixed PLL pre-divider: divide by 1, 24 MHz input, 2 GHz PLL */
+		.flags	= CLK_DIVIDER_ONE_BASED,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "fixed_prediv",
+		.ops = &clk_regmap_divider_ro_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "xtal",
+		},
+		.num_parents = 1,
+	},
+};
+
 static struct clk_regmap g12a_fixed_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -149,11 +167,6 @@ static struct clk_regmap g12a_fixed_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = HHI_FIX_PLL_CNTL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.frac = {
 			.reg_off = HHI_FIX_PLL_CNTL1,
 			.shift   = 0,
@@ -173,8 +186,8 @@ static struct clk_regmap g12a_fixed_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "fixed_pll_dco",
 		.ops = &meson_clk_pll_ro_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "xtal",
+		.parent_hws = (const struct clk_hw *[]) {
+			&g12a_fixed_prediv.hw
 		},
 		.num_parents = 1,
 	},
@@ -201,6 +214,30 @@ static struct clk_regmap g12a_fixed_pll = {
 	},
 };
 
+/* Force the pre-divider at 1 to minimize PLL jitter */
+static const struct clk_div_table g12a_pll_prediv_div_table[] = {
+	{ .val = 1, .div = 1 },
+	{ /* sentinel */ }
+};
+
+static struct clk_regmap g12a_sys_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HHI_SYS_PLL_CNTL0,
+		.shift	= 10,
+		.width	= 5,
+		.table	= g12a_pll_prediv_div_table,
+		.flags	= CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "sys_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "xtal",
+		},
+		.num_parents = 1,
+	},
+};
+
 static const struct pll_mult_range g12a_sys_pll_mult_range = {
 	.min = 128,
 	.max = 250,
@@ -218,11 +255,6 @@ static struct clk_regmap g12a_sys_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = HHI_SYS_PLL_CNTL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = HHI_SYS_PLL_CNTL0,
 			.shift   = 31,
@@ -238,12 +270,12 @@ static struct clk_regmap g12a_sys_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "sys_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "xtal",
+		.parent_hws = (const struct clk_hw *[]) {
+			&g12a_sys_prediv.hw
 		},
 		.num_parents = 1,
 		/* This clock feeds the CPU, avoid disabling it */
-		.flags = CLK_IS_CRITICAL,
+		.flags = CLK_SET_RATE_PARENT | CLK_IS_CRITICAL,
 	},
 };
 
@@ -265,6 +297,24 @@ static struct clk_regmap g12a_sys_pll = {
 	},
 };
 
+static struct clk_regmap g12b_sys1_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HHI_SYS1_PLL_CNTL0,
+		.shift	= 10,
+		.width	= 5,
+		.table	= g12a_pll_prediv_div_table,
+		.flags	= CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "sys1_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "xtal",
+		},
+		.num_parents = 1,
+	},
+};
+
 static struct clk_regmap g12b_sys1_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -277,11 +327,6 @@ static struct clk_regmap g12b_sys1_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = HHI_SYS1_PLL_CNTL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = HHI_SYS1_PLL_CNTL0,
 			.shift   = 31,
@@ -297,12 +342,12 @@ static struct clk_regmap g12b_sys1_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "sys1_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "xtal",
+		.parent_hws = (const struct clk_hw *[]) {
+			&g12b_sys1_prediv.hw
 		},
 		.num_parents = 1,
 		/* This clock feeds the CPU, avoid disabling it */
-		.flags = CLK_IS_CRITICAL,
+		.flags = CLK_SET_RATE_PARENT | CLK_IS_CRITICAL,
 	},
 };
 
@@ -386,6 +431,24 @@ static struct clk_fixed_factor g12b_sys1_pll_div16 = {
 	},
 };
 
+static struct clk_regmap g12a_gp0_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HHI_GP0_PLL_CNTL0,
+		.shift	= 10,
+		.width	= 5,
+		.table	= g12a_pll_prediv_div_table,
+		.flags	= CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "gp0_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "xtal",
+		},
+		.num_parents = 1,
+	},
+};
+
 static const struct pll_mult_range g12a_gp0_pll_mult_range = {
 	.min = 125,
 	.max = 255,
@@ -415,11 +478,6 @@ static struct clk_regmap g12a_gp0_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = HHI_GP0_PLL_CNTL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.frac = {
 			.reg_off = HHI_GP0_PLL_CNTL1,
 			.shift   = 0,
@@ -442,10 +500,11 @@ static struct clk_regmap g12a_gp0_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "gp0_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "xtal",
+		.parent_hws = (const struct clk_hw *[]) {
+			&g12a_gp0_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -468,6 +527,27 @@ static struct clk_regmap g12a_gp0_pll = {
 	},
 };
 
+static struct clk_regmap sm1_gp1_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HHI_GP1_PLL_CNTL0,
+		.shift	= 10,
+		.width	= 5,
+		/*
+		 * The pre-divider: divide by 1, 24 MHz input.
+		 * The same applies to below.
+		 */
+		.flags	= CLK_DIVIDER_ONE_BASED,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "gp1_prediv",
+		.ops = &clk_regmap_divider_ro_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "xtal",
+		},
+		.num_parents = 1,
+	},
+};
+
 static struct clk_regmap sm1_gp1_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -480,11 +560,6 @@ static struct clk_regmap sm1_gp1_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = HHI_GP1_PLL_CNTL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.frac = {
 			.reg_off = HHI_GP1_PLL_CNTL1,
 			.shift   = 0,
@@ -504,8 +579,8 @@ static struct clk_regmap sm1_gp1_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "gp1_pll_dco",
 		.ops = &meson_clk_pll_ro_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "xtal",
+		.parent_hws = (const struct clk_hw *[]) {
+			&sm1_gp1_prediv.hw
 		},
 		.num_parents = 1,
 		/* This clock feeds the DSU, avoid disabling it */
@@ -531,6 +606,24 @@ static struct clk_regmap sm1_gp1_pll = {
 	},
 };
 
+static struct clk_regmap g12a_hifi_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HHI_HIFI_PLL_CNTL0,
+		.shift	= 10,
+		.width	= 5,
+		.table	= g12a_pll_prediv_div_table,
+		.flags	= CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "hifi_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "xtal",
+		},
+		.num_parents = 1,
+	},
+};
+
 /*
  * Internal hifi pll emulation configuration parameters
  */
@@ -555,11 +648,6 @@ static struct clk_regmap g12a_hifi_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = HHI_HIFI_PLL_CNTL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.frac = {
 			.reg_off = HHI_HIFI_PLL_CNTL1,
 			.shift   = 0,
@@ -583,10 +671,11 @@ static struct clk_regmap g12a_hifi_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "hifi_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "xtal",
+		.parent_hws = (const struct clk_hw *[]) {
+			&g12a_hifi_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -609,6 +698,24 @@ static struct clk_regmap g12a_hifi_pll = {
 	},
 };
 
+static struct clk_regmap g12a_pcie_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HHI_PCIE_PLL_CNTL0,
+		.shift	= 10,
+		.width	= 5,
+		.table	= g12a_pll_prediv_div_table,
+		.flags	= CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "pcie_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "xtal",
+		},
+		.num_parents = 1,
+	},
+};
+
 /*
  * The Meson G12A PCIE PLL is fined tuned to deliver a very precise
  * 100MHz reference clock for the PCIe Analog PHY, and thus requires
@@ -647,11 +754,6 @@ static struct clk_regmap g12a_pcie_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = HHI_PCIE_PLL_CNTL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.frac = {
 			.reg_off = HHI_PCIE_PLL_CNTL1,
 			.shift   = 0,
@@ -674,10 +776,11 @@ static struct clk_regmap g12a_pcie_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "pcie_pll_dco",
 		.ops = &meson_clk_pcie_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "xtal",
+		.parent_hws = (const struct clk_hw *[]) {
+			&g12a_pcie_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -729,6 +832,28 @@ static struct clk_fixed_factor g12a_pcie_pll = {
 	},
 };
 
+static struct clk_regmap g12a_hdmi_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HHI_HDMI_PLL_CNTL0,
+		.shift	= 10,
+		.width	= 5,
+		.flags	= CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "hdmi_prediv",
+		.ops = &clk_regmap_divider_ro_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "xtal",
+		},
+		.num_parents = 1,
+		/*
+		 * Display directly handle hdmi pll registers ATM, we need
+		 * NOCACHE to keep our view of the clock as accurate as possible
+		 */
+		.flags = CLK_GET_RATE_NOCACHE,
+	},
+};
+
 static struct clk_regmap g12a_hdmi_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -741,11 +866,6 @@ static struct clk_regmap g12a_hdmi_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = HHI_HDMI_PLL_CNTL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.frac = {
 			.reg_off = HHI_HDMI_PLL_CNTL1,
 			.shift   = 0,
@@ -765,8 +885,8 @@ static struct clk_regmap g12a_hdmi_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
 		.ops = &meson_clk_pll_ro_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "xtal",
+		.parent_hws = (const struct clk_hw *[]) {
+			&g12a_hdmi_prediv.hw
 		},
 		.num_parents = 1,
 		/*
@@ -4594,9 +4714,13 @@ static struct clk_hw *g12a_hw_clks[] = {
 	[CLKID_VCLK2_VENCLMMC]		= &g12a_vclk2_venclmmc.hw,
 	[CLKID_VCLK2_VENCL]		= &g12a_vclk2_vencl.hw,
 	[CLKID_VCLK2_OTHER1]		= &g12a_vclk2_other1.hw,
+	[CLKID_FIXED_PREDIV]		= &g12a_fixed_prediv.hw,
 	[CLKID_FIXED_PLL_DCO]		= &g12a_fixed_pll_dco.hw,
+	[CLKID_SYS_PREDIV]		= &g12a_sys_prediv.hw,
 	[CLKID_SYS_PLL_DCO]		= &g12a_sys_pll_dco.hw,
+	[CLKID_GP0_PREDIV]		= &g12a_gp0_prediv.hw,
 	[CLKID_GP0_PLL_DCO]		= &g12a_gp0_pll_dco.hw,
+	[CLKID_HIFI_PREDIV]		= &g12a_hifi_prediv.hw,
 	[CLKID_HIFI_PLL_DCO]		= &g12a_hifi_pll_dco.hw,
 	[CLKID_DMA]			= &g12a_dma.hw,
 	[CLKID_EFUSE]			= &g12a_efuse.hw,
@@ -4619,6 +4743,7 @@ static struct clk_hw *g12a_hw_clks[] = {
 	[CLKID_VAPB_1]			= &g12a_vapb_1.hw,
 	[CLKID_VAPB_SEL]		= &g12a_vapb_sel.hw,
 	[CLKID_VAPB]			= &g12a_vapb.hw,
+	[CLKID_HDMI_PREDIV]		= &g12a_hdmi_prediv.hw,
 	[CLKID_HDMI_PLL_DCO]		= &g12a_hdmi_pll_dco.hw,
 	[CLKID_HDMI_PLL_OD]		= &g12a_hdmi_pll_od.hw,
 	[CLKID_HDMI_PLL_OD2]		= &g12a_hdmi_pll_od2.hw,
@@ -4694,6 +4819,7 @@ static struct clk_hw *g12a_hw_clks[] = {
 	[CLKID_CPU_CLK_AXI]		= &g12a_cpu_clk_axi.hw,
 	[CLKID_CPU_CLK_TRACE_DIV]	= &g12a_cpu_clk_trace_div.hw,
 	[CLKID_CPU_CLK_TRACE]		= &g12a_cpu_clk_trace.hw,
+	[CLKID_PCIE_PREDIV]		= &g12a_pcie_prediv.hw,
 	[CLKID_PCIE_PLL_DCO]		= &g12a_pcie_pll_dco.hw,
 	[CLKID_PCIE_PLL_DCO_DIV2]	= &g12a_pcie_pll_dco_div2.hw,
 	[CLKID_PCIE_PLL_OD]		= &g12a_pcie_pll_od.hw,
@@ -4821,9 +4947,13 @@ static struct clk_hw *g12b_hw_clks[] = {
 	[CLKID_VCLK2_VENCLMMC]		= &g12a_vclk2_venclmmc.hw,
 	[CLKID_VCLK2_VENCL]		= &g12a_vclk2_vencl.hw,
 	[CLKID_VCLK2_OTHER1]		= &g12a_vclk2_other1.hw,
+	[CLKID_FIXED_PREDIV]		= &g12a_fixed_prediv.hw,
 	[CLKID_FIXED_PLL_DCO]		= &g12a_fixed_pll_dco.hw,
+	[CLKID_SYS_PREDIV]		= &g12a_sys_prediv.hw,
 	[CLKID_SYS_PLL_DCO]		= &g12a_sys_pll_dco.hw,
+	[CLKID_GP0_PREDIV]		= &g12a_gp0_prediv.hw,
 	[CLKID_GP0_PLL_DCO]		= &g12a_gp0_pll_dco.hw,
+	[CLKID_HIFI_PREDIV]		= &g12a_hifi_prediv.hw,
 	[CLKID_HIFI_PLL_DCO]		= &g12a_hifi_pll_dco.hw,
 	[CLKID_DMA]			= &g12a_dma.hw,
 	[CLKID_EFUSE]			= &g12a_efuse.hw,
@@ -4846,6 +4976,7 @@ static struct clk_hw *g12b_hw_clks[] = {
 	[CLKID_VAPB_1]			= &g12a_vapb_1.hw,
 	[CLKID_VAPB_SEL]		= &g12a_vapb_sel.hw,
 	[CLKID_VAPB]			= &g12a_vapb.hw,
+	[CLKID_HDMI_PREDIV]		= &g12a_hdmi_prediv.hw,
 	[CLKID_HDMI_PLL_DCO]		= &g12a_hdmi_pll_dco.hw,
 	[CLKID_HDMI_PLL_OD]		= &g12a_hdmi_pll_od.hw,
 	[CLKID_HDMI_PLL_OD2]		= &g12a_hdmi_pll_od2.hw,
@@ -4921,6 +5052,7 @@ static struct clk_hw *g12b_hw_clks[] = {
 	[CLKID_CPU_CLK_AXI]		= &g12a_cpu_clk_axi.hw,
 	[CLKID_CPU_CLK_TRACE_DIV]	= &g12a_cpu_clk_trace_div.hw,
 	[CLKID_CPU_CLK_TRACE]		= &g12a_cpu_clk_trace.hw,
+	[CLKID_PCIE_PREDIV]		= &g12a_pcie_prediv.hw,
 	[CLKID_PCIE_PLL_DCO]		= &g12a_pcie_pll_dco.hw,
 	[CLKID_PCIE_PLL_DCO_DIV2]	= &g12a_pcie_pll_dco_div2.hw,
 	[CLKID_PCIE_PLL_OD]		= &g12a_pcie_pll_od.hw,
@@ -4936,6 +5068,7 @@ static struct clk_hw *g12b_hw_clks[] = {
 	[CLKID_VDEC_HEVCF]		= &g12a_vdec_hevcf.hw,
 	[CLKID_TS_DIV]			= &g12a_ts_div.hw,
 	[CLKID_TS]			= &g12a_ts.hw,
+	[CLKID_SYS1_PREDIV]		= &g12b_sys1_prediv.hw,
 	[CLKID_SYS1_PLL_DCO]		= &g12b_sys1_pll_dco.hw,
 	[CLKID_SYS1_PLL]		= &g12b_sys1_pll.hw,
 	[CLKID_SYS1_PLL_DIV16_EN]	= &g12b_sys1_pll_div16_en.hw,
@@ -5089,9 +5222,13 @@ static struct clk_hw *sm1_hw_clks[] = {
 	[CLKID_VCLK2_VENCLMMC]		= &g12a_vclk2_venclmmc.hw,
 	[CLKID_VCLK2_VENCL]		= &g12a_vclk2_vencl.hw,
 	[CLKID_VCLK2_OTHER1]		= &g12a_vclk2_other1.hw,
+	[CLKID_FIXED_PREDIV]		= &g12a_fixed_prediv.hw,
 	[CLKID_FIXED_PLL_DCO]		= &g12a_fixed_pll_dco.hw,
+	[CLKID_SYS_PREDIV]		= &g12a_sys_prediv.hw,
 	[CLKID_SYS_PLL_DCO]		= &g12a_sys_pll_dco.hw,
+	[CLKID_GP0_PREDIV]		= &g12a_gp0_prediv.hw,
 	[CLKID_GP0_PLL_DCO]		= &g12a_gp0_pll_dco.hw,
+	[CLKID_HIFI_PREDIV]		= &g12a_hifi_prediv.hw,
 	[CLKID_HIFI_PLL_DCO]		= &g12a_hifi_pll_dco.hw,
 	[CLKID_DMA]			= &g12a_dma.hw,
 	[CLKID_EFUSE]			= &g12a_efuse.hw,
@@ -5114,6 +5251,7 @@ static struct clk_hw *sm1_hw_clks[] = {
 	[CLKID_VAPB_1]			= &g12a_vapb_1.hw,
 	[CLKID_VAPB_SEL]		= &g12a_vapb_sel.hw,
 	[CLKID_VAPB]			= &g12a_vapb.hw,
+	[CLKID_HDMI_PREDIV]		= &g12a_hdmi_prediv.hw,
 	[CLKID_HDMI_PLL_DCO]		= &g12a_hdmi_pll_dco.hw,
 	[CLKID_HDMI_PLL_OD]		= &g12a_hdmi_pll_od.hw,
 	[CLKID_HDMI_PLL_OD2]		= &g12a_hdmi_pll_od2.hw,
@@ -5189,6 +5327,7 @@ static struct clk_hw *sm1_hw_clks[] = {
 	[CLKID_CPU_CLK_AXI]		= &g12a_cpu_clk_axi.hw,
 	[CLKID_CPU_CLK_TRACE_DIV]	= &g12a_cpu_clk_trace_div.hw,
 	[CLKID_CPU_CLK_TRACE]		= &g12a_cpu_clk_trace.hw,
+	[CLKID_PCIE_PREDIV]		= &g12a_pcie_prediv.hw,
 	[CLKID_PCIE_PLL_DCO]		= &g12a_pcie_pll_dco.hw,
 	[CLKID_PCIE_PLL_DCO_DIV2]	= &g12a_pcie_pll_dco_div2.hw,
 	[CLKID_PCIE_PLL_OD]		= &g12a_pcie_pll_od.hw,
@@ -5205,6 +5344,7 @@ static struct clk_hw *sm1_hw_clks[] = {
 	[CLKID_TS_DIV]			= &g12a_ts_div.hw,
 	[CLKID_TS]			= &g12a_ts.hw,
 	[CLKID_GP1_PLL_DCO]		= &sm1_gp1_pll_dco.hw,
+	[CLKID_GP1_PREDIV]		= &sm1_gp1_prediv.hw,
 	[CLKID_GP1_PLL]			= &sm1_gp1_pll.hw,
 	[CLKID_DSU_CLK_DYN0_SEL]	= &sm1_dsu_clk_dyn0_sel.hw,
 	[CLKID_DSU_CLK_DYN0_DIV]	= &sm1_dsu_clk_dyn0_div.hw,

-- 
2.47.1



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901984;
	b=sghajvjiTEVgWzAqJdoq6G6cpz1FdqVCLbQPQ5hrXwon9zZsmA8AgS30XQRkTdk4bSM3
	 omREP5YJJbu86qVieYqjew8kW5XL1iQitTgKslLIo7cQiWVKUoDElDbAz0kDiyBfmFeDn
	 PCrdQUcKQWDhOfuoIAizP92NMRP9GQgvLuY/+TGGYLvKKM+sud8vzYM+qnhMzLZgdGjDF
	 1S7KKUzge7zO+MiTg4ECVNx3EZW8rCxNDwcP7Zz4MNnWM3Rww2Kc5GjbVrqY9NQmkNFq7
	 kVFFxpujMC3MCuH75V5MkxgV2POWeG6ir5U28dTvzhDP9qe4dnF09SygXjsXMDpwfXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901984;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FtNaUolDtxqoZmYDLztAMk38zC+t615vy/+VS/IvEtk=;
	b=k76eDNdgDdmkv9dzrtkotdavVrxLkTnUTC/Sh+AoWBkt5yyoiO/J1h00i6c6TAufxqOj
	 l7CzMkQHMW2Gk3WqkGNuns22EOysEmGc+b9XrFQXTzHykRArCwrWXw7MBWIeY7QTYyQBY
	 F5czg0gyAhbKzieV0dzb+Md9W1hmlupF6WhiA/kCnJGb1KtsZJSKNMWppJjySQxBXc6Q8
	 fLFlslSRaYNQTSawWTiW56sCLZoyeVwQlChlXoWXEiRh3vRjv5YKqyWWi7s0GCTIOgGez
	 ydVPuVO/3q6pmL1OdfYuREp7B4qxF7E3TU+9oA+cRQW6bq6GDmrMAMrszWwAGk5RVfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJ9ZEgy8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405B360A260A;
	Thu, 10 Dec 2026 11:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJ9ZEgy8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796901984;
	b=evOb0GhNbml9QgQWNXESqnIigttLrGxjWQ24kNZsqPYUdkNMOq6I8J36Y6RpRjt2Rh/Z
	 B3gDAzIVps2ToJFi/aL7t9ZoVhWRmahwbn+16lsVgLxg0kKiDvwYH/vbtKoiYk4q+yrmS
	 cu/Ha2sgH2yBueaM1o0Q+qYUqIGx2yBv6BG1O56STWfP1Qc9QyPhzwJhHV2bLmM89IXkJ
	 cBNtYezpd6WqQ3Hyc1TDZN5nI+bDkv2y4pLi+LWspYlMydwsmMnmXPvTNZ7Fdfzvse9Jo
	 j++vunlhu9K6GA+IORxKpzsBqJQF7IhS2bGXm5NG5mXihG1pLmlrZN9UMzBykf+AnXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901984;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FtNaUolDtxqoZmYDLztAMk38zC+t615vy/+VS/IvEtk=;
	b=1DW9aF6k6kkMvtPuELnMom+RWcaiRR3kYVW1/kfQ6lbTQU8jJPbV80XSQ/C8kyukbI1S
	 m3XsDWXarEb3s2WDOgoZrwTxii+EGe+k7in8rcUPjOSzkeTSh+hjTBJmM/mw9hVqOpmt/
	 x2BYrPaWi0n/9SO1UeoLTjgRxfDvFVY5LbaGXyWxsBIv4IjZvoPUwD0fiVY6GFD16SL94
	 LLKRJuGwGkvu5QYXfbzjhH6vKH2OJbY1mKeG0zAPri5/OsmYUIw1DvT08QKYbtgPP8ptJ
	 rPP50tkKrihxx+SsrGNmpqdqxFxIco+3MEznJSNXawZOr7c00AkIawNvG0Fxez7x8RA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E54221F00A07;
	Thu, 10 Dec 2026 11:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901983;
	bh=FtNaUolDtxqoZmYDLztAMk38zC+t615vy/+VS/IvEtk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gJ9ZEgy8abH14IAc4p8Y7mELsYSfGBYrKpuvZvD0QXcbGVrLRXWk5NCyIzz0mMvQk
	 jdHaKc7ZYSoXShj44Nm0eprV90dJM6jQyfan02ceQsSiTigWdBaWy9iIB9WS0l0Yf3
	 dd2bt/GGKLw1m3BvOUFrhjL01NgpAqq0/8V5FXA6ffgCCS8aBpbFjd4R+mm/HmCTj1
	 3BafgRpTP6zHXHuGIVGOhoN/mpHOoBGcwb4lVYabFmjK5cMjdLsBgmyWK4lfgiIpRA
	 7hgv4EECbyTZ5DCYfuuBQrDNQgVtcgTaZIMV/MyY1pQX9Ec8g+ICxUIWEtYgPK95E8
	 uq2osbz3qqIQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79C7051F8B;
	Thu, 10 Dec 2026 11:26:16 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Thu, 10 Dec 2026 19:25:42 +0800
Subject: [PATCH RFT v4 07/14] clk: meson: c3: Model the PLL pre-divider as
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
Message-Id: <20261210-meson_refactor_n-v4-7-c9c808b4a7ad@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796901972; l=5570;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=0BhekUwQLdpCN6Urb3pYjCxjO+ETcLfYIso1kY6SnPQ=;
 b=jT53kck/fA8VvvOuBy8QWDijo+4B8oNKIlOnfNTKoSbL+s7vaDIx7ggBIKLnnkg29VAogCNoW
 B7bCZcIgsH/Cdx8W9HJV+4xl5dQjovxuPLU9ioo0l2sgOJ/SaJwC0d2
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

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/meson/c3-pll.c | 93 +++++++++++++++++++++++++++++++++++-----------
 1 file changed, 72 insertions(+), 21 deletions(-)

diff --git a/drivers/clk/meson/c3-pll.c b/drivers/clk/meson/c3-pll.c
index dd047d17488c..d1f53f1c7c98 100644
--- a/drivers/clk/meson/c3-pll.c
+++ b/drivers/clk/meson/c3-pll.c
@@ -230,6 +230,30 @@ static struct clk_regmap c3_fclk_div7 = {
 	},
 };
 
+/* Force the pre-divider at 1 to minimize PLL jitter */
+static const struct clk_div_table c3_pll_prediv_div_table[] = {
+	{ .val = 1, .div = 1 },
+	{ /* sentinel */ }
+};
+
+static struct clk_regmap c3_gp0_prediv = {
+	.data = &(struct clk_regmap_div_data) {
+		.offset = ANACTRL_GP0PLL_CTRL0,
+		.shift	= 10,
+		.width	= 5,
+		.table	= c3_pll_prediv_div_table,
+		.flags = CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "gp0_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "top",
+		},
+		.num_parents = 1,
+	},
+};
+
 static const struct reg_sequence c3_gp0_pll_init_regs[] = {
 	{ .reg = ANACTRL_GP0PLL_CTRL2,	.def = 0x0 },
 	{ .reg = ANACTRL_GP0PLL_CTRL3,	.def = 0x48681c00 },
@@ -260,11 +284,6 @@ static struct clk_regmap c3_gp0_pll_dco = {
 			.shift   = 0,
 			.width   = 19,
 		},
-		.n = {
-			.reg_off = ANACTRL_GP0PLL_CTRL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = ANACTRL_GP0PLL_CTRL0,
 			.shift   = 31,
@@ -282,10 +301,11 @@ static struct clk_regmap c3_gp0_pll_dco = {
 	.hw.init = &(struct clk_init_data) {
 		.name = "gp0_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "top",
+		.parent_hws = (const struct clk_hw *[]) {
+			&c3_gp0_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -318,6 +338,24 @@ static struct clk_regmap c3_gp0_pll = {
 	},
 };
 
+static struct clk_regmap c3_hifi_prediv = {
+	.data = &(struct clk_regmap_div_data) {
+		.offset = ANACTRL_HIFIPLL_CTRL0,
+		.shift = 10,
+		.width = 5,
+		.table = c3_pll_prediv_div_table,
+		.flags = CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "hifi_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "top",
+		},
+		.num_parents = 1,
+	},
+};
+
 static const struct reg_sequence c3_hifi_pll_init_regs[] = {
 	{ .reg = ANACTRL_HIFIPLL_CTRL2,	.def = 0x0 },
 	{ .reg = ANACTRL_HIFIPLL_CTRL3,	.def = 0x6a285c00 },
@@ -343,11 +381,6 @@ static struct clk_regmap c3_hifi_pll_dco = {
 			.shift   = 0,
 			.width   = 19,
 		},
-		.n = {
-			.reg_off = ANACTRL_HIFIPLL_CTRL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = ANACTRL_HIFIPLL_CTRL0,
 			.shift   = 31,
@@ -366,10 +399,11 @@ static struct clk_regmap c3_hifi_pll_dco = {
 	.hw.init = &(struct clk_init_data) {
 		.name = "hifi_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "top",
+		.parent_hws = (const struct clk_hw *[]) {
+			&c3_hifi_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -391,6 +425,24 @@ static struct clk_regmap c3_hifi_pll = {
 	},
 };
 
+static struct clk_regmap c3_mclk_prediv = {
+	.data = &(struct clk_regmap_div_data) {
+		.offset = ANACTRL_MPLL_CTRL0,
+		.shift = 16,
+		.width = 5,
+		.table = c3_pll_prediv_div_table,
+		.flags = CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "mclk_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "mclk",
+		},
+		.num_parents = 1,
+	},
+};
+
 static const struct reg_sequence c3_mclk_pll_init_regs[] = {
 	{ .reg = ANACTRL_MPLL_CTRL1,	.def = 0x1420500f },
 	{ .reg = ANACTRL_MPLL_CTRL2,	.def = 0x00023041 },
@@ -415,11 +467,6 @@ static struct clk_regmap c3_mclk_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = ANACTRL_MPLL_CTRL0,
-			.shift   = 16,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = ANACTRL_MPLL_CTRL0,
 			.shift   = 31,
@@ -437,10 +484,11 @@ static struct clk_regmap c3_mclk_pll_dco = {
 	.hw.init = &(struct clk_init_data) {
 		.name = "mclk_pll_dco",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "mclk",
+		.parent_hws = (const struct clk_hw *[]) {
+			&c3_mclk_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -636,10 +684,13 @@ static struct clk_hw *c3_pll_hw_clks[] = {
 	[CLKID_FCLK_DIV5]	= &c3_fclk_div5.hw,
 	[CLKID_FCLK_DIV7_DIV]	= &c3_fclk_div7_div.hw,
 	[CLKID_FCLK_DIV7]	= &c3_fclk_div7.hw,
+	[CLKID_GP0_PREDIV]	= &c3_gp0_prediv.hw,
 	[CLKID_GP0_PLL_DCO]	= &c3_gp0_pll_dco.hw,
 	[CLKID_GP0_PLL]		= &c3_gp0_pll.hw,
+	[CLKID_HIFI_PREDIV]	= &c3_hifi_prediv.hw,
 	[CLKID_HIFI_PLL_DCO]	= &c3_hifi_pll_dco.hw,
 	[CLKID_HIFI_PLL]	= &c3_hifi_pll.hw,
+	[CLKID_MCLK_PREDIV]	= &c3_mclk_prediv.hw,
 	[CLKID_MCLK_PLL_DCO]	= &c3_mclk_pll_dco.hw,
 	[CLKID_MCLK_PLL_OD]	= &c3_mclk_pll_od.hw,
 	[CLKID_MCLK_PLL]	= &c3_mclk_pll.hw,

-- 
2.47.1



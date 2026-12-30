Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632980;
	b=x7J2zG0K2hiq/26Wcz4w4mOpUGJV9/P0rGI2WknIpGLjVi7QC0J5vJskNEmPfLo9wrUR
	 ejdHjEuJqzIlDF6FRYPnqKORf5iq4duZODd29FRvcaKVwncpu9sf/e9zuWAS3j/05jbfT
	 I3cXifxkOwLlcwXI+hZM7dQIA1Gdqo40O/FPfT9TtN3+GHOHu2AD89jT1Bz/XGT7Kku4j
	 7B/1KQoXq6mGEsaieWG0bIz7stZZz0cL12xc8kjMnn0anoEUxgHZhDeoaogRXfb1GPpdS
	 gKiRB0bJ3P2z/znVtlWSb7xLws+slYxD0TlyVOZX++ndYzWMxVJ57yQeuHMpT5IAWhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632980;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FtNaUolDtxqoZmYDLztAMk38zC+t615vy/+VS/IvEtk=;
	b=t0V5B6LNt/k+N5dNft7XX7W85AHByPtXFVLOg6vQu/Uy9e5PTa8JwjlylM/TtBuPQ3Xh
	 /rcLJu/Bxv8WOD7bPMxePwF7gpC2B5PHHtQ+xunqqk5Xr/fWI3av5z1ELcr87mb/iWus5
	 KXEudzIFGAxpwcWRvaGdYFU8wp7Y4vrOpJSqRKxmC6nuuK5dTUd/C9b/ahhWIbbXz6edu
	 j8aaAZvMQ2QPrCGk8cyWvTk9p6DXv+KWc5zrYYIvnZCvIe6ckihHrH4X6jAuEtftaA3fk
	 umaQW7ryZ25nPOLaQfDdyDPW9DqrB3WjupOlEQXT6FfdgpK1YEjFPPUljjZdY6NaaLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8xRipdV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69F9606A6AB;
	Wed, 30 Dec 2026 12:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8xRipdV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798632979;
	b=PPOYHcOQIV0RqZIMQRzCLdC/McfCrUMwx8vG3+lZhYUkQV9XG/e6DK+2PpQPOur0Tgw4
	 X6/8nTcm1jREMHCtNmiUbce/354ExEJvdGCQeg64HqFzyu0zWwdnYwKkMru2vWh8NOFsQ
	 H+uZnlYR6DmwfVrp2Jiaie0w95c2QOBD7/XeFRxBK7rpC5M3/765AJrbIzRckNJxL4pTt
	 iqVhxFCbsYk+xYam2aMXnBrj6VnBukXR5blgMJ/iQweqLasnyrAMS6ykUH819f25DfjlL
	 /wRgbX20C5opDJ2Tqjbv289uFCe/2yHyDR8sM49m5b6QX2RWerFi3hjS5CX7zPGNMzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798632979;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FtNaUolDtxqoZmYDLztAMk38zC+t615vy/+VS/IvEtk=;
	b=F18l20QFNvuPUYBqd9VYNK+FRbfEP6mZxmisfeBYTvKQvxfshmPpRe3EO1LGkietsjWg
	 cC6SeNTlVAxYW0pS4n6+xCkqkOqBc3/h8nRLidEZA0bG+GZ/eLfpw9DLTaullY3H7eqEh
	 vh6PKRYwmr2ioiS7EOjNdxUNlMLmZchKmN4ycyEmZFiBQPb/FHZYaAoWcYbCUuhY1E2A2
	 Ra9J/0onP/lGdxkR+yxH/TzVnFetbu/hY/Mn5PRTmPUMn8QP7C/EFBB4Y1H4508oaYc0E
	 yCd0kAqRrzGb06PtqWApzHxQ9RUJBtiKEORxOV+oggxw4AlJdqCoXQ5d1Ys8LVWQ3kw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFF3B1F000DE;
	Wed, 30 Dec 2026 12:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632979;
	bh=FtNaUolDtxqoZmYDLztAMk38zC+t615vy/+VS/IvEtk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z8xRipdVAXm/aooG4z1UsO7R9TrKp18sgKAxkhBouRuzc+MZqJ45fq+IRQHnVM/QB
	 N8PO1aIuhhy8pi1Jxy7sC+k/jEh/6YhfUvPLEoQrHr++pC4wWFiFAxwFqXqxohwpvT
	 yWwi77uA8aLbqMlRHQn589ntPx+Ew1BrD+ZpaT3a6wyla0HOMXrhBruQb8/pgFnii8
	 vjJNYd02KqDtRIvMuhegWdiR7T1QVNSbGeiSI6zaWIlaa8Ro7bN4zUH0ULAGIqZ5jw
	 XpK8dmpKM9MdCgotAINSZtqoUJtsfJMiIwZk1SRfv8jPYy5NXi5kFTazMsf2y7ll+P
	 c+of5jbGH3GnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 682C958B06;
	Wed, 30 Dec 2026 12:16:08 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Wed, 30 Dec 2026 20:15:48 +0800
Subject: [PATCH RFT v5 09/16] clk: meson: c3: Model the PLL pre-divider as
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
Message-Id: <20261230-meson_refactor_n-v5-9-d2400c9284d9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798632963; l=5570;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=0BhekUwQLdpCN6Urb3pYjCxjO+ETcLfYIso1kY6SnPQ=;
 b=nQg7pfOhiH+Xsm60+sAc9d+4mugbNQuPrc7HsHJJCEASb+C+/k3FJ55ZQwXeAPtionlKjVBZP
 s3Db9N5fJ4nBE0FB29X/Oe8AHBkz6JQEzS7biuC2wVBQGCbw8JnhwY4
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



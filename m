Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632973;
	b=Rxjt8C3jJIrCXNHsOv0mI+zj4p8FHRF00taJBGKd8fmj8lQ8dnhGRdbwm74iPLdyv9vh
	 Ao5mp+GVS9fsm+eCoesN8mmwfSpNdakHQChO7zDy7djzl1lt/vvWmiYv1Sjtzp/K6MmmQ
	 va8qC/z62r0Yw6xRVwAVBrgQ9K09z4lHrQpdzYsKp5OtlKinu1ECVSLpKhGthlJf63J/B
	 Z5DQDSoTn4gd2CKkBulQWICELIuSun9M7aEdK197dW/tH8vPZUngcbiDCjj6d2UGVrHX5
	 ykDALuGonn8o/RxHxw3+MJk/gnG7Uhq2KNn+EdLoDApWInbSEJwFLC8cN6sUDA5O43w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632973;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WwhkcTqB8qBMWTG7tmlqoP8XmrKCuRvYh06gLGqjx9E=;
	b=WsVjb51it91fwX+Ta+FB7nSeMFGJkQHePVN25ivc39LnW2gypuOSRGWbOjMulNXKVA8M
	 zIjAkTA4QKRDXt/QSTuVvwBI9LwrfzpAL/UAOQqc7E3/PRoGN4ti1b/DOpNxDrkPAKp6Z
	 pC8MYYFG96++eWmGhwKRFiTPsQ2mXYAXtpcXG+lEul20hsFqIravn170AGTsrXFFU0gBK
	 MCukBSrD2+KmMcmRihqd9OYRzprq/1BsY0P661IirKXqw/3MztF+UOP9ZtKSX94tFGw2d
	 UnUpEOkEnmCTNDa1HSUuII4l7OBCtlO2ZsnpuTq1ZTDUw1ARaThJCYoHfK2Y+F3aDHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YuQA5dOB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74AB606A682;
	Wed, 30 Dec 2026 12:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YuQA5dOB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798632972;
	b=Snc7S/VXg4SxBO8Dy3Gz/VbAlMGe/2UZ8UXFPOoN55HKlgpp1bclQ1EcaKoWlzWiygWM
	 ivTT66nQ2Y4eGi25cqn0GhNVS1O7ggGzwAD6++ncEYemTLXpAZ3wGownb+eCJUw52bLgg
	 V80bVZ8/Qpg9+CkDME6MEbRts1PCDWMowdwFpCIYXuVvxWilqLy+Ts7xUhxiBZ4laX7WZ
	 4ogED+I844WjGcuH5OH7OXs4EJJ/GrigaNt1CTCMX+fbRbUjWbjSjHpJpgsElcSP1E424
	 zbteFQ25fua0yMMW9FkXrMYrCn0KcCemecKpKVvmG6PkDCnAiP1K+Ri5/lt0v3ttKZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798632972;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WwhkcTqB8qBMWTG7tmlqoP8XmrKCuRvYh06gLGqjx9E=;
	b=EKDu0mxV+xllvKOz21HokrDzicVQ8CiN5Yk3CsbLx259B9sFLOssbHK43MUlysXwZ8Gm
	 f8ZOluZDenRsR6G0AYFO8kbGcYvUdXIeDyL78QuUfaSxYH8TUiHIuHTlBytO6YQE+jFJy
	 bTbzS0qkM+ThdEpise7iKKGcuNrmtmbeNZe3Sa5+An2dqCub/OBbOimSGH93dLkzOgQRu
	 oX/hDSGAJpa2iKKzqz8XgadLxEHNGxf3usFlcD1nphn+Ps7MKIHF3Rtdt5AfZDiE7PJ09
	 OU5Sk6xvT7LpGMZRxs/g9S/hkW+VI/gXjVUQL7oy7IDMl0/k3oXd9OpGHDGi+ZF7YoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9BFBD1F000E7;
	Wed, 30 Dec 2026 12:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632972;
	bh=WwhkcTqB8qBMWTG7tmlqoP8XmrKCuRvYh06gLGqjx9E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YuQA5dOBywkEEsvoZlxdwglkOa3VAdUUgVkdO5woVpXhEwRw5Z/YSqXrgMlAV0cdd
	 L1G7QNT67azKAm8BTQcSNhedXrtGewg9kHtw/lpRgNZPHAMWB7SoTxTHsW7Xiw2BKo
	 unvOlbgYe4lEvmMqad8KGr36FsnLE5aL7Xr18NtVv8P73U8UUFitmepZ5ol3q3xKco
	 VS849qS+TJaKSbS+wMXU1W4rLAk+yr0a34tvjIq2iJTA5t+5whl8/8skATgSno93KJ
	 SZ0PH34SRtMtIrDpthJD7j6/bniT/GW4Xn4wj06sXEBELxcFJd6Fxzfyz8VJLXTNuZ
	 0736D42d6X5/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 265A258B04;
	Wed, 30 Dec 2026 12:16:08 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Wed, 30 Dec 2026 20:15:47 +0800
Subject: [PATCH RFT v5 08/16] clk: meson: a1: Model the PLL pre-divider as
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
Message-Id: <20261230-meson_refactor_n-v5-8-d2400c9284d9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798632963; l=4036;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=S7fi4mUXl4Jcy0VGVu4hHXZH5u+3Ph9z46eACUOsXxg=;
 b=oFdPqzwJoFtYWOqnwWTicO1TGZAswA/WtjxjJa/hQ436f2vqYAsGZY/Yji2RawfkGd6WhPl//
 cs8r+zCqbOSA0Q9Fp0r/V/BFXm99EPLFznWeG6CqiY84a/fx9v5RWnT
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
 drivers/clk/meson/a1-pll.c | 62 +++++++++++++++++++++++++++++++++++-----------
 1 file changed, 48 insertions(+), 14 deletions(-)

diff --git a/drivers/clk/meson/a1-pll.c b/drivers/clk/meson/a1-pll.c
index 100c4221256e..c78f9760ab00 100644
--- a/drivers/clk/meson/a1-pll.c
+++ b/drivers/clk/meson/a1-pll.c
@@ -25,6 +25,23 @@
 
 #include <dt-bindings/clock/amlogic,a1-pll-clkc.h>
 
+static struct clk_regmap a1_fixed_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = ANACTRL_FIXPLL_CTRL0,
+		.shift  = 10,
+		.width  = 5,
+		.flags  = CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "fixed_prediv",
+		.ops = &clk_regmap_divider_ro_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "fixpll_in",
+		},
+		.num_parents = 1,
+	},
+};
+
 static struct clk_regmap a1_fixed_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -37,11 +54,6 @@ static struct clk_regmap a1_fixed_pll_dco = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = ANACTRL_FIXPLL_CTRL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.frac = {
 			.reg_off = ANACTRL_FIXPLL_CTRL1,
 			.shift   = 0,
@@ -61,8 +73,8 @@ static struct clk_regmap a1_fixed_pll_dco = {
 	.hw.init = &(struct clk_init_data){
 		.name = "fixed_pll_dco",
 		.ops = &meson_clk_pll_ro_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "fixpll_in",
+		.parent_hws = (const struct clk_hw *[]) {
+			&a1_fixed_prediv.hw
 		},
 		.num_parents = 1,
 	},
@@ -83,6 +95,30 @@ static struct clk_regmap a1_fixed_pll = {
 	},
 };
 
+/* Force the pre-divider at 1 to minimize PLL jitter */
+static const struct clk_div_table a1_hifi_pll_prediv_div_table[] = {
+	{ .val = 1, .div = 1 },
+	{ /* sentinel */ }
+};
+
+static struct clk_regmap a1_hifi_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = ANACTRL_HIFIPLL_CTRL0,
+		.shift = 10,
+		.width = 5,
+		.table = a1_hifi_pll_prediv_div_table,
+		.flags = CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "hifi_prediv",
+		.ops = &clk_regmap_divider_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "hifipll_in",
+		},
+		.num_parents = 1,
+	},
+};
+
 static const struct pll_mult_range a1_hifi_pll_range = {
 	.min = 32,
 	.max = 64,
@@ -108,11 +144,6 @@ static struct clk_regmap a1_hifi_pll = {
 			.shift   = 0,
 			.width   = 8,
 		},
-		.n = {
-			.reg_off = ANACTRL_HIFIPLL_CTRL0,
-			.shift   = 10,
-			.width   = 5,
-		},
 		.frac = {
 			.reg_off = ANACTRL_HIFIPLL_CTRL1,
 			.shift   = 0,
@@ -140,10 +171,11 @@ static struct clk_regmap a1_hifi_pll = {
 	.hw.init = &(struct clk_init_data){
 		.name = "hifi_pll",
 		.ops = &meson_clk_pll_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "hifipll_in",
+		.parent_hws = (const struct clk_hw *[]) {
+			&a1_hifi_prediv.hw
 		},
 		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 
@@ -281,6 +313,7 @@ static struct clk_regmap a1_fclk_div7 = {
 
 /* Array of all clocks registered by this provider */
 static struct clk_hw *a1_pll_hw_clks[] = {
+	[CLKID_FIXED_PREDIV]	= &a1_fixed_prediv.hw,
 	[CLKID_FIXED_PLL_DCO]	= &a1_fixed_pll_dco.hw,
 	[CLKID_FIXED_PLL]	= &a1_fixed_pll.hw,
 	[CLKID_FCLK_DIV2_DIV]	= &a1_fclk_div2_div.hw,
@@ -291,6 +324,7 @@ static struct clk_hw *a1_pll_hw_clks[] = {
 	[CLKID_FCLK_DIV3]	= &a1_fclk_div3.hw,
 	[CLKID_FCLK_DIV5]	= &a1_fclk_div5.hw,
 	[CLKID_FCLK_DIV7]	= &a1_fclk_div7.hw,
+	[CLKID_HIFI_PREDIV]	= &a1_hifi_prediv.hw,
 	[CLKID_HIFI_PLL]	= &a1_hifi_pll.hw,
 };
 

-- 
2.47.1



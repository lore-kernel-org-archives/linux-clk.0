Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796115413;
	b=37ppH3AiHeCZGd8o56UYNM9/XOp7cDsrUizJJa7gGX80Qm09WhcQ7dLSulKkSP0iuOIy
	 mzQM+l8th5mPjUCBj8hLWnqW/9XhBT3fHAqqhp+3G6uFO4eND2LkR+54OiXipTkJ2Upr5
	 Eu0OxtwH9A7RaM12HBDf85XqHo+nNWXYbQDZwSrL0Y2woedx8+XKrJ6ue3dXpcOd++ZrP
	 +5rNKRVzn3WWZmg+K5oA+bjFzpykoCrkZuONOYuH4/DHA4EV/5LiklAmLwGHVnHAV7KN4
	 booKfI70cmqu48J1TI00RgE31FOo39/UFOF5BenD03VlJSUCpJR2wZ0ryYDj20CtFTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115413;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6v/V0ClpDFyKvc5p7D+AIVrdHqOj3LJggzQFiXkrzh4=;
	b=Km2TgIdHwwtAwgxPWV1y4+c3up8pTrG6k0FvyML5NIE7uEXN3w++w0D/QhKOnqwYWYbL
	 V+OesPreCyBHljXg1R0uHmSXFZiYPk25544pSDxJWay3hf7nrE6GCkdm7LwCSUPDr4CHA
	 d/oC4p+aNIBduJwdq41HEVQP3IbIV8g59GQrKx9EtlVrJX5U9miw0ZdXWWIvVdSrJ5FOo
	 ZtXbEau70MYigR1KjSMI6lmAkOc5AVFdQ1LqJLdl5gAM2qTo2SXvpiIWRA4h7eCoh173c
	 rH3z7mo4tNAvbZGZw11DHHw8MIeNtuKyQHGYVf/pixnwxFvPUmqtFJfK7C5iHk74ilw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dv1PVDUt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29F5606A327;
	Tue,  1 Dec 2026 08:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dv1PVDUt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796115413;
	b=kpN0hYtuXzv7DkewkPx6N/8bp8VstZNJ3lg3H7mqh3yMRZU+oMtDp7YzvLpeBUA1o89c
	 sL1h/P/okxOiQ8cn+BJ71RtAJCfx8I7GzN2D7cRCAoesDKg/0/8sM8WarTKpXwPpsFUGk
	 GxJoQHotXYmODBalyOfTXSUjZ3uqrnXzkVN1gL1gQJLABfaaH0BACjKeGy4VmCKtmSIh0
	 DCHvRI5+KDS6PLOo13BXyDPVvsQlVO5IocVaYNqPQ4OJOtdrXIX2dvsZ4JWXYkgAxmK7A
	 lhyg7HBsFFtKkY1NMoa1QFpBhE0VW5PEbTsFeaHPlxris0HQd6zKW/N18gLug1HgIXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796115413;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6v/V0ClpDFyKvc5p7D+AIVrdHqOj3LJggzQFiXkrzh4=;
	b=iIJucgw/Gqf+GpjNq3VkSknpRglkSkGKTWLu1D9vRb5CnAUGxL8Gt7yH4WqeBCgayAA6
	 +M1Llix5/q0+U0gKdbxClx2MHcyTFdg7t9+I3B4BiQtsC3J+6KLUzqPqoMkEwyoD/piEv
	 7f8cdNMH7PH47NtFv6mu7O6Bngyq0ujEzWM2Kcv3rgHZjSlhEvKhtq7YejHD3lR5GRqDx
	 7mbXjMYQqIf/EhRCpjNOxmnIkN3nCTGQOXq06OrnQHpPmW4ElQ0Ur9v7IxrMerDt0zRq3
	 Nu1r48tH+pIYjqiIttc3It+vaXT/0CU1enPvbcrnDqeMECtsrEgCzNS9g/jCLEZc0Rg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 109F01F00893;
	Tue,  1 Dec 2026 08:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115413;
	bh=6v/V0ClpDFyKvc5p7D+AIVrdHqOj3LJggzQFiXkrzh4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dv1PVDUtFlVbLPh2JkO4xx8qithgOxPfPt6UyUxLZbP0EWoIr8p4O4MkePTxjy9Fb
	 wa5pCGpeIFKrZw+Enq9SfDJ0MAHi4Ookv2RiBeRg9uE9wTVN78s78oKL2h6vTT3bd2
	 2q3BokciqVjxMzcjeKUBTNd4fpWKXfusUHKQPidmI/N/BUeA21bhU2Xp0suIVX3K/k
	 tkg06/xfTL0wTwbplD6fWanw6AWaFCSUxBtQZ2MbGwJpWPzaF9bzEavBrU7O1V2XuU
	 U5Gdx6LtAjZlFDuCrbvKwvt7sZnUzCwawiv692O7/u2IS/ZW64YNW7hoOFMl6rRSnD
	 6b3eZivGIDBCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D284A4EC92;
	Tue,  1 Dec 2026 08:56:41 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 01 Dec 2026 16:56:18 +0800
Subject: [PATCH RFC RFT v3 05/13] clk: meson: a1: Model the PLL pre-divider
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
Message-Id: <20261201-meson_refactor_n-v3-5-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
In-Reply-To: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796115398; l=4283;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=RJ6fYYGtfMNK/T0cFCA3dnPy6u9hOeYvzPVajZS/7O4=;
 b=K8ZFKA+Eplc7BVUhhaE2MdUVbfZcQajftnv+JXrDPVLcj25zYcov6oSXOoLd0BxfMBOIc+y8u
 UYj+hzWAaqRAD8fhx5xG5MoM1f1t3miF3T+lPkzzI2AsTNQp9aqElTz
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
 drivers/clk/meson/a1-pll.c | 69 ++++++++++++++++++++++++++++++++++++----------
 1 file changed, 55 insertions(+), 14 deletions(-)

diff --git a/drivers/clk/meson/a1-pll.c b/drivers/clk/meson/a1-pll.c
index 100c4221256e..5fa8db728aed 100644
--- a/drivers/clk/meson/a1-pll.c
+++ b/drivers/clk/meson/a1-pll.c
@@ -25,6 +25,29 @@
 
 #include <dt-bindings/clock/amlogic,a1-pll-clkc.h>
 
+static struct clk_regmap a1_fixed_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = ANACTRL_FIXPLL_CTRL0,
+		.shift  = 10,
+		.width  = 5,
+		/*
+		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
+		 * itself, so a value of 1 gives a divisor of 1 and the PLL
+		 * input is not divided. The hardware keeps this pre-divider
+		 * at 1, which minimizes the PLL jitter.
+		 */
+		.flags  = CLK_DIVIDER_ONE_BASED,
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
@@ -37,11 +60,6 @@ static struct clk_regmap a1_fixed_pll_dco = {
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
@@ -61,8 +79,8 @@ static struct clk_regmap a1_fixed_pll_dco = {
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
@@ -83,6 +101,31 @@ static struct clk_regmap a1_fixed_pll = {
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
+		/* CLK_DIVIDER_INVALID_ZERO to report 0 Hz during registration. */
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
@@ -108,11 +151,6 @@ static struct clk_regmap a1_hifi_pll = {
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
@@ -140,10 +178,11 @@ static struct clk_regmap a1_hifi_pll = {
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
 
@@ -281,6 +320,7 @@ static struct clk_regmap a1_fclk_div7 = {
 
 /* Array of all clocks registered by this provider */
 static struct clk_hw *a1_pll_hw_clks[] = {
+	[CLKID_FIXED_PREDIV]	= &a1_fixed_prediv.hw,
 	[CLKID_FIXED_PLL_DCO]	= &a1_fixed_pll_dco.hw,
 	[CLKID_FIXED_PLL]	= &a1_fixed_pll.hw,
 	[CLKID_FCLK_DIV2_DIV]	= &a1_fclk_div2_div.hw,
@@ -291,6 +331,7 @@ static struct clk_hw *a1_pll_hw_clks[] = {
 	[CLKID_FCLK_DIV3]	= &a1_fclk_div3.hw,
 	[CLKID_FCLK_DIV5]	= &a1_fclk_div5.hw,
 	[CLKID_FCLK_DIV7]	= &a1_fclk_div7.hw,
+	[CLKID_HIFI_PREDIV]	= &a1_hifi_prediv.hw,
 	[CLKID_HIFI_PLL]	= &a1_hifi_pll.hw,
 };
 

-- 
2.47.1



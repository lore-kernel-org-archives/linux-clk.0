Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632979;
	b=dUGbCVO834T+fSmiVYGS9x6hD0rEqIJRiWcGPgXiaiaX40x9GYtYYnQjMOs6dB1RTTb1
	 COr4wGk2c8yqTbIQ6m/Np9rgG1RLaP1AG38l7/WjzYzw4rFoII8eV8rJSnZsmNtQBq/II
	 /yKKmZCUrS1GYIK1ITK4CCXFCrtbYpW9Op+uMaB8Jf3Nw9UlEheOoVZdd7oegic8kJQGI
	 /YnV4uElLM1imVU64x9FkCXEefCUWUG+7Wi5jH+T8I2ql3RIXG47xlQeZHRvAoghZIQhe
	 sZE+TK8b2bTzW/RCJLKgpJyGYNNzstj9zB456fqOvRYogdPlZTDtYi/xyYFMfQvHdJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632979;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w4NKpkumbjk/uk6/yHk91v8gqBACu7PvnYTjQC30nLA=;
	b=h5Al7P2ODqc754ryXkjHGNG5aZg0UnZ2A3xit6FuZgPUlCJtK0VzdzraqcZmPsThsqDF
	 rDd5RqGpr5dRrKyMfAve/IUT13DhwXCmGFEUNVCLOr39AqNjyE5WftHO3xV3DfAd7/zME
	 wByAeGF7yqV3Ddaqsvg59cSehOE3696czc92c3iFruphYNQI7f31zODB6warnbMDgLZAu
	 VQqP5NGJLpw0LNDtJz16Akswwsm2Ane7/W+CNSO2vGuNgqUFemkQDXe4F8N5OYh7hzpJ8
	 HyHplrx07dVvniyKgTx0ihoafR+v7R8B+dqcQyhGmqVAoBnD2wLZMASmNk/y3I58yow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwFVv+UE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047AB606A686;
	Wed, 30 Dec 2026 12:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwFVv+UE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798632978;
	b=Mzi2x5iVIGWJemqGrUa27rBk63Wm7OuH+1oqM3dtgHmLGcn6Pu5bsIR9mwYN12v2gXM+
	 PsucmFvSwIl4NRvvuujluYWFtB/8qV9pJDHZQayaapXWK50Ba8lGBNMLE+jOXl3fJ02eY
	 559Sh8d2/K4f+whuErgZ9FnkchoQGSlG4Wh7a1pyu92BdHMVz32s3IXV4CKOACuwKuDsM
	 CU+SxUjboZpHqcKA+c99t7Pj4v3+pzgaAIBVtd12nD/p1AkouSYBhTQBG05nyToavADjD
	 wJqmHHqebvWWwGh2aZXVJGbtKXZgio6m0cBtrdxNeLM2uWTU4iTK9R90UdH67jMSe0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798632978;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w4NKpkumbjk/uk6/yHk91v8gqBACu7PvnYTjQC30nLA=;
	b=UjBtjF8j3GqW0DhnbKUsGm9mi1dzKyc7CytFTqQ4OcFzlOX0pC3kwswvNUrBdtoZ6vN5
	 A8knU2f0k5TI0/b2NgOKPIRj8w8Zb07K5Kn5orazsVPZPmt+ZcmzyOlQal5hKMscOhfbv
	 t2gOJ5eXqtjK7vGU8/szOklrpJ8c+kSEzmiZYu2nLz2vR23uvPgKChHuiX8iQjUmncPgR
	 /9EXG/bGbUqLg8kqbZJgiQOc9a2sBs7qcqYL6v00tUfz/b+cL9Ua5pxmzxTW48PzZcpEm
	 dlVvAs/S/Be3LLTeFnB3ZIP0Cq6TVIi6x5MXmRm8gpuPrczSiKcDL9zP4ktwBaw1rqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 795201F00AF9;
	Wed, 30 Dec 2026 12:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632978;
	bh=w4NKpkumbjk/uk6/yHk91v8gqBACu7PvnYTjQC30nLA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EwFVv+UEDkw5eRWrk8J3oTbvj+P412bDv208fsuoTKNIFu2VeFM1Z+3RnQ/2R7XD5
	 tgmqxJteRFQCApJYdGIRoEXODzFV9ljpGG+b2gStWNzjhca1lTbDs+JD2Z3patvZ6t
	 HX7w8HFBv9V0xBaowNi5kKmGuFu1275xVbYtEIPujOXUfLIZPfC6k0qroX/EDY8eRl
	 UmS+Iz8Q/iFLSlrPqjXwgQYs4H+2RMv3kZw9YFtF0BuiQ0GBE8FMxUxBRKgeZarwn8
	 ek0O78eCsQcMGB7HywwPCONKtFcQdWGcRuhCMbTye8uN3PxA52rG7EILykHkL+LzVt
	 p1ZSHBR0RF7iQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5B6658B17;
	Wed, 30 Dec 2026 12:16:09 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Wed, 30 Dec 2026 20:15:53 +0800
Subject: [PATCH RFT v5 14/16] clk: meson: s7: Model the PLL pre-divider as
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
Message-Id: <20261230-meson_refactor_n-v5-14-d2400c9284d9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798632963; l=2185;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=o9NM/xRZ2K5CU+Tmj3qIMQMIeuTd62xPaReHHCfAsQM=;
 b=jWJ0HY5toMA81FylDyWOxF7C/8RsMxsgSa/36YdT+vad95WdbnvJMYveul/pM343RbOcTRC/Q
 HMo5SyGcLvVCxoAL0mvqtDGoBuejkd0Nl5+cUwdW+/YwvxP+HIfFQ8M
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

Tested-by: Carlo Caione <ccaione@baylibre.com>
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/meson/s7-pll.c | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/meson/s7-pll.c b/drivers/clk/meson/s7-pll.c
index 5b115c3ff35e..35ab6d13ae18 100644
--- a/drivers/clk/meson/s7-pll.c
+++ b/drivers/clk/meson/s7-pll.c
@@ -38,6 +38,23 @@
 #define HDMIPLL_CTRL3			0x1cc
 #define HDMIPLL_STS			0x1dc
 
+static struct clk_regmap s7_fixed_pll_prediv = {
+	.data = &(struct clk_regmap_div_data) {
+		.offset = FIXPLL_CTRL0,
+		.shift	= 11,
+		.width	= 5,
+		.flags	= CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_INVALID_ZERO,
+	},
+	.hw.init = &(struct clk_init_data) {
+		.name = "fixed_pll_prediv",
+		.ops = &clk_regmap_divider_ro_ops,
+		.parent_data = &(const struct clk_parent_data) {
+			.fw_name = "fix",
+		},
+		.num_parents = 1,
+	},
+};
+
 static struct clk_regmap s7_fixed_pll_vco = {
 	.data = &(struct meson_clk_pll_data) {
 		.en = {
@@ -50,11 +67,6 @@ static struct clk_regmap s7_fixed_pll_vco = {
 			.shift   = 0,
 			.width   = 9,
 		},
-		.n = {
-			.reg_off = FIXPLL_CTRL0,
-			.shift   = 11,
-			.width   = 5,
-		},
 		.l = {
 			.reg_off = FIXPLL_STS,
 			.shift   = 31,
@@ -69,8 +81,8 @@ static struct clk_regmap s7_fixed_pll_vco = {
 	.hw.init = &(struct clk_init_data) {
 		.name = "fixed_pll_vco",
 		.ops = &meson_clk_pll_ro_ops,
-		.parent_data = &(const struct clk_parent_data) {
-			.fw_name = "fix",
+		.parent_hws = (const struct clk_hw *[]) {
+			&s7_fixed_pll_prediv.hw
 		},
 		.num_parents = 1,
 	},
@@ -631,6 +643,7 @@ static struct clk_regmap s7_hdmi_pll_pix = {
 };
 
 static struct clk_hw *s7_pll_hws[] = {
+	[CLKID_FIXED_PLL_PREDIV]	= &s7_fixed_pll_prediv.hw,
 	[CLKID_FIXED_PLL_VCO]		= &s7_fixed_pll_vco.hw,
 	[CLKID_FIXED_PLL]		= &s7_fixed_pll.hw,
 	[CLKID_FCLK_DIV2_DIV]		= &s7_fclk_div2_div.hw,

-- 
2.47.1



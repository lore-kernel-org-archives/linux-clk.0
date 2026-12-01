Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796115410;
	b=Ut34OEI+tc3SSGmXJjY2hY03KnbWHKmsek3quj5e3BPX4v125UKVYB/rHHo/2b0gIfTn
	 HYaXekaj7KGljmBpJao6asYzhnO5acML7yChamCsvOrfh3iP6mO76r5Yeig0l74bGOI+6
	 vt9kaUzV/2dwuENBgFBlECzL5B2/Ez21bOBRynoQBD/0G5pxfnluiErnqVC4xnTu9LpHa
	 MDw4Uwf6OUtZ3ykF4kJ+hWv4KRuErWUCQTG9PQ3OwF6PxwHsNUkUTZ+/CbhBMyiBBohZK
	 k9TV4FXqr+zTqOHAz30wv9X+7vCQbgz5dHiGqk+ycJWjn427JStb0J6G7E6l+tzAFQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115410;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/O9tmGWWdgMLh2fs5uhIZYTLJhBPLISvLCcxylqXps0=;
	b=ch6paG63rTP6tKlB6h+BSOg29wHUa69tsxLeRF8EjXQQkcciCDkk1JTjk24JcYncuvVY
	 luK7MSoqkm2Pgl9k5nWUtiMzstadZb8wlnxX+iVmEh+2h/pT5Zn+TRUJoxFyU5dcAa23W
	 juAWyw8ClEPdSR6INty8UJjro/0WAk/aUYWfY+9N2+GE6ya0dvqc2KeALh8TsLOKkRMwu
	 LmjYt355QqZKltTf2to+RUc3hOWM1rvCC4sTrnhWnQvYjHWOBrQaVA5/ZXaSKihD6QgR7
	 XqeomQfMPisX4G/LdeexUBzvuFELjLHZxw1IxQb/x/0oiLcvvGkB7Gkz8sh3ga37Urw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwg6jAKB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C73606A32A;
	Tue,  1 Dec 2026 08:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwg6jAKB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796115410;
	b=Y6tC3LA497W8Pfe/k1UxhZh5/QpRoUJFcK3jgESld+t2c5NqMepLq2/WoPFaqPGMLZix
	 9AlisaMkMhdunc47gUKISwqt7CsqQcFh7Uyz5Av2u0BQbbaDIaZoGlmMp8G6uyfAvBRwd
	 7vtmcvWvupv7yILRB2GiSDQU5jsWAn0/Zf2T7gNdTC7nGWPWkU6SN6p7yv5ZsYTy063sm
	 5DTmL+lCHVir3h/bsFXhQ78Lb3mStmQRgZo9Xv5Lu5ovQC3L46fFr6nnQ49ez9Esz6eMw
	 aFY3emNvO5Zfps5cCLEhv9q/ShTC/Gp5ltDNnKSTNu+lpxYMJjPElNOaNKuRnF4E8xg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796115410;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/O9tmGWWdgMLh2fs5uhIZYTLJhBPLISvLCcxylqXps0=;
	b=BKiv/ealUAnwoXxTNxGBrUxdfObNROEC5je6SMlqeL6KFdxTmP3xVFqEbl0jSqEPqANY
	 3tbwSkkrbXIQplu9CK4Sxa0GyunSxq47tJ/JKaJ+lf4GZiIul9l5pWZ2L8y3k79VkIhGG
	 bGMBH76Chbvm3T53ZS+XhRB4sKWcDQlcu2ECa68Sv1nxGyyeY3Ki562LEciYjV9pMMOV0
	 2LtHcGGAVAxNkjrfUa+N6t2F/rnNZdh3Xjr1HTJZnfY/8pwAiRMmwSnhFziZoemTz/ZIj
	 cGYC1eO0+bB5SUbBIKZGrTQkM2oDAWkSRwzetZCNXEkoGzWCQTvsUrb7U5oUAiqdXMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 020A41F00936;
	Tue,  1 Dec 2026 08:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115409;
	bh=/O9tmGWWdgMLh2fs5uhIZYTLJhBPLISvLCcxylqXps0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cwg6jAKBcN5ps4wOp8TAwjh4bxvykYIxcfPjEMj+2n8oIsF8gLKArogAdcfQzyEo/
	 wryT9xsMNox0Aecpq933DGVxpkP5K/TQhSt1pAKgRf4AmJZGySV/whYvquUkjQxSpI
	 AKNqejyykbf8+CWYavsVMyiGgfdbUU8Fks9d9cLO8uhrDOXtiVFGEJbPkLFOvL2ku9
	 eLkMk59Vk9k/zim80EbYwde/gdNImw8q5ZcJi2UvKWlHbLLHUrixzfXCLS+7gviotU
	 cnTMf77dvtO5S/066g9KpNz9afHW0lxis319zmgOWzws5+ON869r+emFAB6Qi+FBpm
	 aEIJeTKYfWHQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B18494ECAA;
	Tue,  1 Dec 2026 08:56:42 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 01 Dec 2026 16:56:24 +0800
Subject: [PATCH RFC RFT v3 11/13] clk: meson: s7: Model the PLL pre-divider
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
Message-Id: <20261201-meson_refactor_n-v3-11-f85a4460fd80@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796115399; l=2369;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=o0l+/fnDryyRjdZCA6+R8C9Z9w2NGeYTGIvSulWPX/w=;
 b=LUJke78iUCoVqXDYv3QAdjEEVUFg+uHV/d9ppCafwBv4AD85OALIyqa6+kYc3KE8G6/3OfXt2
 nebsLYMsAuhBSYaB6Ls0dN2oCYL4Fk6XMCpgtvljW7y+S1ToVqodccJ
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
 drivers/clk/meson/s7-pll.c | 33 ++++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/meson/s7-pll.c b/drivers/clk/meson/s7-pll.c
index 5b115c3ff35e..0387c25082ac 100644
--- a/drivers/clk/meson/s7-pll.c
+++ b/drivers/clk/meson/s7-pll.c
@@ -38,6 +38,29 @@
 #define HDMIPLL_CTRL3			0x1cc
 #define HDMIPLL_STS			0x1dc
 
+static struct clk_regmap s7_fixed_pll_prediv = {
+	.data = &(struct clk_regmap_div_data) {
+		.offset = FIXPLL_CTRL0,
+		.shift	= 11,
+		.width	= 5,
+		/*
+		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
+		 * itself, so a value of 1 gives a divisor of 1 and the PLL
+		 * input is not divided. The hardware keeps this pre-divider
+		 * at 1, which minimizes the PLL jitter.
+		 */
+		.flags	= CLK_DIVIDER_ONE_BASED,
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
@@ -50,11 +73,6 @@ static struct clk_regmap s7_fixed_pll_vco = {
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
@@ -69,8 +87,8 @@ static struct clk_regmap s7_fixed_pll_vco = {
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
@@ -631,6 +649,7 @@ static struct clk_regmap s7_hdmi_pll_pix = {
 };
 
 static struct clk_hw *s7_pll_hws[] = {
+	[CLKID_FIXED_PLL_PREDIV]	= &s7_fixed_pll_prediv.hw,
 	[CLKID_FIXED_PLL_VCO]		= &s7_fixed_pll_vco.hw,
 	[CLKID_FIXED_PLL]		= &s7_fixed_pll.hw,
 	[CLKID_FCLK_DIV2_DIV]		= &s7_fclk_div2_div.hw,

-- 
2.47.1



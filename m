Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901982;
	b=gBmKqp3m8amMDKPGY3cwdht0OxD8YBD/8AheJ51JQRLRyZSaTOlcNw50ZKU7dX6e0RGe
	 12e8jhBRSvBwEIUBkE6xCf/dPw4yBRkSx1RuWZ1GrBBYI190DBapdLZRIN9RP2ifWp2FA
	 Qkx0sDzkkG8fPbeT+5j6R1kHcErtq5zHniIComH8L7q3kuMTueA0Jjj245uPd37kgPTpO
	 BNInARYeTuCsxUOXQZ3k0Gq10Ee9ntI0bmrzMawhrb1InQuvhWuG9pi2+EK5I0I2gBzDL
	 jpMj179e4FMFDLIldCicai7fRrg/m6I3JvQWNyHonFDb4WBDdJce6wyY8JJYOdGAgVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901982;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wWU6Gr8mMjWWbiRar4ZKPpo+ghPbmqU1cYTghnTTjgY=;
	b=hBbjdkRsilLlaXrbojfs3AH/q3R3kqFk37+icsDlTdVjiblLM+A2PXSE47U0N6sfWizI
	 +dLuyZWtLo+SNr1/ouJx1Or/QIkrjdkk9ubBQr3gxibeSQ0PHDai5YxdjzVyFKWFwRCrH
	 CYmkhDxQeOKsuzTJuX9m5nCeVzRt2EGvptQYSwb+x0cqGdAr35YE1It9zrgSSf/7WSGHR
	 5a/pzr9b1DiIMvtpOOF/QdqR4ePzIUYKUt3hmvO5POmvU5ZDcxVDO4ohaSgPxs/6ANSMn
	 5thFna9RF+tx8LbEvPzai+hr4C/MsMdnVlLRMBLHtVfhh5duiFmvVaOSovTBWB/gS5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIH579L7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDBA606A32D;
	Thu, 10 Dec 2026 11:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIH579L7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796901982;
	b=UE20h6JfAmpUR5YvTUAP08fgxJBDQ1q5Qw+xsK0Q9WrRQPOpjEZMlUMIX9cqlTa6uPVu
	 c2Ra3o5Td7Zq8F+/8dyq4bNPUOpIwlT4XZ4Qkop5KruhZIbBTGtmAsMDCrhB91QfoDafv
	 UJAhqNqYneqj6Pxl8RHlTeCqbMcOwR/v2kZeH1HjiGBkaQdmzwxylvoiGPlvlJltVxyLY
	 H+TfxMhiZzIuuehZNZF+w9r+C1LqJwY+G8Nj6dj5ZffGWzlKf0KcIvrQRP/cA9KidNeQC
	 rVRt5gcc8zXVt+uXMdnvDXzrCY+kEQ9UJiNusap5KkE4GGUJrd8q5KsKKc5JK7r9y/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901982;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wWU6Gr8mMjWWbiRar4ZKPpo+ghPbmqU1cYTghnTTjgY=;
	b=vYRUISTtMznWhpMomz8DB8SOrMN+t4Y6eNmxkVEH0ayu9Axl0WVf4ssb42tp2arb1Wbj
	 yZKyAzkF+cvNlsHLtwrx7NtBY0AzsawikLOlwLJD1QBOu0fwcoKxA2A4MLuUa8tUssuPJ
	 p9YK/esZTPwA34C5Nj+tbbD1pWh8TUsiFqPOG7Rx9uVN8PJV2dysW0G1SqiXfNaNicvPs
	 ms9n14PsY87iX6gEP2vXUuTYNPlkQNFYTxffAmwi1klMvqCPrd/1/OGQPpwMtgJAGDzHd
	 ZjUZWOe70e1JS3Cjqn+mCq0NDe0TqDLD9QZBmuFYZAZ+13a+hxbCb5se8gGxX9s7GIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C55BB1F00A13;
	Thu, 10 Dec 2026 11:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901982;
	bh=wWU6Gr8mMjWWbiRar4ZKPpo+ghPbmqU1cYTghnTTjgY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GIH579L71NyAaO5G7HbJn1LwkhHiefwdOe8PJsNhgD7bb6BiHHpqt50wqX/6YeVKT
	 e1zNrER5xor9QGwH3VnRggBdf5r/UE7owFWxCbpyNltu+OuUFfZQWDlTcTKCc8nDXt
	 lJ92MLOHnTNhYS8hUvwMWkVHgftEvRH3rkakM4ozDK5BDg31/tDAKoaj+ZUeC4bWQa
	 x2c0UODQTtDfME3AhsORnoBQkLRYGkZ8ccPNifOHrOZCRurQ9Oiwiicn5FxiIoHpGH
	 XwUxIouiP1jm2pn32tp1/CwsXUT/zcsT44uZEciqnvIoO+p479jxySoUsOS7iSCxGl
	 Anh+jmddKEguw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 47E4751F87;
	Thu, 10 Dec 2026 11:26:16 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Thu, 10 Dec 2026 19:25:41 +0800
Subject: [PATCH RFT v4 06/14] clk: meson: a1: Model the PLL pre-divider as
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
Message-Id: <20261210-meson_refactor_n-v4-6-c9c808b4a7ad@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796901972; l=4082;
 i=jian.hu@amlogic.com; s=20260415; h=from:subject:message-id;
 bh=xxHqK06ai4pICG9nXJc/M1yDaCahMi0oVKkZ460qRbw=;
 b=wkfRNFjTaOho6RWMGWdX6Lg286npF3FgcTPtdfruY5WyYE+K6mOAKDM+oSbTMkDJx3d78eNft
 6dxetT8AgKxCw18YHXU/3txCNSN3h7T+MSENHk6aSyi+vwxyv8TX6N3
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
 drivers/clk/meson/a1-pll.c | 63 +++++++++++++++++++++++++++++++++++-----------
 1 file changed, 49 insertions(+), 14 deletions(-)

diff --git a/drivers/clk/meson/a1-pll.c b/drivers/clk/meson/a1-pll.c
index 100c4221256e..e5e33cf4aee0 100644
--- a/drivers/clk/meson/a1-pll.c
+++ b/drivers/clk/meson/a1-pll.c
@@ -25,6 +25,24 @@
 
 #include <dt-bindings/clock/amlogic,a1-pll-clkc.h>
 
+static struct clk_regmap a1_fixed_prediv = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = ANACTRL_FIXPLL_CTRL0,
+		.shift  = 10,
+		.width  = 5,
+		/* Fixed PLL pre-divider: divide by 1, 24 MHz input, 1536 MHz PLL */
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
@@ -37,11 +55,6 @@ static struct clk_regmap a1_fixed_pll_dco = {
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
@@ -61,8 +74,8 @@ static struct clk_regmap a1_fixed_pll_dco = {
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
@@ -83,6 +96,30 @@ static struct clk_regmap a1_fixed_pll = {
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
@@ -108,11 +145,6 @@ static struct clk_regmap a1_hifi_pll = {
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
@@ -140,10 +172,11 @@ static struct clk_regmap a1_hifi_pll = {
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
 
@@ -281,6 +314,7 @@ static struct clk_regmap a1_fclk_div7 = {
 
 /* Array of all clocks registered by this provider */
 static struct clk_hw *a1_pll_hw_clks[] = {
+	[CLKID_FIXED_PREDIV]	= &a1_fixed_prediv.hw,
 	[CLKID_FIXED_PLL_DCO]	= &a1_fixed_pll_dco.hw,
 	[CLKID_FIXED_PLL]	= &a1_fixed_pll.hw,
 	[CLKID_FCLK_DIV2_DIV]	= &a1_fclk_div2_div.hw,
@@ -291,6 +325,7 @@ static struct clk_hw *a1_pll_hw_clks[] = {
 	[CLKID_FCLK_DIV3]	= &a1_fclk_div3.hw,
 	[CLKID_FCLK_DIV5]	= &a1_fclk_div5.hw,
 	[CLKID_FCLK_DIV7]	= &a1_fclk_div7.hw,
+	[CLKID_HIFI_PREDIV]	= &a1_hifi_prediv.hw,
 	[CLKID_HIFI_PLL]	= &a1_hifi_pll.hw,
 };
 

-- 
2.47.1



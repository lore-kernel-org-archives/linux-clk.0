Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797930476;
	b=lRW94K8KVrR65TIjqiVB1AX044gVVFlmMW0jOD3ZVBeZdmRDCT9Ze/ddM7r6nKlMzH4i
	 VkNgc0r9TSz1Ye+qtwf6uc/nRm8JtYO1tSeoNS2Pd2SsgG06kZzxMcfH0hfhse2jlXgE7
	 2HDf5gPYLXjb3Dxo+5imywhqxY6l/5zvCzotPpjcF7R73Qynd19MpQzvYKJd2J2a3aJ32
	 7g+S92gTG9oYo6YMGvfWwws1YBO4TdrMvDdZLBUtStLkhwmglaO4G6XJLPYTTaZUVaooo
	 wIUBkUIkTNji44M3BaEeT1SaM4Q4hTXGgOyaJE/Y6Td2y97zAKP7gge2ADDC6NuKLxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930476;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R41EKXuZCovcZwSiN50V/v2kWPd6aJPWhpK4Y3MO2xI=;
	b=tB5g7kXUTYjZqNSaDRb08eS3nzefFv6SUeX1dtBCcBwKYsxR/GUxdMeSHOmIPCRc8pRk
	 Uns7f+OwlL4eD6uK6nV7X7bz/qNl8wd5n6jj5rhvBktqZKrLlVU7+vzxEyY+QJzCKFaOu
	 AgmrmMmv3g+S+7uJDuBZ7xUoYgANs2n2lG59rWEND4yjIBUpwRBZVOiYmGsT/OIG/dp92
	 ifo6pecskKjgR7R7M1pONEKm6niDdD3HOpiR7HN5OLq6eGciSXPs1P89sITJl0uARxa/b
	 moBEvbWYzfqzVhsJdUf6y/ks8KkrXTA0JjNQQW9KFN+wkX18yJKL4PTM9BHX96EZUMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QV5a5M3M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60688606A685;
	Tue, 22 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QV5a5M3M
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930476;
	b=jqewWxPshPqrGVguR0c3m0o5M22ARTJYFNwYBPtS9RTGFtmFRu5pu4f8JcbSrR9sxPYz
	 nqcZKFAoJY6TthZdmLLH97MovkP6z0uDxFF0zX20sprRMZ+UmrkwcE6I3azNC98YOqP0+
	 jaidXgDJN4YWAfiVZPHm7ho7tbhE01910uY4xQ2uazuIauZwiBt3BNEMLx2J3SqJGWIO+
	 31pnau5/KexeXhf391uBq/oXkcPr+Zi2yJoFJpgthIKEo+nbrLWlysbMGau7+O+e+5ksJ
	 +CfjnhIASaR+VqKd+6PiMtO6+HOzyAJn7ph96jrAKItBLRtwh4Vad4zFhgkzDU7643w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930476;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R41EKXuZCovcZwSiN50V/v2kWPd6aJPWhpK4Y3MO2xI=;
	b=hkVRHQHA84FzEPogUhszEqpfPesW1urGiUGutDJVlWaNqkYCKYBaoWpnMuopC3ue+1RK
	 lppVWVJq3l9MLkYummPQoi1uDu+piL63LD5sTA5s+Ko7+/qcqSyP/r706+PL7THNFciz7
	 CIJnsObxhwKR0je+80pTWt1Qwtz7D4sBgjVgeRXn2SSzIEQ3nFm+VRttnVuNW/3mA+zKi
	 BxdLR9id0c0fOSL3B/b2xz0ZZto4S1TVVGX+rQjWYlEgbnhx/FTmR/IaAyVl1KTqKb68G
	 JGiMQFwkIBW1xZ5OUwW6K4QzKhSDUlwlo7qIRv9iCeRC59SLgfMiElswKUOnRVcmBdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 455171F000E7;
	Tue, 22 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930476;
	bh=R41EKXuZCovcZwSiN50V/v2kWPd6aJPWhpK4Y3MO2xI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QV5a5M3MwdVAgQ8vXsxskQwZswMZwPkFgM7cmBgy2AQX/SsxfGbcje82mM6KwE2B3
	 bkmaSq+pzk8zJ8LGB8yuf12C+6cN4gxgfEeLDZvJa80atPdUmNy/h7zbuZpdy7Ycdy
	 SWL4hulLrt0qGSiLYqqU7kDOpSAMOTW1xQ5qoPxmnRLvgeR3upE3wNhZIbhiJEhOto
	 M08ZSl3+C1tishTkMR0CP575OcqNdhUX//4X8WhoOfnM4QWkYEGtO/dpibwgvhuGxk
	 uN/z15Z4EqkB9mXpTIsOEBnbkkjrqhiZh5W5OMN+o7RgLPmnZ+bGNXgah89dUsOig0
	 pMcGHRg91oE1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C2FD5566E9;
	Tue, 22 Dec 2026 09:07:54 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:07:55 +0000
Subject: [PATCH v2 3/4] clk: meson: s4: Add SC2 PLL controller data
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
Message-Id: <20261222-sc2-clk-v2-3-028b71d9e1a6@gmail.com>
References: <20261222-sc2-clk-v2-0-028b71d9e1a6@gmail.com>
In-Reply-To: <20261222-sc2-clk-v2-0-028b71d9e1a6@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Yu Tu <yu.tu@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930473; l=6484;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=JvMWFWewrQIMHcDkw60+XMoII/L0cK7FAN/nVUxpMHg=;
 b=gaO4ZKJfFH6oJrW43UpDkrOvzKvxTi3EPVR6FolN8yg/YS9EIyHE0UyI3Mre1s05/9HxX8IqQ
 86lqkCq/M55AeMNoACOjf3S1N2RZMYgRrs5k+oVWmISBuKxSwRjdges
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

The HiFi PLL uses a binary fractional base of 2^17 on SC2 rather than
the decimal base of 100000 on S4. Give each provider its own DCO and
output divider so the divider points at the correct parent. Share the
other implemented PLLs. Leave the SC2 PCIe PLL for a separate change.

Link: https://lore.kernel.org/r/e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com
Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 drivers/clk/meson/s4-pll.c | 129 ++++++++++++++++++++++-----------------------
 1 file changed, 64 insertions(+), 65 deletions(-)

diff --git a/drivers/clk/meson/s4-pll.c b/drivers/clk/meson/s4-pll.c
index 56ce6f566e53..69381ecc6812 100644
--- a/drivers/clk/meson/s4-pll.c
+++ b/drivers/clk/meson/s4-pll.c
@@ -361,71 +361,47 @@ static const struct reg_sequence s4_hifi_pll_init_regs[] = {
 	{ .reg = ANACTRL_HIFIPLL_CTRL6,	.def = 0x56540000 }
 };
 
+#define HIFI_PLL_DATA(_frac_max) {					\
+	.en = { ANACTRL_HIFIPLL_CTRL0, 28, 1 },				\
+	.m = { ANACTRL_HIFIPLL_CTRL0, 0, 8 },				\
+	.n = { ANACTRL_HIFIPLL_CTRL0, 10, 5 },				\
+	.frac = { ANACTRL_HIFIPLL_CTRL1, 0, 17 },			\
+	.l = { ANACTRL_HIFIPLL_CTRL0, 31, 1 },				\
+	.rst = { ANACTRL_HIFIPLL_CTRL0, 29, 1 },			\
+	.range = &s4_gp0_pll_mult_range,				\
+	.init_regs = s4_hifi_pll_init_regs,				\
+	.init_count = ARRAY_SIZE(s4_hifi_pll_init_regs),		\
+	.frac_max = (_frac_max),					\
+	.flags = CLK_MESON_PLL_ROUND_CLOSEST,				\
+}
+
+static struct clk_regmap_div_data hifi_pll_div_data = {
+	.offset = ANACTRL_HIFIPLL_CTRL0,
+	.shift = 16,
+	.width = 2,
+	.flags = CLK_DIVIDER_POWER_OF_TWO | CLK_DIVIDER_ROUND_CLOSEST,
+};
+
 static struct clk_regmap s4_hifi_pll_dco = {
-	.data = &(struct meson_clk_pll_data){
-		.en = {
-			.reg_off = ANACTRL_HIFIPLL_CTRL0,
-			.shift   = 28,
-			.width   = 1,
-		},
-		.m = {
-			.reg_off = ANACTRL_HIFIPLL_CTRL0,
-			.shift   = 0,
-			.width   = 8,
-		},
-		.n = {
-			.reg_off = ANACTRL_HIFIPLL_CTRL0,
-			.shift   = 10,
-			.width   = 5,
-		},
-		.frac = {
-			.reg_off = ANACTRL_HIFIPLL_CTRL1,
-			.shift   = 0,
-			.width   = 17,
-		},
-		.l = {
-			.reg_off = ANACTRL_HIFIPLL_CTRL0,
-			.shift   = 31,
-			.width   = 1,
-		},
-		.rst = {
-			.reg_off = ANACTRL_HIFIPLL_CTRL0,
-			.shift   = 29,
-			.width   = 1,
-		},
-		.range = &s4_gp0_pll_mult_range,
-		.init_regs = s4_hifi_pll_init_regs,
-		.init_count = ARRAY_SIZE(s4_hifi_pll_init_regs),
-		.frac_max = 100000,
-		.flags = CLK_MESON_PLL_ROUND_CLOSEST,
-	},
-	.hw.init = &(struct clk_init_data){
-		.name = "hifi_pll_dco",
-		.ops = &meson_clk_pll_ops,
-		.parent_data = (const struct clk_parent_data []) {
-			{ .fw_name = "xtal", }
-		},
-		.num_parents = 1,
-	},
+	.data = &(struct meson_clk_pll_data)HIFI_PLL_DATA(100000),
+	.hw.init = CLK_HW_INIT_FW_NAME("hifi_pll_dco", "xtal", &meson_clk_pll_ops, 0),
 };
 
 static struct clk_regmap s4_hifi_pll = {
-	.data = &(struct clk_regmap_div_data){
-		.offset = ANACTRL_HIFIPLL_CTRL0,
-		.shift = 16,
-		.width = 2,
-		.flags = (CLK_DIVIDER_POWER_OF_TWO |
-			  CLK_DIVIDER_ROUND_CLOSEST),
-	},
-	.hw.init = &(struct clk_init_data){
-		.name = "hifi_pll",
-		.ops = &clk_regmap_divider_ops,
-		.parent_hws = (const struct clk_hw *[]) {
-			&s4_hifi_pll_dco.hw
-		},
-		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT,
-	},
+	.data = &hifi_pll_div_data,
+	.hw.init = CLK_HW_INIT_HW("hifi_pll", &s4_hifi_pll_dco.hw,
+				   &clk_regmap_divider_ops, CLK_SET_RATE_PARENT),
+};
+
+static struct clk_regmap sc2_hifi_pll_dco = {
+	.data = &(struct meson_clk_pll_data)HIFI_PLL_DATA(BIT(17)),
+	.hw.init = CLK_HW_INIT_FW_NAME("hifi_pll_dco", "xtal", &meson_clk_pll_ops, 0),
+};
+
+static struct clk_regmap sc2_hifi_pll = {
+	.data = &hifi_pll_div_data,
+	.hw.init = CLK_HW_INIT_HW("hifi_pll", &sc2_hifi_pll_dco.hw,
+				   &clk_regmap_divider_ops, CLK_SET_RATE_PARENT),
 };
 
 static struct clk_regmap s4_hdmi_pll_dco = {
@@ -758,7 +734,7 @@ static struct clk_regmap s4_mpll3 = {
 	},
 };
 
-/* Array of all clocks provided by this provider */
+/* Clocks shared by S4 and SC2 */
 static struct clk_hw *s4_pll_hw_clks[] = {
 	[CLKID_FIXED_PLL_DCO]		= &s4_fixed_pll_dco.hw,
 	[CLKID_FIXED_PLL]		= &s4_fixed_pll.hw,
@@ -776,8 +752,6 @@ static struct clk_hw *s4_pll_hw_clks[] = {
 	[CLKID_FCLK_DIV2P5]		= &s4_fclk_div2p5.hw,
 	[CLKID_GP0_PLL_DCO]		= &s4_gp0_pll_dco.hw,
 	[CLKID_GP0_PLL]			= &s4_gp0_pll.hw,
-	[CLKID_HIFI_PLL_DCO]		= &s4_hifi_pll_dco.hw,
-	[CLKID_HIFI_PLL]		= &s4_hifi_pll.hw,
 	[CLKID_HDMI_PLL_DCO]		= &s4_hdmi_pll_dco.hw,
 	[CLKID_HDMI_PLL_OD]		= &s4_hdmi_pll_od.hw,
 	[CLKID_HDMI_PLL]		= &s4_hdmi_pll.hw,
@@ -794,6 +768,16 @@ static struct clk_hw *s4_pll_hw_clks[] = {
 	[CLKID_MPLL3]			= &s4_mpll3.hw,
 };
 
+static struct clk_hw *s4_pll_soc_clks[ARRAY_SIZE(s4_pll_hw_clks)] = {
+	[CLKID_HIFI_PLL_DCO]		= &s4_hifi_pll_dco.hw,
+	[CLKID_HIFI_PLL]		= &s4_hifi_pll.hw,
+};
+
+static struct clk_hw *sc2_pll_soc_clks[ARRAY_SIZE(s4_pll_hw_clks)] = {
+	[CLKID_HIFI_PLL_DCO]		= &sc2_hifi_pll_dco.hw,
+	[CLKID_HIFI_PLL]		= &sc2_hifi_pll.hw,
+};
+
 static const struct reg_sequence s4_pll_init_regs[] = {
 	{ .reg = ANACTRL_MPLL_CTRL0,	.def = 0x00000543 },
 };
@@ -802,6 +786,17 @@ static const struct meson_clkc_data s4_pll_clkc_data = {
 	.hw_clks = {
 		.hws = s4_pll_hw_clks,
 		.num = ARRAY_SIZE(s4_pll_hw_clks),
+		.soc_hws = s4_pll_soc_clks,
+	},
+	.init_regs = s4_pll_init_regs,
+	.init_count = ARRAY_SIZE(s4_pll_init_regs),
+};
+
+static const struct meson_clkc_data sc2_pll_clkc_data = {
+	.hw_clks = {
+		.hws = s4_pll_hw_clks,
+		.num = ARRAY_SIZE(s4_pll_hw_clks),
+		.soc_hws = sc2_pll_soc_clks,
 	},
 	.init_regs = s4_pll_init_regs,
 	.init_count = ARRAY_SIZE(s4_pll_init_regs),
@@ -812,6 +807,10 @@ static const struct of_device_id s4_pll_clkc_match_table[] = {
 		.compatible = "amlogic,s4-pll-clkc",
 		.data = &s4_pll_clkc_data,
 	},
+	{
+		.compatible = "amlogic,sc2-pll-clkc",
+		.data = &sc2_pll_clkc_data,
+	},
 	{}
 };
 MODULE_DEVICE_TABLE(of, s4_pll_clkc_match_table);
@@ -825,7 +824,7 @@ static struct platform_driver s4_pll_clkc_driver = {
 };
 module_platform_driver(s4_pll_clkc_driver);
 
-MODULE_DESCRIPTION("Amlogic S4 PLL Clock Controller driver");
+MODULE_DESCRIPTION("Amlogic S4 and SC2 PLL Clock Controller driver");
 MODULE_AUTHOR("Yu Tu <yu.tu@amlogic.com>");
 MODULE_LICENSE("GPL");
 MODULE_IMPORT_NS("CLK_MESON");

-- 
2.43.0



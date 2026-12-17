Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531861;
	b=vGfYsVqnKSerRo3IH55boY6fC660ZkACMXcJwJvOZuLSVGZBIaYhdhkHaeRHPp28r/hD
	 IM5eO5pGOPY/+7VbFfIyd4TK2V93eTsNlnOJ0Ua/0KAwMQfhV/vkvsGCMVJWxAg4VACka
	 tWL23fBJfQ94uwsfGg0Uf+PQu+TmE0GKUOgD95BHqQXksGfHcYqXxbS6XxkreeOvZgcNO
	 umrwNEkirOZ21hBMRghZeN0VPZvum2QtKodbDcyHsJhkxjeTgrIjps1nKbv8VzMHpJxPa
	 BznAKG23zvL7Tm8fPd+TkfDpenRPX7j3gjHrDhrX3PWAFdZNGB6EsdGLTXCle5gXvWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531861;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fQbUUDC8ROOUuVtDEsBjmaw5CLY+P0vcFUDFZgmRWI8=;
	b=zYdnGqyogi90YuUXit/JVplq6X8V89q6oZCm5eMGqUKGSosrMB+Y/aE7f3Nv4leQNqxY
	 Y+DG3XjqWg36D0N68/gEB8GbK/s2PHiX0asSzxoy5QKeS2VoMTKnNgSNWMHofMBjg6vAJ
	 aVYTtdX6sADD76It46YmgV7tBbhGZBFTgIxRWl9QzJ0x6djwCEJv7uDmghSK8EZxrG1o6
	 hQPEYgn1g1dmC+dsT0oIxZF++b0GtnS4rUjBF8w+xIPtai1GHAmhJYBTgd0XMxygcTsnJ
	 X/sKemdXuYxDfUskwVWyAvlPZV5gwAATbszVjLg4gis714FMPfuSa7MjzhqEOZxogNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KC9YEaVc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA89C60A2603;
	Thu, 17 Dec 2026 18:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KC9YEaVc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531861;
	b=HNxE72ovBAI+19SiQLeXHyBLcX9FxbTEgx/Pe5yXVnG3zDNeeI8laU4BUy8WV6Wf6IZW
	 nKwa49yXP6yhbAQXHCIdybN9f1PIBAxEzEVPDypij7WD346jtQns+Nnx1B2c8dAzDTZtY
	 1rkbFIrG5Zr4JNZY1SlkpU5xXMNTYBKh2qkOeKNXu7cMxES6bKm9qKttufrYUJsElOt6b
	 S44I3/Oxro/wV3JOBGYfq5FG9SnwJ1AjCnV8pjf1pucpDcu7HXBNkF/bQldMxPl7J+B78
	 2YOtGcdUIymnnCK5ZdgovduEGth5yObWpnInTPEyolOlGHpPUOMoZkbaGbMVpS9r34g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531861;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fQbUUDC8ROOUuVtDEsBjmaw5CLY+P0vcFUDFZgmRWI8=;
	b=tbPUP+0BQOX1bShGGfDkZMccuE3kmyRZ3YJN1zGGmOxhWjIpJdd4QZEdxdqxAlNllS4y
	 tmyoKyz8luKkwEQjnckoAvlJxEQLeQka890lNwmDgXWXEz/jhri8quhOjvjCW94K9vGMD
	 cMwYuGDvHXyruDljPaV8U5qqsZ8ItNBDTVqjIipUQYJc3UrPoZ4glwGA6iIK7T10gnb2i
	 IK2DjA3jk7zzH+iI6OvWqKCM2o4xoOSqniluGCWt1w4hHt5ENqdSKy6N/EC8Rda+ZyzzY
	 E6xqtlZNsNBRNcCXbo/ob5QA89wwG35ppwWwvJ9Y+Wt3Tp71fYNlOvdPG191oT8NEhg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8DFDF1F00AEA;
	Thu, 17 Dec 2026 18:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531861;
	bh=fQbUUDC8ROOUuVtDEsBjmaw5CLY+P0vcFUDFZgmRWI8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KC9YEaVcYSz1BfkA6u8NSk+Uz96N7acsXB1b8L6emT0WsILJp35lWSiZZ1nD9UtES
	 1rhLpNFxDwS3r5J/Zjy945uc2AY3StXPS7EGaYqRfBjmOqJuASSVayaZ2P7p2EVgTp
	 0/T/tGLxQ0aiSeIVt6YrqHHy3oZGnKM2N0rTU75cGbgZChKc+W/VoxfomFk8f7Ptuj
	 aGLjQ8pltK9/Hjzh20G9C/UNE8s5DzQK8hdb2lSgxHfTZ0PCxOP9Ws68sc6+XKHixz
	 fBdHZZvqPQeamIRwMnWcRbzwPYLCOKF4vmSQbXjdkyWgS0l72hT84uPFEGH9XW+JmF
	 jZ+KAwYdlxxJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D7C0411F4;
	Thu, 17 Dec 2026 18:24:18 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Thu, 17 Dec 2026 19:23:59 +0100
Subject: [PATCH RFT v3 10/11] clk: meson: g12a: enable rate setting for
 HDMI PLL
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
Message-Id: <20261217-aml_pll_clock-v3-10-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
In-Reply-To: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5101;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=u0Z0qOdSnlndMqyrTuarH2GERHcx3mx/UOFGdjWRdZI=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aKxplZ5uasXi7L7dc3VdXGKf71v2E/de6KhqIsV08j7
 VQvI4eOUhYGMS4GWTFFlv65lifeXT565use9RSYOaxMIEMYuDgFYCLsixn+mbKvC5wrteNiXqq9
 fVTJi5fzHH/03dizM4jh9DENtXWf1zH8M7pT6/A8WO3CeeGKfW0X9pTF3YhNvbi38OKiGeqqx6/
 MZQAA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

The G12A HDMI PLL DCO and its output dividers are currently registered
with read-only operations.

Configure the multiplier range (106 to 247), the initialization register
sequence, and provide a prepare_lock() callback to dynamically adjust
HHI_HDMI_PLL_CNTL3 through HHI_HDMI_PLL_CNTL6 depending on the computed
multiplier (m) and fractional (frac) values before locking the PLL.

Switch `g12a_hdmi_pll_dco` along with the `g12a_hdmi_pll_od`,
`g12a_hdmi_pll_od2`, and `g12a_hdmi_pll` dividers from read-only to
read-write clock ops. Also add `CLK_IGNORE_UNUSED` to the DCO so an
active display clock configured by the bootloader is not gated during
boot, and drop `CLK_SET_RATE_PARENT` from the output dividers so they
can scale independently.

The bootloader may have already enabled the HDMI PLL, in which case the
display it set up keeps running until the display driver takes over.
Resetting the PLL at probe time would interrupt it.

Set CLK_MESON_PLL_NOINIT_ENABLED so that a PLL found enabled at probe
time is left untouched, and init_regs is only applied when it is off.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/g12a.c | 56 +++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 48 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index 667ae27dcadc..9eb1fdb35b65 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -851,6 +851,40 @@ static struct clk_regmap g12a_hdmi_prediv = {
 	},
 };
 
+static void g12a_hdmi_pll_prepare_lock(struct clk_regmap *clk, unsigned int m,
+				       unsigned int frac)
+{
+	if (m >= 0xf7) {
+		if (frac < 0x10000) {
+			regmap_write(clk->map, HHI_HDMI_PLL_CNTL3, 0x6a685c00);
+			regmap_write(clk->map, HHI_HDMI_PLL_CNTL4, 0x11551293);
+		} else {
+			regmap_write(clk->map, HHI_HDMI_PLL_CNTL3, 0xea68dc00);
+			regmap_write(clk->map, HHI_HDMI_PLL_CNTL4, 0x65771290);
+		}
+		regmap_write(clk->map, HHI_HDMI_PLL_CNTL5, 0x39272000);
+		regmap_write(clk->map, HHI_HDMI_PLL_CNTL6, 0x55540000);
+	} else {
+		regmap_write(clk->map, HHI_HDMI_PLL_CNTL3, 0x0a691c00);
+		regmap_write(clk->map, HHI_HDMI_PLL_CNTL4, 0x33771290);
+		regmap_write(clk->map, HHI_HDMI_PLL_CNTL5, 0x39270000);
+		regmap_write(clk->map, HHI_HDMI_PLL_CNTL6, 0x50540000);
+	}
+}
+
+static const struct pll_mult_range g12a_hdmi_pll_mult_range = {
+	.min = 106,
+	.max = 247,
+};
+
+static const struct reg_sequence g12a_hdmi_pll_init_regs[] = {
+	{ .reg = HHI_HDMI_PLL_CNTL2, .def = 0x00000000 },
+	{ .reg = HHI_HDMI_PLL_CNTL3, .def = 0x0a691c00 },
+	{ .reg = HHI_HDMI_PLL_CNTL4, .def = 0x33771290 },
+	{ .reg = HHI_HDMI_PLL_CNTL5, .def = 0x39270000 },
+	{ .reg = HHI_HDMI_PLL_CNTL6, .def = 0x50540000 },
+};
+
 static struct clk_regmap g12a_hdmi_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -878,10 +912,16 @@ static struct clk_regmap g12a_hdmi_pll_dco = {
 			.shift   = 29,
 			.width   = 1,
 		},
+		.range = &g12a_hdmi_pll_mult_range,
+		.init_regs = g12a_hdmi_pll_init_regs,
+		.init_count = ARRAY_SIZE(g12a_hdmi_pll_init_regs),
+		.flags = CLK_MESON_PLL_ROUND_CLOSEST |
+			  CLK_MESON_PLL_NOINIT_ENABLED,
+		.prepare_lock = g12a_hdmi_pll_prepare_lock,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
-		.ops = &meson_clk_pll_ro_ops,
+		.ops = &meson_clk_pll_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&g12a_hdmi_prediv.hw
 		},
@@ -890,7 +930,7 @@ static struct clk_regmap g12a_hdmi_pll_dco = {
 		 * Display directly handle hdmi pll registers ATM, we need
 		 * NOCACHE to keep our view of the clock as accurate as possible
 		 */
-		.flags = CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
 	},
 };
 
@@ -915,12 +955,12 @@ static struct clk_regmap g12a_hdmi_pll_od = {
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&g12a_hdmi_pll_dco.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -933,12 +973,12 @@ static struct clk_regmap g12a_hdmi_pll_od2 = {
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od2",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&g12a_hdmi_pll_od.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -951,12 +991,12 @@ static struct clk_regmap g12a_hdmi_pll = {
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&g12a_hdmi_pll_od2.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021770;
	b=J0brEAczu+XZC6cP8KPu4HUj05EHe+Mlt10hbebQZcSuB4ARHbh4Dbxby+BwYSkDftMO
	 dfpvaSqY12Lb0BOZWHUD+KB4sLpp4SoWpYiXTNAJflbajh1FRUAuPiyr2gRSXlgzlwi/H
	 9fX+WSGjioyHj42z3jckEV9RE8N4Xwsik4D37YH4U53FBSoJj5UYoDl2yQqj2Ku7EazY+
	 tNuGhec+DzCtCxHhGR7JvuzzKgX4icouJJn+GuhtBIgYVMglytlauyUaP0U4YuFTD0Jyw
	 kKiZdps6GUj3twIL1fTLyKa3s/25zatCQc9oJCh9dmSNDfCzQ9xIWIohdbkTRkh8zdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021770;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xi9iqb7V1PJ6WYrp/xHtGvax6jXtzW+XUztJ2Z/IlFU=;
	b=b99rcjjZwFxDw5+IROuMq4hC9RH5ueYlC+RmT6BDNGCnMVFtwBGeYUpktN7Ib66cHLtS
	 aC8uouJb3gUZLGKIfMAp5J+pQ3FBogM9s4gt7V9Zc/9AconB2Wg8EgZQokeVXMrdu6j4x
	 VFPwAQExFGe/F0+She9wDEWpZgl7FoYfa6bO4KvF6VkOrdxtJAjQVHUJOY/JQXFt9EXbl
	 I3k6pj2lD8jmQIHCQ0zuoH83LaUS9adL1DytjUrT/5fLf/8d6SKxwiHkXpjL6ky58R5Vt
	 Udno0GrQt35eKFDgT8HMHrrHnbSyH+uL5EyykNgTVSy3xzH+Gk+64NDv8/9LkqYhCwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Atpoo6WG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98746606A327
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 20:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Atpoo6WG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021770;
	b=NiHoDcAD2M0cuLIZ2VuvHAkfQ/le+OEkASlZiqJ4kDgguRjqZEkOXWrdDCGsltcf67Q5
	 /M8sh+4Qz86wJ3ZLy6ByEKp6KH5QA9K1BztbrgHhZ0uGVfyolHNB46TVf7C+rVpGq8aSv
	 JMBbY+ka4w8ZO3aaAXufrjY9SRCwg+30kHhbpok/m3sPsow5mz92LR4mQDLQGWu+b6oML
	 5mFgkPJ7kfENAZSvuw+Jgicak78nDxfOqL/g1JCBNvhOM8bVB/WZ7nA9mre+snBu83Ev7
	 AcNfm/W+5IuxggjlTq66jFosb+Je7/1XW42Wo0OlWGkjr6IryLbXCbjs1Q5lNPbKlqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021770;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xi9iqb7V1PJ6WYrp/xHtGvax6jXtzW+XUztJ2Z/IlFU=;
	b=1N6I4jczxXghHcOUnZNoE3Kwm2S9InLu5a+Tjp8ysSqofIUS+89DY6OijkiVu3M3GuFw
	 AA5xemZ4JVXevdcvj2Oxi2hEYB5wixHp92jAYKdgq6gK0ZP35oHc+4UqOYi2GVk6XUoNT
	 TrXiVI5fWBdPS96U1jkIaze27aGsoaZRSeyf56PVBtcu2PgCGaj5MKIEiXGQ7BlQLBh+6
	 S4NQvY0gjBT8y1fDrnAvTDESuRKdZdXYwo2+ikbRaj8t4creUHgn7nAqe7wGEt3beoN+/
	 zmYv4S5hNMXPGgPqc9xwWuYdPgN1oliHjKsG8sBizZjvvhrBCNWLg9QsYxHKmDenj6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 99ED81F01567;
	Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021770;
	bh=xi9iqb7V1PJ6WYrp/xHtGvax6jXtzW+XUztJ2Z/IlFU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Atpoo6WGbVYa2KWBEqtDsISSevWrkMMqDvO8pj6jhE6M2f/AiCwGqdMBOyfNggchK
	 Hy3L8+OrHybqHFgDIt4zSDP5TwRvJxnj60cFNMVqSlrQYU3OGYOHYL+cpFt9fKgDzh
	 zFWSmhpXdguxw3bazoBMkHHKS7ZUMyrF4lpCJslSioNOhRFnkLvIbp1f2hI8j+HJ97
	 D89thbPklT3FC9ODUoTvULCjfpMnRGFw6PdALxAqoU1LJNRBjbtZXm05MeW1wZU6/e
	 V2rSXf6U3kplflt+u5+ZJsNi+BeRNL5Xzw4ec+5IwtHxetsslErsi7CIBW6bh6ODIC
	 QwM6NJWGvCSjQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 240D652A99;
	Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:53 +0100
Subject: [PATCH RFC/RFT 10/11] clk: meson: g12a: enable rate setting for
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
Message-Id: <20261211-aml_pll_clock-v1-10-2c8087f6b0f1@aliel.fr>
References: <20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr>
In-Reply-To: <20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4721;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=AaFIgFzvOma6+p6i5qRuPY1wfBGwlwwvdZ+Wuua6pu4=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMgvOmCPdTqRtunOKwUG84PP9g4/x4e8knL712T5q9+
 36b5XLOjlIWBjEuBlkxRZb+uZYn3l0+eubrHvUUmDmsTCBDGLg4BWAiu78wMpzUPClQra295/Ax
 6dNRBwNvJn0u0tkeZJYt5qxT/ypFu5aRocWg8nTO2RWH4/PdLvIVvlh/RmJX8bIm9ZmuZ5c3/dq
 xkB0A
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

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/g12a.c | 55 +++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 47 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index 667ae27dcadc..969b6e9d1003 100644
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
@@ -878,10 +912,15 @@ static struct clk_regmap g12a_hdmi_pll_dco = {
 			.shift   = 29,
 			.width   = 1,
 		},
+		.range = &g12a_hdmi_pll_mult_range,
+		.init_regs = g12a_hdmi_pll_init_regs,
+		.init_count = ARRAY_SIZE(g12a_hdmi_pll_init_regs),
+		.flags = CLK_MESON_PLL_ROUND_CLOSEST,
+		.prepare_lock = g12a_hdmi_pll_prepare_lock,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
-		.ops = &meson_clk_pll_ro_ops,
+		.ops = &meson_clk_pll_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&g12a_hdmi_prediv.hw
 		},
@@ -890,7 +929,7 @@ static struct clk_regmap g12a_hdmi_pll_dco = {
 		 * Display directly handle hdmi pll registers ATM, we need
 		 * NOCACHE to keep our view of the clock as accurate as possible
 		 */
-		.flags = CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
 	},
 };
 
@@ -915,12 +954,12 @@ static struct clk_regmap g12a_hdmi_pll_od = {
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
 
@@ -933,12 +972,12 @@ static struct clk_regmap g12a_hdmi_pll_od2 = {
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
 
@@ -951,12 +990,12 @@ static struct clk_regmap g12a_hdmi_pll = {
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



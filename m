Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021769;
	b=lpH2jXYR/zcfQVBBouicMspS1jd0xtrxKWxNu8LTPc4bbUnZSL3KaFZONrZtvpM0dAdd
	 ZxpaY6p2452YXRP/9EJ9xkjY++a8p4LSj4q+huQ8+L5IpW1Uo47ut45b+qUIEtI+3STwh
	 0e4lRvCgpB0uFmj2vlu5Bygk1BzC1qjDm87rnfSKqUue8U7x/nXkRq1x3F+EZZmLm+Xf0
	 bj2qnb59qJ5OUhB2OLTp3MCCQyp/5hqfG328rJOx81kwPffd8dtV8/83ovQ456MdZV/QA
	 OxlM1TQAJgBvVwGltQJeMXtg/OCduUDha+lBkUADCMdA9bI0hrKtOUZjIQViYEoQoNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021769;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XLiswDqN+NMrMFKdSlO9y6InycJ18GzOQJiiPIrKVGA=;
	b=e+DyQCZW9J4jfCzpC6Y92hkC2ANCPP6g6B2MT8/SRaeps3I+DzOx7mpEdrtenBFAtmsd
	 swsxD+UCT6iQsuOHbPaG3PgL5ZRXBrFmquX3nX/zeIKN7GyVXs8Kl9DUxRyRi61txzrZX
	 RnEFEhfGLjvkEpRr3zSu8zYAQhei2aS9i0bgvrVrLagmhKHFuilwrMgb+GwqBKXGJsXI5
	 T6cfHZwsZYq0W1UBP0cRU6ejb4jsAzB6ISoJpCx+1QAKtGA5JEXyIMEjzlQe8Ysi3Z7W/
	 vPpP8OxcDEyZzZyGHCs840fd3yGTJ0nEew5dYrFUC4foQMVVWxAzc4yUUGJOBoR2jqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iI/LYSl4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70361606A32D
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iI/LYSl4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021769;
	b=vKJ8kPb8q4nVlefcfiElT2QzlEidVYWUo16oxrIGqGCb6i8hjvqQ7OatZgQIqXaXZ77E
	 fXFRaBT4/rz2vy4Bmld9kjC9BYtESqb4suMEru+M2rAggrw0htWd6SJGci+ofhM8X/lG3
	 E2exlaLCdFu7hXsMZ19tjo+IvnL7rvYK4pYP691BbFomAY+f1gqXtHwU3fHryyOi/mCkG
	 cD8cXtoqPsulDCY+4B2TDCJMgd5GIOzDHryUChDfLEyvmZTcjnjaRwM8T1Wl54vfru2lb
	 jIG6XS5sgTApFzm/oW/RTaPB5iOk3R+sZhbhqVmHBlRyWTSOlbMjqfDnUsLPRQGavqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XLiswDqN+NMrMFKdSlO9y6InycJ18GzOQJiiPIrKVGA=;
	b=2g61KlZRERwu+FOlT4F+BzRQdmFy43wqd6/nxd8zHLW0SzSVnKYaS8zS+LqmWcPsWDq3
	 qCaTR0vJAMu+SMXYzw0+5DFmjEKuVgo1aRmmd364s/px+BarH7EV1zbw9P3tuaeJSV5w9
	 /WghdNQ6Wk7odErjOCbFbJnpoUWmv+/QTHzQNetcX29q0kNY988C4l4Ucwvu7m9Ikx/H8
	 exFysR/F0KJ55dzoMSv7f8Gz+WohdihpjZq8hN3j/BlAO8tQGjod5HJqNkjf5zP7EV9Fk
	 g5xzuaFTmWRmpm4GO6FSgRCZTeq6GDdvmaqAEYH4VtyEHQNnRbSAjhHtLaLqjVIRXLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 69C6F1F01567;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021769;
	bh=XLiswDqN+NMrMFKdSlO9y6InycJ18GzOQJiiPIrKVGA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iI/LYSl4te7aYRLsr9gOGPoBmxG/CxNKA6OGbxNExf+TeKX53k4OCnjsg6uYMyuWq
	 ZQyIilFyyx1SQXyaiSM0sgy2MTWN7NrmVAo3S3U9QwbQkcILM5v+/PmMEAYBkCjP5H
	 eV/oTeCkCnvALjvDQxIVaSVwIt16EdZ8Wd1nrNJHwJkp8tXnZ4QZyqqKNbYY2OANXV
	 Eii/AWLxb8HYfjffcrCESrecDhwVwFSWmInvkCAzaod5RCAXXXgLwLGklshBy3daYf
	 5ayXPOlgL0yUsA1QD0gZ+62KXiv4ZZ289jXuIa7za8JAyCREZ+vxuMcKObLh0l6znk
	 VCHvtlddafztA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E8FAF52A86;
	Fri, 11 Dec 2026 20:42:47 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:47 +0100
Subject: [PATCH RFC/RFT 04/11] clk: meson: gxbb: enable rate setting for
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
Message-Id: <20261211-aml_pll_clock-v1-4-2c8087f6b0f1@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3897;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=IrvPjPUbSFkor3uds/TszxMYFCHhHQtX/gfYVHTT2iA=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMgo350ngmhpepjQuuWfL93L+7nrnp6KWPX6ZvanE5X
 usqJbq9o5SFQYyLQVZMkaV/ruWJd5ePnvm6Rz0FZg4rE8gQBi5OAZjIvEJGhjZ7rdgHhwV2mdUz
 rZywV2anbb9uY+vW5wbtJd6POjJU9Bn+195wisjXZnCdp5vGwL+7+rYIg7WYvYbs90u34s+9l7r
 CAAA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Currently, the GXBB HDMI PLL and its output dividers are registered
with read-only operations, leaving HDMI clock configuration to the
display driver via direct register writes.

Configure the multiplier range, initialization register sequence, and
`frac_mode` parameter for `gxbb_hdmi_pll_dco`, and switch it along with
the `hdmi_pll_od`, `hdmi_pll_od2`, and `hdmi_pll` dividers from read-only
to read-write clock ops.

Also drop `CLK_SET_RATE_PARENT` from the output dividers so they can
scale independently without always propagating rate changes up to the
DCO.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 37 +++++++++++++++++++++++++++++--------
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 69ba06c367f2..e33d35505692 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -233,6 +233,18 @@ static struct clk_regmap gxbb_hdmi_prediv = {
 	},
 };
 
+static const struct pll_mult_range gxbb_hdmi_pll_mult_range = {
+	.min = 53,
+	.max = 123,
+};
+
+static const struct reg_sequence gxbb_hdmi_pll_init_regs[] = {
+	{ .reg = HHI_HDMI_PLL_CNTL3, .def = 0x0d5c5091 },
+	{ .reg = HHI_HDMI_PLL_CNTL4, .def = 0x801da72c },
+	{ .reg = HHI_HDMI_PLL_CNTL5, .def = 0x71486980 },
+	{ .reg = HHI_HDMI_PLL_CNTL6, .def = 0x00000e55 },
+};
+
 static struct clk_regmap gxbb_hdmi_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -250,6 +262,11 @@ static struct clk_regmap gxbb_hdmi_pll_dco = {
 			.shift   = 0,
 			.width   = 12,
 		},
+		.frac_mode = {
+			.reg_off = HHI_HDMI_PLL_CNTL2,
+			.shift   = 14,
+			.width   = 1,
+		},
 		.l = {
 			.reg_off = HHI_HDMI_PLL_CNTL,
 			.shift   = 31,
@@ -260,10 +277,14 @@ static struct clk_regmap gxbb_hdmi_pll_dco = {
 			.shift   = 28,
 			.width   = 1,
 		},
+		.range = &gxbb_hdmi_pll_mult_range,
+		.init_regs = gxbb_hdmi_pll_init_regs,
+		.init_count = ARRAY_SIZE(gxbb_hdmi_pll_init_regs),
+		.flags = CLK_MESON_PLL_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
-		.ops = &meson_clk_pll_ro_ops,
+		.ops = &meson_clk_pll_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxbb_hdmi_prediv.hw
 		},
@@ -272,7 +293,7 @@ static struct clk_regmap gxbb_hdmi_pll_dco = {
 		 * Display directly handle hdmi pll registers ATM, we need
 		 * NOCACHE to keep our view of the clock as accurate as possible
 		 */
-		.flags = CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
 	},
 };
 
@@ -360,12 +381,12 @@ static struct clk_regmap gxbb_hdmi_pll_od = {
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxbb_hdmi_pll_dco.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -378,12 +399,12 @@ static struct clk_regmap gxbb_hdmi_pll_od2 = {
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od2",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxbb_hdmi_pll_od.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -396,12 +417,12 @@ static struct clk_regmap gxbb_hdmi_pll = {
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxbb_hdmi_pll_od2.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1



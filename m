Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972675;
	b=21D/OuD3oirmFmu7mEe0Gjxa0EJDOn148BGltAP7kZmBAoB5GZSk9D0+aaKqZqaoZiHY
	 3n/2ilzI3goV4su5hwRTtZY3xuREL76LafTDwu1uFLsiaW0E4i3hIu7UOW0o6sVhSs95w
	 qZ95mTUdSRYvnCxs/Ia9ej9CvU/46/HkL7b0VC1ndcu38yJvFHM0uAZY2vtWGDPs0n8vW
	 woCAo2yf1i7gfxFI5Rcp6Y3RQtkjbUZ0vygODUldGDmaqYic7NuBNujoTbdxoCvapEMYa
	 cULjQXFuFo6Ql8dLydif0tn90HN13UzJs+JNpcPYsbA0bAsloWr7f8VrzI5GYPOhrdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972675;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vqg7rmn0tlpZ6Qss90j5iDYQenH0tnsr5D7ufHK9pVg=;
	b=zHvZeRfa+hnXqi8vkviDLrbYmQwEdUmkfhfxlXaqH9pXSTg6RYRk7eVsFMq+vnJot+8c
	 vI8wfF3w3KgmrOvbqRuRF3lBfr54EAqx7v3OkRQQPjKyIGh30WeipTrTBPsk3P3EUI0M0
	 190YBnTv3EAytb+IYMd5lgu7prQujmKxupxK+s3u8fVoRvyYe1OVhR90vdAvmPVPtMbTx
	 0nA8JIfksGSos/hbscyRNLy3hcrDm5FP9dSVOYD2xFlDzpBHEzzzyg/7EaDRQ4QNJUcw2
	 jF5IUWLTtg9dh0YVxlvyEXQvIKNu0QTgfzQXo2i/eMn85FFpdacV0QYoN2izQBaP9lA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJt1MWaH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24048606A693;
	Tue, 22 Dec 2026 20:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJt1MWaH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972675;
	b=fBvdeLIQnS5GqJae0WNSVM06UEawrd/OmSCjYcX4BvRbjKI9pBrq+jhNyE65XXNnoQ8P
	 Ttlq5sFazaeZUwaLM6ajswVo6+cgzPS9trhSrA4qAjhKLi9twYNY5lmelLNlplOmkvboG
	 j26vdCOZLOe5TvVYs6GFDGKnc3Wodc+XKXHj93KrquhyhLpVgOvE16rMMHBsoUTO0OsIz
	 58wQ3ST91mhb7lxpZdG8g052J812vmhJwCOriQE5/fxdWpiC9erY4TGo9pnrTjQQ6BCog
	 Eof+K/cZcm4dUGO3Mih53tbHPR+XmSl9lO7VvJ6Fc/cUWo5qEOqWKD6nP5uGPF+etUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972675;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vqg7rmn0tlpZ6Qss90j5iDYQenH0tnsr5D7ufHK9pVg=;
	b=h7rXtT5ov4afiC/uskeTMD4Ef4ulfaJJK8CxDMvk6fG0BMwWFzTZDy90ubHdGhluRv14
	 Oe+HEYm4I+Vlh+ww72rNTxQX39oFGymtHQXJ/5BRmiihaar0/Vs/w8F05YQ1n3LfQioOS
	 WRy6I+lkKCsCScgRVfL7Dkjyr5VYcJadh5fo8Jgj12Or8DqPZqLuqF4Cq5nr3d/rrZaMY
	 jRNZByxCsSyjAyc6ORLnNdjW4WaYY3QGAQ52z4d+e3JFHu6cBovKqcSs0NvNb9HCY1kFW
	 x4E8oDCQY7yKv4aDVLQA0+oyymi2LFo5/RVyFkgR9R59RK2wXZqDDfM1GqXV0l+ziTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CFE8F1F00AE8;
	Tue, 22 Dec 2026 20:51:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972675;
	bh=Vqg7rmn0tlpZ6Qss90j5iDYQenH0tnsr5D7ufHK9pVg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DJt1MWaHK6wlaC1b1LJXIpwEZM5WTt2w9O9EnaEKqFFoyP8/DYBaG14Lh1nvRb8ST
	 wncr2nAPv2rNevDdBYdjUPMhifPnmDxbHd7+P3Jl3TRLQrqjY6xHOF1Cp3W5POp0MG
	 +ROv4jfxlRPZhhLbPJmZnaixR5z8KFuVCI3M/pOHVyX0IHRIj5BkD/HGdxQgnesgET
	 JdoRkFSHz+9dQaXkPggoKSALfEdH64cmS3S/bPov8xBtI84Aq3qA0eCZD4oUZdXwBd
	 RTxk1QfLZSmGgjRtFQiqMqW7qBye4rFBOSQK8JUMRC97tFVxjIxCNRDAlDYzQ8sIfx
	 qWmz7auKomxWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 551C056AED;
	Tue, 22 Dec 2026 20:51:13 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:22 +0100
Subject: [PATCH RFT v4 10/13] clk: meson: g12a: enable rate setting for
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
Message-Id: <20261222-aml_pll_clock-v4-10-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
In-Reply-To: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5154;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=g48+mHQ87shnFSKPqaxnbCj4Kys8AHihwwo7j1hNyw4=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWo51TbKvaJQ5MnnVuyVJx7WXzLhh/nfY2/q37/vJS8
 fSdkjY3OkpZGMS4GGTFFFn651qeeHf56Jmve9RTYOawMoEMYeDiFICJ9Cgy/I98/rjKbHnCt01n
 PFoPOSl0pS7m/vm08t7PYtX5CbyrbwYzMlycwKdtcPLqP68jvw++Whih7aA8v3fdzU9JdcUTzi1
 PyOIBAA==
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
 drivers/clk/meson/g12a.c | 57 +++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 49 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index 667ae27dcadc..b403fb3aeb73 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -851,6 +851,41 @@ static struct clk_regmap g12a_hdmi_prediv = {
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
+	{ .reg = HHI_HDMI_PLL_CNTL1, .def = 0x00000000 },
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
@@ -878,10 +913,16 @@ static struct clk_regmap g12a_hdmi_pll_dco = {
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
@@ -890,7 +931,7 @@ static struct clk_regmap g12a_hdmi_pll_dco = {
 		 * Display directly handle hdmi pll registers ATM, we need
 		 * NOCACHE to keep our view of the clock as accurate as possible
 		 */
-		.flags = CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
 	},
 };
 
@@ -915,12 +956,12 @@ static struct clk_regmap g12a_hdmi_pll_od = {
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
 
@@ -933,12 +974,12 @@ static struct clk_regmap g12a_hdmi_pll_od2 = {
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
 
@@ -951,12 +992,12 @@ static struct clk_regmap g12a_hdmi_pll = {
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



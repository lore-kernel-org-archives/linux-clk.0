Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531859;
	b=p5I7qZV//cBLFXBjcAeq47Ax550PFe8+zJ9iUlMsb58+LC91vs8A8vyZHVL+xV1+rI+T
	 bAZhNRgTqjPu726jbHwJNidnYxfDAXNIoU5OUAKEV5fvK0fTnZBTuaQKRbTvltsTdtA0m
	 /Mp0JYnbBHM7AkDITM4QV6OSLCWrg9FqvjFQYBElKBGVIFTlcBSNPLhJaHN63A2i9koX5
	 NF+BafeMY2nvLQYbHtYcGWyc8XBAaVlUwONqBtyivw8Z5IE5kV4S+f2s/uzfkYlrNLuFa
	 cYw8blqEXnAXu4BtD93q9jFScBfW9wN/LTD05L0MFDpVb+Eye+P039XIxLK+j6gyhzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531859;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lGA23DHPkW7W1hpTE7qF3XOnVFm7c2Pgx/eDBiSLrqA=;
	b=SKLAONOvvQVdFEwMmN2vQggBV1g28ZBwp3PkydB3nJvLRYE8+Hhe+U8+2TqrSTZZGbcP
	 FOFO4apGGBdEA0vbPmnp7US0j3unCGJyzY5yYFIx8GZSSJZL9QBLzRrtJOGiOwsjrgA13
	 oxREJlPdwCWicdnBUbWkR33bQvU8xWu4DWEyInysIECuA2pxBfpmaL2jV1KYxa4wYHa2/
	 ZNUSlqLEhGNc4FIW925gJlI7ksasQ/ooMGM/8G/8TRj2RLGfOEQ+yJ0srJcrE/TDFhCT3
	 ypruDsJ/FKtBpt55K/qqzTv1pdcnBVy2bRFXulRN8Eg0gIo+t0nudt0GzAcg4YCriSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKgLyZ7q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943B8606A338;
	Thu, 17 Dec 2026 18:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKgLyZ7q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531859;
	b=25O7H0E0+CXDQraBnamlgFBbKDTIYw3A4SK9q7BxQ39nalN7Qt42tuBI1WXoQj7W6TFE
	 1wSHnsSvWPm4P+K4SZjPD3AAS7mMVlFmXgltKIzUi3+/Csob0WL6gfyTpl+WxClMUTIFP
	 E+ylwbIHm0xamQ7cwygAyYnvxRD/i7krSbTsRMMxikz6rXPpYoLGQbcAsxE0Tpvfd056f
	 L2H+Tez7GEYYjAeH/FkrY6lU6nYJ75kTEapIEI2PP/ZtMdd4afehcypc5XgviOI3eHB35
	 0N1GJlqodoFwcGIbXK9FecdYWKPtwdIpfGbani9zimvFque1Z+bSiMQ7m0lKXS/OiJw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531859;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lGA23DHPkW7W1hpTE7qF3XOnVFm7c2Pgx/eDBiSLrqA=;
	b=U1ap9iyL56fCVg7J2wvJiOn+h7M2FgK5BZbCkffwHixaDIfTyk5+UpFf0VdF1eGxtmvs
	 xB2yOi4sl1w+yeu6cZ7qhKAT36i3LNzDsHeps4ZIjSuYRaNYvxrW/DcRNWeaXxIc8ROgk
	 401/KNEYZaC6gFb6crfvG/++I/B/tcDC5Q9+lMaklJeS1zI4fVq7P7eFUIrTcF47bi9Cm
	 DPrWGvXD5bD89AyK/IhRF9pzToArH6zfKxXVYb3m3tENlLhVASplK/ebgDSDuOt0VGX6w
	 GA4sxcSR3FdgZrHdr5+o67KpxE1VNhHtSKa6BTEELqFfZMhpnwTTcplXtaM3n1qDxmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2CFE61F000DD;
	Thu, 17 Dec 2026 18:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531859;
	bh=lGA23DHPkW7W1hpTE7qF3XOnVFm7c2Pgx/eDBiSLrqA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LKgLyZ7qFHUoHj2u3h01/3G9VwkAk3tInu7ZlJNDBJO3eyA0BVoxtqOtFCJ66BOOx
	 lsNZGWbVR4LVPLM/TZqsCTobxJSkqNF/5kz3tNpuvy7OT0l/cAkhc8npHzktVuqlzz
	 Jcu3yxibEkX57XahjUzZ/+FuZuYdaXKB6/2fn1eX7Fehk1d+4RtDYnyIOlZxO8rWBO
	 EuWBJ5dcpCn4cRnB/ZjdlAVfVJRilN9KqXIO6DJpMeM751H81WYpOXMzjGXermFOEN
	 UJHCvZVCNCz3SjSyBX1fzMncTFGIva3xQrAXg9MS3pyx3pv8oXhHyVyOo1nwgstxe2
	 qSvrtpnmieTBw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B2014411DF;
	Thu, 17 Dec 2026 18:24:16 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Thu, 17 Dec 2026 19:23:53 +0100
Subject: [PATCH RFT v3 04/11] clk: meson: gxbb: enable rate setting for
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
Message-Id: <20261217-aml_pll_clock-v3-4-a4a73d5a8d9a@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4413;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=53P1MLu/JS9VFxKsPehJfV4ajxDI87JnCOriphNjMeo=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aKxjG5A/esNP4fNZWJfvyuxnd1uPdJ5d2JjzukNBZtX
 vl3hu7HjlIWBjEuBlkxRZb+uZYn3l0+eubrHvUUmDmsTCBDGLg4BWAic/QZ/tk+3GO4W2jaKoWW
 VMVF6j/EU+ID5jP8EXt3Tcnw8KnjvPkMf+XWVb72k990p0jdJXD15W1BKbdN5D6qyU1r3prnL5K
 9igsA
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

Now that init_regs is set, meson_clk_pll_init() resets the PLL and
rewrites HHI_HDMI_PLL_CNTL3..6 when the clock controller probes.

The bootloader may have already enabled the HDMI PLL, in which case the
display it set up keeps running until the display driver takes over.
Resetting the PLL at probe time would interrupt it.

Set CLK_MESON_PLL_NOINIT_ENABLED so that a PLL found enabled at probe
time is left untouched, and init_regs is only applied when it is off.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 38 ++++++++++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 69ba06c367f2..243505f9900b 100644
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
@@ -260,10 +277,15 @@ static struct clk_regmap gxbb_hdmi_pll_dco = {
 			.shift   = 28,
 			.width   = 1,
 		},
+		.range = &gxbb_hdmi_pll_mult_range,
+		.init_regs = gxbb_hdmi_pll_init_regs,
+		.init_count = ARRAY_SIZE(gxbb_hdmi_pll_init_regs),
+		.flags = CLK_MESON_PLL_ROUND_CLOSEST |
+			 CLK_MESON_PLL_NOINIT_ENABLED,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
-		.ops = &meson_clk_pll_ro_ops,
+		.ops = &meson_clk_pll_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxbb_hdmi_prediv.hw
 		},
@@ -272,7 +294,7 @@ static struct clk_regmap gxbb_hdmi_pll_dco = {
 		 * Display directly handle hdmi pll registers ATM, we need
 		 * NOCACHE to keep our view of the clock as accurate as possible
 		 */
-		.flags = CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
 	},
 };
 
@@ -360,12 +382,12 @@ static struct clk_regmap gxbb_hdmi_pll_od = {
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
 
@@ -378,12 +400,12 @@ static struct clk_regmap gxbb_hdmi_pll_od2 = {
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
 
@@ -396,12 +418,12 @@ static struct clk_regmap gxbb_hdmi_pll = {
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



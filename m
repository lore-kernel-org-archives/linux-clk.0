Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531858;
	b=DEGUEh97yuHkr5Kf/vcqWRTljrckYqmxAgjsSViqDxc78mTWabp9u96NjoKhmWyWehac
	 2s44S5pNEBSy2P3eMpufWKGVQo/WW+SU9ryQPB9GRbopkOyaCB1GgLjDv5qkyGlpdfDzy
	 g2ALqOcz1bYPfUgR0QMpXeUmZehxl9qCMqrqwbMW+daiME2XTVTv6q/DyMxSNZwsB0EnO
	 yuQROkZNyfqYpA0a6JZ2AqF6TwBz6ZrW0iJN+PmX9Lu3bOv+EogS716oshz/ENVEgITsr
	 iqKvGMg+AWEfFnhQRoNLOBa2zlIUukwOn9mDlgEw0IxjPmzbEL2w6cNp9onXi5WS6mQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531858;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=r5XnMarD2eoKhLT3yAOE/acZ6hZEBn67sjWPtm2vqK4=;
	b=WBr+jTFtokhPpw+S8Q2eyktA+jdzOgKzaDmsdzc3dOJccW38x5EB1OBaw49kujCpEML8
	 3TVsXoI2EyjKVj+CMVVeMzRAstpU3/uL0Pu6WspZLQQs0hU1ndcCg1bsuH1OIA8ZCmoNL
	 wIgskCCbwm1Bxe6bctSX2UGKItJpB3ce29XJmid1pkH6CUcKXjrHsp4lcaBWD4TIwOesZ
	 g3v/zW7Hb4UTiDQT29M9krRyA4k98/wifJdXi0QbtApU5GJpP9BO0YqgRPFsYX9wqx5Rc
	 pd/pSoHmCtC4Vd5aQ/9R2YHlt5m/CcXB5OZcvJkGfUsw/zpVqOnSkmVSv3Si68o3cVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEZngOhg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4CF606A323;
	Thu, 17 Dec 2026 18:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEZngOhg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531858;
	b=12Ek/XZMlKL5g4UHuuNKnN7j4ykrNyDZ7aNguoZUJH8YWgNe4ItZNv88WgI3PXqI3bC3
	 hkjp+dSutJS6k4a57qu1BEpqCjBnefnkCR6EewbnJI0XUl6vUUgI9RP4ya+6xhRyggJTa
	 OH6BimagYQnssPqKnockRZoSAfNTm0/rRwELPvxUVwTnhAL1ZfDRdvm+uMssdWp6NcneC
	 4x3U3DzoQZS6XIX+FGViPKgHC44Beb2I+pNgv9kJk4AaQjY2mqsNolBADZqy1ACc2xoMT
	 WrfW9KL1YYpr9/xopCznZ5D7R4ww7w08YBKEVD/bC09PhQYsBSYkwOti+oAH1Koci6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531858;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=r5XnMarD2eoKhLT3yAOE/acZ6hZEBn67sjWPtm2vqK4=;
	b=viki+5TL/jXI76t22fUDVVuV9hJMB9SJvFOOljip8AeQ3Eb/n4O4JsLuTP7UzZOLuCwa
	 fiWhdbMVV8Y185IrELyKhzQvmkMikT+LWdDI+0AmuGII2uXb4/xWvj3MYF0AF5ctgubB7
	 U9buGbZkHbkW32InE+92IYpUucZ9wpgyAz6Waamdm7va9wk3vtEAgDhEkeoclqzKuMv62
	 mrFEoUtfPd/hx8mU/kzo3/d8syjyDKENWoOo9SlCIFhjlOnBhQM6ZWU2TEj62IpXKTOox
	 sz5/bNun14/nI0pjyFAg+csnBcMud0P63EtSqL2AXMO7qpgR+nt/q8TVZLlkMFdzeYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A7F61F000E4;
	Thu, 17 Dec 2026 18:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531858;
	bh=r5XnMarD2eoKhLT3yAOE/acZ6hZEBn67sjWPtm2vqK4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jEZngOhg5JzYdIzJXdBuax8bVVh1bAU7A/jm+fwLPKiB37iWRNllEGh85a2pNOmiQ
	 M0ZvQ3++ntV1Vti00EptOBF8zzGI8iVL6km/r9xU1CxfCfSBMsynEtb76iiQ88I7Xc
	 St9GyGjhG8/eq9G0Dl7yQ6W2lPPY8fxmqFmAl5onmhm+grAsUdMcj76jcqWMO5sB47
	 oyZ9AeZCq6zoxUwYqzU9PlhQxZFzEy27e9nS3x1qManYhiG6Vqe8Anr+k/+ZxJGYzB
	 pqbq/ICsbKs2R1xYJtHvEJCTYC2YsK/uJerwX6GI4dwAyNAfVrHC8P1xq6IV41ofgc
	 0gE3qROUdcDtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EDE9D411E3;
	Thu, 17 Dec 2026 18:24:16 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Thu, 17 Dec 2026 19:23:54 +0100
Subject: [PATCH RFT v3 05/11] clk: meson: gxbb: enable rate setting for GXL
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
Message-Id: <20261217-aml_pll_clock-v3-5-a4a73d5a8d9a@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3996;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=DFcz2em5kUPAqBNav+C6nG+/B/cPDeBJgonncyAxuig=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aKxvHmoN08WUqHy3xyNVoPSoRxrdrOZ7hM7tyio/zOp
 0u5b/l1lLIwiHExyIopsvTPtTzx7vLRM1/3qKfAzGFlAhnCwMUpABOxSmZkOHl3xTIjgXqh+3Hd
 donTLx29pjlD8FlLp/tqne9Mt0omLmNkeBhwlKO8dNdhEYlzFeuu+vknPCj+cLD92QsHxr33zPj
 +8wMA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Like GXBB, the GXL HDMI PLL and its output dividers are currently
registered with read-only operations.

Configure the multiplier range, initialization register sequence, and
switch it along with the `gxl_hdmi_pll_od`, `gxl_hdmi_pll_od2`, and
`gxl_hdmi_pll` dividers from read-only to read-write clock ops.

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
 drivers/clk/meson/gxbb.c | 33 +++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 243505f9900b..10ffcbb72b2b 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -324,6 +324,18 @@ static struct clk_regmap gxl_hdmi_prediv = {
 	},
 };
 
+static const struct pll_mult_range gxl_hdmi_pll_mult_range = {
+	.min = 106,
+	.max = 247,
+};
+
+static const struct reg_sequence gxl_hdmi_pll_init_regs[] = {
+	{ .reg = HHI_HDMI_PLL_CNTL3, .def = 0x860f30c4 },
+	{ .reg = HHI_HDMI_PLL_CNTL4, .def = 0x0c8e0000 },
+	{ .reg = HHI_HDMI_PLL_CNTL5, .def = 0x001fa729 },
+	{ .reg = HHI_HDMI_PLL_CNTL6, .def = 0x01a31500 },
+};
+
 static struct clk_regmap gxl_hdmi_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -357,10 +369,15 @@ static struct clk_regmap gxl_hdmi_pll_dco = {
 			.shift   = 28,
 			.width   = 1,
 		},
+		.range = &gxl_hdmi_pll_mult_range,
+		.init_regs = gxl_hdmi_pll_init_regs,
+		.init_count = ARRAY_SIZE(gxl_hdmi_pll_init_regs),
+		.flags = CLK_MESON_PLL_ROUND_CLOSEST |
+			 CLK_MESON_PLL_NOINIT_ENABLED,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
-		.ops = &meson_clk_pll_ro_ops,
+		.ops = &meson_clk_pll_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxl_hdmi_prediv.hw
 		},
@@ -369,7 +386,7 @@ static struct clk_regmap gxl_hdmi_pll_dco = {
 		 * Display directly handle hdmi pll registers ATM, we need
 		 * NOCACHE to keep our view of the clock as accurate as possible
 		 */
-		.flags = CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
 	},
 };
 
@@ -448,12 +465,12 @@ static struct clk_regmap gxl_hdmi_pll_od = {
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxl_hdmi_pll_dco.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -466,12 +483,12 @@ static struct clk_regmap gxl_hdmi_pll_od2 = {
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od2",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxl_hdmi_pll_od.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -484,12 +501,12 @@ static struct clk_regmap gxl_hdmi_pll = {
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxl_hdmi_pll_od2.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1



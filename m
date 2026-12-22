Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972673;
	b=gBCxK4onSopHrhxpeanKEyZ5RZe1PmP4z5dVnxaSh44xNt0C4B3w+XwdxHArVtWQiuqU
	 fYD05Yb58Xz9ZKp3SEWmjCRIvgZX7uBt5NzkpGMk0poQ30qdAG1QAcwjD3Chq4QHd1qWq
	 /5KLrK/keZ4yie16Ku3YaeePf1aY9avck1oiRAFUaX5RI3ftBjc8pYCF8226NPjovBQc6
	 0KG4jpBbbVGybIba0EaVK/CvHWvdYj7PnlJNnoi915n3BCLiRmk+0to0aSbpFZOKzAnLF
	 qp5PkSOkp7Cl9uFK+pOSEZQAJg3uywF91xI6eCxMmmKmFmLV31yDLhEaUfLQ0jO3BQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972673;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6CNQxASRxEmKG8v2C6apNpSfi7VIUt6WIo37DSh3Q/0=;
	b=I2MKiQHWtRvbQpBizduJD8I7r4NV21iuSpNEXVX4Mg0IVocDtwZDEcPKeMdwPyDjwXq6
	 KqKhMGS7BWLGkI7zCfvbGKuIpRt+ocB13x+cOTX5cmNxI/wcYHAYis9gR8jCskzLGPk/X
	 7fw8kOjJCJcMCPZ0psAOGGwoRsQQsNBbc5DrCoyGB+hrT9fg0l4H3WHJcdsEyyuQVTZYz
	 JvuDviPV1p843+8d2RHdyGfag/qFCXMTzdrA01Lc/1l3P6j5lETH6GxfKxldfvgmWc0qk
	 HwC8ZgeN2GT//8guP45C6NNVBVMzPYkgp+mbnQWZ7Yd+DjEn+RFO/+P26SdaEq9VkVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odpjAsiY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7167606A337;
	Tue, 22 Dec 2026 20:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odpjAsiY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972673;
	b=so2+77pIue2CVkz0VwE9v6ACSJ4C6GbENUy2XiLllRSxwZFwSOYp4LSp1UqG0Xx1mR4n
	 2oX6a3ZcigIcY+9PgDrCcA1n++NErRWMx9dwcXV8NPuwf6McXbfx0FWyxT7k1uWsRXWo0
	 nsZKfIefIYqvx7x3MvrU95fXSVkSCqHt219lANKnwuD8TglAWtGqhHDRLKZTpItjMEVFl
	 7Xo4xfVsvUFtoh8yeCXqsEcEMw/tG/3PtjibdWNi10QWNexJNZWNZm4bV7n7hH4jZikaR
	 fGsHEPnbnOIgx43XnsCKSpVv65xoxlLAyzOG4hdZoSefX51tdX2y8qsF+HXg4Y/voYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972673;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6CNQxASRxEmKG8v2C6apNpSfi7VIUt6WIo37DSh3Q/0=;
	b=Bij93y+H1NiMEu7fgMSod9FqlwCnv/FdhIHeWc9bIBw699L1AqQZs75YQ0xl3+frrW4K
	 7ECIj6zB0VZf8x6GvDCUGQCIATKblZ+c7LkcC6zX2e7r8WrEidtRlLrZKAOFHxWnXh75C
	 IaUPxAyD95yC+C2FxGC7s+KrrEGX2WS7E7fuKapogxGPdE3Z0lZ5zo0JvLmKaEklK0u5/
	 o3t5mBUYztXWJvoo2PskOQim0OAwPZX+D5MdUamt4tu+JOraYvOtCy1xJzPcKNFVPOec8
	 ATjpRfeaqpqED1gvCR5bGdjfm6DSl+SMpq9FHtYryHL/gYMdGj5ZAbQowCyr8BKOtYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 74BCB1F008B3;
	Tue, 22 Dec 2026 20:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972673;
	bh=6CNQxASRxEmKG8v2C6apNpSfi7VIUt6WIo37DSh3Q/0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=odpjAsiY+GbFpRr0KbcoHXTZRQSZzRYPw85yDtRHrzLs0UEjH2Lz9J/n2tljRbvaR
	 1Psul16wSSA+kK9pdz0f5YGFebo7NPPI+u/hGkzT1nZrZ5BInSYPGOIO0lH87IYf5B
	 I0IMTAQPQimbcAvazDMZsNmjtXWeze+NnIkNkZ+wnukoaoxZM+Y2t/Z7die531UiH/
	 bokehXIePZfQaK/Hvljo7D9sK612nD/qijAHeKLMGWfHsAypMAcLdocp2dW9XW4AeJ
	 vUN4EY8OyCR7ZActvZSt7dfIm1xesAiBn//kVEJhd1gLp2Fu7my0tIpa61YfIjAatg
	 418nSPq/nxtZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EFA3156AE2;
	Tue, 22 Dec 2026 20:51:11 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:18 +0100
Subject: [PATCH RFT v4 06/13] clk: meson: gxbb: enable rate setting for
 vid_pll_div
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
Message-Id: <20261222-aml_pll_clock-v4-6-ea35e7707803@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2133;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=WK2IfkRW5NanDdU+FxBgMVZfmBDEWFjL8Qt5tFlikB8=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWoy2CSzd+SvPgyrHYptD1XLLjlBi7Dp+k157o4+Xv4
 mLPeUd1lLIwiHExyIopsvTPtTzx7vLRM1/3qKfAzGFlAhnCwMUpABPZocPwV+zz3VX3F9U4bPFg
 rlup2f/9nealy3Oifa9wVnwVahP70c3IcCTrvl/x//U6Zmyhj3/ecNj8aPbqN5ruqzuPs4i83zQ
 pjAMA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Now that `meson_vid_pll_div_ops` supports rate configuration, switch
`gxbb_vid_pll_div` from read-only to read-write clock operations.

Add the `preset` bitfield definition in `HHI_VID_PLL_CLK_DIV` and drop
`CLK_SET_RATE_PARENT` so the video PLL divider can adjust its ratio
independently of its parent clock.

Add CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_GATE to make sure vid_pll is
disabled and its "hdmi_pll" parent is enabled.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 4d692c28f452..b23aa413ba9a 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -1974,6 +1974,11 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.shift   = 0,
 			.width   = 15,
 		},
+		.preset = {
+			.reg_off = HHI_VID_PLL_CLK_DIV,
+			.shift   = 15,
+			.width   = 1,
+		},
 		.sel = {
 			.reg_off = HHI_VID_PLL_CLK_DIV,
 			.shift   = 16,
@@ -1982,7 +1987,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 	},
 	.hw.init = &(struct clk_init_data) {
 		.name = "vid_pll_div",
-		.ops = &meson_vid_pll_div_ro_ops,
+		.ops = &meson_vid_pll_div_ops,
 		.parent_data = &(const struct clk_parent_data) {
 			/*
 			 * Note:
@@ -1995,7 +2000,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.index = -1,
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_GATE,
 	},
 };
 
@@ -2016,6 +2021,7 @@ static struct clk_regmap gxbb_vid_pll_sel = {
 		.offset = HHI_VID_PLL_CLK_DIV,
 		.mask = 0x1,
 		.shift = 18,
+		.flags = CLK_MUX_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "vid_pll_sel",
@@ -2026,7 +2032,7 @@ static struct clk_regmap gxbb_vid_pll_sel = {
 		 */
 		.parent_data = gxbb_vid_pll_parents,
 		.num_parents = ARRAY_SIZE(gxbb_vid_pll_parents),
-		.flags = CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1



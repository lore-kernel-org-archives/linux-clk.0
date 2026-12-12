Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797108356;
	b=qvGe3SycfhwhPmtwa1zlAPKun1MEqCJl6kuVFg5XWRoDzEgluj2YltbxNvSa1TZanDof
	 GesDZoplL+RP3nlcCnRrFNmphJqFP3qjNJ3FEkFfNyXsyW4b+qZKZQnwJGgLO7u+Ovjkf
	 SjL8isxm+sPo8YLYyHGp0XHZZvnx8jLhfSEsFc/fjnyLAdPIeD7kaRS1PPN5pwIK37eMT
	 dRlnE5GlZJSbSlK9cAvaOOFF0JbACnJ1uO8EXdh7+yylyXZAW0l2p1s5yvNw5EexnP9TO
	 0NWV3Cev4Oglymt3DumI1yKIP71TOr669ctwi2eTC9jjw1/6wedLucEZyglvHDdlqbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108356;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ykyb1nEHCCaBg3X9cFrVS5XR5Xtp9xm64FdMovXLso0=;
	b=HRFhySOUR2vH7RehGocayUv7CI/rIQnQkoRiQZLzNMILcjz+x3A352nTrRdwnp+4x4te
	 RzcR3UX1zBGcVkMznKvF7CjQQ4ZFYWIO0wIHk3/UT4kiDKWGxEiYdRM86W6uSAUo4cL+3
	 /2LGXdQooLa52jTJLvC4DvKXUc9AxeZWcXST4vjOlFR9zZJF04nizon822XkkjmKOjeFl
	 jw2yy9m9Gskb1HS4wI5SLWtYehBhbd1xgDXoMrH4mi7qzgzlkrYS9oLR7+QGwDTwUiiUl
	 SD/rRnkOyXFzGiy+d+WuZHnX7wpBNSkwwwnBoJT5R0IhmeytZ7MoazM6gIe7KDu038A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VggvQRzT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5020D606A681;
	Sat, 12 Dec 2026 20:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VggvQRzT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797108356;
	b=KtRXSKWqRROYiGCSSHKAkfXomuJ8iqZybhFsZpQik7i7z11uZTwu9jirRW+Kx1hXUo7+
	 e1qLjfFlUe3+4ydVc+SnWwY07Vv2vUK6ytopXdMa4mJS8m2VPqX4e9tTnEmZIcxLzISvT
	 T4Bk5BKHSweSKVRxakXg107d1iEXZMf6q+gnroK/eBzAVUPtZmUUqHzJAwQzuVRZU0fIV
	 NaxLIbadyJdtmu/1JqPvjuPPAVo/eGr4XJCnqyVirdhERPmARSxePA6SPLF1q/gUWpsLm
	 +UP1Sfx9XpgGcPyoj2GpBtSsbHWEXDzmDjeJ65gFDrH5GdaNMhi4EmwwKRnfA6LQBAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797108356;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ykyb1nEHCCaBg3X9cFrVS5XR5Xtp9xm64FdMovXLso0=;
	b=Doot2kIlm6CuUsBDHsJTD6a5oOnPzF5XhUTwypbBozrgVxdVt5NNfGV09wK4cu8elMwG
	 vhvseb2aY6alzoIrLS0Oq3g+LvbrWjx2+jOHh0SJnXn32h60ibfJdqRNTcIrWPVQlvWOw
	 e2kk8+NokhrQF2einHo5lCLf8vgot/axvIhwvRZcHgEPly9Vy7FO+M113XdG7aLnrteQP
	 /jRA8IVK8oa/wO93Pi9DCCpv+/fdU0znYfHbeq4Gi6CaBVSc784B1mVl9to3HJovT+XAl
	 kbvIph2sUhNL4Vsy48pO9DPaol2XAh/+piezgDwmYokvE7MkTRkrTBCISslMkKQG9kQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 063841F01570;
	Sat, 12 Dec 2026 20:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797108356;
	bh=ykyb1nEHCCaBg3X9cFrVS5XR5Xtp9xm64FdMovXLso0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VggvQRzTf+pS8T6jO8HBqnT0fk1jd3/8HYEoof7YEmXsElMhcBJqZC3HDV4wcIYET
	 /6sYNkLU4Jgt7vrMATbWr0uQRWvrU2hgqejHyCsanEQc8spWYnTyGeMpE7rskB7+gu
	 L7HJWHHrs32br9t3yuxYq1+Zd8EF9AWvz6BbCNk0+ZU+Ztgd0z1K37GjX1GWkrnCnH
	 blWrCka+TKy/IS9QCmOYEHk2YhOrs2lFS4QBZHb27K6h/Vnl2b+FSbpldZwHz3A/L8
	 m7OLOMS8PCNQrLoWgnvZusrcy6omzkPsC3njA7JblyHcy6paCchAFfi/dEoCuGEMW0
	 xb02IZnyJCd7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 311CE53085;
	Sat, 12 Dec 2026 20:45:54 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:02 +0100
Subject: [PATCH RFC/RFT v2 05/18] clk: meson: gxbb: enable rate setting for
 GXL HDMI PLL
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
Message-Id: <20261212-aml_pll_clock-v2-5-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3480;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=wEEi27hdkiZ6gde2VBj+9PpNk/nJetAFp3/4Cfkns0w=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bspjy+rgmnZu9/zqn/6ts/D99Luq4NdSnOa2YW9+X7O
 KovXnSmo5SFQYyLQVZMkaV/ruWJd5ePnvm6Rz0FZg4rE8gQBi5OAZhI3XdGhulZx8Tehopnu+0y
 M/n942jpyjj33e0GmuYFl4srp+/UC2VkeCmzJn6ZVlXuSn5rxouM2jssN0b83/tN6nzW6Zbk/vV
 LGQA=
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

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index e33d35505692..c2175da6c8d8 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -323,6 +323,18 @@ static struct clk_regmap gxl_hdmi_prediv = {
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
@@ -356,10 +368,14 @@ static struct clk_regmap gxl_hdmi_pll_dco = {
 			.shift   = 28,
 			.width   = 1,
 		},
+		.range = &gxl_hdmi_pll_mult_range,
+		.init_regs = gxl_hdmi_pll_init_regs,
+		.init_count = ARRAY_SIZE(gxl_hdmi_pll_init_regs),
+		.flags = CLK_MESON_PLL_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
-		.ops = &meson_clk_pll_ro_ops,
+		.ops = &meson_clk_pll_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxl_hdmi_prediv.hw
 		},
@@ -368,7 +384,7 @@ static struct clk_regmap gxl_hdmi_pll_dco = {
 		 * Display directly handle hdmi pll registers ATM, we need
 		 * NOCACHE to keep our view of the clock as accurate as possible
 		 */
-		.flags = CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
 	},
 };
 
@@ -447,12 +463,12 @@ static struct clk_regmap gxl_hdmi_pll_od = {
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
 
@@ -465,12 +481,12 @@ static struct clk_regmap gxl_hdmi_pll_od2 = {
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
 
@@ -483,12 +499,12 @@ static struct clk_regmap gxl_hdmi_pll = {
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



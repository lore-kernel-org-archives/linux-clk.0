Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021769;
	b=PjdiDQ62UpMO8oTMfENUYLhKG6acK0q9+LTbZo8WdyVLIUzNYVNZpBYeQmB23KxV81Ku
	 OMd+awjgPpKUXWWLk12Z+JtelnwTN2J/SRPgMNHvz59xoYPpRKyaeVTgE/s+kqcl0pZNL
	 QAdSnv08c0BkR2vBYwdaG3KC71SClny3ig2xPZl5EJbqnuYTJg04Jx6rERm3gBYRQkTu4
	 jYGizyWV7rPghG792DTxu6d+EpzM5/LujANZemPSwdPFkgW7Au3FeAnM9SNh/lbn+4htU
	 bpRnYiLi6uRCk+50w+5dvl4C+WMRqmTho3Pq5cF4WMx7tm2BcKSxzRrm7qw0wtxTI6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021769;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ykyb1nEHCCaBg3X9cFrVS5XR5Xtp9xm64FdMovXLso0=;
	b=rdKc38ldqkmAfHyPOqzbxltfD8c87z/URn8F92hNQN4Dh+h4we3MD2lJ86c2k0r+Iw20
	 cQNgOQsCmGeA/BczTtAK7y6T3+H3h6sIV70sdour8UOQ1ITj6VMi/A+jb1G0tjHHpLlkS
	 B0O0WaXribbvJrMUtsXSaaX6BsK+hTYpIV/xGsOIfkGwHILVA4CqywQErQhpXvOFm0zke
	 ZSeMNazpuE4F8csZMGd0ubhQ4wzGodxuVH8Qm+txDd3hzDA7WfrnfPtUIE791cvGTiC49
	 uuzc618hixY12csYoXJ4ps3nAngDyPgus7ABhgBTngJDSTJIojuNSMAQ+37XNEH9tKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KCs//Dg0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CC1606A32E
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCs//Dg0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021769;
	b=QmSh3oGmHAagFLy6rTJsnBAhYeZIKNESVMv0KaJcB5SPrS0M6sr1impf3mMMvJ6JehEL
	 AV8BwPgO63VNEJukZMbWP3aDiYCwtgZP4zpooFezr5maWHK5JY6KuVzDitTo8vatA436U
	 xp+6kmPIckC0BdkkGAqwvFQ1f6PkCjlrY0hwzMpkkWtO1Utsd9AeWe7xmyqC6LWF7SnPW
	 T/He3fDzlRQf0zWaA2qv5mVgR5eMSREOMJ1Fw+o4nOS/IZtgulOkMLNUVjR0IPkFBUbCp
	 I5cKE1q/Q9jUMESDNjhh+NSvg5C63TAwTRvsvtC2zgDcm5L31aQ0USvq0kVNJS0/y2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ykyb1nEHCCaBg3X9cFrVS5XR5Xtp9xm64FdMovXLso0=;
	b=vvhDLvwia05j3ODrb3rnTA/YnlVqswX32SP8D5CSEMSixlJdnDqKgGcNa+OZiW+/aG6R
	 Q78beXZCnpsUM2UQG8WW/Caq/j5qY8vlf8zDiW0CgnZcLua71V63+sbRcVytsWxtYC7hR
	 Wh5XmkZUFnvu9tFL1LvqyxDiKmTIrLhkgWgivrp3YQbf93LJSMLK4O0gjOoAJzvEPK8p/
	 nN984ZkvqIGrYWm/xCDY8n2Je+R03gEfbe9equAY06m04usftz4U/1Dc5y/j49eiAbbH5
	 nPNMhutVb1udVb/tercwWB6o+q/oM2wZOGaWVXXBi03LkRATcCXQNFjFlseFvBlHMOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A84E41F01568;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021769;
	bh=ykyb1nEHCCaBg3X9cFrVS5XR5Xtp9xm64FdMovXLso0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KCs//Dg0FInvCtgB8KXcvh5zx904DZjv59TGo/GFKJ1LGh/wElIQjDtNG9enbcGkJ
	 5dZPYl+jfH8oAhjEhe6oPcXDObMjqF2vqzx++mGGLshM/gNIdlUWaoF69ORX0g65nK
	 r9Bs9DjpRGjQV6UdDwzTam21lgrHP/6OOJ1wCaA3iJf7UNWrKU3TvcSTVzEIOows2k
	 t28u9OT1cG5QbWEF+IhTYP/JBVUDcdTDcRDVd6I/ziT/8eKJII8Od5/bRPY08ED+3h
	 Hhpk1QHbbrJ6IFtLq5lz6OvtU2s126AWclXQ39dWpDWfo25ZkjHWl7/+gq5Qx6Mohh
	 em1RT67wozOWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BCF052A8A;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:48 +0100
Subject: [PATCH RFC/RFT 05/11] clk: meson: gxbb: enable rate setting for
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
Message-Id: <20261211-aml_pll_clock-v1-5-2c8087f6b0f1@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3480;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=wEEi27hdkiZ6gde2VBj+9PpNk/nJetAFp3/4Cfkns0w=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMgu3tI24pGyTOOG5/GdLgYZTWuCyNNS2dS3Vv2o9iV
 f20o3c6SlkYxLgYZMUUWfrnWp54d/noma971FNg5rAygQxh4OIUgIk4+jAyvJmSXzfD5aSn9FqF
 XfdfPtLa273O8h/7ryLez0w1Mp5HtjEyTI1I6krLvyk6/cGlYt2Qry9W+F14On3BBMGfV6byTNu
 hzAgA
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



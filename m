Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797108357;
	b=28btmQOlL3hxwY9c5WuIC+Rboovq40kupIf3HgovMYVLomEEH7kytky3RBfVPXOB+5uk
	 T8dr6dLoJLBiFksW6vRH0A9T9GQkTl5uDXS4ynlP7ARKMhGl1iBaHrY/kvLSrFHKmdgTK
	 XRh51X95NHZY1SNNF6F/wKgSDlhKoTF7CALktRPBuSn0IPrzWZH7nYfTCgt6s+36dwcdr
	 Rzn+nmHYBTUTCErRS3M+k80K6mhtVuxB7y4i/Pqzz2lyxahGUZH6kRxBnOSebiiOXpgCx
	 Q2U360YJBEBRWt0YUKnETGmABlhjwaDTqfhstOe5DO/iUNil+OVEm6uIJ7pPm1cjdAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108357;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cCr++6Gj2YBmL3rujsYjZAmEoME2hcUQP21k4Eb1kJU=;
	b=oV1gYSbkBrnwivbQzcHoIzm1SzHSo+rri/E0V4o8PM7aOdkfguDoAlu+Z/7l60n7HE0b
	 MIZq1bkHuT2UFQVXOhFrh7yiyojeE0VjMQ2Tq4+ZBKl1NAuZJ5bqx4YJZxawAVRtutevJ
	 8to82Pzx258MqcvHuemn8UKjiR1msHKSsPFO0FeIdK5mXIy13PrHK0FXVSKE0pYbfZvPg
	 j7nQknWxt5WJVbUnPW+tAV2FpUtxVMaCBfyZQkM1v9l6fuRYL+J7+mOhIDwrN1OB6SXIt
	 nAvA4SGCBIuBuPreJVwDoZZZcG4scZEgjnFKRVDEL+Mn+Xr53H0W0N4yrjcsH7b/SGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gC5+bGA1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBFE606A693;
	Sat, 12 Dec 2026 20:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gC5+bGA1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797108357;
	b=npNm4U76r/ZX4bNoKW2yfu4QKy+w+uFXk2DAk6PEY5Y1hiLOJKUZPOs7XN2J0XTl3wfF
	 YnB5G+fTKDvp1FQrwdg64u0N4nS2ljwVIdLvoXB2XtfyoSK6oTbGWpTiRByAvtZPKn5Ji
	 t+zgy52FfBQB/t9j2+rHJE7C1vTklDRWW+DSGzV5dcma+A0a/dbGJ2Wn4tBUQ/4Sw7Qz8
	 t5QNtsEfItL9yJVLnZJj1hiInCcYka5VqWh9R58nVAUMf1IkjKAB5D3uxgMEMzu3Usvq0
	 uqng1h1T//G516b1olRTOQDlmb1+1+tWh7UBLQtNQzt/4ydkhB07qlyybWgP+faLA0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797108357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cCr++6Gj2YBmL3rujsYjZAmEoME2hcUQP21k4Eb1kJU=;
	b=deizAPOcGn5KgIUkYK2G1oIyd+LgUOle5FMvJNZvWgrtwiec1o2UpVhiDFw0XmB3IwGk
	 +uslXw5tgrsQDe2/tIlJxBzCgIGI0WVca0z7OoOF2CwGvzZoAEfcu6n2EkDzI6a80OdeK
	 bk5HBY+M2EDF5k3/TeYMcyWseIuwR4f0rylbj21UqnCdRJnsU5kgvvJRhTp35UY2fRJ8+
	 t5t7SseJ5r1Vuu9kcQX4fmvnn1H7zGuYyY3mu1i4FregyZ53Y+TE9hDjyrMWxSZ5e3ZoC
	 yNftSKrFf0vw7nOqpqD2yV94S9/E+UD+UpGu1gSniHy3twA/vlIxaSPCMBbMwOpkrZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 71E3E1F0156C;
	Sat, 12 Dec 2026 20:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797108357;
	bh=cCr++6Gj2YBmL3rujsYjZAmEoME2hcUQP21k4Eb1kJU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gC5+bGA1wfiENE2IZ7u7PvAbUTx+UaDfOWH/ywwa19PWiAHHmd7MkCm2za9TQfVF2
	 7PYOXUw0r+Vn5FMCxo41tR+lZJFnhoMvTkCUbSJmQMAAb9thz4/i+myoK0Fumxfe3Y
	 5XfTS3Nlm91XoECd9HZgWkYa6WoW64yDcP25U5lW02z1r5Iz73ejqwNf2rjjgEI9sL
	 3SsJ39G2ti/8FTQhvH6e6cIRvjbVx7TJaqn+39jegn5CyR896q6w0MGJjCpHpcXG2X
	 YgXlR10soEz5D6nGeSyobWYEeBI2gRoHzWDFA+9/zToVWbyJ7J4kHvHnW7k/g3gkGT
	 kN+kVRgENTqSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C7E4F53090;
	Sat, 12 Dec 2026 20:45:54 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Sat, 12 Dec 2026 21:45:05 +0100
Subject: [PATCH RFC/RFT v2 08/18] clk: meson: gxbb: only expose vid_pll
 input 4 for vclk2_sel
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
Message-Id: <20261212-aml_pll_clock-v2-8-e23b60e8a3d8@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2207;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=UJ3rWMvtYSMzO66jQZ3Ypi7w5BS25GngbISe0QZR6vc=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bspiLX5N9Xtz3p3+FVvGxJ1c6nBQflZGPDFHl7tnBGL
 Wd0MT3bUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAExkbicjw5vbp7dNOWTyMqxN
 S8M467B4pdVyn9tHu3J8mStf7jDLW8vI8PzC1ru1u545zdl1b2v5PZf78YkFbA7dLy1N7Va7Tjy
 3lRkA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

On GXBB/GXL/GXM, the vclk_sel and vclk2_sel muxes expose vid_pll on two
inputs: index 0 and index 4. The parent array currently lists
gxbb_vid_pll.hw at both positions. Since clk_set_parent() resolves the
requested parent by looking up its clk_hw in that array, it always
matches index 0 and the input at index 4 can never be selected through
the clock framework.

As a consequence, the meson DRM driver has to bypass the CCF and write
the mux field of HHI_VIID_CLK_CNTL directly to select index 4 for
vclk2 on these SoCs, while G12A uses index 0 and could already go
through clk_set_parent().

Describe input 4 as the only vid_pll parent of vclk2_sel so
clk_set_parent(vid_pll) reproduces it.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index d30c38a31f85..bcaa2c24086c 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -2074,11 +2074,24 @@ static struct clk_regmap gxbb_vclk_sel = {
 	},
 };
 
+static const struct clk_hw *gxbb_vclk2_parents[] = {
+	&gxbb_fclk_div4.hw,	/* hw value 1 */
+	&gxbb_fclk_div3.hw,	/* 2 */
+	&gxbb_fclk_div5.hw,	/* 3 */
+	&gxbb_vid_pll.hw,	/* 4 */
+	&gxbb_fclk_div7.hw,	/* 5 */
+	&gxbb_mpll1.hw,		/* 6 */
+};
+
+/* Input 0 is a duplicate of vid_pll (input 4), leave it out */
+static u32 gxbb_vclk2_parents_val_table[] = { 1, 2, 3, 4, 5, 6 };
+
 static struct clk_regmap gxbb_vclk2_sel = {
 	.data = &(struct clk_regmap_mux_data){
 		.offset = HHI_VIID_CLK_CNTL,
 		.mask = 0x7,
 		.shift = 16,
+		.table = gxbb_vclk2_parents_val_table,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "vclk2_sel",
@@ -2088,8 +2101,8 @@ static struct clk_regmap gxbb_vclk2_sel = {
 		 * vid_pll, fclk_div4, fclk_div3, fclk_div5,
 		 * vid_pll, fclk_div7, mp1
 		 */
-		.parent_hws = gxbb_vclk_parents,
-		.num_parents = ARRAY_SIZE(gxbb_vclk_parents),
+		.parent_hws = gxbb_vclk2_parents,
+		.num_parents = ARRAY_SIZE(gxbb_vclk2_parents),
 		.flags = CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
 	},
 };

-- 
2.56.1



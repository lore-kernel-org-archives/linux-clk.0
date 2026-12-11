Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021770;
	b=PYHlSVkcqjntM8WTFktXWMPLMF6Yh4jpZojY3YawS1UiCdSItibddplGi4ZWAkwTZ2q4
	 r4R/0ika43uCTeIphPuO1u8fhY53SCDrRdP9A9qN50e03JMLhkKzYpJ5UD/o7HTyJ6kRk
	 vAfrNdcnrl3I/alvPwlsz9tompa7IHxH/aWmmoCY+yZMImiJCn6xapehR5cSEKWIfDPXd
	 sEvggKV6+DpFgZqR5kW/6HL6xT8Wy3TWLQOQKG+JRx5Ncn0TfSsM/OK+0ufqW8LNCEQyU
	 a2CN6zlE0y8bu5ZCRak/XBktBFGX5Mtq2XjveIT+FdoNq0dmV8CcvciGzAE4z111jXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021770;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cCr++6Gj2YBmL3rujsYjZAmEoME2hcUQP21k4Eb1kJU=;
	b=BsVc1dlFaxFSwD3sIgiyrz2sf1cKj4vkK/cEzRLIN3Hyh9TepI2q7Gtjf+GX0BKoRa8O
	 JQwp5tpLHUSvwFLKkiFFTH61VeUIxVfcjBMJYpmB59Cje+C0/N1CVWPsTMRvxNAuPcZ8r
	 ChsqK9SPrVLfhCr1XyiVFKVjfDs1MdjPEHvNnUQXShCyZu7kqwLtBWY171CPuRkoDQ8jJ
	 BbC5j/s3oN2yiKFARBvXuGnxBFQH0zZ3iU/FqOVVcrYpa1YbrMDt8IQXQ8ljJjGbXACls
	 NKGhD+oJXZHrizCRmA9g2lSYdVZg548ccBG3E8r5vk4Coe9QAZOm0zcKEtxvQbgAoOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrZS3PW+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F257B606A32F
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrZS3PW+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021769;
	b=kOsOXn26wVQFN5QeCzqpjyimIDBSkx0NcazcYFsm0i1zl6OW/FDgkPIgNZ9qjy27oyEf
	 1SvGiu+UaItc7PJXnZm7B3kI+ctI9AYjyg8rbH381fZfuUcBhQ4z3jIDkbkQlx8T5IzHM
	 pXb9ivJlg/GFWhyDwmDnXd/8pxDJo5RX9ccCbjTBaJA0+gFpV+xAuOcUIK//h1oemFBFo
	 9NKDU8IjWjpCAJsZspbe7dwmNMo9AydFLBG2ylItlClirQ2xIvrcTTZHTSWTDIwLUuXwB
	 c3adELvDUn20NRZO8xN+CqpeG78H3A0fPAeGm0ZMB0RK6Hd9bJbSaG/J2rMf88bpcSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cCr++6Gj2YBmL3rujsYjZAmEoME2hcUQP21k4Eb1kJU=;
	b=C7E5Jzwhum0eiEI+00ToSIZSeen/dUtcmN0817II6MrTd6QHGusWJnzh8tji5zkgBgSr
	 YYxhSwgeexiAaSgkQrFUmqWv5pvdVHw9/6QVrxzUq7Rt4OGJI7MQqFq/zZCwHRlHeUzoz
	 y9bjZKFvFUUmptSFyzOqG8z8JdB1ABJeDEppbln+TV7BR5zhuqKupcfloP3FvQMSo+Ho7
	 VY31PbwiRf0R0bbI5xceZ403lFObejG7HtlSb7d+oa8oRZIdXsbF0Ekn4IK8lFTOQwekL
	 nDLK6dSEhuln3VRq69J/AeAPnUh1V8HXEUCnlOzB8lPj3r/9mfgoexNMKobFfdYayXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3A0AA1F01569;
	Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021769;
	bh=cCr++6Gj2YBmL3rujsYjZAmEoME2hcUQP21k4Eb1kJU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BrZS3PW+xlXUPBAEP7jTf7iY7vX1KQBLqUHRK7w0jmpA1AHEvbP40yUAoHu363E1N
	 HiOL4xVUe4oPr2jpPQ+0qcC3OBfgQMb3F40c9SqZYSTDDalbi1xi33p/3emBYYx7v/
	 nsTPXr5hd7gpwgqlSB55NlJP541Z3Yu873i9ioqt50RPgHdUyEdqdnYnpI43HS/X0l
	 /zfzUCicnhKLCI1fqgxNcZze6LpJe4mw45zshTKMS77oI9cMott7gpdXh36sddTXdu
	 jnUhX0KvfEbfKlw4dwhhhLQFUwqqd+tI60D/YVzr9eMCF1pfZ18X8H/iGTXGuwA8EI
	 syBAfCvoM1R2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE05A52A94;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:51 +0100
Subject: [PATCH RFC/RFT 08/11] clk: meson: gxbb: only expose vid_pll input
 4 for vclk2_sel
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
Message-Id: <20261211-aml_pll_clock-v1-8-2c8087f6b0f1@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2207;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=UJ3rWMvtYSMzO66jQZ3Ypi7w5BS25GngbISe0QZR6vc=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMguMntg/3LQ5+7QxJ/n4yh9nK4ewbDpX8VU+2Hvwzs
 y306yHjjlIWBjEuBlkxRZb+uZYn3l0+eubrHvUUmDmsTCBDGLg4BWAiuy4xMvybZRBvLfXq6Sdp
 kZ9smk//sXLqh2dHN92X6E2yf9vQyMvIcNSTf8usJQfm3rDtPRP5h22v0qKnXrNOPhWoPbenLOj
 0HV4A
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



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972674;
	b=oi0Y8y1jUS2NHRXufPwqViJN0JAqxMGZLXz8w+wl/gqut/ISqX8uOQq585HLhcA+LjDR
	 2tp31bmbAyeg+z1JM3pynlb53p8ZL7oiIfdi+fw52Nr74wP0qL5JxbSbBBacElz78vY/v
	 Nq4ZPXg1hp5fmX/V8QbAe6tDCZ+HDFxmfC4SaSl2MDenI9Rbcg9P3j1UGaKETNBo+ajVY
	 x4x/aX0j7kL4CpyJ8WVfku1O3i3t0G6zADbH0OVnctezb8KMixCU24QwflSKoEGnPTn/u
	 ZXKB/MQH/AN2HJ253296ywvWvseZHjD9iMUOAczuhYEFe6kspfR167mmletQc+lLMvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972674;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vpwDI98QbtM+7Ot74vEJWGmTteJLvjs47PUrgcqBfSo=;
	b=r9pKPWo4VRIQpBlc1wcs0u/CoHYIOyzOs4HXqoskW/1eYbCfuNLKZspBVEHVs3wyzf21
	 Cz3A2I4cmAIiwr9927cpISFth+zpa1Jx0Qlnl8poMtZjBGlN+DCUAS2ckTtLnsMjeBJBA
	 tbWOOFkF2P9B1XmrBtJkmiBhrOEPVgy3Sd7jT2a3hYsGigVMudsfaEq/TJEznLWguOc2r
	 dlpM5m2z0VqDc2j1RXB2hsV1UaKD9kvvL0KVLwJQiMjt0VqE8a/ahpmt4UXXEgZwoaR7V
	 GmXJYW1puJo/3AN7xZNjEKTWQMSCviKqBl5iBXU1IJgMm2eDOlDMwuEZ07fGe+kuPww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMdMZHN7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38945606A6B1;
	Tue, 22 Dec 2026 20:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMdMZHN7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972674;
	b=vWGcmqKMNhxylyEG0zC1jPsCNOcZQ8D/e/6JqlKYm4O1xa5RIkRXH+iXhzNqmACLFkvG
	 mKCMQM1+epxKu8cm0A/lvyBf9p0RW8V/ilJk2kLj/Y73dnW1+pIFOv7uzfFQyeDhfvpw+
	 joT4n48doVrzfpBMWdpb1OP/IGnAGtVO+gTw1teZqejw4z7QWjIsFKYhReeTCRUjkFRWJ
	 53nu7070h/TZlqZ0qUF4R4yipywXTT6ahp8teMEEPvJIvCrcci8S4UDic48mzLGIMq3qD
	 sJPCvPt4HRwze1PJn0r64xq7Bsbp9j2TUH7gDeLPNWCSkPyEBwVdNtZb3jMgfweEmBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972674;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vpwDI98QbtM+7Ot74vEJWGmTteJLvjs47PUrgcqBfSo=;
	b=v1uA0pHcCwuQueWAQy2qBT0RyXSx5HlL9PVKHyeZDRXJi1uEQY4UjEL3tBW+FkcHQJPV
	 GnYgrYoQPSFz8qTtZjSD7erZreAxGR1PdnEI2n+r1frgAIWfTTW3+VajudhJCxl8EJ1y8
	 l8pD7fzo84+aORmz9d2+o+x4LEo1mbcdO5aDebK8H1LqyosfviQ+BZT8w9I0VniTlFd5z
	 6J6SNTyb5WGLRIy2eYylMvGH5Iwd9XacIf1O6rIz0bLtYN8MCuZ8G168ocoPzc/sm9mq3
	 V74ud6iR6YGaEoWggPmw0h6ab2Y3xzayd1d/IIVPlsKuy2rE3YruKLt5PbZeKqi8kyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1FF731F000E8;
	Tue, 22 Dec 2026 20:51:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972674;
	bh=vpwDI98QbtM+7Ot74vEJWGmTteJLvjs47PUrgcqBfSo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jMdMZHN74kMH/jBkLHKgiGXzeRQdmvL++ZRHhn8Aa6A/KVrzgUkjDx9fBWoP1UNp8
	 Cwb7SYGX+WsL0aqeQ1/uFh63hUgGVEByBM5dj4bY/sQD7z60i5ftzuqG0bt94plZwn
	 wov/oDSF+RZDgnKXZjPpv3/Y2uq6M3CuINg5KGOm8PRmerQS7I8/gl0b3hfXtyZ55b
	 px5DOLNVQSpLgETg68fkfexENnDDpo7TGKcRaB/P1xW/Omf00T8PcxC52cQjJeycWQ
	 ipRq6T/Pqkxx0gwCsmlwAY297olYwMuZETCdOVBtVsuzvhYp9Ia8M5B7WzNOJ6707v
	 Q6F8AJRXazpQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9C77256AE8;
	Tue, 22 Dec 2026 20:51:12 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:20 +0100
Subject: [PATCH RFT v4 08/13] clk: meson: gxbb: only expose vid_pll input 4
 for vclk2_sel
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
Message-Id: <20261222-aml_pll_clock-v4-8-ea35e7707803@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2207;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=MLYxmD6t5PnNK9HZ7nxK4HrD5eVr63mv/M53ShrDaWI=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWo+1F5dK7e5fkPLFPbNBk9w8yn8p0o8J1jibr9/KW4
 wILRLZ3lLIwiHExyIopsvTPtTzx7vLRM1/3qKfAzGFlAhnCwMUpABM5eYLhn9nU5u0V3DriRnsn
 /Bb4I2Zneq5KlXPaYa+9slEOe88yBTAydD9gfDBn6/nMt/8/Szj4b9yzZpZpu9ULh9lBDbt76q6
 LswIA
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
index b23aa413ba9a..09850160d7a5 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -2082,11 +2082,24 @@ static struct clk_regmap gxbb_vclk_sel = {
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
@@ -2096,8 +2109,8 @@ static struct clk_regmap gxbb_vclk2_sel = {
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



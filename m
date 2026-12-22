Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972675;
	b=vlZYZAic3lcIQzCaRPxXwb8QAjtgaB7tNViifu8RztPrADaEMVI5LyWFTdTuD9X5JCRa
	 nenpdoOMG6feqUUDFQkBR1C3xIPPBIJreshCUL0UPRv8PV6mdUdcOmL0kFJ3ZzS8V1gcd
	 zcvgUWPg8k1MTZcNnKXDVWlUUtH7887R94jlDlhg+d3R2iOcdshCdNvVHFmG6plFIDijp
	 Hqyjcd8YyM6oDjIBodai7Xn7FTRb4D9dVOqNA7zi6DFAgIZ3BRFY8XEuafoIGbP0+bkDq
	 Vjt/6AJGk24lhoD108XzOOoL+y6ppgFRP3QfqXzuNxRVYHd/n4d/YKyFMah48Jk8zCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972675;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pCkEoFloQ4J2TsJgaWU/Y+yqJKSVoPnI6MLkoGay49Y=;
	b=Ic7r3nn2xfbhiKIrrO1KDI12VWU6RkO0sbP7kTNVFLWjQDPUiPnpzYbJWQi2QEyTPydc
	 AHhDiUiEFqqnF9SQilZBd2A24g7XV8Led4ryMaqc4P3HaUB40L5lASCfe1fG1iao3DYN7
	 M95kWnfdGUjyBD4XdFn4TKWoq82KC/ENH0ZlupunlTAiK9BKNEjXyBvxJjDXMOx704OU+
	 HYLoNIvEU5YIID3R7Rt+Jz9Y7TSpGHiXfSRp/fnH79Ynid6PrvfVDq0y2jhn64zcGegXD
	 bo76IGOiQKdkwsvFmZG2FOKMo3SG46OSei6ggrGckgxke0eEzfNZ+2O48uB5pvwUYrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJEU744C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3C360A2608;
	Tue, 22 Dec 2026 20:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJEU744C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797972675;
	b=mzrIzwF1UgCiT3yXdkW1uEHKleeJrOkfQS05pT4SQqqSel0nj7PddRiXnsoT7cbX2cSz
	 aqVvcYZDxE+sueSqE8c7jW6Zmcjdb6474pBhIdNAAzidAK1BKjbfQV7Yg72xSlmyFeigv
	 Eg+FkgXhcqdhl+D45i5KPCI/VARetHQI9N6oY7GTIWa7k81GeY8Mch6A0EYWWju291563
	 n9QWe3xxW4Ab6CtpWqSzofblrG+AbK2uM0e/FGwv2f02I3+uHN0By+l+adfEpLnUt84lV
	 wCyXS3PGHgAm30oC4zaQdQBcT/Qa99EA2oYz713Ygg52iIkaeF1KBlhY1M+D4WCuiLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797972675;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pCkEoFloQ4J2TsJgaWU/Y+yqJKSVoPnI6MLkoGay49Y=;
	b=Ohe15jrlnhbHsaoCt85pwEr1mj71wcNsr5DbcaMBi6hzCd60cTB+KOi1lp1XWYivrvv7
	 pwbzc2sabwiaxF/tcZ2/82VQ4r9uXX2L+JdI68v6by/qDxrMtdaE5/LnIm24g4eF+MXNw
	 cxXzRuZ/D2LWW8DDvoRgOh8Gt53BoqBWw2HPEpB3Gl0v6rYrbrXlW3rT2ab+gRj/y2EW8
	 SchgvdTIwRUVbFdhXj29qVLIOu6/5SnIcrUy7DE5ssW1GYlmJyt37VYBT2WcClilBldWl
	 xLQEWCKRlRTGHqKc442/V7tQXINHRuPgjxSdlax5OcminsyqGHad4kqcEmSyl3hpbag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1FCC81F00AE9;
	Tue, 22 Dec 2026 20:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972675;
	bh=pCkEoFloQ4J2TsJgaWU/Y+yqJKSVoPnI6MLkoGay49Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FJEU744CzAg4rnZ0KHzzqlKu98vsgMFQpjz0HXADKJW4ivqBlmQqxLmM2n0RL1qg6
	 IbVes2qU1YZPe7gXwojUDEyo/+/LZlvzEvyYxvk5XyCq4PEE9cgiFpsnoHZU3jQ90X
	 1xiHhdBrUE+ROfK/phzgOCm96DMxdELwn7FO7U0vj79Jdb1RfGLWwa6BBOV3Ipy5ZK
	 orMKgbjiZljyfZc974c0yp27oQwI/XEiKOXMjV+3cwqeQBvUe8tPYQfGcW30oFnKSc
	 1ZfQDVfp40WYqc6eZUaFQ00iBBYrWZVSMSS00P//8X40mSwk6E1ZrJLD9GHkQz2oLj
	 ahkJ4e9aItTew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9DBA956AF1;
	Tue, 22 Dec 2026 20:51:13 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 22 Dec 2026 21:50:23 +0100
Subject: [PATCH RFT v4 11/13] clk: meson: g12a: enable rate setting for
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
Message-Id: <20261222-aml_pll_clock-v4-11-ea35e7707803@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2032;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=H7XH9xlOS0WpuK8LBVaE2/orSHbJxWUCoHK7x0iU+eo=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bWo13PmE5/XvHwTQGbm5a32WH33U3H56y6+8Ld9eXyt
 qMsawu2dJSyMIhxMciKKbL0z7U88e7y0TNf96inwMxhZQIZwsDFKQATeeXDyPC480PYHfd10sV3
 3mpu4uOODVooxrTzhv4JA4ZIt7+2pisY/ocUXDn0MmPPNrH0uYpS8h6lZQE18gsNX+cUe5xvWFT
 1iQcA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Now that `meson_vid_pll_div_ops` supports rate configuration, switch
`g12a_vid_pll_div` from read-only to read-write clock operations.

Add the `preset` bitfield definition in `HHI_VID_PLL_CLK_DIV` and drop
`CLK_SET_RATE_PARENT` so the video PLL divider can adjust its ratio
independently of its parent clock.

Add CLK_OPS_PARENT_ENABLE and CLK_SET_RATE_GATE to make sure vid_pll is
disabled and its "hdmi_pll" parent is enabled.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/g12a.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index b403fb3aeb73..4558d1a0b831 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -2907,6 +2907,11 @@ static struct clk_regmap g12a_vid_pll_div = {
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
@@ -2915,10 +2920,10 @@ static struct clk_regmap g12a_vid_pll_div = {
 	},
 	.hw.init = &(struct clk_init_data) {
 		.name = "vid_pll_div",
-		.ops = &meson_vid_pll_div_ro_ops,
+		.ops = &meson_vid_pll_div_ops,
 		.parent_hws = (const struct clk_hw *[]) { &g12a_hdmi_pll.hw },
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_GATE,
 	},
 };
 
@@ -2932,6 +2937,7 @@ static struct clk_regmap g12a_vid_pll_sel = {
 		.offset = HHI_VID_PLL_CLK_DIV,
 		.mask = 0x1,
 		.shift = 18,
+		.flags = CLK_MUX_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "vid_pll_sel",
@@ -2942,7 +2948,7 @@ static struct clk_regmap g12a_vid_pll_sel = {
 		 */
 		.parent_hws = g12a_vid_pll_parents,
 		.num_parents = ARRAY_SIZE(g12a_vid_pll_parents),
-		.flags = CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1



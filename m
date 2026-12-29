Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798544676;
	b=iP2dytWsHvGacPsRmofO8bJSw55Fr3ro1GciBYqWe953afnzdycYVGjTW8dIwvAjS/iq
	 ispAAftmg6Yo+DRqq1u7h3y+c0yVnqIhvxAGHnz8vG/cKd6aGI66Rz48ewe0j6litI5YX
	 FLgh9wYB/3pQ+AJk4v4oU689soCv34i4Oyi4bkbnQDoHYtqQv9wODxvl9XXcQfA7jT9vU
	 VFWKxnSFVb9o8WQLx9nI9GUp7zIjG/uBHCRxlwLlnxBcrRZeL2dg2VT+jZSfNcsvWGsDS
	 +A+gvSeAAMEKbz0htIyN0zek3mODvkpomOshi9vQWNEB9ZSzFCtB+yOGGGvPpBHfPrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544676;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hx3fUHfi3W76K347IoXCTYeNQS0N2lhNeBCwboJ5xO8=;
	b=RYGa4eGy5RdnXYnDZoaPABv6tuXv2jE7glKGhLlwHrNoFFcj4RlpyqZBaL89X2leoMPI
	 ZC6wgZKsSTqvGkDx6PtbnTWT8f4WQwhKhlQaoR2YlmBI/KSeELeviBLsaOhja7bvDWa9u
	 EygvfmyEVCsYfF4Fz8P901VOl8qeizUcvEUEccctNaxWCfl66I7PjEzSjTOG2gLM4Qame
	 MGITjNdLg7GBLOln5Z5M8Wf1+K1ZXTLjjJTKKSAawKUSl5ewVV8Ga1tnkbJheYPxgilqf
	 E2/C/TTyvqTs/xx052ba0kOBjPUj0LqMOTKXaem7CKMMTf7gB1yVjqeLJXM61g7SyCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2t97GmP;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77205606A6B9;
	Tue, 29 Dec 2026 11:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2t97GmP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544676;
	b=t9Cw4xK35UmX/spDqRPvboVL2yUhOtbhwpUUshdm6koCZk0DreLpH/uClyfkBDdE4u/L
	 dHtDIEXJpHAw0Xn3Vo/j/3o/zTfUAAqyV9NuMSlQ5TwW/EQ86jJtJbULnWSLlUnZNRFGU
	 tuOUq9UenP5kAAw06x47coEAIu5RGpY1PIEsBYiA0aJm3RrfKFQ4Ueyhd0Kut0hQR9dLN
	 jnBBG6XnZyFMwljVOhEXNwYNAuwu+SSPlfQlJiYiGnESfQ6LT+FG72YYlCvn9q5H4Blf5
	 jkLv8Lz9UUiDez/9k+W8+ncf8OXZP4k2Y3bYeXVWmtumVfWfAmOfm1RPsxnpAfkzchQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544676;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Hx3fUHfi3W76K347IoXCTYeNQS0N2lhNeBCwboJ5xO8=;
	b=reICwyfL2HvipXi8AVqLFv3T/s7lrKTazRXX2AAcD0zYmUGwPUmytefGfFiF3sOhID9b
	 M6DlaOLfAkFEEQ7aO+T7KXHLgBd4IeJ3hHlhRDLjJ1AS7fG/SJNDkcO9uGVpUWCVAC7rk
	 B/tJsxOVyybi2jJ0hoTTMZDTRUjyR/G/2co9qMsIbr4wpS4ZrBeUmRlLcLcl5PEliIstV
	 b/kmWENcJnDT5Kkd5Z8iewWW+U1gmizycFCa7GjKL+woO01hKwbzQ8YgmjQqwo/vUe0fW
	 PdinkDi6WT/APgrat06o86/uLMwkCKV8KQMy6+5t+wDav8cm7+UnK7SfO+v9+uIhzAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 30D141F00AC4;
	Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544676;
	bh=Hx3fUHfi3W76K347IoXCTYeNQS0N2lhNeBCwboJ5xO8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n2t97GmPgrJFSjW7j4xoaYVv+Ont6LaoeKOAeHQ9dw2AjuBncqVlA4RNy5Sy4+Joo
	 khyCVTifKXVUubKKJnjqlc80cbf6NN4GSbeK+4sY/CjX5DqZpKcMkCWeFywlWgefOq
	 hz7ehZqT9y9Mhnu172yDLAUq6jEFE3KInsiTyviRVJO1G1QcBz8HQnHo9DN95gkatm
	 JoqOsrFxhaXPkOflekIfW0BqLcvjmJY6bY/K207BaZZ1UAWsXDuSTyZP6ZtyHcuHPS
	 1l2lFQGkuCL0SJLTZlBt7Th+2MuHrXjkEI71ItMoEs6OpX/fnSgFVzThFWS2yCp5PN
	 60zOcnBELfM4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1648358637;
	Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:29 +0800
Subject: [PATCH 05/12] clk: lpc32xx: Handle divider_get_val() errors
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-5-7a2384e5ab56@amlogic.com>
References: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
In-Reply-To: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Biju Das <biju.das.jz@bp.renesas.com>, 
 Zhangfei Gao <zhangfei.gao@linaro.org>, 
 Haojian Zhuang <haojian.zhuang@linaro.org>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Bintian Wang <bintian.wang@huawei.com>, 
 Michael Turquette <mturquette@linaro.org>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
 Vladimir Zapolskiy <vz@mleia.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, 
 Chen Wang <chen.wang@linux.dev>, Inochi Amaoto <inochiama@gmail.com>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Archit Taneja <architt@codeaurora.org>
Cc: linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-actions@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Inochi Amaoto <inochiama@outlook.com>, 
 sophgo@lists.linux.dev, Chen Wang <unicorn_wang@outlook.com>, 
 Stephen Boyd <sboyd@codeaurora.org>, linux-sunxi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Jian Hu <jian.hu@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1455;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=3BYr2SmwjLJ/t7+YQXV+4uOaPergXe1COf5oA5VZ1tU=;
 b=vLbhYw13k1cwpyLmaUitHYiJkeUvo0etwurzjWFUA3k7A/Zv4RmbMCMulu1QrSTJaJLZ/XdeR
 TgVPiNYk/iIAtXSHTsco/hlq4xS0cmr70HmDiQEtiXylPCmxTLE6mwd
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. clk_divider_set_rate() stores
the result in an unsigned int and writes it shifted through
regmap_update_bits() without checking for an error, so an invalid rate
corrupts the divider field instead of failing.

Store the result in an int and return the error before updating the
register.

Fixes: f7c82a60ba26 ("clk: lpc32xx: add common clock framework driver")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/nxp/clk-lpc32xx.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/nxp/clk-lpc32xx.c b/drivers/clk/nxp/clk-lpc32xx.c
index ae2fa5341a2e..961985e27bec 100644
--- a/drivers/clk/nxp/clk-lpc32xx.c
+++ b/drivers/clk/nxp/clk-lpc32xx.c
@@ -983,14 +983,16 @@ static int clk_divider_set_rate(struct clk_hw *hw, unsigned long rate,
 				unsigned long parent_rate)
 {
 	struct lpc32xx_clk_div *divider = to_lpc32xx_div(hw);
-	unsigned int value;
+	int value;
 
 	value = divider_get_val(rate, parent_rate, divider->table,
 				divider->width, divider->flags);
+	if (value < 0)
+		return value;
 
 	return regmap_update_bits(clk_regmap, divider->reg,
 				  div_mask(divider->width) << divider->shift,
-				  value << divider->shift);
+				  (unsigned int)value << divider->shift);
 }
 
 static const struct clk_ops lpc32xx_clk_divider_ops = {

-- 
2.53.0



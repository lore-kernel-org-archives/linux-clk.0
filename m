Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798544689;
	b=ALYbkTd61RNF9hSVJnHwD0f2/exXdpNbqmTC9YV10vjkJI6E3GzDyQSDdIlvIdwWyzxV
	 yFcsukHT2TIsI8dAuOWvr2Mn8KaTn1lL1t4mjBvvgn/HgVStajkub5ALW+hd5WXR9rm4U
	 2XGOZ06kU1BGwgNKAHtFg2O+Dk612T3aTNgGMPsK/1jSeRYLWNWP2PdLE4E390fVEy/O5
	 Fb6ZTjUXTqXx0JJ4nkNxh7Jw/c5msy6kmDabRtiDCMNciEqCkuiQK6eVxSJUJDeTvU63f
	 fdW4gF3uY2C7H4EGqvor8+HFPfQyBbNc+dS6m44APsaDnxZbbGh8z7VdVt69dnXj/iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544689;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d5GRNe8PyToI9feTYgXGL3EtsYUYjgXHmWhTw/YPAvg=;
	b=GxUzZX9tYLsyXdWqDIi3s2T3I+xePkh/gsFhcK3ptOLgziK2/cfKyNCTPAcbq55rsPfk
	 r8eFBt0CEauMlFxTM0mNCjTNM/ZXZsYkvzfbxNs3OvXsDN0UNqlpVq0bUkkwdXS3a2n4E
	 52mL5lB2GfqBDP2KeSOpINkakcrKUup+qR1XfzRYZ7YTB55tVLZNCIFpT8N/NmMRwzMYg
	 ImVX6rR6zzNO25Azy7SK1AmM//ChmuG2R6FEqBY3lvnoQACazG2cSCPW7SM1f7bgdv4l5
	 XSIRcUooJldWneDRH8Rh6WNW9xKQ3wPUyGuKzPEv8l3TYUWy8BG3fGNgryQlLV3OD/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV1mTC4G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41C660A2611;
	Tue, 29 Dec 2026 11:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV1mTC4G
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798544688;
	b=CRaGS2TtStn7GvuyzGZ0/5uqfg6CZM38xNpg9WHuZB3BR3E2amQKGosEy2Yraot2uYy1
	 01Xm2Q+RMuNq5xMyrHL/ClOTYbHC3hd3XqDetajIOqITs1gJLo+idngch8rEk+bPJTYMy
	 mgCRDPTt+QHA+Vp2LpLp/+1t35KeNJtWfNxEUdcZJcqB10RsdbR8CX19Yuhmw+4nro9Pk
	 bDo85atYE5LHkv8ZsxVznvagt0uQGlASdILljl3ZRcoGRLBk73Ve8haS6vEdpx6yIP5H3
	 v7V9yMhrTYee8oxwFYii/1NWlUIVK/UUhpwEv+m2kWFTo+TtCc60UY1XZrAUaHB77zA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798544688;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d5GRNe8PyToI9feTYgXGL3EtsYUYjgXHmWhTw/YPAvg=;
	b=Amvm7vq8yLg3/gtnRk3NHjaevS0NevS/2qnmzsUSOhKsSAuT5YSjeDNhrGbuh5o2Efqx
	 DPzbCLNlvBNTVjjHaXNer0LholgEefU9QpLPMoyuB/lSsUZMh6+GQW3vP/dpOQfoccsq5
	 HuLgFOwDKJCQKcPz4139RIWvNh0S63Wey50TyH5QrgrllUUXAuvJNytGJfqnXnKt63iyd
	 w12RbNlEWw3JZxbQJJlWDjseQ/HFiP34YVQSZXYvVcoI0shbitq+eqNV2IGUnrY7ar/sN
	 Xs0S8TpxrewK+r5e8lZ9O9kWDzsTAmkEVuArgsy1S0a14kiizYA/a3Fv64VCYnU1oEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE42F1F00AEB;
	Tue, 29 Dec 2026 11:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544688;
	bh=d5GRNe8PyToI9feTYgXGL3EtsYUYjgXHmWhTw/YPAvg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LV1mTC4GSvN/NxSY0Lf/JdiSgQ+xp3tc7tEp1IsePZn/nPKltH+RHvhvA+Ssa2HK2
	 UF0MjxGr1vi7csreyy6kbdpjth1j/Lv0XPXibJI0IipsRw8ilEtfYU8Z0bv/NDUIex
	 Trz6AiSkqc0G9Z1lNja+Sw98v1P+vVKqq/cYLD1Qyu26/UTzI/MgXCsWpn8uCQM31s
	 hbxA/pZ4FedI7sFR5xAhWG+Gu7MWVbXzIudAqp+7/eUto4dqZx3G+4+ByKRI926A2W
	 tFGPT3acTuJgCxqSLOTVS04ZMnuvgcObetmzzJxu+SfLcr8ugn7QxDIGAHdFXiAL22
	 2HI/nbTPCQeOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E24C958642;
	Tue, 29 Dec 2026 11:44:32 +0000 (UTC)
From: Jian Hu via B4 Relay <devnull+jian.hu.amlogic.com@kernel.org>
Date: Tue, 29 Dec 2026 19:44:32 +0800
Subject: [PATCH 08/12] clk: sophgo: sg2042-clkgen: Handle divider_get_val()
 errors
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
Message-Id: <20261229-clk-divider-get-val-checks-v1-8-7a2384e5ab56@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798544668; l=1634;
 i=jian.hu@amlogic.com; s=20261225; h=from:subject:message-id;
 bh=9Y1ZL5rQo2cXCbW+Qo9Tq2nPcn4l5tXlE9DBPhBeDA0=;
 b=gtalDBJ2DviVX9g6m6oP5KqiWZV0X4reKUhuWsujKheABtmGIqxi3tnt1yFspE/l+nonYoAWg
 axaqWAG7Ux2AVSsQLQNFcAtTHEoOqF2h0XTDWewsuZj5A7qDjxCLYFV
X-Developer-Key: i=jian.hu@amlogic.com; a=ed25519;
 pk=s0vLpX6fGNATP1IjsnrN0QwjwQX4WKz+dLjyhwULRvU=
X-Endpoint-Received: by B4 Relay for jian.hu@amlogic.com/20261225 with
 auth_id=1994
X-Original-From: Jian Hu <jian.hu@amlogic.com>
Reply-To: jian.hu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jian Hu <jian.hu@amlogic.com>

divider_get_val() returns -EINVAL when the requested rate cannot be
represented by the divider table or flags. sg2042_clk_divider_set_rate()
stores the result in a u32 and writes it shifted into the divider
register without checking for an error, so an invalid rate corrupts the
register instead of failing.

Store the result in an int and return the error before updating the
register.

Fixes: 48cf7e01386e ("clk: sophgo: Add SG2042 clock driver")
Signed-off-by: Jian Hu <jian.hu@amlogic.com>
---
 drivers/clk/sophgo/clk-sg2042-clkgen.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sophgo/clk-sg2042-clkgen.c b/drivers/clk/sophgo/clk-sg2042-clkgen.c
index 9725ac4e050a..1fa8afa710df 100644
--- a/drivers/clk/sophgo/clk-sg2042-clkgen.c
+++ b/drivers/clk/sophgo/clk-sg2042-clkgen.c
@@ -205,10 +205,13 @@ static int sg2042_clk_divider_set_rate(struct clk_hw *hw,
 {
 	struct sg2042_divider_clock *divider = to_sg2042_clk_divider(hw);
 	unsigned long flags = 0;
-	u32 val, val2, value;
+	u32 val, val2;
+	int value;
 
 	value = divider_get_val(rate, parent_rate, NULL,
 				divider->width, divider->div_flags);
+	if (value < 0)
+		return value;
 
 	if (divider->lock)
 		spin_lock_irqsave(divider->lock, flags);
@@ -233,7 +236,7 @@ static int sg2042_clk_divider_set_rate(struct clk_hw *hw,
 		val = readl(divider->reg);
 		val &= ~(clk_div_mask(divider->width) << divider->shift);
 	}
-	val |= value << divider->shift;
+	val |= (u32)value << divider->shift;
 	val |= BIT(SHIFT_DIV_FACTOR_SEL);
 	writel(val, divider->reg);
 	val2 = val;

-- 
2.53.0



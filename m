Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372988;
	b=hc51tNXU7wYkMDE3JV3NH1+yks+rGFd2FOogIu+ldHZX92CJLa/z6mVu6F/+cJ1Q5Efe
	 hjeAjYfy8IdnwCuQ00zLaaarf4P8Idewwp1flelDG4wetEIHOazEwclC+7sVLkkMcCXgm
	 LZLmFXlHa1h2ZtbuPx6SwudfrMepJnuseEIFNnYrlFYiRqsq0hlAdYSnzOMJj1ZNuis5K
	 0MtiaNkhLQD0A9zFIPKRl0C2TXtz5GUDO3uhRG2FGGtxulXi/s8tvvMhHDh/Myts1B4/P
	 xf/ERYqw8ve0WFS7DufLgoKz9XBHt1Y9Xl2R1D73dMH+oiz/adK+zhSmCabyEzqZA3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 Message-ID:Subject:From:To:Cc:Content-Type;
	bh=CY0vnKhkRarywexlRGt6dCZQGHHnntvqoaLIKEupV6E=;
	b=d39dLKPGOwhOr2QjohUZGZc2tjLJ0ZbYQhKZA5cyVKtsWXJlOF6Z1pb8rHeHW2HyXQg3
	 Kav9JupI/tJVKstfpagj+zsMLLDxlHiT49geskps88JiF3luf9qZM3Mhqp9ZeV6QZ6cWj
	 47XndSEs8KcTFfyZ0H2LgKk11hJP/Sc7azB83gaq1BkXz7sSdYZNre0ahqDvtRjjxOjNI
	 JmeU4GurKFBedd4QKNaI/rQCT61ljKmXVVVQtuELNllq/Eh4EBV/I4MFZDH5a9/X1lu67
	 oDA/38tcxl8kYlj30AaT1H+qt8uZfwSySGycKSafI7vOY9kE08G3Sv0m0MvKWUq5pyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cpUzEOUl;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5098606A31F
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 22:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5098606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cpUzEOUl
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a486ff73aso2449027eec.0
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 14:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797372987; x=1797977787; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CY0vnKhkRarywexlRGt6dCZQGHHnntvqoaLIKEupV6E=;
        b=cpUzEOUl0FzLe06vlFax32LIhSS0inP+TynDb09PIcXd0I+mpl6svzHl9GM6JSoauY
         /rr8cBlBOodp4u4rU5KJJ1iy/CSaawFa9/hRS+emJ/Um3b/0PS9Tsfa0y6rLbKIZr5H/
         XlvI+giEowIEQfff1d8wq1d4kpJU+esjj+WYVDN/vtaVP4+CYfm0GnmTlDlzYW+dQ+ro
         aym5ynOzGmWH2ORCCZgfSD8Wn7nL8Pyl0k/bBth9ZpEZ4LZZKo66xvdqTB3frHImhuIq
         mOioy4Y6gMoZU/bxduwAw/4bHrGar4AiXv6bxRrrg58aKzwmFWkdjxvNP2l4d2iBnC7E
         fISQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372987; x=1797977787;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CY0vnKhkRarywexlRGt6dCZQGHHnntvqoaLIKEupV6E=;
        b=pZGuZtdI+UuhzT15LGASDN+zkVWGazlFcsURu82eIrRXFoJAAJTfjR1gV3HB2T4dzB
         arJTxKK91EK9BGPAl2Ac+GEkt4VjQ1Q5OZSQ6N8tWMtlz8lZqdusFgYHz6HnZwHnbLdF
         RtBidiQ1ggJSJ1byOvaYodm7BpiIs6O2QJRBGxzrX9HtqzSXqorQwORGaJ8N67GLw5Dn
         utXiYHGAUxvbt+UTfYv4K1BgKge6z6o90FTda04DvzafI+BxGtDub/YGX/VyzZ3zHwLc
         ipcYtBJcuyO5yT/oVgaXSqb3dZArX37B35MWaDDlm+0hpFfO9mvpvw4hsTg25H6qWlJs
         m/nw==
X-Forwarded-Encrypted: i=1; AL+hErGc1NTbfWh9k5jtyf0H6QyFOp99pFDL/T0kGdl7ohOB9X65wqkao6YXLeoQyPpAcBwc3FTm1EeAGKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOh+UGSCTaeUHvIfpAoNr9r4wg/LnuQQT4e49M07EPB3D4gOFF
	wu0uHh8prJz3/z47zS98014AvMmkod/YTy5wfPnBSIzs7inobveAATiG7DyB3Whgt/POwNlRyCY
	ROMPrwVmTbtezDA==
X-Received: from dloo27-n1.prod.google.com ([2002:a05:7023:a5b:10b0:1b6:109:3d9e])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cbc5:10b0:1b5:58d:fd9b with SMTP id a92af1059eb24-1b8ee2cfebbmr141980c88.31.1797372986456;
 Tue, 15 Dec 2026 14:16:26 -0800 (PST)
Date: Tue, 15 Dec 2026 22:15:54 GMT
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-ID: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
Subject: [PATCH] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock gate parents
From: Mo Elbadry <elbadrym@google.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Yongbing Chen <yongbingchen@google.com>, 
	linux-clk@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In drivers/clk/aspeed/clk-ast2700.c, SCU0_CLK_GATE_BCLK ("bclk-gate")
and SCU1_CLK_GATE_MAC{0,1,2}CLK ("mac{0,1,2}clk-gate") are registered
with parent_id = -1. Because parentless clock gates report a rate of
0 Hz in the Common Clock Framework:

1. Consumers of bclk-gate (such as PCIe root-complex clock queries)
   observe 0 Hz instead of the MPLL-divided P-Bus clock configured in
   SCU0_CLK_SEL1[22:20].
2. Ethernet MAC drivers querying mac{0,1,2}clk-gate observe 0 Hz instead
   of SCU1_CLK_MACHCLK, forcing slow fallback MDIO clock dividers during
   probe and PHY bring-up.

Register the internal SCU0 "bclk" divider clock directly via a local
struct clk_hw pointer in ast2700_soc0_register_bclk_div() parented to
hws[SCU0_CLK_MPLL] when registering SCU0_CLK_GATE_BCLK. This avoids
adding an undocumented clock ID to clk_hw_onecell_data->hws[],
preserving both the DT binding ABI and the __counted_by(num) invariant
on struct clk_hw_onecell_data. Reparent mac0clk-gate, mac1clk-gate, and
mac2clk-gate to SCU1_CLK_MACHCLK.

Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Notes (not for commit message):
- Cross-compiled cleanly on ARM64 (W=1 KCFLAGS="-Werror",
  CONFIG_UBSAN_BOUNDS=y) and boot-verified on an AST2700 QEMU model;
  clk_summary verification on physical AST2700 silicon against mainline
  HEAD has not yet been performed.
- Assisted by an AI coding tool (drafting and compile verification),
  reviewed and signed off by the author (per
  Documentation/process/coding-assistants.rst).

 drivers/clk/aspeed/clk-ast2700.c | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 62f490d9e..eb06a41bd 100644
--- a/drivers/clk/aspeed/clk-ast2700.c
+++ b/drivers/clk/aspeed/clk-ast2700.c
@@ -540,11 +540,11 @@ static const struct ast2700_clk_info ast2700_scu1_clk_info[] __initconst = {
 		 SCU1_CLK_STOP, 6, CLK_IS_CRITICAL),
 	GATE_CLK(SCU1_CLK_GATE_LPCHCLK, CLK_GATE_ASPEED, "lpchclk-gate", -1,
 		 SCU1_CLK_STOP, 7, CLK_IS_CRITICAL),
-	GATE_CLK(SCU1_CLK_GATE_MAC0CLK, CLK_GATE_ASPEED, "mac0clk-gate", -1,
+	GATE_CLK(SCU1_CLK_GATE_MAC0CLK, CLK_GATE_ASPEED, "mac0clk-gate", SCU1_CLK_MACHCLK,
 		 SCU1_CLK_STOP, 8, 0),
-	GATE_CLK(SCU1_CLK_GATE_MAC1CLK, CLK_GATE_ASPEED, "mac1clk-gate", -1,
+	GATE_CLK(SCU1_CLK_GATE_MAC1CLK, CLK_GATE_ASPEED, "mac1clk-gate", SCU1_CLK_MACHCLK,
 		 SCU1_CLK_STOP, 9, 0),
-	GATE_CLK(SCU1_CLK_GATE_MAC2CLK, CLK_GATE_ASPEED, "mac2clk-gate", -1,
+	GATE_CLK(SCU1_CLK_GATE_MAC2CLK, CLK_GATE_ASPEED, "mac2clk-gate", SCU1_CLK_MACHCLK,
 		 SCU1_CLK_STOP, 10, 0),
 	GATE_CLK(SCU1_CLK_GATE_UART0CLK, CLK_GATE_ASPEED, "uart0clk-gate", SCU1_CLK_UART0,
 		 SCU1_CLK_STOP, 11, CLK_IS_CRITICAL),
@@ -877,6 +877,18 @@ static inline const struct clk_hw *get_parent_hw_or_null(struct clk_hw **hws, in
 		return hws[idx];
 }
 
+static struct clk_hw *
+ast2700_soc0_register_bclk_div(struct device *dev,
+			       struct ast2700_clk_ctrl *clk_ctrl,
+			       const struct clk_hw *mpll_hw)
+{
+	return clk_hw_register_divider_table_parent_hw(dev, "bclk", mpll_hw, 0,
+						       clk_ctrl->base + SCU0_CLK_SEL1,
+						       20, 3, 0,
+						       ast2700_clk_div_table2,
+						       &clk_ctrl->lock);
+}
+
 static int ast2700_soc_clk_probe(struct platform_device *pdev)
 {
 	const struct ast2700_clk_data *clk_data;
@@ -1004,7 +1016,17 @@ static int ast2700_soc_clk_probe(struct platform_device *pdev)
 		} else if (clk->type == CLK_GATE_ASPEED) {
 			const struct ast2700_clk_gate_data *gate = &clk->data.gate;
 
-			phw = get_parent_hw_or_null(hws, gate->parent_id);
+			if (!clk_data->scu && id == SCU0_CLK_GATE_BCLK) {
+				struct clk_hw *bclk_hw;
+
+				bclk_hw = ast2700_soc0_register_bclk_div(dev, clk_ctrl,
+									 hws[SCU0_CLK_MPLL]);
+				if (IS_ERR(bclk_hw))
+					return PTR_ERR(bclk_hw);
+				phw = bclk_hw;
+			} else {
+				phw = get_parent_hw_or_null(hws, gate->parent_id);
+			}
 			reg = clk_ctrl->base + gate->reg;
 			hws[id] = ast2700_clk_hw_register_gate(dev, clk->name, phw, reg, gate->bit,
 							       gate->flags, &clk_ctrl->lock);

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193

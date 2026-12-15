Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374333;
	b=bsZqcmhkInkCEr8LZx77mRlzALXnMlrCKe5rrt6K17cKLtTNTY5OP/yvXQBBgHUXWL/a
	 D2By3l9BMXmlQdZKUb1+5L4OToJTuQ1wblvgTJ2m8ON4o9bGDDIXS3vn5ljJlJYAKwsAz
	 45OPCLGKJ9zTDE81VEFf/MeTKBwP+zi0tpsmCTqVO51RGF+RSkZtlt6w5HGTv9758i3sc
	 4DvVf/WpCQJmYE4i0p4liFVkegygOoSr8WqpubwxwqHh+t25NiIXZYyyPRiDwIqmzp0ko
	 jFVllXBpOPMnLoxzjP7gDFc3jm5pzf6kxyKai5Q+8XfVRRLhkLITBvTOyxY2VBSmlqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YjnZOKK/mQ8dQuVtRG3J+7DEgErNXNVkeVNOgGRbs30=;
	b=B245vJ2WMpPi9WjT99LF17o5YaQt0LnC/cMuevtT6gMN3nbRpyCp7dxg/YvtNrghkrxw
	 BHoGONb4IQ6J3kHF0Z1XpCZM21QPQe6ZAMDKdgfg71pkWDKn6yrlF+vwhEC+SED452wP/
	 uet6YIuRVs3U1/EuTFC9+wEiqzkt1gFoyxeRyHxg6gswiKQRN4TZQhmZON9nPbVA04GHr
	 ohlFr14Xk9YdAKSdzZQijwgp7xjiaQ2zXfNc7RQuBcO7tKUqDSeLz+ET6YnBBVmg//uEn
	 4qCREdYaUh62B5hgSObuY2pyqLXd6juR6d/7XEpsOgkpX38/E3fTTslePVOukZGhQUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TncEZ8V7;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61336606A31F
	for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 22:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61336606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TncEZ8V7
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so2226249eec.1
        for <linux-clk@vger.kernel.org>; Tue, 15 Dec 2026 14:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374331; x=1797979131; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YjnZOKK/mQ8dQuVtRG3J+7DEgErNXNVkeVNOgGRbs30=;
        b=TncEZ8V7A/s+YZwvInRH52vrjQeAKBRyTFyp3M3dH36tEHRj8qexSeU0WDM4MFBFLl
         MG257J/rMUoG5Qipail1YXmYcnTrfoc5XoHulBiuvcqfjKqRjA9PsP7Bwif9oobTEaAc
         9LGHLgfYqoDEQjrguSsFjrClaP/atawGghEfVIjoMjwdnpYMb1kx/J54+uTHm4oJpIVt
         7PTtXIB6KS+CH7T8KIu8Ufv0HTVyh6qqMy7WHq8k33OxXYaEXA0dT74MdjIoHWUA7EMj
         6mS285OuxaSFGU50mnwnvHJjBXm8d4D8LZYVwp9dzp5+2T92CMiIfcpCoSoiz8ZlVivG
         sEfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374331; x=1797979131;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjnZOKK/mQ8dQuVtRG3J+7DEgErNXNVkeVNOgGRbs30=;
        b=po9LnhKchIv5efM5LDRoySwMyqqHne+VbSqQCbVBgl/7IC+E7DdS+Xi/gyvYLJOmhV
         Cxg8HqLcTgSyzHcmzfucyOaGZ7OPa+YhMjie1zdQzufbGdjfuf2JsV591ujtKOrxdZ1g
         vYG5N+pDq36eu2UY1ntzk+q3gEGzco0O5U2LmWGaaFzgBmsz2EwsONyUhm4v1vGkAQua
         LjgTgC1nWGClXnfyCizSzXCKqifudTd6Q6oT7AKvPOaR8F3rXA/Rr6Zooxq6XU0vOd6M
         CI46dMD+AtH0jx245mF5lvDWI5Gx7KjgFawCCmG+yfNmA/l1R+PDfTKTCOuOV9lkHRgO
         e+7w==
X-Forwarded-Encrypted: i=1; AL+hErGHR/wLQ4q+IoK4m9nv/fnOfp2MIVIO7Sh4FQMS60t8bIP0vR14RE+0ofPzd07tIaX0BsfKMh7BHQM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRzTCvZugeH3uue4gIIihuqaMXXMME4bwUjdA5KNRJN86LOZUW
	tyObNd+f+PTPqRNWzSs7hE0gw7I1DuAFmm1uZ4bbmgf+UPtPvnr6zmCFuTcBqRIUg0oblBWfo/M
	x9IMYcXWNoDy1QQ==
X-Received: from dlgn11-n1.prod.google.com ([2002:a05:7022:b18b:10b0:1b5:35b8:3a82])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7023:ce0:10b0:1b6:1e04:6f2 with SMTP id a92af1059eb24-1b8e706b3f7mr228290c88.3.1797374331062;
 Tue, 15 Dec 2026 14:38:51 -0800 (PST)
Date: Tue, 15 Dec 2026 22:38:23 GMT
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Message-ID: <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
Subject: [PATCH v2] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock gate parents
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
on struct clk_hw_onecell_data. Unregister the divider through a devm
action so that it is torn down before clk_ctrl and its MMIO mapping on
probe failure or unbind. Reparent mac0clk-gate, mac1clk-gate, and
mac2clk-gate to SCU1_CLK_MACHCLK.

Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Changes in v2:
- Unregister the internal bclk divider via devm_add_action_or_reset()
  so it does not outlive clk_ctrl on probe failure or unbind (reported
  by the Sashiko AI review of v1).
- v1: https://lore.kernel.org/r/1797372954.series_2_clk_ast2700.00.elbadrym@google.com

Testing: compile-tested only against mainline (ARM64, W=1 with
-Werror, CONFIG_UBSAN_BOUNDS=y). The v1 logic was boot-tested on a
downstream 6.18 tree under QEMU; the devm unwind path and clk_summary
on AST2700 silicon have not been exercised.

An AI coding tool assisted with drafting and compile verification;
the patch was reviewed and signed off by the author.

 drivers/clk/aspeed/clk-ast2700.c | 46 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 42 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 62f490d9e..f5ff59656 100644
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
@@ -877,6 +877,34 @@ static inline const struct clk_hw *get_parent_hw_or_null(struct clk_hw **hws, in
 		return hws[idx];
 }
 
+static void ast2700_clk_unregister_divider(void *data)
+{
+	clk_hw_unregister_divider(data);
+}
+
+static struct clk_hw *
+ast2700_soc0_register_bclk_div(struct device *dev,
+			       struct ast2700_clk_ctrl *clk_ctrl,
+			       const struct clk_hw *mpll_hw)
+{
+	struct clk_hw *hw;
+	int ret;
+
+	hw = clk_hw_register_divider_table_parent_hw(dev, "bclk", mpll_hw, 0,
+						     clk_ctrl->base + SCU0_CLK_SEL1,
+						     20, 3, 0,
+						     ast2700_clk_div_table2,
+						     &clk_ctrl->lock);
+	if (IS_ERR(hw))
+		return hw;
+
+	ret = devm_add_action_or_reset(dev, ast2700_clk_unregister_divider, hw);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return hw;
+}
+
 static int ast2700_soc_clk_probe(struct platform_device *pdev)
 {
 	const struct ast2700_clk_data *clk_data;
@@ -1004,7 +1032,17 @@ static int ast2700_soc_clk_probe(struct platform_device *pdev)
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

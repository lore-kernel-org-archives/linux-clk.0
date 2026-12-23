Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047308;
	b=GF5goAjlxvMw2hbYzZlhBx3IyXk3eHLzWxk/l43XUpJ2QF8RLfHVUmdFl76iRNq2mDqY
	 /MxeCdFFANLElGZo4GAq2GGZ0gxrYai184M4dGwYzN/vuTFHFtqWxe3jznmyEouG+6GRl
	 pAS1d7/Cv1ZAJMBSO+2s65FtCM4fgUaR9JniBgC9tziD5QaIZR9kxhpGjbaabmbjGzy4E
	 HZocmq67ZN68ZBQWtK8/MoI8ahRoX7BShURuy7JBdQcZG/0xXqBmzULXtmlfnxg/jTUVn
	 0Lfl+j3ND5Q1I3MxwJaQjrinWYSYy4C93FRGSUoKpoFCuqLc4IKpNaTFtfAE4GlDI4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=GisSgArgLBXu58ZXlj0LUi9CLaPPSg0huw36p6gNGlM=;
	b=nvAdKZuQmLK8Lip6g1JUZFz3E8O+JOTBEzwckGe1qzrLY3bjlZr3hgAsdslmZSB1k4+K
	 XpDMPxFNAmGF3DEuYgx6ilDrkEnlqEDPtuSg1TgmZGJEnh0eLQuMskaEI0rfHgHB1J9bj
	 l/9zR6u51M+Nnb2HrNrV7KYYuZ48MqZ70oV2Iero0i7Bq8iBa2+U5XelPlOCWrJdOUqFv
	 PNFrry5r2mpe6nssrQ22Yy9BoDPjilR9hye3C7hRX/WvSXf1rfJMFi5M2gySmmFECSWSr
	 zpAQqkpxF/ndRiJbecMT/WnZ9Y8Rtnm9IVbCfhqWlK3MVU3wNZDb1jYmIZv5AEmyWKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUuPX6cd;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA265606A31A
	for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 17:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA265606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUuPX6cd
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2901683eec.1
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 09:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798047307; x=1798652107; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GisSgArgLBXu58ZXlj0LUi9CLaPPSg0huw36p6gNGlM=;
        b=jUuPX6cdv2yl6IDMceWeTCUkaBILexXjDJRzBdeXIC021dWaqYUUqtSH8TuJyFz6ff
         bA1Imf/d/0aqEECL5JyHGTdF4cQRFRmxbUthEQOb/KjiljvpwSQmcG2dAd1rW8GX8VKg
         PdVnJRWtg9OJYYsy+ZEwFOK7F85gyxro+sLCmt3MemE+WgMo3gDR05CGLylAPWPPXW02
         ue5i3yi9aYyvJ7kDGLP7FjrCHdtTC4qVDv771zl7EpMEGRkk/jyibbFP699UV3b5sA87
         q7wwioyaAl46XjrwWpwMpYNO5uHSkHxEvHtWcz7duBIJpuours1uEz9Qa2ia9F2V1S8X
         a2Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798047307; x=1798652107;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GisSgArgLBXu58ZXlj0LUi9CLaPPSg0huw36p6gNGlM=;
        b=mETZ/BW0YCLetmz65B47hqA9s9OJTY5SWEntbxDho6fR8z8hiJUnXCy+9Dy6n/zeby
         X+zXzAULYQ4bk7w3s+xFF+T2eQDuDrIVhCxfFv15mMDVuIqkRN7gl0z+5mVLmf59v/TO
         P0LNVRyAewjhifhKhAzwAXP/1Ws2qs+tLq5I9vddNlrUN5vXuCA1f3Up22OvtKFwD6VK
         sErAuQgBALfDv6mlfyYrJu9IfoWmk6LdMS/hv5O0s0zZfSAZE9HejroFU6HBTiskxuLy
         ce25rXXcUq46s1yw505B8tpcVFIRZSDEt+d+TZWgVA9LjU+rRn4/u3y8f6GDkbPzIs1e
         u1MA==
X-Forwarded-Encrypted: i=1; AL+hErHLpd+3TbrVD2DBws3IshQ2dBssCLWh+fOQUoQGcaMGRDfweNPJGqbF8/rJ6bG4i89ZkqceNQ4VFv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6MZIBD7tjNi4EVO4nzf1UWB0foAhS4wMWG1RCjZgCzdtKqDTQ
	H0i/E6B73ToHHK8yItb85oZFdJxiruSglFhuZjyMgD8k+eQ+Y8IqQ+WQH/TzYc5VeFvyOLHXqOA
	sqL8xH015f4kMjA==
X-Received: from dybsy14.prod.google.com ([2002:a05:7301:700e:b0:38a:6edf:5fc7])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:80c8:b0:38d:ae9:2fcb with SMTP id 5a478bee46e88-38d0ae936ddmr4123704eec.26.1798047306567;
 Wed, 23 Dec 2026 09:35:06 -0800 (PST)
Date: Wed, 23 Dec 2026 17:35:05 GMT
In-Reply-To: <1798046763.series_2_clk_ast2700.v4.elbadrym@google.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
 <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com> <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
 <1797531294.series_2_clk_ast2700.ping.elbadrym@google.com>
 <1797617040.series_2_clk_ast2700.v3.elbadrym@google.com> <PUZPR06MB7874918CEECE8D6FFC9333586FF258A@PUZPR06MB787491.apcprd06.prod.outlook.com>
 <1798046763.series_2_clk_ast2700.v4.elbadrym@google.com>
Message-ID: <1798047305.series_2_clk_ast2700.v5.elbadrym@google.com>
Subject: [PATCH v5] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock gate parents
From: Mo Elbadry <elbadrym@google.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Cooper Huang <cooper_huang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Yongbing Chen <yongbingchen@google.com>, linux-clk@vger.kernel.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In drivers/clk/aspeed/clk-ast2700.c, SCU0_CLK_GATE_BCLK ("bclk-gate")
and SCU1_CLK_GATE_MAC{0,1,2}CLK ("mac{0,1,2}clk-gate") are registered
with parent_id = -1, leaving them as parentless root gates that report
0 Hz in the Common Clock Framework.

On AST2700:
- SCU0_CLK_SEL1[22:20] (SCU0 0x280) selects the P-Bus BCLK divider from
  MPLL as MPLL / ((div + 1) * 4) (divisors 4..32, default 0 = MPLL/4),
  gated by SCU0_CLK_STOP[4] (SCU0 0x240).
- SCU1_CLK_STOP[10:8] (SCU1 0x240) gate the MAC controller bus clock
  (SCU1_CLK_MACHCLK, selected by SCU1_CLK_SEL1[31:29]) for all three
  MAC controllers (MAC0/MAC1/MAC2).

Register an internal read-only "soc0-bclk" divider using a dedicated
ast2700_bclk_div_table ((div + 1) * 4) via
devm_clk_hw_register_divider_table_parent_hw() parented to
hws[SCU0_CLK_MPLL] when registering SCU0_CLK_GATE_BCLK, and reparent
SCU1_CLK_GATE_MAC{0,1,2}CLK to SCU1_CLK_MACHCLK. The "soc0-bclk"
divider is kept internal because no consumer needs it directly. Since
ast2700_clk_hw_register_gate() is already devm-managed on clk-next,
LIFO devres teardown unregisters bclk-gate before soc0-bclk,
soc0-mpll, and clk_ctrl.

Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Changes in v5:
- Added Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
  trailer (per Sashiko AI).
- v4: https://lore.kernel.org/r/1798046763.series_2_clk_ast2700.v4.elbadrym@google.com

Changes in v4:
- Renamed internal divider clock from "bclk" to "soc0-bclk" to match the
  other SCU0 clocks (per Ryan Chen).
- Dropped the DT binding ABI / __counted_by rationale from the commit
  message; kept "soc0-bclk" internal simply because no consumer needs it
  directly (per Ryan Chen).
- Wrapped the comment and MAC gate table lines to <=80 columns. (Note: the v3 email reached
  vger.kernel.org / Patchwork unwrapped, so the wrapping seen on reply
  appears to have happened on the receiving mail client side; Patchwork
  v3: https://patchwork.kernel.org/project/linux-clk/patch/1797617040.series_2_clk_ast2700.v3.elbadrym@google.com/)
- v3: https://lore.kernel.org/r/1797617040.series_2_clk_ast2700.v3.elbadrym@google.com
- v2: https://lore.kernel.org/r/1797374303.series_2_clk_ast2700.v2.elbadrym@google.com
- v1: https://lore.kernel.org/r/1797372954.series_2_clk_ast2700.00.elbadrym@google.com

Testing: compile-tested only against clk-next (ARM64, W=1 with -Werror,
both CONFIG_PM=y + CONFIG_UBSAN_BOUNDS=y and CONFIG_PM=n). Runtime
/sys/kernel/debug/clk/clk_summary on AST2700 hardware has not been
exercised yet.

Disclosure: An AI coding assistant (Gemini) assisted with drafting and
compile verification against clk-next; code and register definitions
were reviewed by the author.

 drivers/clk/aspeed/clk-ast2700.c | 51 +++++++++++++++++++++++++++-----
 1 file changed, 44 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 963cc271e..d73a62e87 100644
--- a/drivers/clk/aspeed/clk-ast2700.c
+++ b/drivers/clk/aspeed/clk-ast2700.c
@@ -183,6 +183,18 @@ static const struct clk_div_table ast2700_clk_div_table2[] = {
 	{ 0 }
 };
 
+static const struct clk_div_table ast2700_bclk_div_table[] = {
+	{ 0x0, 4 },
+	{ 0x1, 8 },
+	{ 0x2, 12 },
+	{ 0x3, 16 },
+	{ 0x4, 20 },
+	{ 0x5, 24 },
+	{ 0x6, 28 },
+	{ 0x7, 32 },
+	{ 0 }
+};
+
 static const struct clk_div_table ast2700_hclk_div_table[] = {
 	{ 0x0, 6 },
 	{ 0x1, 5 },
@@ -413,6 +425,7 @@ static const struct ast2700_clk_info ast2700_scu0_clk_info[] __initconst = {
 	GATE_CLK(SCU0_CLK_GATE_ECLK, CLK_GATE_ASPEED, "eclk-gate", -1, SCU0_CLK_STOP, 1, 0),
 	GATE_CLK(SCU0_CLK_GATE_2DCLK, CLK_GATE_ASPEED, "gclk-gate", -1, SCU0_CLK_STOP, 2, 0),
 	GATE_CLK(SCU0_CLK_GATE_VCLK, CLK_GATE_ASPEED, "vclk-gate", -1, SCU0_CLK_STOP, 3, 0),
+	/* Parent overridden with internal "soc0-bclk" divider during probe */
 	GATE_CLK(SCU0_CLK_GATE_BCLK, CLK_GATE_ASPEED, "bclk-gate", -1,
 		 SCU0_CLK_STOP, 4, CLK_IS_CRITICAL),
 	GATE_CLK(SCU0_CLK_GATE_VGA0CLK,  CLK_GATE_ASPEED, "vga0clk-gate", -1,
@@ -540,12 +553,12 @@ static const struct ast2700_clk_info ast2700_scu1_clk_info[] __initconst = {
 		 SCU1_CLK_STOP, 6, CLK_IS_CRITICAL),
 	GATE_CLK(SCU1_CLK_GATE_LPCHCLK, CLK_GATE_ASPEED, "lpchclk-gate", -1,
 		 SCU1_CLK_STOP, 7, CLK_IS_CRITICAL),
-	GATE_CLK(SCU1_CLK_GATE_MAC0CLK, CLK_GATE_ASPEED, "mac0clk-gate", -1,
-		 SCU1_CLK_STOP, 8, 0),
-	GATE_CLK(SCU1_CLK_GATE_MAC1CLK, CLK_GATE_ASPEED, "mac1clk-gate", -1,
-		 SCU1_CLK_STOP, 9, 0),
-	GATE_CLK(SCU1_CLK_GATE_MAC2CLK, CLK_GATE_ASPEED, "mac2clk-gate", -1,
-		 SCU1_CLK_STOP, 10, 0),
+	GATE_CLK(SCU1_CLK_GATE_MAC0CLK, CLK_GATE_ASPEED, "mac0clk-gate",
+		 SCU1_CLK_MACHCLK, SCU1_CLK_STOP, 8, 0),
+	GATE_CLK(SCU1_CLK_GATE_MAC1CLK, CLK_GATE_ASPEED, "mac1clk-gate",
+		 SCU1_CLK_MACHCLK, SCU1_CLK_STOP, 9, 0),
+	GATE_CLK(SCU1_CLK_GATE_MAC2CLK, CLK_GATE_ASPEED, "mac2clk-gate",
+		 SCU1_CLK_MACHCLK, SCU1_CLK_STOP, 10, 0),
 	GATE_CLK(SCU1_CLK_GATE_UART0CLK, CLK_GATE_ASPEED, "uart0clk-gate", SCU1_CLK_UART0,
 		 SCU1_CLK_STOP, 11, CLK_IS_CRITICAL),
 	GATE_CLK(SCU1_CLK_GATE_UART1CLK, CLK_GATE_ASPEED, "uart1clk-gate", SCU1_CLK_UART1,
@@ -873,6 +886,20 @@ static inline const struct clk_hw *get_parent_hw_or_null(struct clk_hw **hws, in
 		return hws[idx];
 }
 
+static struct clk_hw *
+ast2700_soc0_register_bclk_div(struct device *dev,
+			       struct ast2700_clk_ctrl *clk_ctrl,
+			       const struct clk_hw *mpll_hw)
+{
+	return devm_clk_hw_register_divider_table_parent_hw(dev, "soc0-bclk",
+							    mpll_hw, 0,
+							    clk_ctrl->base + SCU0_CLK_SEL1,
+							    20, 3,
+							    CLK_DIVIDER_READ_ONLY,
+							    ast2700_bclk_div_table,
+							    &clk_ctrl->lock);
+}
+
 static int ast2700_soc_clk_probe(struct platform_device *pdev)
 {
 	const struct ast2700_clk_data *clk_data;
@@ -1000,7 +1027,17 @@ static int ast2700_soc_clk_probe(struct platform_device *pdev)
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
-- 
2.98.0.rc2.307.g244b56dba8-goog

base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e

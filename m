Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617043;
	b=ENwyYCjAQSnNLiKZbitgY4FO5aoSthVgbsgyP6+ZAi9FgQMAYbNUDwa5GFyf+5HIMRA4
	 1e+aZVo1Z5z2VEIzLPKbdyFqfd2Yh4bv5zOByb58Uau6VbMg5dwByDmeUe2adGKnOnzkN
	 lFysXJ663Q4IiYTVWRi8imy+9MISCE/5D9kXGeLbSLMDjpwVIKJgcT1sfC3t665QHjayj
	 ae6ri3/LBd+ifzF4xS1Wint3vI59hxInTOsL9Rm5pdzjTOVKixU6MPgq6thb5PqpzdWHs
	 jDchIeU7iNSvDyLRsjq76iHSIGfD+kQxTwMaqGshKxll+5yfIkiO6GEPQjZ0i1DP4Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=29cqcK/N2UKxlM4U0ZifDabA3khiPrPNs01rQX+BBqw=;
	b=mV3RM1OYffkRFCezNz6rak5W2IJpBYihErphs20I+G7A/QAJ1fMRsMv2x4xatfL6vmlD
	 LLvWQqRX4I6zaHUp8Ob9+Ddpo0/AZ+Phdzjk012hkQ7J3mTAAm4EKVIM/X+O3M19UTLwA
	 BB9qPqvkYsxFsJaDIgZNpEXD3H4852S/0tNjBha0FurieatgKjy3Dz+GWxA3o0m2y3DZn
	 6z/3/nFVSLKFRSkhyJPalPl25eEAv1eOA575zCpgNM7U3k0qE7ob6pTsRnBtdlzvkL1Ia
	 FDhdMNS+RlVTNADpRM41IXiifoPXxBaTJ/bD07cVfjHGsPn+yEbcDXY+p5cbTSmIN7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NcDmVozY;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D740606A32D
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 18:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D740606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NcDmVozY
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b6202bd000so4198076c88.0
        for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 10:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797617041; x=1798221841; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=29cqcK/N2UKxlM4U0ZifDabA3khiPrPNs01rQX+BBqw=;
        b=NcDmVozYFTbW5rc0e5s0YKWE/O7wgtf/DUaqsKUEx7dyQf4pyP6rlsNKPE+iS0kIcW
         DgytLupAsw2NDpUw9xkH4xLbKdUBbGnnPIS8j9VrZ4Yd7V2wbXJ/LbjVaH5Kbd6/M3Cw
         CWrjhY52QOYAOFF70JyI/pxpp0IuPQ5kkMkCkv+0zbwtnQ5prN8gcjtK7eIukZFRf17K
         Burt0OZQwy3QerM+64VCUOkx5fDPagLxNKAhLVhbHoNOZfmyRgPW07dXRohbcEPYS5kW
         cGexv3ryrpHQXYXBukm/bL5KvwtUkuMJb8msSTgda04P5mfajNNJcKrE534UGIc61m4R
         Drrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617041; x=1798221841;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29cqcK/N2UKxlM4U0ZifDabA3khiPrPNs01rQX+BBqw=;
        b=TOI5mJZ/pL6/uzCczs9tmAUd4mC5xBUxfXC01qTm4fzStjwqdxO+DSuerndsGzS8OA
         2EriuNLe+l29ap5hK6pAmCFH0EQT2nhczYRWLuADZ0iY4qRNdcKOoC+S1lRUBv7ZkIvH
         XZZY5VAD7B/xTjaHz3zRBGm8YHnv/U+Sb9wEoItA1lLd9RUq5lD2hCJCvJmzYlXCcjPs
         Yjvdwf9XzS4FZxn+c9Vc/n/jLqPxQKolgyPbRscZdQ2Vfng8b03a1wnzyHGif6E8tiuk
         1VpkrI5Rr1Do0oS+XCAXeM/ouqrCUDRLQnLdPvsuD0kWjv+KRaGQ4EQ+UVK8PHg+/KWW
         bC5A==
X-Forwarded-Encrypted: i=1; AL+hErHT6e846RY6ml2CTUAaQj7+irBey2IHmH2idNcHTLmrZH2fRjukVsLRHBXckA5PPXDzxiwvzGwhXIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeRVJfzsQ5LriYxQ32tlNV1+KAvJWhoWlVMJlT/HXf1OrsxEia
	fDC3+d1WkpgNYWAOP9rnxJMg13pwrLkDFCNZpb5/OD0yAcvoCjecQo/figPuTVjtWqj6vrVEFCo
	TN4tifuFqbXvwZw==
X-Received: from dlbts5-n1.prod.google.com ([2002:a05:7022:b045:10b0:1ba:54f5:33f7])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:1719:b0:1b7:7637:2513 with SMTP id a92af1059eb24-1bc0aeb1f2fmr5422463c88.13.1797617040877;
 Fri, 18 Dec 2026 10:04:00 -0800 (PST)
Date: Fri, 18 Dec 2026 18:04:00 GMT
In-Reply-To: <1797531294.series_2_clk_ast2700.ping.elbadrym@google.com>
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
Message-ID: <1797617040.series_2_clk_ast2700.v3.elbadrym@google.com>
Subject: [PATCH v3] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock gate parents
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

Register an internal read-only "bclk" divider using a dedicated
ast2700_bclk_div_table ((div + 1) * 4) via
devm_clk_hw_register_divider_table_parent_hw() parented to
hws[SCU0_CLK_MPLL] when registering SCU0_CLK_GATE_BCLK, and reparent
SCU1_CLK_GATE_MAC{0,1,2}CLK to SCU1_CLK_MACHCLK. Keeping "bclk" local
avoids exposing a new clock ID in the DT binding and preserves the
__counted_by(num) invariant on struct clk_hw_onecell_data. Since
ast2700_clk_hw_register_gate() is already devm-managed on clk-next,
LIFO devres teardown unregisters bclk-gate before bclk, mpll, and
clk_ctrl.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Changes in v3:
- Confirmed both SCU0 0x280[22:20] (P-Bus BCLK divider) and
  SCU1_CLK_STOP[10:8] (MHCLK gate for MAC0/1/2) with Ryan Chen on the v2
  thread.
- Rebased onto clk-next (where ast2700_clk_hw_register_gate() is already
  devm-managed and devm_clk_hw_register_divider_table_parent_hw() is
  available), eliminating the v2 devm teardown ordering UAF reported by
  Sashiko AI.
- Replaced ast2700_clk_div_table2 (divisors 2..16) with dedicated
  ast2700_bclk_div_table ((div + 1) * 4, divisors 4..32) and marked the
  internal "bclk" divider CLK_DIVIDER_READ_ONLY.
- Rewrote commit message to remove unsupported consumer impact claims and
  dropped Fixes: tag since this targets clk-next as a clock-tree topology
  cleanup.
- v2: https://lore.kernel.org/r/1797374303.series_2_clk_ast2700.v2.elbadrym@google.com
- v1: https://lore.kernel.org/r/1797372954.series_2_clk_ast2700.00.elbadrym@google.com

Testing: compile-tested only against clk-next (ARM64, W=1 with -Werror,
both CONFIG_PM=y + CONFIG_UBSAN_BOUNDS=y and CONFIG_PM=n). Runtime
/sys/kernel/debug/clk/clk_summary on AST2700 hardware has not been
exercised yet.

Disclosure: An AI coding assistant (Gemini) assisted with drafting and
compile verification against clk-next; code and register definitions
were reviewed by the author.

 drivers/clk/aspeed/clk-ast2700.c | 45 +++++++++++++++++++++++++++++---
 1 file changed, 41 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 963cc271e..5ce817c5a 100644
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
+	/* Parent overridden with internal "bclk" divider in ast2700_soc_clk_probe() */
 	GATE_CLK(SCU0_CLK_GATE_BCLK, CLK_GATE_ASPEED, "bclk-gate", -1,
 		 SCU0_CLK_STOP, 4, CLK_IS_CRITICAL),
 	GATE_CLK(SCU0_CLK_GATE_VGA0CLK,  CLK_GATE_ASPEED, "vga0clk-gate", -1,
@@ -540,11 +553,11 @@ static const struct ast2700_clk_info ast2700_scu1_clk_info[] __initconst = {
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
@@ -873,6 +886,20 @@ static inline const struct clk_hw *get_parent_hw_or_null(struct clk_hw **hws, in
 		return hws[idx];
 }
 
+static struct clk_hw *
+ast2700_soc0_register_bclk_div(struct device *dev,
+			       struct ast2700_clk_ctrl *clk_ctrl,
+			       const struct clk_hw *mpll_hw)
+{
+	return devm_clk_hw_register_divider_table_parent_hw(dev, "bclk",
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
2.98.0.rc1.278.g4ba0cf19fe-goog

base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969631;
	b=eqqY9rdW+tbRZJTtJ3cUW5RhCet/RJ/l2KZ794PccEHY13u4fMg1LSZGXawUuCAX3wFW
	 00HAMEO1Wk3G7ABXCW3LTq8TtwOPx/u76mDU2pP7B8E+umc7AlnBUY6bfIwuWt/i2R9g3
	 iIXCsswxPCezATNVUB6h66gLY2O2K7vc42WVJDdStQHVLdTHwxqGzcYRA2hDYmvihA39k
	 OPxSKgku5ydtZ8i+BdUlmvGA65UMxdfyHK+cIO4nnUYhb+3SEH0gb/DrVqGeGgh4iftLA
	 CWB/KTmRCkAnOPAfJYMvAXLqHXxUQqorRf/t8S85zpj0PUoeF/gufaPerNk+OSF0gCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969631;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=T8qmAMdRcUcSkTDa2vdS/PFoizY4YAUJ2HVjQxnHQxk=;
	b=NqMLGb8O0bzO0zrExANtFgZwDzQH17Qhnd++7cCC+zObrBpE3C4xForhMa5kU5eUsBb1
	 rpShRa7UAYikIcHQ+0SmttcQ/VWNIjkUgtk0DkobpzV4zK2HlTkUwwMJ86zZ52bp5Dli6
	 x4rKdfr9tS2ogm8CKrLdaVWpefeS3wdfi0Eyfz86/HRbkVa6JosroGIZ+yJObuUvzhZso
	 EXOdPDLRQoA5ZkrJuta9g3tlX0bDz+d0tGCeEPyI9OxbMwzSVCzlO54QsIoois73TbNYQ
	 magsed8eigxfXujyNuqpgSUhPbpKODseIeYUi73oV1F/XdQyYUQlaoX1nsskRLe25dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=A+JH+zB8;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB56606A31C
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 16:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB56606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=A+JH+zB8
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566456040;
	Mon, 30 Nov 2026 00:27:06 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: mani@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH] clk: bm1880: Release clocks before unmapping their registers
Date: Mon, 30 Nov 2026 00:27:05 +0800
Message-ID: <20261130-7242f82796-u06-0@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa22821b28803a1kunmf63729e24a2b3c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHUsZVhlIQkhJTB9CTh9NTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=A+JH+zB8x7XSyPbQYqY1XlxJehlk0yTanU5qNFWaChB1MfKOQV0ox55XstAmcEnu1IBpg+XvP77i1R+g0F7PC/hkymZ49xAjHN78HsBvMsJjjx9ArFZJuBH60V793m9r+X8HW1aGsaHD7ryk8+4gU8ULfwe4+3XBksxYsfbGkfw=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=T8qmAMdRcUcSkTDa2vdS/PFoizY4YAUJ2HVjQxnHQxk=;
	h=date:mime-version:subject:message-id:from;

BM1880 registers clocks against device-managed register mappings but
never removes the clocks on unbind or provider registration failure. A
remaining clock can then read the unmapped registers.

Manage the registrations and composite clock parts with the device, and
unwind the entire set if a registration fails. Keep the PLL and divider
initialization data available for a subsequent bind.

This issue was found by our static analysis tool under development.

Fixes: 1ab4601da55b ("clk: Add common clock driver for BM1880 SoC")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/clk-bm1880.c | 188 +++++++++++++++++----------------------
 1 file changed, 83 insertions(+), 105 deletions(-)

diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
index da8ff672ee0f..68166c76d32d 100644
--- a/drivers/clk/clk-bm1880.c
+++ b/drivers/clk/clk-bm1880.c
@@ -59,6 +59,7 @@
 static DEFINE_SPINLOCK(bm1880_clk_lock);
 
 struct bm1880_clock_data {
+	struct device *dev;
 	void __iomem *pll_base;
 	void __iomem *sys_base;
 	struct clk_hw_onecell_data hw_data;
@@ -99,7 +100,7 @@ struct bm1880_div_hw_clock {
 	void __iomem *base;
 	spinlock_t *lock;
 	struct clk_hw hw;
-	struct clk_init_data init;
+	const struct clk_init_data *init;
 };
 
 struct bm1880_composite_clock {
@@ -133,7 +134,7 @@ struct bm1880_pll_hw_clock {
 	struct bm1880_pll_clock pll;
 	void __iomem *base;
 	struct clk_hw hw;
-	struct clk_init_data init;
+	const struct clk_init_data *init;
 };
 
 static const struct clk_ops bm1880_pll_ops;
@@ -174,7 +175,7 @@ static const struct clk_ops bm1880_clk_div_ops;
 		.pll.id = _id,						\
 		.pll.name = _name,					\
 		.pll.reg = _reg,					\
-		.hw.init = CLK_HW_INIT_PARENTS_DATA(_name, _parent,	\
+		.init = CLK_HW_INIT_PARENTS_DATA(_name, _parent,	\
 						    &bm1880_pll_ops,	\
 						    _flags),		\
 	}
@@ -188,7 +189,7 @@ static const struct clk_ops bm1880_clk_div_ops;
 		.div.width = _width,					\
 		.div.initval = _initval,				\
 		.div.table = _table,					\
-		.hw.init = CLK_HW_INIT_HW(_name, _parent,		\
+		.init = CLK_HW_INIT_HW(_name, _parent,		\
 					  &bm1880_clk_div_ops,		\
 					  _flags),			\
 	}
@@ -506,15 +507,16 @@ static const struct clk_ops bm1880_pll_ops = {
 };
 
 static struct clk_hw *bm1880_clk_register_pll(struct bm1880_pll_hw_clock *pll_clk,
-					      void __iomem *sys_base)
+					      struct bm1880_clock_data *data)
 {
 	struct clk_hw *hw;
 	int err;
 
-	pll_clk->base = sys_base;
+	pll_clk->base = data->pll_base;
 	hw = &pll_clk->hw;
 
-	err = clk_hw_register(NULL, hw);
+	hw->init = pll_clk->init;
+	err = devm_clk_hw_register(data->dev, hw);
 	if (err)
 		return ERR_PTR(err);
 
@@ -526,29 +528,22 @@ static int bm1880_clk_register_plls(struct bm1880_pll_hw_clock *clks,
 				    struct bm1880_clock_data *data)
 {
 	struct clk_hw *hw;
-	void __iomem *pll_base = data->pll_base;
 	int i;
 
 	for (i = 0; i < num_clks; i++) {
 		struct bm1880_pll_hw_clock *bm1880_clk = &clks[i];
 
-		hw = bm1880_clk_register_pll(bm1880_clk, pll_base);
+		hw = bm1880_clk_register_pll(bm1880_clk, data);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, bm1880_clk->pll.name);
-			goto err_clk;
+			return PTR_ERR(hw);
 		}
 
 		data->hw_data.hws[clks[i].pll.id] = hw;
 	}
 
 	return 0;
-
-err_clk:
-	while (i--)
-		clk_hw_unregister(data->hw_data.hws[clks[i].pll.id]);
-
-	return PTR_ERR(hw);
 }
 
 static int bm1880_clk_register_mux(const struct bm1880_mux_clock *clks,
@@ -560,29 +555,23 @@ static int bm1880_clk_register_mux(const struct bm1880_mux_clock *clks,
 	int i;
 
 	for (i = 0; i < num_clks; i++) {
-		hw = clk_hw_register_mux(NULL, clks[i].name,
-					 clks[i].parents,
-					 clks[i].num_parents,
-					 clks[i].flags,
-					 sys_base + clks[i].reg,
-					 clks[i].shift, 1, 0,
-					 &bm1880_clk_lock);
+		hw = devm_clk_hw_register_mux(data->dev, clks[i].name,
+					      clks[i].parents,
+					      clks[i].num_parents,
+					      clks[i].flags,
+					      sys_base + clks[i].reg,
+					      clks[i].shift, 1, 0,
+					      &bm1880_clk_lock);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, clks[i].name);
-			goto err_clk;
+			return PTR_ERR(hw);
 		}
 
 		data->hw_data.hws[clks[i].id] = hw;
 	}
 
 	return 0;
-
-err_clk:
-	while (i--)
-		clk_hw_unregister_mux(data->hw_data.hws[clks[i].id]);
-
-	return PTR_ERR(hw);
 }
 
 static unsigned long bm1880_clk_div_recalc_rate(struct clk_hw *hw,
@@ -667,17 +656,18 @@ static const struct clk_ops bm1880_clk_div_ops = {
 };
 
 static struct clk_hw *bm1880_clk_register_div(struct bm1880_div_hw_clock *div_clk,
-					      void __iomem *sys_base)
+					      struct bm1880_clock_data *data)
 {
 	struct clk_hw *hw;
 	int err;
 
 	div_clk->div.flags = CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO;
-	div_clk->base = sys_base;
+	div_clk->base = data->sys_base;
 	div_clk->lock = &bm1880_clk_lock;
 
 	hw = &div_clk->hw;
-	err = clk_hw_register(NULL, hw);
+	hw->init = div_clk->init;
+	err = devm_clk_hw_register(data->dev, hw);
 	if (err)
 		return ERR_PTR(err);
 
@@ -689,17 +679,16 @@ static int bm1880_clk_register_divs(struct bm1880_div_hw_clock *clks,
 				    struct bm1880_clock_data *data)
 {
 	struct clk_hw *hw;
-	void __iomem *sys_base = data->sys_base;
 	unsigned int i, id;
 
 	for (i = 0; i < num_clks; i++) {
 		struct bm1880_div_hw_clock *bm1880_clk = &clks[i];
 
-		hw = bm1880_clk_register_div(bm1880_clk, sys_base);
+		hw = bm1880_clk_register_div(bm1880_clk, data);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, bm1880_clk->div.name);
-			goto err_clk;
+			return PTR_ERR(hw);
 		}
 
 		id = clks[i].div.id;
@@ -707,12 +696,6 @@ static int bm1880_clk_register_divs(struct bm1880_div_hw_clock *clks,
 	}
 
 	return 0;
-
-err_clk:
-	while (i--)
-		clk_hw_unregister(data->hw_data.hws[clks[i].div.id]);
-
-	return PTR_ERR(hw);
 }
 
 static int bm1880_clk_register_gate(const struct bm1880_gate_clock *clks,
@@ -724,33 +707,33 @@ static int bm1880_clk_register_gate(const struct bm1880_gate_clock *clks,
 	int i;
 
 	for (i = 0; i < num_clks; i++) {
-		hw = clk_hw_register_gate(NULL, clks[i].name,
-					  clks[i].parent,
-					  clks[i].flags,
-					  sys_base + clks[i].gate_reg,
-					  clks[i].gate_shift, 0,
-					  &bm1880_clk_lock);
+		hw = devm_clk_hw_register_gate(data->dev, clks[i].name,
+					       clks[i].parent,
+					       clks[i].flags,
+					       sys_base + clks[i].gate_reg,
+					       clks[i].gate_shift, 0,
+					       &bm1880_clk_lock);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, clks[i].name);
-			goto err_clk;
+			return PTR_ERR(hw);
 		}
 
 		data->hw_data.hws[clks[i].id] = hw;
 	}
 
 	return 0;
+}
 
-err_clk:
-	while (i--)
-		clk_hw_unregister_gate(data->hw_data.hws[clks[i].id]);
-
-	return PTR_ERR(hw);
+static void bm1880_clk_unregister_composite(void *hw)
+{
+	clk_hw_unregister_composite(hw);
 }
 
 static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_clock *clks,
-						    void __iomem *sys_base)
+						    struct bm1880_clock_data *data)
 {
+	void __iomem *sys_base = data->sys_base;
 	struct clk_hw *hw;
 	struct clk_mux *mux = NULL;
 	struct clk_gate *gate = NULL;
@@ -763,7 +746,7 @@ static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_cloc
 	int ret;
 
 	if (clks->mux_shift >= 0) {
-		mux = kzalloc_obj(*mux);
+		mux = devm_kzalloc_obj(data->dev, *mux);
 		if (!mux)
 			return ERR_PTR(-ENOMEM);
 
@@ -783,11 +766,9 @@ static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_cloc
 	}
 
 	if (clks->gate_shift >= 0) {
-		gate = kzalloc_obj(*gate);
-		if (!gate) {
-			ret = -ENOMEM;
-			goto err_out;
-		}
+		gate = devm_kzalloc_obj(data->dev, *gate);
+		if (!gate)
+			return ERR_PTR(-ENOMEM);
 
 		gate->reg = sys_base + clks->gate_reg;
 		gate->bit_idx = clks->gate_shift;
@@ -798,11 +779,9 @@ static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_cloc
 	}
 
 	if (clks->div_shift >= 0) {
-		div_hws = kzalloc_obj(*div_hws);
-		if (!div_hws) {
-			ret = -ENOMEM;
-			goto err_out;
-		}
+		div_hws = devm_kzalloc_obj(data->dev, *div_hws);
+		if (!div_hws)
+			return ERR_PTR(-ENOMEM);
 
 		div_hws->base = sys_base;
 		div_hws->div.reg = clks->div_reg;
@@ -818,24 +797,19 @@ static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_cloc
 		div_ops = &bm1880_clk_div_ops;
 	}
 
-	hw = clk_hw_register_composite(NULL, clks->name, parent_names,
+	hw = clk_hw_register_composite(data->dev, clks->name, parent_names,
 				       num_parents, mux_hw, mux_ops, div_hw,
 				       div_ops, gate_hw, gate_ops,
 				       clks->flags);
 
-	if (IS_ERR(hw)) {
-		ret = PTR_ERR(hw);
-		goto err_out;
-	}
-
-	return hw;
+	if (IS_ERR(hw))
+		return hw;
 
-err_out:
-	kfree(div_hws);
-	kfree(gate);
-	kfree(mux);
+	ret = devm_add_action_or_reset(data->dev, bm1880_clk_unregister_composite, hw);
+	if (ret)
+		return ERR_PTR(ret);
 
-	return ERR_PTR(ret);
+	return hw;
 }
 
 static int bm1880_clk_register_composites(struct bm1880_composite_clock *clks,
@@ -843,29 +817,22 @@ static int bm1880_clk_register_composites(struct bm1880_composite_clock *clks,
 					  struct bm1880_clock_data *data)
 {
 	struct clk_hw *hw;
-	void __iomem *sys_base = data->sys_base;
 	int i;
 
 	for (i = 0; i < num_clks; i++) {
 		struct bm1880_composite_clock *bm1880_clk = &clks[i];
 
-		hw = bm1880_clk_register_composite(bm1880_clk, sys_base);
+		hw = bm1880_clk_register_composite(bm1880_clk, data);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, bm1880_clk->name);
-			goto err_clk;
+			return PTR_ERR(hw);
 		}
 
 		data->hw_data.hws[clks[i].id] = hw;
 	}
 
 	return 0;
-
-err_clk:
-	while (i--)
-		clk_hw_unregister_composite(data->hw_data.hws[clks[i].id]);
-
-	return PTR_ERR(hw);
 }
 
 static int bm1880_clk_probe(struct platform_device *pdev)
@@ -873,7 +840,7 @@ static int bm1880_clk_probe(struct platform_device *pdev)
 	struct bm1880_clock_data *clk_data;
 	void __iomem *pll_base, *sys_base;
 	struct device *dev = &pdev->dev;
-	int num_clks, i;
+	int num_clks, i, ret;
 
 	pll_base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(pll_base))
@@ -893,6 +860,7 @@ static int bm1880_clk_probe(struct platform_device *pdev)
 	if (!clk_data)
 		return -ENOMEM;
 
+	clk_data->dev = dev;
 	clk_data->pll_base = pll_base;
 	clk_data->sys_base = sys_base;
 
@@ -901,25 +869,35 @@ static int bm1880_clk_probe(struct platform_device *pdev)
 
 	clk_data->hw_data.num = num_clks;
 
-	bm1880_clk_register_plls(bm1880_pll_clks,
-				 ARRAY_SIZE(bm1880_pll_clks),
-				 clk_data);
-
-	bm1880_clk_register_divs(bm1880_div_clks,
-				 ARRAY_SIZE(bm1880_div_clks),
-				 clk_data);
-
-	bm1880_clk_register_mux(bm1880_mux_clks,
-				ARRAY_SIZE(bm1880_mux_clks),
-				clk_data);
-
-	bm1880_clk_register_composites(bm1880_composite_clks,
-				       ARRAY_SIZE(bm1880_composite_clks),
+	ret = bm1880_clk_register_plls(bm1880_pll_clks,
+				       ARRAY_SIZE(bm1880_pll_clks),
 				       clk_data);
+	if (ret)
+		return ret;
 
-	bm1880_clk_register_gate(bm1880_gate_clks,
-				 ARRAY_SIZE(bm1880_gate_clks),
-				 clk_data);
+	ret = bm1880_clk_register_divs(bm1880_div_clks,
+				       ARRAY_SIZE(bm1880_div_clks),
+				       clk_data);
+	if (ret)
+		return ret;
+
+	ret = bm1880_clk_register_mux(bm1880_mux_clks,
+				      ARRAY_SIZE(bm1880_mux_clks),
+				      clk_data);
+	if (ret)
+		return ret;
+
+	ret = bm1880_clk_register_composites(bm1880_composite_clks,
+					     ARRAY_SIZE(bm1880_composite_clks),
+					     clk_data);
+	if (ret)
+		return ret;
+
+	ret = bm1880_clk_register_gate(bm1880_gate_clks,
+				       ARRAY_SIZE(bm1880_gate_clks),
+				       clk_data);
+	if (ret)
+		return ret;
 
 	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
 				      &clk_data->hw_data);

base-commit: d8f05ec001e838cdb94fc14efa7c411e676f9ab9
-- 
2.43.0


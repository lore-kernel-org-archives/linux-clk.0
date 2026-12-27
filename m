Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798371597;
	b=lBD6LBo2NS3mBi0FkAfwzFpN0WJlgNXm9f020yirBxhVi/Ec2EowVh4cuKBw5TVxTnjt
	 j/FrEmhaQL2xDcACXCYxmH90S+l5EimXrnhHd314FeNfkKPo7btcwxtkZeEF4GCyI8/1Y
	 gE9mfj6yLr9adqTAFE+5B8jV4j9sFx/XDL45a0h88rgjRQdAlORmq2HxVR2dZHjSyEG56
	 CXRk90GXkknEXxVM+k9hHtPnxWSgBlE4B/DSPxPaMXJOZ3XCLDeIv8pzpN2CfArSq7u/c
	 /4kdkDJrkTu+ona2rT7Z2aCtVLdyfhkOAbfYlTnOqZLLGWPOvInFb40tdWnH5ZHS5/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798371597;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=cIc2pfoxdC/pE+vYGpzy1x6OmIVslU5ceTIdcEYfX+E=;
	b=fnSQ9o+CxXmoe13Uc+QiqJzyB9X6IfPimAsoA6B6sjxmd4Xrto6e1cZ7lCEJYL4QutLA
	 NRVqHtBVBT3ceQvsTklEgNCVURcYUp0c9FI8gYkbtifrSfdZFh4Wg5LmIinwAG58V43fu
	 i94DBf5Gk9mUTvQ0iEThi5YXYQq3HJdVHIq5bq9VOvLXAslhAEn1xfJ/3HoqGWKAN8O7s
	 ZeBFr+7EtCWQBJgjL4g9s0pHiKUqSgFuj0ag+st/bjMXmj3CjZ2mc5f13EleZvxpb7e2B
	 /WQZ6rX4ZhzFSVpk4KY+h89jnZcNT7Plbfu5d7qhWloRdDx7ntLCh1vtZET1NQGl0+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PzuehFJj;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E98606A31A;
	Sun, 27 Dec 2026 11:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PzuehFJj
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 725bfd74d;
	Sun, 27 Dec 2026 19:39:44 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: mani@kernel.org,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: jbrunet@baylibre.com,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2] clk: bm1880: Release clocks before unmapping their registers
Date: Sun, 27 Dec 2026 19:39:43 +0800
Message-ID: <20261227113943.1498289-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2b74ca80103a1kunm7a2c26c1285f56
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHhpMVh4eTktOHU0fGkhJQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	xJVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=PzuehFJjOu0cZPWl1A2Oz8HuqjkbiiR6IvrODsL6d3tzYRZ+lA4umrG8NQpfHz0DthtYOrZf5cmgbkWlkqxv70hYToSelByajoBLEu1RnquYr4BoFiughjT+Bp9OSmCXjDc7KcXvxxkMABTD8KRd6ATYUN9QrGS9wEigQROyUjg=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=cIc2pfoxdC/pE+vYGpzy1x6OmIVslU5ceTIdcEYfX+E=;
	h=date:mime-version:subject:message-id:from;

bm1880_clk_probe() maps its PLL and system control registers and
registers its OF clock provider with devres, but registers the PLL,
divider, mux, gate, and composite clocks without tying their lifetime to
the platform device, and ignores registration failures in probe. If a
later registration step fails or the device is unbound, those clocks
remain registered against unmapped MMIO regions.

Pass struct device to the registration helpers, manage the clock
registrations and composite sub-components through devres, and propagate
registration errors from bm1880_clk_probe().

Fixes: 1ab4601da55b ("clk: Add common clock driver for BM1880 SoC")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
- Pass struct device *dev directly to the registration helpers instead of
  storing it in struct bm1880_clock_data, and keep the base pointer
  argument on the per-clock helpers (Jerome Brunet).
- Drop the driver-local clk_init_data preservation workaround in favor of
  handling static clk_hw re-registration in the clk core (Jerome Brunet).

 drivers/clk/clk-bm1880.c | 185 ++++++++++++++++++---------------------
 1 file changed, 84 insertions(+), 101 deletions(-)

diff --git a/drivers/clk/clk-bm1880.c b/drivers/clk/clk-bm1880.c
index da8ff672ee0f..22dd8c197277 100644
--- a/drivers/clk/clk-bm1880.c
+++ b/drivers/clk/clk-bm1880.c
@@ -505,7 +505,8 @@ static const struct clk_ops bm1880_pll_ops = {
 	.recalc_rate	= bm1880_pll_recalc_rate,
 };
 
-static struct clk_hw *bm1880_clk_register_pll(struct bm1880_pll_hw_clock *pll_clk,
+static struct clk_hw *bm1880_clk_register_pll(struct device *dev,
+					      struct bm1880_pll_hw_clock *pll_clk,
 					      void __iomem *sys_base)
 {
 	struct clk_hw *hw;
@@ -514,14 +515,15 @@ static struct clk_hw *bm1880_clk_register_pll(struct bm1880_pll_hw_clock *pll_cl
 	pll_clk->base = sys_base;
 	hw = &pll_clk->hw;
 
-	err = clk_hw_register(NULL, hw);
+	err = devm_clk_hw_register(dev, hw);
 	if (err)
 		return ERR_PTR(err);
 
 	return hw;
 }
 
-static int bm1880_clk_register_plls(struct bm1880_pll_hw_clock *clks,
+static int bm1880_clk_register_plls(struct device *dev,
+				    struct bm1880_pll_hw_clock *clks,
 				    int num_clks,
 				    struct bm1880_clock_data *data)
 {
@@ -532,26 +534,21 @@ static int bm1880_clk_register_plls(struct bm1880_pll_hw_clock *clks,
 	for (i = 0; i < num_clks; i++) {
 		struct bm1880_pll_hw_clock *bm1880_clk = &clks[i];
 
-		hw = bm1880_clk_register_pll(bm1880_clk, pll_base);
+		hw = bm1880_clk_register_pll(dev, bm1880_clk, pll_base);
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
 
-static int bm1880_clk_register_mux(const struct bm1880_mux_clock *clks,
+static int bm1880_clk_register_mux(struct device *dev,
+				   const struct bm1880_mux_clock *clks,
 				   int num_clks,
 				   struct bm1880_clock_data *data)
 {
@@ -560,29 +557,23 @@ static int bm1880_clk_register_mux(const struct bm1880_mux_clock *clks,
 	int i;
 
 	for (i = 0; i < num_clks; i++) {
-		hw = clk_hw_register_mux(NULL, clks[i].name,
-					 clks[i].parents,
-					 clks[i].num_parents,
-					 clks[i].flags,
-					 sys_base + clks[i].reg,
-					 clks[i].shift, 1, 0,
-					 &bm1880_clk_lock);
+		hw = devm_clk_hw_register_mux(dev, clks[i].name,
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
@@ -666,7 +657,8 @@ static const struct clk_ops bm1880_clk_div_ops = {
 	.set_rate = bm1880_clk_div_set_rate,
 };
 
-static struct clk_hw *bm1880_clk_register_div(struct bm1880_div_hw_clock *div_clk,
+static struct clk_hw *bm1880_clk_register_div(struct device *dev,
+					      struct bm1880_div_hw_clock *div_clk,
 					      void __iomem *sys_base)
 {
 	struct clk_hw *hw;
@@ -677,14 +669,15 @@ static struct clk_hw *bm1880_clk_register_div(struct bm1880_div_hw_clock *div_cl
 	div_clk->lock = &bm1880_clk_lock;
 
 	hw = &div_clk->hw;
-	err = clk_hw_register(NULL, hw);
+	err = devm_clk_hw_register(dev, hw);
 	if (err)
 		return ERR_PTR(err);
 
 	return hw;
 }
 
-static int bm1880_clk_register_divs(struct bm1880_div_hw_clock *clks,
+static int bm1880_clk_register_divs(struct device *dev,
+				    struct bm1880_div_hw_clock *clks,
 				    int num_clks,
 				    struct bm1880_clock_data *data)
 {
@@ -695,11 +688,11 @@ static int bm1880_clk_register_divs(struct bm1880_div_hw_clock *clks,
 	for (i = 0; i < num_clks; i++) {
 		struct bm1880_div_hw_clock *bm1880_clk = &clks[i];
 
-		hw = bm1880_clk_register_div(bm1880_clk, sys_base);
+		hw = bm1880_clk_register_div(dev, bm1880_clk, sys_base);
 		if (IS_ERR(hw)) {
 			pr_err("%s: failed to register clock %s\n",
 			       __func__, bm1880_clk->div.name);
-			goto err_clk;
+			return PTR_ERR(hw);
 		}
 
 		id = clks[i].div.id;
@@ -707,15 +700,10 @@ static int bm1880_clk_register_divs(struct bm1880_div_hw_clock *clks,
 	}
 
 	return 0;
-
-err_clk:
-	while (i--)
-		clk_hw_unregister(data->hw_data.hws[clks[i].div.id]);
-
-	return PTR_ERR(hw);
 }
 
-static int bm1880_clk_register_gate(const struct bm1880_gate_clock *clks,
+static int bm1880_clk_register_gate(struct device *dev,
+				    const struct bm1880_gate_clock *clks,
 				    int num_clks,
 				    struct bm1880_clock_data *data)
 {
@@ -724,31 +712,31 @@ static int bm1880_clk_register_gate(const struct bm1880_gate_clock *clks,
 	int i;
 
 	for (i = 0; i < num_clks; i++) {
-		hw = clk_hw_register_gate(NULL, clks[i].name,
-					  clks[i].parent,
-					  clks[i].flags,
-					  sys_base + clks[i].gate_reg,
-					  clks[i].gate_shift, 0,
-					  &bm1880_clk_lock);
+		hw = devm_clk_hw_register_gate(dev, clks[i].name,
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
 
-static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_clock *clks,
+static struct clk_hw *bm1880_clk_register_composite(struct device *dev,
+						    struct bm1880_composite_clock *clks,
 						    void __iomem *sys_base)
 {
 	struct clk_hw *hw;
@@ -763,7 +751,7 @@ static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_cloc
 	int ret;
 
 	if (clks->mux_shift >= 0) {
-		mux = kzalloc_obj(*mux);
+		mux = devm_kzalloc_obj(dev, *mux);
 		if (!mux)
 			return ERR_PTR(-ENOMEM);
 
@@ -783,11 +771,9 @@ static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_cloc
 	}
 
 	if (clks->gate_shift >= 0) {
-		gate = kzalloc_obj(*gate);
-		if (!gate) {
-			ret = -ENOMEM;
-			goto err_out;
-		}
+		gate = devm_kzalloc_obj(dev, *gate);
+		if (!gate)
+			return ERR_PTR(-ENOMEM);
 
 		gate->reg = sys_base + clks->gate_reg;
 		gate->bit_idx = clks->gate_shift;
@@ -798,11 +784,9 @@ static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_cloc
 	}
 
 	if (clks->div_shift >= 0) {
-		div_hws = kzalloc_obj(*div_hws);
-		if (!div_hws) {
-			ret = -ENOMEM;
-			goto err_out;
-		}
+		div_hws = devm_kzalloc_obj(dev, *div_hws);
+		if (!div_hws)
+			return ERR_PTR(-ENOMEM);
 
 		div_hws->base = sys_base;
 		div_hws->div.reg = clks->div_reg;
@@ -818,27 +802,22 @@ static struct clk_hw *bm1880_clk_register_composite(struct bm1880_composite_cloc
 		div_ops = &bm1880_clk_div_ops;
 	}
 
-	hw = clk_hw_register_composite(NULL, clks->name, parent_names,
+	hw = clk_hw_register_composite(dev, clks->name, parent_names,
 				       num_parents, mux_hw, mux_ops, div_hw,
 				       div_ops, gate_hw, gate_ops,
 				       clks->flags);
+	if (IS_ERR(hw))
+		return hw;
 
-	if (IS_ERR(hw)) {
-		ret = PTR_ERR(hw);
-		goto err_out;
-	}
+	ret = devm_add_action_or_reset(dev, bm1880_clk_unregister_composite, hw);
+	if (ret)
+		return ERR_PTR(ret);
 
 	return hw;
-
-err_out:
-	kfree(div_hws);
-	kfree(gate);
-	kfree(mux);
-
-	return ERR_PTR(ret);
 }
 
-static int bm1880_clk_register_composites(struct bm1880_composite_clock *clks,
+static int bm1880_clk_register_composites(struct device *dev,
+					  struct bm1880_composite_clock *clks,
 					  int num_clks,
 					  struct bm1880_clock_data *data)
 {
@@ -849,23 +828,17 @@ static int bm1880_clk_register_composites(struct bm1880_composite_clock *clks,
 	for (i = 0; i < num_clks; i++) {
 		struct bm1880_composite_clock *bm1880_clk = &clks[i];
 
-		hw = bm1880_clk_register_composite(bm1880_clk, sys_base);
+		hw = bm1880_clk_register_composite(dev, bm1880_clk, sys_base);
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
@@ -873,7 +846,7 @@ static int bm1880_clk_probe(struct platform_device *pdev)
 	struct bm1880_clock_data *clk_data;
 	void __iomem *pll_base, *sys_base;
 	struct device *dev = &pdev->dev;
-	int num_clks, i;
+	int num_clks, i, ret;
 
 	pll_base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(pll_base))
@@ -901,25 +874,35 @@ static int bm1880_clk_probe(struct platform_device *pdev)
 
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
+	ret = bm1880_clk_register_plls(dev, bm1880_pll_clks,
+				       ARRAY_SIZE(bm1880_pll_clks),
 				       clk_data);
+	if (ret)
+		return ret;
 
-	bm1880_clk_register_gate(bm1880_gate_clks,
-				 ARRAY_SIZE(bm1880_gate_clks),
-				 clk_data);
+	ret = bm1880_clk_register_divs(dev, bm1880_div_clks,
+				       ARRAY_SIZE(bm1880_div_clks),
+				       clk_data);
+	if (ret)
+		return ret;
+
+	ret = bm1880_clk_register_mux(dev, bm1880_mux_clks,
+				      ARRAY_SIZE(bm1880_mux_clks),
+				      clk_data);
+	if (ret)
+		return ret;
+
+	ret = bm1880_clk_register_composites(dev, bm1880_composite_clks,
+					     ARRAY_SIZE(bm1880_composite_clks),
+					     clk_data);
+	if (ret)
+		return ret;
+
+	ret = bm1880_clk_register_gate(dev, bm1880_gate_clks,
+				       ARRAY_SIZE(bm1880_gate_clks),
+				       clk_data);
+	if (ret)
+		return ret;
 
 	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
 				      &clk_data->hw_data);

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0


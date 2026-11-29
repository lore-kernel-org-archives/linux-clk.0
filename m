Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969584;
	b=Z/9P/z0J4ywy3GyHeil9N07pZIT0b7g0zWrP5EBQ9QIiVOtEenc6WVA/DgPFJa5GxWep
	 yN97NpWuJwLEfGKcbga4ZFe2rNcvN8snad1OZcfXbsyYgU0VEShNY1jPKZMxesTUkqCl9
	 k5dX/Rv5ejKvA4/wdQWzScGu5xB3JL2T97MWMtVdaoVoEDVrOTM6ajTTInhCYFWz3kDor
	 4Bx4RLBOTobF3ZoUvZ7JPjEaYzmcIROJBoTQ/oLrSS/881u75olLeXqnRyIrIlhSVTs8U
	 goTHc/wJO+CLduYEEgAT2x3ZSQlRVpOJambv5WaE28YANBV6ZC7/Ot/2L5YRGHdVxyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969584;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=uDuKnf2xDLyyfi6wqrrhjZWFo5FvHHkciO7RnRKjuOU=;
	b=RH2JOgbsnn7nfbhMkWJczbMGjx2fuRIi9c91yA79LmFQiSKiI6JxFEk/UNtsWAlPVWf1
	 9lpLnGtv4eTWsl93GGvTjXKhsqzHTTw1W2oBzQO07VV8VDzU7El7qP53pDryjRYjy3v1Z
	 cTlMc+N2QfqsEpaLUiV/r/ICCX0fChJUlD+rd1pmGvxuSNxovRaOR59zUC7K/4AsgjjGg
	 vFz6fHIHU1SxvaWzITfNlYTBOMiYKKTiunT0BbCTpUSXYCzxXdBelRXbF3rwBns2PwMNA
	 4nhncmgkM9H4JXk3AQBTT6t11btdYffeg06G7p5tv78LQOKZPIr4xeKE/o4GmvioytA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=QSW2VhMt;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0B7606A31C
	for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 16:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0B7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=QSW2VhMt
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56645602b;
	Mon, 30 Nov 2026 00:26:19 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ryan_chen@aspeedtech.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	joel@jms.id.au,
	andrew@codeconstruct.com.au
Cc: billy_tsai@aspeedtech.com,
	linux-clk@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: aspeed: Manage AST2700 gate and divider clocks
Date: Mon, 30 Nov 2026 00:26:18 +0800
Message-ID: <20261130-7242f82796-u04-0@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa22820f95503a1kunmcf0127774a2aa1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGRlDVk9DTUNKHR0YSR8YGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=QSW2VhMtbX4u+g+71pGmzEAsqTRon6SBPz0MndDAMIuvDut4sIw9MpTkYq+uJO1HTl3Fujk70LqLe/p3iacgWqCgHTReFkSPoNGu9ceWQb6XY/xe201QE4xrmJYaPT9ogtBQnksyuXj60eFTlv9HgF93V6t87S0G3D8aj40aROk=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=uDuKnf2xDLyyfi6wqrrhjZWFo5FvHHkciO7RnRKjuOU=;
	h=date:mime-version:subject:message-id:from;

The AST2700 driver registers the custom gates and table dividers without
arranging cleanup. They can outlive the register mapping and lock that
they use on probe failure or unbind.

Use managed registration for both clock types and allocate the gate
alongside its registration.

This issue was found by our static analysis tool under development.

Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/aspeed/clk-ast2700.c | 30 +++++++++++++-----------------
 include/linux/clk-provider.h     | 22 ++++++++++++++++++++++
 2 files changed, 35 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 62f490d9e188..963cc271ebd8 100644
--- a/drivers/clk/aspeed/clk-ast2700.c
+++ b/drivers/clk/aspeed/clk-ast2700.c
@@ -826,10 +826,9 @@ static struct clk_hw *ast2700_clk_hw_register_gate(struct device *dev, const cha
 {
 	struct clk_init_data init = {};
 	struct clk_gate *gate;
-	struct clk_hw *hw;
-	int ret = -EINVAL;
+	int ret;
 
-	gate = kzalloc_obj(*gate);
+	gate = devm_kzalloc_obj(dev, *gate);
 	if (!gate)
 		return ERR_PTR(-ENOMEM);
 
@@ -847,14 +846,11 @@ static struct clk_hw *ast2700_clk_hw_register_gate(struct device *dev, const cha
 	gate->lock = lock;
 	gate->hw.init = &init;
 
-	hw = &gate->hw;
-	ret = clk_hw_register(dev, hw);
-	if (ret) {
-		kfree(gate);
-		hw = ERR_PTR(ret);
-	}
+	ret = devm_clk_hw_register(dev, &gate->hw);
+	if (ret)
+		return ERR_PTR(ret);
 
-	return hw;
+	return &gate->hw;
 }
 
 static void ast2700_soc1_configure_i3c_clk(struct ast2700_clk_ctrl *clk_ctrl)
@@ -994,13 +990,13 @@ static int ast2700_soc_clk_probe(struct platform_device *pdev)
 
 			reg = clk_ctrl->base + divider->reg;
 			phw = hws[divider->parent_id];
-			hws[id] = clk_hw_register_divider_table_parent_hw(dev, clk->name,
-									  phw,
-									  0, reg,
-									  divider->bit_shift,
-									  divider->bit_width, 0,
-									  divider->div_table,
-									  &clk_ctrl->lock);
+			hws[id] = devm_clk_hw_register_divider_table_parent_hw(dev, clk->name, phw,
+									       0, reg,
+									       divider->bit_shift,
+									       divider->bit_width,
+									       0,
+									       divider->div_table,
+									       &clk_ctrl->lock);
 		} else if (clk->type == CLK_GATE_ASPEED) {
 			const struct ast2700_clk_gate_data *gate = &clk->data.gate;
 
diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
index a355d1ee5189..ff5425171101 100644
--- a/include/linux/clk-provider.h
+++ b/include/linux/clk-provider.h
@@ -1019,6 +1019,28 @@ struct clk *clk_register_divider_table(struct device *dev, const char *name,
 				       (width), (clk_divider_flags), (table), \
 				       (lock))
 
+/**
+ * devm_clk_hw_register_divider_table_parent_hw - register a table based divider
+ * clock with the clock framework
+ * @dev: device registering this clock
+ * @name: name of this clock
+ * @parent_hw: pointer to parent clk
+ * @flags: framework-specific flags
+ * @reg: register address to adjust divider
+ * @shift: number of bits to shift the bitfield
+ * @width: width of the bitfield
+ * @clk_divider_flags: divider-specific flags for this clock
+ * @table: array of divider/value pairs ending with a div set to 0
+ * @lock: shared register lock for this clock
+ */
+#define devm_clk_hw_register_divider_table_parent_hw(dev, name, parent_hw, flags,  \
+						reg, shift, width,	      \
+						clk_divider_flags, table,     \
+						lock)			      \
+	__devm_clk_hw_register_divider((dev), NULL, (name), NULL, (parent_hw),     \
+				  NULL, (flags), (reg), (shift), (width),     \
+				  (clk_divider_flags), (table), (lock))
+
 void clk_unregister_divider(struct clk *clk);
 void clk_hw_unregister_divider(struct clk_hw *hw);
 

base-commit: d8f05ec001e838cdb94fc14efa7c411e676f9ab9
-- 
2.43.0


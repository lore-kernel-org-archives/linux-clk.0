Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001953;
	b=blMIkndC+WSH76Y/enJH5JFrCXgUUmI76QmlgSJXiGWVQ9d7097V5cR+GGCVGq/4QE7S
	 K2SyBW/73fZKqAkSpjNzv+Zkq9KMQN4b3KkJYI38q6xmWw2Lb83D+c/LvNm2lgMmtfPI9
	 o64VSFsug/0i+G0qTdOewb6oQHokpjVvbwMsrP8PBeroOayYgK4RirIaLMc1HZtoEnYal
	 b8cKUkIY6vf4WuxWf6SGPer9esS6DFlB7mxDcv3VeVXWc5SmetvyaA9/CPZe1sI+Oq92k
	 QQmGxNC48NwN8l9AzL4pVCzpC1iWPJ5X4HxOS6PvGwjX/LG0SQdOnQ3dmwklL8RT58w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Mk5lgYDGq3CZ5mntCFL58ccV3wMnr9DHoh44Yk/QXc=;
	b=jWTZZ2SLykfwOmiKX7me6z5Af1fvNbhUMpC6WStS4gLLy1OLMPyjYKAmqVglSCU1BvLA
	 CkFT7Ekf0dj6dNunBzwg+7KCoW7iwdoMJSJ7i1Twgwm3bsqf7F8FvrPndVUZdrmqgG23n
	 c9WwUMNFdSxRBxq9kctzx9PbsUeIl204cCZZe/kGjBfvoEfTVvpj2FsRHCU1I7Xc48mBE
	 qK+UEmJefx1Qy3YEZlZtVCpXp6vz1fT5c4qCCp4USeoEjByFeU9DVx7QJCRoUsU3XSQvS
	 6qR+KkayH8mZJsSS0whUsuURaEOJ1tImls9brTvAzO92GaWfaUmMtXZuwabd4Q44ENQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEEsxL8s;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92199606A338
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 01:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92199606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEEsxL8s
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso89113925e9.3
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 17:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001952; x=1796606752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Mk5lgYDGq3CZ5mntCFL58ccV3wMnr9DHoh44Yk/QXc=;
        b=uEEsxL8sF1XqfuZEgVojUt7btxVMj1otg8o9xTBE9zke1d22e2Pj4xz7FGaEB0VVtX
         /hbG8JJgcF0Uuj6svWr+BqMAYaLAT2eGpMVECczopTUjHzQacRYXCtP5lwq/oqGguFnv
         k+2fFMXVJFcGJai+i3SBeoFwWfySfcPdB3FXx2tEHOdj8Ln+Gk3fzLzWowwJc1rZW7IY
         +BSpWY6VtcsbajT/px+2OThhSp6KeZGbR6X3fcUNMWPSh/7si1xFG0EAZMMCIgYYkBr3
         c5gMaplQRhhLIYBKCtnVbWYVskyr667fxjezHqFGe7p4RYFiCQn5BeJHr7eihzDyAQjc
         Okow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001952; x=1796606752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Mk5lgYDGq3CZ5mntCFL58ccV3wMnr9DHoh44Yk/QXc=;
        b=lHj3oTUO9l53vxHmNGuJfSyvpIYMRnxgC7dQPW7aR+EEF+RwCbkl0vKPPjCf1Jk6GV
         DYRlo6rpl2sSgniKfwgRhs4oJ+ueC4IzbdNx8hCwRSOTqo4l36H2O0VcHhLPtJzttrKk
         HbwLvu/717xAl3ubiauzx3FnT76rQ5JR/S0IZC5TpAgFyustPR2taueO5pOiUSr+lGZ0
         8i+jzLsu2HhKZIDm0C4YLKG29ZmAymdO8fP9JiTeW8x8icB6TnvkJ5I14Y6wDUsNwCo2
         0MXIpKxskPxojSDWvlbC30bmQ1vRK+ulSQpeZW2pYfobAyuNYu3+5rm+IK05vMYBXDZ2
         Z2MA==
X-Forwarded-Encrypted: i=1; AL+hErGlJtTEtCL9KGluWpMiaYvfC50+MvI1yCUUzFOJ/voqaFFHAgr9UJi3poSE/qeBh8QWpFPvbyEEG9M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HOq7aevd5CXT5rbSgOiFrYFtl2iq1/A2Wt1ZGkp2cGFBafM9B
	nw/eCjal60/7T5X9ANHj/n+dAQGykMyf1IxftRFkFLLcegvvfAshuWX0
X-Gm-Gg: AZFdTZfIf2VM5v2A0EbTO2rN14byNtHjhwOwPtQqdRzf1XkWtLRu8RY9ABG8qlG380U
	/lO1HdpEMG/eGw646vBz8NJmOpms0h4l31Onqp2uKd0smxqqHcnF5NBT1tIxeJxQJvwzNUZHLLS
	/538EN7o89vqM++u+dU9Nx2MOMfj0lEu8B6TqdLLAVMJ2vx77eTyZuDrOhEWMgNTUy9V0lIae9h
	x75er2hIbX/8HwxID/+3zWZ3tPY+YBnytxPR4/VjhOfYUyJ+G7dC7T9Kq2c9wOtF1RybItDut+w
	nwkN1l0kd9k44BxcQ10NzPY2ui52AKkImzUkcOxv8NSweaZa9ltgl4U+NIGzV7X0/uoSLjxTe1B
	alZl0XOgO8eCbQHZDvR18kCmY7WFJ3VcglgM1WTpU5qEnH344r+RGtlcuW6vBkECIaqAoj+rlQP
	2MQCh0gQD9jnDzDN3cAQek9I0UJdrz2Ol4x/v9kMkoB576VAqhMvjxJrrKJc64/rLQ+SUvPZC0+
	WMb1EJUO4kqwIIuoS3XVmmj2a9Uuz8eWBH/loVnuJR/hurtkOH7w5Gi0aTIdk3JT5msgSQmv4FO
	JfKVb9RxNAuNzzb4W6XExWw1Ek6HrB+J51/HvlAGmqFnv1SuTaTTi4+2qa6nUi6YvXSmRDjglmE
	Yju0QucOF5tgUqYEXDw==
X-Received: by 2002:a05:600c:1d29:b0:4a9:2a92:231f with SMTP id 5b1f17b1804b1-4bb88804d4dmr666901595e9.7.1796001951907;
        Sun, 29 Nov 2026 17:25:51 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:51 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH v16 5/8] clk: en7523: convert to full clk_hw implementation for en7581
Date: Mon, 30 Nov 2026 02:25:03 +0100
Message-ID: <20261130012507.660547-6-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130012507.660547-1-ansuelsmth@gmail.com>
References: <20261130012507.660547-1-ansuelsmth@gmail.com>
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

In preparation for support of .set_rate, convert the clock register
logic from fixed clock implementation to full clk_hw implementation with
dedicated OPs for Airoha EN7581 SoC.

While at it also rework the en7581_register_clocks() and
en7523_register_pcie_clk() function to return error on clock register
fail or on allocating dynamic memory.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 105 +++++++++++++++++++++++++++------------
 1 file changed, 74 insertions(+), 31 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index 6c522dca51e0..20b387bd4e64 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -126,6 +126,12 @@ struct en_clk_gate {
 	struct clk_hw hw;
 };
 
+struct en_clk {
+	struct regmap *map;
+	const struct en_clk_desc *desc;
+	struct clk_hw hw;
+};
+
 struct en_rst_data {
 	const u16 *bank_ofs;
 	const u16 *idx_map;
@@ -683,10 +689,11 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 		.ops = &soc_data->pcie_ops,
 	};
 	struct en_clk_gate *cg;
+	int ret;
 
 	cg = devm_kzalloc_obj(dev, *cg);
 	if (!cg)
-		return NULL;
+		return ERR_PTR(-ENOMEM);
 
 	cg->base = np_base;
 	cg->hw.init = &init;
@@ -694,8 +701,9 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 	if (soc_data->pci_unprepare)
 		soc_data->pci_unprepare(dev, cg);
 
-	if (devm_clk_hw_register(dev, &cg->hw))
-		return NULL;
+	ret = devm_clk_hw_register(dev, &cg->hw);
+	if (ret)
+		return ERR_PTR(ret);
 
 	return &cg->hw;
 }
@@ -773,7 +781,8 @@ static void en7523_register_clocks(struct device *dev, struct clk_hw_onecell_dat
 	}
 
 	hw = en7523_register_pcie_clk(dev, np_base);
-	clk_data->hws[EN7523_CLK_PCIE] = hw;
+	if (!IS_ERR(hw))
+		clk_data->hws[EN7523_CLK_PCIE] = hw;
 }
 
 static int en7523_clk_hw_init(struct platform_device *pdev,
@@ -796,46 +805,77 @@ static int en7523_clk_hw_init(struct platform_device *pdev,
 				     en7581_rst_ofs);
 }
 
-static void en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
-				   struct regmap *map, void __iomem *base)
+static unsigned long en7581_recalc_rate(struct clk_hw *hw,
+					unsigned long parent_rate)
+{
+	struct en_clk *c = container_of(hw, struct en_clk, hw);
+	const struct en_clk_desc *desc = c->desc;
+	struct device *dev = clk_hw_get_dev(hw);
+	struct regmap *map = c->map;
+	u32 val, reg, rate;
+	int err;
+
+	err = regmap_read(map, desc->base_reg, &val);
+	if (err) {
+		dev_dbg(dev, "Failed reading fixed clk rate %s: %d\n",
+			desc->name, err);
+		return 0;
+	}
+	rate = en7523_get_base_rate(desc, val);
+
+	reg = desc->div_reg ? desc->div_reg : desc->base_reg;
+	err = regmap_read(map, reg, &val);
+	if (err) {
+		dev_dbg(dev, "Failed reading fixed clk div %s: %d\n",
+			desc->name, err);
+		return 0;
+	}
+
+	return rate / en7523_get_div(desc, val);
+}
+
+static const struct clk_ops en7581_clk_ops = {
+	.recalc_rate = en7581_recalc_rate,
+};
+
+static int en7581_register_clocks(struct device *dev, struct clk_hw_onecell_data *clk_data,
+				  struct regmap *map, void __iomem *base)
 {
 	struct clk_hw *hw;
-	u32 rate;
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(en7581_base_clks); i++) {
 		const struct en_clk_desc *desc = &en7581_base_clks[i];
-		u32 val, reg = desc->div_reg ? desc->div_reg : desc->base_reg;
+		struct clk_init_data init = {
+			.ops = &en7581_clk_ops,
+		};
+		struct en_clk *en_clk;
 		int err;
 
-		err = regmap_read(map, desc->base_reg, &val);
-		if (err) {
-			dev_err(dev, "Failed reading fixed clk rate %s: %d\n",
-				desc->name, err);
-			continue;
-		}
-		rate = en7523_get_base_rate(desc, val);
+		en_clk = devm_kzalloc_obj(dev, *en_clk);
+		if (!en_clk)
+			return -ENOMEM;
 
-		err = regmap_read(map, reg, &val);
-		if (err) {
-			dev_err(dev, "Failed reading fixed clk div %s: %d\n",
-				desc->name, err);
-			continue;
-		}
-		rate /= en7523_get_div(desc, val);
+		init.name = desc->name;
+		en_clk->map = map;
+		en_clk->desc = desc;
+		en_clk->hw.init = &init;
 
-		hw = devm_clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);
-		if (IS_ERR(hw)) {
-			dev_err(dev, "Failed to register clk %s: %ld\n",
-				desc->name, PTR_ERR(hw));
-			continue;
-		}
+		err = devm_clk_hw_register(dev, &en_clk->hw);
+		if (err)
+			return dev_err_probe(dev, err, "Failed to register clk %s\n",
+					     desc->name);
 
-		clk_data->hws[desc->id] = hw;
+		clk_data->hws[desc->id] = &en_clk->hw;
 	}
 
 	hw = en7523_register_pcie_clk(dev, base);
+	if (IS_ERR(hw))
+		return PTR_ERR(hw);
+
 	clk_data->hws[EN7523_CLK_PCIE] = hw;
+
+	return 0;
 }
 
 static int en7523_reset_update(struct reset_controller_dev *rcdev,
@@ -1117,7 +1157,9 @@ static int en7581_clk_hw_init(struct platform_device *pdev,
 
 	priv->base = base;
 
-	en7581_register_clocks(&pdev->dev, clk_data, map, base);
+	ret = en7581_register_clocks(&pdev->dev, clk_data, map, base);
+	if (ret)
+		return ret;
 
 	val = readl(base + REG_NP_SCU_SSTR);
 	val &= ~(REG_PCIE_XSI0_SEL_MASK | REG_PCIE_XSI1_SEL_MASK);
@@ -1179,7 +1221,8 @@ static void en751221_register_clocks(struct device *dev,
 
 	/* PCI */
 	hw = en7523_register_pcie_clk(dev, np_base);
-	clk_data->hws[EN751221_CLK_PCIE] = hw;
+	if (!IS_ERR(hw))
+		clk_data->hws[EN751221_CLK_PCIE] = hw;
 
 	/* SPI */
 	rate = EN751221_SPI_BASE;
-- 
2.55.0


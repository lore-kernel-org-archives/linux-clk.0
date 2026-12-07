Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662562;
	b=b1eOum102fjhqZSXtfYOTHt3j+Yq2H1ACULa+iYf4xKp/JFDdRfMJxVKZrA5qS1KhGTl
	 j6RDyQEAD5MFQ6TEfrlW6zlE+N2TjTxkgecybpGtVvEmIoulDeZObuZZdNnCZpnEfQRgH
	 Si4TlOI9O48Pq8vOFXIL7roxrBjKdYMVI6vqGHzZgFYKrDFJeGC2XNIBydLXOo1XiM6tb
	 XCmJmPFTzVnb5ynAi59tHOAmK8Sro1igf+pFU/UXwMxm+a9sLcYZ6ZpSZEAF3gyHB6f1i
	 uD0x+rRYAm3d1aNuURj9dBuOALG2PfPGVsH6H7geNG4aLEDfjdGxkQ2kmz1LMEb8qNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=MImsRmyEL7EMqjBT42wzExy6lsndaLV/k/5U8uyygII=;
	b=EYSZEEjQkhBb3gjrjVZgvdxmliuFhiEVvS6FDFFq+pQLPaaNK2UHwV1icsBbv1mpzBRG
	 +zokycHlJTCaa5WJnwS0rmaBDhRMS+5QMr1ZyKpFP1qDDeCa+m5ZCg3QtfL5REevqgChr
	 QhSROFBH6jZqyGHiJBS5MdcDslKHvNVAc2RGUVZV6bOBPTfy9MSgN1o/CTUyrZoElnNOk
	 wyxGYxWrRdnI5zxEgHt+P+WLQ854Gh9BI5bF/6imbbkMmTVlwU4Q1k8cC0beTUO0AYa8Q
	 dnn0wPQhloBRHTNK8lFW3tn+DjiUxqImDwVvS+1ee81iQ6VPS50rH3FhxpvFjcO+JyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXZSf1oH;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23145606A322
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 16:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23145606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXZSf1oH
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3692737f8f.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 08:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662560; x=1797267360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MImsRmyEL7EMqjBT42wzExy6lsndaLV/k/5U8uyygII=;
        b=QXZSf1oH6sCYaYawvHdSItT/IJCFoB+iKwDc7X8zzsKy8DI0gKExjXoQim1JexsCEY
         mIIcEDJpzy/XzLGq8hM56YaszMj0h8y+p87lH05N6U4XKuA9A2wZjgAorl3hG8wvFa/B
         ydiniES1Q9GgUS5NxSOr6PXbW6GzO2DnWTLY9t5em0rgHR2xFdsHGIDovHPR3v4+mK61
         qSNiXNob/3PwOd2VIEoyOwwjVWdKnQ/bBH33ryAUdzlJghHbzBylk61N6t5pm72jWAaM
         ji5sXhBJTkHlq/8kJ8oR2ZEmLtbjeW6i7/WQ20mlN4cuF/b/HXAJgoy4SB9UUvJog0d+
         qJOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662560; x=1797267360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MImsRmyEL7EMqjBT42wzExy6lsndaLV/k/5U8uyygII=;
        b=cGgzMSlSBlTPEhEYG5m9aR5gFlY8FTcd2j5ve0tOTqxWZBT+QwdOkXMEQZfO2e510d
         0Il0x1BykQXZ+frGRJ2+oA9YYIQ7VBsi8YV9jn+tnrEubimvN1qeb1gUZ5RiZpB2RyZD
         RaCfiEa4YwhCxTnVADRlYt4UqvAQ0qIh4grFzU5SOPfTUSx488rD+Ncl4LcdqFDFuTGG
         f/UWwhtKw6QowjEcuT1Wr02DLPQ80i6Tz830J/WGE4jCCSSn2sT7lFj2aAEhCXisA+BX
         BFuCBm+YlkAIRHiWf9c29E6ygl+Sm2Gt/qALQ1sQ1mdp3SJ+YKnROfxofaAF2eSqkwb/
         awag==
X-Gm-Message-State: AB4q+uFG1o2kn1sGMIr1FOophNqAI/ya+dssbx5DpDAxXzbOi7iKb8j1
	jE8NBKFQ1Nescsu24/bVBASonG6elrTjZpqvw+xHd4ElEYEwSPrAiOPY
X-Gm-Gg: AZFdTZfgTmutZ8G0pUJ2fS7DEbnZO2hdXhJY6FxCemfs+WdwZ7T0WIU2Yji3H0YEWfF
	lPzJSnZn0KtY2SxsoBJ56HCVzKhSs0BsbOVj0Qfp563SiaYzfrpfE3H/tWcNohdx5xT0XE+IfT4
	uellxqpsYCQ77NTfYlcPx4StHWabo0Env6+denKGDdggcGLdD2JH12M3rABrn0XO8aKbv3rLMb1
	CIiae+nr0p3teBpzKzMtWVg6dKWkme6JEWYhL/oVm+pAYrKc34nzPwYJV6CwpIYGp/1W9JwX6gA
	c3agiYnPlS0yh5k7q7Zjbm4sAQ/b/3bIJbw1k2rszug+EdmCEmvQ6AeAKq4S5t+zAFZnDrsrZU3
	iwWu2YI1h0H0qa3O1ICeUbdKbUr1aJhkceeHyAvhNmibpNmlB2UoCOSLIaE4J6Kh1jL5XhXmrh4
	Rz4wYXGEUlsdkD5UiEVx1NzTXgy5VyeKf+rbOntpv8nZdjyX+P23Jv3yImtWLjxxOOill3OKK+L
	65SIMJrdKOQMl6DxZXh1DlfTvEyzfnLj03+QNAH62Oz+uwfl0tebuQK4LLCcfOz6J/4n05KkmMw
	Vx5rkXrAaTbUOTt8YGy5BhKkZ1kULlpR11Fgc7P6zG9Juu/P+ej/JQ5mJVkXcw2xbKY/zFA6
X-Received: by 2002:a5d:5f51:0:b0:48e:69ff:ba36 with SMTP id ffacd0b85a97d-4d1ea1d4b6emr21175782f8f.28.1796662560382;
        Mon, 07 Dec 2026 08:56:00 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:00 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:49 +0300
Subject: [PATCH 01/19] clk: mediatek: pll: Add ops for PLLs voted through
 HWV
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-1-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

On MT6895 some PLLs are shared with other masters in the SoC and are
switched by the hardware voter (HWV): each master sets or clears its
own bit in the voting registers and the HWV keeps the PLL running as
long as any vote is set. Writing CON0 directly would stop the PLL under
the other users.

Add mtk_pll_hwv_ops for such PLLs. The HWV regmap is taken from the
"mediatek,hardware-voter" property, as for the MT8196 HWV muxes.

The HWV has to finish the previous transaction before it takes a new
vote: a CLR written while a SET is still running sometimes left SET_STA
stuck, so wait for DONE first.

After the write, poll the SET register, which reads back the current
votes, until it shows the new vote, as the vendor driver does. This
also makes sure that the write has reached the HWV before DONE is
checked. DONE drops and SET_STA or CLR_STA rise at the write, even when
the request is queued behind another PLL's transaction, and stay so
until the request is complete. Unlike the vendor driver, which waits
100 us before checking that a CLR is complete, the ops therefore need
no delay: in 60 prepare/unprepare pairs issued back to back on MT6895,
with up to two other PLL transactions queued in front, nothing changed
after the ack.

Enabling also waits for the CON0 enable bit; disabling does not, since
another master may keep the PLL on.

A SET takes about 33 us and a CLR about 10-13 us on MT6895, and a
request queued behind others waits for them as well (up to about 60 us
seen), so the ops sleep while polling, in prepare/unprepare, rather than
spinning in enable/disable like the HWV muxes.

There is no set_rate: the other masters running from the PLL would not
know about the change.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/clk-pll.c   | 101 ++++++++++++++++++++++++++++++++++++++-
 drivers/clk/mediatek/clk-pll.h   |  26 +++++++++-
 drivers/clk/mediatek/clk-pllfh.c |   2 +-
 3 files changed, 125 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/mediatek/clk-pll.c b/drivers/clk/mediatek/clk-pll.c
index f32b9145f256..2319da08498a 100644
--- a/drivers/clk/mediatek/clk-pll.c
+++ b/drivers/clk/mediatek/clk-pll.c
@@ -13,12 +13,17 @@
 #include <linux/module.h>
 #include <linux/of_address.h>
 #include <linux/platform_device.h>
+#include <linux/regmap.h>
 #include <linux/slab.h>
 
+#include "clk-mtk.h"
 #include "clk-pll.h"
 
 #define MHZ			(1000 * 1000)
 
+#define MTK_WAIT_HWV_PLL_DONE_US	1000
+#define MTK_WAIT_HWV_PLL_SLEEP_US	10
+
 #define REG_CON0		0
 #define REG_CON1		4
 
@@ -377,6 +382,77 @@ static void mtk_pll_unprepare_fenc_setclr(struct clk_hw *hw)
 	writel(BIT(pll->data->pll_en_bit), pll->en_clr_addr);
 }
 
+static bool mtk_pll_hwv_done(struct clk_hw *hw, bool enable)
+{
+	struct mtk_clk_pll *pll = to_mtk_clk_pll(hw);
+	u32 mask = BIT(pll->data->hwv_bit);
+
+	if (regmap_test_bits(pll->regmap_hwv, pll->data->hwv_regs->done_ofs,
+			     mask) <= 0)
+		return false;
+
+	if (regmap_test_bits(pll->regmap_hwv,
+			     enable ? pll->data->hwv_regs->set_sta_ofs :
+				      pll->data->hwv_regs->clr_sta_ofs,
+			     mask) != 0)
+		return false;
+
+	return !enable || (readl(pll->en_addr) & BIT(pll->data->pll_en_bit));
+}
+
+static int mtk_pll_hwv_set_en(struct clk_hw *hw, bool enable)
+{
+	struct mtk_clk_pll *pll = to_mtk_clk_pll(hw);
+	u32 mask = BIT(pll->data->hwv_bit);
+	bool done;
+	u32 val;
+	int ret;
+
+	/* A request issued while one is still running may hang the HWV. */
+	ret = regmap_read_poll_timeout(pll->regmap_hwv,
+				       pll->data->hwv_regs->done_ofs, val,
+				       val & mask, MTK_WAIT_HWV_PLL_SLEEP_US,
+				       MTK_WAIT_HWV_PLL_DONE_US);
+	if (ret)
+		return ret;
+
+	regmap_write(pll->regmap_hwv,
+		     enable ? pll->data->hwv_regs->set_ofs :
+			      pll->data->hwv_regs->clr_ofs,
+		     mask);
+
+	/*
+	 * Both SET and CLR read back the current vote mask, so poll SET for
+	 * the vote to be taken (or dropped) before trusting DONE.
+	 */
+	ret = regmap_read_poll_timeout(pll->regmap_hwv,
+				       pll->data->hwv_regs->set_ofs, val,
+				       !!(val & mask) == enable,
+				       MTK_WAIT_HWV_PLL_SLEEP_US,
+				       MTK_WAIT_HWV_PLL_DONE_US);
+	if (ret)
+		return ret;
+
+	return read_poll_timeout(mtk_pll_hwv_done, done, done,
+				 MTK_WAIT_HWV_PLL_SLEEP_US,
+				 MTK_WAIT_HWV_PLL_DONE_US, false, hw, enable);
+}
+
+static int mtk_pll_hwv_prepare(struct clk_hw *hw)
+{
+	return mtk_pll_hwv_set_en(hw, true);
+}
+
+static void mtk_pll_hwv_unprepare(struct clk_hw *hw)
+{
+	mtk_pll_hwv_set_en(hw, false);
+}
+
+static bool mtk_pll_uses_hwv(const struct clk_ops *ops)
+{
+	return ops == &mtk_pll_hwv_ops;
+}
+
 const struct clk_ops mtk_pll_ops = {
 	.is_prepared	= mtk_pll_is_prepared,
 	.prepare	= mtk_pll_prepare,
@@ -406,6 +482,14 @@ const struct clk_ops mtk_pll_fenc_setclr_ops = {
 };
 EXPORT_SYMBOL_GPL(mtk_pll_fenc_setclr_ops);
 
+const struct clk_ops mtk_pll_hwv_ops = {
+	.is_prepared	= mtk_pll_is_prepared,
+	.prepare	= mtk_pll_hwv_prepare,
+	.unprepare	= mtk_pll_hwv_unprepare,
+	.recalc_rate	= mtk_pll_recalc_rate,
+};
+EXPORT_SYMBOL_GPL(mtk_pll_hwv_ops);
+
 struct clk_hw *mtk_clk_register_pll_ops(struct mtk_clk_pll *pll,
 					const struct mtk_pll_data *data,
 					void __iomem *base,
@@ -462,6 +546,11 @@ struct clk_hw *mtk_clk_register_pll_ops(struct mtk_clk_pll *pll,
 		init.parent_names = &parent_name;
 	init.num_parents = 1;
 
+	if (mtk_pll_uses_hwv(init.ops) && !pll->regmap_hwv)
+		return dev_err_ptr_probe(
+			pll->dev, -ENXIO,
+			"regmap not found for hardware voter clocks\n");
+
 	ret = clk_hw_register(pll->dev, &pll->hw);
 
 	if (ret)
@@ -472,7 +561,8 @@ struct clk_hw *mtk_clk_register_pll_ops(struct mtk_clk_pll *pll,
 
 struct clk_hw *mtk_clk_register_pll(struct device *dev,
 				    const struct mtk_pll_data *data,
-				    void __iomem *base)
+				    void __iomem *base,
+				    struct regmap *regmap_hwv)
 {
 	struct mtk_clk_pll *pll;
 	struct clk_hw *hw;
@@ -483,6 +573,7 @@ struct clk_hw *mtk_clk_register_pll(struct device *dev,
 		return ERR_PTR(-ENOMEM);
 
 	pll->dev = dev;
+	pll->regmap_hwv = regmap_hwv;
 
 	hw = mtk_clk_register_pll_ops(pll, data, base, pll_ops);
 	if (IS_ERR(hw))
@@ -511,6 +602,12 @@ int mtk_clk_register_plls(struct device *dev,
 	void __iomem *base;
 	int i;
 	struct clk_hw *hw;
+	struct regmap *regmap_hwv;
+
+	regmap_hwv = mtk_clk_get_hwv_regmap(dev->of_node);
+	if (IS_ERR(regmap_hwv))
+		return dev_err_probe(dev, PTR_ERR(regmap_hwv),
+				     "Cannot find hardware voter regmap\n");
 
 	base = of_iomap(dev->of_node, 0);
 	if (!base) {
@@ -527,7 +624,7 @@ int mtk_clk_register_plls(struct device *dev,
 			continue;
 		}
 
-		hw = mtk_clk_register_pll(dev, pll, base);
+		hw = mtk_clk_register_pll(dev, pll, base, regmap_hwv);
 
 		if (IS_ERR(hw)) {
 			pr_err("Failed to register clk %s: %pe\n", pll->name,
diff --git a/drivers/clk/mediatek/clk-pll.h b/drivers/clk/mediatek/clk-pll.h
index 296bed073290..19f015264fbc 100644
--- a/drivers/clk/mediatek/clk-pll.h
+++ b/drivers/clk/mediatek/clk-pll.h
@@ -11,12 +11,31 @@
 #include <linux/types.h>
 
 struct device;
+struct regmap;
 
 struct mtk_pll_div_table {
 	u32 div;
 	unsigned long freq;
 };
 
+/**
+ * struct mtk_pll_hwv_regs - hardware voter (HWV) registers of a PLL
+ * @set_ofs:     write to vote for the PLL; reads back the current votes
+ * @clr_ofs:     write to drop the vote; reads back the current votes
+ * @done_ofs:    set when the voter has no transaction running for the PLL
+ * @set_sta_ofs: set while a vote is still being applied
+ * @clr_sta_ofs: set while a dropped vote is still being applied
+ *
+ * Each register has one bit per PLL voted through it.
+ */
+struct mtk_pll_hwv_regs {
+	u32 set_ofs;
+	u32 clr_ofs;
+	u32 done_ofs;
+	u32 set_sta_ofs;
+	u32 clr_sta_ofs;
+};
+
 #define HAVE_RST_BAR	BIT(0)
 #define PLL_AO		BIT(1)
 #define PLL_PARENT_EN	BIT(2)
@@ -55,6 +74,8 @@ struct mtk_pll_data {
 	u8 pll_en_bit; /* Assume 0, indicates BIT(0) by default */
 	u8 pcw_chg_bit;
 	u8 fenc_sta_bit;
+	const struct mtk_pll_hwv_regs *hwv_regs; /* NULL without HWV */
+	u8 hwv_bit;
 };
 
 /*
@@ -82,6 +103,7 @@ struct mtk_clk_pll {
 	void __iomem	*rst_bar_set_addr;
 	void __iomem	*rst_bar_clr_addr;
 	const struct mtk_pll_data *data;
+	struct regmap *regmap_hwv;
 };
 
 int mtk_clk_register_plls(struct device *dev, const struct mtk_pll_data *plls,
@@ -93,6 +115,7 @@ void mtk_clk_unregister_plls(const struct mtk_pll_data *plls, int num_plls,
 extern const struct clk_ops mtk_pll_ops;
 extern const struct clk_ops mtk_pll_fenc_setclr_ops;
 extern const struct clk_ops mtk_pll_setclr_ops;
+extern const struct clk_ops mtk_pll_hwv_ops;
 
 static inline struct mtk_clk_pll *to_mtk_clk_pll(struct clk_hw *hw)
 {
@@ -123,7 +146,8 @@ struct clk_hw *mtk_clk_register_pll_ops(struct mtk_clk_pll *pll,
 					const struct clk_ops *pll_ops);
 struct clk_hw *mtk_clk_register_pll(struct device *dev,
 				    const struct mtk_pll_data *data,
-				    void __iomem *base);
+				    void __iomem *base,
+				    struct regmap *regmap_hwv);
 void mtk_clk_unregister_pll(struct clk_hw *hw);
 
 __iomem void *mtk_clk_pll_get_base(struct clk_hw *hw,
diff --git a/drivers/clk/mediatek/clk-pllfh.c b/drivers/clk/mediatek/clk-pllfh.c
index ae56d4ad66dc..0d27515936c7 100644
--- a/drivers/clk/mediatek/clk-pllfh.c
+++ b/drivers/clk/mediatek/clk-pllfh.c
@@ -288,7 +288,7 @@ int mtk_clk_register_pllfhs(struct device *dev, const u8 *fhctl_node,
 		if (use_fhctl)
 			hw = mtk_clk_register_pllfh(dev, pll, pllfh, base);
 		else
-			hw = mtk_clk_register_pll(dev, pll, base);
+			hw = mtk_clk_register_pll(dev, pll, base, NULL);
 
 		if (IS_ERR(hw)) {
 			pr_err("Failed to register %s clk %s: %ld\n",

-- 
2.56.1


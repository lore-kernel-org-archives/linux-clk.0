Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062391;
	b=kv57CUkHaQ1kZNxahrZ/jinHAXalCHZf9Ppn2JGkOG9gPa4/dDD2sqS9V/0JkMeInCZy
	 SgiK6Kc4PC8PihLjDFeADLHuUs2e712TI8sqfKCwMqkNDIRIultRiZF3idWhM3y3Uhqbl
	 XZ3JFUGHGpaOmwzviCm53ezlr3SiGZEEufs59Shiy6wWR6HkAv63qhieuksV+yTn2tVi0
	 yKoOHvR15/dSQbj55ixmKgefETYCCh0cwuuvFM5bmg8LBEsG3en3NkwjuleWQYtBKhkw5
	 1fXFi1bjI3V3Jmb0PzuI01Ckj4SeWyJMeVDg6yMwDy63ojiLPi+zPJeZjuVGyzs+cZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Mk5lgYDGq3CZ5mntCFL58ccV3wMnr9DHoh44Yk/QXc=;
	b=DyHKczm/tc6rk6lBlvEa9Ko8fKx8ztHkog8Hm2BggxF5bCVfkNj9NpbcWQwaPPDUhuou
	 7Qzcosmanuo15OSTeriDBh3DnP+qqjcv90FwaHhJZWGgcbQrZYI9aOYjR5WmsZerSfEzt
	 xFhX9Jf6AkbIgNkoNGHiyxbDFhKR/A7eHgPZLjCGYl/q5SbjzxxmaqC4Ap5u9qqaPXz6Q
	 3uNCiNABeDXI2idfkK4YL3Mpxg+GWwO9txi/dXzeeScvXehwio2RbhAhdzudddIOWcs/f
	 FVivaEeSs4k7zuM1H4ZyG/J3lAcFQBpSdc7W/vt321H0F2K8YJOnlBusAd8oBDFjQgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toBTiB2j;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305EA606A6A7
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 18:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 305EA606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toBTiB2j
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso6900284f8f.2
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 10:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062389; x=1796667189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Mk5lgYDGq3CZ5mntCFL58ccV3wMnr9DHoh44Yk/QXc=;
        b=toBTiB2jsEKYNCBermLlHy/EE+fx1TKp36YpzmqrDkhOMK5kaRNdicMOOPNTXrBBWT
         j6Atlh1ASO0LNTcnd1XlmW+uYJnSYN+NwdYHT2BCkDA5ov9dWhUOQcFTTtdGWy6nQ9sq
         3YnMVvbhRJltV+M5UJXVRBVYx9AiQRhAS/IpyiUK3Tionf+Njx5IpvqH1gn78CK63myS
         O7xPQaErr07mtuAsCM1938N2kyIQwOoC1yUuOZ8BovYeIWAFHPGTacRCOjhLt3Da+nhg
         zFxmtR8JAARAtgL3p8E2HXoMUFOFl/Z4FI9J9wHJSFaTXHXDWs+cnItdBaeNJFawuaDP
         P7Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062389; x=1796667189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Mk5lgYDGq3CZ5mntCFL58ccV3wMnr9DHoh44Yk/QXc=;
        b=MPjEZMl2obIUn1dTCkJYca98JZhXzodOyzD5Ee7BUOVQULosiVQhkALirWxMOP0LKv
         Ubu4zAMim2h2cRrG3gQdx8bQBcKaW+37QQsWRQzmrpHJSKZu38flBfpBAvmqaRdgYcHV
         z9cgALU88Qq/ro9SR8S/Exa/8dVa1KnJvg2P18BMZ0c/uRmIyT4gkh/2jUdt/wYJgpam
         cnDqyNjhTyz7ZPWAJzDZ69MnNTe3BRu6lzuy58XhWL/FMfcxPs2r1RcYjvD7ICWBMfdJ
         MUxr5jQ1HpdWqwyG3hnAvCmV5Dnx/9Y4FopM2oxnJo+hAOmVhzvZ6ANPDaYKBgUntfAi
         OlIg==
X-Forwarded-Encrypted: i=1; AL+hErH2P6YwRsl2waKpsow0k8pOvnYDBBMgxVkDGYugVr/9p62OpJ4fvd1n5hd6u0EL6YrP+tK64bJSQ+U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+dmTUYq5wug8mvYambV82QelaDO2xmVK9jsXkFMFTKMxXQwh7
	WeWGZDm7WHqHB1dFxI/wa22VOvshclVGD0RQuT5LWj0MtyM01WFL+Jom
X-Gm-Gg: AZFdTZcls8f9qQeh3wll8vFHB/1Cku2SK9jVkKY3nLk7r9OhR+S1iOKh/pHE1o7/MEU
	odRqmTnfezoa8q45toOGKLIXy4iaHmQlmtOBl7ZFpu7yUM1nQl8/pjI+/FvfWhyoemvsMxrLD1x
	kzfObEuvA6nJvj4cnxgBWE5SqoDODcsZokMxNLQ2o96UPDQyC+PnZHSq2nk+yV3+s/frrffoUxt
	Fp64Hr6kMJ1MwO7MZpVPXJDwFtlxV6PiEooag5nL3G+MA6+AtWQ3jS3dPaXRQCYGKmeVQCpNjH4
	D5m0JLab2WZYA5Sbq6QfhrueDAZ12hH6eE5IUpjO/oubHGr9jUAlZFpcEYqBKqnhmOASqTTP04H
	yORe9ZNL45Luyau9ywiSISiM/CQg7U7HJd3Rm0hvVeVcqDL5+Pvxh4x21mm4+FGzNwpR9WpsuMr
	9A00Jc7jlldOHyYmNhXbE3g+9oFDMuSjAnHOwF83F2O1qusYCa9Lur2NPiSJfIuLwAvKK2tB6n6
	XeOT2GvIzCYzBdQamx39jmxpjFd6L3C6oSEOEDSbwFcp/a+bYE1z8X854/h8wEdkW2LYbBg0Lye
	o4MQdofjJZqd2ilSATAomFMlanizQvoIfBeWdrngz/7iy7UCfThDnBz+vZg8sbHT0StXMJ9f9Qj
	c/IIefdWDrLFtynUVjb721UxUDNX+iYlnDA==
X-Received: by 2002:a05:600c:674b:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bb8880f267mr636638965e9.7.1796062389376;
        Mon, 30 Nov 2026 10:13:09 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:08 -0800 (PST)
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
Subject: [PATCH v17 5/8] clk: en7523: convert to full clk_hw implementation for en7581
Date: Mon, 30 Nov 2026 19:12:50 +0100
Message-ID: <20261130181255.693022-6-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130181255.693022-1-ansuelsmth@gmail.com>
References: <20261130181255.693022-1-ansuelsmth@gmail.com>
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


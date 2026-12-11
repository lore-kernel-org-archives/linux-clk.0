Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975103;
	b=XK8t71Ot/YRUPcccftHceoEox94Rnns5jbcv9X9AIQ2iMosQVYwvs++393gHBXVV5BKV
	 Y5b/MDJOgCl5wHvoCw9u1HP0PrtUbgi7r6l1J2l+JVy+Jrh+nagGFXhZIeZQhl246MvQ1
	 /qcOYD3bPtSUnd3oQQqBA5VZG8xeSciU1Cf7DOf2bmCDXa+5bVKu22COo7TkZWF2JE30c
	 YQNfbrNJpuvjn+8e7l/gBMSfnY8Hl1VkA2qopPb1C2wYoccmqcXjqPxXvy0oGQmp4XDKL
	 3lx0hvFfiUN6tpv/D+oDwREzGT6cyWGcyEeDpxgsohPG0zn7od3Nf61jWOgw0AdENDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975103;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZYxdnqPxq+QF5mm81P8uSFhW8Fplh4ZV7NiwKFQxy1c=;
	b=cJirsjtIz/Zmj56tAxt9NLJ6wCrTKglyNO2My+igOx5h+ngGBaStSv5XXGlivTYU+uIg
	 dOBoGN3zIPnr5HjpMzNnHepSg0q0XefwJ5U4i/EJD6XO1kSfuoM+oBCciar9pFiiGIPdg
	 xbPz34rQJHbjdX7HGGWUd/EKcOR1v+OgYkKN3YbOxeoTamPOqEr/MHjiFQNfFc8BJuO6O
	 kpayhlC+yNMR70WqlKPf57QQe7PagcbHszy6uvNX4mHsgBTU7pv6AS6cuR5tSCrr0fZ71
	 cC865cWhlf8/hm1EiC+lgLSrFhgomoVVwIYyJnOP2OSCmdtxJX/Fya3EVDoWqW95QLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5463606A329;
	Fri, 11 Dec 2026 07:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5463606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1402:71fc:9235:72b9:7188:4cc5] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xbvJD-000iU9-0M;
	Fri, 11 Dec 2026 08:44:51 +0100
From: John Crispin <john@phrozen.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Vitaliy Sochnev <sochnev.v.74@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lei.dong@airoha.com,
	Linqi.zhang@airoha.com,
	Rajeev.kumar@airoha.com,
	upstream@airoha.com,
	Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com,
	Brian Masney <masneyb@kernel.org>
Subject: [PATCH v3 3/6] clk: en7523: factor out the AN7583 clock registration
Date: Fri, 11 Dec 2026 08:44:41 +0100
Message-Id: <20261211074444.1685895-4-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211074444.1685895-1-john@phrozen.org>
References: <20261211074444.1685895-1-john@phrozen.org>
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

The AN7583 looks up the chip SCU through the airoha,chip-scu phandle,
maps the SCU and registers the clocks. The AN7589 needs the same steps.
Move them into an7583_register_clocks() so both can use it.

No functional change.

Suggested-by: Brian Masney <masneyb@kernel.org>
Signed-off-by: John Crispin <john@phrozen.org>
---
v3: new patch

 drivers/clk/clk-en7523.c | 34 ++++++++++++++++++++--------------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index cb0628d630bb..5a9b2d09f769 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -1647,37 +1647,43 @@ static int en7581_clk_hw_init(struct platform_device *pdev,
 	return en7581_serdes_phy_register(&pdev->dev);
 }
 
-static int an7583_clk_hw_init(struct platform_device *pdev,
-			      struct clk_hw_onecell_data *clk_data)
+static int an7583_register_clocks(struct platform_device *pdev,
+				  struct clk_hw_onecell_data *clk_data)
 {
 	struct en_clk_priv *priv = platform_get_drvdata(pdev);
 	struct device *dev = &pdev->dev;
 	struct regmap *map;
-	void __iomem *base;
-	u32 val;
-	int ret;
 
 	map = syscon_regmap_lookup_by_phandle(dev->of_node, "airoha,chip-scu");
 	if (IS_ERR(map))
 		return PTR_ERR(map);
 
-	base = devm_platform_ioremap_resource(pdev, 0);
-	if (IS_ERR(base))
-		return PTR_ERR(base);
+	priv->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(priv->base))
+		return PTR_ERR(priv->base);
 
-	priv->base = base;
+	return en7581_register_clocks(dev, clk_data, map, priv->base);
+}
 
-	ret = en7581_register_clocks(dev, clk_data, map, base);
+static int an7583_clk_hw_init(struct platform_device *pdev,
+			      struct clk_hw_onecell_data *clk_data)
+{
+	struct en_clk_priv *priv = platform_get_drvdata(pdev);
+	struct device *dev = &pdev->dev;
+	u32 val;
+	int ret;
+
+	ret = an7583_register_clocks(pdev, clk_data);
 	if (ret)
 		return ret;
 
-	val = readl(base + REG_RST_CTRL1);
+	val = readl(priv->base + REG_RST_CTRL1);
 	val |= REG_PCIE_HB_RST;
-	writel(val, base + REG_RST_CTRL1);
+	writel(val, priv->base + REG_RST_CTRL1);
 	val &= ~REG_PCIE_HB_RST;
-	writel(val, base + REG_RST_CTRL1);
+	writel(val, priv->base + REG_RST_CTRL1);
 
-	ret = en7581_reset_register(dev, base, an7583_rst_map,
+	ret = en7581_reset_register(dev, priv->base, an7583_rst_map,
 				    ARRAY_SIZE(an7583_rst_map),
 				    en7581_rst_ofs);
 	if (ret)
-- 
2.34.1


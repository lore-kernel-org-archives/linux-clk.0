Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062391;
	b=lrXFVUBjwKC+15DWpPG6u5RqsaVDzM/1S+CnGvBZL3o/vVyO0LG/pELpZA77RPDH1C17
	 9DDtcW57VwW+19G/9qvAsWVVJzGCMvjvk/fEb+ecGr/STEv42k+HDwM/tEvD01aJImBG9
	 8hPwFx7H1Waw8vr1q9j4sQUjOHoCBdorIKA4GDeYeyngNJe46qAemL58hweCZTWlnwkl9
	 GuiHcIkj2zm7ez79lAwrmMp6B9rIKwXqACL5fra44nfDaxhvMC6KlzMGXh37pso2GApQj
	 QwYPrcdTojAvimIE4pUzChQnNnK9ANg/GsMKYmUaMsKRG0gk75FfWBlWqXheHShXsnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Pzdblp8v/sOlBkGPxu5mZqHjX6WGy1difVlR3/dUP4=;
	b=pEEFXRiPuXx2vmOg2vJptWfPa0X+3hrJ7nQQjWEKJzyPJIX5ba/bwq8y5VH8IwGIxoio
	 /Fa07+bjrIYMHHr0GEYCvwdRVYaxkxYXX5uHpCFkDEd5NDQP08zJMBTs+u/0Bp0Sy4txx
	 IOKQAvrAlx96f93Ue7F5pGqzR4L5ZIdhKNxdxsijCMviDUfGOq/wKR0dYnVt6PLash1Dp
	 peSjz4vJwFvVHkl5PJbL93dENqrlFhpU04y02xR0NFtw7MZpSYzwJGITmiYREOvZ+mphB
	 e4nQ2ckFTqg3f5uhnaq82tCoscTi0/azjKw3eEkWecV8aChiZdAKzDiIiqPBNtLsfSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxyfkLNX;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BA4606A689
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 18:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09BA4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxyfkLNX
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b467581b98so101262145e9.0
        for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 10:13:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062388; x=1796667188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Pzdblp8v/sOlBkGPxu5mZqHjX6WGy1difVlR3/dUP4=;
        b=KxyfkLNXHiVnwjpQ+CN33mJI/6tyBZS04jMi+ezWyGbFFyRv2notkoiMzcbSYlXuub
         YowYD/hlYzUZELDp08AxI5GqPSxFD68Efdl+1Yb7b3D1i3QspRoOGfgcxkp8Faj5SNV0
         U+UcgCqIyDrI0zQ6068mM3S8Acpb6fcnPdL3QI8fPkLA4Kqez/RrfT6PAYuBhFwEwIfp
         L1hsiwAW3wQs3hL53PSs0cjTSYT2Nmez8tZdoWkO3oP5dhbvTH9Zx/WLFc6QNn3X2Z79
         Wy2uYh4kmaJFTPNGMP/MPbH8LyzNGVfEVFY6hhq9D4E5GytevbCLT/drN4bEA4Xoyf/R
         jy6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062388; x=1796667188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Pzdblp8v/sOlBkGPxu5mZqHjX6WGy1difVlR3/dUP4=;
        b=jjc0nagddwABXIyKRcPdI1cO0KcSxdKHeJk0vq01DJ/hqxYnfJuxu2qy/WauOJwa/D
         Ev44oo85Jg89q3zDCUhYtwXj2rSoeIvnpPQpgURw51wipIiviC/Kyn73DpFVi1IZLsrD
         T/vHjYc/FC3L1COCE8UAVjeKJhAzXNj4qKZdIjrWHlaP+SKSd4eJHSYW5aL3DJLRt009
         fqHt4ysw4tC7iWcm1b4GO6uwooXJnmWKklg0dMJVikPWVbp4GrueCt0gbXkhKe8OI476
         4Pc4EhTG3vlo1ewyA8aDbfayyrH7ECBM8syJecR4sm8GFH3NM8Hm75T8IO6t3Adh0kH3
         BSZg==
X-Forwarded-Encrypted: i=1; AL+hErE9mBM5EXNgI+Z3dDm46X6Iq88rjka9cLI/BvrcTf3qeR4mFz2ZSft1JWKVP06/Wag4v5H4K33wwFk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Gv685IqB7DaHp4dxTDqqFOQrVPxwoFGnyJVz4Z8KxUy+cbFpg
	v2HFE3nuRmo+FZ4zqvL9tdoocIWUUkI4490c5fqdxkaXNYKEE8HjP4so
X-Gm-Gg: AZFdTZcFo06c6ajmkhzRfchw4j1aMcw5JoD8K8tOpDZ/wTt8S4IQziS9XFC+2enCW9R
	qT41/fZjNIXtw+XLIn6GUaH3ilpcEctulnnP0xmafuF0MMR+wc/eg8+BalgCtIVZpBmXJHSEawy
	Kjd2I6Ly+avpPYxX9d+/s9iTxv86LJIET5sHAONuSvhOeZdolntj5SQ7bfKugcC4EWvd9eZPnyj
	xj0pVSUqD88fDbcWOJUAVQ+DLANDfh7LInI/aQeOgz1ufko9quTnOl60GD9ZZQ5dD5IUqksD/WP
	JCVlWStdRPIfLXP+sTYLhLuE6G4L0XSxcOQ+y3G96iZG265UHQU+efNS4aN4LqGw9n01zZ0cAVn
	Z0bg6ojfwF2TnMH3Tmic1Th8ANdNgCF6lGxakRcbtgKOTJoT/7Ce80YbZ+RKI4/TIX9MiloURR6
	/B/fWb0sSSGh5U/XzSNhnHNKlwLpnOdX61bBURu2GJzI/La2iuaoyUSApRA3vEjxan4hsb5tcyF
	hbeRAp3su1BOBFghnefuL/YtHiY84h9E/JQRHHLeuGSn8T4YRYYeW3DC63XAG95dPOHOuIO33HC
	YFvVqiXaccrkWdiowswR52/NqDbKMpbBgyEuJ6L+7x+gGVHPm29TnE1U69PiercTRwlnft8koow
	NO+v12CsVd2EHWojJPMVrYz9ebLtceWUHfg==
X-Received: by 2002:a05:600c:3508:b0:4b2:3c81:d1 with SMTP id 5b1f17b1804b1-4bb88826921mr698732055e9.5.1796062388200;
        Mon, 30 Nov 2026 10:13:08 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm881685715e9.12.2026.11.30.10.13.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:13:07 -0800 (PST)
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
Subject: [PATCH v17 4/8] clk: en7523: protect concurrent access to reset and PCI register
Date: Mon, 30 Nov 2026 19:12:49 +0100
Message-ID: <20261130181255.693022-5-ansuelsmth@gmail.com>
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

Use spinlock for concurrent access to reset and PCI register to catch case
when clock is enabled/disabled while a reset is also operated at the same
time. This is needed as register are shared for both clock and reset
operation and rmw operation require protection against writing inconsistent
data.

Some minor rework was needed for early PCI unprepare case to reference the
global spinlock.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/clk/clk-en7523.c | 94 ++++++++++++++++++++++++++++++----------
 1 file changed, 72 insertions(+), 22 deletions(-)

diff --git a/drivers/clk/clk-en7523.c b/drivers/clk/clk-en7523.c
index ba66ac6de13b..6c522dca51e0 100644
--- a/drivers/clk/clk-en7523.c
+++ b/drivers/clk/clk-en7523.c
@@ -150,7 +150,7 @@ struct en_clk_soc_data {
 	const struct clk_ops pcie_ops;
 	int (*hw_init)(struct platform_device *pdev,
 		       struct clk_hw_onecell_data *clk_data);
-	void (*pci_unprepare)(struct en_clk_gate *cg);
+	void (*pci_unprepare)(struct device *dev, struct en_clk_gate *cg);
 };
 
 static const u32 gsw_base[] = { 400000000, 500000000 };
@@ -585,47 +585,82 @@ static int en7523_pci_is_enabled(struct clk_hw *hw)
 static int en7523_pci_prepare(struct clk_hw *hw)
 {
 	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
+	struct device *dev = clk_hw_get_dev(hw);
 	void __iomem *np_base = cg->base;
+	struct en_clk_priv *priv;
 	u32 val, mask;
 
+	priv = dev_get_drvdata(dev);
+
 	/* Need to pull device low before reset */
-	val = readl(np_base + REG_PCI_CONTROL);
-	val &= ~(REG_PCI_CONTROL_PERSTOUT1 | REG_PCI_CONTROL_PERSTOUT);
-	writel(val, np_base + REG_PCI_CONTROL);
+	scoped_guard(spinlock_irqsave, &priv->lock) {
+		val = readl(np_base + REG_PCI_CONTROL);
+		val &= ~(REG_PCI_CONTROL_PERSTOUT1 | REG_PCI_CONTROL_PERSTOUT);
+		writel(val, np_base + REG_PCI_CONTROL);
+	}
+
 	usleep_range(1000, 2000);
 
 	/* Enable PCIe port 1 */
-	val |= REG_PCI_CONTROL_REFCLK_EN1;
-	writel(val, np_base + REG_PCI_CONTROL);
+	scoped_guard(spinlock_irqsave, &priv->lock) {
+		val = readl(np_base + REG_PCI_CONTROL);
+		val |= REG_PCI_CONTROL_REFCLK_EN1;
+		writel(val, np_base + REG_PCI_CONTROL);
+	}
+
 	usleep_range(1000, 2000);
 
 	/* Reset to default */
-	val = readl(np_base + REG_RESET_CONTROL1);
-	mask = REG_RESET_CONTROL_PCIE1 | REG_RESET_CONTROL_PCIE2 |
-	       REG_RESET_CONTROL_PCIEHB;
-	writel(val & ~mask, np_base + REG_RESET_CONTROL1);
+	scoped_guard(spinlock_irqsave, &priv->lock) {
+		val = readl(np_base + REG_RESET_CONTROL1);
+		mask = REG_RESET_CONTROL_PCIE1 | REG_RESET_CONTROL_PCIE2 |
+		       REG_RESET_CONTROL_PCIEHB;
+		writel(val & ~mask, np_base + REG_RESET_CONTROL1);
+	}
+
 	usleep_range(1000, 2000);
-	writel(val | mask, np_base + REG_RESET_CONTROL1);
+
+	scoped_guard(spinlock_irqsave, &priv->lock) {
+		val = readl(np_base + REG_RESET_CONTROL1);
+		writel(val | mask, np_base + REG_RESET_CONTROL1);
+	}
+
 	msleep(100);
-	writel(val & ~mask, np_base + REG_RESET_CONTROL1);
+
+	scoped_guard(spinlock_irqsave, &priv->lock) {
+		val = readl(np_base + REG_RESET_CONTROL1);
+		writel(val & ~mask, np_base + REG_RESET_CONTROL1);
+	}
+
 	usleep_range(5000, 10000);
 
 	/* Release device */
-	mask = REG_PCI_CONTROL_PERSTOUT1 | REG_PCI_CONTROL_PERSTOUT;
-	val = readl(np_base + REG_PCI_CONTROL);
-	writel(val & ~mask, np_base + REG_PCI_CONTROL);
+	scoped_guard(spinlock_irqsave, &priv->lock) {
+		val = readl(np_base + REG_PCI_CONTROL);
+		mask = REG_PCI_CONTROL_PERSTOUT1 | REG_PCI_CONTROL_PERSTOUT;
+		writel(val & ~mask, np_base + REG_PCI_CONTROL);
+	}
+
 	usleep_range(1000, 2000);
-	writel(val | mask, np_base + REG_PCI_CONTROL);
+
+	scoped_guard(spinlock_irqsave, &priv->lock) {
+		val = readl(np_base + REG_PCI_CONTROL);
+		writel(val | mask, np_base + REG_PCI_CONTROL);
+	}
+
 	msleep(250);
 
 	return 0;
 }
 
-static void __en7523_pci_unprepare(struct en_clk_gate *cg)
+static void __en7523_pci_unprepare(struct device *dev, struct en_clk_gate *cg)
 {
+	struct en_clk_priv *priv = dev_get_drvdata(dev);
 	void __iomem *np_base = cg->base;
 	u32 val;
 
+	guard(spinlock_irqsave)(&priv->lock);
+
 	val = readl(np_base + REG_PCI_CONTROL);
 	val &= ~REG_PCI_CONTROL_REFCLK_EN1;
 	writel(val, np_base + REG_PCI_CONTROL);
@@ -634,8 +669,9 @@ static void __en7523_pci_unprepare(struct en_clk_gate *cg)
 static void en7523_pci_unprepare(struct clk_hw *hw)
 {
 	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
+	struct device *dev = clk_hw_get_dev(hw);
 
-	__en7523_pci_unprepare(cg);
+	__en7523_pci_unprepare(dev, cg);
 }
 
 static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
@@ -656,7 +692,7 @@ static struct clk_hw *en7523_register_pcie_clk(struct device *dev,
 	cg->hw.init = &init;
 
 	if (soc_data->pci_unprepare)
-		soc_data->pci_unprepare(cg);
+		soc_data->pci_unprepare(dev, cg);
 
 	if (devm_clk_hw_register(dev, &cg->hw))
 		return NULL;
@@ -677,10 +713,16 @@ static int en7581_pci_is_enabled(struct clk_hw *hw)
 static int en7581_pci_enable(struct clk_hw *hw)
 {
 	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
+	struct device *dev = clk_hw_get_dev(hw);
 	void __iomem *np_base = cg->base;
+	struct en_clk_priv *priv;
 	u32 val, mask;
 
+	priv = dev_get_drvdata(dev);
 	mask = REG_PCI_CONTROL_REFCLK_EN0 | REG_PCI_CONTROL_REFCLK_EN1;
+
+	guard(spinlock_irqsave)(&priv->lock);
+
 	val = readl(np_base + REG_PCI_CONTROL);
 	writel(val | mask, np_base + REG_PCI_CONTROL);
 
@@ -690,10 +732,16 @@ static int en7581_pci_enable(struct clk_hw *hw)
 static void en7581_pci_disable(struct clk_hw *hw)
 {
 	struct en_clk_gate *cg = container_of(hw, struct en_clk_gate, hw);
+	struct device *dev = clk_hw_get_dev(hw);
 	void __iomem *np_base = cg->base;
+	struct en_clk_priv *priv;
 	u32 val, mask;
 
+	priv = dev_get_drvdata(dev);
 	mask = REG_PCI_CONTROL_REFCLK_EN0 | REG_PCI_CONTROL_REFCLK_EN1;
+
+	guard(spinlock_irqsave)(&priv->lock);
+
 	val = readl(np_base + REG_PCI_CONTROL);
 	writel(val & ~mask, np_base + REG_PCI_CONTROL);
 }
@@ -794,11 +842,14 @@ static int en7523_reset_update(struct reset_controller_dev *rcdev,
 			       unsigned long id, bool assert)
 {
 	struct en_rst_data *rst_data = container_of(rcdev, struct en_rst_data, rcdev);
+	struct en_clk_priv *priv = dev_get_drvdata(rcdev->dev);
 	u32 offset = rst_data->bank_ofs[id / RST_NR_PER_BANK];
 	void __iomem *addr = rst_data->base + offset;
 	bool inverted = false;
 	u32 val;
 
+	guard(spinlock_irqsave)(&priv->lock);
+
 	/* For PCIC reset logic is inverted, 0:assert 1:deassert */
 	if (offset == REG_NP_SCU_PCIC)
 		inverted = true;
@@ -890,7 +941,6 @@ static int en7581_serdes_phy_set_mode(struct phy *phy, enum phy_mode mode,
 	struct en_serdes_phy_instance *instance = phy_get_drvdata(phy);
 	struct en_clk_priv *priv = dev_get_drvdata(phy->dev.parent);
 	u32 reg, mask, sel, val;
-	unsigned long flags;
 
 	switch (instance->serdes_port) {
 	case AIROHA_SCU_SERDES_PCIE1:
@@ -977,12 +1027,12 @@ static int en7581_serdes_phy_set_mode(struct phy *phy, enum phy_mode mode,
 		return -EINVAL;
 	}
 
-	spin_lock_irqsave(&priv->lock, flags);
+	guard(spinlock_irqsave)(&priv->lock);
+
 	val = readl(priv->base + reg);
 	val &= ~mask;
 	val |= sel;
 	writel(val, priv->base + reg);
-	spin_unlock_irqrestore(&priv->lock, flags);
 
 	return 0;
 }
-- 
2.55.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001952;
	b=BLVHZ9U+TU/UCvnFWGgnQWBuZIlya9B60TlNURQDCqMI2MjhbovNgMi7eVsOv3flqw+Z
	 wpoj2WLzTiJkglDyDgfycbR3+JZFoBw+eGkChRi9r/bx0czbgCuLIBQX0w6HvMQY5r+ZJ
	 beZNHPgmVAxDioC9RfVvuOhMc7WlQhjcHm4P4EfyS76betSDegddV1XeJj6HFnawPclo4
	 LtzvwGqXwOxou1Zrjml7Vz8m380mX8b2heOjyrajlaG48TohytBzVcYQ3e5Lj/ZQ/mYGi
	 AipE/3JkNL1VGVGRvlImFlMJ0QgMi7+k5KI7ylz9ochzxgVbcA6cYDTVbtQ0NwARd9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Pzdblp8v/sOlBkGPxu5mZqHjX6WGy1difVlR3/dUP4=;
	b=kyyVsnLLo5jKS/wZ+4orsodFI2pS6TQgmJpyo7M3RHQPr+8i6VRKeA4g3lPKQt/tzkXT
	 ftnHuK08Z99mxb4ra/N/j0REMkkscOXwkz0UywBPJNAz5FjMqvBB+/LDbCq+WbcE9GPp5
	 HGikf181r7j+Wag/hsO4UBUxyhbCuSX3sItBoEFZiZEO/bWfdzanc9D9W61rIgY78cGK5
	 EwhpkZgO+MFFG2jPUogBw2wx5AMMjbDVuosqsibJh8mx96mR3OkPG+rOdPRj+LwN0DOp9
	 ubd0Dv0vlqx5TbpmUlOveW7YgBRp0VCNdcrOGmGcc+uSQeIE1LdjxGApiU5g5maf+aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RDJNfA9b;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0662606A333
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 01:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0662606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RDJNfA9b
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so104068255e9.0
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 17:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001950; x=1796606750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Pzdblp8v/sOlBkGPxu5mZqHjX6WGy1difVlR3/dUP4=;
        b=RDJNfA9bYD5ig5ZP1DxiWmPu4J6kr0G2k3wq+DwEOiKOkHv6gnX6hlKGdi9cicxOGt
         c32fIGG0/Deg/BxOYoxAvKcDQAALpOcIam2SJDCaIR43fR5rPok9BqHZC17XlSJeyJpO
         HjEU1cym7ARpBAS+58Iaq1olM/Cv0tTZhBWqNsg6O+iRuWLYoG1QMWrb5udzNhj5GSI6
         KPZIk+u640MpUW6clO0DM/uvnb3GsobyD4gdJXGLrpr3Jz6z6HhQMSbH1Ev5DS4vhCZU
         3fsWRdNJZUy2mbSzeg8+H3UVej4rgEnUn/lVnuYkWv9IkOBmVQoQixBCT1HGPtks7tG0
         eWtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001950; x=1796606750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Pzdblp8v/sOlBkGPxu5mZqHjX6WGy1difVlR3/dUP4=;
        b=d6Qd/cDTxmcOIePb2wFThmfQr7oPlZUAqILRYpYqoWB4qrh9sOW+8jKwYpfQAtSSps
         FVAqTn+MVOufYc0jTd8fud9o2hADWco87krTkh8mP6rsGJimsYco2cd/t26CUzh3x4Ba
         LLO8YCPShXEu9YK/INngy29L/Otg2LKkfkEM5kl2qJJZW8PcEYLGapSEdroqnS1gYk37
         lvTwFGhEHEHxid7UqBoC2CpEUsXJKojTw+5uc2SYPBQrzttBt3gKt/vjABU2TtLUZej9
         9SEwLHw8OjVobu3WSCiyLWjWrelrQu8uT+OV57QNsL5noWZeD0hkZBeKd6bvio0FvmAQ
         AIlA==
X-Forwarded-Encrypted: i=1; AL+hErG3GcXwF40Si7ihjlZIIfNgVTLCgsK8zcyct/XrbIgKwVckfdd6aSDKwGyxjeHvvlMrpd9MpkGAzCU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NtWegj3IPjzY17/Fbrpr0D3EspdFtx3e2bIqO/msAnZOuBhZB
	0ZqYSaCqVVyRtkOdro/1t0lNXi1EIXD155vwrHHEtHio/QRqECBkn3nc
X-Gm-Gg: AZFdTZcKVYg2+pGNIg90LPUq0Zzvy1iYCWW83F3rz58Lz6LXDYBAZabZ/cptRY8c543
	7Qlj5ueCrM7+BuDj00WaJddo2RqPif3kSKN8sLShXwBGsI4LcDtQSJ/ZTRmGn3j2E0GRq2UL0k5
	Jz7zUApW6LZHVlWbT4IpTTuyKD6h3JqzWI2VvTrGO62zbI269wFo1EMFrjxLBf4iQM9nCBJ0gg2
	ekiyvN/xIQrTny9SObEFqMtvGHiHn79W6uvenmPNf7O4AhiUO2/qi9fNt3d8l67Yz5W5JIp7qrX
	hV8xIFdyuBaMLpEEDseGdRr9J95pI7SbBal+Vymas3S9+goJ+h4laXKoz3a+cIsKWIR/t8p3iEe
	TZrmF0QwjIO6G/QTnx4o/KqAGGOpARM98dAWIRYv2fGWerAk58GLxasqMUFVGTjEoXmsBnpbHOV
	qkul1Vb5F6Jm+WB8FdW52KUIa4WZ5AWimL1ymhHoXnBl6Irvo63Dz46kGc+Ny4MPg73onfxonfY
	iZzhZ7XbKheS1LO77eqVhBcsy3V3FeSLCS8wZONRGO/tiyS0py0EITrDbQyh5acUZziu3IsuDfv
	Ky9V/tJxFwzNpPQ6A6CNgrdGD28R1PEInDAsceAVppw5kQWBYEMOLmyqT11bR1LbZbI4Qk/q+E6
	jq0/8tZrxLjVKnvc/LQ==
X-Received: by 2002:a05:600c:4e0d:b0:4a5:e6fd:65e5 with SMTP id 5b1f17b1804b1-4bb88922a67mr607094015e9.31.1796001950155;
        Sun, 29 Nov 2026 17:25:50 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:48 -0800 (PST)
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
Subject: [PATCH v16 4/8] clk: en7523: protect concurrent access to reset and PCI register
Date: Mon, 30 Nov 2026 02:25:02 +0100
Message-ID: <20261130012507.660547-5-ansuelsmth@gmail.com>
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900298;
	b=DXeN2cT9DTOFs1QVy+J490WF0VXG5A31OMQ2h2pjnRMsTAyddQazgUzTNjm5yfBRBUc7
	 +hhgw0hV0RPzJWWD5AYEYkxJyVP9bek3r09KSMfsaaYIsiSLNoCN3XexacQ+HEQRkuE/W
	 NmSUNJAUN4T/5fkUJCELujwBvGe9Q0CSlmSMNdu4QO/hFfEvdIO71HO672MSAVBlJpPUP
	 VlbcDtmsK7Yh5D+e1R5PVTKnBDIeFAnGcBgqxoQtqFUtpsSADk3sGu36jl1zIEs/ArNEE
	 /t0PS9wqeAbJQs54mGm+NMIqKlAQImRJOwOSqpZ8+FPnvAFRB8dsoRjIeakFQX70f8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900298;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=03qv4zBI96Y4xnty46FvdPtkm3ShRcw1tfvDSh1w1jU=;
	b=ulnZEr+ExnizJ19az0XGuEEL+xPiRyCVU3hvHpqZRAEf1RruOSBuZcUlVx46QKkD5RJD
	 9fHeREHYabNACapP1d8lZp918ghvuolZ3YK+t4BL3qO4F1BQWUmdCtgftzdsfjZwizUoU
	 rRWOahsWWuO3taw1h8+03wOKbMc4LKKSqqdkX6OXYC/j9Hp9lO0kUjHJDfPZSEpOWsdVT
	 9isQQ7rDoqkrgCyIBSzVBR+5cx7EmjKjyXkyYl0ji54hZbWntn0YIaqg0BxFr09e3J9sB
	 J+P+M+R+1M5yYLnYo3UncAgjPeMWnRCLdWEAJKie1jdpeouVGAO0wtQAfXyLthR+JDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PYHVU0pY;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8A9606A33A;
	Thu, 10 Dec 2026 10:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE8A9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PYHVU0pY
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5C5E84E41952;
	Thu, 10 Dec 2026 10:58:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2B531604ED;
	Thu, 10 Dec 2026 10:58:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id ADB9811ED2752;
	Thu, 10 Dec 2026 11:58:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796900295; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=03qv4zBI96Y4xnty46FvdPtkm3ShRcw1tfvDSh1w1jU=;
	b=PYHVU0pYVBIVCOTho+AN/3cAJ9J6M2rm5No1OSMuYoFF6Y+SEtluSG3dSFZLVbzfEyT2Yx
	Lr9xCSAQt0a66FS55/nLEpkwplpaoXayblQ3DuKX+cYQKF8rcBXp2vAovJ0VGT/iFBG9Jx
	QKw1sdEAXsxqcMTvQWyGCh65S+F8eb8lYQ9mTYvVPGirZmwZ4ADg+ujZT2PtLFQZ0D6S3q
	pABmfD3DsPWYGbJB4JVtfVtJ2tYcsMDwHwUDwCbHXEBHnDMqU004pOrlvPYHCoxUO0Xjxh
	PwCZSnaYLtVUlsgfNiS2A1/zV1HDXAXGsLN7p8Vz3ISf6p1HsxDkf2sow74grg==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Thu, 10 Dec 2026 11:57:35 +0100
Subject: [PATCH 4/4] clk: metanoia: add MT2824 CFG gate driver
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-mt2824-clk-v1-4-3b9858947189@bootlin.com>
References: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
In-Reply-To: <20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Add the CFG gate provider for the MT2824. It consumes the PLL
pclk/2 and pclk/4 clocks, looked up by their DT clock names, and
exposes the peripheral gates.

The gates are active-high disable, with one bit per gate. The gate
register is accessed through a fast_io regmap, so the gate operations
are protected by the regmap spinlock.

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 drivers/clk/metanoia/Kconfig           |  10 ++
 drivers/clk/metanoia/Makefile          |   1 +
 drivers/clk/metanoia/clk-mt2824-gate.c | 201 +++++++++++++++++++++++++++++++++
 3 files changed, 212 insertions(+)

diff --git a/drivers/clk/metanoia/Kconfig b/drivers/clk/metanoia/Kconfig
index 9f94e5f92203..8ee66333b0b3 100644
--- a/drivers/clk/metanoia/Kconfig
+++ b/drivers/clk/metanoia/Kconfig
@@ -10,3 +10,13 @@ config CLK_MT2824_PLL
 	  MT2824 SoC. It provides the platform clocks derived from the
 	  external reference and reports their rates from the hardware
 	  configuration programmed by the boot firmware.
+
+config CLK_MT2824_GATE
+	tristate "Metanoia MT2824 CFG clock gates"
+	depends on CLK_MT2824_PLL
+	default ARCH_METANOIA
+	help
+	  This driver supports the peripheral clock gates in the CFG block of
+	  the Metanoia MT2824 SoC. The gate provider consumes the PLL
+	  dividers and exposes one clock per peripheral, including UART,
+	  SPI, I2C, MSHC, and other peripheral clocks.
diff --git a/drivers/clk/metanoia/Makefile b/drivers/clk/metanoia/Makefile
index 40df5bc0d7ed..faae3648ad5b 100644
--- a/drivers/clk/metanoia/Makefile
+++ b/drivers/clk/metanoia/Makefile
@@ -1,2 +1,3 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-$(CONFIG_CLK_MT2824_PLL)	+= clk-mt2824-pll.o
+obj-$(CONFIG_CLK_MT2824_GATE)	+= clk-mt2824-gate.o
diff --git a/drivers/clk/metanoia/clk-mt2824-gate.c b/drivers/clk/metanoia/clk-mt2824-gate.c
new file mode 100644
index 000000000000..d9cc34eb6334
--- /dev/null
+++ b/drivers/clk/metanoia/clk-mt2824-gate.c
@@ -0,0 +1,201 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Metanoia MT2824 CFG clock gate driver
+ *
+ * Copyright (C) 2026 Metanoia Communications Inc.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/clk-provider.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/mod_devicetable.h>
+#include <linux/overflow.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/slab.h>
+
+#include <dt-bindings/clock/metanoia,mt2824-cfg-clk.h>
+
+struct mt2824_gate {
+	struct clk_hw hw;
+	struct regmap *regmap;
+	u8 bit;
+};
+
+#define to_mt2824_gate(_hw)	container_of(_hw, struct mt2824_gate, hw)
+
+static const struct regmap_config mt2824_gate_regmap_config = {
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = 0,
+	.max_register_is_0 = true,
+	.fast_io = true,
+};
+
+struct mt2824_gate_data {
+	const char *name;
+	const char *parent;
+	unsigned long flags;
+	u8 id;
+	u8 bit;
+};
+
+#define MT2824_GATE(_id, _name, _bit, _parent, _flags)	\
+	{						\
+		.id = (_id),				\
+		.name = (_name),			\
+		.bit = (_bit),				\
+		.parent = (_parent),			\
+		.flags = (_flags),			\
+	}
+
+static const struct mt2824_gate_data mt2824_gates[] = {
+	MT2824_GATE(MT2824_CLK_GPIO,  "gpio",  0,  "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_DMA,   "dma",   1,  "pclk-div2", 0),
+	MT2824_GATE(MT2824_CLK_QSPI,  "qspi",  2,  "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_SPI0,  "spi0",  3,  "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_SPI1,  "spi1",  4,  "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_SPI2,  "spi2",  5,  "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_SPI3,  "spi3",  6,  "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_SPI4,  "spi4",  7,  "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_SPI5,  "spi5",  8,  "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_SPI6,  "spi6",  9,  "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_SPI7,  "spi7",  10, "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_I2C0,  "i2c0",  11, "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_I2C1,  "i2c1",  12, "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_I2C2,  "i2c2",  13, "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_UART0, "uart0", 14, "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_UART1, "uart1", 15, "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_UART2, "uart2", 16, "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_UART3, "uart3", 17, "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_LVDS0, "lvds0", 18, "pclk-div2", 0),
+	MT2824_GATE(MT2824_CLK_LVDS1, "lvds1", 19, "pclk-div2", 0),
+	MT2824_GATE(MT2824_CLK_IQB,   "iqb",   20, "pclk-div2", 0),
+	MT2824_GATE(MT2824_CLK_DPD0,  "dpd0",  21, "pclk-div2", 0),
+	MT2824_GATE(MT2824_CLK_DPD1,  "dpd1",  22, "pclk-div2", 0),
+	MT2824_GATE(MT2824_CLK_OTG,   "otg",   26, "pclk-div4", 0),
+	MT2824_GATE(MT2824_CLK_MSHC,  "mshc",  27, "pclk-div4", 0),
+};
+
+static int mt2824_gate_enable(struct clk_hw *hw)
+{
+	struct mt2824_gate *gate = to_mt2824_gate(hw);
+
+	return regmap_update_bits(gate->regmap, 0, BIT(gate->bit), 0);
+}
+
+static void mt2824_gate_disable(struct clk_hw *hw)
+{
+	struct mt2824_gate *gate = to_mt2824_gate(hw);
+
+	regmap_update_bits(gate->regmap, 0, BIT(gate->bit), BIT(gate->bit));
+}
+
+static int mt2824_gate_is_enabled(struct clk_hw *hw)
+{
+	struct mt2824_gate *gate = to_mt2824_gate(hw);
+	int ret;
+
+	ret = regmap_test_bits(gate->regmap, 0, BIT(gate->bit));
+	if (ret < 0)
+		return ret;
+
+	return !ret;
+}
+
+static const struct clk_ops mt2824_gate_ops = {
+	.enable = mt2824_gate_enable,
+	.disable = mt2824_gate_disable,
+	.is_enabled = mt2824_gate_is_enabled,
+};
+
+static struct clk_hw *mt2824_register_gate(struct device *dev,
+					   struct regmap *regmap,
+					   const struct mt2824_gate_data *gate)
+{
+	const struct clk_parent_data parent_data = { .fw_name = gate->parent };
+	struct clk_init_data init = { };
+	struct mt2824_gate *gate_clk;
+	int ret;
+
+	gate_clk = devm_kzalloc(dev, sizeof(*gate_clk), GFP_KERNEL);
+	if (!gate_clk)
+		return ERR_PTR(-ENOMEM);
+
+	init.name = gate->name;
+	init.ops = &mt2824_gate_ops;
+	init.parent_data = &parent_data;
+	init.num_parents = 1;
+	init.flags = gate->flags;
+
+	gate_clk->hw.init = &init;
+	gate_clk->regmap = regmap;
+	gate_clk->bit = gate->bit;
+
+	ret = devm_clk_hw_register(dev, &gate_clk->hw);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return &gate_clk->hw;
+}
+
+static int mt2824_gate_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct clk_hw_onecell_data *data;
+	struct regmap *regmap;
+	void __iomem *base;
+	unsigned int i;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	regmap = devm_regmap_init_mmio(dev, base, &mt2824_gate_regmap_config);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	data = devm_kzalloc(dev, struct_size(data, hws, MT2824_CLK_NR_CLKS),
+			    GFP_KERNEL);
+	if (!data)
+		return -ENOMEM;
+
+	data->num = MT2824_CLK_NR_CLKS;
+
+	for (i = 0; i < ARRAY_SIZE(mt2824_gates); i++) {
+		const struct mt2824_gate_data *gate = &mt2824_gates[i];
+		struct clk_hw *hw;
+
+		hw = mt2824_register_gate(dev, regmap, gate);
+		if (IS_ERR(hw))
+			return dev_err_probe(dev, PTR_ERR(hw),
+					     "failed to register gate %s\n",
+					     gate->name);
+
+		data->hws[gate->id] = hw;
+	}
+
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, data);
+}
+
+static const struct of_device_id mt2824_gate_of_match[] = {
+	{ .compatible = "metanoia,mt2824-cfg-clk" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, mt2824_gate_of_match);
+
+static struct platform_driver mt2824_gate_driver = {
+	.probe = mt2824_gate_probe,
+	.driver = {
+		.name = "clk-mt2824-gate",
+		.of_match_table = mt2824_gate_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+module_platform_driver(mt2824_gate_driver);
+
+MODULE_DESCRIPTION("Metanoia MT2824 CFG clock gate driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


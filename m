Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587290;
	b=iRX84bVvP7lIP9WInAVJRWz/bg8CT1FPDoSnSWEQW+BJMfAtYyyoObdVf0ZkYyxDFQpU
	 Ewxbinkjz7noKAtNwjuOvLnOdpotYbYNSMXUlGXP2F9mr+lp+BE6s+qv21dP47xsVYtps
	 hQiDLXul4Yse/ys69Cx/3C0VoUzStAVt23gHFl8LFXXRpwH4uJocfyQRJJtOP6883KhM1
	 2ReN++naTolA+nuCviC8QW0mQWnlIrQvDTgFWkVfnpFNTqthEhdEZ3UzV8gY/ELyYWsPo
	 1Pmmb1axWiZgumpLebGlrUkVYJI5jem2U+BidrXl0Gb3UOdqW69/pI/Xz7/pHbXLX6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587290;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=e5ilYkoBpYXpyiXlYnjnumkxUdSM5APMZ4Nm/niDaOI=;
	b=Ag8ulcsk+2+Vh3TFm9Yw7SQR/Hy/CG9GMzEOdjuephGO18LNlVqgKE0lV3mRnl8mmdR+
	 tl0/JMteThnQ/PxxufXcXuhQDWzTT7Zyqu2doRrNbNRFKULvBOFmI2f8VcIuTPA5ZOxlz
	 R8vaeb+YUkfxihhmcHTwR2lsxiyps8f/LU5Tbq276B/yvCXvHTVNVgZ64JAqcoA3A/EGG
	 V1SxyjmKK9KkTj9u27ee3KbgJpVzrK0G8fsoEnR8HiD+zQAFNcU88oAKUacmHE1YOf4qC
	 qFK0bbDYk5tjHJSUnTb01+QVRerzrv6ns05N7bEkmZX3A31ObobPZ6GTRV2Tetf3Crw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eQcv36T1;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B00606A69F
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 09:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B00606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eQcv36T1
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id BD58BC072B8;
	Fri, 18 Dec 2026 09:48:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CF7A76054E;
	Fri, 18 Dec 2026 09:48:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7084F103C1EAF;
	Fri, 18 Dec 2026 10:48:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797587285; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=e5ilYkoBpYXpyiXlYnjnumkxUdSM5APMZ4Nm/niDaOI=;
	b=eQcv36T1/7ot3TljohdkCeDGLJitlHhmYhQTVrm+rpE2J0kZv3urc2XNgA3nYJPhe9pDpw
	tfBF66DaBmt2U2sYS05Py94Eb1q8s+0bkq7SBNET3aR8JTG4jtxcOjyW/V/m6nkByOxZv9
	ItGPzz60BnCa4TELnGxDQnwMMAmSD5CVJ99jFQoYGL3Ew0Nsi+fXkmmDYWoB64moyqFzmE
	OuMq4q8+uRsB4H+n1UOg77/yhMx2jLthrF0VMmm83P/Z4epHbtWQ77ucUSudCJQRafLD0H
	qbg8iJ5UVk6QpRO4Bs4KqqwGzMJqyGeUGjflaLGnRqR2YBwAyNHp4itYV55Wlw==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Fri, 18 Dec 2026 10:47:11 +0100
Subject: [PATCH v4 4/4] clk: metanoia: add MT2824 CFG gate driver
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
Message-Id: <20261218-mt2824-clk-v4-4-e0b6d7f79c2f@bootlin.com>
References: <20261218-mt2824-clk-v4-0-e0b6d7f79c2f@bootlin.com>
In-Reply-To: <20261218-mt2824-clk-v4-0-e0b6d7f79c2f@bootlin.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>, 
 Lee Jones <lee@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Add the CFG gate provider for the MT2824. The gates are part of the CFG
system controller and are driven by the DEVPWDN0 register. The provider
consumes the PLL pclk/2 and pclk/4 clocks, looked up by their DT clock
names, and exposes the peripheral gates.

The gates are active-high disable, with one bit per gate
in a single 32-bit register. Use the common gate clock helper
devm_clk_hw_register_gate_parent_data() with a spinlock to protect
the read-modify-write of the register.

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 drivers/clk/metanoia/Kconfig           |  10 +++
 drivers/clk/metanoia/Makefile          |   1 +
 drivers/clk/metanoia/clk-mt2824-gate.c | 137 +++++++++++++++++++++++++++++++++
 3 files changed, 148 insertions(+)

diff --git a/drivers/clk/metanoia/Kconfig b/drivers/clk/metanoia/Kconfig
index 9f94e5f92203..1669f34dd7c1 100644
--- a/drivers/clk/metanoia/Kconfig
+++ b/drivers/clk/metanoia/Kconfig
@@ -10,3 +10,13 @@ config CLK_MT2824_PLL
 	  MT2824 SoC. It provides the platform clocks derived from the
 	  external reference and reports their rates from the hardware
 	  configuration programmed by the boot firmware.
+
+config CLK_MT2824_GATE
+	tristate "Metanoia MT2824 CFG clock gates"
+	depends on CLK_MT2824_PLL || COMPILE_TEST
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
index 000000000000..b4ec7844a5a5
--- /dev/null
+++ b/drivers/clk/metanoia/clk-mt2824-gate.c
@@ -0,0 +1,137 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Metanoia MT2824 CFG clock gate driver
+ *
+ * Copyright (C) 2026 Metanoia Communications Inc.
+ */
+
+#include <linux/array_size.h>
+#include <linux/clk-provider.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/overflow.h>
+#include <linux/platform_device.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+
+#include <dt-bindings/clock/metanoia,mt2824-cfg-clk.h>
+
+struct mt2824_gate_priv {
+	spinlock_t lock; /* protects the shared gate register */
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
+/* CFG registers */
+#define MT2824_CFG_DEVPWDN0		0x404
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
+static int mt2824_gate_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct clk_hw_onecell_data *data;
+	struct mt2824_gate_priv *priv;
+	void __iomem *base;
+	unsigned int i;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	data = devm_kzalloc(dev, struct_size(data, hws, ARRAY_SIZE(mt2824_gates)),
+			    GFP_KERNEL);
+	if (!data)
+		return -ENOMEM;
+
+	data->num = ARRAY_SIZE(mt2824_gates);
+	spin_lock_init(&priv->lock);
+
+	for (i = 0; i < ARRAY_SIZE(mt2824_gates); i++) {
+		const struct mt2824_gate_data *gate = &mt2824_gates[i];
+		const struct clk_parent_data parent_data = {
+			.fw_name = gate->parent,
+		};
+		struct clk_hw *hw;
+
+		hw = devm_clk_hw_register_gate_parent_data(dev, gate->name,
+							   &parent_data,
+							   gate->flags,
+							   base + MT2824_CFG_DEVPWDN0,
+							   gate->bit,
+							   CLK_GATE_SET_TO_DISABLE,
+							   &priv->lock);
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
+	{ .compatible = "metanoia,mt2824-cfg" },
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


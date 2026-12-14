Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262761;
	b=DQ/BNv7mOdw5fEf/t5H4n8MJfPhcJQdqONxSROTlVO9xCvXHM7XQeM8erua/kBLVj/Yf
	 yRe+lRNzun4I0pbv26wkM9xjniRC1kxfjP6IlIZBrCyWiwQIrAUA/L8KdiX4Du7HkrHuo
	 8TWYHAefGT0n88dMKJG9oLxvU+ZQQH/BAspuTVQ9IVloirJItDWXQ+fSPrdTXtB4cK6u6
	 B5UvFkukZzIH+0NNJYQJz3pBa90HrWhbqUZb8ClH9BkfBAS1A7PjCPOOsrXHAk/+WQ5nq
	 8wzsS6bU9dATU0gRILtOso3jtHJrQ5nzUDeUI4qW18kXeGxGCuozyWBjRmHkJsiB2RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262761;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=bai6xgK+tYcAw4UmuclKf87PyMO3zP8BLAP2GZsaJc4=;
	b=4jXDyYjTdoKVLydq8hZizcL9GCm2N5ZgiEKfCMkO7Y/h8TKLtWVluIIoSRdHujwgHLTM
	 o4AkGD8JxddU3Ek6UebnW0+gHHF4bW+kXDCc+9eHpjF3+SaRQXA/w8XekBkW2c5pS+7hz
	 Vv3gY1P6duUd4xrNLbLkkZgaVUxstVS45Eb/El0iJ8MAmOCn6nbCtnqsUg76VU3u7IiRg
	 pBy/cdN4eSAbl2RfcyctUyGVarzE34XFn7u8HQ+HKA0I7bzFD/bcDw5HCbpj6LcrmImW1
	 dhC7VRs7Q5SM8l3P4s23gGfWvhaeEFgc6ezMVF3YvjCYG29Jo3iFZ8/T4pOSQ+vpGHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jnO2CHHF;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E13606A687;
	Mon, 14 Dec 2026 15:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E13606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jnO2CHHF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 29EB94E419BD;
	Mon, 14 Dec 2026 15:39:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EBAC060223;
	Mon, 14 Dec 2026 15:39:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A01B8103C1B8B;
	Mon, 14 Dec 2026 16:39:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797262757; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=bai6xgK+tYcAw4UmuclKf87PyMO3zP8BLAP2GZsaJc4=;
	b=jnO2CHHFxcV/vuINgqZTL7nNXAzj7r+L7cN4K6SB4URefyv6q32Yfwhh8VFLybIimTmhbl
	ESwiPl6wc1f8yvUs4p5HK892Iz6yoS4Z0oOt066TVvR8tthHxICXbJ/94PdEHzz9SfjaMi
	0Uc/PzElE2eKQqbbIi72fYGf42BLdGRU56o8s4IwoP1EZLobjHhGCRlgOlRgO9cVuYOYq2
	y1DfNBcNNnP7eoYhrmRMWKHwTsErFtYCk2jjh5obx0rzdgpCIYnSyUoyGXWf8gO8M4Gwx0
	lpeEgXhoQFVInQCrvWoWf5VToaigDfMgQ8qKHFzV1OFvqc5ngpB1Ubn1lVSWAA==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Mon, 14 Dec 2026 16:38:50 +0100
Subject: [PATCH v2 3/4] clk: metanoia: add MT2824 PLL driver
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
Message-Id: <20261214-mt2824-clk-v2-3-ef58d51270ff@bootlin.com>
References: <20261214-mt2824-clk-v2-0-ef58d51270ff@bootlin.com>
In-Reply-To: <20261214-mt2824-clk-v2-0-ef58d51270ff@bootlin.com>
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

Add the PLL clock provider for the MT2824. The output rates are computed
from the parent reference and the current register values: RSCTL provides
the reference divider, output enables, and bypass; ST1 reports the actual
FBDIV and post-divider values; CR1/CR2 provide the DSM fractional-divider
setting.

The PLL has one feedback multiplier and one reference divider. After a
fixed divide-by-4, each used output has two cascaded post-dividers:
- OUT2 provides the platform clock pclk, and the fixed pclk/2 and pclk/4
  dividers.
- OUT3 provides the pll-out3 clock.
OUT1 and its post-dividers are unused.

Disabled outputs report 0, and bypassed outputs report the parent rate.
The pclk, pclk/2, and pclk/4 clocks are critical because they feed the
CPU and platform buses. The PLL is configured by the boot firmware and
the driver only reads the rates. It does not implement .set_rate().

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 drivers/clk/Kconfig                   |   1 +
 drivers/clk/Makefile                  |   1 +
 drivers/clk/metanoia/Kconfig          |  12 ++
 drivers/clk/metanoia/Makefile         |   2 +
 drivers/clk/metanoia/clk-mt2824-pll.c | 209 ++++++++++++++++++++++++++++++++++
 5 files changed, 225 insertions(+)

diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
index 37a8e35d4178..a9f867879aed 100644
--- a/drivers/clk/Kconfig
+++ b/drivers/clk/Kconfig
@@ -523,6 +523,7 @@ source "drivers/clk/imx/Kconfig"
 source "drivers/clk/ingenic/Kconfig"
 source "drivers/clk/keystone/Kconfig"
 source "drivers/clk/mediatek/Kconfig"
+source "drivers/clk/metanoia/Kconfig"
 source "drivers/clk/mmp/Kconfig"
 source "drivers/clk/meson/Kconfig"
 source "drivers/clk/mstar/Kconfig"
diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
index 52d138d4ffc8..c42ca55035cc 100644
--- a/drivers/clk/Makefile
+++ b/drivers/clk/Makefile
@@ -142,6 +142,7 @@ obj-y					+= imx/
 obj-y					+= ingenic/
 obj-y					+= keystone/
 obj-y					+= mediatek/
+obj-y					+= metanoia/
 obj-$(CONFIG_ARCH_MESON)		+= meson/
 obj-y					+= microchip/
 ifeq ($(CONFIG_COMMON_CLK), y)
diff --git a/drivers/clk/metanoia/Kconfig b/drivers/clk/metanoia/Kconfig
new file mode 100644
index 000000000000..9f94e5f92203
--- /dev/null
+++ b/drivers/clk/metanoia/Kconfig
@@ -0,0 +1,12 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config CLK_MT2824_PLL
+	tristate "Metanoia MT2824 PLL clock support"
+	depends on COMMON_CLK
+	depends on ARCH_METANOIA || COMPILE_TEST
+	default ARCH_METANOIA
+	help
+	  This driver supports the PLL clock controller on the Metanoia
+	  MT2824 SoC. It provides the platform clocks derived from the
+	  external reference and reports their rates from the hardware
+	  configuration programmed by the boot firmware.
diff --git a/drivers/clk/metanoia/Makefile b/drivers/clk/metanoia/Makefile
new file mode 100644
index 000000000000..40df5bc0d7ed
--- /dev/null
+++ b/drivers/clk/metanoia/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_CLK_MT2824_PLL)	+= clk-mt2824-pll.o
diff --git a/drivers/clk/metanoia/clk-mt2824-pll.c b/drivers/clk/metanoia/clk-mt2824-pll.c
new file mode 100644
index 000000000000..108216babbb7
--- /dev/null
+++ b/drivers/clk/metanoia/clk-mt2824-pll.c
@@ -0,0 +1,209 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Metanoia MT2824 PLL clock driver
+ *
+ * Copyright (C) 2026 Metanoia Communications Inc.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/clk-provider.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/math64.h>
+#include <linux/platform_device.h>
+
+#include <dt-bindings/clock/metanoia,mt2824-pll.h>
+
+/* PLL registers */
+#define MT2824_PLL_RSCTL	0x00
+#define MT2824_PLL_ST0		0x04
+#define MT2824_PLL_ST1		0x08
+#define MT2824_PLL_CR0		0x0c
+#define MT2824_PLL_CR1		0x10
+#define MT2824_PLL_CR2		0x14
+
+/* PLL register fields */
+#define MT2824_PLL_REFDIV_MASK		GENMASK(17, 12)
+#define MT2824_PLL_FOUTEN_MASK		GENMASK(11, 8)
+#define MT2824_PLL_FBDIV_MON_MASK	GENMASK(11, 0)
+#define MT2824_PLL_POSTDIV2A_MASK	GENMASK(20, 18)
+#define MT2824_PLL_POSTDIV2B_MASK	GENMASK(23, 21)
+#define MT2824_PLL_POSTDIV3A_MASK	GENMASK(26, 24)
+#define MT2824_PLL_POSTDIV3B_MASK	GENMASK(29, 27)
+
+#define MT2824_PLL_DSMEN		BIT(1)
+#define MT2824_PLL_FRAC_MASK		GENMASK(31, 8)
+
+#define MT2824_PLL_LOCK			BIT(0)
+#define MT2824_PLL_FOUT2_EN		BIT(2)
+#define MT2824_PLL_FOUT3_EN		BIT(3)
+
+#define MT2824_PLL_NR_CLKS		(MT2824_PLL_OUT3 + 1)
+
+struct mt2824_pll {
+	struct clk_hw hw;
+	void __iomem *base;
+	u8 out;
+};
+
+#define to_mt2824_pll(_hw)	container_of(_hw, struct mt2824_pll, hw)
+
+static unsigned long mt2824_pll_recalc_rate(struct clk_hw *hw,
+					    unsigned long parent_rate)
+{
+	struct mt2824_pll *pll = to_mt2824_pll(hw);
+	u32 rsctl, st1, cr1, cr2;
+	u32 refdiv, fbdiv, postdiv_a, postdiv_b, fouten;
+	u64 fvco;
+
+	if (!parent_rate)
+		return 0;
+
+	rsctl = readl(pll->base + MT2824_PLL_RSCTL);
+	fouten = FIELD_GET(MT2824_PLL_FOUTEN_MASK, rsctl);
+	if (pll->out == 2 && !(fouten & MT2824_PLL_FOUT2_EN))
+		return 0;
+	if (pll->out == 3 && !(fouten & MT2824_PLL_FOUT3_EN))
+		return 0;
+
+	/* BYPASS[n] drives the undivided reference clock to FOUTn. */
+	if (rsctl & BIT(4 + pll->out))
+		return parent_rate;
+
+	st1 = readl(pll->base + MT2824_PLL_ST1);
+	cr1 = readl(pll->base + MT2824_PLL_CR1);
+	cr2 = readl(pll->base + MT2824_PLL_CR2);
+
+	refdiv = FIELD_GET(MT2824_PLL_REFDIV_MASK, rsctl);
+	if (!refdiv)
+		refdiv = 1;
+
+	fbdiv = FIELD_GET(MT2824_PLL_FBDIV_MON_MASK, st1);
+	if (!fbdiv)
+		return 0;
+
+	fvco = div_u64((u64)parent_rate * fbdiv, refdiv);
+
+	if (FIELD_GET(MT2824_PLL_DSMEN, cr1)) {
+		u32 frac = FIELD_GET(MT2824_PLL_FRAC_MASK, cr2);
+
+		fvco += div_u64((u64)parent_rate * frac, refdiv << 24);
+	}
+
+	if (pll->out == 2) {
+		postdiv_a = FIELD_GET(MT2824_PLL_POSTDIV2A_MASK, st1);
+		postdiv_b = FIELD_GET(MT2824_PLL_POSTDIV2B_MASK, st1);
+	} else {
+		postdiv_a = FIELD_GET(MT2824_PLL_POSTDIV3A_MASK, st1);
+		postdiv_b = FIELD_GET(MT2824_PLL_POSTDIV3B_MASK, st1);
+	}
+
+	fvco = div_u64(fvco, 4);
+	fvco = div_u64(fvco, postdiv_a + 1);
+	fvco = div_u64(fvco, postdiv_b + 1);
+
+	return fvco;
+}
+
+static const struct clk_ops mt2824_pll_ops = {
+	.recalc_rate = mt2824_pll_recalc_rate,
+};
+
+static struct clk_hw *mt2824_pll_register(struct device *dev, const char *name,
+					  void __iomem *base, u8 out,
+					  unsigned long flags)
+{
+	const struct clk_parent_data parent_data = { .index = 0 };
+	struct clk_init_data init = { };
+	struct mt2824_pll *pll;
+	int ret;
+
+	pll = devm_kzalloc(dev, sizeof(*pll), GFP_KERNEL);
+	if (!pll)
+		return ERR_PTR(-ENOMEM);
+
+	init.name = name;
+	init.ops = &mt2824_pll_ops;
+	init.parent_data = &parent_data;
+	init.num_parents = 1;
+	init.flags = flags;
+
+	pll->hw.init = &init;
+	pll->base = base;
+	pll->out = out;
+
+	ret = devm_clk_hw_register(dev, &pll->hw);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return &pll->hw;
+}
+
+static int mt2824_pll_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct clk_hw_onecell_data *data;
+	struct clk_hw *pclk_hw, *out3_hw, *div2_hw, *div4_hw;
+	void __iomem *base;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	data = devm_kzalloc(dev, struct_size(data, hws, MT2824_PLL_NR_CLKS),
+			    GFP_KERNEL);
+	if (!data)
+		return -ENOMEM;
+
+	data->num = MT2824_PLL_NR_CLKS;
+
+	pclk_hw = mt2824_pll_register(dev, "pclk", base, 2, CLK_IS_CRITICAL);
+	if (IS_ERR(pclk_hw))
+		return PTR_ERR(pclk_hw);
+	data->hws[MT2824_PLL_PCLK] = pclk_hw;
+
+	out3_hw = mt2824_pll_register(dev, "pll-out3", base, 3, 0);
+	if (IS_ERR(out3_hw))
+		return PTR_ERR(out3_hw);
+	data->hws[MT2824_PLL_OUT3] = out3_hw;
+
+	div2_hw = devm_clk_hw_register_fixed_factor_parent_hw(dev, "pclk-div2",
+							      pclk_hw,
+							      CLK_IS_CRITICAL,
+							      1, 2);
+	if (IS_ERR(div2_hw))
+		return PTR_ERR(div2_hw);
+	data->hws[MT2824_PLL_PCLK_DIV2] = div2_hw;
+
+	div4_hw = devm_clk_hw_register_fixed_factor_parent_hw(dev, "pclk-div4",
+							      pclk_hw,
+							      CLK_IS_CRITICAL,
+							      1, 4);
+	if (IS_ERR(div4_hw))
+		return PTR_ERR(div4_hw);
+	data->hws[MT2824_PLL_PCLK_DIV4] = div4_hw;
+
+	if (!(readl(base + MT2824_PLL_ST0) & MT2824_PLL_LOCK))
+		dev_warn(dev, "PLL is not locked\n");
+
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, data);
+}
+
+static const struct of_device_id mt2824_pll_of_match[] = {
+	{ .compatible = "metanoia,mt2824-pll" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, mt2824_pll_of_match);
+
+static struct platform_driver mt2824_pll_driver = {
+	.probe = mt2824_pll_probe,
+	.driver = {
+		.name = "clk-mt2824-pll",
+		.of_match_table = mt2824_pll_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+module_platform_driver(mt2824_pll_driver);
+
+MODULE_DESCRIPTION("Metanoia MT2824 PLL clock driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


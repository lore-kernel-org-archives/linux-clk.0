Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003223;
	b=L22Sk+f5YTBaFW6SANU/8UWtO/x3OMoHNioHbB1MWg0mgVqBTkFc3rSsYpgKaw7nLSJ6
	 x9fiO6g264wkANI3QVQYo+LTJbILRCbBMdrfF5eMI76Q/xCaQVKz/pc0W6NAJIc4xks2G
	 9Wi7PmdnvcXu0DMwgI4MX6mmO3FXM8NMBpPWOWf6KGALjAGe3HAAH1rWL7ATje3vqrZ6c
	 8eMzON7DqUtuao26oO11Wjjez+syU68oN92A1q/2cjTZ5nto9SZ6yGK1bNGjsy5GFOfcm
	 BOSBOtptdb2KyiymJ4fM8Qohc1M3he1AhYN8KOiLi8AS7gCF5YwCdCFbkcAwuDwg0Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GquW/WZ2gK4OeKuVDao9KY4vIntPldz/eg5kmZruVc8=;
	b=mANNCpFi7Vq1V0hQ60+fqh81lnm5RNQFeY6YzjFJaRyrzpkEYcsdAP6kbICmQtcxZ4nm
	 gRemsLIf2mxIewCebd8UotMUFzsXCRP40XYE2ZFcWcvuhlc6f5YDb/tlBvNGIRp+qvsdD
	 gfau9JfYwSTvhIm5jTPD/mQSg5mRixPgjXD6N3UNHLJFSpx21zbdOarp4KY/C2t80FsMl
	 Fq3C4X+JZLdG8DP0q8GYcbcxYg8bY6DZZ1V5It3JF/6kSPLBvPiOWeoCi/x0Vso++94o2
	 PWcZJfUsb/jHzIfWkOHhM9s2SgJ+NWEpyj3Slz0/WDIu0v9OotMCvq/9H+zhxffBRzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6sxtt4o;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C857606A339
	for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 15:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C857606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6sxtt4o
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso8012305e9.1
        for <linux-clk@vger.kernel.org>; Fri, 11 Dec 2026 07:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797003221; x=1797608021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GquW/WZ2gK4OeKuVDao9KY4vIntPldz/eg5kmZruVc8=;
        b=z6sxtt4oiaN8owcEhG0K3TPr2REFuGhjFrZkQIcI4KZhhRh9kQS3zWSnTZwc17lS08
         8KrFDuMAkZXggOO7TAi8qB6d/WvW8aWEg++E0//52FtUgMHQZc5Zb6VO3otZk3OY4gMg
         fnFtzIKkS1Hh2Jj4pmAmjb6ntCXshZBDm9+WjrS5Sh1Uvi+aUOZ4oJcPqZmr9yjWTCgQ
         klCOc2Z/pX2YhB0hsbYDP9EKKqFL5116xzGsHAubU901fbK24PLjZe5glEpkJEvd7hlm
         1M19MG/6VCunDi4mJxnNPqQ8rZ3zDT/lVXnvRonWtAfcT6WIDP3D1ehXswbAPWkJ7yvW
         64Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003221; x=1797608021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GquW/WZ2gK4OeKuVDao9KY4vIntPldz/eg5kmZruVc8=;
        b=Qi6BqxZr+3F2VPoYASxgpb+fjxvk32yxWF/nsMp+VD2f//gsX/jq2qv5q1IW5qaD7s
         5pwo3Fttd5sokRsdflQCrMWjY1wLwfS+xOWIwKBFwWjmsK34y3ahnmj34YPSgk40BtK2
         ZV9+P2IGU0e2XAYTiBW8+dwk/S7qYmN3KeIVC3dUCrgBBqPSfLgWHucNQLnCcqS4jSCR
         KJ3v1zuT8bCIMXUUBV8Q7nyYzxTgEAjTC7ERZwCvI+vKpVt/2aWaP0LLCoVWf7RH8ON0
         scb0UQCbPX5we8B1xdeYrBzAimPTz9kaY37KX76yNrB2oqfl1aij3lqQsJhaKupBr9CS
         +2Kw==
X-Forwarded-Encrypted: i=1; AL+hErEzXvJF4mvOHvXMvrXUxeZEp0Pvn3xSI86W5Zzy3p1INa9fPMa2e5+LfxcijI+9zEomX9ee65f/n3I=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fvUsIoAZ8gcCyWxQ7wZ9oqsXcA5Dy10LA8qwv6ccPuIlz9TiA
	sytUAyyN2054jHwJVwA7E/W5xayotfGsdjLlK8eAuqvE94vySgShgCj+
X-Gm-Gg: AZFdTZdNXY7NEqAbFZzLkYFgESbLYSV1FE0mYu1OkGY5tOQb04cp9JVD6JTtzq16fn/
	P6Dbl6qB9x3WKOnexlf+3XWorQvqQjdWeYxP29iOeEdjiprkOI99HZ8GY3HYPPQ5uDJcuhFpFrq
	apv39KCTS4stLXxIo04ROK67yITmaqR/Vn0IxHzkNd216ZYphdEfPLKtrpTyBADI5x8h2iehcqt
	X7WKIjVvzLeVzmDa39i8EYD8q9yw2f/exKox8oTo6oCeW3azwZldogS1MeBIh9BO/9NJCiu/4VN
	1GKSf0ACAH9NO5a7LFaWRIZSaB0YtsYVXakEwK5ywoJADpV89Ea8NEKVo4tJUR73Gqaf0AMSgsX
	xtfjy8+r4J13t60aRA7CC3BQVQYjnKB+6/WJsK73JLN8HsKY1Kd3lhki+a2W728URwdN2iblD4+
	1MDlxI8y0+6Efp7lHTPYInmPiWanG5dAS5g9zFjeQ4TeDs6NKAz2TFB6ihNLPyD30lbnnYp46Fv
	1RNLxOIAvERkswanKWhmU7cOmGv0wmt+x455xr2MVBCh4wIe4bDA7GCuHyaMG6cr1Rezs92Qa8J
	bh+Q4N2cc0RSySPqV8FsUH7QvwmnNojIloHE/aU5BM2JUKcom+r7
X-Received: by 2002:a05:600c:6215:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bc27b66898mr67307305e9.18.1797003220743;
        Fri, 11 Dec 2026 07:33:40 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6613466f8f.49.2026.12.11.07.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:33:40 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 2/2] clk: mstar: Add SigmaStar SSD20xD CLKGEN driver
Date: Fri, 11 Dec 2026 16:33:36 +0100
Message-ID: <20261211153336.1657776-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211153336.1657776-1-angelo.compagnucci@gmail.com>
References: <20261211153336.1657776-1-angelo.compagnucci@gmail.com>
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

Add a driver for the clock generator (CLKGEN) of the SigmaStar SSD201
and SSD202D. The register layout comes from the SigmaStar vendor kernel.

- Each clock is a gate and a mux in a 16-bit register. Register it as a
  composite of the generic mux and gate.
- The gate bit is set to stop the clock.
- Some mux inputs are MPLL outputs divided by a fixed factor inside the
  block. Register them as fixed factor clocks.
- Two or three clocks share each register, so one lock covers all of
  them.

The CPU, bus and memory clocks of the block are not registered. The
boot loader sets them up, and gating them would hang the SoC.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/clk/mstar/Kconfig              |   8 ++
 drivers/clk/mstar/Makefile             |   1 +
 drivers/clk/mstar/clk-ssd20xd-clkgen.c | 192 +++++++++++++++++++++++++
 3 files changed, 201 insertions(+)
 create mode 100644 drivers/clk/mstar/clk-ssd20xd-clkgen.c

diff --git a/drivers/clk/mstar/Kconfig b/drivers/clk/mstar/Kconfig
index b9bcb5e028141..b9e9194263559 100644
--- a/drivers/clk/mstar/Kconfig
+++ b/drivers/clk/mstar/Kconfig
@@ -14,3 +14,11 @@ config MSTAR_MSC313_MPLL
 	help
 	  Support for the MPLL PLL and dividers block present on
 	  MStar/Sigmastar SoCs.
+
+config SSTAR_SSD20XD_CLKGEN
+	bool "SigmaStar SSD20xD CLKGEN driver"
+	depends on ARCH_MSTARV7 || COMPILE_TEST
+	default ARCH_MSTARV7
+	help
+	  Support for the clock generator of the SigmaStar SSD201 and
+	  SSD202D. It makes the clocks of most peripherals.
diff --git a/drivers/clk/mstar/Makefile b/drivers/clk/mstar/Makefile
index 17d97eedcd366..2e501edc24798 100644
--- a/drivers/clk/mstar/Makefile
+++ b/drivers/clk/mstar/Makefile
@@ -5,3 +5,4 @@
 
 obj-$(CONFIG_MSTAR_MSC313_CPUPLL) += clk-msc313-cpupll.o
 obj-$(CONFIG_MSTAR_MSC313_MPLL) += clk-msc313-mpll.o
+obj-$(CONFIG_SSTAR_SSD20XD_CLKGEN) += clk-ssd20xd-clkgen.o
diff --git a/drivers/clk/mstar/clk-ssd20xd-clkgen.c b/drivers/clk/mstar/clk-ssd20xd-clkgen.c
new file mode 100644
index 0000000000000..d857861601c40
--- /dev/null
+++ b/drivers/clk/mstar/clk-ssd20xd-clkgen.c
@@ -0,0 +1,192 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SigmaStar SSD20xD clock generator (CLKGEN)
+ *
+ * Each clock is a gate and a mux in a 16-bit register. The mux selects
+ * one of the MPLL outputs or the 12 MHz reference, some of them divided
+ * by a fixed factor inside the block.
+ *
+ * Copyright (C) 2026 Angelo Compagnucci <angelo.compagnucci@gmail.com>
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/clk-provider.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/mod_devicetable.h>
+#include <linux/overflow.h>
+#include <linux/platform_device.h>
+#include <linux/spinlock.h>
+
+#include <dt-bindings/clock/sstar,ssd20xd-clkgen.h>
+
+/* Input clocks, in the order of the binding */
+enum {
+	IN_XTAL,
+	IN_MPLL_432,
+	IN_MPLL_288,
+	IN_MPLL_216,
+	IN_MPLL_172,
+	IN_MPLL_144,
+	IN_MPLL_123,
+	IN_MPLL_86,
+};
+
+/* Fixed dividers of the block */
+enum {
+	DIV_MPLL_288_2,
+	DIV_MPLL_288_4,
+	DIV_MPLL_216_2,
+	DIV_MPLL_216_4,
+	DIV_NUM
+};
+
+struct ssd20xd_div {
+	const char *name;
+	u8 parent;
+	u8 div;
+};
+
+static const struct ssd20xd_div ssd20xd_divs[DIV_NUM] = {
+	[DIV_MPLL_288_2] = { "mpll_288_div2", IN_MPLL_288, 2 },
+	[DIV_MPLL_288_4] = { "mpll_288_div4", IN_MPLL_288, 4 },
+	[DIV_MPLL_216_2] = { "mpll_216_div2", IN_MPLL_216, 2 },
+	[DIV_MPLL_216_4] = { "mpll_216_div4", IN_MPLL_216, 4 },
+};
+
+/* A mux parent: an input clock or a fixed divider */
+#define P_IN(n)		(n)
+#define P_DIV(n)	(0x80 | (n))
+#define P_IS_DIV(p)	((p) & 0x80)
+#define P_IDX(p)	((p) & 0x7f)
+
+#define SSD20XD_MAX_PARENTS	4
+
+struct ssd20xd_clk {
+	const char *name;
+	u16 reg;
+	u8 gate_bit;
+	u8 mux_shift;
+	u8 mux_width;
+	u8 num_parents;
+	/* in mux value order; the values after the last parent are unused */
+	u8 parents[SSD20XD_MAX_PARENTS];
+};
+
+#define SSD20XD_CLK(_id, _name, _reg, _gate, _shift, _width, _parents)	\
+	[_id] = {							\
+		.name = _name,						\
+		.reg = _reg,						\
+		.gate_bit = _gate,					\
+		.mux_shift = _shift,					\
+		.mux_width = _width,					\
+		.num_parents = sizeof((const u8[])_parents),		\
+		.parents = _parents,					\
+	}
+
+#define UART_PARENTS	{ P_IN(IN_MPLL_172), P_DIV(DIV_MPLL_288_2), P_IN(IN_XTAL) }
+#define MSPI_PARENTS	{ P_DIV(DIV_MPLL_216_2), P_DIV(DIV_MPLL_216_4), P_IN(IN_XTAL), \
+			  P_DIV(DIV_MPLL_288_2) }
+#define MIIC_PARENTS	{ P_DIV(DIV_MPLL_288_4), P_DIV(DIV_MPLL_216_4), P_IN(IN_XTAL) }
+#define EMAC_AHB_PARENTS { P_DIV(DIV_MPLL_288_2), P_IN(IN_MPLL_123), P_IN(IN_MPLL_86) }
+
+static const struct ssd20xd_clk ssd20xd_clks[] = {
+	SSD20XD_CLK(SSD20XD_CLK_UART0, "uart0", 0xc4, 0, 2, 2, UART_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_UART1, "uart1", 0xc4, 8, 10, 2, UART_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_UART2, "uart2", 0xc4, 12, 14, 2, UART_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_FUART, "fuart", 0xd0, 0, 2, 2, UART_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_MSPI0, "mspi0", 0xcc, 0, 2, 2, MSPI_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_MSPI1, "mspi1", 0xcc, 8, 10, 2, MSPI_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_MIIC0, "miic0", 0xdc, 0, 2, 2, MIIC_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_MIIC1, "miic1", 0xdc, 8, 10, 2, MIIC_PARENTS),
+	SSD20XD_CLK(SSD20XD_CLK_EMAC_AHB, "emac_ahb", 0x108, 0, 2, 2, EMAC_AHB_PARENTS),
+};
+
+/* Several clocks share one register */
+static DEFINE_SPINLOCK(ssd20xd_clkgen_lock);
+
+static int ssd20xd_clkgen_probe(struct platform_device *pdev)
+{
+	struct clk_hw *div_hws[DIV_NUM];
+	struct clk_hw_onecell_data *data;
+	struct device *dev = &pdev->dev;
+	void __iomem *base;
+	unsigned int i, j;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	for (i = 0; i < DIV_NUM; i++) {
+		const struct ssd20xd_div *d = &ssd20xd_divs[i];
+
+		div_hws[i] = devm_clk_hw_register_fixed_factor_index(dev, d->name, d->parent,
+								     0, 1, d->div);
+		if (IS_ERR(div_hws[i]))
+			return PTR_ERR(div_hws[i]);
+	}
+
+	data = devm_kzalloc(dev, struct_size(data, hws, ARRAY_SIZE(ssd20xd_clks)), GFP_KERNEL);
+	if (!data)
+		return -ENOMEM;
+	data->num = ARRAY_SIZE(ssd20xd_clks);
+
+	for (i = 0; i < ARRAY_SIZE(ssd20xd_clks); i++) {
+		const struct ssd20xd_clk *c = &ssd20xd_clks[i];
+		struct clk_parent_data pdata[SSD20XD_MAX_PARENTS] = {};
+		struct clk_gate *gate;
+		struct clk_mux *mux;
+		struct clk_hw *hw;
+
+		mux = devm_kzalloc(dev, sizeof(*mux), GFP_KERNEL);
+		gate = devm_kzalloc(dev, sizeof(*gate), GFP_KERNEL);
+		if (!mux || !gate)
+			return -ENOMEM;
+
+		for (j = 0; j < c->num_parents; j++) {
+			u8 p = c->parents[j];
+
+			if (P_IS_DIV(p))
+				pdata[j].hw = div_hws[P_IDX(p)];
+			else
+				pdata[j].index = P_IDX(p);
+		}
+
+		mux->reg = base + c->reg;
+		mux->shift = c->mux_shift;
+		mux->mask = GENMASK(c->mux_width - 1, 0);
+		mux->lock = &ssd20xd_clkgen_lock;
+
+		gate->reg = base + c->reg;
+		gate->bit_idx = c->gate_bit;
+		gate->flags = CLK_GATE_SET_TO_DISABLE;
+		gate->lock = &ssd20xd_clkgen_lock;
+
+		hw = devm_clk_hw_register_composite_pdata(dev, c->name, pdata, c->num_parents,
+							  &mux->hw, &clk_mux_ops, NULL, NULL,
+							  &gate->hw, &clk_gate_ops, 0);
+		if (IS_ERR(hw))
+			return dev_err_probe(dev, PTR_ERR(hw), "failed to register %s\n",
+					     c->name);
+		data->hws[i] = hw;
+	}
+
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, data);
+}
+
+static const struct of_device_id ssd20xd_clkgen_of_match[] = {
+	{ .compatible = "sstar,ssd20xd-clkgen" },
+	{ }
+};
+
+static struct platform_driver ssd20xd_clkgen_driver = {
+	.driver = {
+		.name = "ssd20xd-clkgen",
+		.of_match_table = ssd20xd_clkgen_of_match,
+		.suppress_bind_attrs = true,
+	},
+	.probe = ssd20xd_clkgen_probe,
+};
+builtin_platform_driver(ssd20xd_clkgen_driver);
-- 
2.53.0


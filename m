Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822412;
	b=mgnR6wcE2hRVaZht28luNSljitjWBckrJtHtovxMrbfc/pnf3vYSU/mOgZ0yYhPhbR1H
	 NL7zfEb//KoXQcEczkDjMWdnVybkY96a7NLzAM0jcqP/eRihy6Qj6e3guIbkak/ejGjKn
	 lWqCrj10yg3zIhrCnlpFPNhw81R9LYobMwW3BN/NROqYln3B59POl9MHdylBfamA+MdKO
	 iJ+q/x7nhjgLhVONd9CxnHNe9+Q736JNKknwa1erUYfUr1KQy6/eCwHa4SA97mPjbSwt+
	 K0WeSLZDLC3u2bmODJ3nGbjvpL0oGVSGPMdSPh0RVwotdnLgycGg7N+hJAxSBoF7VJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J5urFaCeTOE62AbhRXK7KhdSLf9LnAbq2pVaRtv4+BY=;
	b=LzZPkPXTh2mdCO4Ge/bY/oTHebI+dr45kBERS+srLQ/55+GaQujaMGmGYhxWgBCQnx91
	 c6y0t61t9FUieCc4mi91RkMuJOkbLbNuKFYTws9rUN/rCAHhcs/3VfC37btbhlCuhSpTa
	 RBpPsNZyJYcG/3GYbH8vZ76BFxS+xxij5Dbs8KwWQEBYZACiZhwdeUdiYjySZS6KEIH1+
	 8UXjkBC3Vc3FinTgLbJ2G50VhW/C/q6c039CJuTBf5nSLhBuNAGw9nSESB34lDwZDaPFh
	 5zdUaCxz4Ao9aMuxTyRmVBWq9HeZGJdv1zpOfmccdjpZ0Nn/Q+xlfdKaFqWGjvN8Suw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=hTNWKcXB;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDCE606A681
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 13:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEDCE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=hTNWKcXB
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6d290b10a35so375316eaf.2
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 05:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796822411; x=1797427211; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J5urFaCeTOE62AbhRXK7KhdSLf9LnAbq2pVaRtv4+BY=;
        b=hTNWKcXBGxZXT+qC6nTLuIHwq41806j/9J4HXSrBaXZ9xuRCcqtE6Sb5aU8VMtUg68
         ca52C3RBI/3SS6YUxxyGOZXBX9mdgauUFhDHeBcwp74Rx7ea5oh8DoJbn0VcSmj3Pfz8
         XZG1PYy210IrqHSiPjtN3XnzGuLA24aXYlxFkkd348EhhJ2Fpggb0eosl0xAC0d+WXOD
         J8CASVi4IiJWiVZdQtoJPnxid5joh7vSBnE2rDzl9DxMhIUDuoiKl49YMhXDBq+VOx5Z
         st37dEWx5rQzk3Oj/p7/YtY1jLAgpjgU9lgGRTS4W9LO9+dRbJwNnY3GI/T+WCE2mG0h
         Nj/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822411; x=1797427211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J5urFaCeTOE62AbhRXK7KhdSLf9LnAbq2pVaRtv4+BY=;
        b=2YRh/FNx2to29bWbgSdgpDLlV/xF8DLzRxuVckwuLuMSynZUA7otix868h/dSV6GKC
         oE/hnxdKoFgl/qqNeN6yR25U8TlONKKNnJEx7Rt4aN9rtWDM15/SA5DY7LxIAMeraehV
         wGFzNEBF8cEHcgS2c5Y96IcqOdFNdNzfWWNReQ1JuTZOO/LJiIVJa2nFoYOrg+uTKlQO
         0eENjx1msMV1E2HwEWtBQbASrC4zBE0+yBVxCDNWZih38oONy6H3dYNL4JhgZjY+fx3h
         i4u4P1c36CleGWRpE7hPLhBZwIVSvsf/HlLIy3h3OED31VsX8WUC9bjKtXlI4DdsA6f9
         BtCg==
X-Forwarded-Encrypted: i=1; AL+hErEWOTpHhn0i1AdAw/5wkDqxKuxdkaivw7S0hIrFnsLkzPevXDByRY7FJxY3TbeshnJT4RjGD49fXks=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d1kxnjsQL6PcLWgTCrH1OhaTnlLJfp5BY0Cb8LNz5So02PKbC
	gI2N1BbUWYtFjLJNmRftNHea7crR64Yy8H+rD+TNm0mCRW9N8zLCzt6GU0BCtBTo43A=
X-Gm-Gg: AZFdTZeTgM7QEH/3YQwNns+ssOrDnByK7p5eBEyasEMpXYoSEAcFVVNBN8kK9dds9rX
	bRtP6+rkrQ1fsr9y+BXLCKYM/KmYVHAU7cAd/cVRzLDr+6wEJjZQ8JlhNvrnEAodDgAetptC9lY
	k/7y4UzjqzHhbCQnVCctrh6iWPW5tpp/tYF7HgGJvIUnJuTCL9pPWdbF3jNvypIxppBfodrZ4NJ
	sUcxLLCXaB8u0YGeJkbBjslLARnEKvdRlCTTHUS+ib8ZBJlZdAiPDwSePWnvsVQPuqtgxUM8P7i
	2Igi4br5hMdTFD5PZQCp5mBIng5su2Q5KEqqZK8Ka4SiDvLMbuX9gts6WEMhiAzlxU5oEX6JlOv
	6ONFVIUprFS/1Cr8iRsOGx2XjtjKtMzDqHi2jrv0cWxBXN6NSJaYLJ1YEDQVsM5/jl5BNkPQwXb
	B+bRcNYPWwZqYXICxlpg4xz5QMaXwCJYRqjLVVTr/Myi0AHCMRuCuEWze7VJDmJU+oW33Pnef4w
	yTm7FVHRB/b9i09FFG/gRrszRkYzG5dunrdd5RU51FVq5T7SHdLshLC+y4srr7zRKL+4kWymt3q
	10zo0aj8/5ON8FlhJ+Q02fgllCoVBj8S997e
X-Received: by 2002:a05:6820:161e:b0:71b:3f6d:610e with SMTP id 006d021491bc7-71c299e2b93mr2000424eaf.33.1796822410512;
        Wed, 09 Dec 2026 05:20:10 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac90275sm2246345eaf.8.2026.12.09.05.20.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:20:10 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 3/4] clk: toshiba: introduce a TC9564 clock driver
Date: Wed,  9 Dec 2026 07:20:00 -0600
Message-ID: <20261209132001.1163105-4-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209132001.1163105-1-elder@riscstar.com>
References: <20261209132001.1163105-1-elder@riscstar.com>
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

Define a new platform driver that manages clocks implemented by the
Toshiba TC9564 SoC.  There are 21 gate clocks that can be enabled
and disabled, but currently only the clocks that are (or will soon be)
used are defined to be controllable.  The I2C and PCIE clocks marked
as CRITICAL to prevent their state from ever changing.

Two registers in an MMIO region manage the state of the clocks.  The
region is provided via a BAR on one of the PCI functions embedded in
the TC9564 SoC.

This driver creates an auxiliary device responsible for managing the
reset controller implemented within the SoC.  Definitions found in
<linux/soc/qcom/tc9563.h> specify the interface between this driver
and the reset auxiliary driver.

Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v6: - Added more comments explaining things.
    - Now call clk_get() on the oscillator to ensure it's registered
      by the time we need to use it.
    - Now verify the oscillator rate is 25 MHz.
    - Use standard of_clk_hw_onecell_get() when registering the clock
      hardware provider, which only publishes gate clocks.
    - Reordered a few things when creating the reset device to avoid
      use-after-free.
    - Made a few other minor code changes.

 MAINTAINERS              |   1 +
 drivers/clk/Kconfig      |  10 ++
 drivers/clk/Makefile     |   1 +
 drivers/clk/clk-tc9564.c | 341 +++++++++++++++++++++++++++++++++++++++
 drivers/misc/Kconfig     |   1 +
 5 files changed, 354 insertions(+)
 create mode 100644 drivers/clk/clk-tc9564.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 23f9afcb5fe7c..f6574caff6e43 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28883,6 +28883,7 @@ M:	Alex Elder <elder@kernel.org>
 M:	Daniel Thompson <danielt@kernel.org>
 S:	Maintained
 F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
+F:	drivers/clk/clk-tc9564.c
 F:	include/dt-bindings/clock/toshiba,tc9564.h
 
 TOSHIBA TC9564 PCI DRIVER
diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
index 97db129f184ec..da547851c7c2b 100644
--- a/drivers/clk/Kconfig
+++ b/drivers/clk/Kconfig
@@ -186,6 +186,16 @@ config COMMON_CLK_CDCE706
 	help
 	  This driver supports TI CDCE706 programmable 3-PLL clock synthesizer.
 
+config COMMON_CLK_TC9564
+	tristate "Toshiba TC9564 clock support"
+	select AUXILIARY_BUS
+	imply RESET_TC9564
+	help
+	  This enables support for the clock controller embedded in the
+	  Toshiba TC9564 SoC.  It is also required to support the embedded
+	  reset device, which is represented as an auxiliary device created
+	  by the clock controller driver.
+
 config COMMON_CLK_TPS68470
 	tristate "Clock Driver for TI TPS68470 PMIC"
 	depends on I2C
diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
index 99377a13ebc57..d67cfb6d623d3 100644
--- a/drivers/clk/Makefile
+++ b/drivers/clk/Makefile
@@ -111,6 +111,7 @@ obj-$(CONFIG_COMMON_CLK_SI570)		+= clk-si570.o
 obj-$(CONFIG_COMMON_CLK_SP7021)		+= clk-sp7021.o
 obj-$(CONFIG_COMMON_CLK_STM32F)		+= clk-stm32f4.o
 obj-$(CONFIG_COMMON_CLK_STM32H7)	+= clk-stm32h7.o
+obj-$(CONFIG_COMMON_CLK_TC9564)		+= clk-tc9564.o
 obj-$(CONFIG_COMMON_CLK_TPS68470)      += clk-tps68470.o
 obj-$(CONFIG_CLK_TWL6040)		+= clk-twl6040.o
 obj-$(CONFIG_CLK_TWL)			+= clk-twl.o
diff --git a/drivers/clk/clk-tc9564.c b/drivers/clk/clk-tc9564.c
new file mode 100644
index 0000000000000..b9c0bcb0d92ef
--- /dev/null
+++ b/drivers/clk/clk-tc9564.c
@@ -0,0 +1,341 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/*
+ * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/clk-provider.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/slab.h>
+#include <linux/soc/qcom/tc9563.h>
+
+#include <dt-bindings/clock/toshiba,tc9564.h>
+
+/*
+ * The Toshiba TC9564 is an SoC accessed by a host system through the
+ * upstream PCIe port on the PCIe switch it implements.  The chip includes
+ * an embedded PCIe endpoint that provides access to various peripherals
+ * within the SoC via its BARs, including a simple controller to gate
+ * internal clocks, and a reset controller.
+ *
+ * A 25 MHz input oscillator drives an internal PLL.  A set of fixed rate
+ * clocks is derived from the PLL, and a set of gate clocks are children
+ * of the fixed rate clocks.  An auxiliary device is created by this driver
+ * to represent the reset controller.
+ */
+
+/*
+ * Two registers implement the bits that control whether our clocks are
+ * enabled.  These offsets are relative to the address space defined in
+ * devicetree.
+ */
+#define CLOCK0_OFFSET	0x0
+#define CLOCK1_OFFSET	0x8
+
+struct fixed_init {
+	const char *name;
+	unsigned int div;	/* Rate is PLL rate divided by this */
+};
+
+struct gate_init {
+	const char *name;
+	unsigned long parent_rate;
+	u8 offset;		/* Control register offset (0x0 or 0x8) */
+	u8 bit;			/* Bit in the control register (0-31) */
+	bool critical;
+};
+
+/* Device IDs used for auxiliary bus reset devices */
+static DEFINE_IDA(reset_ids);
+
+/*
+ * Fixed clocks are derived directly from the PLL, which runs at 1250 MHz.
+ * Each fixed clock divides the PLL rate by an integral amount.  No two
+ * fixed clocks have the same rate.
+ */
+static const struct fixed_init fixed_init[] = {
+	{ .name = "312.5MHz", .div = 4, },
+	{ .name = "250MHz", .div = 5, },
+	{ .name = "125MHz", .div = 10, },
+	{ .name = "62.5MHz", .div = 20, },
+};
+#define FIXED_COUNT	ARRAY_SIZE(fixed_init)
+
+/*
+ * Each gate clock runs at a fixed rate, determined by the rate of a fixed
+ * rate parent clock.  Bits in two registers are used to enable/disable
+ * these clocks.  Gate clocks determine their parent by finding the fixed
+ * rate clock that has the desired clock rate.
+ */
+static const struct gate_init gate_init[] = {
+	[TC9564_CLK_MAC0_TX] = {
+		.name = "MAC0-TX",
+		.parent_rate = 312500000,
+		.offset = CLOCK0_OFFSET,
+		.bit = 7,
+	},
+	[TC9564_CLK_PCIE] = {
+		.name = "PCIe",
+		.parent_rate = 250000000,
+		.offset = CLOCK0_OFFSET,
+		.bit = 9,
+		.critical = true,
+	},
+	[TC9564_CLK_I2C] = {
+		.name = "i2c",
+		.parent_rate = 62500000,
+		.offset = CLOCK0_OFFSET,
+		.bit = 12,
+		.critical = true,
+	},
+	[TC9564_CLK_MAC0_RX] = {
+		.name = "MAC0-RX",
+		.parent_rate = 312500000,
+		.offset = CLOCK0_OFFSET,
+		.bit = 14,
+	},
+	[TC9564_CLK_MSIGEN] = {
+		.name = "msigen",
+		.parent_rate = 125000000,
+		.offset = CLOCK0_OFFSET,
+		.bit = 18,
+	},
+	[TC9564_CLK_MAC0_125M] = {
+		.name = "MAC0-125MHz",
+		.parent_rate = 125000000,
+		.offset = CLOCK0_OFFSET,
+		.bit = 29,
+	},
+	[TC9564_CLK_MAC0_ALL] = {
+		.name = "MAC0-ALL",
+		.parent_rate = 250000000,
+		.offset = CLOCK0_OFFSET,
+		.bit = 31,
+	},
+	[TC9564_CLK_MAC1_TX] = {
+		.name = "MAC1-TX",
+		.parent_rate = 312500000,
+		.offset = CLOCK1_OFFSET,
+		.bit = 7,
+	},
+	[TC9564_CLK_MAC1_RX] = {
+		.name = "MAC1-RX",
+		.parent_rate = 312500000,
+		.offset = CLOCK1_OFFSET,
+		.bit = 14,
+	},
+	[TC9564_CLK_MAC1_125M] = {
+		.name = "MAC1-125MHz",
+		.parent_rate = 125000000,
+		.offset = CLOCK1_OFFSET,
+		.bit = 29,
+	},
+	[TC9564_CLK_MAC1_ALL] = {
+		.name = "MAC1-ALL",
+		.parent_rate = 250000000,
+		.offset = CLOCK1_OFFSET,
+		.bit = 31,
+	},
+};
+#define GATE_COUNT	ARRAY_SIZE(gate_init)
+
+/* Caller must free the returned pointer */
+static const char *clock_name_alloc(struct device *dev, const char *name)
+{
+	return kasprintf(GFP_KERNEL, "%s-%s", dev_name(dev), name);
+}
+
+/* Initialize the PLL (parent is the input oscillator) */
+static struct clk_hw *pll_register(struct device *dev)
+{
+	const char *name __free(kfree) = clock_name_alloc(dev, "pll");
+	struct clk *parent;
+
+	if (!name)
+		return ERR_PTR(-ENOMEM);
+
+	/*
+	 * Since we're looking up by devicetree index, we can't be sure the
+	 * parent clock is registered yet (it might be an orphan).  If we
+	 * look up the parent clock first we can proceed safely (we'll get
+	 * -EPROBE_DEFER if it's not ready).
+	 */
+	parent = of_clk_get(dev_of_node(dev), 0);
+	if (IS_ERR(parent))
+		return ERR_CAST(parent);
+
+	/* We assume the oscillator runs at 25 MHz, so make sure that's true */
+	if (clk_get_rate(parent) != 25000000)
+		return ERR_PTR(-EINVAL);
+	clk_put(parent);
+
+	return devm_clk_hw_register_fixed_factor_index(dev, name, 0, 0, 50, 1);
+}
+
+static struct clk_hw *fixed_clock_register(struct device *dev,
+					   struct clk_hw *pll_hw,
+					   const struct fixed_init *finit)
+{
+	const char *name __free(kfree) = clock_name_alloc(dev, finit->name);
+
+	if (!name)
+		return ERR_PTR(-ENOMEM);
+
+	return devm_clk_hw_register_fixed_factor_parent_hw(dev, name, pll_hw,
+							   0, 1, finit->div);
+}
+
+/* Return the clk_hw pointer for a fixed clock having the given rate */
+static struct clk_hw *fixed_hw_find_by_rate(struct clk_hw **fixed_hws,
+					    unsigned long rate)
+{
+	for (u32 i = 0; i < FIXED_COUNT; i++)
+		if (clk_hw_get_rate(fixed_hws[i]) == rate)
+			return fixed_hws[i];
+
+	return NULL;
+}
+
+static struct clk_hw *gate_clock_register(struct device *dev,
+					  struct clk_hw **fixed_hws,
+					  const struct gate_init *ginit,
+					  void __iomem *regs)
+{
+	const char *name __free(kfree) = clock_name_alloc(dev, ginit->name);
+	unsigned long flags = ginit->critical ? CLK_IS_CRITICAL : 0;
+	void __iomem *reg = regs + ginit->offset;
+	struct clk_hw *parent_hw;
+
+	if (!name)
+		return ERR_PTR(-ENOMEM);
+
+	/* Each gate clock's parent is one of the fixed rate clocks */
+	parent_hw = fixed_hw_find_by_rate(fixed_hws, ginit->parent_rate);
+	if (!parent_hw) {
+		dev_err(dev, "failed to find %lu parent\n", ginit->parent_rate);
+
+		return ERR_PTR(-EINVAL);
+	}
+
+	return devm_clk_hw_register_gate_parent_hw(dev, name, parent_hw, flags,
+						   reg, ginit->bit, 0, NULL);
+}
+
+static void reset_adev_id_free(void *data)
+{
+	struct auxiliary_device *adev = data;
+
+	ida_free(&reset_ids, adev->id);
+}
+
+/* Create the TC9564 reset auxiliary device; called by probe */
+static int tc9564_reset_auxdev_create(struct device *dev, void __iomem *regs)
+{
+	struct tc9564_aux_data *aux_data;
+	struct auxiliary_device *adev;
+	int ret;
+	int id;
+
+	aux_data = devm_kzalloc_obj(dev, *aux_data);
+	if (!aux_data)
+		return -ENOMEM;
+	aux_data->regs = regs;
+
+	id = ida_alloc(&reset_ids, GFP_KERNEL);
+	if (id < 0)
+		return dev_err_probe(dev, id, "failed to get reset id\n");
+
+	ret = devm_add_action_or_reset(dev, reset_adev_id_free, adev);
+	if (ret)
+		return ret;
+
+	adev = __devm_auxiliary_device_create(dev, TC9564_CLK_MODNAME,
+					      TC9564_RESET_DEV_NAME,
+					      aux_data, id);
+
+	return adev ? 0 : -ENOMEM;
+}
+
+static int tc9564_clk_probe(struct platform_device *pdev)
+{
+	struct clk_hw_onecell_data *clock_data;
+	struct clk_hw *fixed_hws[FIXED_COUNT];
+	struct device *dev = &pdev->dev;
+	struct clk_hw *pll_hw;
+	void __iomem *regs;
+	struct clk_hw *hw;
+	int ret;
+	u32 i;
+
+	if (!dev_of_node(dev))
+		return dev_err_probe(dev, -EINVAL, "no devicetree node\n");
+
+	regs = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(regs))
+		return dev_err_probe(dev, PTR_ERR(regs),
+				     "failed to map registers\n");
+
+	/* Only the gate clocks are available to the "get" interface */
+	clock_data = devm_kzalloc_flex(dev, *clock_data, hws, GATE_COUNT);
+	if (!clock_data)
+		return -ENOMEM;
+	clock_data->num = GATE_COUNT;
+
+	pll_hw = pll_register(dev);
+	if (IS_ERR(pll_hw))
+		return dev_err_probe(dev, PTR_ERR(pll_hw),
+				     "failed to register PLL\n");
+
+	for (i = 0; i < FIXED_COUNT; i++) {
+		const struct fixed_init *finit = &fixed_init[i];
+
+		hw = fixed_clock_register(dev, pll_hw, finit);
+		if (IS_ERR(hw))
+			return dev_err_probe(dev, PTR_ERR(hw),
+					     "failed to register fixed %s\n",
+					     finit->name);
+		fixed_hws[i] = hw;
+	}
+
+	for (i = 0; i < GATE_COUNT; i++) {
+		const struct gate_init *ginit = &gate_init[i];
+
+		hw = gate_clock_register(dev, fixed_hws, ginit, regs);
+		if (IS_ERR(hw))
+			return dev_err_probe(dev, PTR_ERR(hw),
+					     "failed to register gate %s\n",
+					     ginit->name);
+		clock_data->hws[i] = hw;
+	}
+
+	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get,
+					  clock_data);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to add clock provider\n");
+
+	return tc9564_reset_auxdev_create(dev, regs);
+}
+
+static const struct of_device_id tc9564_clock_match[] = {
+	{ .compatible = "toshiba,tc9564-clock", },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, tc9564_clock_match);
+
+static struct platform_driver tc9564_clk_driver = {
+	.probe = tc9564_clk_probe,
+	.driver = {
+		.name = KBUILD_MODNAME,
+		.of_match_table = tc9564_clock_match,
+	},
+};
+module_platform_driver(tc9564_clk_driver);
+
+MODULE_DESCRIPTION("Toshiba TC9564 Clock Driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index c40e89cc57243..391d0ba79c96f 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -574,6 +574,7 @@ config TC9564_PCI
 	tristate "Toshiba TC9564 PCI function support"
 	depends on PCI_DYNAMIC_OF_NODES
 	depends on PCI_QUIRKS
+	imply COMMON_CLK_TC9564
 	default m
 	help
 	  This enables support for two PCI functions implemented by the
-- 
2.53.0


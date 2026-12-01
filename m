Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141301;
	b=FAhHfLtgKBog7tfDHY/RlYKWV9JEreuyZEV84cdtjqsw+fquRFR7xCEQDGBwzpA5KcOO
	 Oj+WBFdlBcgwiG0XO0tpiFuA1L0kpKDvAOutPr/j57Su3mmOx5MisMiGLM6x1Az59KvK7
	 uK8wBaB5CvvJ8qQn/KJUd2h/5jjhTWg3b0W7mHFkgiicJ9SI7D7QmXOgaIQ9eCzhTWPBn
	 FKz8B3a6mus9Tp46olMLTXZDFgTaC6s8cbnFHMdOZ5SNbge5wMX+u3rScf/Fco5xqjFGj
	 NBWokikYTEcRKByTfHYMm8woegamh2t+9Enfp70LgwK5SoSK/oCs/tm0V1NL/1q1o1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wq+EttqbXCWG/3UnZh/jPtP5ciPooQ+9xzWs5FKwDrU=;
	b=M6fAXKQcC+cydZnZ4oAzadk78VXju0xpA2LjWfoW+Dcq5XhXr2G3Hi23ZnW4g2SCC5Ng
	 m6EqpuV3TMfEX3Pc8KJ4IGD2l/s+5TUpIfmuMv37aUm6sm3duqg0FB5PrCiUA3XLVPQRT
	 ZXvnrHDsaX5z6RSOBnXfBzB4NRhGA2PCgV4ekGn9MFo87q7tudS3qFYXVlyuHAPwyYFTO
	 SrTKswbXT++PmKrc4Tk2Rqj1LFZ8ZAXH0WQWc21DMmHD9aG4ThkabVSH/327kFa2Q1v52
	 3eVlyG+BGedJbIAyW7IZjguVP1YyMMQBC/1ORVxtG0KhvF2T+uLVxDIB/eBQHa2LmOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=BtLNHFwO;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4337D606A6A2
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 16:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4337D606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=BtLNHFwO
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-847ac7ccd85so6645573a34.3
        for <linux-clk@vger.kernel.org>; Tue, 01 Dec 2026 08:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796141300; x=1796746100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wq+EttqbXCWG/3UnZh/jPtP5ciPooQ+9xzWs5FKwDrU=;
        b=BtLNHFwOmocTob16ehh6fUIXnymKCapm51MML84SNHPiiiK5dzZhYIIgCDNsQ5awqo
         pUMgaZPsmQlOAkfYmq3Ywyxp6jiHSoPsYkjV1d4tr9tpK1xTxuDymDKUj8Vt7vegyrr7
         yiS4HX7W/NjnzINhtiPS0NLl+gm5qE6xUqX3UzM+kjATsxH0yrrDWGSobyU3PFGQdIw0
         0t5wWU3SHl94WDkIOGgst/rgbHvr9HUAip6vvA/fAT3ZHVOXlFnhouUPvsLQ8JsJhOr2
         W3afD5msAicY+yTbzO8psSJaNhW0W4IS0Oa7ENfCquN5Nh4ZWmBu9q4rLs6HFN9e7MVr
         sG5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141300; x=1796746100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wq+EttqbXCWG/3UnZh/jPtP5ciPooQ+9xzWs5FKwDrU=;
        b=T93Ebt5SZTsuZVq9SZuPz0IGm34MYEsR3XgFEWbe14TWCbhGmNiDOqbyp2XrE/XgcG
         cLAz6YPQPYiKAdvvaHcy8DfwLf9yVKJUzfPNd/5ZsMtpKvW4+jSiXOQL9ftCEyOMteOH
         8kQbzh8G/vnwCwcbaiLgZ9NjAeZ0rPiGXO2BO5TTzaBVpxpY01WF/8KvY/V6UfAfR8ym
         Iat28KrTFUasZ+NVnZBrWhbB2jPk6RUtn+lIDjosDybH9tZFdFpCiDASjG0uqg+6vyW3
         g9L1ridk8qmO33dUVns20Hnr4o0EZm/uEN/6ztF845JPCPpCvLHQ7cd93/g46758+35j
         kYhw==
X-Forwarded-Encrypted: i=1; AL+hErG4OrQCn0n6dvzPN0k64460gsXiIyVZh5UFucmw4xTIkn7+p64sI+cUcchU9M99+WZ2n1Apf2LBwuE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ROceI55F8acurxdLweUENf+1mAaqr5WutkxzpXfy6K2GslGmM
	PKQFF8CunCtNDM04y4cWJlk6BPYJEm5x9VRxRIN3s7PBA5NoeBrUKIetbHX+/LS8CaA=
X-Gm-Gg: AZFdTZd/IPQ4B1dufmhcDrp9B3etr4tN/19W+0WC2jUUqj8vJxriZ/NHNa/yzaQ8NKY
	gRTK35lwn4gvKNDABPkat7ALDT5WdzwvdDaZN5+q14CIc87wUnziS3cmELc/m1u3NAiIS9TZsEI
	cIYy8/8doyjNEpAUPnkx7P3O19AzSmhl2/kmuc/oorfY+ljTy1OySI0NdDlXjUGzgB4Z7EagboF
	FFFp4Xh/zuXKD1t7+1a3vyjV2weSf3Ap/E5wrO8RjQ8BR0SS2ORvzhmp/KcpK0xapJyfs159ffh
	62FZ+yGREOwyqD2gEDQeaEpjC/Us4iYajoUPHl2lg8D2Q5Hw8xfPFVRzoIgkOpc/O5ac1SiaZX+
	cIXcb7mvzcuPSWcTCOc9GSUlmJUD193wXNZLjeUltcRHaJAUTd11X2rPaXt5jEEbYfU9zP9Gu3i
	l9awDyboN3h0LIOMYgNP90zXq++bdh3u1ED4TVHzXv/dG7K6tLnhO/NZsZF7h8aeqwKdraXpUPK
	mdHhJxTz7eRISiSZOUe3YTzTei1yr9tOzl/Jk+1JV67ZzTYt2DoVFEfXlzxuNNFLS4Fo8xFdn21
	LcOdlI76try71Rkgv7MC8o9szsM2TVH7D9gW
X-Received: by 2002:a05:6830:2b08:b0:862:a0ce:f554 with SMTP id 46e09a7af769-863157c3eb9mr38616376a34.9.1796141300169;
        Tue, 01 Dec 2026 08:08:20 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631690fd36sm27182439a34.20.2026.12.01.08.08.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:08:19 -0800 (PST)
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
Subject: [PATCH v4 3/4] reset: toshiba: introduce a TC9564 reset driver
Date: Tue,  1 Dec 2026 10:08:08 -0600
Message-ID: <20261201160810.2422466-4-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201160810.2422466-1-elder@riscstar.com>
References: <20261201160810.2422466-1-elder@riscstar.com>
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

Define a new auxiliary device driver that manages resets implemented
by the Toshiba TC9564 SoC.  The TC9564 clock driver creates the reset
device, which will bind to this driver.

The reset controller uses two registers to control a set of 13 resets
that can be asserted or deasserted.  Only a subset of the resets can
currently be managed.  The I2C and PCIE resets treated as CRITICAL,
meaning their state should never change (and any attempt to do so
results in a warning).

The MMIO region containing the two control registers is mapped by
the clock controller driver, and passed via the auxiliary device's
platform data.

The reset driver should normally be present whenever the TC9564 clock
driver is enabled, so have the COMMON_CLK_TC9564 config option *imply*
the reset driver's config option, RESET_TC9564.

Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v4: - This is a new patch containing a new auxiliary driver for the
      reset device.  This code was previously included in the clock
      driver.
    - Checking for attempts to update "critical" resets is no longer
      done at assert/deassert time.  Instead, the reset controller
      defines a new fwnode_xlate callback to check it at "get" time.
    - The spinlock used to wrap read/modify/write updates to the
      reset control registers is now handled by guard().

 MAINTAINERS                  |   1 +
 drivers/clk/Kconfig          |   1 +
 drivers/reset/Kconfig        |   7 ++
 drivers/reset/Makefile       |   1 +
 drivers/reset/reset-tc9564.c | 190 +++++++++++++++++++++++++++++++++++
 5 files changed, 200 insertions(+)
 create mode 100644 drivers/reset/reset-tc9564.c

diff --git a/MAINTAINERS b/MAINTAINERS
index aa52ede9a1aa3..8fe319f72eace 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28744,6 +28744,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
 M:	Alex Elder <elder@kernel.org>
 M:	Daniel Thompson <danielt@kernel.org>
 S:	Maintained
+F:	drivers/reset/reset-tc9564.c
 F:	include/dt-bindings/reset/toshiba,tc9564.h
 
 TOSHIBA WMI HOTKEYS DRIVER
diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
index a3d89c55f17a5..c78c5a817adec 100644
--- a/drivers/clk/Kconfig
+++ b/drivers/clk/Kconfig
@@ -187,6 +187,7 @@ config COMMON_CLK_CDCE706
 
 config COMMON_CLK_TC9564
 	tristate "Toshiba TC9564 clock support"
+	imply RESET_TC9564
 	help
 	  This enables support for the clock controller embedded in the
 	  Toshiba TC9564 SoC.  It is also required to support the embedded
diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index 673bca1e594e0..fe46877ea1cda 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -369,6 +369,13 @@ config RESET_SUNXI
 	help
 	  This enables the reset driver for Allwinner SoCs.
 
+config RESET_TC9564
+	tristate "Toshiba TC9564 reset controller driver"
+	help
+	  This enables support for the reset controller embedded in the
+	  Toshiba TC9564 SoC.  The device is created by the TC9564 clock
+	  controller driver as an auxiliary device.
+
 config RESET_TENSTORRENT_ATLANTIS
 	tristate "Tenstorrent atlantis reset driver"
 	depends on ARCH_TENSTORRENT || COMPILE_TEST
diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
index 2fe527a7be8e1..2144095c14b3d 100644
--- a/drivers/reset/Makefile
+++ b/drivers/reset/Makefile
@@ -47,6 +47,7 @@ obj-$(CONFIG_RESET_SKY1_AUDSS) += reset-sky1-audss.o
 obj-$(CONFIG_RESET_SOCFPGA) += reset-socfpga.o
 obj-$(CONFIG_RESET_SUNPLUS) += reset-sunplus.o
 obj-$(CONFIG_RESET_SUNXI) += reset-sunxi.o
+obj-$(CONFIG_RESET_TC9564) += reset-tc9564.o
 obj-$(CONFIG_RESET_TENSTORRENT_ATLANTIS) += reset-tenstorrent-atlantis.o
 obj-$(CONFIG_RESET_TH1520) += reset-th1520.o
 obj-$(CONFIG_RESET_TI_SCI) += reset-ti-sci.o
diff --git a/drivers/reset/reset-tc9564.c b/drivers/reset/reset-tc9564.c
new file mode 100644
index 0000000000000..017ea9f962a2b
--- /dev/null
+++ b/drivers/reset/reset-tc9564.c
@@ -0,0 +1,190 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/*
+ * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/bits.h>
+#include <linux/io.h>
+#include <linux/module.h>
+#include <linux/reset-controller.h>
+#include <linux/slab.h>
+#include <linux/soc/qcom/tc9563.h>
+
+#include <dt-bindings/reset/toshiba,tc9564.h>
+
+/*
+ * Two registers implement the bits that control whether our resets are
+ * asserted.  These offsets are relative to the mapped memory passed
+ * as platform data from the TC9564 clock driver.
+ */
+#define RESET0_OFFSET	0x4
+#define RESET1_OFFSET	0xc
+
+struct tc9564_reset {
+	void __iomem *reg;	/* Mapped register base address */
+	spinlock_t lock;	/* Protects register updates */
+	struct reset_controller_dev rcdev;
+};
+
+struct reset_init {
+	u16 offset;		/* Control register offset (0x4 or 0xc) */
+	u16 bit;		/* Bit in the control register (0-31) */
+};
+
+static const struct reset_init reset_init[] = {
+	[TC9564_RST_MAC0_MAC] = {
+		.offset = RESET0_OFFSET,
+		.bit = 7,
+	},
+	[TC9564_RST_PCIE] = {
+		.offset = RESET0_OFFSET,
+		.bit = 9,
+	},
+	[TC9564_RST_I2C] = {
+		.offset = RESET0_OFFSET,
+		.bit = 12,
+	},
+	[TC9564_RST_MSIGEN] = {
+		.offset = RESET0_OFFSET,
+		.bit = 18,
+	},
+	[TC9564_RST_MAC0_PMA] = {
+		.offset = RESET0_OFFSET,
+		.bit = 30,
+	},
+	[TC9564_RST_MAC0_XPCS] = {
+		.offset = RESET0_OFFSET,
+		.bit = 31,
+	},
+	[TC9564_RST_MAC1_MAC] = {
+		.offset = RESET1_OFFSET,
+		.bit = 7,
+	},
+	[TC9564_RST_MAC1_PMA] = {
+		.offset = RESET1_OFFSET,
+		.bit = 30,
+	},
+	[TC9564_RST_MAC1_XPCS] = {
+		.offset = RESET1_OFFSET,
+		.bit = 31,
+	},
+};
+#define RESET_COUNT	ARRAY_SIZE(reset_init)
+
+static int reset_update(struct reset_controller_dev *rcdev,
+			unsigned long id, bool assert)
+{
+	struct tc9564_reset *reset = dev_get_drvdata(rcdev->dev);
+	const struct reset_init *init = &reset_init[id];
+	void __iomem *reg = reset->reg + init->offset;
+	u32 mask = BIT(init->bit);
+	u32 val;
+
+	guard(spinlock_irqsave)(&reset->lock);
+
+	val = readl(reg);
+	if (assert)
+		val |= mask;
+	else
+		val &= ~mask;
+	writel(val, reg);
+
+	return 0;
+}
+
+static int reset_assert(struct reset_controller_dev *rcdev, unsigned long id)
+{
+	return reset_update(rcdev, id, true);
+}
+
+static int reset_deassert(struct reset_controller_dev *rcdev, unsigned long id)
+{
+	return reset_update(rcdev, id, false);
+}
+
+static int reset_status(struct reset_controller_dev *rcdev, unsigned long id)
+{
+	struct tc9564_reset *reset = dev_get_drvdata(rcdev->dev);
+	const struct reset_init *init = &reset_init[id];
+	void __iomem *reg = reset->reg + init->offset;
+
+	return readl(reg) & BIT(init->bit) ? 1 : 0;
+}
+
+static const struct reset_control_ops reset_control_ops = {
+	.assert = reset_assert,
+	.deassert = reset_deassert,
+	.status = reset_status,
+};
+
+static int reset_fwnode_xlate(struct reset_controller_dev *rcdev,
+			    const struct fwnode_reference_args *reset_spec)
+{
+	unsigned int id = reset_spec->args[0];
+
+	if (id >= rcdev->nr_resets)
+		return -EINVAL;
+
+	/* Warn on any attempt to get a critical reset */
+	if (WARN_ON(id == TC9564_RST_I2C) || WARN_ON(id == TC9564_RST_PCIE))
+		return -EINVAL;
+
+	return id;
+}
+
+static int tc9564_reset_probe(struct auxiliary_device *adev,
+			      const struct auxiliary_device_id *id)
+{
+	struct reset_controller_dev *rcdev;
+	struct tc9564_aux_data *aux_data;
+	struct device *dev = &adev->dev;
+	struct tc9564_reset *reset;
+	int ret;
+
+	aux_data = dev_get_platdata(dev);
+	if (!aux_data)
+		return dev_err_probe(dev, -EINVAL, "no register pointer\n");
+
+	reset = devm_kzalloc_obj(dev, *reset);
+	if (!reset)
+		return -ENOMEM;
+
+	reset->reg = aux_data->reg;
+	spin_lock_init(&reset->lock);
+
+	/* This needs to be set before registering */
+	dev_set_drvdata(dev, reset);
+
+	rcdev = &reset->rcdev;
+	rcdev->ops = &reset_control_ops;
+	rcdev->owner = THIS_MODULE;
+	rcdev->dev = dev;
+	rcdev->of_node = dev_of_node(dev);
+	rcdev->fwnode_reset_n_cells = 1;
+	rcdev->fwnode_xlate = reset_fwnode_xlate;
+	rcdev->nr_resets = RESET_COUNT;
+
+	ret = devm_reset_controller_register(dev, rcdev);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to register reset controller\n");
+	return 0;
+}
+
+static const struct auxiliary_device_id tc9564_reset_ids[] = {
+	{ TC9564_CLK_MODNAME "." TC9564_RESET_DEV_NAME },
+	{ }
+};
+MODULE_DEVICE_TABLE(auxiliary, tc9564_reset_ids);
+
+static struct auxiliary_driver tc9564_reset_driver = {
+	.name = KBUILD_MODNAME,
+	.probe = tc9564_reset_probe,
+	.id_table = tc9564_reset_ids,
+};
+module_auxiliary_driver(tc9564_reset_driver);
+
+MODULE_DESCRIPTION("Toshiba TC9564 Reset Driver");
+MODULE_LICENSE("GPL");
-- 
2.53.0


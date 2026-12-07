Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662606;
	b=Zfvr8r2kN5ChgKfTEWwyXwI0yHclmYKN92eSB1My6Yn5LVLyvwhDTsA2hcdgO+1R6JU1
	 SbirZKecnWkv+gA6h0RiU0QScg+x6Eal1JI3b4JYqQ7YZieHReJfKlncKIi1wPbcnpC7n
	 kTNpx65qFoHQGImLs9804Fq69vr2kyDpFEDH5HrMiNMJPOsuYvcleULACTgQMFQmZpbkW
	 xJkuoUjdki/XXwcZ1Re3DF9I2S4IU35FobMBm55nLiHPAO/p7pztjyPaf8pov93Xh4Uhi
	 b35kVSJXZqBsdpr57lL5uJl3gKXnGgOFFqo6jf0Mpe0/9nbl0366x+okoCqg5F1JNag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=FEIXieNt5xZhZ20n3FuZhf7hr46gvM9OHVUuGrOwJao=;
	b=1qaeb7sD9t9DXs59bl14sNXZimXywIdDaVmbimliCcxZM0q4lvBdTL+3IOzAI2AwWRYD
	 HInhF5MmvVCoCcQNrPLob5UxuarhdjT3WV3TaxyE04p2vFEYrS5/keTcwC/15YYeretq9
	 JeQl5G/Og2j9rL8lhqtH9nXvZtAV+ZlZvqqMWWx7mESLzMn57UPXmfXuNLNpXgDMJIjh0
	 JOzNsXlqkoLSFlOFZZgSw+F7Xt2IiwmC19nWGhBZIOMpmBXHNGRMSTRbzYorav1wiRidM
	 DXGxC008xwyyynw9WGe11wA7VU8PU+BEsC3nij16ACs6Bs7Pidob/MyG/alzk02cxlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlSi7QXd;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857DC606A33C
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 16:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 857DC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlSi7QXd
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491846221ffso3137125f8f.3
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 08:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662605; x=1797267405; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FEIXieNt5xZhZ20n3FuZhf7hr46gvM9OHVUuGrOwJao=;
        b=hlSi7QXdT6azStKXzyeSoH/tJibJ9GmbPyyRUQ8yB0FwXC4OK5WyFzMGBf3no1pPUb
         gaax2w7QRE/cppXk9UAql/AOYoKJckaLst9rHzcilOSR24NR6RWgf+MiwSyIO4hN746K
         Q4xcNHbMz366Ln2/35Q5eRg/Vsq9ugskPa//vcmDpzxHClEYLT0VRf88qaOTS6kuztBs
         qsmu1cucarFbTkYQ0MEqxJ7f1Dp6pVFHQYUdmEAM41NlruITX8GIMLbXyPhNGJKDAApt
         VsU47DVdh3Sw9i9qBtApElB52xcPzzsIJ13uSPUrBanFuuTbofN013FobJE3Izp6xTYB
         nnuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662605; x=1797267405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FEIXieNt5xZhZ20n3FuZhf7hr46gvM9OHVUuGrOwJao=;
        b=F58o2IPvsqc7/jfAZxOrSb/HtbMBnoA8qp9X3VamOO2OSCuSQXTWDcok/rCO4mjt1m
         Rn10NVejTidWh74VeIdVSYFqJG8L+0LsAYFZY2GzY8wPjiGwEXHMXbUjVIzQlPhQULo7
         lndqZQq3F+XgpnxW9W7PFo3tgHBEXR1XXWkWVZyEUAsZSzd4C1PrfpQmJ9SKQ//Yxp+t
         oYTpbzU7GZ1qCjVf6zyPMT9j8tYRwPBrpGIK7934oOdODSEUyeF60S9haxloFIxdw0Xa
         vgisCF4ZFAPzw5a+7IYPYC8wwN802P8IOPy/2nvmbr9RWZqBeWwCVraWpwDgFnNy5WoY
         OF7w==
X-Gm-Message-State: AB4q+uGditN+2+vHDsaeR7OJiv6AaKEMTG6kcSE6z++xoQhzTgBukwYX
	/6nDw2Zh9KmTZt/9Hj8F/asM8Snlyy9U+f38spbFPd1M+Kxg9PW7gyV4
X-Gm-Gg: AZFdTZff8OLXNVPbL6g+l65vPO7sm3EgHGpR+TMeypC4TosewDgk+LFRg2EuUwC++WY
	6OIJmWffqfUyLI/4l08llMBWWA9ZgvHZviwZogzFe2l7nuZyMs9RIVUoKlNgo204MWxi3ggUAU3
	EfliYTE+6/rJYF0R92xYKCssePclAs5waLmmNTSlv52aaAgNLsgyLPVVmXZXzY2lsmhN9Ap4dHo
	7vZzEVtBg7ywG9UTjpF3XUZRLWJvF+Ch5oZdliE+mFbdWzA8hm9oWXcBPDj39eff7ciNwMdNato
	44IhGVX4fQEYzNwlhCprhZ2g6MeUsANjXWiESzg0k6OHeUt/jIm6HJfAz+GznhllSUelZErIVnn
	aNG4wRJldycJ1B7TKEaQQGax2B01PcTwdP64/dLUtBO6+YOmVhN61wdrvsehVBPOmk3z+UZXmqa
	nLd1ncDC8l9bpJVYtjJ1nBLpzd94i2PDWM9hjXTxQaV/sutW0P9nfK/kyWGCmEiRh1dc5xZqkOx
	tWPbqgmMUnKhTzYPsxJF7WDEK8JfKOneMrk8QJtbmqOG+kT9PDkn4xmphw/fUtQAlgbcsLPV2zR
	0/u2eh+pBMcVYDHKrFOyqkp8RnwWlF1JfDUsCKtjwAl7P6moWsU8nAsctLiVWNdnR4f0ZM5U
X-Received: by 2002:adf:f9c3:0:b0:4ab:f5b0:a7fa with SMTP id ffacd0b85a97d-4d1ea97daefmr16240009f8f.33.1796662604744;
        Mon, 07 Dec 2026 08:56:44 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:43 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:00 +0300
Subject: [PATCH 12/19] clk: mediatek: Add MT6895 UFS clock support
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-12-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

Add the driver for the clock gates of the MT6895 UFS AO and PDN
configuration blocks, which also hold the reset lines of the UFS
controller: UniPro in the AO block, and crypto and UFSHCI in the PDN
block.

The gates are set at offset 0x4 and cleared at 0x8, and their state
reads back from both. The vendor driver reads the state at offset 0x0,
which always reads as zero, so every gate looked enabled. With the
vendor kernel, the gate bits are 0 while the UFS controller transfers
data and 1 while it idles with its clocks gated, at 0x4 and 0x8 alike.

The PDN block is in the UFS0 power domain: while the domain is off, it
reads as zero and writes to it are lost, and its gates come up open
each time the domain is powered on. Its gate registers can only be
accessed while the domain is on, so use runtime PM.

The vendor driver parents the UniPro sys and UFSHCI gates to
ufs_haxi_sel, the UFS AXI bus mux. Parent them to ufs_sel instead, as
on MT8189 and MT8196: with ufs_sel or the UFSHCI gate closed, the first
access to the UFSHCI registers hangs the bus, while closing any other
UFS gate or aes_ufsfde_sel does not, so ufs_sel reaches the controller
through that gate. The UniPro sys gate cannot be checked this way, as
the controller cannot be accessed without ufs_sel; it follows the other
MediaTek SoCs.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |   7 +++
 drivers/clk/mediatek/Makefile         |   1 +
 drivers/clk/mediatek/clk-mt6895-ufs.c | 104 ++++++++++++++++++++++++++++++++++
 3 files changed, 112 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index e16542cdef75..b0b850ca28f1 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -397,6 +397,13 @@ config COMMON_CLK_MT6895_MFGCFG
 	help
 	  This driver supports MediaTek MT6895 mfgcfg clocks.
 
+config COMMON_CLK_MT6895_UFSSYS
+	tristate "Clock driver for MediaTek MT6895 ufssys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 UFS clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index c437368c7b30..a79950db9afc 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -39,6 +39,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
+obj-$(CONFIG_COMMON_CLK_MT6895_UFSSYS) += clk-mt6895-ufs.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-ufs.c b/drivers/clk/mediatek/clk-mt6895-ufs.c
new file mode 100644
index 000000000000..3b279234b169
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-ufs.c
@@ -0,0 +1,104 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+#include <dt-bindings/reset/mediatek,mt6895-resets.h>
+
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-gate.h"
+#include "clk-mtk.h"
+
+#define MT6895_UFS_RST0_SET_OFFSET	0x44
+
+static const struct mtk_gate_regs ufs_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x4,
+};
+
+#define GATE_UFS(_id, _name, _parent, _shift)				\
+	GATE_MTK(_id, _name, _parent, &ufs_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_setclr)
+
+static const struct mtk_gate ufsao_clks[] = {
+	GATE_UFS(CLK_UFSAO_UNIPRO_TX_SYM, "ufsao_unipro_tx_sym", "clk26m", 0),
+	GATE_UFS(CLK_UFSAO_UNIPRO_RX_SYM0, "ufsao_unipro_rx_sym0", "clk26m", 1),
+	GATE_UFS(CLK_UFSAO_UNIPRO_RX_SYM1, "ufsao_unipro_rx_sym1", "clk26m", 2),
+	GATE_UFS(CLK_UFSAO_UNIPRO_SYS, "ufsao_unipro_sys", "ufs_sel", 3),
+	GATE_UFS(CLK_UFSAO_UNIPRO_SAP, "ufsao_unipro_sap", "clk26m", 4),
+	GATE_UFS(CLK_UFSAO_PHY_SAP, "ufsao_phy_sap", "clk26m", 8),
+};
+
+static const struct mtk_gate ufspdn_clks[] = {
+	GATE_UFS(CLK_UFSPDN_UFSHCI_UFS, "ufspdn_ufshci_ufs", "ufs_sel", 0),
+	GATE_UFS(CLK_UFSPDN_UFSHCI_AES, "ufspdn_ufshci_aes",
+		 "aes_ufsfde_sel", 1),
+};
+
+static u16 ufs_rst_ofs[] = {
+	MT6895_UFS_RST0_SET_OFFSET,
+};
+
+static u16 ufsao_rst_idx_map[] = {
+	[MT6895_UFSAO_RST0_UFS_UNIPRO] = 1,
+};
+
+static u16 ufspdn_rst_idx_map[] = {
+	[MT6895_UFSPDN_RST0_UFS_CRYPTO] = 0,
+	[MT6895_UFSPDN_RST0_UFSHCI] = 1,
+};
+
+static const struct mtk_clk_rst_desc ufsao_rst_desc = {
+	.version = MTK_RST_SET_CLR,
+	.rst_bank_ofs = ufs_rst_ofs,
+	.rst_bank_nr = ARRAY_SIZE(ufs_rst_ofs),
+	.rst_idx_map = ufsao_rst_idx_map,
+	.rst_idx_map_nr = ARRAY_SIZE(ufsao_rst_idx_map),
+};
+
+static const struct mtk_clk_rst_desc ufspdn_rst_desc = {
+	.version = MTK_RST_SET_CLR,
+	.rst_bank_ofs = ufs_rst_ofs,
+	.rst_bank_nr = ARRAY_SIZE(ufs_rst_ofs),
+	.rst_idx_map = ufspdn_rst_idx_map,
+	.rst_idx_map_nr = ARRAY_SIZE(ufspdn_rst_idx_map),
+};
+
+static const struct mtk_clk_desc ufsao_desc = {
+	.clks = ufsao_clks,
+	.num_clks = ARRAY_SIZE(ufsao_clks),
+	.rst_desc = &ufsao_rst_desc,
+};
+
+static const struct mtk_clk_desc ufspdn_desc = {
+	.clks = ufspdn_clks,
+	.num_clks = ARRAY_SIZE(ufspdn_clks),
+	.rst_desc = &ufspdn_rst_desc,
+	.need_runtime_pm = true,
+};
+
+static const struct of_device_id of_match_clk_mt6895_ufs[] = {
+	{ .compatible = "mediatek,mt6895-ufscfg-ao", .data = &ufsao_desc },
+	{ .compatible = "mediatek,mt6895-ufscfg-pdn", .data = &ufspdn_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_ufs);
+
+static struct platform_driver clk_mt6895_ufs_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-ufs",
+		.of_match_table = of_match_clk_mt6895_ufs,
+	},
+};
+module_platform_driver(clk_mt6895_ufs_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 UFS clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


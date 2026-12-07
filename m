Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662630;
	b=I5Fm0RfUTV4uGU+/SW/lpgdRyk88pg753LdqidoD4f/HlUsDCm+m3T3u0uwtk/jeW2pF
	 dVZj5LZXeiWs/HAN1MRK4MadNe2OPnBu0EIhE9+e//1dtBYAck3qlRyqKd9CZT1/qXh25
	 lRbFw1omHYoAxcmkxuQJeHnnM6lf28mOBABTZLKx+P4LGyx4U5aRyOAz3ftoMztiY60Fr
	 LvJGxdsWjxiDgN+QdjooPJrg0KUWCadXIqE9LfDjtlbjpDIyw2D3jFSp6rgQUTjsIGD8s
	 BafHkD9E3So4E19CYtEXYetDbnMFCcNzMv00ggktK5NR5G3UktmLv0SPl69z0HTIk7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Aj+Zq9wPT1DyBkUQ+RrJJbm1NP3JH35sa3DHBHrhpsM=;
	b=wayLgst9oUVBaAwIQnsfPpcfVsUrZOZKsB26levMnYDJJiw8UJdxiRHuixhyp7dsIxHM
	 olOcsjefa7uhhre7xdQC5br190lEfW75iF4twkwFpklpqCSr7Qu1Tr7owPsc9W1eKfn2m
	 4guw+l6lQKwozY1UCQIncYEYc5YCphGsvQXhjXnRvH+pbcZESuv1eMn2XmX/jsPITaHEO
	 vQbdTsA+QbTkjQWfwkN7qJxNAFp9Y+7hyIvK2plxrjO9EyGvYclPakap0ntgeE0JyCU+b
	 U2+SzdzzyXc699Y0zl0bbn3ebThi5ReMxRZbreF4jLpVt9+Z7VXOriCnj6RzXl8gxbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6FBleYT;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9827E606A69D
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 16:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9827E606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6FBleYT
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a32576da88so2182767f8f.3
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 08:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662628; x=1797267428; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Aj+Zq9wPT1DyBkUQ+RrJJbm1NP3JH35sa3DHBHrhpsM=;
        b=K6FBleYTKaMfKSySSHSLbCZEEBSH6IeKkh6wv6RJkegW8H16bSB71uwneF59dznIJE
         YRPFBP5BIoSLfDCg6fvYmELkK7tO8Zw4oJJy73Jh3skbSxNxBDcOEzyzWW2ohSgm7oPC
         EHEYhRd7mBcgi8nDbvNc+TQaeVuc/TiDT8He0cYtNp9e6QAOjkiHYq8f8kfVmScNF1K/
         RryxwVoKs+Pqht07ZHrR4Srh4nAnUuOu5XlSWQTB2C5cr8KMh3CxkR6wy6Ks3ivC6RE/
         ZLOQxlDnSEcSWAiTKD8k2ragT6sdOO4PV19V8/Gh1D7puSeNpaj0LPw6wgDlZy/2+QvV
         QBCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662628; x=1797267428;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Aj+Zq9wPT1DyBkUQ+RrJJbm1NP3JH35sa3DHBHrhpsM=;
        b=CqiKdIXgkWkfxSUEhm/pOqoNg29Sui1o6Wg7BbTp6se9NcjxhG/a3ViZWIn8YhNrxM
         4lAOzU9tHsMcc0yQTFNl3nbFkSbHLaMfRW67YiFktUK1ZMU9kXTQIBOQH92lbzR7PxXA
         TQKZ/Y1flaKWPDnNmf11sM7ZVdmXoY7N5FyiIrgKgryGsrTDbbsM6h1bI+G6DPqW0hnd
         Bm+9ksSYfFfokQNSdpjGAn0iWbcwdrgsYPsQ1ytnv6jxwMz1rVLpl997tZ4GPc5NM5Kd
         RcHyKTBhtTxWhNeptLXXNTrTR4SX0LoisPCQN7pD+jFQvQ6WwRxXE5BaCrLK++J01zvU
         Kq5Q==
X-Gm-Message-State: AB4q+uE4i6K4Vl1/T/WX9BXyZSyZ2gX7SPlVGZsBTlWD9KQfbut2fD6R
	QI/XIsA5jNR72wAgPmxBbKGIpmAtCogZkPfwzM335NXMPgPr9f/54csA
X-Gm-Gg: AZFdTZc6fo39bSJ5ljb/lVBGEe+yseN2S5SDAk/N8HdzSkCJzwGPo7NRYW/6mwvOM5K
	F8wR2VkYMHDFl0f372kcXfZAoenhE6ZlMgiwAn/XUZNtRupRhovZhLIfIpeo5d3/Ta41WiV2ciC
	cwTK6l053G2yNUrqe/mYgSsuLM5VQplRyEsbsapGQWkDoR3H2dCkKkJvRypjlZRBHK14C793PSL
	6Jx+yaI03g0t5Y1lVJZ4sOOE/hRPUMYUE/lvqp79mtZeExk5YnUZZbiRd7/JdEWFPtk7ESuW3+z
	+OqCugfaiFa5vbf+6Pi2babFwaz8iXfqOdYwFhsyaoEuExf1o7CYNgi4QjdO5K+P6WjxzJQeVZu
	/5IQ2fYaQDaNNi6fgiSgDUwipRhGq49h4EVBa5vCs1bGlJJhOHZWGqsinog3rCeA/KueDyu4esf
	qBi0IH+sGqLxG4Pvqk33cxJqPuwIzqNRiRGzXTW197tfIvyPRZr8LlhPJ4Ph6AXeXigQfT08BO1
	7xFZ5tyP70okb+n2kio/T726jLVjrfHilTE28bZaSN4SxJ931rPGOwAI2D+YSBXGv1oIu4/IXje
	BY6TFDtNJ7te0fCRyzCaLHT91meKsJz/B9BGcniFWVdB20GOHSxl+lRTp1cfkco2Z9txHUoe
X-Received: by 2002:a05:6000:4009:b0:49b:587:121a with SMTP id ffacd0b85a97d-4d1e7999401mr24030665f8f.16.1796662627979;
        Mon, 07 Dec 2026 08:57:07 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:57:07 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:06 +0300
Subject: [PATCH 18/19] clk: mediatek: Add MT6895 vdecsys clock support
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
Message-Id: <20261207-clk-mt6895-v1-18-50b3bea13c96@gmail.com>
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

Add support for the clock gates of the two MT6895 video decoder blocks,
vdecsys_soc and vdecsys. These gates enable their clock when the bit
is set.

The gate registers can only be accessed while the VDE power domain of
the block is on. The larb gate of each block is on after reset, and
powering VDE0 or VDE1 off times out once it is closed: SCPSYS needs it
as a subsys clock, as the vendor driver does. So these controllers can
not depend on those domains and do not use runtime PM.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig           |   7 +++
 drivers/clk/mediatek/Makefile          |   1 +
 drivers/clk/mediatek/clk-mt6895-vdec.c | 110 +++++++++++++++++++++++++++++++++
 3 files changed, 118 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 3cc889706693..f451d5a713af 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -439,6 +439,13 @@ config COMMON_CLK_MT6895_UFSSYS
 	help
 	  This driver supports MediaTek MT6895 UFS clocks.
 
+config COMMON_CLK_MT6895_VDECSYS
+	tristate "Clock driver for MediaTek MT6895 vdecsys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 video decoder clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index f30346fb5a39..504f1be13768 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -45,6 +45,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895_MDPSYS) += clk-mt6895-mdpsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MMSYS) += clk-mt6895-mminfra.o clk-mt6895-mmsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_UFSSYS) += clk-mt6895-ufs.o
+obj-$(CONFIG_COMMON_CLK_MT6895_VDECSYS) += clk-mt6895-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-vdec.c b/drivers/clk/mediatek/clk-mt6895-vdec.c
new file mode 100644
index 000000000000..3cb47249ed77
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-vdec.c
@@ -0,0 +1,110 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-gate.h"
+#include "clk-mtk.h"
+
+static const struct mtk_gate_regs vdec0_cg_regs = {
+	.set_ofs = 0x0,
+	.clr_ofs = 0x4,
+	.sta_ofs = 0x0,
+};
+
+static const struct mtk_gate_regs vdec1_cg_regs = {
+	.set_ofs = 0x190,
+	.clr_ofs = 0x190,
+	.sta_ofs = 0x190,
+};
+
+static const struct mtk_gate_regs vdec2_cg_regs = {
+	.set_ofs = 0x200,
+	.clr_ofs = 0x204,
+	.sta_ofs = 0x200,
+};
+
+static const struct mtk_gate_regs vdec3_cg_regs = {
+	.set_ofs = 0x8,
+	.clr_ofs = 0xc,
+	.sta_ofs = 0x8,
+};
+
+#define GATE_VDEC0(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &vdec0_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr_inv, CLK_OPS_PARENT_ENABLE)
+
+#define GATE_VDEC1(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &vdec1_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_no_setclr_inv, CLK_OPS_PARENT_ENABLE)
+
+#define GATE_VDEC2(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &vdec2_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr_inv, CLK_OPS_PARENT_ENABLE)
+
+#define GATE_VDEC3(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &vdec3_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr_inv, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate vdec_soc_clks[] = {
+	GATE_VDEC0(CLK_VDE1_VDEC_CKEN, "vde1_vdec_cken", "vdec_sel", 0),
+	GATE_VDEC0(CLK_VDE1_VDEC_ACTIVE, "vde1_vdec_active", "vdec_sel", 4),
+	GATE_VDEC0(CLK_VDE1_VDEC_CKEN_ENG, "vde1_vdec_cken_eng", "vdec_sel", 8),
+	GATE_VDEC1(CLK_VDE1_MINI_MDP_CKEN_CFG_RG, "vde1_mini_mdp_cken",
+		   "vdec_sel", 0),
+	GATE_VDEC2(CLK_VDE1_LAT_CKEN, "vde1_lat_cken", "vdec_sel", 0),
+	GATE_VDEC2(CLK_VDE1_LAT_ACTIVE, "vde1_lat_active", "vdec_sel", 4),
+	GATE_VDEC2(CLK_VDE1_LAT_CKEN_ENG, "vde1_lat_cken_eng", "vdec_sel", 8),
+	GATE_VDEC3(CLK_VDE1_LARB1_CKEN, "vde1_larb1_cken", "vdec_sel", 0),
+};
+
+static const struct mtk_gate vdec_clks[] = {
+	GATE_VDEC0(CLK_VDE2_VDEC_CKEN, "vde2_vdec_cken", "vdec_sel", 0),
+	GATE_VDEC0(CLK_VDE2_VDEC_ACTIVE, "vde2_vdec_active", "vdec_sel", 4),
+	GATE_VDEC0(CLK_VDE2_VDEC_CKEN_ENG, "vde2_vdec_cken_eng", "vdec_sel", 8),
+	GATE_VDEC2(CLK_VDE2_LAT_CKEN, "vde2_lat_cken", "vdec_sel", 0),
+	GATE_VDEC2(CLK_VDE2_LAT_ACTIVE, "vde2_lat_active", "vdec_sel", 4),
+	GATE_VDEC2(CLK_VDE2_LAT_CKEN_ENG, "vde2_lat_cken_eng", "vdec_sel", 8),
+	GATE_VDEC3(CLK_VDE2_LARB1_CKEN, "vde2_larb1_cken", "vdec_sel", 0),
+};
+
+/*
+ * SCPSYS needs the larb gate of each block to power VDE0 and VDE1 off, so
+ * these controllers must not depend on those domains.
+ */
+static const struct mtk_clk_desc vdec_soc_desc = {
+	.clks = vdec_soc_clks,
+	.num_clks = ARRAY_SIZE(vdec_soc_clks),
+};
+
+static const struct mtk_clk_desc vdec_desc = {
+	.clks = vdec_clks,
+	.num_clks = ARRAY_SIZE(vdec_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_vdec[] = {
+	{ .compatible = "mediatek,mt6895-vdecsys-soc", .data = &vdec_soc_desc },
+	{ .compatible = "mediatek,mt6895-vdecsys", .data = &vdec_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_vdec);
+
+static struct platform_driver clk_mt6895_vdec_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-vdec",
+		.of_match_table = of_match_clk_mt6895_vdec,
+	},
+};
+module_platform_driver(clk_mt6895_vdec_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 vdecsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


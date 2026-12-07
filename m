Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662586;
	b=SMF30JVPH0rYQE1RU33HaMaMBOE05fIL02D5F9MqC7cTy+c57pCXjyyY8rDadHvCd+/C
	 Mz4+2oLVnc8pItUAXFM1J8wMQOfZRu3mLwFoQUIUx1G/q/GOZ2vGeIPFX5srFCzMrmC/0
	 gKuKJVokaYOXezLwuLS+KL1F2o1vQcuI7ChTPIYg3ZwgIAV9tFPi+ZzAAPyuY7/+LOOSm
	 E94ySi4RLz7RBKuqRaSAmAxFlPwJNSw+q+zeU+9HiM2yfWameMhvXF399vsqhAxVA+Ah6
	 hfaC9KqGP0XAEmUOtD3thP0IxEyj/ENPKqDh+PgC6Ia3fTEeRLL4hc49MV6v0HDYWHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=8VRXYxg8+05trzgW5tqDzmo5Gop5kxOGgez+OBATbUc=;
	b=hafsbwwRYNeYXqEpNNhBAK2gxtRHU+eeqC1nvbhqIdPcDvcPizsSOQji8R5Ww3cTKF1L
	 HiU72OsLV6TYTZS/bjtTE6yK/wlP5MLkV8ripcSygv8eCKMKlf5of5KQUo9XBFc+yMnbn
	 yfx6EJ+fXPV8QHpZwmEaEQ3kD9oo41hVvtOoZXdSWa4Vxu8Kd9xWtVMvSy0dF/KvUY1eu
	 BHlAHusl/+wmPWHjzaKhYZXdSAJ9CTs4njANrAuMRDBmhXjiIsSmcivZpt5nj4gGLYciF
	 XkkQ4bey70b8tblNQkqimUvn62sUBjT0bcuRUI6NnPjzD4SAllYgF1RAZBLfdZb0uBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvZWdKCU;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209C7606A33D
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 16:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 209C7606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvZWdKCU
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so2163243f8f.0
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 08:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662584; x=1797267384; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8VRXYxg8+05trzgW5tqDzmo5Gop5kxOGgez+OBATbUc=;
        b=tvZWdKCUnqqkP7UEMaTTdB384A/nVQEO8T8fJAtGJHNGpAVPMc9mBqskosFQ6twOaS
         Nwz9IJThQBUhg29k4KvE+6C6jR72l3O+ob//b5b5bic2m2TLBlsu+cP2WAWalSl6W+rQ
         KeYimH8cXF47BvevfMSZmW0ivcQGx0PA8JJSVk8+y09tNo8LSor1Xu3ZRcK86ojtOSaB
         zAdckpaKGfUXbp/Zw6Djys4XT1YK20Hi3VszW955xVgKYXHqDqT5z24IJFIlh3xRW76n
         LkjmQtBOUy+JfO+M5DbHfS9cvab73lmu1pnGPNnR/PxBR8hfEOZm7M1691w3rNjSb+Zr
         Mdiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662584; x=1797267384;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8VRXYxg8+05trzgW5tqDzmo5Gop5kxOGgez+OBATbUc=;
        b=haSiAEj0Em8nIhE1vdycXiypki23G02XUTjdRlxq77CtvdUPXA2XXI5kX/ElTnGtYO
         VHHGIjdDgRdeiQSDDrG4DqNw4ZATcyiZNg64M7DB66/j2jrr31Ex3FMqJscS5zeWMIo4
         UwjFU6PDFwCN9+CqT55sYo2MioBBfvLRB8zgEjiSGJAiuw0Dl0StbSu99m7gws/7YnKe
         yuPXJnJ6RLKK9ICdGuAmKs3uQc950MeEZ0exh8zYgDV321JFgGm5VMJxxn02mCdU+pLY
         u0QSh3O4MeC4FSVEAKGfY9DK5q0Q/bLAO7I9WqmRmIPYBOImOwxJCQJL9C8SrEX1kFOA
         Ljtw==
X-Gm-Message-State: AB4q+uE7VcxMnXikicZk0sGMmKHeFbpZJnuCO78W5Nw9c5+O5LXjvh1x
	9sWlotChrG3dllSSi90lCFT3/QcPciVun8LYM0Xqw28f9DsbU8bA5XHe
X-Gm-Gg: AZFdTZcQVKSH8giA6TtPST38vvXGTTbzrwez1xAKWhiupvNe8Nn0DkvVSuomqGIgX9e
	LO0TIWFRJ3ay4xL1NLycJ7JwtMHZp7FQyUgozqq+mffpuGPwYo7aYbubL/hOEjzyTDHUdiTIDRu
	+KDHqJ4nsHnM6Fh1jb6D0CgKj1fKQkKxa2F6n12tvRNREF789dH3fgMWbVGRnD1pdUEwaUx74p2
	6tExp+Pds+COZpCXCvD18bVBWMH1rqoj9bMweDejioCcK39u9Tdud7XulcWKOtdDDN4bKf2gxSc
	k/fng37R9P/K27ZRDmDkMZd+VIcEIzFO4+JtEqzlaFktS5YQqPgizZqjG1/3goyqLBDffTBYoXI
	TpA4C/2shSVBOARMtF3Q9h4quI84TXV0hIFLr2XdG4PdYhx4ZOm5RlPSCNuoLVaJM33HnJgKAYr
	Iwo/0a20QzEjjXF0pT21xcbgeWAe7zKVBjT8PKAzX03Gi6Eu+h1JQkDwHO0GcvQTY8/cZqdVat7
	y2thxb9GicpnUaM6gKvVYeQHhty+i1akTYvBGX+PWRRL1mD4kM9xJbUynDAL5mC5tJTZGaTX5+a
	LvxwYQEIwTlwlX5V7mnljKVO0NUdFIY4fAgWN0ZI9wmHvJeTwo5ctuZ3QCMySreyL+93PdLc
X-Received: by 2002:a05:6000:2281:b0:4d3:292:215e with SMTP id ffacd0b85a97d-4d3029221a4mr21654451f8f.13.1796662584198;
        Mon, 07 Dec 2026 08:56:24 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:23 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:55 +0300
Subject: [PATCH 07/19] clk: mediatek: Add MT6895 infracfg_ao clock support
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
Message-Id: <20261207-clk-mt6895-v1-7-50b3bea13c96@gmail.com>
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

Add the driver for the MT6895 infracfg_ao clock gates and for its
resets of the thermal controller.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Makefile              |   3 +-
 drivers/clk/mediatek/clk-mt6895-infra_ao.c | 131 +++++++++++++++++++++++++++++
 2 files changed, 133 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 1a7edafe622a..9a280915976f 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -34,7 +34,8 @@ obj-$(CONFIG_COMMON_CLK_MT6797_IMGSYS) += clk-mt6797-img.o
 obj-$(CONFIG_COMMON_CLK_MT6797_MMSYS) += clk-mt6797-mm.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
-obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
+obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
+				   clk-mt6895-infra_ao.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-infra_ao.c b/drivers/clk/mediatek/clk-mt6895-infra_ao.c
new file mode 100644
index 000000000000..947eae383201
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-infra_ao.c
@@ -0,0 +1,131 @@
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
+static const struct mtk_gate_regs ifrao0_cg_regs = {
+	.set_ofs = 0x80,
+	.clr_ofs = 0x84,
+	.sta_ofs = 0x90,
+};
+
+static const struct mtk_gate_regs ifrao1_cg_regs = {
+	.set_ofs = 0x88,
+	.clr_ofs = 0x8c,
+	.sta_ofs = 0x94,
+};
+
+static const struct mtk_gate_regs ifrao2_cg_regs = {
+	.set_ofs = 0xa4,
+	.clr_ofs = 0xa8,
+	.sta_ofs = 0xac,
+};
+
+static const struct mtk_gate_regs ifrao3_cg_regs = {
+	.set_ofs = 0xc0,
+	.clr_ofs = 0xc4,
+	.sta_ofs = 0xc8,
+};
+
+static const struct mtk_gate_regs ifrao4_cg_regs = {
+	.set_ofs = 0xe0,
+	.clr_ofs = 0xe4,
+	.sta_ofs = 0xe8,
+};
+
+#define GATE_IFRAO0(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &ifrao0_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_setclr)
+
+#define GATE_IFRAO1(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &ifrao1_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_setclr)
+
+#define GATE_IFRAO2(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &ifrao2_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_setclr)
+
+#define GATE_IFRAO3(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &ifrao3_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_setclr)
+
+#define GATE_IFRAO4(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &ifrao4_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_setclr)
+
+static const struct mtk_gate ifrao_clks[] = {
+	/* IFRAO0 */
+	GATE_IFRAO0(CLK_IFRAO_THERM, "ifrao_therm", "axi_sel", 10),
+	/* IFRAO1 */
+	GATE_IFRAO1(CLK_IFRAO_CCIF1_AP, "ifrao_ccif1_ap", "axi_sel", 12),
+	GATE_IFRAO1(CLK_IFRAO_CCIF1_MD, "ifrao_ccif1_md", "axi_sel", 13),
+	GATE_IFRAO1(CLK_IFRAO_CCIF_AP, "ifrao_ccif_ap", "axi_sel", 23),
+	GATE_IFRAO1(CLK_IFRAO_CCIF_MD, "ifrao_ccif_md", "axi_sel", 26),
+	/* IFRAO2 */
+	GATE_IFRAO2(CLK_IFRAO_CLDMA_BCLK, "ifrao_cldma_bclk", "axi_sel", 3),
+	GATE_IFRAO2(CLK_IFRAO_CQ_DMA, "ifrao_cq_dma", "axi_sel", 27),
+	/* IFRAO3 */
+	GATE_IFRAO3(CLK_IFRAO_CCIF5_MD, "ifrao_ccif5_md", "axi_sel", 10),
+	GATE_IFRAO3(CLK_IFRAO_CCIF2_AP, "ifrao_ccif2_ap", "axi_sel", 16),
+	GATE_IFRAO3(CLK_IFRAO_CCIF2_MD, "ifrao_ccif2_md", "axi_sel", 17),
+	GATE_IFRAO3(CLK_IFRAO_FBIST2FPC, "ifrao_fbist2fpc", "msdc30_1_sel", 24),
+	GATE_IFRAO3(CLK_IFRAO_DPMAIF_MAIN, "ifrao_dpmaif_main",
+		    "dpmaif_main_sel", 26),
+	GATE_IFRAO3(CLK_IFRAO_CCIF4_MD, "ifrao_ccif4_md", "axi_sel", 29),
+	/* IFRAO4 */
+	GATE_IFRAO4(CLK_IFRAO_DPMAIF_26M, "ifrao_dpmaif_26m", "clk26m", 17),
+};
+
+static u16 ifrao_rst_ofs[] = {
+	INFRA_RST0_SET_OFFSET,
+	INFRA_RST4_SET_OFFSET,
+};
+
+static u16 ifrao_rst_idx_map[] = {
+	[MT6895_INFRA_RST0_THERM_CTRL_SWRST] = 0 * RST_NR_PER_BANK + 0,
+	[MT6895_INFRA_RST4_THERM_CTRL_MCU_SWRST] = 1 * RST_NR_PER_BANK + 12,
+};
+
+static const struct mtk_clk_rst_desc ifrao_rst_desc = {
+	.version = MTK_RST_SET_CLR,
+	.rst_bank_ofs = ifrao_rst_ofs,
+	.rst_bank_nr = ARRAY_SIZE(ifrao_rst_ofs),
+	.rst_idx_map = ifrao_rst_idx_map,
+	.rst_idx_map_nr = ARRAY_SIZE(ifrao_rst_idx_map),
+};
+
+static const struct mtk_clk_desc ifrao_desc = {
+	.clks = ifrao_clks,
+	.num_clks = ARRAY_SIZE(ifrao_clks),
+	.rst_desc = &ifrao_rst_desc,
+};
+
+static const struct of_device_id of_match_clk_mt6895_infra_ao[] = {
+	{ .compatible = "mediatek,mt6895-infracfg-ao", .data = &ifrao_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_infra_ao);
+
+static struct platform_driver clk_mt6895_infra_ao_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-infra_ao",
+		.of_match_table = of_match_clk_mt6895_infra_ao,
+	},
+};
+module_platform_driver(clk_mt6895_infra_ao_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 infrastructure clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


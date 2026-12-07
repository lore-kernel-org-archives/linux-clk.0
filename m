Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662634;
	b=YQ6OVs57P2uzWqRNFAzmdbYRFDSosxQm2Xumw9o1cJLbD/zxEnrPlxQjH8Cis5mmkrUd
	 FpEZcYNdkPHg1iNhUUFPnDA05jROipZ8G1hCzJpjbp2CYmI0FCGN4paLNaS32WHcfUaqO
	 o214yZ2WVnnNF0xA0qFSTXqC7NQUhsvqlE4esduyB8llwxClaJz0ibxHlIAIcLdhwGUPL
	 soZCsFNv3wTekm9yVRTFpcPLnvqKgCb52DzWgJMz71fw+zZD05P9NK2y7FWWfj+wrliCI
	 vlGwWXTWKyk/C+BQRcqLSK1TyZyyeIIMaP4DtFPa9Fk75LoaI8s3MhrRAIWo5IfbZww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=+Pk+9yZ9WW9okmuMYLGLEDSF9ASCQyPyuZVmsy+lX5s=;
	b=LrQFpwRqz8g1bVgqr0r1KBUtyrwtdedA9aDxHpoBSMNaF6n2N92t3zQPsuLGLPi7B6Ls
	 U6cCdjib174rABYm/F+MnA1/xBygTKudz7ROZUfAHFa2Vmgde/4ZkDoLSIejOO16gx3Cs
	 13PiIitfX71IgK8kweL1PRByfEjRHCzlAXTgopdf/jTFCLIdCXq27RPqaMXVU2sl8Iqj+
	 FyWfV/Dn0SD7NVayKRWFCsQGKEFtFd+s11pRApURZ/4cTLTiUJs7FqJVBx4GDyQh70j7v
	 LlHR/G7alz41FOoDAj0yEviqvlRuIfry7C/dAbIoUXB8NHh/+wU872qOHfRP9AVUDvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b1klydj1;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DB8606A683
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 16:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DB8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b1klydj1
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1610464f8f.1
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 08:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662632; x=1797267432; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Pk+9yZ9WW9okmuMYLGLEDSF9ASCQyPyuZVmsy+lX5s=;
        b=b1klydj1OyI5NFJ3H/Oti9GnDqJi0IIwXjl7O5IFPt/GTN9xsf6Hs2T+yCdAbdJ+ig
         SB27sL+mV7J65gOcaWv/q0x1bBm4kUH9+M3ShyzzR32/NQSueCOxC3wkdsNHUCyYkf7R
         oG0Wll8zXiDcOtrbNeQwpKnmRBfLSxDp2gb36prrZTR7J6MOAz2NpobAW6E1q4Ht5XsE
         XP6igWurZhBsjnHIPDaYDeNG7VQlSpAu18dWIACcqiJ3A+aC7IH/DngmNqwSxQAjbf9d
         Yl4mpfulDYO67RU23kUmNfv6tBAcHXlCNg2qInKvOrM4VrgJ1oEIHooH/BvrIdG6EjXD
         zd7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662632; x=1797267432;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Pk+9yZ9WW9okmuMYLGLEDSF9ASCQyPyuZVmsy+lX5s=;
        b=pWNyoztXOopPmIe8ikO49sp7dRwuZuvO71eJzUfTjzYLoR2ao5hbdtG1n7Bvpu1+O4
         WsgpaWA2GLeEgYy/77t+TnuFDrW1g7hTI9tCTw23DeAHlTEHX9nfO/84fIIf4BtaMhAJ
         +Rip37l5HCLp4OdX9uxD9H0clyd04thm58/IfdMJXI6oXDtH28QYIPw027jAc4+4ARW9
         V2Y++G3FH7EpPwqweAOdyHCyVsQkV3J1Fx1NxZat9kVIVJp515EZz8lhhNleilFlRDnj
         fWzQO/1IqQGitZ/6CXk1tWZT0iPcWtjZXbvsIXKM/dzLgKKKerkqOVEL3XH/qXWac5WQ
         6olg==
X-Gm-Message-State: AB4q+uE8isI16+ZaAoqK+kfgVT8Fh7Dj3sa48QHyeSWc3slq3CR+ufcc
	s+GfXeBAz0u6wjTXFkIRj2O/6vGupDi+gTooBNee5f02XtOgRwx1xhfz
X-Gm-Gg: AZFdTZdZ6oFBYwzss/IRzwll2nLzXili3TvHnGw4koUiLBMaINxzQ4aDxtEkeWH2Mr0
	qv8kfq8tWW5spXo2OD73wkV/kl8RA0TIHNxC3dmwKcTLPcUuc8uRDxJDbDU0OeG1tKgQXQ5fleZ
	6F1rJZm3RQAz//Q+pnGaFy44eCuw67NrZTMCHgaWCGg1xQ+M1yTgYxecOoL/9FSDQLmzyPNrV7R
	wq/BYURRSGCG3UydKpbB2TB/0ZO7lyHN7JKp95FF9jGbX8Hfr0Q0zR0Pa8h6Fz8AufCGvN/8qML
	W9E2M7kAYL6HMjfxgMFUx+arQJWN8AOrFNR1mkYF0iaw5rEjfdTRqiMK2cLf3eSZOwOnOjPfdle
	UkFshdFuQ+4kM+NQ7lKLNLODm5HKh6pYYHDup3hPO4jT9z3uudUTbv60itGUukKSx7C0BFVnOLB
	wBof+AqKM6xfphz7bdFZbucmt1sr4FMN1xxIZRfa9l5OpTl3JaDgxERumjYvLZK9Mkn6Vdp14Xx
	hVNjntWcajh41+IF5eD9iH7fb8RxGcPQuxULlcMp3NPU3qFZHnKX8TjDvDwdQLrnjImxZ78Qst2
	nNJ1omLE1S6IZH9iZBxw5MDTryjELYy0Vz/9Ydcmt1HvAbOZi/2QgVfrZJSz1sOQ4F3g4NMo
X-Received: by 2002:a05:6000:2904:b0:48e:d7c:4bc8 with SMTP id ffacd0b85a97d-4d1e291e0a9mr23043837f8f.7.1796662631752;
        Mon, 07 Dec 2026 08:57:11 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.57.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:57:11 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:07 +0300
Subject: [PATCH 19/19] clk: mediatek: Add MT6895 vencsys clock support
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
Message-Id: <20261207-clk-mt6895-v1-19-50b3bea13c96@gmail.com>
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

Add support for the clock gates of the two MT6895 video encoder blocks,
vencsys and vencsys_c1. These gates enable their clock when the bit is
set. The gate registers can only be accessed while the VEN power domain
of the block is on, so use runtime PM.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig           |  7 +++
 drivers/clk/mediatek/Makefile          |  1 +
 drivers/clk/mediatek/clk-mt6895-venc.c | 80 ++++++++++++++++++++++++++++++++++
 3 files changed, 88 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index f451d5a713af..9e2488b23b97 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -446,6 +446,13 @@ config COMMON_CLK_MT6895_VDECSYS
 	help
 	  This driver supports MediaTek MT6895 video decoder clocks.
 
+config COMMON_CLK_MT6895_VENCSYS
+	tristate "Clock driver for MediaTek MT6895 vencsys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 video encoder clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 504f1be13768..23976df49b5e 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -46,6 +46,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MMSYS) += clk-mt6895-mminfra.o clk-mt6895-mmsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_UFSSYS) += clk-mt6895-ufs.o
 obj-$(CONFIG_COMMON_CLK_MT6895_VDECSYS) += clk-mt6895-vdec.o
+obj-$(CONFIG_COMMON_CLK_MT6895_VENCSYS) += clk-mt6895-venc.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-venc.c b/drivers/clk/mediatek/clk-mt6895-venc.c
new file mode 100644
index 000000000000..1639993423c6
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-venc.c
@@ -0,0 +1,80 @@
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
+static const struct mtk_gate_regs venc_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x0,
+};
+
+#define GATE_VENC(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &venc_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr_inv, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate venc_clks[] = {
+	GATE_VENC(CLK_VEN1_CKE0_LARB, "ven1_cke0_larb", "venc_sel", 0),
+	GATE_VENC(CLK_VEN1_CKE1_VENC, "ven1_cke1_venc", "venc_sel", 4),
+	GATE_VENC(CLK_VEN1_CKE2_JPGENC, "ven1_cke2_jpgenc", "venc_sel", 8),
+	GATE_VENC(CLK_VEN1_CKE3_JPGDEC, "ven1_cke3_jpgdec", "venc_sel", 12),
+	GATE_VENC(CLK_VEN1_CKE4_JPGDEC_C1, "ven1_cke4_jpgdec_c1",
+		  "venc_sel", 16),
+	GATE_VENC(CLK_VEN1_CKE5_GALS, "ven1_cke5_gals", "venc_sel", 28),
+	GATE_VENC(CLK_VEN1_CKE6_GALS_SRAM, "ven1_cke6_gals_sram",
+		  "venc_sel", 31),
+};
+
+static const struct mtk_gate venc_c1_clks[] = {
+	GATE_VENC(CLK_VEN2_CKE0_LARB, "ven2_cke0_larb", "venc_sel", 0),
+	GATE_VENC(CLK_VEN2_CKE1_VENC, "ven2_cke1_venc", "venc_sel", 4),
+	GATE_VENC(CLK_VEN2_CKE2_JPGENC, "ven2_cke2_jpgenc", "venc_sel", 8),
+	GATE_VENC(CLK_VEN2_CKE3_JPGDEC, "ven2_cke3_jpgdec", "venc_sel", 12),
+	GATE_VENC(CLK_VEN2_CKE4_JPGDEC_C1, "ven2_cke4_jpgdec_c1",
+		  "venc_sel", 16),
+	GATE_VENC(CLK_VEN2_CKE5_GALS, "ven2_cke5_gals", "venc_sel", 28),
+	GATE_VENC(CLK_VEN2_CKE6_GALS_SRAM, "ven2_cke6_gals_sram",
+		  "venc_sel", 31),
+};
+
+static const struct mtk_clk_desc venc_desc = {
+	.clks = venc_clks,
+	.num_clks = ARRAY_SIZE(venc_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct mtk_clk_desc venc_c1_desc = {
+	.clks = venc_c1_clks,
+	.num_clks = ARRAY_SIZE(venc_c1_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct of_device_id of_match_clk_mt6895_venc[] = {
+	{ .compatible = "mediatek,mt6895-vencsys", .data = &venc_desc },
+	{ .compatible = "mediatek,mt6895-vencsys-c1", .data = &venc_c1_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_venc);
+
+static struct platform_driver clk_mt6895_venc_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-venc",
+		.of_match_table = of_match_clk_mt6895_venc,
+	},
+};
+module_platform_driver(clk_mt6895_venc_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 vencsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


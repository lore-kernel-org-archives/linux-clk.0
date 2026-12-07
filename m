Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662598;
	b=z8AoXsR+pzOKET5KaZfwc0z7HT0ZVBoXP15GwUPjuflvB6ghZ7uPIovgH7vQBSkEf0lF
	 5496pW2rWipfgpKr9D9qUJG6TcQNK6/bq1C3hW7eOlyivXCMSbp3VpPYyNJ4Xf8Xs7IgR
	 d/uAvKNvG7yFn3HoKhSo2DgU1wyWh3qmqf+Gh79kkGBPTcZjtcLCxZCpdl9jZiIbCTwpY
	 r+LW+xApBLGtxU01eSZZcas5gP39J1ZGOg4n3hNZ6gsyodHzhktQE7aQ88JBQD3JA7EVn
	 Femi30fielY0juM4LKFcF8ZbJEVuHdLd5JWUCoAcg6Ir4EC7eR4y/tQsq4jP+N7P7Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=DAohlkEfAqnjXVK5BMnvp3dwXgVEMDztLTub3/m1+p4=;
	b=R5+ngs+2nPf/8yk3JAsAWv/VpRnWTaN9MSJp8/L3rLHmJ7vt4c+CBOV7fG/NVqJxyKai
	 zNqFRfyOFDpILw9rFzr/v2QeWNgEcnp2HfCtplGfKGDeJJpAtZQPkRzq0S/7YP8/sa6Nd
	 9A7uK09CQqrofuDxyKF86p+aKwp73a8zhd8qD+ojl48UrtW4Hef+Y/gJFdjxtp1Bhv7oC
	 Yc9UBNgEZxtQe0Yj583nZLsdsY0zjVbCDdinUmgMMtfupyDhP6ELq9v0CZfX8qHczleby
	 LaX1AlXNu0zvyn2VPUgB8sHGa1hO7+QdVDDZq3c7I0efWXR7sOznEe57w24SAMEA9OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kz4bGT+r;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8375606A321
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 16:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8375606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kz4bGT+r
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48dee593f18so3778180f8f.3
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 08:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662596; x=1797267396; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DAohlkEfAqnjXVK5BMnvp3dwXgVEMDztLTub3/m1+p4=;
        b=kz4bGT+rwT5bgfo2Pvl+q0P87fGA6utJlAUFiDsF8eMOwHZTgpOSUPr4unQd3inTI6
         w3pGC0Md+t4sXejPkXCOVCtMVwJJw1rWBqmwwFoN6Aair6mmjExBoWvHpHO9PZlbVTeG
         YzBLkSQqm/50eD2aBiITe/VpWb9femsQAMEEU56Md67+kKn5i/sQ3uhAo0dyZZ98w9BS
         hY4ZDDoTv9zuVNWtJ8H6npYtUh7aPVXyxyci2/8wDGAT1ARRSrw72+E9kqxAXBFlYgDW
         jQCh4Hsudvet2Q3w/lofQADeyFe/hwR98APclWA5V8U3tdMDkzm8cjST5ZauJ5im5vbG
         Fq5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662596; x=1797267396;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DAohlkEfAqnjXVK5BMnvp3dwXgVEMDztLTub3/m1+p4=;
        b=GJE/Uz9viDuJA3aSHhmIXyLF4vpxJQEc1/HyfZ1QSJozST/5rdW6w7QDQ0Z5QdTnlm
         Tku7Dh235H+vpPXQtpoyVGTPiK3zFzp3P4SdmsrfjYCiy+RFfrLanWOXKM0q0bgs2NfS
         j52DoEVfHTAI41t2qOqpb9zH99Bkujl60exOFYUFQjZeUzhTysmht/CoJ4fxNKux9rF7
         jHrJCn93W7jzLIfGR+PXp37gUZasg5t/H8Juv+lwQ7hZ0KdESwjdp3J/jDRL5YBogKJM
         +UYnoQ1JxyXZaXf/8H+d9Rlv1HvnC6TDZWChD2FN+rYo6Ov4mAZ+na3rWnj8iOjn6+7t
         CgaA==
X-Gm-Message-State: AB4q+uE0o0ACEZztlVrckdFpjHSvLQOD9/HZ3uT6FB/U8MkOFCfY1zUj
	SF+vHmQPoUABXxq3OicZt1Nki6PVPMqVEcyJPtncht/YGoqkVOA0zdnK
X-Gm-Gg: AZFdTZdzxV0ivVktW3WysvXQrbj6m6dez6lNABTHOsoML+y1Emdrx5PdVMXINO6hv0u
	8hg3myJ7Beckk9D4fPBhSqv1RMHc1/W985ZvdBFlyOR2EKCTxOWWmgLM0UTeTE3yk9LBipzyfvY
	/Siffb+EZUDfXTPEJ4Z+ydOVd6sPeeS4PLvf11YWqexgh/fCYU215SnQ0k/SL6dwssUd0OxZ1XB
	/BiN1gQf3cqoULjVrUKy0ZZFTrpJEpHCDryQHc0gqdBlWxxhvpjEdy7cgC7UFnRQUvVC99FsYxp
	Gk8iEgJPwpcIjjO5cBcwtEz2TF68E2kaJkPkgjYXYwhCW5hamVP9qncDpraiS5QwFSikfo7svd5
	rOEWqvbm6ji91LpG+acyi39rMS08YQk/13yEGwaWbQV9hx72hcjtaRjEV7uyX1Mcd6HuK2de0dy
	kx9OQ/Ioj65OybLgI/xw0r2XbvkbUKjN/Tj78SXfJpmmZoKFL5wQdpgXG20RXZfA5jTDQbTmFBo
	1jamUvBvmEmRVpyScVl1ro8ngr4dCuJwZoIYcaUJGmxH7ktNDlfh7CWikSjxBJaCzRWppPriD3G
	G/b9IUtQmRZFPDnp9M1b8mvTyH002+gN+MBPVarPfjOoCb1liAiM53OilCXO5eGpNMxilCWT5/d
	zocjjMmc5Q3op1+8RLg==
X-Received: by 2002:adf:e008:0:20b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4d1e291e0e9mr16270731f8f.8.1796662596330;
        Mon, 07 Dec 2026 08:56:36 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:35 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:58 +0300
Subject: [PATCH 10/19] clk: mediatek: Add MT6895 vlpckgen clock support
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
Message-Id: <20261207-clk-mt6895-v1-10-50b3bea13c96@gmail.com>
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

Add the driver for the muxes of the MT6895 VLP clock generator, which
feed the SCP, SSPM, SPMI and PMIC wrapper blocks among others.

The vendor kernel for MT6895 references the GPT bus clock mux in
VLP_CLK_CFG_0 and the APEINT 66M mux in VLP_CLK_CFG_3, but does not
describe them. Take their layout and parents from the vendor driver
for MT6983, whose other VLP muxes mostly match those of MT6895. On the
stock firmware the frequency meter agrees with the selected inputs:
26 MHz for the GPT bus clock on input 0, and 65.2 MHz for APEINT 66M
on input 2, osc_d4 of the 260 MHz ULPOSC.

vlp_scp_spi_sel is described with a 2-bit field like vlp_scp_iic_sel:
both have the same four parents, which the 1-bit field in the vendor
driver could not select.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Makefile              |   3 +-
 drivers/clk/mediatek/clk-mt6895-vlpckgen.c | 189 +++++++++++++++++++++++++++++
 2 files changed, 191 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index c902531fae24..2cd1f94b0510 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -35,7 +35,8 @@ obj-$(CONFIG_COMMON_CLK_MT6797_MMSYS) += clk-mt6797-mm.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
-				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o
+				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
+				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
diff --git a/drivers/clk/mediatek/clk-mt6895-vlpckgen.c b/drivers/clk/mediatek/clk-mt6895-vlpckgen.c
new file mode 100644
index 000000000000..17c662935117
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-vlpckgen.c
@@ -0,0 +1,189 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-mtk.h"
+#include "clk-mux.h"
+
+static DEFINE_SPINLOCK(mt6895_clk_vlp_lock);
+
+static const char * const vlp_scp_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d4",
+	"univpll_d3",
+	"mainpll_d3",
+	"univpll_d6",
+	"apll1",
+	"mainpll_d4",
+	"mainpll_d7",
+	"osc_d10"
+};
+
+static const char * const vlp_pwrap_ulposc_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"osc_d7",
+	"osc_d8",
+	"osc_d16"
+};
+
+static const char * const vlp_dxcc_vlp_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d4_d2",
+	"mainpll_d4_d4",
+	"mainpll_d4_d8",
+	"osc_d10"
+};
+
+static const char * const vlp_spmi_parents[] = {
+	"tck_26m_mx9_ck",
+	"clk13m",
+	"osc_d8",
+	"osc_d10",
+	"osc_d16",
+	"osc_d7",
+	"clk32k",
+	"mainpll_d7_d8",
+	"mainpll_d6_d8",
+	"mainpll_d5_d8"
+};
+
+static const char * const vlp_pwm_vlp_parents[] = {
+	"osc_d10",
+	"osc_d4",
+	"clk32k",
+	"tck_26m_mx9_ck"
+};
+
+static const char * const vlp_axi_vlp_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"osc_d2",
+	"mainpll_d7_d4",
+	"mainpll_d7_d2"
+};
+
+static const char * const vlp_oscd10_26m_parents[] = {
+	"osc_d10",
+	"tck_26m_mx9_ck"
+};
+
+static const char * const vlp_26m_oscd10_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10"
+};
+
+static const char * const vlp_apeint_66m_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"osc_d4"
+};
+
+static const char * const vlp_sspm_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"mainpll_d5_d2",
+	"ulposc",
+	"mainpll_d7"
+};
+
+static const char * const vlp_scp_iic_spi_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d7_d2",
+	"mainpll_d5_d4",
+	"osc_d10"
+};
+
+static const struct mtk_mux vlp_ck_muxes[] = {
+	/* VLP_CLK_CFG_0 */
+	MUX_GATE_CLR_SET_UPD(CLK_VLP_SCP_SEL, "vlp_scp_sel",
+			     vlp_scp_parents, 0x008, 0x00c, 0x010,
+			     0, 4, 7, 0x004, 0),
+	MUX_CLR_SET_UPD(CLK_VLP_PWRAP_ULPOSC_SEL, "vlp_pwrap_ulposc_sel",
+			vlp_pwrap_ulposc_parents, 0x008, 0x00c, 0x010,
+			8, 3, 0x004, 1),
+	MUX_CLR_SET_UPD(CLK_VLP_GPT_BCLK_SEL, "vlp_gpt_bclk_sel",
+			vlp_26m_oscd10_parents, 0x008, 0x00c, 0x010,
+			16, 1, 0x004, 2),
+	MUX_CLR_SET_UPD(CLK_VLP_DXCC_VLP_SEL, "vlp_dxcc_vlp_sel",
+			vlp_dxcc_vlp_parents, 0x008, 0x00c, 0x010,
+			24, 3, 0x004, 3),
+	/* VLP_CLK_CFG_1 */
+	MUX_CLR_SET_UPD(CLK_VLP_SPMI_P_SEL, "vlp_spmi_p_sel",
+			vlp_spmi_parents, 0x014, 0x018, 0x01c,
+			0, 4, 0x004, 4),
+	MUX_CLR_SET_UPD(CLK_VLP_SPMI_M_SEL, "vlp_spmi_m_sel",
+			vlp_spmi_parents, 0x014, 0x018, 0x01c,
+			8, 4, 0x004, 5),
+	MUX_CLR_SET_UPD(CLK_VLP_DVFSRC_SEL, "vlp_dvfsrc_sel",
+			vlp_26m_oscd10_parents, 0x014, 0x018, 0x01c,
+			16, 1, 0x004, 6),
+	MUX_CLR_SET_UPD(CLK_VLP_PWM_VLP_SEL, "vlp_pwm_vlp_sel",
+			vlp_pwm_vlp_parents, 0x014, 0x018, 0x01c,
+			24, 2, 0x004, 7),
+	/* VLP_CLK_CFG_2 */
+	MUX_CLR_SET_UPD(CLK_VLP_AXI_VLP_SEL, "vlp_axi_vlp_sel",
+			vlp_axi_vlp_parents, 0x020, 0x024, 0x028,
+			0, 3, 0x004, 8),
+	MUX_CLR_SET_UPD(CLK_VLP_DBGAO_26M_SEL, "vlp_dbgao_26m_sel",
+			vlp_oscd10_26m_parents, 0x020, 0x024, 0x028,
+			8, 1, 0x004, 9),
+	MUX_CLR_SET_UPD(CLK_VLP_SYSTIMER_26M_SEL, "vlp_systimer_26m_sel",
+			vlp_26m_oscd10_parents, 0x020, 0x024, 0x028,
+			16, 1, 0x004, 10),
+	MUX_CLR_SET_UPD(CLK_VLP_SSPM_SEL, "vlp_sspm_sel",
+			vlp_sspm_parents, 0x020, 0x024, 0x028,
+			24, 3, 0x004, 11),
+	/* VLP_CLK_CFG_3 */
+	MUX_CLR_SET_UPD(CLK_VLP_SSPM_F26M_SEL, "vlp_sspm_f26m_sel",
+			vlp_26m_oscd10_parents, 0x02c, 0x030, 0x034,
+			0, 1, 0x004, 12),
+	MUX_CLR_SET_UPD(CLK_VLP_APEINT_66M_SEL, "vlp_apeint_66m_sel",
+			vlp_apeint_66m_parents, 0x02c, 0x030, 0x034,
+			8, 2, 0x004, 13),
+	MUX_CLR_SET_UPD(CLK_VLP_SRCK_SEL, "vlp_srck_sel",
+			vlp_26m_oscd10_parents, 0x02c, 0x030, 0x034,
+			16, 1, 0x004, 14),
+	MUX_CLR_SET_UPD(CLK_VLP_SRAMRC_SEL, "vlp_sramrc_sel",
+			vlp_26m_oscd10_parents, 0x02c, 0x030, 0x034,
+			24, 1, 0x004, 15),
+	/* VLP_CLK_CFG_4 */
+	MUX_CLR_SET_UPD(CLK_VLP_SCP_SPI_SEL, "vlp_scp_spi_sel",
+			vlp_scp_iic_spi_parents, 0x038, 0x03c, 0x040,
+			0, 2, 0x004, 16),
+	MUX_CLR_SET_UPD(CLK_VLP_SCP_IIC_SEL, "vlp_scp_iic_sel",
+			vlp_scp_iic_spi_parents, 0x038, 0x03c, 0x040,
+			8, 2, 0x004, 17),
+};
+
+static const struct mtk_clk_desc vlpck_desc = {
+	.mux_clks = vlp_ck_muxes,
+	.num_mux_clks = ARRAY_SIZE(vlp_ck_muxes),
+	.clk_lock = &mt6895_clk_vlp_lock,
+};
+
+static const struct of_device_id of_match_clk_mt6895_vlpck[] = {
+	{ .compatible = "mediatek,mt6895-vlpckgen", .data = &vlpck_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_vlpck);
+
+static struct platform_driver clk_mt6895_vlpck_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-vlpck",
+		.of_match_table = of_match_clk_mt6895_vlpck,
+	},
+};
+module_platform_driver(clk_mt6895_vlpck_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 VLP clock generators driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


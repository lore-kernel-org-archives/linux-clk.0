Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449722;
	b=ky8I7U/LszrMSUugJD2LKSMD+IR0BkyDLKloU/XhJSAnDeLMykPxgPlLKxdZtVX86Q6X
	 uzHam/4C91/7hNEpyQVGXhNPVyLzsF++YLVe8QTG/RYCEGSvWIDcbwNGAV61cwLCputXv
	 YL+BTgG3fwHcIq3VolFt1LoL2QfWHQVxKABfkxB1x82jzsgRvuDwEv/UE/fpJUIQneXwN
	 KqKZu8DRZKjPNbb8Rtq54pOao1xZKsfAodlBKpyB0xFiRY1Y1LURgIiSwZx56LI5rkYtS
	 g42HRabiyjOo+9wtbgl6/Jneto8Mq4UFU8wwH9qX8/de6yQGUF5HiZsvGiPl4oMs1Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449722;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e7m3N356bz8tPSUV/umLqG+DAk6B/2DCfvY5L7SCCUk=;
	b=BXYF/nlu3KF1vtouK+UygUfQxcgssnnan5uk8pcKeUT/TEkSY2fuPtqjZ63acaWVNwjL
	 jeWAe/V584XW3G0eMhzlESzY0+ePnvcCvFKjqePyqOKgq8B77GG3/M2mCpzPfnfE/a8CP
	 83HbSjI/jkhjTnCRyIzR/AONAUkXRNrG9gNPeJcub6MSoOBjtM71LHnsWnirE/pFWOagN
	 SKwYNm8lqZCU5K9H8KAH03c7BK0rCzYxmKT0RZAVZQ8sZ8l4xzYVojATpo1JRSrpcoeYr
	 ccu+vzCvm7gIsA810z2VrgE8URRExXopCbIyXe92rdRCP5OL01B45Gq5r+TUOEWJTjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j291BEkO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3F3606A332;
	Wed, 16 Dec 2026 19:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j291BEkO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797449721;
	b=suSv2Cqaz5LQAuSRJh/836oBXSB/YIOQ7oQfoNTOfLhNL+ROsLhb++QI1Hth0P0cFqIq
	 RxctGs69DcV+bFCr/8bzsHZlaxH5k/tsEp1Aa4habJCbKr2BNKoFq/sPL0Zg964IhYSHP
	 A4ah+YZRkVglRxUrLxebdRktaFPsT2s4FhqAq57P/OKXC9qHyl0Mv+JuvJW6B9ylv4stS
	 ixg9vZHaMZJg+dKQ8xcIGQGbmNpBNRkexxrCIm5Ur7Rri+X9T8p5rlYzL1vhBYdxVVaXs
	 +VzmrduaJBxkOvIPvHmgJuellzvPXVAT4UrOHDE+fi0VmIXDeETSB+EZraAxMDu0CNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797449721;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e7m3N356bz8tPSUV/umLqG+DAk6B/2DCfvY5L7SCCUk=;
	b=v91EB3HtuHuqFoGzxpzv6EwNwzng6RN7Rm5yKCukFJf70/4KQ4i/HON08uqvmyjjySR0
	 GqQl04b75x7zOCOd8GEDTatOEFtaO8sHfgjAX5jURPmvXFHWnenZBD1h6JughcHMh1Icl
	 U4rgdEJM0vcu8PqFegtZfBn1ZNXU/btLKe14+uYTwBtJRjEVVGXJ1jEbv1fXuzUhn0rVQ
	 5nekF1tX83rUP/LJaEgub3MJKSUDN/oDVJGW+W3U1BfbxBae92gUMypi2bbGmub4OQc7d
	 8jVUwde93SGon4ulxiygWRDsD3v2xPBKWVNUfYeAL8sT1GUCk7r5ajkuScVsIhlSSFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2C7851F01565;
	Wed, 16 Dec 2026 19:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449721;
	bh=e7m3N356bz8tPSUV/umLqG+DAk6B/2DCfvY5L7SCCUk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j291BEkOWfV1QQPTj1F6ktL0N3WUQYTk/EkCtgqWyIS1bFxXOJwwHhSOfVVm6voJC
	 DejMrWSA/kOWvBfZ18AxFR66L8dicin/f0RZJ27oaoX3mxzNyAkdQZ7jxdrtGPd+Fn
	 E7o/M59mTzBeaRWpn2cmTonjs9xk6LR4RCz9/o9Qvym5kLbZolkS9cyGpvNDN99Sou
	 l1+iEXaQSLOZFcXYjXSFtSc9oi5c9uMNM53wz8zsVtaRTvxTOsMboFI7zv9Beea0Lc
	 s1DPE5GnEvwxzeSmkLie5pddOnC/BbX4L2Lj1i5A4tld4qyEbh0/aE0E8hTa5JeNoj
	 3CD5SLvNAFLMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD03B5489F;
	Wed, 16 Dec 2026 19:35:19 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Thu, 17 Dec 2026 01:05:19 +0530
Subject: [PATCH v2 3/4] clk: mediatek: Add MT6983 I2C, UFS and audio clock
 controllers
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
Message-Id: <20261217-aries-clk-v2-3-812507bed2a1@yahoo.com>
References: <20261217-aries-clk-v2-0-812507bed2a1@yahoo.com>
In-Reply-To: <20261217-aries-clk-v2-0-812507bed2a1@yahoo.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Eugen Hristev <ehristev@kernel.org>, 
 Chun-Jie Chen <chun-jie.chen@mediatek.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, phone-devel@vger.kernel.org, 
 Roman Vivchar <rva333@protonmail.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797449716; l=13394;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=ubETYwJSDmTWf62ihMkTdQQDnksSAvoN1WZmf/zE/xo=;
 b=kuOJQS4BN1X+TdBffYmsx8xEoEXTowM1yVB0NA0cb/XPh6NbOdEshIKzXQUHMTKBR3sbrKVjz
 tDdXlOsY8cJARbF2BzAXBfTWyOnihGCb0GThq8WJs64FedKaSEDDxSV
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the clock drivers for the MT6983 imp_iic_wrap I2C controller gates,
the ufscfg_ao and ufscfg_pdn UFS host controller resets, and the audsys
audio front end gates. The ufscfg blocks also hold clock gates, which the
MediaTek kernel does not describe on this SoC: only their resets are
registered for now.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/clk/mediatek/Kconfig                   |  31 +++++++
 drivers/clk/mediatek/Makefile                  |   3 +
 drivers/clk/mediatek/clk-mt6983-aud.c          | 107 +++++++++++++++++++++++++
 drivers/clk/mediatek/clk-mt6983-imp_iic_wrap.c |  82 +++++++++++++++++++
 drivers/clk/mediatek/clk-mt6983-ufs.c          |  70 ++++++++++++++++
 5 files changed, 293 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index bc57ba373bb3..327aec40ff7e 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -384,6 +384,37 @@ config COMMON_CLK_MT6983
 	  They are needed by nearly every peripheral of the SoC, so say Y
 	  here when building a kernel for an MT6983 based device.
 
+config COMMON_CLK_MT6983_AUDSYS
+	tristate "Clock driver for MediaTek MT6983 audsys"
+	depends on COMMON_CLK_MT6983
+	default COMMON_CLK_MT6983
+	help
+	  This driver supports the clock gates of the MediaTek MT6983
+	  audio subsystem, which feed the audio front end, its interfaces
+	  and the audio codec connection.
+	  Say Y or M here if you want audio on an MT6983 based device.
+
+config COMMON_CLK_MT6983_IMP_IIC_WRAP
+	tristate "Clock driver for MediaTek MT6983 imp_iic_wrap"
+	depends on COMMON_CLK_MT6983
+	default COMMON_CLK_MT6983
+	help
+	  This driver supports the clock gates of the MediaTek MT6983
+	  IMP IIC wrappers, which feed the I2C controllers of the SoC.
+	  Most boards have their PMIC companions, sensors and touch
+	  controllers on I2C, so say Y or M here.
+
+config COMMON_CLK_MT6983_UFS
+	tristate "Reset driver for MediaTek MT6983 ufscfg"
+	depends on COMMON_CLK_MT6983
+	default COMMON_CLK_MT6983 && SCSI_UFS_MEDIATEK
+	help
+	  This driver supports the resets of the MediaTek MT6983 UFS
+	  host controller, its crypto engine and its UniPro layer, in
+	  the UFSCFG_AO and UFSCFG_PDN blocks. The UFS host controller
+	  driver needs them, so say Y or M here if the device boots from
+	  UFS storage.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index b0591c08aa62..7c2ce1a62706 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -37,6 +37,9 @@ obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6983) += clk-mt6983-apmixedsys.o clk-mt6983-topckgen.o \
 				   clk-mt6983-vlpckgen.o clk-mt6983-infra_ao.o \
 				   clk-mt6983-peri_ao.o
+obj-$(CONFIG_COMMON_CLK_MT6983_AUDSYS) += clk-mt6983-aud.o
+obj-$(CONFIG_COMMON_CLK_MT6983_IMP_IIC_WRAP) += clk-mt6983-imp_iic_wrap.o
+obj-$(CONFIG_COMMON_CLK_MT6983_UFS) += clk-mt6983-ufs.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6983-aud.c b/drivers/clk/mediatek/clk-mt6983-aud.c
new file mode 100644
index 000000000000..85665c98a91d
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6983-aud.c
@@ -0,0 +1,107 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2020 MediaTek Inc.
+ * Copyright (c) 2026 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+ */
+
+#include <dt-bindings/clock/mediatek,mt6983-audsys.h>
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-gate.h"
+#include "clk-mtk.h"
+
+static const struct mtk_gate_regs aud0_cg_regs = {
+	.set_ofs = 0x0,
+	.clr_ofs = 0x0,
+	.sta_ofs = 0x0,
+};
+
+static const struct mtk_gate_regs aud1_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x4,
+	.sta_ofs = 0x4,
+};
+
+static const struct mtk_gate_regs aud2_cg_regs = {
+	.set_ofs = 0x8,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x8,
+};
+
+#define GATE_AUD0(_id, _name, _parent, _shift)	\
+	GATE_MTK(_id, _name, _parent, &aud0_cg_regs, _shift, &mtk_clk_gate_ops_no_setclr)
+
+#define GATE_AUD1(_id, _name, _parent, _shift)	\
+	GATE_MTK(_id, _name, _parent, &aud1_cg_regs, _shift, &mtk_clk_gate_ops_no_setclr)
+
+#define GATE_AUD2(_id, _name, _parent, _shift)	\
+	GATE_MTK(_id, _name, _parent, &aud2_cg_regs, _shift, &mtk_clk_gate_ops_no_setclr)
+
+static const struct mtk_gate aud_clks[] = {
+	GATE_AUD0(CLK_AUD_AFE, "aud_afe", "audio_sel", 2),
+	GATE_AUD0(CLK_AUD_22M, "aud_22m", "aud_engen1_sel", 8),
+	GATE_AUD0(CLK_AUD_24M, "aud_24m", "aud_engen2_sel", 9),
+	GATE_AUD0(CLK_AUD_APLL2_TUNER, "aud_apll2_tuner", "aud_engen2_sel", 18),
+	GATE_AUD0(CLK_AUD_APLL_TUNER, "aud_apll_tuner", "aud_engen1_sel", 19),
+	GATE_AUD0(CLK_AUD_TDM, "aud_tdm", "aud_1_sel", 20),
+	GATE_AUD0(CLK_AUD_ADC, "aud_adc", "audio_sel", 24),
+	GATE_AUD0(CLK_AUD_DAC, "aud_dac", "audio_sel", 25),
+	GATE_AUD0(CLK_AUD_DAC_PREDIS, "aud_dac_predis", "audio_sel", 26),
+	GATE_AUD0(CLK_AUD_TML, "aud_tml", "audio_sel", 27),
+	GATE_AUD0(CLK_AUD_NLE, "aud_nle", "audio_sel", 28),
+	GATE_AUD1(CLK_AUD_GENERAL3_ASRC, "aud_general3_asrc", "audio_sel", 11),
+	GATE_AUD1(CLK_AUD_CONNSYS_I2S_ASRC, "aud_connsys_i2s_asrc", "audio_sel", 12),
+	GATE_AUD1(CLK_AUD_GENERAL1_ASRC, "aud_general1_asrc", "audio_sel", 13),
+	GATE_AUD1(CLK_AUD_GENERAL2_ASRC, "aud_general2_asrc", "audio_sel", 14),
+	GATE_AUD1(CLK_AUD_DAC_HIRES, "aud_dac_hires", "audio_h_sel", 15),
+	GATE_AUD1(CLK_AUD_ADC_HIRES, "aud_adc_hires", "audio_h_sel", 16),
+	GATE_AUD1(CLK_AUD_ADC_HIRES_TML, "aud_adc_hires_tml", "audio_h_sel", 17),
+	GATE_AUD1(CLK_AUD_ADDA6_ADC, "aud_adda6_adc", "audio_sel", 20),
+	GATE_AUD1(CLK_AUD_ADDA6_ADC_HIRES, "aud_adda6_adc_hires", "audio_h_sel", 21),
+	GATE_AUD1(CLK_AUD_ADDA7_ADC, "aud_adda7_adc", "audio_sel", 22),
+	GATE_AUD1(CLK_AUD_ADDA7_ADC_HIRES, "aud_adda7_adc_hires", "audio_h_sel", 23),
+	GATE_AUD1(CLK_AUD_3RD_DAC, "aud_3rd_dac", "audio_sel", 28),
+	GATE_AUD1(CLK_AUD_3RD_DAC_PREDIS, "aud_3rd_dac_predis", "audio_sel", 29),
+	GATE_AUD1(CLK_AUD_3RD_DAC_TML, "aud_3rd_dac_tml", "audio_sel", 30),
+	GATE_AUD1(CLK_AUD_3RD_DAC_HIRES, "aud_3rd_dac_hires", "audio_h_sel", 31),
+	GATE_AUD2(CLK_AUD_I2S5_B, "aud_i2s5_b", "audio_sel", 0),
+	GATE_AUD2(CLK_AUD_I2S6_B, "aud_i2s6_b", "audio_sel", 1),
+	GATE_AUD2(CLK_AUD_I2S7_B, "aud_i2s7_b", "audio_sel", 2),
+	GATE_AUD2(CLK_AUD_I2S8_B, "aud_i2s8_b", "audio_sel", 3),
+	GATE_AUD2(CLK_AUD_I2S9_B, "aud_i2s9_b", "audio_sel", 4),
+	GATE_AUD2(CLK_AUD_ETDM_IN0_B, "aud_etdm_in0_b", "audio_sel", 5),
+	GATE_AUD2(CLK_AUD_ETDM_OUT0_B, "aud_etdm_out0_b", "audio_sel", 6),
+	GATE_AUD2(CLK_AUD_I2S1_B, "aud_i2s1_b", "audio_sel", 7),
+	GATE_AUD2(CLK_AUD_I2S2_B, "aud_i2s2_b", "audio_sel", 8),
+	GATE_AUD2(CLK_AUD_I2S3_B, "aud_i2s3_b", "audio_sel", 9),
+	GATE_AUD2(CLK_AUD_I2S4_B, "aud_i2s4_b", "audio_sel", 10),
+	GATE_AUD2(CLK_AUD_ETDM_IN1_B, "aud_etdm_in1_b", "audio_sel", 23),
+	GATE_AUD2(CLK_AUD_ETDM_OUT1_B, "aud_etdm_out1_b", "audio_sel", 24),
+};
+
+static const struct mtk_clk_desc aud_desc = {
+	.clks = aud_clks,
+	.num_clks = ARRAY_SIZE(aud_clks),
+	.populate_children = true,
+};
+
+static const struct of_device_id of_match_clk_mt6983_aud[] = {
+	{ .compatible = "mediatek,mt6983-audsys", .data = &aud_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6983_aud);
+
+static struct platform_driver clk_mt6983_aud_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6983-aud",
+		.of_match_table = of_match_clk_mt6983_aud,
+	},
+};
+module_platform_driver(clk_mt6983_aud_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6983 audio clocks driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/clk/mediatek/clk-mt6983-imp_iic_wrap.c b/drivers/clk/mediatek/clk-mt6983-imp_iic_wrap.c
new file mode 100644
index 000000000000..fa9a98017760
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6983-imp_iic_wrap.c
@@ -0,0 +1,82 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2020 MediaTek Inc.
+ * Copyright (c) 2026 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+ */
+
+#include <dt-bindings/clock/mediatek,mt6983-imp-iic-wrap.h>
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-gate.h"
+#include "clk-mtk.h"
+
+static const struct mtk_gate_regs imp_cg_regs = {
+	.set_ofs = 0xe08,
+	.clr_ofs = 0xe04,
+	.sta_ofs = 0xe00,
+};
+
+#define GATE_IMP(_id, _name, _parent, _shift)			\
+	GATE_MTK_FLAGS(_id, _name, _parent, &imp_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate imp0_clks[] = {
+	GATE_IMP(CLK_IMPC_I2C10, "imp_i2c10", "i2c_sel", 0),
+	GATE_IMP(CLK_IMPC_I2C11, "imp_i2c11", "i2c_sel", 1),
+	GATE_IMP(CLK_IMPC_I2C12, "imp_i2c12", "i2c_sel", 2),
+	GATE_IMP(CLK_IMPC_I2C13, "imp_i2c13", "i2c_sel", 3),
+};
+
+static const struct mtk_clk_desc imp0_desc = {
+	.clks = imp0_clks,
+	.num_clks = ARRAY_SIZE(imp0_clks),
+};
+
+static const struct mtk_gate imp1_clks[] = {
+	GATE_IMP(CLK_IMPS_I2C1, "imp_i2c1", "i2c_sel", 0),
+	GATE_IMP(CLK_IMPS_I2C2, "imp_i2c2", "i2c_sel", 1),
+	GATE_IMP(CLK_IMPS_I2C3, "imp_i2c3", "i2c_sel", 2),
+	GATE_IMP(CLK_IMPS_I2C4, "imp_i2c4", "i2c_sel", 3),
+	GATE_IMP(CLK_IMPS_I2C7, "imp_i2c7", "i2c_sel", 4),
+	GATE_IMP(CLK_IMPS_I2C8, "imp_i2c8", "i2c_sel", 5),
+	GATE_IMP(CLK_IMPS_I2C9, "imp_i2c9", "i2c_sel", 6),
+};
+
+static const struct mtk_clk_desc imp1_desc = {
+	.clks = imp1_clks,
+	.num_clks = ARRAY_SIZE(imp1_clks),
+};
+
+static const struct mtk_gate imp2_clks[] = {
+	GATE_IMP(CLK_IMPW_I2C0, "imp_i2c0", "i2c_sel", 0),
+	GATE_IMP(CLK_IMPW_I2C5, "imp_i2c5", "i2c_sel", 1),
+	GATE_IMP(CLK_IMPW_I2C6, "imp_i2c6", "i2c_sel", 2),
+};
+
+static const struct mtk_clk_desc imp2_desc = {
+	.clks = imp2_clks,
+	.num_clks = ARRAY_SIZE(imp2_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6983_imp_iic_wrap[] = {
+	{ .compatible = "mediatek,mt6983-imp-iic-wrap-c", .data = &imp0_desc },
+	{ .compatible = "mediatek,mt6983-imp-iic-wrap-s", .data = &imp1_desc },
+	{ .compatible = "mediatek,mt6983-imp-iic-wrap-w", .data = &imp2_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6983_imp_iic_wrap);
+
+static struct platform_driver clk_mt6983_imp_iic_wrap_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6983-imp-iic-wrap",
+		.of_match_table = of_match_clk_mt6983_imp_iic_wrap,
+	},
+};
+module_platform_driver(clk_mt6983_imp_iic_wrap_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6983 imp_iic_wrap clocks driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/clk/mediatek/clk-mt6983-ufs.c b/drivers/clk/mediatek/clk-mt6983-ufs.c
new file mode 100644
index 000000000000..7efd15f0bf45
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6983-ufs.c
@@ -0,0 +1,70 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2020 MediaTek Inc.
+ * Copyright (c) 2026 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+ */
+
+#include <dt-bindings/reset/mediatek,mt6983-ufscfg.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-mtk.h"
+#include "reset.h"
+
+/* Writing a 1 asserts a reset at UFSCFG_RST_SET, deasserts it at +0x4 */
+#define UFSCFG_RST_SET		0x44
+
+static u16 ufscfg_rst_ofs[] = { UFSCFG_RST_SET };
+
+static u16 ufsao_rst_idx_map[] = {
+	[MT6983_UFSAO_RST_UNIPRO] = 1,
+};
+
+static u16 ufspdn_rst_idx_map[] = {
+	[MT6983_UFSPDN_RST_CRYPTO] = 0,
+	[MT6983_UFSPDN_RST_UFSHCI] = 1,
+};
+
+static const struct mtk_clk_rst_desc ufsao_rst_desc = {
+	.version = MTK_RST_SET_CLR,
+	.rst_bank_ofs = ufscfg_rst_ofs,
+	.rst_bank_nr = ARRAY_SIZE(ufscfg_rst_ofs),
+	.rst_idx_map = ufsao_rst_idx_map,
+	.rst_idx_map_nr = ARRAY_SIZE(ufsao_rst_idx_map),
+};
+
+static const struct mtk_clk_rst_desc ufspdn_rst_desc = {
+	.version = MTK_RST_SET_CLR,
+	.rst_bank_ofs = ufscfg_rst_ofs,
+	.rst_bank_nr = ARRAY_SIZE(ufscfg_rst_ofs),
+	.rst_idx_map = ufspdn_rst_idx_map,
+	.rst_idx_map_nr = ARRAY_SIZE(ufspdn_rst_idx_map),
+};
+
+static const struct mtk_clk_desc ufsao_desc = {
+	.rst_desc = &ufsao_rst_desc,
+};
+
+static const struct mtk_clk_desc ufspdn_desc = {
+	.rst_desc = &ufspdn_rst_desc,
+};
+
+static const struct of_device_id of_match_clk_mt6983_ufs[] = {
+	{ .compatible = "mediatek,mt6983-ufscfg-ao", .data = &ufsao_desc },
+	{ .compatible = "mediatek,mt6983-ufscfg-pdn", .data = &ufspdn_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6983_ufs);
+
+static struct platform_driver clk_mt6983_ufs_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6983-ufs",
+		.of_match_table = of_match_clk_mt6983_ufs,
+	},
+};
+module_platform_driver(clk_mt6983_ufs_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6983 UFS configuration resets driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1



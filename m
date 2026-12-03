Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320560;
	b=IPrDhWrMQAhPuEQq0nZwPR/apaPKdO+PNAuBLSk0mEsRYhFOyYXveenuXVIlAsOPpFsT
	 4EHp88z2dp6ZNDchkivviRfycY/NBKecSKNog0R+dFNMOlIGui15mjBUiOWOG7ToTXbGJ
	 cTnaNXueFN7gyZW+tq+eTWV32Y3hX6uoqlW73MHgTLZ6n/zmX3vabkl6DR0706qfMVHNm
	 sZn8xA3audbLTC8eGzk2huTL0T8Qcz7qkR2VqFgVeyWZcHplHoy0tg1p2SlAcdbbaAlEb
	 Ad1/E4bIspgvnxPmdJULV+NU3jvhERtlM/C6HN+WmNiqcwMXYeFcfeLZjoYXHBTGfTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320560;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N/r5gZa6hF4Q5Y/Fmk/hzyexBNsC6LX1KIsggqM7dbQ=;
	b=nFruncxEtXwIYMjxMksqQPYFkfKB+Liqbv8K68guM5Uw0B0M6GGJuH8X17848p1U5mxP
	 o2J2CC2SF9hFD84JCjIfgiNAOClfe8wBvV3nXsD6d7R/lB99GJw9O/WWSA2/6erGZW1cg
	 IzihuotXgg6VbpRYuR85ngxtdgJzFVvHhrL6MDuWn60O9KgP4XvPECSGbCVmpTi0rLOfW
	 AJStNY4WRW/FctcGIZkT2UjdIuUaTW+Igz/DGviciVecbXC/Hg0fZE7igM9jAvqSoks6I
	 GrlFGvrxFecr150oXGrcExGgopR8K/SOtxFAneelI/ptZzQ/N/PsT3zk2dT0v4La/YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QP78Z00K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3EE606A332;
	Thu,  3 Dec 2026 17:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QP78Z00K
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796320559;
	b=2EsM4VmGoFmJOthkca7+21Rp2Iy/AuK1b/YZ0LkIxkkkMFcrLy2R44cdst8cyOCiELAk
	 AGgHDmt6ggGTXHDV+1+FmKAIGwt0bJip+7p5Yr7MtHsRIantJV/DXr8Q4iTTPjHMi83if
	 wMlyTCdm6zkLuGq2ZUeZJPPG1YyzMrsYYBQsA4kU/P8iPDy72RdkM8NKULpBVb2BrJkoR
	 xv7ZAthDVFuKobPhP3n2x942kyx5OdiJD1x6E6kd2hvRZ1CzY881FSvKNBB+3EWrH19NX
	 w0/J5K1iN+x24p+910zBi3G9HbH0x+9FmKDT90jGqL5bvOxvYEA2eIfTgr3ASlwGRtQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796320559;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N/r5gZa6hF4Q5Y/Fmk/hzyexBNsC6LX1KIsggqM7dbQ=;
	b=i5xndQyWu8QUidcSf6D7SW5DEz9qeX8KmMhe1J5tpFcMOck6IzLV4A+bEhqdTO/CVFi8
	 lnq6RE2zEERRnB77ex76a7+gqpHLMkNxKU8YF7w25457QCjvUpv8blL4Rybs1zgOPacra
	 74rFsVKkgm6fW7fFaFWugc9qU+GtwsKWi8S7yM5u6SrGkIBtKdWvWqRbCkT0+SHUM0rMy
	 pAUx/0R+w9qpkAk/9H65el2MlL7QlWemLNYy9GWC2yw6AV472PQe0Lf+MVR5TgnJ+fL4b
	 WMam96+zcFR+YnCP6/HucB9T2I6XvN18Rc/D5AsFKgzQtAe17C1vFtHFkjmECSCIrpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6815E1F000C1;
	Thu,  3 Dec 2026 17:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796320559;
	bh=N/r5gZa6hF4Q5Y/Fmk/hzyexBNsC6LX1KIsggqM7dbQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QP78Z00K9MQE1QpSjZiM294KA95Ajz5H4117IHPOjvLWaLwS/f1QaxrnCNS6/of44
	 GfXgIrd5SH8mFb0ke//ElzhDyhjRjb1bTjJtDDLOy7QejldP8tij0/MBTEimE9Nz9o
	 Bdaen7FSw0dc5UKMSpqAZXsXMTY05yEYS2Ajzwm5Bzal318ioYZ0l/V1f1Bk3JKQFM
	 qTXDExJmWEQ85mn775uUQavlhKpMg3uMeqd9ZFSnS7sPT/OBydtdCZO3nOHu8liHpC
	 9TeaDgF5PdxKk4G+lUf7S/zWcKnaEbo6dg46bP/BXVYPevbsuyzVVwlmJCPoCBiqRk
	 BoZdlyjiFpx6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5E2D4FA98;
	Thu,  3 Dec 2026 17:55:52 +0000 (UTC)
From: Sarath Ganapathiraju via B4 Relay <devnull+sarath.ganapathiraju.oss.qualcomm.com@kernel.org>
Date: Thu, 03 Dec 2026 23:25:21 +0530
Subject: [PATCH v16 2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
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
Message-Id: <20261203-master-v16-2-f946e4c2686a@oss.qualcomm.com>
References: <20261203-master-v16-0-f946e4c2686a@oss.qualcomm.com>
In-Reply-To: <20261203-master-v16-0-f946e4c2686a@oss.qualcomm.com>
To: andersson@kernel.org, abelvesa@kernel.org, sboyd@kernel.org, 
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, 
 srinivas.kandagatla@oss.qualcomm.com, sarath.ganapathiraju@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 prasad.kumpatla@oss.qualcomm.com, konrad.dybcio@oss.qualcomm.com, 
 ajay.nandam@oss.qualcomm.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796320551; l=8618;
 i=sarath.ganapathiraju@oss.qualcomm.com; s=default;
 h=from:subject:message-id;
 bh=RtCagVcOJoOBJtBN1IY0X6FvuzTMtHSqEM3zVVClwV0=;
 b=itEC9W6nVkB8RyVnzhKbwJx2i7lSliuOvZiaEaqfhhI5v2e3HYRtWA6iyRdhccociHY9U1ZIG
 qoVVuvjuNRaAYI9rJaX7ulhwrLnoLLrygpl5fhEG1UWaWWDd+Ha60lF
X-Developer-Key: i=sarath.ganapathiraju@oss.qualcomm.com; a=ed25519;
 pk=4p2FWGXM+F2sir13Lu5stw5aKX5trUymK/ttESvgxQg=
X-Endpoint-Received: by B4 Relay for
 sarath.ganapathiraju@oss.qualcomm.com/default with auth_id=870
X-Original-From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
Reply-To: sarath.ganapathiraju@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>

The HeartBeat Pulse, also known as RateGen Pulse, synchronizes the
start of DMAs and Codec Interfaces for the audio usecases and can
serve as a periodic wakeup source for the DSP.

Add the LPASS VA CSR driver that models the rate generator as a clock
provider so consumers can enable and disable it through the common
clock framework.

Attach the DT vote clocks to runtime PM and program the rate generator
counter and delay registers from runtime resume after the votes are
enabled. This restores the state if the LPASS register context is lost
across runtime suspend.

Rely on the clock core provider runtime PM handling around clock
prepare and unprepare to keep the votes active for regmap gate
accesses. Use the same runtime suspend and resume callbacks for
system sleep so the vote clocks are enabled before restoring the
rate generator after suspend. Track the heartbeat gate state in the
clock callbacks and restore LPASS_RATE_GEN_CTRL on resume when the
clock was enabled before the LPASS register context was lost.

Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Tested-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Signed-off-by: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
---
 drivers/clk/qcom/Kconfig        |  15 +++
 drivers/clk/qcom/Makefile       |   1 +
 drivers/clk/qcom/lpass-va-csr.c | 209 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 225 insertions(+)

diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
index e6c58e8b1849..f4f4b48e1e5d 100644
--- a/drivers/clk/qcom/Kconfig
+++ b/drivers/clk/qcom/Kconfig
@@ -2159,6 +2159,21 @@ config CLK_GFM_LPASS_SM8250
 	  Support for the Glitch Free Mux (GFM) Low power audio
           subsystem (LPASS) clocks found on SM8250 SoCs.
 
+config QCOM_CLK_LPASS_HEARTBEAT_PULSE
+	tristate "Qualcomm LPASS VA CSR heartbeat pulse clock provider"
+	depends on COMMON_CLK
+	depends on ARM64 || COMPILE_TEST
+	depends on PM_CLK
+	select REGMAP_MMIO
+	default m if ARCH_QCOM
+	help
+	  Qualcomm LPASS VA CSR block contains the rate generator hardware
+	  that produces the HeartBeat Pulse (also known as RateGen Pulse).
+	  This driver models the rate generator as a clock provider so
+	  that consumers can enable or disable it via the common clock
+	  framework, and it can be used to synchronize the start of DMAs
+	  and Codec Interfaces or as a periodic wakeup source for the DSP.
+
 config SM_VIDEOCC_8450
 	tristate "SM8450 Video Clock Controller"
 	depends on ARM64 || COMPILE_TEST
diff --git a/drivers/clk/qcom/Makefile b/drivers/clk/qcom/Makefile
index f84d7343a3a4..89cdc43a6b03 100644
--- a/drivers/clk/qcom/Makefile
+++ b/drivers/clk/qcom/Makefile
@@ -112,6 +112,7 @@ obj-$(CONFIG_QCOM_A7PLL) += a7-pll.o
 obj-$(CONFIG_QCOM_CLK_APCS_MSM8916) += apcs-msm8916.o
 obj-$(CONFIG_QCOM_CLK_APCC_MSM8996) += apcs-msm8996.o clk-cpu-8996.o clk-cbf-8996.o
 obj-$(CONFIG_QCOM_CLK_APCS_SDX55) += apcs-sdx55.o
+obj-$(CONFIG_QCOM_CLK_LPASS_HEARTBEAT_PULSE) += lpass-va-csr.o
 obj-$(CONFIG_QCOM_CLK_RPM) += clk-rpm.o
 obj-$(CONFIG_QCOM_CLK_RPMH) += clk-rpmh.o
 obj-$(CONFIG_QCOM_CLK_SMD_RPM) += clk-smd-rpm.o
diff --git a/drivers/clk/qcom/lpass-va-csr.c b/drivers/clk/qcom/lpass-va-csr.c
new file mode 100644
index 000000000000..7c6301311575
--- /dev/null
+++ b/drivers/clk/qcom/lpass-va-csr.c
@@ -0,0 +1,209 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/clk-provider.h>
+#include <linux/device.h>
+#include <linux/module.h>
+#include <linux/of_clk.h>
+#include <linux/pm_clock.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+#include <linux/regmap.h>
+
+#include "clk-regmap.h"
+
+#define LPASS_RATE_GEN_CTRL		0xd000
+#define LPASS_RATE_GEN_COUNTER_0	0xd004
+#define LPASS_RATE_GEN_DELAY		0xd010
+
+#define LPASS_RATE_GEN_MAX_REG		LPASS_RATE_GEN_DELAY
+
+#define LPASS_RG_CTRL_EN		BIT(0)
+
+struct lpass_va_csr_data {
+	u32 counter_0;
+	u32 delay;
+};
+
+static const struct lpass_va_csr_data hawi_csr_data = {
+	.counter_0 = 0x960,
+	.delay = 0x16,
+};
+
+static const struct regmap_config lpass_rate_gen_regmap_config = {
+	.name = "lpass_rate_gen",
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = LPASS_RATE_GEN_MAX_REG,
+};
+
+struct lpass_va_csr {
+	const struct lpass_va_csr_data *data;
+	struct clk_regmap hb;
+	bool hb_enabled;
+};
+
+static int lpass_va_csr_hb_enable(struct clk_hw *hw)
+{
+	struct lpass_va_csr *csr = container_of(to_clk_regmap(hw),
+					       struct lpass_va_csr, hb);
+	int ret;
+
+	ret = clk_enable_regmap(hw);
+	if (ret)
+		return ret;
+
+	csr->hb_enabled = true;
+
+	return 0;
+}
+
+static void lpass_va_csr_hb_disable(struct clk_hw *hw)
+{
+	struct lpass_va_csr *csr = container_of(to_clk_regmap(hw),
+					       struct lpass_va_csr, hb);
+
+	clk_disable_regmap(hw);
+	csr->hb_enabled = false;
+}
+
+static const struct clk_ops lpass_va_csr_hb_ops = {
+	.enable = lpass_va_csr_hb_enable,
+	.disable = lpass_va_csr_hb_disable,
+	.is_enabled = clk_is_enabled_regmap,
+};
+
+static int lpass_va_csr_runtime_resume(struct device *dev)
+{
+	struct lpass_va_csr *csr = dev_get_drvdata(dev);
+	const struct lpass_va_csr_data *data = csr->data;
+	int ret;
+
+	ret = pm_clk_resume(dev);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(csr->hb.regmap, LPASS_RATE_GEN_COUNTER_0,
+			   data->counter_0);
+	if (ret)
+		goto err_pm_clk_suspend;
+
+	ret = regmap_write(csr->hb.regmap, LPASS_RATE_GEN_DELAY, data->delay);
+	if (ret)
+		goto err_pm_clk_suspend;
+
+	if (csr->hb_enabled) {
+		ret = regmap_update_bits(csr->hb.regmap, LPASS_RATE_GEN_CTRL,
+					 LPASS_RG_CTRL_EN, LPASS_RG_CTRL_EN);
+		if (ret)
+			goto err_pm_clk_suspend;
+	}
+
+	return 0;
+
+err_pm_clk_suspend:
+	pm_clk_suspend(dev);
+	return ret;
+}
+
+static int lpass_va_csr_runtime_suspend(struct device *dev)
+{
+	return pm_clk_suspend(dev);
+}
+
+static int lpass_va_csr_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	const struct lpass_va_csr_data *data;
+	struct lpass_va_csr *csr;
+	struct clk_init_data init = {
+		.name = "lpass-heartbeat-pulse",
+		.ops = &lpass_va_csr_hb_ops,
+	};
+	struct regmap *regmap;
+	void __iomem *base;
+	int ret;
+
+	csr = devm_kzalloc(dev, sizeof(*csr), GFP_KERNEL);
+	if (!csr)
+		return -ENOMEM;
+
+	data = of_device_get_match_data(dev);
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	regmap = devm_regmap_init_mmio(dev, base,
+				       &lpass_rate_gen_regmap_config);
+	if (IS_ERR(regmap))
+		return dev_err_probe(dev, PTR_ERR(regmap),
+				     "failed to init regmap\n");
+
+	csr->data = data;
+	csr->hb.regmap = regmap;
+	csr->hb.enable_reg = LPASS_RATE_GEN_CTRL;
+	csr->hb.enable_mask = LPASS_RG_CTRL_EN;
+	csr->hb.hw.init = &init;
+
+	platform_set_drvdata(pdev, csr);
+
+	ret = devm_pm_clk_create(dev);
+	if (ret)
+		return ret;
+
+	ret = of_pm_clk_add_clks(dev);
+	if (ret < 0)
+		return dev_err_probe(dev, ret, "failed to get vote clocks\n");
+
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable PM runtime\n");
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret)
+		return ret;
+
+	ret = devm_clk_register_regmap(dev, &csr->hb);
+	if (ret)
+		goto err_pm_runtime_put;
+
+	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &csr->hb.hw);
+	if (ret)
+		goto err_pm_runtime_put;
+
+	pm_runtime_put_sync(dev);
+
+	return 0;
+
+err_pm_runtime_put:
+	pm_runtime_put_sync(dev);
+	return ret;
+}
+
+static const struct of_device_id lpass_va_csr_dt_match[] = {
+	{ .compatible = "qcom,hawi-lpass-va-csr", .data = &hawi_csr_data },
+	{}
+};
+MODULE_DEVICE_TABLE(of, lpass_va_csr_dt_match);
+
+static DEFINE_RUNTIME_DEV_PM_OPS(lpass_va_csr_pm_ops,
+				 lpass_va_csr_runtime_suspend,
+				 lpass_va_csr_runtime_resume, NULL);
+
+static struct platform_driver lpass_va_csr_driver = {
+	.driver = {
+		.name = "qcom-lpass-va-csr",
+		.of_match_table = lpass_va_csr_dt_match,
+		.pm = pm_ptr(&lpass_va_csr_pm_ops),
+	},
+	.probe = lpass_va_csr_probe,
+};
+
+module_platform_driver(lpass_va_csr_driver);
+
+MODULE_DESCRIPTION("Qualcomm LPASS VA CSR heartbeat pulse clock provider");
+MODULE_LICENSE("GPL");

-- 
2.34.1



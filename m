Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680044;
	b=mIfLlpdnzVMHeQ5jThLaZUFJKZvkzMRwuhYDkhEy5YtIJ9hkQhjbWFAfz7BfwUx9DZUL
	 VeIXdiX/2DaZDIBUPBMwegQ1OMHPEx7HnKqcf0ZkIh+vkfMU7gc5THQuFZJ66nqorjEJ8
	 dE5yeePNu0TOfJbPkDoIM4bk0ilrAAjbh+7CB8XTEsSGSyHwZ5B9SPHu01ljMwrTUJzu/
	 lyzhJmfcf/ws2gJXyiILTLdX7rsJ+YM6DYcEfYj3lh2w3Vlmp2nmG9gkTUw3h5akbEvWV
	 NlGvqOp1MmjayFO1/D+mob8tHsPlixPsiHlTX2RFNEnVJJjXJ89Ozd3s6r/rbUWzCYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680044;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s8Db0i/oRS8l8fjJOko+k0ONVQDbZ3IxXg5/LltCtu0=;
	b=PfhjEcPhCbjFe4oI4lDDtvLUtSFj016YGq/FZH9yZoNTgtr/DIcmm2mOoncJwocrmutu
	 SwdmH27PYlAXaVT+1C5ZnzT5OZY1qcN5GupTZGXvifC3HUZzXZClhKWzNyBZGDI2QnbL6
	 V6P/V7WlPYpOQGvRPOLS5/JP9HELEF9eUqw9H3cSKIMIGERm8CHA39FnE3klG5qPN5MlX
	 TA+2kAOkeWtB6SRLashy0B6RlCo+4ANQaa6Hx/SYaGRuMMUdxEvV5L2TfOaBBFgAxdSOs
	 6388jwveNehQ/CLMACGt7Jc+4p2WgZ6txWWxZmg0Qi4k9WT+nU5jZFa96daJjmsUZMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b="FrLqrh/e";
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD791606A32F;
	Sat, 19 Dec 2026 11:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD791606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=FrLqrh/e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680155;
	bh=s8Db0i/oRS8l8fjJOko+k0ONVQDbZ3IxXg5/LltCtu0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FrLqrh/eZ+sk1CagkHjCZB7T+ABrvGnf3K7sHEMypBXaTzv+EjmklYrhPCG48QxTI
	 4+vu2OPZNRPZBBZ3XWGdp0DKg5FtQnTIQFm8VFW7GRGJg1Jw1M7jAZZOwf04GWfLyn
	 cVvFKqXJhCfKFHggcJsQmC6YxZ8DjraWH+LfJL5m+u8sxW21ZsbsuTkvytuHchHoF0
	 OvpIraQXE0H8xs1FCQb0Nm2pwTedtwCK39+jcLFygR4jhNm8OSlgr/SohfKewtIGGt
	 Ysvo+mgq0PkMwrJHxuIFO6OtmNeMGUiQ2ebVpKATPiNPj3MWDHntF9eo0i6hmsGfIp
	 Pik//YqvnG78w==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	tglx@kernel.org
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jelly.Jia@cixtech.com,
	linux-clk@vger.kernel.org,
	joakim.zhang@cixtech.com,
	radu@rendec.net
Subject: [PATCH v6 4/6] clk: cix: Register the Sky1 AUDSS IRQ auxiliary device
Date: Sat, 19 Dec 2026 19:33:17 +0800
Message-ID: <20261219113319.2901444-5-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
References: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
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

Register an auxiliary IRQ device for CRU nodes declaring an interrupt
controller, following the existing reset device pattern. Share a raw-lock
regmap with the IRQ driver so its hard IRQ callbacks can access the CRU.

Restore the parent before child IRQ delivery resumes using noirq
system-sleep ordering. Use the same PM callback macros as the IRQ driver.
Auxiliary child teardown must run before parent regmap/runtime-PM cleanup.
The existing reset-sky1-audss.c is unchanged.

Reviewed-by: Brian Masney <masneyb@kernel.org>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/clk/cix/clk-sky1-audss.c | 45 +++++++++++++++++++++++++++-----
 1 file changed, 39 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/cix/clk-sky1-audss.c b/drivers/clk/cix/clk-sky1-audss.c
index 1da86f6def4f71c828b2399117c9edeea95bff5a..34edd19bb95f1aa1d37557e325b34f8e9377089b 100644
--- a/drivers/clk/cix/clk-sky1-audss.c
+++ b/drivers/clk/cix/clk-sky1-audss.c
@@ -523,6 +523,7 @@ static const struct regmap_config sky1_audss_regmap_config = {
 	.reg_bits = 32,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 };
 
 struct sky1_audss_clks_priv {
@@ -932,6 +933,31 @@ static int sky1_audss_clks_enable(struct sky1_audss_clks_priv *priv)
 	return err;
 }
 
+#if IS_ENABLED(CONFIG_IRQ_SKY1_AUDSS)
+
+static int sky1_audss_irq_controller_register(struct device *dev)
+{
+	struct auxiliary_device *adev;
+
+	if (!of_property_present(dev->of_node, "interrupt-controller"))
+		return 0;
+
+	adev = devm_auxiliary_device_create(dev, "irq", NULL);
+	if (!adev)
+		return -ENODEV;
+
+	return 0;
+}
+
+#else
+
+static int sky1_audss_irq_controller_register(struct device *dev)
+{
+	return 0;
+}
+
+#endif /* CONFIG_IRQ_SKY1_AUDSS */
+
 static void sky1_audss_clks_disable(struct sky1_audss_clks_priv *priv)
 {
 	const struct sky1_audss_clks_devtype_data *devtype_data = priv->devtype_data;
@@ -1114,6 +1140,13 @@ static int sky1_audss_clk_probe(struct platform_device *pdev)
 		goto fail_pm;
 	}
 
+	/* Remove auxiliary children before the parent runtime-PM cleanup. */
+	ret = sky1_audss_irq_controller_register(dev);
+	if (ret) {
+		dev_err_probe(dev, ret, "failed to set up AUDSS DMA IRQs\n");
+		goto fail_pm;
+	}
+
 	pm_runtime_put_sync(dev);
 
 	return 0;
@@ -1123,7 +1156,7 @@ static int sky1_audss_clk_probe(struct platform_device *pdev)
 	return ret;
 }
 
-static int __maybe_unused sky1_audss_clk_runtime_suspend(struct device *dev)
+static int sky1_audss_clk_runtime_suspend(struct device *dev)
 {
 	struct sky1_audss_clks_priv *priv = dev_get_drvdata(dev);
 	const struct sky1_audss_clks_devtype_data *devtype_data = priv->devtype_data;
@@ -1143,7 +1176,7 @@ static int __maybe_unused sky1_audss_clk_runtime_suspend(struct device *dev)
 	return 0;
 }
 
-static int __maybe_unused sky1_audss_clk_runtime_resume(struct device *dev)
+static int sky1_audss_clk_runtime_resume(struct device *dev)
 {
 	struct sky1_audss_clks_priv *priv = dev_get_drvdata(dev);
 	const struct sky1_audss_clks_devtype_data *devtype_data = priv->devtype_data;
@@ -1172,10 +1205,10 @@ static int __maybe_unused sky1_audss_clk_runtime_resume(struct device *dev)
 }
 
 static const struct dev_pm_ops sky1_audss_clk_pm_ops = {
-	SET_RUNTIME_PM_OPS(sky1_audss_clk_runtime_suspend,
-			   sky1_audss_clk_runtime_resume, NULL)
-	SET_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
-				pm_runtime_force_resume)
+	RUNTIME_PM_OPS(sky1_audss_clk_runtime_suspend,
+		       sky1_audss_clk_runtime_resume, NULL)
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
+				  pm_runtime_force_resume)
 };
 
 static const struct sky1_audss_clks_devtype_data sky1_devtype_data = {
-- 
2.54.0


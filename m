Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097666;
	b=IUWXZEasyT0bCkFB9ultXbNCtyn6qFGGKe+U3fu2Ikf5Klbbg5Rc5FI+d8ezxm3muSIa
	 10UuH5FyVFFpCCo4RZ8IO2/4xha/FUH0D2FeR2x3o6XhYEROTh+jCWbyAf71SSXFeKa4V
	 7WmcYKmpyXmExZlsHOcGLfiXTt6LN04ak2sAPTmbyfK8zROoKZtZSFCuh3k6zqB14VmFJ
	 mXDQVJZal2ErlW/seX17S65m6hlndzCUPpDs8xzi2VooEp6vJYarR7/kA2yh7pNz+PeMa
	 QGf4RWCNl7062f53llIMc6p2Vigsp/9AfDix64sg7zwTVO7hihnZCDRJNhTmrUdCctg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WdmGScKFuQWTAqCn8FlrDc3LyweWYhZ4R1uscvLEMlI=;
	b=gOpOraNYz+O9BsjrSoHN0welvnkhUBAZ1BoQ13fFXXZ9GcErOM7wbOppBmhJm2VFIaWQ
	 7itx54PyYjwWlffiPKtxS1E5prCi5jjej2PfpdugQ9jRiVxJJSDDmFqo6kVo8IyP0I4po
	 yJsaVGI+4q+3K1vWmDf3S1WQQWjeXxw/5TxHwKB7S6yEcOmAThCfSWp6ri3QuIUDBx4am
	 Qx5qsTWYLGHYMvcT6OLRkTkISEGetgihsWW2XF+7PRUKu/jztTgfrTOQoOMG8k+sdz3uL
	 CzdP2Itb1SJGiN6cRKMkQtpxlE9jNzf/g1zdk8ctFozsQsxNxoDlLuhN1QltuM+F3yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8+Vl93W;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23172606A321
	for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 07:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23172606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8+Vl93W
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38adaf3b69aso2788383eec.0
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 23:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097664; x=1798702464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdmGScKFuQWTAqCn8FlrDc3LyweWYhZ4R1uscvLEMlI=;
        b=a8+Vl93Wi5kJzqVZDut0Xwdk6gbLasnY0YWhT3jwXmEA29TOn0WTMSo8+hj93AV+C9
         y7AnvDaXiGfRrmdURppSeJYo+wQ6e+HUhbfdfs/Lb3MOiO0LyDwLABQjr4wk226EkFNY
         ydaAGZuTTyOIjrkXOVE+D9sNIC9RrOdPYFbREjxO73B5WgEkdwrPSMPOI6n1Ws26iSBE
         HN199u/Ox9beHzF62ogHP8/Bc9/7cRlQLFWTIXrDJKU6b4Z9w0ooAmp5Vf8LibelyBTC
         u5YIcHr0U5kB0mvSuGxne6CgbmW1n1RDCo+MDpjBb15hOo/DYyJZEUNfpxxusFed3d/w
         EQmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097664; x=1798702464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WdmGScKFuQWTAqCn8FlrDc3LyweWYhZ4R1uscvLEMlI=;
        b=oec4HbeltO033tuP0Xb/6KaCgejlbHxPkT535brm3kyRiy1ZHoKquK0A+73DSp4Wpb
         6QwBty6TeQCGp42bQVezF7ehGEtOX7tzs+ttHcEysaZNOqsia0UhGVXEkQJdIDoX2cM1
         FVOyHadk0U1Fi5oUz4H0HCrY+/PM9pCt4/MMP8AXcYv9gC1lXClMoKdJ6lUwVIeGZoBh
         K0Z76jbD3rUf4mt7+Ce8NBsMsDZI9HcoA0Dn8Sc+Wfy7Zmbfdh0pqCbK/ntLWJdbYY3x
         sciYFYDHvoPQoBxBnSzUOcTak2bDmYUZwUUnV7d2ctyYOfuDoF/l+QNsGnTO4/3vb8/5
         9Yzw==
X-Forwarded-Encrypted: i=1; AL+hErGtPyBPjK3YgdH3DElkadMdJLb6/BQ9iC+qt2oJiqXhASywi9rk3bJIERGaRsxDuhR1nttEaAZpqG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uErPsc5EjwpNP7jU4XP4ZPepBdhTgC3+ZCVgyBiLn51js7NYCI1
	rccsU5+sikRVfZw1jwV6jc1SE02LFzpSEHUuwxnb7zLN2GpW3A6Abb7w
X-Gm-Gg: AZFdTZcvfkqw/aVVCDXJz2fWVS2Sw2tezwICOmQ9Ilft6VVHbxMCqsGFBYKsK/ZqWOM
	ae+DsW6wEuUUb45C3FAmKAcDxy+oDbZSJKcephp13IXoKMoQRvVVdLIdEsbcSgqzOdZC2oAQQ5I
	VBp4eeXkqZdWMn0XBZZSZByof/n7lZKOENlOYVXlCIcDHOungQ5BHpvFvGMNcxRoqC7c77vcAoT
	bkZraefXYC8UcJXjPu6cosK8TDXWaMqZqn+1biTx3Xh1hT407o88ApBdlGqjloRcl80tyE1BiXg
	9Ya5Dme8gfnLNg+4XJ3mfETmLL2TV0sbomKYwBn0s7FK6ubH+deK6JViHH3/2k8bElCwBhX6DMw
	0Of5lr4EOJb7luY9fICWgLmVmah5jq1N3Tm09k9sJtZcm0F9xhDMLXd2BGUFds8pyhBmoP0fxWf
	MNk8JxGuhFio1wM3ytrPOX2F8Q1NC41EBdBJ27xCVHVedQ7FSGxFAcb7ZcGLxIPl3RVcQRYy27K
	P2vYcFZrEQ/sFqI9WOUYUMOGZtqiBbrCRHv+cHKGaw/B1mh80lGrzIoJQ5VBogvUhkEwKXVtGvK
	FGJS/A+glMHbAHFzX5OCrjaZanD2ojyNlC1jKzWzsb1wu0LQB9BfqsOtf2PxhqZ2BDWqCc7ZAXt
	JnVUjGrn4w+Tdbm9cw6KdSiUtUR42x1/kDw326UqY4QYQf0df7FiXnQ6VxHQI7PdNOw==
X-Received: by 2002:a05:7300:372c:b0:38d:74:dbb6 with SMTP id 5a478bee46e88-38d0074de74mr10437085eec.20.1798097664126;
        Wed, 23 Dec 2026 23:34:24 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:23 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 5/7] clk: bcm: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:57 +0800
Message-ID: <20261224073316.285601-6-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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

Move the clock table to match data and add BCM47622 specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/clk/bcm/Kconfig          |  3 ++-
 drivers/clk/bcm/clk-bcmbca-pmb.c | 37 +++++++++++++++++++++++++++-----
 2 files changed, 34 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/bcm/Kconfig b/drivers/clk/bcm/Kconfig
index 58f815383886..5c432701a303 100644
--- a/drivers/clk/bcm/Kconfig
+++ b/drivers/clk/bcm/Kconfig
@@ -7,7 +7,8 @@ config CLK_BCMBCA_PMB
 	default MFD_BCMBCA_PMB
 	help
 	  Provide BCM6846 PLL output, Runner, crystal, PVTMON and block-zone
-	  clocks through the Power Management Bus.
+	  clocks, and the BCM47622 PVTMON clock, through the Power Management
+	  Bus.
 
 	  The module will be called clk-bcmbca-pmb.
 
diff --git a/drivers/clk/bcm/clk-bcmbca-pmb.c b/drivers/clk/bcm/clk-bcmbca-pmb.c
index fcee63e2ffc6..f82f0b2519e0 100644
--- a/drivers/clk/bcm/clk-bcmbca-pmb.c
+++ b/drivers/clk/bcm/clk-bcmbca-pmb.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Broadcom BCM6846 Power Management Bus (PMB) clocks.
+ * Broadcom BCMBCA Power Management Bus (PMB) clocks.
  *
  * PMB transactions sleep, so gating uses the prepare callbacks. Firmware
  * also uses these clocks: leave prepared clocks running and retain PLL
@@ -13,8 +13,10 @@
 #include <linux/mfd/bcmbca-pmb.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 
+#include <dt-bindings/clock/brcm,bcm47622-pmb.h>
 #include <dt-bindings/clock/brcm,bcm6846-pmb.h>
 
 /* PMB register offsets are in 32-bit words. */
@@ -64,6 +66,11 @@ struct bcmbca_pmb_clock_desc {
 	const struct bcmbca_pmb_pll_layout *pll;
 };
 
+struct bcmbca_pmb_clock_data {
+	const struct bcmbca_pmb_clock_desc *descs;
+	unsigned int num_descs;
+};
+
 struct bcmbca_pmb_clock {
 	struct clk_hw hw;
 	struct device *dev;
@@ -299,10 +306,25 @@ static const struct bcmbca_pmb_clock_desc bcm6846_clocks[] = {
 	PMB_GATE(BCM6846_CLK_BIU, "biu", PMB_ZONE, 1, 39, 16),
 };
 
+static const struct bcmbca_pmb_clock_data bcm6846_clock_data = {
+	.descs = bcm6846_clocks,
+	.num_descs = ARRAY_SIZE(bcm6846_clocks),
+};
+
+static const struct bcmbca_pmb_clock_desc bcm47622_clocks[] = {
+	PMB_GATE(BCM47622_CLK_PVTMON, "pvtmon", PMB_PVTMON, 0, 2, PVTMON_CONFIG),
+};
+
+static const struct bcmbca_pmb_clock_data bcm47622_clock_data = {
+	.descs = bcm47622_clocks,
+	.num_descs = ARRAY_SIZE(bcm47622_clocks),
+};
+
 static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	const struct bcmbca_pmb_clock_data *variant;
 	struct clk_hw_onecell_data *data;
 	struct bcmbca_pmb_clock *clocks;
 	unsigned int i;
@@ -310,18 +332,21 @@ static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 
 	if (!regmap)
 		return -ENODEV;
+	variant = device_get_match_data(dev);
+	if (!variant)
+		return -ENODEV;
 
-	data = devm_kzalloc(dev, struct_size(data, hws, ARRAY_SIZE(bcm6846_clocks)),
+	data = devm_kzalloc(dev, struct_size(data, hws, variant->num_descs),
 			    GFP_KERNEL);
 	if (!data)
 		return -ENOMEM;
-	data->num = ARRAY_SIZE(bcm6846_clocks);
+	data->num = variant->num_descs;
 	clocks = devm_kcalloc(dev, data->num, sizeof(*clocks), GFP_KERNEL);
 	if (!clocks)
 		return -ENOMEM;
 
 	for (i = 0; i < data->num; i++) {
-		const struct bcmbca_pmb_clock_desc *desc = &bcm6846_clocks[i];
+		const struct bcmbca_pmb_clock_desc *desc = &variant->descs[i];
 		struct clk_parent_data parent = {};
 		struct clk_init_data init = {
 			.ops = &bcmbca_pmb_clock_ops,
@@ -330,6 +355,7 @@ static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 		init.name = devm_kasprintf(dev, GFP_KERNEL, "%s-%s", dev_name(dev), desc->name);
 		if (!init.name)
 			return -ENOMEM;
+		/* Only BCM6846 has a Runner clock. */
 		if (desc->type == PMB_RUNNER) {
 			struct clk_hw *parent_hw = data->hws[BCM6846_CLK_RDPPLL_CH1];
 
@@ -362,7 +388,8 @@ static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_clock_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-clock" },
+	{ .compatible = "brcm,bcm47622-pmb-clock", .data = &bcm47622_clock_data },
+	{ .compatible = "brcm,bcm6846-pmb-clock", .data = &bcm6846_clock_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_clock_match);
-- 
2.53.0


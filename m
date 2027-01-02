Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898754;
	b=SZJK6pJf02IfHuqqRZ6CShrsZhDCfSHQhy2aTVisLQ8MzaLAATN2fYoIBqWSxS1iao8M
	 +8v5BVQLwngTkrReab1wFInAulHTn+nsVikq+3yKMrpBXZcp92FFvRexE5CbYsDBKH3So
	 hhCFpyv0iwFzBJNo8WsScXzZKkpsniypU+qjgxXFse+ug/TQJaQ1sOVDd1NfbZ53wGc57
	 0A3dL+e4sdPve9nUZ0cBq74q1GlYwQzW8wddsrtCtkxINSax1gzRFToUoPEFVhU0ci+Aa
	 ZzJkaHLJHetS9FgjypWfvQ/fpoaQ17jfZhUnx/EGIjrpqsJX9Kzyp72gQMFJXNrhJFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fz69IMt/n//1QBjWMVaVV0BoX6thDc49C43AQbj9TOA=;
	b=P02by3frKGVCASoqJgVuHqU/gbad0uJaDiJhisx9psbyQGBqBTYgi22gG+vGFNnISQ6h
	 Cf1IBYdSUfemRgpfTBGcEx/Pe0Oi1D6WbvjMf8+tSmwvlPZtDYhvo7iJr09nR5W4HWs4j
	 HU+NRPLSOzqyj0YLKgluTZZjlu6arQwrBuOYLYZfk9cJZNCL0X9aD2R0VwhPgwddYXDQU
	 A0poILz501d6qJ0i3mqP2Vmpu9bBNRzhDBwH0SbRTOUkRbvoxv+9Q2Ijw8xwnlxk8EyAF
	 PBpcxOqjzL7/yQEcdYwiqibCHt8VW1mhCNKHfsZlDHtzCWbw+2fEwF+CSnEU4uJuLuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rm3QIPKx;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CFC606A683
	for <linux-clk@vger.kernel.org>; Sat,  2 Jan 2027 14:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1CFC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rm3QIPKx
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f8a016f68cso12641275ad.3
        for <linux-clk@vger.kernel.org>; Sat, 02 Jan 2027 06:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898753; x=1799503553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fz69IMt/n//1QBjWMVaVV0BoX6thDc49C43AQbj9TOA=;
        b=rm3QIPKx68G/sa7Pi1Nd//Ffv7MRaa1bbae5MFneIUMU4QT0LY3HRgRJ3Aq3XZbhR9
         fdmI2MxmwgQWDcx9ake4L4ogPBIvqGs6HCZvX4gVvkFG4YiN9APg3uq44ZIlRAo1YjKH
         nFPRctmJ3/Vn6DnEz4H/eEhCNV1o0cwe339caAx3hmATvrBvsD3V5SA87XrhHKqx0nUM
         JBk8u31bMDyx5NaTIleFaWc6MntRgjI3iMH6uBhpyPzqSaspS5vo294S2xKzRhoRZOPE
         1KnT7S3B1vqVECGBCAyB8Nm+tQWlmIG4YNVnYgYpPy8R9+Yz94EelKf8/SrYCA0PTTeG
         6jAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898753; x=1799503553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fz69IMt/n//1QBjWMVaVV0BoX6thDc49C43AQbj9TOA=;
        b=nzDsQtXynO7boTh1vZ9rlsQRzvCZ/pdfCq5oLouy8PWj3grIHs7Z7aOf93Qb/0XZcJ
         FR3oPxSm5BDQkwFjnPG9MGP2XUlEdkVyFPP5lF0Dege8pd0+CPir85byECYiY+54vZa3
         XTeBe01Gm9jdIgR57cycYtnpBijkFbPVydCrLeLmmO8HdNNdGQru++bu1U7FM+1idh9m
         Oc8qrKeA6Q+3rVBJi9g/JLH7P1W7fFcxgQ55lZJG8jtIeX45WC5Przzc2aTR1jEhNwSN
         wnam09YPiG4rZfTYcOArsL6z62Jw8L/miIhnnU/fK/W/zQaXGt0B2fbUa+VHCmFY9eoG
         0AbA==
X-Forwarded-Encrypted: i=1; AL+hErFY9eg8c3A5VsW4gG9vvUy40jz4vjmNSiP1D47ZpInozx5sGe/giwfgU1SKuk+zUn+hwZRbX5Uxajs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcMntfj1gZbKAXEtVaNQHE4dyhrv3HOFLuIPOMgOdEAs1ISEHR
	hCrzrXqaE35G4rtv0ugte1Lb4cS83y+9V65QSgJqSPplbS+wu1+qqN3l
X-Gm-Gg: AZFdTZetEDN7GHnAWeRfWQSNvxx6Szcuc2b/scBhqKbTxKIbFKNyFKRknQYZt5A41x7
	aVAmVcXFJ5fg5ZB4SAjuiAwrcywEiP1t47lZpXaE4HmTtTPZ7J2h6b8bEEiRCb/gXG1LIGWjVV7
	pXLRM3mkelzOUser+tLE0JVUoGV5Qf+C9+p0P1byuUaopbrkKMpZ4JixniEhvGqiUIk+PxG+0+j
	AolDIoWplWjewCaC8Jpw6YhWqDZlj8B507cSQk8UAPDoZnzkN+Qpj1tIkP1tfq43nCRRujKW1Vr
	LI9rbAv9ksvaQN69YXNlCxGm8EALrSCEdQguk23sYM2MPPgmCTpjAFqy9OWzuQx/WCjdTS/+aD0
	HAX8mp82zYSudZyUDX20kiqsoaXCJRxrDwGRitO89zSCcn5djwKC9FfzsW37dgkpuRiaCkvUIla
	mzgOfUebDNOnQeNTE2rHSq5nSrka+elKMo2hTKDYCw9ENaLDNPYUrLgqa1Yt9eIgvGeTT0gSxR1
	3jJaFFAxrxW9DDt11b3hiLwPmTZy+G7QGyA0Y2njUatjd/oBkDJ1h0Q/K0vPE6+hWqCp761rYNa
	GGWVMSf6C+D8RVZgQTxTqJfJ5JQsR79iZnR75UHqzr92KFQ9TvNWHnorpyHw6fF2aorlf6Zor4U
	qWshZD/3Fxw2gsvnUL+bLlMOuUNoey65kbAbxLc3bQb9oPXP6
X-Received: by 2002:a17:903:3c4d:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f7abdb1511mr234810795ad.36.1798898753017;
        Sat, 02 Jan 2027 06:05:53 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:52 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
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
Subject: [PATCH v2 5/7] clk: bcm: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:04:00 +0800
Message-ID: <20270102140417.1204477-6-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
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

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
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
2.98.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097640;
	b=MdIoERo1Lpv5hC9YktRFxU5cmnSmBDvw/QhDArb46+RjI7C3rv9DjS7bl5OJF3DcPWYQ
	 Lavy6l3CIQ2ZkPYwjsUlkuRKBCYevQDmZAyWRfza2TkFwXNATZRUoz0l8gqlmkHdxruN7
	 6lMEoYR/kVjzgpmF+vMRm/Q56aM06tCQVDOMnDN3wuLantXF6NgIYzOTF778dCLo09sHD
	 AGjQzMrnxtsWd8bcZOqmnZ6LMKAyZtEL3mB7F+xZkhvOXxd9tcTNOn/mxnRocOl31Abou
	 j7WcsRQ/r7qfTv2PZGCm7p9Joa/bUAwsgDMpNF26lQXEXQJV+MhpKR7RoZWQknTOz2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i587rbj+I1bgOAQapgX+N/H8bZJHSHwMkHXjrbTWbNk=;
	b=lOrOc3e1Pzn6zFY2Q4pfajriuJTwMEV5OCgugTlkyc+AKGs9TEBn1t3gzVgf0c8pbB2D
	 +pxjAwnpiT6kWrHcz9uXZWiQIjcIOwHNwuEPFqytEf6uNWvTAQy8AGp+XkrED0w44r7ns
	 AplnQxV1BnJgyTqua2kH6Fb/WTZGPAL6QeqiWl4S10A/NOVbm+q9x12bINdRiaTa+BZd2
	 nVqHhQaS95JE8NgQUkznOh86iMWX9DeCqZoGKs8E6iPJQHxweSJpjEtf78fikbbKELxoh
	 XS4IMQWI3Dsh3waE5KWR6dEYGGyKERTUVAXr9wahYIcmB0HxzeVGpXsLUU1DHnmTMPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glAVKRUW;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22B8606A31F
	for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 07:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E22B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glAVKRUW
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so2041748eec.1
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 23:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097639; x=1798702439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i587rbj+I1bgOAQapgX+N/H8bZJHSHwMkHXjrbTWbNk=;
        b=glAVKRUW72BEAHvte/9fKjuRd3lTZ0JMHAmqk37pZJ1WhHLa6qMWPk7CiPf/zhz5ZC
         7tQjktxHuvkop4kKKtqSEinlMG9l093vhLTmoaijWNh1lCv9yHLVqDlLSAVH8LzSYI5L
         tNqSpot1gIyNDv9ta6iNgNDTHg01PJIKuezJJh+nIZ7t93DlcFqybplf+zepEaplccsi
         c8qSzvfCms+laUklBxGPpphY5T52QY2xeSWo3aIdPNovufirtkBf3fCDQoR7rgPhld30
         MYS/iFKoHYYIL52vC4LnBRb+ohZ0WocWTyvaTyTt6LnR6gVGOspu54A/oV8ug7wC5iQj
         3Kmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097639; x=1798702439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i587rbj+I1bgOAQapgX+N/H8bZJHSHwMkHXjrbTWbNk=;
        b=c2JUd+EY1lyasjs0LoG1ofiV2zLvPwq96FW/GmIOloO3DuIV788kzKj6XE8YtLQWEU
         cjLN5s4lbrGtps+lqsU9RzdaRhAWDjHxcNLxGGdrUEhRnp6+kbXwc0imjMnmKRaPbFaI
         qlhgdMmsyfDZdhBwv9CWxyvdSnfDmDPmBh+d1qhqQnTyH0w8g7a0ATNNB9lpY6kf6JNm
         olVKrTmNg0GlehFkHd2yG2XlOi1/w1V9tZLnNzA7Wwr5cU9gaYp5g4xAalX4yJvKNT4W
         XsvPetE7yxFgcrGGSAP0V+5GqJyB/FjlnfU6H4Gh4w4woTkdmuiZihfq6D/Bll3lGpsi
         HKOw==
X-Forwarded-Encrypted: i=1; AL+hErHrHo8Rrf7FXA2YG8r5ATlXs7ngoJk5wJiT/pheblHnwCg0kXpC40gXpauhV7BlHQCoaEKWdXT+/8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFX8cLoi27PM12Fws7lIZP+kLoONJvgXav0aVsY+mrLb57yTTS
	cQ4drtMMik7hj3WEG/bPrMQ8z6u9kUYllHF64UsbkdR3HmAqM2Ml/GmO
X-Gm-Gg: AZFdTZfzXfa2BzJ1AA6w+0um8o8DBjbvRdTeqyxJfvo3s9n2LaRBk5NHgcQdyQL+OR8
	M8vZWM4CtxhhzaY9kqUde246O5UaoxEsgefY0APdjBIgeH8xfdB5yQWwDLK7MwkHH1ljtzpy5r7
	ANGGoq9CFRC9Nwwo69Ovkr3w6jdjEZ8QV/IDYql8GV5t0redmoUBcNJpOXWvyqQx/SFRl1whXta
	zV2m2ZdzAAKEZpvoig/VCF/YfAjXrx8xUSM6eDKBkOyz85aF/0StSJBYB+thryuvgGTDKu1nzVX
	bBBZznqOcuGfwB4fTyLS8yO4yg+eJpU46t7cFmMYLwcA/GWdxCOzBYuDUBt09YcZPgsDBLIWm61
	Tir2h61cDKwQ+89A8TLWsXVZ+6IuGeZVwi3aDUSHJ4w00GS+DZZAd+y/sPMyb3Ag0DgHoNLH0u7
	2z7dbDAnNreXa5lg0puPsW0tTl6eO0f/vA4HoMeuuPNC1oEpMHsx+1x1SS78FkmLlPlJRBowmK0
	92/k49+wYSQLWrmAf6ifg79/yIUbg8RLaXyTy74nv3PEdXztINWNZN9i+NBDGENad+UFi2fZPw4
	6v58+2+5bYLloRWDqPjevKSHFvf8DgxrXXPO2/fyVWpGybaml9h4tDh6pBDVsdBK+/vTYwD+Lvp
	vAyzuxad3ucWUSanpTYxMnEA+sjgIGjUZc5/P0NPv1uzg3vceEAJoFriXqsWl/+JjUg==
X-Received: by 2002:a05:7300:d505:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38b27967c3dmr11661489eec.20.1798097639059;
        Wed, 23 Dec 2026 23:33:59 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:58 -0800 (PST)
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
Subject: [PATCH 3/7] pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:55 +0800
Message-ID: <20261224073316.285601-4-hjf3108@gmail.com>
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

The BCM47622 uses the same zone control layout as the BCM6846.

Move the domain table to match data and add BCM47622 specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/pmdomain/bcm/Kconfig      |  5 ++--
 drivers/pmdomain/bcm/bcmbca-pmb.c | 42 +++++++++++++++++++++++++++----
 2 files changed, 40 insertions(+), 7 deletions(-)

diff --git a/drivers/pmdomain/bcm/Kconfig b/drivers/pmdomain/bcm/Kconfig
index fb0c2baea156..66b92e875490 100644
--- a/drivers/pmdomain/bcm/Kconfig
+++ b/drivers/pmdomain/bcm/Kconfig
@@ -38,8 +38,9 @@ config BCMBCA_PMB_POWER
 	default MFD_BCMBCA_PMB
 	select PM_GENERIC_DOMAINS
 	help
-	  Provide power domains for BCM6846 blocks through the shared PMC3
-	  Power Management Bus regmap, including the XRDP packet processor.
+	  Provide power domains for BCM6846 and BCM47622 blocks through the
+	  shared PMC3 Power Management Bus regmap, including the XRDP packet
+	  processor of BCM6846 and the SPU crypto engine of BCM47622.
 
 config BCM63XX_POWER
 	bool "BCM63xx power domain driver"
diff --git a/drivers/pmdomain/bcm/bcmbca-pmb.c b/drivers/pmdomain/bcm/bcmbca-pmb.c
index 9a631b7b0360..d95a4a52b265 100644
--- a/drivers/pmdomain/bcm/bcmbca-pmb.c
+++ b/drivers/pmdomain/bcm/bcmbca-pmb.c
@@ -1,16 +1,18 @@
 // SPDX-License-Identifier: GPL-2.0-only
-/* Broadcom BCM6846 BPCM power zones, accessed through the PMC3 PMB regmap. */
+/* Broadcom BCMBCA BPCM power zones, accessed through the PMC3 PMB regmap. */
 
 #include <linux/bits.h>
 #include <linux/mfd/bcmbca-pmb.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 
+#include <dt-bindings/power/brcm,bcm47622-pmb.h>
 #include <dt-bindings/power/brcm,bcm6846-pmb.h>
 
-/* BCM6846 BPCM zone control, in PMB words, with eight words per zone. */
+/* BCM6846/BCM47622 BPCM zone control, in PMB words, with eight words per zone. */
 #define BCM6846_ZONE_CONTROL(zone)	(32 + (zone) * 8)
 #define BCM6846_ZONE_DPG_EN		BIT(8)
 #define BCM6846_ZONE_POWER_DOWN		BIT(9)
@@ -33,6 +35,11 @@ struct bcmbca_pmb_power_data {
 	unsigned int flags;
 };
 
+struct bcmbca_pmb_power_variant {
+	const struct bcmbca_pmb_power_data *domains;
+	unsigned int num_domains;
+};
+
 struct bcmbca_pmb_power_domain {
 	struct generic_pm_domain genpd;
 	struct device *dev;
@@ -86,6 +93,26 @@ static const struct bcmbca_pmb_power_data bcm6846_domains[] = {
 	},
 };
 
+static const struct bcmbca_pmb_power_variant bcm6846_power_variant = {
+	.domains = bcm6846_domains,
+	.num_domains = ARRAY_SIZE(bcm6846_domains),
+};
+
+static const struct bcmbca_pmb_power_block bcm47622_crypto[] = { { 0, 1, 1 } };
+
+static const struct bcmbca_pmb_power_data bcm47622_domains[] = {
+	[BCM47622_PD_CRYPTO] = {
+		.name = "crypto",
+		.blocks = bcm47622_crypto,
+		.num_blocks = ARRAY_SIZE(bcm47622_crypto),
+	},
+};
+
+static const struct bcmbca_pmb_power_variant bcm47622_power_variant = {
+	.domains = bcm47622_domains,
+	.num_domains = ARRAY_SIZE(bcm47622_domains),
+};
+
 static unsigned int bcmbca_pmb_zone_reg(const struct bcmbca_pmb_power_block *block,
 					unsigned int zone)
 {
@@ -205,6 +232,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	const struct bcmbca_pmb_power_variant *variant;
 	struct bcmbca_pmb_power_domain *domains;
 	struct genpd_onecell_data *onecell;
 	unsigned int i;
@@ -213,11 +241,14 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
 	if (!regmap)
 		return -ENODEV;
+	variant = device_get_match_data(dev);
+	if (!variant)
+		return -ENODEV;
 
 	onecell = devm_kzalloc(dev, sizeof(*onecell), GFP_KERNEL);
 	if (!onecell)
 		return -ENOMEM;
-	onecell->num_domains = ARRAY_SIZE(bcm6846_domains);
+	onecell->num_domains = variant->num_domains;
 	onecell->domains = devm_kcalloc(dev, onecell->num_domains,
 					sizeof(*onecell->domains), GFP_KERNEL);
 	domains = devm_kcalloc(dev, onecell->num_domains, sizeof(*domains), GFP_KERNEL);
@@ -229,7 +260,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
 		pd->dev = dev;
 		pd->regmap = regmap;
-		pd->data = &bcm6846_domains[i];
+		pd->data = &variant->domains[i];
 		pd->genpd.name = pd->data->name;
 		pd->genpd.flags = pd->data->flags;
 		pd->genpd.power_on = bcmbca_pmb_power_on;
@@ -260,7 +291,8 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_power_of_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-power" },
+	{ .compatible = "brcm,bcm47622-pmb-power", .data = &bcm47622_power_variant },
+	{ .compatible = "brcm,bcm6846-pmb-power", .data = &bcm6846_power_variant },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_power_of_match);
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898729;
	b=e4mkl7QzAkQf3AJ598+Fcgjx9ujNQBjWxIPiGRXUdsXzXHKGv717iNg1Bd9WJC6bXxrZ
	 XiGJmjQvJOhphKg5ezty1/ZyyWzad/90LI+6PZamWiAkP/AR5M/EPwzE2VwRY9rFdttOA
	 /S7XK70IILZP1F/Ix5DNbzHpWL2G+RXMFj/lVKluKE9LJqo57LuxiTxWgX99KF/qtz9aa
	 KEz3eX+xExvrKlmQnaJT0PjMNX7SEOFwA7PvuNw+TNUfH2myB3DqppUlDuWKDugIp5qX5
	 7DwqfWGiTpmPdQfZs5TTVibpJdI9ceQBYzHGNVoBBCBvUPk2W90yDDnFKEX2GQ/VjKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JKgMad+DV/p/NRhTQv38Jq4oQq3elaEVZd6ntMgEzKY=;
	b=pV+1M/lICBNT8U0jY41zZ0pOGhzWBZo82SPluHaAtSzPMManzrmh3EmEA3kfl1vqJRsC
	 oNl2tEsT4Qdy2wBQnw3OSxqQFAuflJLcvyQLpnEbg0zHJD4j9rtrBI32hqjmsHtMhuiLx
	 L0SnUzZJS2V23Wq4C6V0VGBH90NFS6GqzqEg+ZvQcJdmvZhZDpNFAJa0kzwoiqdKdTCdP
	 V74JSnKyXffUzKYDom0zhZmyJJRNdsVcN5zeTfe9o9X9RmjnlWmjziNWw9HGCk1UPPZwH
	 MWzAULY5j3SLObkBXTry6NSYytKdGs7GZnUByWi3mt6ENK813iIrWH67usk6DkUF36A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgestAP1;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DC7606A689
	for <linux-clk@vger.kernel.org>; Sat,  2 Jan 2027 14:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DC7606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgestAP1
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f59c999af7so63438705ad.2
        for <linux-clk@vger.kernel.org>; Sat, 02 Jan 2027 06:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898728; x=1799503528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JKgMad+DV/p/NRhTQv38Jq4oQq3elaEVZd6ntMgEzKY=;
        b=tgestAP1zGawpBCiweu60KOP689vjcak8Awv/2hfEKHAWW3rO7aG4Aghg375ZDM3bD
         gZdnAiFkqgcD6S7UiglYWyNKb6oCYZ6/UkeTWSrt9O8851UFrYQOZ0F45G+temIGGpU6
         oKI2uxsT5H+Oq+LHKZr+sbdWcS65WwqGeKNryeIU1XVuie2O6L6ZD2sreO7HlhJddKGL
         SsM+rRgSf7a+YMHw4yIx+69+7KonZznaLfqGiY8jZabRFI4Kg8CUHAmQhoD6aL56yoPD
         1tMhP1XBZofn4BQE4G0NjTPRT0XRAAb2bxjMnkz8JabvzYpvKv2u1BvVa3ytNKVMEv2z
         XD/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898728; x=1799503528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JKgMad+DV/p/NRhTQv38Jq4oQq3elaEVZd6ntMgEzKY=;
        b=C5mvtr5S3wTmywSaxprMvJ/8ydgLQcBgYOB0jXc48XNC3XpvEIPYxkq/5mbGm7VUy2
         9f0pYR9S/ZmEq+F/KRq54sPcVWXw/l4FxAtvfnumpg7v8v/qKdF5JV5A2HCHkNwSPjfB
         /7NtLFs0rRgb0nUxZcA6mX51pxYxs2i4v0eqQdGYDTrUEX++b+ae9W4H/3+AQGzQWR+1
         AknrJ+NxKiERVsta1bk8cmYyDookb6lvMn2X129jsqh2Ns6lUbnX5mWo/hfhNb0zbq+j
         IdUYSY3kXcIvxzJgWWOVJ2h6O0Jzbb+jKqfbfgKsOu+tqTyIFXgYNvPNoyInNV/x98fT
         HG4g==
X-Forwarded-Encrypted: i=1; AL+hErFFP7YZ8jbuhMkN7/sdbSL/CCiqxkl67oWWesd6IUnDxaSCyhUZNcJiBQbwKvupDUHoeaA2r4POz04=@vger.kernel.org
X-Gm-Message-State: AB4q+uGg6jYHemmVQKwwugKTL4DhXHHCxUocxTclT4sIBBZOGjuAeEsS
	trXWFo8/RP51DydF0RimLFLEt/OXtRRm2WKoHJCtQyJZFcpS5RnY/oXp
X-Gm-Gg: AZFdTZfA41bkU97tHp85CxLFHqzoIro/9hRVQVlq4AClF3P/7jjVUtrhr5a2VBAFA3c
	JFWhHQZHkt71X/1Ch5snTGx/AdeD2r4FD73TB6Vs5US//U2m0ME7vo7aC4f1ewE3I2YHZpewrG0
	FZ4+AB8F67EYG9N2ETR9p2w/GvjC9KAkWecbbpSZHiQJ/RlKSgCH6dKelHgndB2QJ6nSr8qUJHj
	1e51gfswNR8ArS6jXVrLUfMvdPh2TtcAcQ0jkyMS/HnggKuxbPd7cAScLYb5GqSgxIXGCtMIQPL
	SkW183HGuG37YSGOZfb9jkax2TCrrpL1Bo+0hem45c6j7Bu5+wyudpBPKl48+BgFx0jcGAhK9d6
	jCBPaWQomMHIAba6OVm/PTDqmDevzsUKMRr05hsOvNYdecSQirxAaKtzRp/yk3wi4ujDwgFaeTY
	QZRQGk8hdepKpLUl3rsy5T4Gf4n/Z3MaZcYR2gnh87RqMTlo+RPcJ9y6/IMMsZUgPh58iChjFbW
	xWdHyaHzuQUdYGXc1XgW4qi9+N7MU2I3y8v9XPSuzTaVYEu29Q47VrXVAFfZ/YAlbUHKZ+2pkE8
	IBCSDhK6wPwuuKxm4MEymMMKd5RdyO526duZHUkrI8yV0VYWM9tPh2zTg56Dgbs49Xsib9JFPV1
	uvuFLHSTUgN8naDMnApU3f7Dzc28hAnr02RNxgA766Yy/ydWh
X-Received: by 2002:a17:902:e891:b0:2f7:20be:acc8 with SMTP id d9443c01a7336-2f7722ff46cmr273049835ad.34.1798898728189;
        Sat, 02 Jan 2027 06:05:28 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:27 -0800 (PST)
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
Subject: [PATCH v2 2/7] mfd: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:03:57 +0800
Message-ID: <20270102140417.1204477-3-hjf3108@gmail.com>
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

The BCM47622 has the same PMC3 keyhole interface to the Power Management
Bus as the BCM6846.

Move the cells to match data and add BCM47622 specific data.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/mfd/Kconfig           |  3 ++-
 drivers/mfd/bcmbca_pmc3_pmb.c | 38 ++++++++++++++++++++++++++++++++---
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index b2cee8a493d9..e72ee103fca2 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -209,7 +209,8 @@ config MFD_BCMBCA_PMB
 	select REGMAP
 	help
 	  Provide shared Power Management Bus (PMB) access through the third
-	  generation Power Management Controller (PMC3) on BCM6846.
+	  generation Power Management Controller (PMC3) on BCM6846 and
+	  BCM47622.
 	  This driver provides a shared register map for the power-domain,
 	  clock, reset and hardware monitoring drivers.
 
diff --git a/drivers/mfd/bcmbca_pmc3_pmb.c b/drivers/mfd/bcmbca_pmc3_pmb.c
index c49bf3de8d48..f25b6b8bfc2d 100644
--- a/drivers/mfd/bcmbca_pmc3_pmb.c
+++ b/drivers/mfd/bcmbca_pmc3_pmb.c
@@ -18,6 +18,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/workqueue.h>
 
@@ -49,6 +50,32 @@ static const struct mfd_cell bcm6846_pmb_cells[] = {
 		    "brcm,bcm6846-pmb-pvtmon"),
 };
 
+static const struct mfd_cell bcm47622_pmb_cells[] = {
+	MFD_CELL_OF("bcm47622-pmb-power", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-power"),
+	MFD_CELL_OF("bcm47622-pmb-clock", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-clock"),
+	MFD_CELL_OF("bcm47622-pmb-reset", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-reset"),
+	MFD_CELL_OF("bcm47622-pmb-pvtmon", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-pvtmon"),
+};
+
+struct bcmbca_pmb_data {
+	const struct mfd_cell *cells;
+	unsigned int num_cells;
+};
+
+static const struct bcmbca_pmb_data bcm6846_pmb_data = {
+	.cells = bcm6846_pmb_cells,
+	.num_cells = ARRAY_SIZE(bcm6846_pmb_cells),
+};
+
+static const struct bcmbca_pmb_data bcm47622_pmb_data = {
+	.cells = bcm47622_pmb_cells,
+	.num_cells = ARRAY_SIZE(bcm47622_pmb_cells),
+};
+
 struct bcmbca_pmb {
 	struct device *dev;
 	void __iomem *base;
@@ -228,11 +255,15 @@ static void bcmbca_pmb_stop(void *data)
 static int bcmbca_pmb_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	const struct bcmbca_pmb_data *data;
 	struct bcmbca_pmb *pmb;
 	struct regmap *regmap;
 	struct resource *res;
 	int ret;
 
+	data = device_get_match_data(dev);
+	if (!data)
+		return -ENODEV;
 	pmb = devm_kzalloc(dev, sizeof(*pmb), GFP_KERNEL);
 	if (!pmb)
 		return -ENOMEM;
@@ -263,8 +294,8 @@ static int bcmbca_pmb_probe(struct platform_device *pdev)
 	if (IS_ERR(regmap))
 		return dev_err_probe(dev, PTR_ERR(regmap), "failed to register PMB regmap\n");
 
-	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, bcm6846_pmb_cells,
-				   ARRAY_SIZE(bcm6846_pmb_cells), NULL, 0, NULL);
+	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, data->cells,
+				   data->num_cells, NULL, 0, NULL);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to register PMB functions\n");
 
@@ -272,7 +303,8 @@ static int bcmbca_pmb_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb" },
+	{ .compatible = "brcm,bcm47622-pmb", .data = &bcm47622_pmb_data },
+	{ .compatible = "brcm,bcm6846-pmb", .data = &bcm6846_pmb_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_match);
-- 
2.98.0


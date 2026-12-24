Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097630;
	b=KHRVa20o9T6lj60MtT2Lifr/IexMdkjMpU5ELku4wFCkGdm6aQCcpeJMV9JXSpFaYOH6
	 16AEbgvt1CnJJDCi+HM4KZO++x2bIKeJ2oO3VjFmqv6WMJqQGfxyh/O7wYQSqdlHDzA7i
	 OcmjyNngSVpY1RcLuz632h0OsjxBYaHzv7/oY007fiYZyEQ1Bbt6lbdvf0iTx7SXGeCTt
	 2YxjYx61sXkPLvCpE6becwXTPPaaN6r5QVC9l+YM21N31KkE4711nI+c8w486RA/7JOpV
	 FHgcru3HxHShh++Kyl5mXhNZgb4OIk+0jvfIlP5tVQMB8FlLQX+Lob8WnHJZYyY9cNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T1GX+HEFkF1Ixo8nbxukoIGodZs6g+Ci7b2/NcRvagc=;
	b=s3PIVsn2i8o+Ot7FdddGHr7FtNiiQErlDUa/ru9F9fKpgzcxoocQJBSlbHvRrrV7mJg0
	 6UrYogZ+Kx4cU8ynMkT84P6ZVktWU2x+9+noekk3ckgQHrHHAs1XHiuTxORSmHjcLM+9s
	 mistD5Xh0LcTKbD/Pc8uxVATjB1MyPhtai/6I9IuqE80vKq+Rq8n8ft8oabwdFGC/rh57
	 WIa+lqFoUhKgMLTSC/6XifcjObERuqC4P87Z6Mczbo8nS7HjpXI3MfrZHAIRHXo1B/q8T
	 ubYlGkOdUwFEkXn1kqWEKIEbArVP4beckViBp4JxJqjHZBgU4n9uhkt7NuQHE0rvlOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwBatOT+;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA6E606A31F
	for <linux-clk@vger.kernel.org>; Thu, 24 Dec 2026 07:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwBatOT+
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38adaf3b69aso2787981eec.0
        for <linux-clk@vger.kernel.org>; Wed, 23 Dec 2026 23:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097629; x=1798702429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T1GX+HEFkF1Ixo8nbxukoIGodZs6g+Ci7b2/NcRvagc=;
        b=jwBatOT+bH3613qMvHxnF5/I88s7Udk+IRI+71Z7DPR/O1ow4pAPlgiHjhBrK8HdNA
         2WxwOYPtOGwVmZbo0zvQpk3OmCFbZ5Ty9oi/fo9AXgGJe0QJ+6o8JNdSOIgV5BUqhosi
         YhMgstrDHscGXPrlsJxQ85pgzSbQ0SI9DC/tkfdpJVwFC8TU38J09QFRKof26fetJFk1
         QOwEW8MlLhw+jMOhq3RFoMqAteEFF7TBvz1UIyN/qTv4ABv1rJc+1DMDEn+yIizPPAP3
         bXW2n+nFSW6xKMGpLiSjBagfLvl/Z/2GMxBltcQIUGj7QpWEnEQvmZp/g/FjZER9acma
         c9Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097629; x=1798702429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T1GX+HEFkF1Ixo8nbxukoIGodZs6g+Ci7b2/NcRvagc=;
        b=mSp4jBBjfDP321EW8gZYvkYb4zyo0/53Jnr51ksjrQaCrABIP0uRoRvxUrq/9l4Fv6
         R45QnS0L8nyvEr9Z0V6U6C0k5FzD2GWEiv02gZP6qH+lx+MpzxJIQUwqjhwS4f0vhPtj
         IOBS6tgRd6sS+xaAe+P/uYKoLPXdB+FT3C71DRAat+ZJDnsBMWAYDNNmCAfeEcHsXx6a
         i61Q9nrJJu7XkIM+IVCNViYq2J1IHOgRy/oZhAHwO+jxlenrna+x507WlMImVyY05MLT
         tvlUVgfBr/Cl+8+/GH5kxKsIHEo8H6arhMvZZTFnEotleVrsgjLH6zlj9aNviEpKDGlr
         zafw==
X-Forwarded-Encrypted: i=1; AL+hErEGgdir/28OgAwAlytxmhvWhv1+4aMLJm7kN2w+Z3wfRjPgZawGEJc+bPsrtmF0wdpzm+UGNJfj1mw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlYJOpW7aJAYvHX+RQZqRToVhRSwF5avwHqWQFOIo3romdvety
	h4An7JVvtHFcFZ8xke8SOVx3v7VkNJSMu9RgpvNTEc5yRaCbo7SlBxtZ
X-Gm-Gg: AZFdTZfHBV9ieNCRKGhj0F9sOV2zaqPjp/8EdMN4KNPp2KCDao7qBlx5PkL5cSpviev
	9H8ZdPutHoqA4U0hALAeEinyHKzRLpumyPP4bIcPQBJlAFq0esErUZu4k5NEIa6u9TGEwclKYBU
	6Kef+hz3uY+jbMJivEf7P9tlWCNbr3o8CxFv45mldCm2vqr9pHueFrV8scDdRF9I/jteIbOn0p+
	ZVzz6GJ6vKMCODJSQb22FZJjkQIGV0ajaVnskAHkUJffORJlIQs+9p3mlMv3KNYU5YrwFEyrI+m
	UTXvJotW/B2zcZx4neiuNP3BLLZnw1LeeIxaeEhfCVLVS/wDUIf6ftOd9tY1Zz0Y7tBzaK5Jewu
	ALoMS5jLnXJk9lgh8QpQEVx5PaRfcc69IQCfvaNe8cIz1GEvLvRYjTGVGQsUN2Js8QUghkBIQqN
	RjATHPh+4XgKI3mREiQ1bVr1yzQFu6z2SyDcjx2j2Eqai5SdfS2zOCSVu04VHmdJEgUd8cDavpu
	Am2QNsh2Rdrj72RB0f7POrIUe44pXZMJ6C59GyBmV9L01qOifivtXBdAmvevmKC9dAQw8H65i8L
	uHhXB9Uiht8f00NZUNWiHWKMG+JZQ6BzyjsIhSqdU7aLy6lJaYO/XGSd6QIT3Ij/SDUzNvciCvX
	AP97Q4Jtbb2c1OLQ7TW4v5N/S86beAYZrsfv8AkU38suF2i6vCrUoVtZ/PE9gQWmvlA==
X-Received: by 2002:a05:7300:238f:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38b1822abadmr11175056eec.7.1798097629194;
        Wed, 23 Dec 2026 23:33:49 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:48 -0800 (PST)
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
Subject: [PATCH 2/7] mfd: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:54 +0800
Message-ID: <20261224073316.285601-3-hjf3108@gmail.com>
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

The BCM47622 has the same PMC3 keyhole interface to the Power Management
Bus as the BCM6846.

Move the cells to match data and add BCM47622 specific data.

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
2.53.0


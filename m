Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156274;
	b=ggsbvPxTWOr+3rO/wMUMSMw3zMDhHrH8Jyk6cOn1pa6sUiRviKrgLgLqOf76aQVDKHeC
	 afe5tbFYo6TnNtC89L7+6gLqkC9A3bibgV+GdCSUZhd5yf3rXGtBR1r4nvgPW3VVckmYr
	 07lIQ2+uMNctt2nGsWW6rfYYqQg8XA3swZygha1OpyfRE9bw0fNRb/EmaFAmH3/75liAx
	 w3ZHxVV0fTHgbkzF/Cf9ZW/n7vvQzGyOVISDa7qm0PmWMzyCD96jNhv4siibFx67GELXL
	 fenY5C8TxBMx+Mtb1l57zbYBiOFiI/Lffl2f5ZmfpmRQxEsPVdixjR+9xhBFdh9j1Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156274;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ySr+XkMUw9Rc4RC1DrO+6nXQAtEXJ3HjeUgD0tsjOfE=;
	b=OfWo6xRWINZYey2WiAr9NUKPc5tO8aADvQEQn+bvcPDcjUSOaM9uqP3FhQF6OXmt70+m
	 uUpGT9s6N4KeK2hxseCLTf38u3T6yax1nTyhTfNwiIUZh02GNMZomHpdM8W5exx5SM0e+
	 OEn2hqkp1qcr4E3DTp9KN9n4O3KZKS/3VjAiQ9gBLRO1BsmUlEUMhlVCmXwU92XEmBt3s
	 MTMvEzkso82ZdP/iFLLEIFH730XpzttF1NqJG7o7Sl9foIoq+EKKeTzZRYW067U/05R6H
	 EGKVaYf7JosfpVKuESVrqONEVv6iQ8KIF4MSQZygkS9MRiWbPZKFPYxIS5n5lORvRCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6CF60A2626
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 10:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F6CF60A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so18236345e9.0
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 02:04:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156272; x=1797761072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ySr+XkMUw9Rc4RC1DrO+6nXQAtEXJ3HjeUgD0tsjOfE=;
        b=GeYycV0BJybAXlNiPvNtN8LF3UPO721KFehTpAyHZ/JUJJ5A/Om0q7DM9O6KFcTWBU
         A1ymCzjG0Q8Zmh4iYcWb/wxhRhiS57CpbEk6XsWS+8S2HLQjG4qdpQnQI2GlRQSW+3xv
         madjvtw7y4tzNc2P2pu9VM5Ru/UVmGhvCL0JU8MlUXEUA8s66/frYZw36OLSjMxYjDlH
         ebNe0l9x/Jg3n08JJb8EOfoZ+7aDkhJgW7AlXQMv7U3oQfXLLwEE2X8hMQOuhG83po96
         WzOyHw5mxV7nGWC/wejez0yOPeuOZ9oOBqjZKJnnzgIrqHiTcAq+1j4ped1cMKqPUTnk
         nT1g==
X-Forwarded-Encrypted: i=1; AL+hErH6ffzRtBGHPdRXOu3793G6MBA5Y2I4O32FsoNvph6F49J9apKd+hp7ZQHXAw90pySTIOBTKoqCehg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZU05pHJJTNeRYdZSOpInp4YGFoK1HdP4eMR1XEQWGTirGx79Q
	zKxBoEd8KkWsn/2/stCU1NXX8AaWHtgEMtO3ULJCx/uC3wTNNoOIYF+x
X-Gm-Gg: AZFdTZeq1HcvORG8jLlOmgzz9SIUnVVPfH35piUqWqjR6S9AGqwiLvdTBmO0kmshCuk
	mfFafxWtJNWUgWJJSJo9jqwZ+1XpFJOo8JJ9q3GEuYHpBD2Frxv3A2/gVJPHISIYUqE7tf/WBcl
	QCCDAcaembre9jKV+cxWAKe1UrOTkvLRGuIf+FvSuWEnmre90DspTRoyFG0ic2q89V84T1tE1rv
	SFQuTLeBqewi/NSrlbyRmRXNULgYKUKS/uGa8gGN3GsH7mbNZ5/4c+x04rVlTvZAa/PgYCJ39Uc
	Bk55J1cR6HxOVN4U5BV6zkb/Ee7t/wuMh/NAMRvjO9oQnb1QW92qkB0AhWi7tIGhCo9ceZj8/Vx
	2/sGsJvVVgfvyiu0g+84+U3+E35p02FlXFJI5jgXkCw0nLf0cVtbUXjqs3ICGQFx3lgibW827Ys
	atnyeAbaz2yxDOknPZtWVCtPjEajPUnnL/wREMnGW7y8A6A8MUHG4a0crg3STvL1ppN2Hx2AZQ4
	2f2OMfKBEt/vPVvELB3Ac/YAn5rymDDCdI06POPNgHvIzX/GjOuv3Q5rVjR5E3sOzxxAJ6iD4im
	rXWVRaMuoqeQ6ohthbNFg/Tu0/6Xx1Q/spOvx/Ajz1R6lXvXQSaksDv1+8g3TBE1UnRYzO+UDG2
	P6Drydap61G5++5MSV+0qXhilN/wcVzAjsc+L9VKIRrsDZQ==
X-Received: by 2002:a05:600c:1f8c:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bc368b7d77mr58768865e9.26.1797156271821;
        Sun, 13 Dec 2026 02:04:31 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:31 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
Date: Sun, 13 Dec 2026 10:04:05 +0000
Message-ID: <20261213100421.907799-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The T7 HDMI transmitter needs its PHY switched on before it sends TMDS
data, and there is no driver for it. The PHY registers sit in the
analog control block, next to the HDMI PLL registers.

Add a PHY driver that switches the transmitter on and off. The register
values are the ones the Amlogic vendor U-Boot uses for TMDS output up
to 165 MHz.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/phy/amlogic/Kconfig                |  14 +++
 drivers/phy/amlogic/Makefile               |   1 +
 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c | 132 +++++++++++++++++++++
 3 files changed, 147 insertions(+)
 create mode 100644 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c

diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
index ce7ba3eb2a8e..a5bb4485d69c 100644
--- a/drivers/phy/amlogic/Kconfig
+++ b/drivers/phy/amlogic/Kconfig
@@ -12,6 +12,20 @@ config PHY_MESON8_HDMI_TX
 	  Meson8b and Meson8m2 SoCs.
 	  If unsure, say N.
 
+config PHY_MESON_T7_HDMI_TX
+	tristate "Amlogic T7 HDMI TX PHY driver"
+	depends on ARCH_MESON || COMPILE_TEST
+	depends on OF
+	select GENERIC_PHY
+	select REGMAP_MMIO
+	help
+	  Enable this to support the HDMI TX PHY found in the Amlogic T7
+	  SoC. The PHY drives the TMDS lines of the HDMI output, and the
+	  T7 display driver needs it to send a picture.
+	  To compile this driver as a module, choose M here: the module
+	  will be called phy-meson-t7-hdmi-tx.
+	  If unsure, say N.
+
 config PHY_MESON8B_USB2
 	tristate "Meson8, Meson8b, Meson8m2 and GXBB USB2 PHY driver"
 	default ARCH_MESON
diff --git a/drivers/phy/amlogic/Makefile b/drivers/phy/amlogic/Makefile
index 91e3b9790c03..cade5cb44005 100644
--- a/drivers/phy/amlogic/Makefile
+++ b/drivers/phy/amlogic/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-$(CONFIG_PHY_MESON8_HDMI_TX)		+= phy-meson8-hdmi-tx.o
+obj-$(CONFIG_PHY_MESON_T7_HDMI_TX)		+= phy-meson-t7-hdmi-tx.o
 obj-$(CONFIG_PHY_MESON8B_USB2)			+= phy-meson8b-usb2.o
 obj-$(CONFIG_PHY_MESON_GXL_USB2)		+= phy-meson-gxl-usb2.o
 obj-$(CONFIG_PHY_MESON_G12A_USB2)		+= phy-meson-g12a-usb2.o
diff --git a/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c b/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
new file mode 100644
index 000000000000..687823adb97e
--- /dev/null
+++ b/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
@@ -0,0 +1,132 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <linux/bits.h>
+#include <linux/delay.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/phy/phy.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+#define T7_HDMI_PHY_CTRL0		0x00
+#define T7_HDMI_PHY_CTRL0_ON		0x33eb4252
+
+#define T7_HDMI_PHY_CTRL1		0x04
+#define T7_HDMI_PHY_CTRL1_CFG		GENMASK(31, 16)
+#define T7_HDMI_PHY_CTRL1_CFG_ON	(0x0390 << 16)
+#define T7_HDMI_PHY_CTRL1_ENABLE	GENMASK(3, 1)
+#define T7_HDMI_PHY_CTRL1_SOFT_RESET	BIT(0)
+
+#define T7_HDMI_PHY_CTRL3		0x0c
+#define T7_HDMI_PHY_CTRL3_ON		0x2ab0ff3b
+
+#define T7_HDMI_PHY_CTRL5		0x14
+#define T7_HDMI_PHY_CTRL5_ON		0x3
+
+#define T7_HDMI_PHY_RESET_CYCLES	2
+
+struct phy_meson_t7_hdmi_tx {
+	struct regmap *regmap;
+};
+
+static int phy_meson_t7_hdmi_tx_power_on(struct phy *phy)
+{
+	struct phy_meson_t7_hdmi_tx *priv = phy_get_drvdata(phy);
+	unsigned int i;
+
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL0, 0);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL1, T7_HDMI_PHY_CTRL1_CFG_ON);
+
+	for (i = 0; i < T7_HDMI_PHY_RESET_CYCLES; i++) {
+		regmap_write(priv->regmap, T7_HDMI_PHY_CTRL1,
+			     T7_HDMI_PHY_CTRL1_CFG_ON |
+			     T7_HDMI_PHY_CTRL1_ENABLE |
+			     T7_HDMI_PHY_CTRL1_SOFT_RESET);
+		usleep_range(2000, 2500);
+		regmap_write(priv->regmap, T7_HDMI_PHY_CTRL1,
+			     T7_HDMI_PHY_CTRL1_CFG_ON |
+			     T7_HDMI_PHY_CTRL1_ENABLE);
+		usleep_range(2000, 2500);
+	}
+
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL5, T7_HDMI_PHY_CTRL5_ON);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL0, T7_HDMI_PHY_CTRL0_ON);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL3, T7_HDMI_PHY_CTRL3_ON);
+
+	return 0;
+}
+
+static int phy_meson_t7_hdmi_tx_power_off(struct phy *phy)
+{
+	struct phy_meson_t7_hdmi_tx *priv = phy_get_drvdata(phy);
+
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL0, 0);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL3, 0);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL5, 0);
+
+	return 0;
+}
+
+static const struct phy_ops phy_meson_t7_hdmi_tx_ops = {
+	.power_on	= phy_meson_t7_hdmi_tx_power_on,
+	.power_off	= phy_meson_t7_hdmi_tx_power_off,
+	.owner		= THIS_MODULE,
+};
+
+static const struct regmap_config phy_meson_t7_hdmi_tx_regmap_config = {
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = T7_HDMI_PHY_CTRL5,
+};
+
+static int phy_meson_t7_hdmi_tx_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct phy_meson_t7_hdmi_tx *priv;
+	struct phy_provider *provider;
+	void __iomem *base;
+	struct phy *phy;
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	priv->regmap = devm_regmap_init_mmio(dev, base,
+					     &phy_meson_t7_hdmi_tx_regmap_config);
+	if (IS_ERR(priv->regmap))
+		return PTR_ERR(priv->regmap);
+
+	phy = devm_phy_create(dev, dev->of_node, &phy_meson_t7_hdmi_tx_ops);
+	if (IS_ERR(phy))
+		return dev_err_probe(dev, PTR_ERR(phy), "failed to create PHY\n");
+
+	phy_set_drvdata(phy, priv);
+
+	provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
+
+	return PTR_ERR_OR_ZERO(provider);
+}
+
+static const struct of_device_id phy_meson_t7_hdmi_tx_of_match[] = {
+	{ .compatible = "amlogic,t7-hdmi-tx-phy" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, phy_meson_t7_hdmi_tx_of_match);
+
+static struct platform_driver phy_meson_t7_hdmi_tx_driver = {
+	.probe	= phy_meson_t7_hdmi_tx_probe,
+	.driver	= {
+		.name		= "phy-meson-t7-hdmi-tx",
+		.of_match_table	= phy_meson_t7_hdmi_tx_of_match,
+	},
+};
+module_platform_driver(phy_meson_t7_hdmi_tx_driver);
+
+MODULE_AUTHOR("Lucas Tanure <tanure@linux.com>");
+MODULE_DESCRIPTION("Amlogic T7 HDMI TX PHY driver");
+MODULE_LICENSE("GPL");
-- 
2.56.1


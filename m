Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161119;
	b=BxXZ/MYSi2X0fpuzIrH9AQG14NS7DVbtg/+ppsFWd9qMWPzTTzQLcSd6RfKqcu+YHqus
	 A9/z3jS9DzRAHm1uG0uNnYhpxTmU1/0MIfkHNvpdnXLfZ8/q5AZZoFyhafSoDRtV8/V7B
	 Xny0y+4KDfffID51uE8Vun90SSJxGylzqMfZ9OyLDeClvkWHGhEzy7q64Wb5Llz5O1ktj
	 oVMDeow4LByWqYwaTBBYmVvWHNK6G9lLwYjF/jgjrv91/Fw4ebOh9yfIMVHVRRTGpC/+o
	 TZY3SxbJkEZJNeCedXVl8re6+9NeYrtQMC0nB0H7eDxO9UyUtGhE3ahxOJ+EQmHIbvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161119;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i7qL8j9LJW2YW3DhnE37FkkSfxJtHixuSiDkpm794sw=;
	b=AzNhQnBxAOb329O8sWtASXk7/nG1OUX+PPdjdDNsPNgsQRq5rW//HkEbvIkcs0jqoYMh
	 Oy5BMwpa21rN3US13BqSA19sXr+q6qahwadw1q4SVuvoGoWn/fvg1koQGjdQWj+ALKzbC
	 vSbn5qSbBR4pQVCJI08mYSmh+11vAS1Nx4Tx3QEbeEzxiscGC4dHLN965xgc3t7eVsPag
	 cqOVrjZeF04QMRHrca8qXF48A6jYeI0CtOl3+b54aQ1v+Y/l6p6njpvbugAWa5bDuIsQU
	 A1eHQ8iVw6hUtzUNgyUbo7i/mQvsP3HvSKw7RPoMVY/6+RFLLLB8o9ysBTnllDyi4Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94935606A684
	for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 11:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94935606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492690dd5daso1772042f8f.1
        for <linux-clk@vger.kernel.org>; Sun, 13 Dec 2026 03:25:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161118; x=1797765918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i7qL8j9LJW2YW3DhnE37FkkSfxJtHixuSiDkpm794sw=;
        b=xpUAJ7QteBcJzqu1X03cuguKFD3WO/Rhz+TuvSREkFGgvJbfZlwZcqxIAC9XDT5dfh
         Ls7e6nBSysA7ni9wlM3MfUmPkk1tMtq0PBeQhvOiurJiMFY5VKODAnHUHDj+V1tj/n2d
         4rANuYwQK8uhhSB7pos7qqLHtvk49lji9zp7LLfo0i1MKbfR55YBTaxHVpXTevblM3qt
         RjIhGxv9yhzgKe+Hq7IdVW1EZjkKMPsZz1LL/jk5nhCfZH3Qjv5+W5irkOdggvxyspjZ
         NjKIyCaafLePU89ftwgi3yJKCQJTbSque5Kz5VXiKSM3Hysm02jmiGT6zbeJGLeSFSwj
         py8w==
X-Forwarded-Encrypted: i=1; AL+hErHFuprZbsqssLBCrD0kQe67bd4v/UpwkfmEbD+pEkxUXqaoQLcA2WMMEGljULn5+P5MJCM+hof/+8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe7Y7rmfkSEqFZvzKakTTAeV3oi8vveq/RR1FIDEmoGJY0RqH5
	WlCNjWwRmkkKkPnB5XvooJz3mPvm8/cM+UkCcGlRhMZbRrom/HSGH8PL
X-Gm-Gg: AZFdTZeERIO9SH7CKD//O7CmRvnXenbdrBJCDsu65I3xE+rpygi0wed2E9Bx3DVFUER
	QEG46cuFkqm+c31kev/u73DaDTvXTETFpEnd3IMWl8ZA9PV2p7k299aC3vojUP/H7qyF/e2i0Rq
	KwQx/zkCtGikkClAwGazeCikOVUWLPSbIihQkP6uXlUfiGBz8JK/YTDvU2+ZTa389XDNSZuuasg
	VUmENyol7Vio3ukx7yvUmXu9HA/UB5THmo8MRx60aQ7VV1NHxonXGP+pXK7RBJKAtH1j7NpjOUO
	BYTqHjrjSln3fBcWpm6vuzlB4vyUxCQYngXmQT9UYEKf+bXiWCjPS36kGIAA0fdofM4u1VSScYJ
	wzor+hvUe/93lx1FFVGoZNp+zG+biuwFqpTPGbUvZT42ikt6Q9+p/apg0d6mb+btvsZxBF/Gbib
	giDuNoGmBxQs5ogpWGeP3SKRURs2YzyOwbRRdPgAZu5JAAqA2GPBEB9NXoDL/O3rboJaFxrK26o
	I23/HJoI7P9ht7hh+rMayYoKI80945ADzu3hlrVXkG5j6EL3ZixxkzNmAJRVPk7p9lb0zBUL98O
	7CXYNxoqYdrlU0hZ1dvzCdxA8jFtSGPu4RFNDraK04KwFFWAEQu1e7EQzNbL3LZLYrdDk3IdmMq
	4pGV3D4Ac2xSixJVTQOk/B+eG
X-Received: by 2002:a05:6000:2484:b0:4d0:6857:b96a with SMTP id ffacd0b85a97d-4e55824026dmr4732271f8f.16.1797161118014;
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:17 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 08/10] phy: amlogic: phy-meson-g12a-usb3-pcie: add T7 support
Date: Sun, 13 Dec 2026 11:25:07 +0000
Message-ID: <20261213112510.961141-9-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

USB 3 devices on the Amlogic T7 only connect at high speed. The chip
has the G12A USB3 + PCIe combo PHY, but nothing sets it up.

The G12A sequence alone is not enough on the T7. The PHY must be held
in reset and released, the way the vendor driver does. The USB 3 lane
also needs its reference clock, spread spectrum and transmit levels set
in the USB control registers, and two analog settings differ from the
G12A.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../phy/amlogic/phy-meson-g12a-usb3-pcie.c    | 108 +++++++++++++++++-
 1 file changed, 103 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c b/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
index f94c08b17267..de65c9b2d2b6 100644
--- a/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
+++ b/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
@@ -10,6 +10,7 @@
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/phy/phy.h>
@@ -50,22 +51,50 @@
 	#define PHY_R5_PHY_CR_ACK				BIT(16)
 	#define PHY_R5_PHY_BS_OUT				BIT(17)
 
+#define PHY_R6							0x18
+	#define PHY_R6_SEL					GENMASK(18, 17)
+
+#define USB_R3							0x0c
+	#define USB_R3_P30_REF_SSP_EN				BIT(13)
+	#define USB_R3_P31_PCS_TX_DEEMPH_3P5DB			GENMASK(25, 20)
+
+#define USB_R7							0x1c
+	#define USB_R7_P31_SSC_EN				BIT(0)
+	#define USB_R7_P31_SSC_RANGE				GENMASK(3, 1)
+	#define USB_R7_P31_PCS_TX_DEEMPH_6DB			GENMASK(21, 16)
+	#define USB_R7_P31_PCS_TX_SWING_FULL			GENMASK(31, 25)
+
 #define PCIE_RESET_DELAY					500
 
+enum phy_g12a_usb3_pcie_soc {
+	PHY_G12A_USB3_PCIE_G12A,
+	PHY_G12A_USB3_PCIE_T7,
+};
+
 struct phy_g12a_usb3_pcie_priv {
 	struct regmap		*regmap;
 	struct regmap		*regmap_cr;
+	struct regmap		*regmap_usb;
 	struct clk		*clk_ref;
 	struct reset_control	*reset;
 	struct phy		*phy;
 	unsigned int		mode;
+	enum phy_g12a_usb3_pcie_soc soc;
 };
 
 static const struct regmap_config phy_g12a_usb3_pcie_regmap_conf = {
 	.reg_bits = 8,
 	.val_bits = 32,
 	.reg_stride = 4,
-	.max_register = PHY_R5,
+	.max_register = PHY_R6,
+};
+
+static const struct regmap_config phy_t7_usb3_regmap_conf = {
+	.name = "usb",
+	.reg_bits = 8,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = USB_R7,
 };
 
 static int phy_g12a_usb3_pcie_cr_bus_addr(struct phy_g12a_usb3_pcie_priv *priv,
@@ -193,12 +222,57 @@ static const struct regmap_config phy_g12a_usb3_pcie_cr_regmap_conf = {
 	.disable_locking = true,
 };
 
+static int phy_t7_usb3_reset(struct phy_g12a_usb3_pcie_priv *priv)
+{
+	int ret;
+
+	ret = reset_control_assert(priv->reset);
+	if (ret)
+		return ret;
+
+	usleep_range(100, 200);
+
+	ret = reset_control_deassert(priv->reset);
+	if (ret)
+		return ret;
+
+	usleep_range(100, 200);
+
+	return 0;
+}
+
+static void phy_t7_usb3_setup(struct phy_g12a_usb3_pcie_priv *priv)
+{
+	regmap_update_bits(priv->regmap, PHY_R6, PHY_R6_SEL,
+			   FIELD_PREP(PHY_R6_SEL, 2));
+
+	regmap_update_bits(priv->regmap_usb, USB_R3, USB_R3_P30_REF_SSP_EN,
+			   USB_R3_P30_REF_SSP_EN);
+
+	regmap_update_bits(priv->regmap_usb, USB_R7,
+			   USB_R7_P31_SSC_EN | USB_R7_P31_SSC_RANGE |
+			   USB_R7_P31_PCS_TX_DEEMPH_6DB |
+			   USB_R7_P31_PCS_TX_SWING_FULL,
+			   USB_R7_P31_SSC_EN |
+			   FIELD_PREP(USB_R7_P31_SSC_RANGE, 2) |
+			   FIELD_PREP(USB_R7_P31_PCS_TX_DEEMPH_6DB, 0x20) |
+			   FIELD_PREP(USB_R7_P31_PCS_TX_SWING_FULL, 127));
+
+	regmap_update_bits(priv->regmap_usb, USB_R3,
+			   USB_R3_P31_PCS_TX_DEEMPH_3P5DB,
+			   FIELD_PREP(USB_R3_P31_PCS_TX_DEEMPH_3P5DB, 0x15));
+}
+
 static int phy_g12a_usb3_init(struct phy *phy)
 {
 	struct phy_g12a_usb3_pcie_priv *priv = phy_get_drvdata(phy);
+	bool t7 = priv->soc == PHY_G12A_USB3_PCIE_T7;
 	int data, ret;
 
-	ret = reset_control_reset(priv->reset);
+	if (t7)
+		ret = phy_t7_usb3_reset(priv);
+	else
+		ret = reset_control_reset(priv->reset);
 	if (ret)
 		return ret;
 
@@ -208,6 +282,9 @@ static int phy_g12a_usb3_init(struct phy *phy)
 			   PHY_R0_PCIE_USB3_SWITCH,
 			   PHY_R0_PCIE_USB3_SWITCH);
 
+	if (t7)
+		phy_t7_usb3_setup(priv);
+
 	/*
 	 * WORKAROUND: There is SSPHY suspend bug due to
 	 * which USB enumerates
@@ -219,7 +296,8 @@ static int phy_g12a_usb3_init(struct phy *phy)
 	if (ret)
 		return ret;
 
-	ret = regmap_update_bits(priv->regmap_cr, 0x1010, 0xff0, 20);
+	ret = regmap_update_bits(priv->regmap_cr, 0x1010, 0xff0,
+				 t7 ? 0x20 : 20);
 	if (ret)
 		return ret;
 
@@ -272,7 +350,7 @@ static int phy_g12a_usb3_init(struct phy *phy)
 
 	regmap_update_bits(priv->regmap, PHY_R1,
 			PHY_R1_PHY_LOS_BIAS | PHY_R1_PHY_LOS_LEVEL,
-			FIELD_PREP(PHY_R1_PHY_LOS_BIAS, 4) |
+			FIELD_PREP(PHY_R1_PHY_LOS_BIAS, t7 ? 5 : 4) |
 			FIELD_PREP(PHY_R1_PHY_LOS_LEVEL, 9));
 
 	return 0;
@@ -402,6 +480,19 @@ static int phy_g12a_usb3_pcie_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->regmap))
 		return PTR_ERR(priv->regmap);
 
+	priv->soc = (uintptr_t)of_device_get_match_data(dev);
+
+	if (priv->soc == PHY_G12A_USB3_PCIE_T7) {
+		base = devm_platform_ioremap_resource(pdev, 1);
+		if (IS_ERR(base))
+			return PTR_ERR(base);
+
+		priv->regmap_usb = devm_regmap_init_mmio(dev, base,
+							 &phy_t7_usb3_regmap_conf);
+		if (IS_ERR(priv->regmap_usb))
+			return PTR_ERR(priv->regmap_usb);
+	}
+
 	priv->regmap_cr = devm_regmap_init(dev, NULL, priv,
 					   &phy_g12a_usb3_pcie_cr_regmap_conf);
 	if (IS_ERR(priv->regmap_cr))
@@ -428,7 +519,14 @@ static int phy_g12a_usb3_pcie_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id phy_g12a_usb3_pcie_of_match[] = {
-	{ .compatible = "amlogic,g12a-usb3-pcie-phy", },
+	{
+		.compatible = "amlogic,g12a-usb3-pcie-phy",
+		.data = (void *)PHY_G12A_USB3_PCIE_G12A,
+	},
+	{
+		.compatible = "amlogic,t7-usb3-pcie-phy",
+		.data = (void *)PHY_G12A_USB3_PCIE_T7,
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(of, phy_g12a_usb3_pcie_of_match);
-- 
2.56.1


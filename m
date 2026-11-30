Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016974;
	b=QoxIDssVWpX57Lk3ujVP1+cNH8kTVmGcBToiXFRqkPNsZfCc+8n4jgdXZasqfWUw8Nre
	 7XXeehV4GdKoQstefHncqbBb0JjF+ozsEQDS2hF5WqMroh/Nhs4nTNds+j9HqUUGDdQud
	 2pIrvH61o9bYFu3tsPyrXCcRD0JPXW42U6ZLPq4oYsqVudjCzqcpIxtOn0bb36DJXiCb/
	 Fndx/f9XbhQoWiNWGoIFddQFfgRvFrH2XKjvWA80jKI6GMnl9CG90FHpRDzsjGaprN3NR
	 1Ar7EbReP8wMH2dkUkfy9iqguH0xyo8++sylba9fSeZlyvBPnuho315BQeccXqQmqOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016974;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nW30UFUdhZHizMWjbBBOuA49qDGzNCFIVnat5N9hghc=;
	b=T7NvZoaSzmjO15+cggysQMY4N9fYR1V8l9eRrRCIp9nnGxMlhFWqBGAy95qGb69ri/fn
	 HTM8ba2l5YkolEV6MDqDXMQ6BSpR/KgPCFjvAns3ig1nTQdssl/LwxC9kmaIrSdQNY/pH
	 4NWexVSzf2nBxzmnX7kPHDsWFDIMXHNCF6Q+PSBQnBaYhJctSa2OwgE3IYIvormiJ1CHp
	 z3wp14XPGbsDC6Ul1T0r52s1x98mwoxdKpD+LtKBXBmb+sc+xw6mwgj9mYF+RKygr4mjj
	 6SIKamdpqENVyquYM//QcaKtA2wQJlO+HurUeJZPTDkcL740AupfNgO337IiEWYH1UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=HsAdg0TV;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83394606A329;
	Mon, 30 Nov 2026 05:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83394606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=HsAdg0TV
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 4A2CD4B6BF;
	Mon, 30 Nov 2026 16:36:06 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016966;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nW30UFUdhZHizMWjbBBOuA49qDGzNCFIVnat5N9hghc=;
	b=HsAdg0TVIERIAGtKoT8WQYGZ2pgaVuTEUQb0sgw8r2lyd/cf/sVN0FmWIsvEOaCDdKEI8r
	Dxd7E2bzFXS4jC4p4wLo2r8EQ1ppRGUNvOQk1EnUpjgH7NNA1zdKIVPCh/XLA52l285DgS
	/sIKEJThruhy3c9d4uJerzo5a0ERBZ1xt65/g9sU9u+JzbDcTMxyuHX6h3PulHdEHESN3w
	QjF6mCSddN799f7awywGbIbxsVUN01yt5ri/6wK09X7i7xykOoj/IR/u5A/JoVHIDNuju3
	y8CenBy3bMYw6iQXXt4m2GwzEvR2bvMEVRfru3ChDR8y5WxSaLtIEnyHnJGNkw==
X-GPT-Reason: This email is classified as legitimate. The mailbox
	alastair@d-silva.org matches the From domain alastair@d-silva.org,
	and the content describes a specific technical patch for a hardware
	controller (USB 3.0 on Radxa Cubie A7Z). There are no phishing
	indicators, no urgency/scare tactics, and the subject line aligns
	perfectly with the technical body of the message.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 14/14] arm64: dts: allwinner: sun60i-a733-cubie-a7z: Enable USB 3.0
Date: Mon, 30 Nov 2026 16:34:09 +1100
Message-ID: <20261130053428.253765-15-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130053428.253765-1-alastair@d-silva.org>
References: <20261130053428.253765-1-alastair@d-silva.org>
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

Enable the DWC3 controller, USB2 PHY, combophy0 orientation switch, and
ET7304Y Type-C controller on the Radxa Cubie A7Z. Add the PL2-controlled
5V Type-C VBUS regulator and wire combophy0 to CLDO5.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 85 +++++++++++++++++++
 1 file changed, 85 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
index 049e6b67c23a..cbe231de2423 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
@@ -5,7 +5,9 @@
 #include "sun60i-a733.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/usb/pd.h>
 
 / {
 	model = "Radxa Cubie A7Z";
@@ -60,6 +62,16 @@ reg_ps: regulator-ps-output {
 		vin-supply = <&reg_vcc5v0>;
 	};
 
+	reg_vbus_typec: regulator-vbus-typec {
+		compatible = "regulator-fixed";
+		regulator-name = "vbus-typec";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpios = <&r_pio 0 2 GPIO_ACTIVE_HIGH>; /* PL2 */
+		enable-active-high;
+		vin-supply = <&reg_vcc5v0>;
+	};
+
 	/* Board wide 5 V supply from the USB-C connector. */
 	reg_vcc5v0: regulator-vcc5v0 {
 		compatible = "regulator-fixed";
@@ -70,6 +82,18 @@ reg_vcc5v0: regulator-vcc5v0 {
 	};
 };
 
+&combophy0 {
+	phy-supply = <&reg_cldo5>;
+	orientation-switch;
+	status = "okay";
+
+	port {
+		combophy0_typec_ss: endpoint {
+			remote-endpoint = <&typec_con_ss>;
+		};
+	};
+};
+
 &cpu0 {
 	cpu-supply = <&reg_dcdc5>;
 };
@@ -102,6 +126,19 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&dwc3 {
+	dr_mode = "otg";
+	usb-role-switch;
+	role-switch-default-mode = "host";
+	status = "okay";
+
+	port {
+		dwc3_typec_hs: endpoint {
+			remote-endpoint = <&typec_con_hs>;
+		};
+	};
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
@@ -328,6 +365,50 @@ reg_swout2: swout2 {
 	};
 };
 
+&r_i2c1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&r_i2c1_pl_pins>;
+	status = "okay";
+
+	typec-portc@4e {
+		compatible = "etekmicro,et7304", "richtek,rt1715";
+		reg = <0x4e>;
+		interrupt-parent = <&r_pio>;
+		interrupts = <0 3 IRQ_TYPE_LEVEL_LOW>; /* PL3 */
+		vbus-supply = <&reg_vbus_typec>;
+
+		connector {
+			compatible = "usb-c-connector";
+			label = "USB-C";
+			data-role = "dual";
+			power-role = "source";
+			source-pdos = <PDO_FIXED(5000, 1500,
+						 PDO_FIXED_USB_COMM | PDO_FIXED_DATA_SWAP)>;
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					typec_con_hs: endpoint {
+						remote-endpoint = <&dwc3_typec_hs>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					typec_con_ss: endpoint {
+						remote-endpoint = <&combophy0_typec_ss>;
+					};
+				};
+			};
+		};
+	};
+};
+
 &r_pio {
 	/*
 	 * PL powers the PMIC bus itself, so firmware must keep ALDO1 enabled:
@@ -342,6 +423,10 @@ &rtc {
 	clock-names = "bus", "hosc", "ahb", "ext-osc32k";
 };
 
+&u2phy {
+	status = "okay";
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pb_pins>;
-- 
2.53.0


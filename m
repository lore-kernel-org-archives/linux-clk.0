Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016968;
	b=dPUDdbnIZVnN04ONMokB72V/RQpQqxM7vX+bAMi4738aGUIxmmy+dvIq8FaUb1xRsXjx
	 U6X2RgQAZculapPWFueRFzl9uyamYOkZuEiCidr+BUJBQ8oH8M228edfhngz6KCHb5Bt9
	 uqvezidCZWBsoQ1wApJuiTQHzUe1SLJis0JCQ4GXtyLaYxb8Rp3OebeI7o9Q6yfdszx3C
	 FlIZHSWd9r4larVaXFP7qhCoEVvZFoCAl8YkRqJl8lAAsU6gYHrlXIX14nnJjNEw2KG1X
	 Bi8crtnGa1WC8adbCeiUFQkxTGDukIvm+tYlcbOymSNJS9C9nZ4V03e3t2VSUddvJtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016968;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Otsvf8EsKNIIzo5RlDb2A+HFsZ7f+j+AY1MTcwxzqco=;
	b=aGfvFAIPcVWiVWKZG1WJHHJh3Jut2iolgwuRsb9dWUymOnE36/FKfE2S5SArN5Cq3pPJ
	 eGfn+CNR2sLSpcfS7nZLAC7s+/QsedxpWqnu3Ax/nvB9LGVA8ZyteP8BXtnHp3DVIDwgY
	 U1zV55/uWeOQCnKz/Eym5pW3L2dJ9xwKTRdi771e4Lj5M9ITwAOm5/20S+XxBi2e/G5ZT
	 wECfaJHQ168yTaFaz1eJFn1inKEgdgGvbp42C652kLpeAlk6DqawjJCM9vR4NCd3Q1/hv
	 3Nw+ssoy+J+X4CGytMuhTN/q0w82zStCCbVuI5l7deAUrdSXkoJ25NjKFA///mzoXQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=0i7SPOuS;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98987606A337;
	Mon, 30 Nov 2026 05:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98987606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=0i7SPOuS
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 5558B411A9;
	Mon, 30 Nov 2026 16:36:00 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016960;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Otsvf8EsKNIIzo5RlDb2A+HFsZ7f+j+AY1MTcwxzqco=;
	b=0i7SPOuSY5hXGzOZiSowxueiDxGH1s6DTRYYGYfSXtUNVP8AJ3Er8BDiXFWIXrFB0P+QRj
	Hqel5aVV2laWB2qmcQvXgssD28kIoyBBZ1txsX0J7MIkQo0jakN4ZYpZdNhUvm0Btawy7p
	GAwqp44CkBBG7/o1QaqSeZs4qJx8ry4C+TcF/GMDex8ffTBHpfrmu9eDbiZm7N6RD/eknQ
	PxeRzRtKIxywKwDD4fL4ij+TmU70hXi6H4zP85aCAtt04Vk3+Z+W7D5G0UzDt5wrK+uYex
	mTWhQOIOGi8ChRO2C64CCJ4Pb0YacclP57cmKaMcuMglI8pOAC84HKt/fpNSJw==
X-GPT-Reason: This is a legitimate personal/technical correspondence.
	The mailbox (alastair@d-silva.org) perfectly aligns with the sender's
	identity (alastair@d-silva.org), the subject line describes a specific
	technical patch for Linux kernel/hardware drivers, and there are
	no phishing indicators, urgency, or suspicious links.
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
Subject: [PATCH v2 13/14] arm64: dts: allwinner: sun60i-a733-cubie-a7s: Enable USB 3.0
Date: Mon, 30 Nov 2026 16:34:08 +1100
Message-ID: <20261130053428.253765-14-alastair@d-silva.org>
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
HUSB311 Type-C controller on the Radxa Cubie A7S. Add the PL2-controlled
5V Type-C VBUS regulator and wire combophy0 to CLDO5.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 85 +++++++++++++++++++
 1 file changed, 85 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
index 98a878a2d739..7be1223d2ef5 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
@@ -4,7 +4,9 @@
 #include "sun60i-a733.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/usb/pd.h>
 
 / {
 	model = "Radxa Cubie A7S";
@@ -59,6 +61,16 @@ reg_ps: regulator-ps-output {
 		vin-supply = <&reg_vcc5v0_sys>;
 	};
 
+	reg_vbus_typec: regulator-vbus-typec {
+		compatible = "regulator-fixed";
+		regulator-name = "vbus-typec";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpios = <&r_pio 0 2 GPIO_ACTIVE_HIGH>; /* PL2 */
+		enable-active-high;
+		vin-supply = <&reg_vcc5v0_sys>;
+	};
+
 	reg_vcc5v0_sys: regulator-vcc5v0-sys {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc5v0-sys";
@@ -68,6 +80,18 @@ reg_vcc5v0_sys: regulator-vcc5v0-sys {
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
@@ -100,6 +124,19 @@ &cpu7 {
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
@@ -315,6 +352,50 @@ reg_swout2: swout2 {
 	};
 };
 
+&r_i2c1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&r_i2c1_pl_pins>;
+	status = "okay";
+
+	typec-portc@4e {
+		compatible = "hynetek,husb311", "richtek,rt1711h";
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
 	/* PL powers the PMIC bus itself; firmware must keep ALDO1 enabled. */
 	vcc-pm-supply = <&reg_aldo1>;
@@ -326,6 +407,10 @@ &rtc {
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


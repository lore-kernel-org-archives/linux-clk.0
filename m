Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394566;
	b=VM/QVdxL8gi/WwS/LjuDeWaOCmhgSFBwtrPGX4IJXNlemj7WcISl3IC5YU8aNx8F7xTs
	 QBIwhIl3gUZkBU8wxlHpP2Zvq5ir995p8NobzKgO8keayNGkJjuhBReM8A7sGjuRAXcij
	 yJhWWNdxpxpLwwkZKr5rAgY3JVQfX8o93g574niTfM8de++C5Bcmna5F9Kv5lk9K0qtxN
	 a1wOClX6CLjyAN+yD3SQfwWeMuMq7yb9Q6Af6F64LoGXgapMMzohKRl42HLkZh15HyDAM
	 IfAfwaaUa4BjUKsEEKEJpPPWfl7xfThtRfwQx6hwkeEv0s0llRxyHp40sqwtnK/8rrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394566;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D7tFbRoeJh16JTeIBNwGdxtsF1wKNazlbhuIM2W6lrM=;
	b=rjd2YDN5e9SseTrEf1flKJ6P1vkNUXGi6emFhjrmtweuz6tgZBK+3I2LNLVRwIxPbjw1
	 AHLlQNYv3vOGEvW6prXTVY4lVwtOUhhdrgoI2Ttxx7SMDzc131DPc0hC0FWZ2nKn0AGYk
	 zApm8mGWGi6auyu6SsTDv6UlrY4fPAPDgsL1ZR+Qh+kN2j8W35ise++hxH9mDaegp+AOE
	 KgikDeBAt7xjOudPCmNda2I+V1JBz7ZoqOr+BesYvTkZwJqd9vQlRd5YI5AUhD/Lb5BgD
	 Gy1JzgdNTeJabqV8WCc4nRRm5/kvRg1TrJ38m2/me27G7wqzSJJkI7wNPIgyrtqZv6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JukUwZ5e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A72E606A322;
	Fri,  4 Dec 2026 14:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JukUwZ5e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87E7C1F00897;
	Fri,  4 Dec 2026 14:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796394566;
	bh=D7tFbRoeJh16JTeIBNwGdxtsF1wKNazlbhuIM2W6lrM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JukUwZ5eBIUN+IfIDHJnN1vTNIpDmAoK9YdwTtcXSVvIszXfO1qm+CU2yKaxCufZg
	 9Llub8lZOxSOUNY9/NOzLD9/4pfvP/z5cZxgYjI0Hj9sdlVZ407FFPgcfzpVhLFAIl
	 LurfiAYhRKajVa19ey6iYt2ffE0kbjLH+gJ5KZOzbL1YzqOdJ7Wk0V5cU7aA4Urmcd
	 lcqNC5FG4Vs00b0UcVI0VyZUh+3Kbaujw6AsdHkPRe7j1XwMyCEqnTcHDh0FIySKtJ
	 a+Y4XjWyl6hVHo55Milqw/lizsH+hjcgq0VBqgGkNgL5miXAz++FIk9H66JwnjkBzE
	 NjDpbLovTnaIw==
From: Jisheng Zhang <jszhang@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Lee Jones <lee@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	mfd@lists.linux.dev,
	Richard GENOUD <richard.genoud@posteo.net>
Subject: [PATCH v4 13/13] arm64: dts: synaptics: add SL2610 family RDK boards
Date: Fri,  4 Dec 2026 22:07:26 +0800
Message-ID: <20261204140732.31223-14-jszhang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204140732.31223-1-jszhang@kernel.org>
References: <20261204140732.31223-1-jszhang@kernel.org>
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

Add device trees for the SL2611, SL2613, SL2615, SL2617 and SL2619
reference development kits. Share their common console, memory, pin
configuration and regulator descriptions and enable the populated
peripherals.

Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
---
 arch/arm64/boot/dts/synaptics/Makefile        |   5 +
 arch/arm64/boot/dts/synaptics/sl2611-rdk.dts  |  16 ++
 arch/arm64/boot/dts/synaptics/sl2613-rdk.dts  |  16 ++
 arch/arm64/boot/dts/synaptics/sl2615-rdk.dts  |  16 ++
 arch/arm64/boot/dts/synaptics/sl2617-rdk.dts  |  16 ++
 arch/arm64/boot/dts/synaptics/sl2619-rdk.dts  |  16 ++
 .../boot/dts/synaptics/sl261x-rdk-common.dtsi | 150 ++++++++++++++++++
 7 files changed, 235 insertions(+)
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2611-rdk.dts
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2613-rdk.dts
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2615-rdk.dts
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2617-rdk.dts
 create mode 100644 arch/arm64/boot/dts/synaptics/sl2619-rdk.dts
 create mode 100644 arch/arm64/boot/dts/synaptics/sl261x-rdk-common.dtsi

diff --git a/arch/arm64/boot/dts/synaptics/Makefile b/arch/arm64/boot/dts/synaptics/Makefile
index de71ddda6835..810d0d08c2de 100644
--- a/arch/arm64/boot/dts/synaptics/Makefile
+++ b/arch/arm64/boot/dts/synaptics/Makefile
@@ -2,3 +2,8 @@
 # Berlin SoC Family
 dtb-$(CONFIG_ARCH_BERLIN) += berlin4ct-dmp.dtb
 dtb-$(CONFIG_ARCH_BERLIN) += berlin4ct-stb.dtb
+dtb-$(CONFIG_ARCH_BERLIN) += sl2611-rdk.dtb
+dtb-$(CONFIG_ARCH_BERLIN) += sl2613-rdk.dtb
+dtb-$(CONFIG_ARCH_BERLIN) += sl2615-rdk.dtb
+dtb-$(CONFIG_ARCH_BERLIN) += sl2617-rdk.dtb
+dtb-$(CONFIG_ARCH_BERLIN) += sl2619-rdk.dtb
diff --git a/arch/arm64/boot/dts/synaptics/sl2611-rdk.dts b/arch/arm64/boot/dts/synaptics/sl2611-rdk.dts
new file mode 100644
index 000000000000..585872307834
--- /dev/null
+++ b/arch/arm64/boot/dts/synaptics/sl2611-rdk.dts
@@ -0,0 +1,16 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * Copyright (C) 2025 Synaptics Incorporated
+ *
+ * Author: Jisheng Zhang <jszhang@kernel.org>
+ */
+
+/dts-v1/;
+
+#include "sl2611.dtsi"
+#include "sl261x-rdk-common.dtsi"
+
+/ {
+	model = "Synaptics SL2611 RDK";
+	compatible = "syna,sl2611-rdk", "syna,sl2611";
+};
diff --git a/arch/arm64/boot/dts/synaptics/sl2613-rdk.dts b/arch/arm64/boot/dts/synaptics/sl2613-rdk.dts
new file mode 100644
index 000000000000..de75c9fab6a2
--- /dev/null
+++ b/arch/arm64/boot/dts/synaptics/sl2613-rdk.dts
@@ -0,0 +1,16 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * Copyright (C) 2025 Synaptics Incorporated
+ *
+ * Author: Jisheng Zhang <jszhang@kernel.org>
+ */
+
+/dts-v1/;
+
+#include "sl2613.dtsi"
+#include "sl261x-rdk-common.dtsi"
+
+/ {
+	model = "Synaptics SL2613 RDK";
+	compatible = "syna,sl2613-rdk", "syna,sl2613";
+};
diff --git a/arch/arm64/boot/dts/synaptics/sl2615-rdk.dts b/arch/arm64/boot/dts/synaptics/sl2615-rdk.dts
new file mode 100644
index 000000000000..ae03638a3a53
--- /dev/null
+++ b/arch/arm64/boot/dts/synaptics/sl2615-rdk.dts
@@ -0,0 +1,16 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * Copyright (C) 2025 Synaptics Incorporated
+ *
+ * Author: Jisheng Zhang <jszhang@kernel.org>
+ */
+
+/dts-v1/;
+
+#include "sl2615.dtsi"
+#include "sl261x-rdk-common.dtsi"
+
+/ {
+	model = "Synaptics SL2615 RDK";
+	compatible = "syna,sl2615-rdk", "syna,sl2615";
+};
diff --git a/arch/arm64/boot/dts/synaptics/sl2617-rdk.dts b/arch/arm64/boot/dts/synaptics/sl2617-rdk.dts
new file mode 100644
index 000000000000..ba4ea21ac505
--- /dev/null
+++ b/arch/arm64/boot/dts/synaptics/sl2617-rdk.dts
@@ -0,0 +1,16 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * Copyright (C) 2025 Synaptics Incorporated
+ *
+ * Author: Jisheng Zhang <jszhang@kernel.org>
+ */
+
+/dts-v1/;
+
+#include "sl2617.dtsi"
+#include "sl261x-rdk-common.dtsi"
+
+/ {
+	model = "Synaptics SL2617 RDK";
+	compatible = "syna,sl2617-rdk", "syna,sl2617";
+};
diff --git a/arch/arm64/boot/dts/synaptics/sl2619-rdk.dts b/arch/arm64/boot/dts/synaptics/sl2619-rdk.dts
new file mode 100644
index 000000000000..58901ac2a050
--- /dev/null
+++ b/arch/arm64/boot/dts/synaptics/sl2619-rdk.dts
@@ -0,0 +1,16 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * Copyright (C) 2025 Synaptics Incorporated
+ *
+ * Author: Jisheng Zhang <jszhang@kernel.org>
+ */
+
+/dts-v1/;
+
+#include "sl2619.dtsi"
+#include "sl261x-rdk-common.dtsi"
+
+/ {
+	model = "Synaptics SL2619 RDK";
+	compatible = "syna,sl2619-rdk", "syna,sl2619";
+};
diff --git a/arch/arm64/boot/dts/synaptics/sl261x-rdk-common.dtsi b/arch/arm64/boot/dts/synaptics/sl261x-rdk-common.dtsi
new file mode 100644
index 000000000000..bad11a9066cc
--- /dev/null
+++ b/arch/arm64/boot/dts/synaptics/sl261x-rdk-common.dtsi
@@ -0,0 +1,150 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * Copyright (C) 2025 Synaptics Incorporated
+ *
+ * Author: Jisheng Zhang <jszhang@kernel.org>
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/linux-event-codes.h>
+
+/ {
+	aliases {
+		i2c0 = &sm_i2c0;
+		i2c1 = &sm_i2c1;
+		i2c2 = &soc_i2c0;
+		i2c3 = &soc_i2c1;
+		serial0 = &sm_uart0;
+		serial1 = &sm_uart1;
+		serial2 = &sm_uart2;
+		serial3 = &sm_uart3;
+		serial4 = &soc_uart0;
+		serial5 = &soc_uart1;
+		serial6 = &soc_uart2;
+		serial7 = &soc_uart3;
+		spi1 = &sm_spi1;
+		spi2 = &soc_spi0;
+		spi3 = &soc_spi1;
+		spi4 = &soc_spi2;
+		spi5 = &soc_spi3;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	cpus {
+		cpu@0 {
+			cpu0-supply = <&vcore>;
+		};
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x0 0x00000000 0x0 0x80000000>;
+	};
+};
+
+&osc {
+	clock-frequency = <25000000>;
+};
+
+&pinctrl {
+	soc_i2c0_pmux: soc-i2c0-pmux {
+		drive-strength = <7>;
+		function = "tw2";
+		groups = "GPIO23", "GPIO24";
+	};
+};
+
+&sm_i2c0 {
+	clock-frequency = <100000>;
+	i2c-scl-falling-time-ns = <510>;
+	i2c-sda-falling-time-ns = <510>;
+	pinctrl-0 = <&sm_i2c0_pmux>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	expander0: gpio@43 {
+		compatible = "fcs,fxl6408";
+		reg = <0x43>;
+		#gpio-cells = <2>;
+		gpio-controller;
+	};
+
+	expander1: gpio@44 {
+		compatible = "fcs,fxl6408";
+		reg = <0x44>;
+		#gpio-cells = <2>;
+		gpio-controller;
+	};
+};
+
+&sm_i2c1 {
+	clock-frequency = <100000>;
+	i2c-scl-falling-time-ns = <510>;
+	i2c-sda-falling-time-ns = <510>;
+	pinctrl-0 = <&sm_i2c1_pmux>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	vcore: regulator@60 {
+		compatible = "silergy,sy8827n";
+		reg = <0x60>;
+		enable-gpios = <&portc 5 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&vcore_gpio_pmux>;
+		pinctrl-names = "default";
+		regulator-active-discharge = <0>;
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-max-microvolt = <987500>;
+		regulator-min-microvolt = <700000>;
+		regulator-name = "vcore";
+	};
+};
+
+&sm_pinctrl {
+	sm_i2c0_pmux: i2c0-pmux {
+		drive-strength = <7>;
+		function = "tw0";
+		groups = "SM_GPIO12", "SM_GPIO13";
+	};
+
+	sm_i2c1_pmux: i2c1-pmux {
+		drive-strength = <7>;
+		function = "tw1";
+		groups = "SM_GPIO3", "SM_GPIO4";
+	};
+
+	vcore_gpio_pmux: vcore-gpio-pmux {
+		function = "gpio";
+		groups = "SM_GPIO5";
+	};
+};
+
+&sm_uart0 {
+	status = "okay";
+};
+
+&sm_uart1 {
+	status = "okay";
+};
+
+&soc_i2c0 {
+	clock-frequency = <100000>;
+	i2c-scl-falling-time-ns = <205>;
+	i2c-sda-falling-time-ns = <425>;
+	i2c-sda-hold-time-ns = <449>;
+	pinctrl-0 = <&soc_i2c0_pmux>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&soc_i2c1 {
+	i2c-scl-falling-time-ns = <205>;
+	i2c-sda-falling-time-ns = <425>;
+	i2c-sda-hold-time-ns = <449>;
+};
-- 
2.55.0


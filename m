Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575836;
	b=hctWDDqu20X8VBGekUSdQ4lcSQI5epND7aKXYyx/Sovvi3bhTcSfK356CsGWBDYYOF/k
	 pZFRRB/veNexp4plz+0TMRJaSGsgZcQzHzqc+nap8KCceTqcPO5vW/WUo6Zg0V8lMH891
	 F4WyqesnTKAfMuu8f92HRxHPqG4DLIO20u33AUaU6VrLWJbl2oo21a5NaGogtaVYrc/Bt
	 5FgAmY9VssJBH/hjl8vxyg/nxmz2TPhO34abJ+KB5spmKrqNCUxPMzlDMtrti2qDR2Uj1
	 ylldcaVMl61D0C1Cy+gGUMc7/Q5yVOYrCYROd8ovpe0ATM/+NzNS7QfQngLYbjH9bYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UbJQudg941k0Lx+eLzG150+xOoxbd2HP+sPKQpXr2Ws=;
	b=s8eAaSYErCuRfUZXt5VQoveRE+Jc1i1Gp/6wS6kkwLM0gdyxwBIKE5iilgnpj+Yu612O
	 WEJul/tQA0I2pyOqZvwDtrvBYj4AqHaFiCVTlamXiLX4ETA1512LhdJgsUD808YUPoqfy
	 NRTYAwalqTnpNGamDVyQkdjaXFikAv/a2LdifcNE2YbmTTKKxqsMWtRRVpqKGRJEa/B1u
	 SGPz7CNLi9jPXIoKIBO0MimQ05G8GSjDcBLBlpwxM8u1BEDKi4kc9FNGS5hIAbLcvtHZ/
	 1oL16vCkswqR7ghsOgHLPTNiWZW+QwP5fsLpxhb7LX+6oeRs7GLIO0GpaTZYlHhYkLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cw6F0bX+;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6BB60A3838
	for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 20:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6BB60A3838
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cw6F0bX+
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5624511ebc5so22129541cf.3
        for <linux-clk@vger.kernel.org>; Tue, 29 Dec 2026 12:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575835; x=1799180635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UbJQudg941k0Lx+eLzG150+xOoxbd2HP+sPKQpXr2Ws=;
        b=cw6F0bX+AiYe1JuqLZO/wKVnnCgdth2/b1StS/mhc93vp/SaGxMMwvLYzRcPy2gLJp
         X2CD4sN5w7kJzaubrS8mzEcUz35xrDtgfHj074UuUCNQBVOVizcrstg9cZ8fsvN9Fxa/
         7Ota79Apqsh4r5PFGj1JnYDl3dBx4GG4AifnM8d5nzfH14hfP6Q6vgiGFFS9DGMe9LKB
         vxnkGKby/NAmr1hpSDF8v/XG9kMnjgGlgVqR7eaUuH/3I0itjeskMo7TYt6m1YUTyGtR
         6me2ioNt4pS1tKTlrQv5hhDgQ1yrfXCa/F6a4JUa/XcbMS6+FE2+fFxagP8MhRAY8g5v
         TE6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575835; x=1799180635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UbJQudg941k0Lx+eLzG150+xOoxbd2HP+sPKQpXr2Ws=;
        b=mrsOaRdrGFI1/cqY6jD1TblTTepXhrW0qg3dzjc85FhzZN9weOZMWv6f+gleCDND2c
         ZGl6X6zk0xzvrL+Bw/9OICkOcus+1vJPdJma+TR8kAEiU6aHeEt4X/yPX1d95nAQiAgy
         IItiGbYFidog7AnSpI4PDcx0/YFFbNNdtzLi/iJw5kBL2kECnYTXoCUC8OxWeX93SloW
         s7lS67eApC/opQcXjAEyXextGXKPq4dBAvBdvw8d9FbGTd7AzIaOqqtJhU4UQlDCCysz
         aAe1bQKJ6nCqaPEZyMzvhFKuU1i9FZHGdx9xdRDDZBowmXafAK0QJCJWg1VLOxeHrHGS
         L9Jw==
X-Forwarded-Encrypted: i=1; AL+hErHHZJgk2uTKOe9ggryMdjdOaFan2tvA65gG2DauQeZmE39/wnBfyTni9wtj9uX1vUAp2bJen6OOuAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBfegeMHqxk7a33Xjqrdj6XPqygwkqeprcjx0Jz5El1J7M8FXp
	e0AT2sN3DF7173Jv1igrkztcQkxsdad9z2RxMNY3oe3p0rjgE45KnWXh
X-Gm-Gg: AZFdTZcQh47b/ei9I6lXg7Btqm94YH51DZtQr9/jKaV1UjmAcYGi7wT+EzTJi0tclsY
	bc4vGiHfK8JTdiMzuaFp+qTuJ8cPvli2PkQe5TAPnHBcVSVEoRQG4K8vud+nvz4fdjF0WVc1Yll
	PVkif02RaV9om9WlqbIhO2rkH20rc01qc3B6nzdsKAtyU6PnEHs/C+PmRT3rEwNd3MlFtBHIegD
	9LBzIdZjKlP2uBkADRG7EUoDRc3+h03Im+dKrm4bP/UT+dZCfU/MTRRAIGTPyCIjhvEaJMuUGUY
	H1K+x1rw/clGYpxIxAT+QV9sh2CTFHbD1OpvEvX9A9UtjIVLQFMnbEmtI33M5x7ScIA6YN2zMsj
	fxj4CjssnBDfxi9zw12PoYYD2QZW4WOc8PYkD51X3pIL7n0L1jZKJ/mLUh4p7x/6s77wu6/lOsB
	Cl0LA0RJAXnmVJDsHa2iSSbq0cM2ctKtKHGcbCC1bzTU+toai7QFMleT+xFSy159+4kd3cdKr6T
	Ckfm+KRDqBBdA3R9AvWJn2QjhTolLYL3vimu6HyKNOIyxG5mLkgxR4+XiZkpiJTChjHF855BRl+
	WXgpN7YE4dS1YLGjh8jUF1k75L0vmovXou7kLMdw9urJnPkBBDIvdurjy4gvjgzzSXKTzvMDg5O
	5bdCcQp0sjNHBwKPI0kEWmx8CBKCQuK006jmUbgltvM+ECClVcPI7nYqlFFns
X-Received: by 2002:ac8:598b:0:b0:560:83da:8177 with SMTP id d75a77b69052e-5608f42edf8mr416868431cf.9.1798575834900;
        Tue, 29 Dec 2026 12:23:54 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:54 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 12/12] arm64: dts: exynos: google: Add initial Pixel 9 family board support
Date: Tue, 29 Dec 2026 15:19:55 -0500
Message-ID: <20261229201955.731569-13-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

Describe the memory, the boot framebuffer and the power and volume keys of
the five Pixel 9 boards, and enable both watchdogs with a timeout of 30
seconds. The first 8 GiB of memory are common to all boards, and all but
the Pixel 9a add further banks. The bootloader requires the empty bootargs
property.

The framebuffer depends on the bootloader leaving automatic refresh enabled
on the display controller.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 arch/arm64/boot/dts/exynos/google/Makefile    |   7 +-
 .../boot/dts/exynos/google/gs401-caiman.dts   |  50 +++++++
 .../boot/dts/exynos/google/gs401-comet.dts    |  50 +++++++
 .../boot/dts/exynos/google/gs401-komodo.dts   |  50 +++++++
 .../dts/exynos/google/gs401-pixel-common.dtsi | 126 ++++++++++++++++++
 .../boot/dts/exynos/google/gs401-tegu.dts     |  30 +++++
 .../boot/dts/exynos/google/gs401-tokay.dts    |  40 ++++++
 7 files changed, 352 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-comet.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
 create mode 100644 arch/arm64/boot/dts/exynos/google/gs401-tokay.dts

diff --git a/arch/arm64/boot/dts/exynos/google/Makefile b/arch/arm64/boot/dts/exynos/google/Makefile
index 7385f82b03c9..0ba5d7262183 100644
--- a/arch/arm64/boot/dts/exynos/google/Makefile
+++ b/arch/arm64/boot/dts/exynos/google/Makefile
@@ -2,4 +2,9 @@
 
 dtb-$(CONFIG_ARCH_EXYNOS) += \
 	gs101-oriole.dtb \
-	gs101-raven.dtb
+	gs101-raven.dtb \
+	gs401-caiman.dtb \
+	gs401-comet.dtb \
+	gs401-komodo.dtb \
+	gs401-tegu.dtb \
+	gs401-tokay.dtb
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-caiman.dts b/arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
new file mode 100644
index 000000000000..d42dd8623ad6
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-caiman.dts
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Caiman Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Caiman";
+	compatible = "google,gs401-caiman", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+
+	memory@b00000000 {
+		device_type = "memory";
+		reg = <0xb 0x00000000 0x80000000>;
+	};
+
+	memory@b80000000 {
+		device_type = "memory";
+		reg = <0xb 0x80000000 0x60f83000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1280 * 2856 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1280>;
+	height = <2856>;
+	stride = <(1280 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-comet.dts b/arch/arm64/boot/dts/exynos/google/gs401-comet.dts
new file mode 100644
index 000000000000..fcac61d5caa9
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-comet.dts
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Comet Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Comet";
+	compatible = "google,gs401-comet", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+
+	memory@b00000000 {
+		device_type = "memory";
+		reg = <0xb 0x00000000 0x80000000>;
+	};
+
+	memory@b80000000 {
+		device_type = "memory";
+		reg = <0xb 0x80000000 0x60f83000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (2076 * 2152 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <2076>;
+	height = <2152>;
+	stride = <(2076 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-komodo.dts b/arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
new file mode 100644
index 000000000000..badda2c933f1
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-komodo.dts
@@ -0,0 +1,50 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Komodo Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Komodo";
+	compatible = "google,gs401-komodo", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+
+	memory@b00000000 {
+		device_type = "memory";
+		reg = <0xb 0x00000000 0x80000000>;
+	};
+
+	memory@b80000000 {
+		device_type = "memory";
+		reg = <0xb 0x80000000 0x60f83000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1344 * 2992 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1344>;
+	height = <2992>;
+	stride = <(1344 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
new file mode 100644
index 000000000000..0ae0f4a72e16
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-pixel-common.dtsi
@@ -0,0 +1,126 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Device Tree nodes common for all GS401-based Pixel phones
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include "gs401-pinctrl.h"
+#include "gs401.dtsi"
+
+/ {
+	chosen {
+		/* Required by the bootloader. */
+		bootargs = "";
+
+		framebuffer0: framebuffer-0 {
+			compatible = "simple-framebuffer";
+			memory-region = <&cont_splash_mem>;
+			format = "a8r8g8b8";
+
+			status = "disabled";
+		};
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+		pinctrl-0 = <&key_power>, <&key_voldown>, <&key_volup>;
+		pinctrl-names = "default";
+
+		button-power {
+			label = "KEY_POWER";
+			gpios = <&gpa4 0 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_POWER>;
+		};
+
+		button-vol-down {
+			label = "KEY_VOLUMEDOWN";
+			gpios = <&gpa4 1 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_VOLUMEDOWN>;
+		};
+
+		button-vol-up {
+			label = "KEY_VOLUMEUP";
+			gpios = <&gpa6 2 GPIO_ACTIVE_LOW>;
+			wakeup-source;
+			linux,code = <KEY_VOLUMEUP>;
+		};
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x80000000>;
+	};
+
+	memory@880000000 {
+		device_type = "memory";
+		reg = <0x8 0x80000000 0x80000000>;
+	};
+
+	memory@900000000 {
+		device_type = "memory";
+		reg = <0x9 0x00000000 0x80000000>;
+	};
+
+	memory@980000000 {
+		device_type = "memory";
+		reg = <0x9 0x80000000 0x80000000>;
+	};
+
+	reserved-memory {
+		cont_splash_mem: splash@fac00000 {
+			reg = <0x0 0xfac00000 0x0>;
+			no-map;
+
+			status = "disabled";
+		};
+	};
+};
+
+&ext_24_5m {
+	clock-frequency = <24576000>;
+};
+
+&ext_200m {
+	clock-frequency = <200000000>;
+};
+
+&pinctrl_gpio_alive {
+	key_power: key-power-pins {
+		samsung,pins = "gpa4-0";
+		samsung,pin-function = <GS401_PIN_FUNC_EINT>;
+		samsung,pin-pud = <GS401_PIN_PULL_UP>;
+		samsung,pin-drv = <GS401_PIN_DRV_2_5_MA>;
+	};
+
+	key_voldown: key-voldown-pins {
+		samsung,pins = "gpa4-1";
+		samsung,pin-function = <GS401_PIN_FUNC_EINT>;
+		samsung,pin-pud = <GS401_PIN_PULL_NONE>;
+		samsung,pin-drv = <GS401_PIN_DRV_2_5_MA>;
+	};
+
+	key_volup: key-volup-pins {
+		samsung,pins = "gpa6-2";
+		samsung,pin-function = <GS401_PIN_FUNC_EINT>;
+		samsung,pin-pud = <GS401_PIN_PULL_NONE>;
+		samsung,pin-drv = <GS401_PIN_DRV_2_5_MA>;
+	};
+};
+
+&watchdog_cl0 {
+	timeout-sec = <30>;
+
+	status = "okay";
+};
+
+&watchdog_cl1 {
+	timeout-sec = <30>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-tegu.dts b/arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
new file mode 100644
index 000000000000..2868a9f9ea4e
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-tegu.dts
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Tegu Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Tegu";
+	compatible = "google,gs401-tegu", "google,gs401";
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1080 * 2424 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1080>;
+	height = <2424>;
+	stride = <(1080 * 4)>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/exynos/google/gs401-tokay.dts b/arch/arm64/boot/dts/exynos/google/gs401-tokay.dts
new file mode 100644
index 000000000000..81c0ecd42e32
--- /dev/null
+++ b/arch/arm64/boot/dts/exynos/google/gs401-tokay.dts
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Tokay Device Tree
+ *
+ * Copyright (C) 2025-2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+/dts-v1/;
+
+#include "gs401-pixel-common.dtsi"
+
+/ {
+	model = "Tokay";
+	compatible = "google,gs401-tokay", "google,gs401";
+
+	memory@a00000000 {
+		device_type = "memory";
+		reg = <0xa 0x00000000 0x80000000>;
+	};
+
+	memory@a80000000 {
+		device_type = "memory";
+		reg = <0xa 0x80000000 0x80000000>;
+	};
+};
+
+&cont_splash_mem {
+	reg = <0x0 0xfac00000 (1080 * 2424 * 4)>;
+
+	status = "okay";
+};
+
+&framebuffer0 {
+	width = <1080>;
+	height = <2424>;
+	stride = <(1080 * 4)>;
+
+	status = "okay";
+};
-- 
2.98.0


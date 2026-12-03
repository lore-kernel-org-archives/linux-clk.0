Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328596;
	b=FM9wecGoISGQmPjVubrXdpO4vRK8aJ35s+M0Gkj5zem7hH8Fz05cpBG7paVSoTVACP4J
	 y81vkfRJ7DzJDO1thOgprjYaNKZ1zDGw9sOQeZ2J0mDfRnOQoaFDMngApoZ3rkhR5Swhi
	 zzPgKRLWjTpBtfpSMXaezybH9mJkwSxDNlblqfxXFzlIisg1yQIubHC95milw2WssNCFf
	 KWJyx+prZUQc1ahfGuBrMSNtIJNHu/vfzaterMtrFYHD2qnjEiffL5N5gqwBaoAKq2Cxr
	 qcm7pu5k4pOfirNkR/IUsSxvYgTQIARt4Oh2S5ehzyIjXZ9vXx2bq+GhrDsoBOqZmXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8k5klmpjsRpxxmW92fr5jkytFlIa8tnOnsXy9ZeU0cg=;
	b=4tp/dFVLp1N99T/MxmEBxLVCkfyxFefXINZcXdotFsTkzsgIFx29aDgkjFl+hrNXthx7
	 sy8l3FUaZo92o8hjxgzalW6T8tdEobYCqdLlqCRYkqUMDoyXx83Zs7YiarDlpfJLWgZCi
	 TS0HP6lFBb9A15aA5BvgjkTULcieWpjj3OvitucfVFDIMHFH17UJp7d7BYNGpffOqOsCh
	 by5v+wI6vYNjhYckndxudpn2n3R8fqI0/5E3OeQyGf2wEadl9bupix9WlXTnZdRJVgtwp
	 fc9hlzsuMJUDocPt7nPYWg4kECl7e1LOfRtfLf8Dqfo1DqaR0zC02tLfDz5RVgCF2/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=noPIpLG5;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B7C606A68F
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 20:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B7C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=noPIpLG5
Received: by mail-oo2-f10.google.com with SMTP id 006d021491bc7-716d85c01f6so47319eaf.0
        for <linux-clk@vger.kernel.org>; Thu, 03 Dec 2026 12:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796328594; x=1796933394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8k5klmpjsRpxxmW92fr5jkytFlIa8tnOnsXy9ZeU0cg=;
        b=noPIpLG5qW2RK+LlIvgDf6El8ByjAkxL7gGzycHIgti/2XdIzHKCZxCXpDi81Bjai/
         FoZm90z38tjddYiczWQ+eQieD6m2f64Aj/Neww8RG+0aUsMX3WnzlXlOBLLa/MhbfMRx
         xKVcS70pzNJMM5IybLUxeC/lTksERjpC0NZciOv3wwrTifgYOpgmJLVpN+i3/42MQV7C
         X7i6fH4kJQrG/yl+Uo7CkVa3VSin3aZf1kfWT2Dvyo4vZ1cZ69DOHSKbFH70M2Nb2Fzx
         TpnIe2D78MN8qQutIWNRktNnSnoWeJxk+BgsmRsYaihKDG3dmqY4jjGi20o/uwIKOXFE
         rJnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328594; x=1796933394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8k5klmpjsRpxxmW92fr5jkytFlIa8tnOnsXy9ZeU0cg=;
        b=GEDja+fLpbSAWLBCiNvDQpGD+Wgju2cK8sW4YwbGGVHLmjfby9Ta9vpWd/T3VMdbSS
         ukrH5Ha+0qVqJNq1Qittoc5ecSxP1qBAN0RVZy+WHp5TMUIvmDgSmZZmtjtOuWaJMzho
         B547mi9dQQy+U2FwICw1fX286fslDy2JUFOCVM3bnoJ5Xxaf8Dh/yu/qF5d4fpveFaz/
         LVpCu7ZXvbSLJCwif7cXvFcDD/IF1KAuSBfZ9rAHLG9ffpfA7C3e4L/y+qx46lMY5I1g
         aHdGdnpyh5S5MLoORq2y/H76s4MrhBCq2wzccr7iOCu5Qo1bDq4KruJU6UUigwksdiWo
         Gc4g==
X-Forwarded-Encrypted: i=1; AL+hErH5fozVdP2tf5+y/dLPK/lFYfAZ2ZYH6uaQevMGry5iCtrLDcZYL+kh614xuB5dArPaaXEESovvcOs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JW4LBg3Wu0Zp2XABXGJt6VPce0XQcrBu5D6mljy8Bm60IydP4
	W5Pg9VrIJwrYPzlugY+mrrNouoyaO6C8s55PM7VYqjDwz2jQaxAIKDAIaHcUysNl3YY=
X-Gm-Gg: AZFdTZdFl074qhSnL92LXaab+fDO8peg4qQVJnJMSQqVifOPf5jUTMGmY+Prucy1edO
	iE7xnnj7kTqHt/1MFt5oY9vVHZ92cfXKLEdt5iT6lHbxJGxglf6RAMnoEYON4moUHNcnjgd73Gb
	GdPRi2TuzGU8EVVIFchp90Y//lsFhu1CDhLtRaZjlGO744DRaniOzD/DgY5I+RN2umO6xo7Mhnv
	Th8jJwEwNcFKkHfCupzkpaIZBr5owIS6ekQ8QjlriC7fZ3XZMvdmBhC5rrUgcPAQvRoZvgfK/jv
	C5uw+oNAc8FsgjVluETjCmXgpSsNNkQZd58M4rIPaZZ+bnxBgVyCdNdN/lD5sa0jWyJ6YpBZ2Q0
	QZGLJinZweM7hDb7bvRlTeuOS1bujJEEBz7CuQCNoOW1z7yXT9YRUAJ8+t5T1Q4LrtlH5hVnJQ/
	f5wyLTWv/JS+uvmOgacmrD2fJYsSnYgDidL5ELA6tYzFGJB0j2Fzyk/8Z+hmaZk75v5F2DF/s7x
	G1vEMyCyUawq6qkwNV/CiYOYo2HeZCLlbzoQ6lGmyMhESQer8UhyBERhE9vja9LuLsvz1zO09Xq
	8T8vXkmT/e+6Xxex3MbIVBvg7TmTbsVfXmLQ
X-Received: by 2002:a05:6820:3419:10b0:71a:fb0f:8148 with SMTP id 006d021491bc7-71b394d855fmr27642319eaf.51.1796328593892;
        Thu, 03 Dec 2026 12:09:53 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bd3008160dsm42590227fac.16.2026.12.03.12.09.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:09:53 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/4] dt-bindings: toshiba: introduce toshiba,tc9564-clock.yaml
Date: Thu,  3 Dec 2026 14:09:44 -0600
Message-ID: <20261203200948.1595470-2-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203200948.1595470-1-elder@riscstar.com>
References: <20261203200948.1595470-1-elder@riscstar.com>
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

Define the binding for the clock and reset controller present in the
Toshiba TC9564 SoC.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v5: - The I2C and PCIE reset IDs have been removed.
    - The I2C and PCIE clock IDs no longer indicate they're critical.

 .../bindings/clock/toshiba,tc9564-clock.yaml  | 73 +++++++++++++++++++
 MAINTAINERS                                   | 15 ++++
 include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
 include/dt-bindings/reset/toshiba,tc9564.h    | 22 ++++++
 4 files changed, 136 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
 create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
 create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h

diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
new file mode 100644
index 0000000000000..2217eaea05e21
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
@@ -0,0 +1,73 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/toshiba,tc9564-clock.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Toshiba TC9564 Clock and Reset Controllers
+
+maintainers:
+  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+  - Alex Elder <elder@kernel.org>
+  - Daniel Thompson <danielt@kernel.org>
+
+description:
+  The Toshiba TC9564 is an SoC accessed by a host system through the
+  upstream PCIe port on the PCIe switch it implements.  The chip includes
+  an embedded PCIe endpoint that provides access to various peripherals
+  within the SoC via its BARs.  These peripherals include a simple
+  controller to gate internal clocks, and a reset controller.
+
+  The TC9564 chip has a single input clock.  Internally a PLL multiplies
+  that clock, and the PLL signal is divided internally into a set of
+  fixed rate, always-on clocks.
+
+  The clock controller exposes a set of simple gated clocks, which are
+  controlled by two registers.  Each is derived from one of the internal
+  fixed-rate clocks.  A total of 21 gated clocks are implemented within
+  the chip, but support for enabling and disabling only a subset of them
+  is provided at this time.  Two clocks (I2C and PCIE) are marked critical
+  to make it clear that they should never be disabled.
+
+  The reset controller uses two other registers to control a set of 13
+  resets that can be asserted or deasserted.  Here too, only a subset
+  of the resets can currently be managed.
+
+  Clock IDs are defined <dt-bindings/clock/toshiba,tc9564.h>, and reset
+  IDs are defined <dt-bindings/reset/toshiba,tc9564.h>.
+
+properties:
+  compatible:
+    items:
+      - const: toshiba,tc9564-clock
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  "#clock-cells":
+    const: 1
+
+  "#reset-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - "#clock-cells"
+  - "#reset-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    clock-controller@1004 {
+        compatible = "toshiba,tc9564-clock";
+        reg = <0x1004 0x10>;
+        clocks = <&tc9564_xo_board>;
+        #clock-cells = <1>;
+        #reset-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index a20ba230b7f0b..5d9fc5c5fbcd8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28792,6 +28792,14 @@ F:	Documentation/devicetree/bindings/media/i2c/toshiba,tc358743.yaml
 F:	drivers/media/i2c/tc358743*
 F:	include/media/i2c/tc358743.h
 
+TOSHIBA TC9564 CLOCK CONTROLLER DRIVER
+M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+M:	Alex Elder <elder@kernel.org>
+M:	Daniel Thompson <danielt@kernel.org>
+S:	Maintained
+F:	Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
+F:	include/dt-bindings/clock/toshiba,tc9564.h
+
 TOSHIBA TC9564 PCI DRIVER
 M:	Alex Elder <elder@kernel.org>
 M:	Daniel Thompson <danielt@kernel.org>
@@ -28799,6 +28807,13 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/misc/pci1179,0220.yaml
 F:	drivers/misc/tc9564-pci.c
 
+TOSHIBA TC9564 RESET CONTROLLER DRIVER
+M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
+M:	Alex Elder <elder@kernel.org>
+M:	Daniel Thompson <danielt@kernel.org>
+S:	Maintained
+F:	include/dt-bindings/reset/toshiba,tc9564.h
+
 TOSHIBA WMI HOTKEYS DRIVER
 M:	Azael Avalos <coproscefalo@gmail.com>
 L:	platform-driver-x86@vger.kernel.org
diff --git a/include/dt-bindings/clock/toshiba,tc9564.h b/include/dt-bindings/clock/toshiba,tc9564.h
new file mode 100644
index 0000000000000..39353a8832fde
--- /dev/null
+++ b/include/dt-bindings/clock/toshiba,tc9564.h
@@ -0,0 +1,26 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+/*
+ * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
+ */
+
+#ifndef __CLOCK_TOSHIBA_TC9564_H__
+#define __CLOCK_TOSHIBA_TC9564_H__
+
+/* Clock IDs */
+
+#define TC9564_CLK_I2C		0
+#define TC9564_CLK_PCIE		1
+#define TC9564_CLK_MSIGEN	2
+
+#define TC9564_CLK_MAC0_TX	3
+#define TC9564_CLK_MAC0_RX	4
+#define TC9564_CLK_MAC0_125M	5
+#define TC9564_CLK_MAC0_ALL	6
+
+#define TC9564_CLK_MAC1_TX	7
+#define TC9564_CLK_MAC1_RX	8
+#define TC9564_CLK_MAC1_125M	9
+#define TC9564_CLK_MAC1_ALL	10
+
+#endif /* __CLOCK_TOSHIBA_TC9564_H__ */
diff --git a/include/dt-bindings/reset/toshiba,tc9564.h b/include/dt-bindings/reset/toshiba,tc9564.h
new file mode 100644
index 0000000000000..73af49a0a3bc8
--- /dev/null
+++ b/include/dt-bindings/reset/toshiba,tc9564.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+/*
+ * Copyright (C) 2026 by RISCstar Solutions Corporation.  All rights reserved.
+ */
+
+#ifndef __RESET_TOSHIBA_TC9564_H__
+#define __RESET_TOSHIBA_TC9564_H__
+
+/* Reset IDs */
+
+#define TC9564_RST_MSIGEN	0
+
+#define TC9564_RST_MAC0_MAC	1
+#define TC9564_RST_MAC0_PMA	2
+#define TC9564_RST_MAC0_XPCS	3
+
+#define TC9564_RST_MAC1_MAC	4
+#define TC9564_RST_MAC1_PMA	5
+#define TC9564_RST_MAC1_XPCS	6
+
+#endif /* __RESET_TOSHIBA_TC9564_H__ */
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822409;
	b=iCqqN3MZiQ3K97lx3YksznlN/vQOAr/v3y05Ey85Uws54UbWZAy3ZJWVK/6FvOSp71Ha
	 YAhy29BbeRhxk+1Ld/N6Ng9wM542kyeVGaJz+A6PU5kNBwiyaxx4yUBeBECTes4r0fY5c
	 4tOYqx+n2NbKJqC4W+iBKv+3U6NozMQ+AyLJIUQWrssDy+Ts8poGTcObYPQfYsjp/ziYw
	 grICRFzUFVl7Eg3egNACCXEKj5KWhxtpQxMGXOZDkdnhn3yf6JEba1LXyBS3P40EnNdcv
	 BL+LK2wEQ8gVNCRJgP+4HxcI1cB6KTPmwed6T8Izjkab06oBD/pblhepvq85X8OalUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m+vj3jeZZ111AY+rqX5+JDVLCJwaiEJTRntHqb+j+Ds=;
	b=AH5PGB23YWbSdzXLc6cg6bUfoDsivgGSLp1W1RW0oNyyBfmplwVUtZosJEWbDR9YFuyW
	 sNMGRhx1oRjFXm6TIeM2hC6XHHHHmWuZ+khrA4Ogr9W/5VnN+LCHCwr2LU21OeuZ661Kl
	 lGpGvhlj3HiHLBAIDyj7r5dA0knHbERksnd6krIxgIFlIZgPAoCLXL+gbaC+X/B7j1/GN
	 xOqFQdFUu/gZGPdWw2xI6Q+lsKL0etroNPYEvWkbye5zG3wjc8JYlTMW0hj8pL/dmk20H
	 /SnqLIwlEzMOtbY6Tx20Zu37M8Ss7P0Aas6TkW/Mq1GCSeZt5HD2uDGyHJH3tV4f2iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=PCqsvT2c;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91A2606A33F
	for <linux-clk@vger.kernel.org>; Wed,  9 Dec 2026 13:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91A2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=PCqsvT2c
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71c180e6d00so527817eaf.0
        for <linux-clk@vger.kernel.org>; Wed, 09 Dec 2026 05:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796822407; x=1797427207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+vj3jeZZ111AY+rqX5+JDVLCJwaiEJTRntHqb+j+Ds=;
        b=PCqsvT2ceRAU+vpdPofMaOFxi7g54ks6RM8yG0sdp3kzkctR5Xd82oPJL2S/tcbOgk
         Odk1T0/mcWPkWW7j8NZzQsnzHkH9ZgVO9sMh7GHRukKCK2sxDEPxlqTEPNlMyv6uNRnf
         O0EsZBOUXMfm+PkDLdCINix6pCKKrXnpzsVVhKY3+KyjKQotPxlQExypE9O4Ly4HdO7U
         OgfIPk4wK2CuIsKxUCAfdUmkF6QrzARE+KNcQKA+qboiMqSlg4SnUxdTKaIv+J3aXu6I
         PauRwzAFKobKCgLUealOGw45yO6uAOtmo/8w6Cq0upE1NIhInlfJvzugbPkbXVeWZX+r
         HHFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822408; x=1797427208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+vj3jeZZ111AY+rqX5+JDVLCJwaiEJTRntHqb+j+Ds=;
        b=pVGuNVJmJNw4cPduMFLybUMkbrvse1TJS/8wIQa7Ua+07g84JnC5CYe4OAK3JEpluI
         /LAHpCSP5MqiVwZvRgR90fCa6r7GcnxD2EzwE1/i2eO0/83ioqrRd9dP/4NlWgj//UEU
         xvyCzlsttnm4ofdfy//jWDYOqIhlc7XHcpIJPinsaEAigxt8z0AOmhQNl1vQnzwO3ElG
         f2KK2aqj2WZUKoTd1TDnvKA3FlKHp0VR6sChv6UQAkfselCCaIeP+YXVPtmDdfa4rT5C
         ic8f2gOWz3pXqnsrO2122P4rnDgqvjZnpUhy+CdSkgUnqXWoZYv2t7F+Y2SDfftJjc/G
         WASQ==
X-Forwarded-Encrypted: i=1; AL+hErHLMGgJ5s1SAty+59vD+IRQyhQFX3cZTgx0zlZF4rKhr58h49ebakfPb94ma4a8xk54IyXgIQyC8rc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VZQKI7lef1Myn0kPtKJoGK6BxbaJEWQJPXzG5XEt/WrTkKMOB
	p+G2ly90HxtLIm0c2qzyxxIjTwI5wG0NNq6UlEoKemSrLuyoW9+sLZSzk4jevxDcQ/sroJp1iGa
	nglDjeOE=
X-Gm-Gg: AZFdTZecNrNyX5dAuCbzVt0Pie7zYlt3JnSvZo1+bGefoSLHrT+W6UCZsyQFgcujPVj
	jLI+m4hu2pflu+t0D1sJJOdV1KUNUA5IoWPOVj/WrJQWhVsOfnNIVimzW89sq8mbLUcLi9FxzWb
	0atvKGyWmP4Cq6Bo5oW+25hXZYPoDwF22+VQLRkxvTknvnFgEIQUf5C+/z+0K559dmI9+ZFe907
	SQWoACy2wFGrEq9mLDtJPytbsYY2iJqQ6ajN4Z22X6Jh+lfCRdRHloWgnE5oAnLzgZb0OcF6v6G
	EbUDETkGyo/HYkUUY7NcvwM0P//Gyss7huSPBi50ehW5VgOwNDW/0bpTDRCjQwzXW8ZS2G34R1X
	5n3PWzqQKcETOVWaipbDN/EG/m3mBjM5OZeGt0WMeKdK2qMnyMFS9vfn2/0Fd9eVQqbLUDsRrY1
	9E53jj3HHjhcz0955Jbpo/GnnSP1pW5YzL6v0T8erM8+4uGJdBJNTFM5CMHWbCdYXtLDhifVCs3
	zt+RHV/ncXD1QaqjxZ6Idh12vtvSUsE/eMVo3OIjldowQk0CSvvoLab2QgX1ByBYPycdgWag9CV
	ryB7iDoWwopNmuVnt48QICTcXGRqWTqUA3xC
X-Received: by 2002:a05:6820:3510:10b0:71a:fb85:d06b with SMTP id 006d021491bc7-71c29bd9b58mr1298255eaf.60.1796822407574;
        Wed, 09 Dec 2026 05:20:07 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac90275sm2246345eaf.8.2026.12.09.05.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:20:07 -0800 (PST)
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
Subject: [PATCH v6 1/4] dt-bindings: toshiba: introduce toshiba,tc9564-clock.yaml
Date: Wed,  9 Dec 2026 07:19:58 -0600
Message-ID: <20261209132001.1163105-2-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209132001.1163105-1-elder@riscstar.com>
References: <20261209132001.1163105-1-elder@riscstar.com>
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
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v6: - Dropped a sentence binding that talked about two clocks being
      critical.
    - Added ">" to the description line in the binding so that lines
      are folded as desired.
    - Added Rob's Reviewed-by tag.

 .../bindings/clock/toshiba,tc9564-clock.yaml  | 72 +++++++++++++++++++
 MAINTAINERS                                   | 15 ++++
 include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
 include/dt-bindings/reset/toshiba,tc9564.h    | 22 ++++++
 4 files changed, 135 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
 create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
 create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h

diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
new file mode 100644
index 0000000000000..4bb3eadd7ffc2
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
@@ -0,0 +1,72 @@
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
+description: >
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
+  is provided at this time.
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
index 4ce4a9725d01b..7fbe970eb8bff 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28877,6 +28877,14 @@ F:	Documentation/devicetree/bindings/media/i2c/toshiba,tc358743.yaml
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
@@ -28884,6 +28892,13 @@ S:	Maintained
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001944;
	b=hkg/dykgU9VceKRNZ3LubdB4CqxhosCetbBXYfDTvbMJXppU98bnDFlAGqgAkh/2eqHz
	 HkkOgfmiDtmpU01iYSm+qtbnI9j8AxEUzCT4h8xzJZ6qkaC7a/kOjXHb+IDWM0XfNabjD
	 u+e9iDaLR/Ac++nwbbaa+oB4sog2RlAcQoJeYhOdSDRyRSAdOrFrMMkH0MnbvBZcgDKJb
	 Zh1AY+5K+EN89epWBbeTsqSpgVNbBqQc6e1QPziPgCbtjbIzAJMTZfdiUBKhtIBuipML8
	 l+Kf6RsZR6ujmRlYHqpwuuVTk3Y1iQ2uGN4dC+zFx3Knku7aUW47ErA8gVGRSmI5UAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g56+Yp2TKqJ5xV2s8BFdZoIDvKQ0/BGu0qh6iDTvIhE=;
	b=xSC2Jqj5ODCjlWlwj2vGwhBwk8IP8atx2mnbs/vUUjW26WiU/cW1AqoB7WeusWauaogB
	 8dtVaed4kSOIj+3j5/vwi4xOmCBgjghzCSGksu15PF2P6mVLgUqPXv9032XqJBocbYiVP
	 Xpx5fdGzpUIAFAbqOSuT8zRzuouXeNTGWDMvmRAZGWoIcazr0ZN8VFSzdIwr13DwwF4kC
	 87wbI681CSShnvoMLGn1VgncJw8eutgxALKgjVj/JHW1OJIswmD5GIRodaV9rDIEDO6k1
	 8O6f2el27KQG/Zf7Ce1Dcvy7abDDx+vgtaM7wfHOGUW2tr+dzRoZa9hdfbCE0LJcUHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryre5nSD;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66569606A339
	for <linux-clk@vger.kernel.org>; Mon, 30 Nov 2026 01:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66569606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryre5nSD
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so8516264f8f.1
        for <linux-clk@vger.kernel.org>; Sun, 29 Nov 2026 17:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001943; x=1796606743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g56+Yp2TKqJ5xV2s8BFdZoIDvKQ0/BGu0qh6iDTvIhE=;
        b=ryre5nSDipCv1GZ2+fwVpXowhBg8fHiP7i6/lavxnEnP9ja1ihl0AJRWlS24/fcBAS
         O09NWvA9swPl4nQbJERoxyYm6nd6/ISnQnBP4uuJHnbLs/9TqWpM8sKn37ZDDsZWXh+h
         lfJ0TSszLt5wK/pZo5MKsUmyWIbiY9N1ecFPUkYO3Uhy3kV02yytz5yq6tE5zl6CStlb
         vRHF0HNz9HR4RUmvbyDybgHltr/TWHhtCyqqpzRkOpVLvbhxZQaqY3Xh24cI6Q1/stv/
         H4kRtDhqXkDoIQFYzrbqtlaK1ltqI/4Ih3wX57uHk9hVuwPC4TSVPkY5V8xNClREJjVt
         BJYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001943; x=1796606743;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g56+Yp2TKqJ5xV2s8BFdZoIDvKQ0/BGu0qh6iDTvIhE=;
        b=f7B+w6YxFMh0bft3hRYjk44GHPNDviz4TiKvQZFaRVKnLbDYldTeFcQC0T8extop7R
         FYdRhqwT76s2XvvkwXlKvOuu4H2qP+/UXHQ2PFRU/RB2e9kV6CC2Pp/VrUTWj4+telDG
         ZQyAlG6UOaJdc8/07qf2H4xCVQpwA5amfZqL2LxllNW4zfdJD1f0VrGRkFzixqUCJ1kG
         fiY+vbgfbXfvYy5mgqE0lj4zP8N84vMubFzBfRsv3pF/DdYfa1wmpaRiymjZAqF+gBsy
         8WIpKg8Pu16DfiMOWAHCv7Zu3gJJlnrCjTH9odFElrNx06J8RTLHknrHzHu5du0oRkZN
         l1bQ==
X-Forwarded-Encrypted: i=1; AL+hErFieSMaWsIpYHH9SEpg8q0++LTMSCY1mZhSfyJ2JixmOxFi6VlrPFHoya0FV+M3UYMsOtGkm9KSTrU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rp4LWpH8aLP+9BHXOOd24tqt/SryBhNUhHdA2XpPYyZhFagwB
	f52sT8nia83+iqGC/eKs11UrJN3tTzNaUk4C9FZso4qzxrdqJ0Y55ZU0
X-Gm-Gg: AZFdTZdxeNSnzlKgNomGmJk1WYgNqknwBLH9g8IddeLplCk9WcUSGGgUPtd60qBfLeR
	0iOeJ5rkUiWN6U6mtS+Rqk+5MZXh2eGuQwRzbHKBYFQfM4lG5NbV25k8a5aVulJ2APLwYDA0gvj
	Z4FNO/koAVq/MUw7fXGeTsTo+cnveD3X+pDW40WI9NAtG199dcxakZnn0/ff/iUNE5QFg9147m9
	idtAio+vV/7JkRh1yQmDOFiTVNuKPLvSLgeehOURBdGJD9cBAHpDOjEToP5c3OcQJqTei+1SHMl
	VUoGQbr4BMz9S3pIwDH/Rk8pyd9IsF1zvSqbBab95O8tXt5EdI9Vd8G/t1TPlEr3bCQfvKSj4JE
	nu9D6r2n7aoQf0gpvRADxwBHRPdoSJfCAgUM7X+QDfPYJG7gOZYysGjmsJsnbA3qmEVCe3fainU
	EkQJMVgBi3pSU5IKCg0qTjcfRHlaexn9dRwVN7jGCST9d+gHe3pDzOzo2qFhfEoUMQ23TcVQoxv
	9JkU22ROluVr6502L4Noem0w/tP3JOhbmJ0n498UmGH7o/spLLTINTgYc5gZNc5jBxY2oUXsAlD
	MDbOh889E8XPc1qN1eGzZzI93c0ca5/PI3tRXpCeH9KHjs3Wve+GX7AhXW2tPq45tMz0n415cN9
	Vgc3+c6EHHKAC+f/69Q==
X-Received: by 2002:a05:600c:1d2a:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bb88814031mr760432065e9.28.1796001942742;
        Sun, 29 Nov 2026 17:25:42 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm36833570f8f.54.2026.11.29.17.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:25:41 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Felix Fietkau <nbd@nbd.name>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v16 1/8] dt-bindings: clock: airoha: Document support for AN7583 clock
Date: Mon, 30 Nov 2026 02:24:59 +0100
Message-ID: <20261130012507.660547-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130012507.660547-1-ansuelsmth@gmail.com>
References: <20261130012507.660547-1-ansuelsmth@gmail.com>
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

Document support for Airoha AN7583 clock. This is based on the EN7523
clock schema with the new requirement of the "airoha,chip-scu".

The register for clock and reset for normal system and PCIe are scattered
between the "SCU" and "chip SCU" registers (they are 2 different register
block, the name is taken from the programming guide)

- Chip SCU provide register access to some clk gate and clk rate
- SCU provide register for reset, PCIe clock, other clock gate and PHY
  SERDES.

Upcoming and current airoha clock driver all follow this pattern of
declaring one of the 2 register and use a sysconf for the other as the 2
register block are tighlty coupled.

EN7581 internally handle the syscon with a direct reference by the use of
syscon_regmap_lookup_by_compatible while AN7583 wants to make this
explicit in DT with the new "airoha,chip-scu" phandle.

Similar to EN7581, also AN7583 permit the selection of the serdes line.

Add additional binding for additional clock and reset lines.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 .../bindings/clock/airoha,en7523-scu.yaml     | 26 ++++++++
 include/dt-bindings/clock/en7523-clk.h        |  3 +
 .../dt-bindings/reset/airoha,an7583-reset.h   | 65 +++++++++++++++++++
 3 files changed, 94 insertions(+)
 create mode 100644 include/dt-bindings/reset/airoha,an7583-reset.h

diff --git a/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml b/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
index fc37786ac7ed..0d5f89187525 100644
--- a/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
+++ b/Documentation/devicetree/bindings/clock/airoha,en7523-scu.yaml
@@ -31,6 +31,7 @@ properties:
   compatible:
     items:
       - enum:
+          - airoha,an7583-scu
           - airoha,en7523-scu
           - airoha,en7581-scu
           - econet,en751221-scu
@@ -57,12 +58,37 @@ properties:
       available serdes port.
     const: 1
 
+  airoha,chip-scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: phandle to the Chip SCU providing the registers required
+      for configuring and read the base clock sources, dividers  and
+      clock gates.
+
 required:
   - compatible
   - reg
   - '#clock-cells'
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          const: airoha,an7583-scu
+
+    then:
+      properties:
+        reg:
+          maxItems: 1
+
+      required:
+        - airoha,chip-scu
+        - '#reset-cells'
+        - '#phy-cells'
+
+    else:
+      properties:
+        airoha,chip-scu: false
+
   - if:
       properties:
         compatible:
diff --git a/include/dt-bindings/clock/en7523-clk.h b/include/dt-bindings/clock/en7523-clk.h
index edfa64045f52..0fbbcb7b1b25 100644
--- a/include/dt-bindings/clock/en7523-clk.h
+++ b/include/dt-bindings/clock/en7523-clk.h
@@ -14,4 +14,7 @@
 
 #define EN7581_CLK_EMMC		8
 
+#define AN7583_CLK_MDIO0	9
+#define AN7583_CLK_MDIO1	10
+
 #endif /* _DT_BINDINGS_CLOCK_AIROHA_EN7523_H_ */
diff --git a/include/dt-bindings/reset/airoha,an7583-reset.h b/include/dt-bindings/reset/airoha,an7583-reset.h
new file mode 100644
index 000000000000..433a5c6180bf
--- /dev/null
+++ b/include/dt-bindings/reset/airoha,an7583-reset.h
@@ -0,0 +1,65 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2024 AIROHA Inc
+ * Author: Christian Marangi <ansuelsmth@gmail.com>
+ */
+
+#ifndef __DT_BINDINGS_RESET_CONTROLLER_AIROHA_AN7583_H_
+#define __DT_BINDINGS_RESET_CONTROLLER_AIROHA_AN7583_H_
+
+/* RST_CTRL2 */
+#define AN7583_XPON_PHY_RST		 0
+#define AN7583_GPON_OLT_RST		 1
+#define AN7583_CPU_TIMER2_RST		 2
+#define AN7583_HSUART_RST		 3
+#define AN7583_UART4_RST		 4
+#define AN7583_UART5_RST		 5
+#define AN7583_I2C2_RST			 6
+#define AN7583_XSI_MAC_RST		 7
+#define AN7583_XSI_PHY_RST		 8
+#define AN7583_NPU_RST			 9
+#define AN7583_TRNG_MSTART_RST		10
+#define AN7583_DUAL_HSI0_RST		11
+#define AN7583_DUAL_HSI1_RST		12
+#define AN7583_DUAL_HSI0_MAC_RST	13
+#define AN7583_DUAL_HSI1_MAC_RST	14
+#define AN7583_XPON_XFI_RST		15
+#define AN7583_WDMA_RST			16
+#define AN7583_WOE0_RST			17
+#define AN7583_HSDMA_RST		18
+#define AN7583_TDMA_RST			19
+#define AN7583_EMMC_RST			20
+#define AN7583_SOE_RST			21
+#define AN7583_XFP_MAC_RST		22
+#define AN7583_MDIO0_RST		23
+#define AN7583_MDIO1_RST		24
+/* RST_CTRL1 */
+#define AN7583_PCM1_ZSI_ISI_RST		25
+#define AN7583_FE_PDMA_RST		26
+#define AN7583_FE_QDMA_RST		27
+#define AN7583_PCM_SPIWP_RST		28
+#define AN7583_CRYPTO_RST		29
+#define AN7583_TIMER_RST		30
+#define AN7583_PCM1_RST			31
+#define AN7583_UART_RST			32
+#define AN7583_GPIO_RST			33
+#define AN7583_GDMA_RST			34
+#define AN7583_I2C_MASTER_RST		35
+#define AN7583_PCM2_ZSI_ISI_RST		36
+#define AN7583_SFC_RST			37
+#define AN7583_UART2_RST		38
+#define AN7583_GDMP_RST			39
+#define AN7583_FE_RST			40
+#define AN7583_USB_HOST_P0_RST		41
+#define AN7583_GSW_RST			42
+#define AN7583_SFC2_PCM_RST		43
+#define AN7583_PCIE0_RST		44
+#define AN7583_PCIE1_RST		45
+#define AN7583_CPU_TIMER_RST		46
+#define AN7583_PCIE_HB_RST		47
+#define AN7583_XPON_MAC_RST		48
+/* RST_PCIC */
+#define AN7583_PCIC_PERSTOUT0_RST	49
+#define AN7583_PCIC_PERSTOUT1_RST	50
+
+#endif /* __DT_BINDINGS_RESET_CONTROLLER_AIROHA_AN7583_H_ */
-- 
2.55.0


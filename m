Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750509;
	b=KXOkXsomAK6nwG+eTSHm74IYmozy0rruVHqBKYzaw9maeWr2tOCbdn099yhwbAXgelTv
	 jmIG0hZAWxMU4r8LGNao3PzD7JYHHrhMAlUCkMRlKERz9gy6+zdDmBT1oB4WkQ+2jKzwI
	 4BaadYSq0G/mkVRa3ccbr+BYeRrFOYT+MUn1a/PnueGBDQwoW7n1lo8lGXjRHVOfaM3Fl
	 HjvWwMwqY3LsqYBpJh9MUQjTD7SRMF6OrK2Tg7rSv9GG+fq0Z5Vbl/4pBtZl/OD41SHQz
	 jVA7wbEgs6FyaHII3a2P+NFkTD8lbJVjnWZRczIzaroQPXJRf5gwZOrxBhua2C8MdBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750509;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=8bV2R/OOW8BUPWBk5m3X/PynLCTU/vfPZmuppxnKEC8=;
	b=Obc9rCzBFDDftrkGj6yIXtg7cadFgESW6EN+iYMKZX/Tc+3ga8ole02eetZQsdM/gwe0
	 cSqhaczcgUdINJkGfQDaxgNzaD0CNIJouDMusewdwptbqf6eqiKKT8CtyB0cDNzM576Pl
	 lHd0/7FedKWNWilzDsGgdS0ykKmWzhyv8/VeV6pewObqbpKcNWKpa/FYo74qi8tC01O3q
	 29TIgteSRQXKQHLCfWkkfuIworEWMVt62Zs+DuRWDbVS34AN8SGPxavg6R4aO/Ucb04w0
	 Gbdk4MXNNvswNM3MYm5h6vBpEuDfrkXwsm2bC4nH4KvrZCBvY9ZTcN/pa1oyzuK2ZmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=HKa11HU5;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=qbozkE7y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41039606A31D;
	Tue,  8 Dec 2026 17:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41039606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=HKa11HU5;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=qbozkE7y
ARC-Seal: i=1; a=rsa-sha256; t=1796750497; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=PzkQmVYgcdVuDOSw0TWWQbBFIijI3T6gF379SJ8OZ0bC+UZE8FH9eKmyDkisFK/COE
    RppCuYKbOXZGnntCWn3Z+hbEbaPyZw5mXw2q6xK6FiRbFwNMYySFnU7j0SQ0xSGbShYU
    r4XP22urfKJ7GW3RPZy2Sci6LKxSJrGQknLtZO9TjUNKUYPRBlAx6FqMSiv516ZEQ6o/
    0mrQhCvajA4fN2udaFqzo3T1d2L6MDtbSm+t0RwZdJhYLuNfSBdNZUCo+8ueuoViG5xh
    nfCpk8BxsAlC39hxonlUsyzk/RIceQcaOfLH8e5X9d0P8GZfIAUbtlXLczok4/eZvXxY
    TgiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796750497;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=8bV2R/OOW8BUPWBk5m3X/PynLCTU/vfPZmuppxnKEC8=;
    b=Tub/0vM/rN/YZHWp1XhiR4oQQeYfNv+E9KRap4wGx1uq0r3oz2MwADMm5zJbtR2bLa
    c2ED58vPZVo5wdVBlwfikiMnuyoXJRUKWd+yNQXiD66APg9PNO4OYsfOJkurgj8YlExT
    I0eHXCfPWqIKNI2CrGGR7XGSz9aAffrebwdGGZ1l5K0nDIuvQZ7UNCIgZVtb4UErPt1+
    Ws9efMx3outEiFerjIzttSyozvmJHu2SxjHEcEdNlPMs/t+c3bF591tQq0pGth/bM6Op
    0+n5a9tdNVvHcw7LrI5f7Uif6W2nwnJ43eHJWHBrdIXlFoWHXBKsos7roiiHocCftpws
    po3g==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796750497;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=8bV2R/OOW8BUPWBk5m3X/PynLCTU/vfPZmuppxnKEC8=;
    b=HKa11HU53OFqr/TmYYBZfK+zqfrgUmivupmAUHpZorNTdsEM/eNgSz2LHX5lM9m+MH
    RTqAsvScn+D7RKv3W0ClszEeTGvdGry4GuPymJhPCYytb+iFz2JMbKLynpSslzDPBXZ1
    RDEP7rYl/COVElr2NHgTIMXL71BOAcD86adXjB3aZW8Jf82Ae96THY+oCqeVhEMRlqDm
    dM3auqaFNCUL39b6k14x2y/5tBfrYHP5B+D6iYe7PZM7ZbC6fhdA2F4f4GFKv8fekzbn
    LvGmN26VBfQpUV4d5EOIdnRZUeEXIZBXUqocOmDPCLA+MsH7XGUv/D9mHNNWyOxII1Da
    GhjA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796750497;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=8bV2R/OOW8BUPWBk5m3X/PynLCTU/vfPZmuppxnKEC8=;
    b=qbozkE7yhPfddSyNVIxJ1ARK2FxLxvU7kX5SbeP35F+sVAWgv4aPoidj06JtzgZB5A
    g9XjXwpXaPWiyDTWfeCw==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrT0JpZy8iNhzIDQiLvrZQQRMqiU3GIDqhyrsPf"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22B8HLa4Dy
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 18:21:36 +0100 (CET)
From: "H. Nikolaus Schaller" <hns@goldelico.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	letux-kernel@openphoenux.org,
	"H. Nikolaus Schaller" <hns@goldelico.com>
Subject: [PATCH 4/4] dt-bindings: clock: Add JZ4730 CGU support
Date: Tue,  8 Dec 2026 18:21:32 +0100
Message-ID: <38c7edd955371b63018a2797135c1bd4232c466a.1796750490.git.hns@goldelico.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796750490.git.hns@goldelico.com>
References: <cover.1796750490.git.hns@goldelico.com>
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
Content-Type: text/plain; charset="us-ascii"

Document the Ingenic JZ4730 Clock Generation Unit, its input clock
requirements and clock identifiers.

The device tree bindings and clock identifiers have been developed
and reviewed against the JZ4730 Ingenic SoC programming manual.

Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---
 .../bindings/clock/ingenic,cgu.yaml           | 24 +++++++++
 .../dt-bindings/clock/ingenic,jz4730-cgu.h    | 49 +++++++++++++++++++
 2 files changed, 73 insertions(+)
 create mode 100644 include/dt-bindings/clock/ingenic,jz4730-cgu.h

diff --git a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml b/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
index 76acc1d3c378c..e939e155782a8 100644
--- a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
+++ b/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
@@ -20,6 +20,7 @@ select:
     compatible:
       contains:
         enum:
+          - ingenic,jz4730-cgu
           - ingenic,jz4740-cgu
           - ingenic,jz4725b-cgu
           - ingenic,jz4755-cgu
@@ -67,6 +68,27 @@ allOf:
         clock-names:
           items:
             - const: ext
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: ingenic,jz4730-cgu
+    then:
+      properties:
+        clocks:
+          items:
+            - description: External oscillator clock
+            - description: 32 kHz RTC clock
+            - description: 16 MHz MSC clock
+            - description: 24 MHz MSC clock
+            - description: 48 MHz USB clock
+        clock-names:
+          items:
+            - const: ext
+            - const: rtc
+            - const: msc16m
+            - const: msc24m
+            - const: usb48m
   - if:
       properties:
         compatible:
@@ -76,6 +98,7 @@ allOf:
                 - ingenic,x1600-cgu
                 - ingenic,x2000-cgu
                 - ingenic,x2600-cgu
+                - ingenic,jz4730-cgu
     then:
       properties:
         clocks:
@@ -107,6 +130,7 @@ properties:
   compatible:
     items:
       - enum:
+          - ingenic,jz4730-cgu
           - ingenic,jz4740-cgu
           - ingenic,jz4725b-cgu
           - ingenic,jz4755-cgu
diff --git a/include/dt-bindings/clock/ingenic,jz4730-cgu.h b/include/dt-bindings/clock/ingenic,jz4730-cgu.h
new file mode 100644
index 0000000000000..06f24ded08eb0
--- /dev/null
+++ b/include/dt-bindings/clock/ingenic,jz4730-cgu.h
@@ -0,0 +1,49 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/*
+ * This header provides clock numbers for the ingenic,jz4730-cgu DT binding.
+ *
+ * They are roughly ordered as:
+ *   - external clocks
+ *   - PLLs
+ *   - muxes/dividers
+ *   - gates in order of their bit in the MSCR* registers
+ */
+
+#ifndef __DT_BINDINGS_CLOCK_JZ4730_CGU_H__
+#define __DT_BINDINGS_CLOCK_JZ4730_CGU_H__
+
+#define JZ4730_CLK_EXT		0
+#define JZ4730_CLK_RTC		1
+#define JZ4730_CLK_MSC16M	2
+#define JZ4730_CLK_MSC24M	3
+#define JZ4730_CLK_USB48M	4
+#define JZ4730_CLK_PLL		5
+#define JZ4730_CLK_PLL_HALF	6
+#define JZ4730_CLK_CCLK_PLL	7
+#define JZ4730_CLK_CCLK		8
+#define JZ4730_CLK_HCLK_PLL	9
+#define JZ4730_CLK_HCLK		10
+#define JZ4730_CLK_PCLK_PLL	11
+#define JZ4730_CLK_PCLK		12
+#define JZ4730_CLK_MCLK_PLL	13
+#define JZ4730_CLK_MCLK		14
+#define JZ4730_CLK_LCD_PLL	15
+#define JZ4730_CLK_LCD		16
+#define JZ4730_CLK_LCD_PCLK	17
+#define JZ4730_CLK_I2S		18
+#define JZ4730_CLK_SPI		19
+#define JZ4730_CLK_DMA		20
+#define JZ4730_CLK_MMC		21
+#define JZ4730_CLK_UHC_IN	22
+#define JZ4730_CLK_UHC		23
+#define JZ4730_CLK_UART0	24
+#define JZ4730_CLK_UART1	25
+#define JZ4730_CLK_UART2	26
+#define JZ4730_CLK_UART3	27
+#define JZ4730_CLK_I2C		28
+#define JZ4730_CLK_TCU		29
+#define JZ4730_CLK_EXT_128	30
+#define JZ4730_CLK_WDT		31
+#define JZ4730_CLK_AIC		32
+
+#endif /* __DT_BINDINGS_CLOCK_JZ4730_CGU_H__ */
-- 
2.56.0


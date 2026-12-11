Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796976234;
	b=WICs1oOjiKkKMi9sjvHqtEDR0GUpvnV+m3hOdKF+hOh3k91OU9LOgoZWcQKwSgT9oG+X
	 d7o7PTT5ipw0DfA/2sRYjOxX7ARoe6sRrW22W+HRM+QywBiZ0FnBMy5FFBFnm/ZIGCIcK
	 yEhFHLff72esM0Mbl2NkGzj+H6QT6dAUzCz63XBYXQNkAAkZCZN9ui4E0sQvroR0tCSrL
	 rNCuWtx3oL98afwjKaqgeOf0joXbVVSVwOHFdlF+39jF8AemrjIThV0GOS19+I/3oo8KV
	 LZxftjsVTfKUSiRy06fIzdOxRUSIM7VD7pc3KKWHERJUrcAu9Jv05IMA6Ptep8jw0RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976234;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=pfns1enyA+I4GPzz5PYWryEB41pIxdgaOVlqDoKl4Y8=;
	b=yh0amr63pXiHbE96vSgFxjIpb+Nlr/VsrpLi3lSMzdfv3DrPEo+r3U3ObNT/gxtB8YRt
	 mqhDGyrJOH/5e7hTaSI9iw3M8Qhepk8hN56CHRhiBDFwCiT8yQ/crgIozzozKBX8670gK
	 sSO04WbbsJmCmJNr7Oz5wCnIF/PlcMcWSwjJ8Eyo+sHzSjBSL+BZVaHKOKiAtG7eimEpm
	 8fCiGHMacvbVbEfUFxPhLrSgckE19UXMHHIzI1c8su+NxfDvt84mBaDmyhErVfmH2gGok
	 aF1EkpPSAfK7dBsvW2R03fy/JSdrydh6oLUUSexrV7HoIGZQjpd3EmXsYyGD/R/wEJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=CybMBhzN;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="b/F571CN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7857606A330;
	Fri, 11 Dec 2026 08:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7857606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=CybMBhzN;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=b/F571CN
ARC-Seal: i=1; a=rsa-sha256; t=1796976213; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=N0xOj7kRYt/smkaazHL5sfKrdm25uxkH8KXNzb4OYrMeEE54VVumCq4ytc57mD39eo
    Uwtj8pXPfDyviCBXEwFKyEXD5qBNwC+xOUgPJSdbXkc+IHYpQVNAagOvQNfx+BcxOhB3
    zt1K5lUJACD44wVEvVbZmxWY/2OELMDKMwOChv/2NKxCAWc68LtpFRzlf05hp/vLx4X+
    4BkKyST4bn+sKKgxRNpjfOGZ/jkDbBIyzeIlsvIJMiPQvV4Lh6Ry0rWrUXcvyGM2vlb9
    vKrhJ3aPZTNJsUfYJG8C+S1FSZ0MaS5PhbJFunXX2We96TLl4ZPjyITLYMne+IJswuXz
    sZLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796976213;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=pfns1enyA+I4GPzz5PYWryEB41pIxdgaOVlqDoKl4Y8=;
    b=Vsw/mb+Ds4T6shOe/gJCYbr1JBxcAvM4kJXn21QCXiUkBtuteHTc2GllclGuJYHSFU
    O6Yjejp+xfAVH13sC4AWve8Tg1T3ljj/biL/ReT/rXEBWWVOfk3ZycQnOxqKpdmCd2T1
    5iz+2iFKgd2xpbRt9ge0pH1PVW9EbUr760G5trGxTpFYnkQzlL/J/6aOnF+V7D4x3LQC
    vfFPjqJduThyOGDdQ0lGTQI0Fig4c5HS6CHbDDI/wykI9wvbzE0Te3HSIenDCslInGd4
    lV8biDkFbYBTm+PStgmZmMYiwFN0gb9VOkWXeNAqGRW4UCzh7+401WvCWiIC3XeFnhrS
    HiwA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796976213;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=pfns1enyA+I4GPzz5PYWryEB41pIxdgaOVlqDoKl4Y8=;
    b=CybMBhzN1nHS3uBvxUXUa7+cFnlY7yF8zftIb8xX3w8Q8SWPj5j1jLkc3cz0IDPNT6
    NHOQUSD9wy+3NVQhiOx5g4k0Qf30q7k4qUp/LkoCC8RfKLuhc8+iMY2fiyw/jlRnLzKA
    73Blbz3qyJjPo/bD+bWDx/UIuHq9LMzkBcBaStz3ZWIY+GuUkjfNBuInXZD6mGZREvNa
    emBK+OgnoW9USxNSaWI46wB2XHD/Rq1L5RkEBWw4EjcVped77AImB1WtV2FwEtCcrZt1
    BP2iDFRPaI4ELL73jOPPtjVc+Bnbz6vZedVoxZNGpVhi/FuOXaikqwklQHi96PbCPy05
    9Fvw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796976213;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=pfns1enyA+I4GPzz5PYWryEB41pIxdgaOVlqDoKl4Y8=;
    b=b/F571CNYEDjAEyEioPh2KeqsCXhhKr+kjlG4mosDQtAn5H3efaWilDKvU4U2u1zuC
    1A7JmLK2dNf6GOfvCsCw==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrViJoKy8iN5rYnMCCUAK+Wp7VtGhfulp2WrHiB"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22BB83WG3x
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Fri, 11 Dec 2026 09:03:32 +0100 (CET)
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
Subject: [PATCH v2 3/4] dt-bindings: clock: Add X2600 CGU support
Date: Fri, 11 Dec 2026 09:03:29 +0100
Message-ID: <61ee37693eb045ba852defe437ddc3a5941bf05a.1796976210.git.hns@goldelico.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796976210.git.hns@goldelico.com>
References: <cover.1796976210.git.hns@goldelico.com>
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

Document the Ingenic X2600 Clock Generation Unit, its input clock
requirements and clock identifiers.

The device tree bindings and clock identifiers have been developed
and reviewed against the X2600 Ingenic SoC programming manual and
a vendor kernel.

Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---

Notes:
    Changes in V2:
    - Rename the PDMA clock ID to DMAC0 for consistent naming of
      both DMA controllers, removing the C99 comment noted by
      Sashiko. The numerical clock IDs remain unchanged.
      https://lore.kernel.org/r/sashiko-outbox-257171@kernel.org

 .../bindings/clock/ingenic,cgu.yaml           | 15 +++
 include/dt-bindings/clock/ingenic,x2600-cgu.h | 96 +++++++++++++++++++
 2 files changed, 111 insertions(+)
 create mode 100644 include/dt-bindings/clock/ingenic,x2600-cgu.h

diff --git a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml b/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
index ffb1a44779f24..76acc1d3c378c 100644
--- a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
+++ b/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
@@ -31,6 +31,7 @@ select:
           - ingenic,x1600-cgu
           - ingenic,x1830-cgu
           - ingenic,x2000-cgu
+          - ingenic,x2600-cgu
   required:
     - compatible
 
@@ -54,6 +55,18 @@ allOf:
             - const: ext
             - const: rtc
             - const: clk12m
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: ingenic,x2600-cgu
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          items:
+            - const: ext
   - if:
       properties:
         compatible:
@@ -62,6 +75,7 @@ allOf:
               enum:
                 - ingenic,x1600-cgu
                 - ingenic,x2000-cgu
+                - ingenic,x2600-cgu
     then:
       properties:
         clocks:
@@ -104,6 +118,7 @@ properties:
           - ingenic,x1600-cgu
           - ingenic,x1830-cgu
           - ingenic,x2000-cgu
+          - ingenic,x2600-cgu
       - const: simple-mfd
     minItems: 1
 
diff --git a/include/dt-bindings/clock/ingenic,x2600-cgu.h b/include/dt-bindings/clock/ingenic,x2600-cgu.h
new file mode 100644
index 0000000000000..a945d3fc6efb2
--- /dev/null
+++ b/include/dt-bindings/clock/ingenic,x2600-cgu.h
@@ -0,0 +1,96 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/*
+ * This header provides clock numbers for the ingenic,x2600-cgu DT binding.
+ *
+ * They are roughly ordered as:
+ *   - external clocks
+ *   - PLLs
+ *   - muxes/dividers in the order they appear in the x2600 programmers manual
+ *   - gates in order of their bit in the CLKGR* registers
+ */
+
+#ifndef __DT_BINDINGS_CLOCK_X2600_CGU_H__
+#define __DT_BINDINGS_CLOCK_X2600_CGU_H__
+
+#define X2600_CLK_EXCLK			0
+
+#define X2600_CLK_APLL			1
+#define X2600_CLK_EPLL			2
+#define X2600_CLK_MPLL			3
+
+#define X2600_CLK_SCLKA			4
+#define X2600_CLK_CPUMUX		5
+#define X2600_CLK_CPU			6
+#define X2600_CLK_L2CACHE		7
+#define X2600_CLK_AHB0			8
+#define X2600_CLK_AHB2PMUX		9
+#define X2600_CLK_AHB2			10
+
+#define X2600_CLK_PCLK			11
+#define X2600_CLK_DDR			12
+#define X2600_CLK_MAC			13
+#define X2600_CLK_I2S			14
+#define X2600_CLK_PCM			15
+#define X2600_CLK_LCDPIXCLK		16
+#define X2600_CLK_MSC0			17
+#define X2600_CLK_MSC1			18
+#define X2600_CLK_SFC			19
+#define X2600_CLK_SSI			20
+#define X2600_CLK_TPC			21
+#define X2600_CLK_CIMMCLK		22
+#define X2600_CLK_G2D			23
+#define X2600_CLK_CAN0			24
+#define X2600_CLK_CAN1			25
+#define X2600_CLK_SADC			26
+
+#define X2600_CLK_OTGPHY		27
+#define X2600_CLK_USBPHY		28
+
+#define X2600_CLK_GATE_EFUSE		29
+#define X2600_CLK_GATE_OTG		30
+#define X2600_CLK_GATE_USB		31
+#define X2600_CLK_GATE_I2C0		32
+#define X2600_CLK_GATE_I2C1		33
+#define X2600_CLK_GATE_I2C2		34
+#define X2600_CLK_GATE_I2C3		35
+#define X2600_CLK_GATE_UART0		36
+#define X2600_CLK_GATE_UART1		37
+#define X2600_CLK_GATE_UART2		38
+#define X2600_CLK_GATE_UART3		39
+#define X2600_CLK_GATE_UART4		40
+#define X2600_CLK_GATE_UART5		41
+#define X2600_CLK_GATE_UART6		42
+#define X2600_CLK_GATE_UART7		43
+#define X2600_CLK_GATE_SSI0		44
+#define X2600_CLK_GATE_SSI1		45
+#define X2600_CLK_GATE_SSI_SLV		46
+#define X2600_CLK_GATE_MIPI_DSI		47
+#define X2600_CLK_GATE_AIC		48
+#define X2600_CLK_GATE_DMIC		49
+#define X2600_CLK_GATE_I2ST		50
+#define X2600_CLK_GATE_DTRNG		51
+#define X2600_CLK_GATE_OST		52
+#define X2600_CLK_GATE_INTC		53
+#define X2600_CLK_GATE_NFI		54
+#define X2600_CLK_GATE_DMAC0		55	/* DMAC0 */
+#define X2600_CLK_GATE_DMAC1		56
+#define X2600_CLK_GATE_AES		57
+#define X2600_CLK_GATE_HASH		58
+#define X2600_CLK_GATE_PWM		59
+#define X2600_CLK_GATE_TCU0		60
+#define X2600_CLK_GATE_TCU1		61
+#define X2600_CLK_GATE_TCSM		62
+#define X2600_CLK_GATE_ROTATE		63
+#define X2600_CLK_GATE_FELIX		64
+#define X2600_CLK_GATE_JPEGD		65
+#define X2600_CLK_GATE_JPEGE		66
+#define X2600_CLK_GATE_BMON		67
+#define X2600_CLK_GATE_PCM0		68
+#define X2600_CLK_GATE_PCM1		69
+
+#define X2600_CLK_GATE_ARB		70
+#define X2600_CLK_GATE_APB		71
+#define X2600_CLK_GATE_AHB2		72
+#define X2600_CLK_GATE_APB0		73
+
+#endif /* __DT_BINDINGS_CLOCK_X2600_CGU_H__ */
-- 
2.56.0


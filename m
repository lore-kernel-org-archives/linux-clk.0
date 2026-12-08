Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796750514;
	b=FsNeLMUAYpM++zWN7mDXnV3RiuoKj3fs7iAtYZNI3IMz2hjVvjOD462dhOMnGAxCYSTI
	 /EzKKwW4KP53QZBh+4pfDCPA4MaNia2f3pE0ALDVLcMsLr0ECHSCQgoffvALfKWZ3jAdK
	 wCEdLpEbhdAChCErXWTybyl2f5Z8HPsTT1V6HOS5OEGPzNFVQVvEHoWIq9am7Aq5FHdCa
	 aMCfHWsomBXMNbKO1qkD+Y6ttVHB3VSp6+SwVdSlV8cYm0R3kQnmiWyL5msJCMQvJiXmX
	 QM8cjEbD7oUwBtuKwECbS1mocx8m2FIvPJwzDeZgTHO+5jWjfg/3l0GlZTI8baaWAvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750514;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=E+tNKmUzEI4XBPpHzkRwbzod80hl3feG15Wr7SLFcPg=;
	b=R3QkzRGKwMnbxJF1cekLQixLI+fPfb2tG1vu6A4gXBmQOMpsJVfbx4NpEl3Qms9aWNQ+
	 jhRdqSbL5UNlrNj2Gqurjl/X6KbrvTa+dmQCNZi5+voFQNumOLvoxMEIgXWGam+n6Cdek
	 hZk+OKz+hL+hDzoCx7XQcuwjZwKLyVzAbL/iUUWWFXY7Vq74mP0gk6j/QF5M2PqOtXpX7
	 Ltm+7HOww+V8tZvr22t+1bx5l0JKN8yLvwxxJ6N5GPhGyLamWpxGnrXzws/4niLXgKkRO
	 muQh1rnX5SzeXBoDU8MQcWh3dHqDGBxKPUzpLkbtP0Pb10Z64fLFqA4S1+OJOtipsNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=TksdeP03;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=sJ0lgjDc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0129E606A338;
	Tue,  8 Dec 2026 17:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0129E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=TksdeP03;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=sJ0lgjDc
ARC-Seal: i=1; a=rsa-sha256; t=1796750496; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=rXhDutlYA4woPG8XuZwsd6QuTpHuXnxtm+MlBj4bG42B0fOSZHtTwlb3OFhf+yxbEA
    fX8ky1Wou6aARLB9shaProtBDiDQZ2OcryLNrPOc6cbG1dlhxWk1jptKqtzPwWS7PRuu
    m8vVhwIVwRaqqvXsqGuB3eNOmVO5uUN7PRFChLQRtHbAlWDMamOpnE3wjLh955DuvMk0
    QSBgMngGcU/tKMqkpDNysYvCKfsTnQ5qK+RQ2WXMkjFU+1/a0clCkWcaIcu8gsDZil+n
    +o037WNHkrdNpZ9dnfrUYwiVS0SwNrh0C78N73Z0czkWY/qyv4pkQXGcpqI7N1RIEa0X
    NU9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796750496;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=E+tNKmUzEI4XBPpHzkRwbzod80hl3feG15Wr7SLFcPg=;
    b=j+4+48PZnE+9CHHeh9Yt4HvVLN0hce/FS8tDBnH00dmuFt6AKQSV6hvoJzRmscc81X
    M4SQSiLi+F4nDpOeNzXvqqAIK3oW8xzZgGDm9ElrwUEcbnB2Ub49E9yImi8H2SAmJILk
    AkP61mDfdR95b6TfF1xEPzZo80loONFRk8+KgpGe/Bzc+Go0gxUuXtMHAEE5MtHVIwq3
    YSx6vooYzWfhHKPcYyNHwPifGcAInKVXG2wqz2zIF7+EbuOzWm1LjMg26yDk8+WDYSBq
    zPIuCsBbrqQz/ngt+uub0MBgy/z9BPRAi9EC1BJuy0X6euxUaYYvPXvhatYxwukqnGH9
    dKDw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796750496;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=E+tNKmUzEI4XBPpHzkRwbzod80hl3feG15Wr7SLFcPg=;
    b=TksdeP03El5y5Q5DQS0utf4czpnwPIGacdIDvKpeBmoesj1ZhgYD5Yh9oKj5BlMdcU
    GW+SKcxC12vAiri0it6mBYXiVxZoa1V+2GaNotFIE8vGjbk7TDtPUQoE2GO4DtF8Es0u
    jRFOaMQ4JGbeIc6EfEbPn99IfJHEMke8ruD1b/JLCvak8l+em+RwFT+QNdFw+MyQFfBL
    oTXKTQdJ8M5ffRd8EAJ586l9wvR48H8uuBQEf11TYMPMjHEYh/OBgD+481+PpGY3Hh31
    MvDzw/oFQahKkgd+7OBAfooOt4smYlzAt7YthpfF1fWZUT/UwM8BpsNv2kBQNxbVanI6
    fVJg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796750496;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=E+tNKmUzEI4XBPpHzkRwbzod80hl3feG15Wr7SLFcPg=;
    b=sJ0lgjDcQUnjclSKkGW6xZ7PqyEmEwhsBSM42DlRKooFYMOSb+o3dFzpuOAFnIhDs4
    kKLQFT7sr/97rfSCVGDA==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrT0JpZy8iNhzIDQiLvrZQQRMqiU3GIDqhyrsPf"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22B8HLa4Dx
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
Subject: [PATCH 3/4] dt-bindings: clock: Add X2600 CGU support
Date: Tue,  8 Dec 2026 18:21:31 +0100
Message-ID: <4aec2f0d6da08dedba08a5f588607b4ec814a1e3.1796750490.git.hns@goldelico.com>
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

Document the Ingenic X2600 Clock Generation Unit, its input clock
requirements and clock identifiers.

The device tree bindings and clock identifiers have been developed
and reviewed against the X2600 Ingenic SoC programming manual and
a vendor kernel.

Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---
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
index 0000000000000..ea9d3abe6fc51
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
+#define X2600_CLK_GATE_PDMA		55	// DMAC0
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


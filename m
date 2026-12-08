Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796750509;
	b=vW5ZkEYzD/PsWXCVhTxk3GfUoXzzSdc2ZZml0X1oZ4RdZKQfLXLLtb/L0uUe5voAPBs3
	 WioNNLqZI1qjeI1ZYhjk/OBAyO8VmQhyeugs4XjgQq0WD66dAgfzwpBY58I/762IroWmg
	 v8VmvJerdLJMlyXGUWQHpBqlIrgwikF9DGiOSuyc5riIdVZMc4o9GIMWS9V1L8trsy5Vu
	 UrRrA4wgVvGX5M0CtiEVINqY07gdswCIPJcBdfieSv5lJfEgpwlN69/SAP/tcP6AfEn/y
	 cS0i6GpWhN/w4ta8+cqAzUpi1b7qFpIm6MRBzhBtQm7zHFWri2UL/u0WQJCOfRTNjYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750509;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=b1kBc54S4DchRqmAXrslIuDeh4tKkm3Agcqe/T/DmpQ=;
	b=Cq5Rcl4aXZOweCZBp1302/uZOZKjBevxLk2b9wNd2yyJMf1w8zJHtR3Y7tSN1ztQPIql
	 oY4ADR2jo0SiiuYtBO0R6gO5di6HQqSYY7TcbmO9D85Z2UeLR6n0MEJcnPbAoGI1quM9t
	 ufc7MbcV+bviNXvZ0ZCMKIGidZLfoxLK9DdlxlZPmanFWpwlsGo36K4NhCZFXAPcpIKmR
	 Fb4kcsD1gp/Ua/m9QZnyVklMN0XJP+JSR8gKdIuIMWzE2pw6wWpdn973u3HEpbHoOO2BF
	 beyATqOoIXdNhNDu+vcHdob/zAPNwkqnUG5NlH2TaWH2yo8aP5h9Y8EtbkPEkxNcI9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=JB8aUzvK;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=IHOAul7f;
	arc=fail smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8048F606A334;
	Tue,  8 Dec 2026 17:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8048F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=JB8aUzvK;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=IHOAul7f
ARC-Seal: i=1; a=rsa-sha256; t=1796750496; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=HdhphV/5PIW0w1jDWJY5OvFxmACSKhgbg1B54APOMY2SKZQNYEaNq1LSHRIRM7VjYk
    gqSfBNRchMgf6aDKK5vAG4tozMqG8lSjUUeyn4tMNpwTcRm1H1AedcE/UUTuh7qdUveF
    Axytql2QBRI03k4z8/XJ+N9QcdBvEn9ZOOHubKqSfiYl/6BRuoRrCpgZv3cpBsEAH6RI
    Gdi94zkO6VU+3gy2B1FsUaALO4tssbgT/0sIHSkJpi8X+Fjq4hd1GajP9gz8KLZ/Liga
    l/f8OUQpN3tq8z3jBXcuVO+uBVA8dgTEVSkMMO/Bpgen6YmTml8BsJ7K7RCcATsLOnHV
    JBbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796750496;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=b1kBc54S4DchRqmAXrslIuDeh4tKkm3Agcqe/T/DmpQ=;
    b=PSqncuLtTxWjiJKEn6Bt2p/r1/dBhIpPIeEcOKtlKH8m8FVQljN0xcCPJehDQVQhi0
    aABwJI9EELkVApXr2vOiILASUpGsgBDPo3xmrEtf+OdT4cuTaAHBHXCEO2DxCOuSVvjR
    w89l3byc3FeuUAcVT5EECnhFRyyU3i6Y3YvJuW37m/LodMe+Dx33Zqgqs+aMsgt7h8H0
    NsXo7J9bj+7wgO4ZYWEqBXgRDR1hSkPpNXwlONwZsGNS5J4Xv6RDHyl/W8n1Za5rlLWu
    f2aVMT3h0/tUS+W2kWHRhJpzX2lCF0SqX/THMNupAWyGrP2zGuauLxxQP4vLd15rxKhD
    6f4w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796750496;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=b1kBc54S4DchRqmAXrslIuDeh4tKkm3Agcqe/T/DmpQ=;
    b=JB8aUzvKcAmD/IvgLkb9pB53OLXPXq3TgXDqTmFe1GElArzC4rwLR9YGg0fJZ/3KS8
    BcFSDaWtEnD0i7cp0kBuikSpSF8wtD6Jl9wxoVNxNz6zw2+D0QVjAekZ5qZJ7wT8qs9h
    FY8GvkTthODEKIZpC0voh1QeDLupNpaZnfBLmMoOHmxzsPM79L++ZzsGru7L5iW1BXFv
    C2CBG6mEQKUFjKBDspmYwoBU4bbN8eTmlUUZ/sWdANqwFo+SMCeM7zYodKf/NyH4t2he
    3xXb2j2wVtSeF59prPwW4V3pYgrmLFgNtcmBWXy0znHFQJZD4q4AUJfNaZbHG3Da7sK2
    JUcw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796750496;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=b1kBc54S4DchRqmAXrslIuDeh4tKkm3Agcqe/T/DmpQ=;
    b=IHOAul7fEqp6BcYb8uUc1CsB+rSjo/DT81MmdZhWAdu3+hW9l5GhYCpzAaZqsPSDBC
    O848ou2MVVxdQggMgeDQ==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrT0JpZy8iNhzIDQiLvrZQQRMqiU3GIDqhyrsPf"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22B8HLa4Dw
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
	"H. Nikolaus Schaller" <hns@goldelico.com>,
	Paul Boddie <paul@boddie.org.uk>
Subject: [PATCH 2/4] dt-bindings: clock: Add X2000 CGU support
Date: Tue,  8 Dec 2026 18:21:30 +0100
Message-ID: <507972bca96548dcaa3d897259345d0b8e3f29b8.1796750490.git.hns@goldelico.com>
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

Document the Ingenic X2000 Clock Generation Unit, its input clock
requirements and clock identifiers.

The device tree bindings and clock identifiers have been developed
and reviewed against the X2000 Ingenic SoC programming manual.

Co-developed-by: Paul Boddie <paul@boddie.org.uk>
Signed-off-by: Paul Boddie <paul@boddie.org.uk>
Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---
 .../bindings/clock/ingenic,cgu.yaml           |  7 +-
 include/dt-bindings/clock/ingenic,x2000-cgu.h | 90 +++++++++++++++++++
 2 files changed, 96 insertions(+), 1 deletion(-)
 create mode 100644 include/dt-bindings/clock/ingenic,x2000-cgu.h

diff --git a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml b/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
index 4babab0d06321..ffb1a44779f24 100644
--- a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
+++ b/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
@@ -30,6 +30,7 @@ select:
           - ingenic,x1000-cgu
           - ingenic,x1600-cgu
           - ingenic,x1830-cgu
+          - ingenic,x2000-cgu
   required:
     - compatible
 
@@ -38,7 +39,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: ingenic,x1600-cgu
+            enum:
+              - ingenic,x1600-cgu
+              - ingenic,x2000-cgu
     then:
       properties:
         clocks:
@@ -58,6 +61,7 @@ allOf:
             contains:
               enum:
                 - ingenic,x1600-cgu
+                - ingenic,x2000-cgu
     then:
       properties:
         clocks:
@@ -99,6 +103,7 @@ properties:
           - ingenic,x1000-cgu
           - ingenic,x1600-cgu
           - ingenic,x1830-cgu
+          - ingenic,x2000-cgu
       - const: simple-mfd
     minItems: 1
 
diff --git a/include/dt-bindings/clock/ingenic,x2000-cgu.h b/include/dt-bindings/clock/ingenic,x2000-cgu.h
new file mode 100644
index 0000000000000..0c047a703233b
--- /dev/null
+++ b/include/dt-bindings/clock/ingenic,x2000-cgu.h
@@ -0,0 +1,90 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/*
+ * This header provides clock numbers for the ingenic,x2000-cgu DT binding.
+ *
+ * They are roughly ordered as:
+ *   - external clocks
+ *   - PLLs
+ *   - muxes/dividers in the order they appear in the x2000 programmers manual
+ *   - gates in order of their bit in the CLKGR* registers
+ */
+
+#ifndef __DT_BINDINGS_CLOCK_X2000_CGU_H__
+#define __DT_BINDINGS_CLOCK_X2000_CGU_H__
+
+#define X2000_CLK_EXCLK			0
+#define X2000_CLK_RTCLK			1
+#define X2000_CLK_12M			2
+#define X2000_CLK_APLL			3
+#define X2000_CLK_MPLL			4
+#define X2000_CLK_EPLL			5
+#define X2000_CLK_OTGPHY		6
+#define X2000_CLK_SCLKA			7
+#define X2000_CLK_I2S0			8
+#define X2000_CLK_I2S1			9
+#define X2000_CLK_I2S2			10
+#define X2000_CLK_I2S3			11
+#define X2000_CLK_CPUMUX		12
+#define X2000_CLK_CPU			13
+#define X2000_CLK_L2CACHE		14
+#define X2000_CLK_AHB0			15
+#define X2000_CLK_AHB2PMUX		16
+#define X2000_CLK_AHB2			17
+#define X2000_CLK_PCLK			18
+#define X2000_CLK_DDR			19
+#define X2000_CLK_ISP			20
+#define X2000_CLK_MACPTP		21
+#define X2000_CLK_MACPHY		22
+#define X2000_CLK_MAC0TX		23
+#define X2000_CLK_MAC1TX		24
+#define X2000_CLK_RSA			25
+#define X2000_CLK_SSIPLL		26
+#define X2000_CLK_LCD			27
+#define X2000_CLK_MSC_EXCLK		28
+#define X2000_CLK_MSC0			29
+#define X2000_CLK_MSC1			30
+#define X2000_CLK_MSC2			31
+#define X2000_CLK_PWM			32
+#define X2000_CLK_SFC			33
+#define X2000_CLK_CIM			34
+#define X2000_CLK_DMIC_EXCLK		35
+#define X2000_CLK_DMIC			36
+#define X2000_CLK_EXCLK_DIV512		37
+#define X2000_CLK_RTC			38
+#define X2000_CLK_EMC			39
+#define X2000_CLK_EFUSE			40
+#define X2000_CLK_OTG			41
+#define X2000_CLK_SCC			42
+#define X2000_CLK_I2C0			43
+#define X2000_CLK_I2C1			44
+#define X2000_CLK_I2C2			45
+#define X2000_CLK_I2C3			46
+#define X2000_CLK_SADC			47
+#define X2000_CLK_UART0			48
+#define X2000_CLK_UART1			49
+#define X2000_CLK_UART2			50
+#define X2000_CLK_DTRNG			51
+#define X2000_CLK_TCU			52
+#define X2000_CLK_SSI0			53
+#define X2000_CLK_OST			54
+#define X2000_CLK_PDMA			55
+#define X2000_CLK_SSI1			56
+#define X2000_CLK_I2C4			57
+#define X2000_CLK_I2C5			58
+#define X2000_CLK_ISP0			59
+#define X2000_CLK_ISP1			60
+#define X2000_CLK_HASH			61
+#define X2000_CLK_UART3			62
+#define X2000_CLK_UART4			63
+#define X2000_CLK_UART5			64
+#define X2000_CLK_UART6			65
+#define X2000_CLK_UART7			66
+#define X2000_CLK_UART8			67
+#define X2000_CLK_UART9			68
+#define X2000_CLK_MAC0			69
+#define X2000_CLK_MAC1			70
+#define X2000_CLK_INTC			71
+#define X2000_CLK_CSI			72
+#define X2000_CLK_DSI			73
+
+#endif /* __DT_BINDINGS_CLOCK_X2000_CGU_H__ */
-- 
2.56.0


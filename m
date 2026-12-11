Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796976240;
	b=byJu26DTxxb65AgRW9rU87vpXk5p2SkEv+2NQHK2rWEhbt2+YCJBSdGwyp8AW7jMNfQW
	 VBxgmxEkPmH9rFgGjeySMMeQlGgpRsQaUkCdOQ7NTpviMLOew6cGIfBLISJVvYrbdj+ko
	 uPdWgDBv9mXDAwx9BpLj9RP1NlXFJsX4+4Nev2MoIlJ9qlYIPzPaLoRBiepnUWnt9vebX
	 R/aLGirLXPqs4MF7TzAFZZftKWHUELMvQcgl8oqLJAxoR1JSNNsTss70+ZMSP9DPFJqJW
	 7nwrgp0s67MWKrZMR1vQY9Y9y8FRhIoHAj3E3wHlvSkFj0gBXxvVSsio20HB+iNB47g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976240;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=b1kBc54S4DchRqmAXrslIuDeh4tKkm3Agcqe/T/DmpQ=;
	b=SS8R1igloh0Xb8zdvKw8Rcf4Qcwzmm5nroFfFTWiSWJdjLZl48Y3PbZ9PlaUEyVPvbQH
	 vAQRWwGAWaC4gGUdRFcP+27YEMUyV1rKhSqTzWwEaQLC+FbOphfBAMwWcO3azcy2L/U2h
	 LvaC9xR0wkt07Eo12utVSDuk9OpmYRcZ0kAytSmWu2QA+VxtRNJn4g3s8T1Wf/JArdHrc
	 3SVd99Efo8c76uq6od+NygO/ic3uOUjXsXF2S53Ky12Fq2SUb8fwa76MGTzOgIJ7U/YSU
	 StMfUEO3HhZ8PJFOu3yynSOSUWCPOJIXFaSJ4/F+0qA1QGRU1lT4q47G4+gArM2+DpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Ysweo3qX;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ZtaBo6jr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05039606A33B;
	Fri, 11 Dec 2026 08:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05039606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Ysweo3qX;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ZtaBo6jr
ARC-Seal: i=1; a=rsa-sha256; t=1796976212; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=c3Dkd+swMqULXT6Kn9L0zX669QbQr1vsOeQ4pua7PXkhvMxDXlT166Lqe26uF0OpJn
    kkaPI1BThbnAlZzQMK2nWPf1QRpCtGheHJy7rTigXyTIge0qf0pulRauxANp/1m/ztvB
    lPgIeiSEPdqbYQ0nBc3c2f3BZG6dd9lzJ4pXFCtMkAHQ793brhDjKbHOgXQb2mBIWl5U
    rVk8VxGsgh65uLp8FpAD/RCTF5ZiQ+DRsdmmsr16MAcHpzNOwHE3eIMrHcoiZH9XDpPj
    DSh5++5cKD1u3PTfay80xY47FWqI1DSmuIm2oLvJUHRlUuxq472xr5Q7MhYIdbX58M7j
    GP/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796976212;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=b1kBc54S4DchRqmAXrslIuDeh4tKkm3Agcqe/T/DmpQ=;
    b=ryame5yXblueVYJA++i4j5BQJvhaspc8DaGVdzo0+dxgdx/ftHSb2ufaLfrsFUi3Dq
    1mjvHGmMWHypJ5dsycF4ybnWxrCpE03kx5S6DZuA8J5TgDSi55Vd9AQv1NY+7v6Po/Vw
    /mUkTtltQs9L+QDg3rS+1jDVeiRDI5xfVqU6nW/dsVPacpXlmSafE7K5wk50djroKHJw
    oXWsZj2SKoScaeUt+mwRlSIGx7JV8l3yhZOhwvjhVLaWxYHJs69gCbyKOXeXydT/fFcl
    OOIwFHZeOydU/n4VHZ42a+UvpGF6Q99mpdB/YqKj+DnX0iS7Ej1qTDIkuKHTCSs4T6fQ
    550g==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796976212;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=b1kBc54S4DchRqmAXrslIuDeh4tKkm3Agcqe/T/DmpQ=;
    b=Ysweo3qXml3c/FWkHqLCAqibYqbYLlYL/TgNGNtP6+02QT8ShPkGafRb4gw7sk6af1
    8ZL6N0t3zn2X81JAD44nsc/Qd3+mt9nRqiBYvqyiE906Phv6vvb2pYaZXfYNbsfuTuaq
    fdKbDTHS9nruH5sNhIkly4jMTdGpoX6WeOqXHji3cgr8JfRe77ryWvEra1ez36OuOoiL
    vcijT9WFO8yx6GKEA7KQWAcJbeWnnJrWZOSm9Til8KTK7o7f2j8BNnfz+DCzQmT5YOmi
    Kv3oNZm4Sbvp8wCIqYt5j/mrAiA3kzEEcueLT3YBecJu2VOJve/mSTpPtXdQo504atLT
    hv8A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796976212;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=b1kBc54S4DchRqmAXrslIuDeh4tKkm3Agcqe/T/DmpQ=;
    b=ZtaBo6jr8LuyKalaDAwE7joGp8MwkDHmhG4jYtQMNac/wc5vEh05tN16zNv6fwv63U
    fTENXxBTOgBIXEmcWTDA==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrViJoKy8iN5rYnMCCUAK+Wp7VtGhfulp2WrHiB"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22BB83WG3w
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
	"H. Nikolaus Schaller" <hns@goldelico.com>,
	Paul Boddie <paul@boddie.org.uk>
Subject: [PATCH v2 2/4] dt-bindings: clock: Add X2000 CGU support
Date: Fri, 11 Dec 2026 09:03:28 +0100
Message-ID: <3d9d629d468c7b914b92291d5872b56bd84b0a3a.1796976210.git.hns@goldelico.com>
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


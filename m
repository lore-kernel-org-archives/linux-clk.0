Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796976235;
	b=QXuEuZFafwTNpn5+cszUQbvwGtBWXM8oWXMAiJdXLatJr6nRvu3IDWWmGt3nXYiK4pJu
	 b0mtL1eEOVD+O0eInaGocjpDGfho2qWDJ1+qQe0jLfcbizBltJuREcq7/+g7+YNA4qnoW
	 mfRMXndm5NUyJnU3M4A2nrGkMe9ZdgIupnrCX04HppLr78uiI2+W40Lpp5kZQt86YUB8v
	 oQI0tRkO1r/zFXbuCIXUU9UkYyaFJ4WYuCNsSUnf3Ffz98owr+YTC3IrKB90jIJgnmbjC
	 e92ZK25PGHiJF+YeJfpY98cB3w9L3eonCLzTYuEvd9WrGU6yCW/v3XAQj72UT7VFbLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976235;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=SaeYVGZmsUf1/dwKgM/66VOGH/3B6bO0or3XvjNYZwo=;
	b=fnNieGblRLobJWxtGtTyxLjYvmevQMDPgDbnoP2Y03Tp/21MAoC0kKMRul6fScWZgIG7
	 CVDqID6aPr5CArLWxmIfqQWqwNTpW15G2N4vlW4HvH0sw4sgQNiDqVayFp3ihitDlFPf4
	 jE7fYNaw8MCoe4UH0GQVH84q027cF6J/eWQCWt2sWwecykLRgUMwUd5N3UUCgKo6T27tn
	 BCa7ntrPF4ilTLIALf9aN7eCoOyKQbp7mFL07mVjHKZf1qZR1JB2a1tP3XFMBLkRqeTCR
	 MnorzJ7iT5uBQlxDs11I2Y5D1ebFByOa5IGiGwfNxi3SpccgcM10I1er5S4G/TElyCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=FN2m1zic;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=wvJsQg+K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.81
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB68606A334;
	Fri, 11 Dec 2026 08:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDB68606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=FN2m1zic;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=wvJsQg+K
ARC-Seal: i=1; a=rsa-sha256; t=1796976213; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=jOeWG1Z4smnnD/+ZGKdkL4qcOWamTGaDrFs3S5MpxqgbCXLzluxyROXNt2HFT/Ab9d
    fVia7PSCbEgMXqI+3Oi52UtELzSd3PLXDqSjW1sL03xEGkkJupfiNxUCqf+VEi730IZQ
    V3zty0fpL1fPV9ZCoTioYNThGD1vmDW5pC4vO2nfCA5JuOKdMpA2/Kg0yB86OkiWXd5D
    mqgbi+E5T+mX5HNjLYYlVSl1moBHE11AtEBkQHBwLp4VeLbsQskls9ZKXd27FrEOhnJo
    ww6Kvz3dsstl/wD4DDX7N371mHADHeV18swB3jIR1yv2fczRJJsSQO1/p+yHj2pNOeJu
    TZew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796976213;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=SaeYVGZmsUf1/dwKgM/66VOGH/3B6bO0or3XvjNYZwo=;
    b=UMXi5TShfORlJWuq6NLNsQMAuS1DZzO1yXMUUfWJBc9KZxgYeO/XWx5hDe0Xg/lLTq
    gQbFDL0+sSb98WI/tQCwySh68iTLTOnT79eiwBv/PPelXjC/isZEzLCsXWcb4rnma9uk
    AiC0W5BEX8KAxbY+8NlwZsvJAfWIfo6CWoA6/H5y2jx7rMS+WUUtPMPEhBBuDjqDVmfY
    BwazgbknphaWagsyXRY1xK7SMsYM4nrqAX0JOf4YTVpWptPK0BzjChltQykd2RtbvncE
    wEvI4uo2XENVm8lJJmC97OaIVTFDtvxo499u1x4HB71Bhl+dn5vJyAyZG0hF0lMlup81
    qrig==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796976213;
    s=strato-dkim-0002; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=SaeYVGZmsUf1/dwKgM/66VOGH/3B6bO0or3XvjNYZwo=;
    b=FN2m1zicJUzcfuyR/gChHKZJoTeghO8O6CKZwGbi0K3PJOJEs4u8WABJKAzaqAHWAV
    ZgHHyn2BQzqVLAEVnuiO7HFRqbXnZpZ4RHvclcRiU4b5WIejIWYWn9BgY3/ZlZTsPigZ
    lWqjqAX1PW2xQV7MRPApc0zkdgq/jMawfy+s5G32dX/Zca/mOsuuyw5pD8N2ST7DOQhN
    S3eHgME/egq8/XLh9/lLwrOO9LJNBd9jSMpDZXvTPLTm4ShKWo5DHH7OZ9ocCroBbKJp
    Rm0Ciox3JTcoeRbLOibC5cuesGS2246bJoRM+u8FGYFrW2Rh0lcxP1GOajINpAlGLz2X
    7teQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796976213;
    s=strato-dkim-0003; d=goldelico.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=SaeYVGZmsUf1/dwKgM/66VOGH/3B6bO0or3XvjNYZwo=;
    b=wvJsQg+K/8llea55HtIs/BWBygAhJ5uhh2ldFouR0ACXCX776bD0iRbTGZLjZA8g4N
    7PqGvCPJotSoSogZ5RDw==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrViJoKy8iN5rYnMCCUAK+Wp7VtGhfulp2WrHiB"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22BB83XG3y
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Fri, 11 Dec 2026 09:03:33 +0100 (CET)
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
Subject: [PATCH v2 4/4] dt-bindings: clock: Add JZ4730 CGU support
Date: Fri, 11 Dec 2026 09:03:30 +0100
Message-ID: <ae64218f686d47d47f5d0f378e68e112b6dfa2ab.1796976210.git.hns@goldelico.com>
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

Document the Ingenic JZ4730 Clock Generation Unit, its input clock
requirements and clock identifiers.

The device tree bindings and clock identifiers have been developed
and reviewed against the JZ4730 Ingenic SoC programming manual.

Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---

Notes:
    Changes in V2:
    - Remove the synthetic MSC and USB clock inputs. The JZ4730
      programming manual, Clock/Reset and Power, sections 1.2.3,
      1.2.4 (CFCR) and 1.2.9.1, describes the USB source selector
      and the internal MSC /3 and /2 dividers.
    - Describe the optional external USB_CLK input separately from
      the internal 48 MHz USB clock.
    - Order the clock IDs so that the PLL and USB divider precede
      the USB mux, and the USB mux precedes the MSC dividers.
    - Tighten the common maximum number of clock inputs to three.
    - Address the Sashiko review:
      https://lore.kernel.org/r/sashiko-outbox-257180@kernel.org
    
    ChatGPT assisted with review against the programming manual,
    the binding and clock ID changes, and editing these notes.

 .../bindings/clock/ingenic,cgu.yaml           | 26 +++++++++-
 .../dt-bindings/clock/ingenic,jz4730-cgu.h    | 50 +++++++++++++++++++
 2 files changed, 74 insertions(+), 2 deletions(-)
 create mode 100644 include/dt-bindings/clock/ingenic,jz4730-cgu.h

diff --git a/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml b/Documentation/devicetree/bindings/clock/ingenic,cgu.yaml
index 76acc1d3c378c..931fd2e6ac58f 100644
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
@@ -67,6 +68,25 @@ allOf:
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
+          minItems: 2
+          items:
+            - description: External oscillator clock
+            - description: 32 kHz RTC clock
+            - description: External 48 MHz USB clock (USB_CLK)
+        clock-names:
+          minItems: 2
+          items:
+            - const: ext
+            - const: rtc
+            - const: usb_ext
   - if:
       properties:
         compatible:
@@ -76,6 +96,7 @@ allOf:
                 - ingenic,x1600-cgu
                 - ingenic,x2000-cgu
                 - ingenic,x2600-cgu
+                - ingenic,jz4730-cgu
     then:
       properties:
         clocks:
@@ -107,6 +128,7 @@ properties:
   compatible:
     items:
       - enum:
+          - ingenic,jz4730-cgu
           - ingenic,jz4740-cgu
           - ingenic,jz4725b-cgu
           - ingenic,jz4755-cgu
@@ -127,11 +149,11 @@ properties:
 
   clocks:
     minItems: 1
-    maxItems: 5
+    maxItems: 3
 
   clock-names:
     minItems: 1
-    maxItems: 5
+    maxItems: 3
 
   assigned-clocks:
     minItems: 1
diff --git a/include/dt-bindings/clock/ingenic,jz4730-cgu.h b/include/dt-bindings/clock/ingenic,jz4730-cgu.h
new file mode 100644
index 0000000000000..ef96ec3a5f6ca
--- /dev/null
+++ b/include/dt-bindings/clock/ingenic,jz4730-cgu.h
@@ -0,0 +1,50 @@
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
+#define JZ4730_CLK_USB_EXT	2
+#define JZ4730_CLK_PLL		3
+#define JZ4730_CLK_UHC_IN	4
+#define JZ4730_CLK_USB48M	5
+#define JZ4730_CLK_MSC16M	6
+#define JZ4730_CLK_MSC24M	7
+#define JZ4730_CLK_PLL_HALF	8
+#define JZ4730_CLK_CCLK_PLL	9
+#define JZ4730_CLK_CCLK		10
+#define JZ4730_CLK_HCLK_PLL	11
+#define JZ4730_CLK_HCLK		12
+#define JZ4730_CLK_PCLK_PLL	13
+#define JZ4730_CLK_PCLK		14
+#define JZ4730_CLK_MCLK_PLL	15
+#define JZ4730_CLK_MCLK		16
+#define JZ4730_CLK_LCD_PLL	17
+#define JZ4730_CLK_LCD		18
+#define JZ4730_CLK_LCD_PCLK	19
+#define JZ4730_CLK_I2S		20
+#define JZ4730_CLK_SPI		21
+#define JZ4730_CLK_DMA		22
+#define JZ4730_CLK_MMC		23
+#define JZ4730_CLK_UHC		24
+#define JZ4730_CLK_UART0	25
+#define JZ4730_CLK_UART1	26
+#define JZ4730_CLK_UART2	27
+#define JZ4730_CLK_UART3	28
+#define JZ4730_CLK_I2C		29
+#define JZ4730_CLK_TCU		30
+#define JZ4730_CLK_EXT_128	31
+#define JZ4730_CLK_WDT		32
+#define JZ4730_CLK_AIC		33
+
+#endif /* __DT_BINDINGS_CLOCK_JZ4730_CGU_H__ */
-- 
2.56.0


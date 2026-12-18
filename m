Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587281;
	b=stoePt1UyCJC9u3jej+Wkk/8S65dByut4NQjJDNuuiWcLhGuL9LPPAkHUDvJvy6aBeCz
	 tHiDDIFwFcucfLLFGvKQoEFHQTV3PjNsHCD+ZD+ynU6Q6n+XsWjEb6/Jn/Y4GivSRDl1T
	 2bxHGtsMGN84K0AfgMiW9ttaounIwraEWTH4SiekTZoRGvZXhyhGLsOgVlPkapLunBGiP
	 7jMdWvunBfLBSDAAwbJHjE90IofFp7Ji29GmWwct00+OqRlqfDpDCqjwndRG3xa/z2Pg+
	 AMWaD0fFirCAf0hwvifg3WCzeyUhtrvBHYeSmjsVS3c+6nU26qIvA60ZqNLgrjV1+Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587281;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=GGF+eVXw+oMURGLeEHRBzZuzuQmQp9hKrPDKw3imK+A=;
	b=w+mp/AAyADw5XbgNrVh0KVSYbRLUv3sOYZIvhWFOs1bfrFyPwT3ysMhB2LDM2wzFrTGF
	 vlfR/tB/b5RCnLyK7MU9ZzcCakJAaLKFxDlScwaVPznM8zpQba7W816M5nsLtbcVW4v+d
	 ghnAQ57GOa3956GXvEExRycFzPfJ+JoNFYiMhIo5ONgCBCqyxJ1LKpZhwp1fYHmGa8z8/
	 ps6vYwz51tB0dG9cPlErMrtjtrBJ5csJmHM1iTNFAk5aCjcPkhZegCmOxoHeCHajee2FG
	 C5nLs4Hf6N6eToASXyl5bTR4m6cSwt2+vqVW4VCll1L5449I19jWAOmP1SEumQo2t/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="iCkcF/5T";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60DB606A33F
	for <linux-clk@vger.kernel.org>; Fri, 18 Dec 2026 09:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60DB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=iCkcF/5T
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 97BDF4E419EE;
	Fri, 18 Dec 2026 09:47:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 64E366054E;
	Fri, 18 Dec 2026 09:47:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9A907103C14BA;
	Fri, 18 Dec 2026 10:47:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797587277; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=GGF+eVXw+oMURGLeEHRBzZuzuQmQp9hKrPDKw3imK+A=;
	b=iCkcF/5TandoWUy87QOOcjuCqzbU5SMPHmECmolI+tK+FrPQ9QTx9ARwXAC7TB/edBvcdj
	RJ6UX5qO8KHJlMIeVLMgWns3dqA9iFoPPESZsgUr0AluEGx6fGoGqTWWOgn8HnjBXBpp5s
	j0FFHQvnGz4sDcvgVuRFtcSrbCD8DQd5DA+Q1h2QG8+DBkdFZU48xh0PstvohLrAVJJUbj
	+zLfCsGpYnyFQvoifedWVwvCXQKQypW/9uv9H8vQ6f/M6FfANKWycbpr/8kH3dyQQSwQR/
	GX8EfIWzUBixxAlzOlP6T8BXqdKWAhAWxhKEq98SuOoByvmak/JKOgPUFUQZdg==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Fri, 18 Dec 2026 10:47:08 +0100
Subject: [PATCH v4 1/4] dt-bindings: clock: add Metanoia MT2824 PLL
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-mt2824-clk-v4-1-e0b6d7f79c2f@bootlin.com>
References: <20261218-mt2824-clk-v4-0-e0b6d7f79c2f@bootlin.com>
In-Reply-To: <20261218-mt2824-clk-v4-0-e0b6d7f79c2f@bootlin.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>, 
 Lee Jones <lee@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Document the MT2824 PLL clock controller. It takes the external reference
clock and generates the platform clocks (pclk, pclk/2, pclk/4, and the
PLL out3 clock). The output rates depend on that reference and on the
PLL registers programmed by the firmware.

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 .../bindings/clock/metanoia,mt2824-pll.yaml        | 51 ++++++++++++++++++++++
 include/dt-bindings/clock/metanoia,mt2824-pll.h    | 14 ++++++
 2 files changed, 65 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
new file mode 100644
index 000000000000..27ad9b8fcb3b
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
@@ -0,0 +1,51 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/metanoia,mt2824-pll.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Metanoia MT2824 PLL Clock Controller
+
+maintainers:
+  - Jun Chang <jun.chang@metanoia-comm.com>
+
+description: |
+  The MT2824 PLL block generates the platform clocks from the external
+  reference: pclk, pclk/2, pclk/4 and pll-out3.
+
+  The reference clock is provided by the board. The output rates are
+  derived from that reference and the PLL registers programmed by the
+  boot firmware.
+
+properties:
+  compatible:
+    const: metanoia,mt2824-pll
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: External reference clock
+
+  '#clock-cells':
+    const: 1
+    description:
+      See <dt-bindings/clock/metanoia,mt2824-pll.h> for the valid indices.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - '#clock-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    clock-controller@10040000 {
+        compatible = "metanoia,mt2824-pll";
+        reg = <0x10040000 0x20>;
+        clocks = <&ext_clk>;
+        #clock-cells = <1>;
+    };
diff --git a/include/dt-bindings/clock/metanoia,mt2824-pll.h b/include/dt-bindings/clock/metanoia,mt2824-pll.h
new file mode 100644
index 000000000000..c943c2be375c
--- /dev/null
+++ b/include/dt-bindings/clock/metanoia,mt2824-pll.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: GPL-2.0 OR BSD-2-Clause */
+/*
+ * Copyright (C) 2026 Metanoia Communications Inc.
+ */
+
+#ifndef _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H
+#define _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H
+
+#define MT2824_PLL_PCLK		0
+#define MT2824_PLL_PCLK_DIV2	1
+#define MT2824_PLL_PCLK_DIV4	2
+#define MT2824_PLL_OUT3		3
+
+#endif /* _DT_BINDINGS_CLOCK_METANOIA_MT2824_PLL_H */

-- 
2.56.1


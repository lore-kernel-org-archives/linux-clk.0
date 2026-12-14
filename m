Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262751;
	b=vVacW0/UT+6Y//lSdWyG1v82DFZtQ6JtpRIJvSymP+8LHpGjdvB7HTqFFhrVnSQUGCNz
	 SDWIxx1dy1E87cRRLuBlA6K+rFsYBeAKLfrFuCed//K4NhP3WaEnzXeVMaxUEidgrJxsG
	 W2M2XDkx6rTLhyWpfktV9kQuzWfw7BnZ+8gS/iFweZdDz2M05idDQ2aTLzy1tytr7JX39
	 KaU8i4Yh+/vq7iTmJzd3/p12bJtF4il8eskHwL90t/L/GuYtb0err9cMQSzqMs7xirKS1
	 DefcFatG3x82HhyNTy6XBuXso+e/TLrsxaYvtVsjmWNIyLhPQcoQ9rN8TUBPkZEMtfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262751;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=ALCVR7n9Nl38aWVLS+dWGWquFsAh61KaItLe4NdQeCQ=;
	b=UTDwQue83u110oBwGartfMAYoh8JjSXPfnqOwLq2DHiuuZg1dcWu+sbyjoFiec3zjJpB
	 eAct6vulndzCnoLqRxemdlnBeL9I1eYR4EBL6EHwK1BqpibGUpDw26uWu0vdANAd0+dwd
	 U5ZC359MP/K/Cax+C5XY+zStX9aQr+7B9Ui+qFbt47/fV/BW0U0NMPEkmsMinTBUUpyXd
	 +ZiwrQoaJcdOTeESt73OoLR186rK3xP9Rzp84QYZs03niRGN0sZag8LZw6DXIVuZGQN5u
	 DvBcytfE2OcfWGVK0dO9cPjA3JB3tIiKsE+JN2jmuf7tTFdR1YalYjmEheZhn+JoA6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=C5j6Y89w;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CCA606A693;
	Mon, 14 Dec 2026 15:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48CCA606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=C5j6Y89w
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 09DA54E419BD;
	Mon, 14 Dec 2026 15:39:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C9A0960223;
	Mon, 14 Dec 2026 15:39:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 15262103C1BB3;
	Mon, 14 Dec 2026 16:39:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797262744; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ALCVR7n9Nl38aWVLS+dWGWquFsAh61KaItLe4NdQeCQ=;
	b=C5j6Y89wvPTjRDtRHsspvfGumfMGpSlh3zl3C+LPMnZRXn7ti4otMnxIo3Jp9Ems0nX+Ce
	u3hN7JnFAGgoIK08Mv+rUpr/WXSDLGFhrGYkrIvqicTSglRYhOS7qBwje+naUBjwcoum60
	ViGe4srDnBuwTk7JLKRhcL/ofEMPioKk98Be56Nk+9Uw5SQoECjCkXCI4SvnOkzIdZOHgY
	yeldKOH2m7Kr0JOOUkH/57B//lbgRVpBmzfKMmoao7b2XKjYrOl7Y9z/1V6Vjp9ywrugjR
	wFufDkCldi9zbevnfhQN/Il1LieLFi05HuRuNLELag09LA2s3+lJj2TL/5k0Zw==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Mon, 14 Dec 2026 16:38:48 +0100
Subject: [PATCH v2 1/4] dt-bindings: clock: add Metanoia MT2824 PLL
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
Message-Id: <20261214-mt2824-clk-v2-1-ef58d51270ff@bootlin.com>
References: <20261214-mt2824-clk-v2-0-ef58d51270ff@bootlin.com>
In-Reply-To: <20261214-mt2824-clk-v2-0-ef58d51270ff@bootlin.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Document the MT2824 PLL clock controller. It takes the external reference
clock and generates the platform clocks (pclk, pclk/2, pclk/4, and the
PLL out3 clock). The output rates depend on that reference and on the
PLL registers programmed by the firmware.

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 .../bindings/clock/metanoia,mt2824-pll.yaml        | 51 ++++++++++++++++++++++
 include/dt-bindings/clock/metanoia,mt2824-pll.h    | 14 ++++++
 2 files changed, 65 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-pll.yaml
new file mode 100644
index 000000000000..858eb31d18a0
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
+    description: external reference clock.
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


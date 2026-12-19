Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680018;
	b=xzTckZXTbeKQHzv15ua/+bgKA4Jrt3b+LtcI0ljvGsvMAI7ic0TJlRgatbcqFY1rI9Or
	 kuNY7Kz8fUAhVrm4MxX5lPozVlCctEmllMHO7QUp9eEK7rzL5JUQW+bxTgU4wEqQIx+gM
	 /uxZavp8vfmW/g06nXcWRS/8CgI4+yZ+11Yizbn5MulOG+18VC2QMHigw2F3bgTABt5WP
	 oY2fxOuPT9LRPiyfAs9mhgAGSA636ahbcU+JHZJgZ36VIbtmK3CuZmjHhgazfXLCB68aN
	 AYbQB1ZQctw77ZqFxmbOQrvSK9Tlq8AgalKKOAxIc25DVdrfmvkGU5NxwBkVQy9duVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680018;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bMvqYtfnq6SYmgrKUqST51o6I/5k5lW/tZHZGCfaXSs=;
	b=sGs8z8p9jANFv0o9mpdUK+TPMRRWN5MyHa4FDtKbxYvFFWoqt2zA7e5lixyjMHDhRvrj
	 4AQrSpLQ0Vx4ju/zNTqrUpYheDn46uhbxk68hWKLfiWPWNuHi1y4EIFjlaPUWAwlrK/Ih
	 BmXClHy2I3gr7bhL7PsRQFke0+8GVmlncZCr7A54BP7MLG7tIzkHOZ8idc+a+SfJDITfo
	 6gsLLLSNAnKRFxnhTd8htn/WqgQphcl9BkohpZ8MKbPyrY6Pu3tchT/3f/N5s4u+rLcWJ
	 juxtd2OU90RE2TfqOBFDPqv3ifreEWCkbae4Mj4fxOdSkMCGHhNohVkC7Ek6LQ9VEsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=BjYvDzoI;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A098606A32F;
	Sat, 19 Dec 2026 11:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A098606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=BjYvDzoI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680132;
	bh=bMvqYtfnq6SYmgrKUqST51o6I/5k5lW/tZHZGCfaXSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=BjYvDzoIfVMh/GQc6MyDh5+iViN8cbAHPf8GNneOHNQ6UDQb2GLHpKhDItEaCQtMI
	 /9wPRO+iJWr9Hl6rm6NoqY7Nis/3gN0fElFS0qWwrEcy/NTAyeENUxEe/bjZegSfRL
	 /vm8wlaKQ7YhcXx590mTwWmWFEuZxtkHpZ1BEjqgKdXV/eO5PvrBK9VTyrhxpYbPBd
	 6J1t7kfafdMTKUV+5/GoE9Nfka/F8h2cZ10VIcWHS+VLrzFJd2xo47ILVYUeLRC6o9
	 JOwkCbEvoqCrj+HB+jU3WDhWWRkXKMRaK3V0uAFCoJotu864sd0zhO9+zbdZdvEjHZ
	 OrVrhkfFqUf9g==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	tglx@kernel.org
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jelly.Jia@cixtech.com,
	linux-clk@vger.kernel.org,
	joakim.zhang@cixtech.com,
	radu@rendec.net
Subject: [PATCH v6 1/6] dt-bindings: soc: cix: Describe the Sky1 AUDSS DMA IRQ controller
Date: Sat, 19 Dec 2026 19:33:14 +0800
Message-ID: <20261219113319.2901444-2-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
References: <20261219113319.2901444-1-Jelly.Jia@cixtech.com>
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

The AUDSS CRU contains a separate AP interrupt gate for each of the eight
DMA-350 channels. The enabled inputs are combined onto one GIC interrupt.
These gates are part of the CRU register block, not the DMA controller.

Describe the CRU as an interrupt-controller in addition to its clock and
reset functions. A child interrupt specifier contains the DMA channel
index, matching the corresponding gate bit; the parent interrupt is the
combined GIC line.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 .../bindings/soc/cix/cix,sky1-audss-cru.yaml  | 31 +++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/cix/cix,sky1-audss-cru.yaml b/Documentation/devicetree/bindings/soc/cix/cix,sky1-audss-cru.yaml
index 50dd0593e1d9cc70419acd2e0750df684a6880c4..01fa22a5dd722eeccfa4a46b12aeffb7b1d8d816 100644
--- a/Documentation/devicetree/bindings/soc/cix/cix,sky1-audss-cru.yaml
+++ b/Documentation/devicetree/bindings/soc/cix/cix,sky1-audss-cru.yaml
@@ -28,6 +28,12 @@ description: |
   The SoC syscon NoC (or bus) reset is described via resets. The audio
   subsystem power domain is described via power-domains.
 
+  The same register block contains the eight DMA-350 channel interrupt
+  gates at offset 0x54. When the node is an interrupt-controller, the
+  cell is the DMA channel index (0 through 7). The corresponding gate
+  bit is unmasked while that interrupt is requested, and the eight
+  inputs are combined onto the parent GIC interrupt.
+
 properties:
   compatible:
     const: cix,sky1-audss-cru
@@ -45,6 +51,18 @@ properties:
     description:
       Reset indices are defined in include/dt-bindings/reset/cix,sky1-audss-cru.h.
 
+  interrupt-controller: true
+
+  '#interrupt-cells':
+    const: 1
+    description:
+      The cell is the DMA-350 channel index, 0 through 7.
+
+  interrupts:
+    maxItems: 1
+    description:
+      Combined DMA-350 channel interrupt after the CRU gates.
+
   clocks:
     items:
       - description: I2S parent clock for sampling rates multiple of 8kHz.
@@ -75,18 +93,27 @@ required:
   - power-domains
   - resets
 
+dependentRequired:
+  interrupt-controller: [ interrupts ]
+
 additionalProperties: false
 
 examples:
   - |
-    audss_cru: clock-controller@7110000 {
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    clock-controller@7110000 {
         compatible = "cix,sky1-audss-cru";
         reg = <0x7110000 0x10000>;
         #clock-cells = <1>;
-        #reset-cells = <1>;
         clocks = <&scmi_clk 76>, <&scmi_clk 78>,
                  <&scmi_clk 70>, <&scmi_clk 71>;
         clock-names = "x8k", "x11k", "sys", "48m";
+        #interrupt-cells = <1>;
+        interrupt-controller;
+        interrupts = <GIC_SPI 230 IRQ_TYPE_LEVEL_HIGH 0>;
         power-domains = <&smc_devpd 0>;
+        #reset-cells = <1>;
         resets = <&s5_syscon 31>;
     };
-- 
2.54.0


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754792;
	b=Qt764FD1SgUaWgCV5GyKt6b7uTimAxRoCGJOho/dwr1XD4fdxcCAy8uSU0GkjPRBdLON
	 BxARx1ZkQqWr3m02jlKb1PZSAiuV3LguMfpvAmYx5e+361twBTTnrA5Pa3py5/yQ0UkUw
	 zz2ifdXRX3ozArJpp3wHwaVSsJr+XZgGixfFgF5is4jtH0sixDTj4JqShDXU/bh2bvf2U
	 uPcn7B4XF/SKywVy6bLUn9YqeUf4NxNrK3hYhGPeRtVGVRyKvdyL61l5QNDfwG7eFilfP
	 v2iSFrRh0P1otk0siAZtFQDvXSN0qZXibhofJ5QZp0bKPAKFBlBhC5lieM0tXGSL3VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754792;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=17hualXYgk5FPcX0pYEnoPHI+7gVzfK2Ht2z3Em2C2U=;
	b=J7xIJ5sBaYHVUf/rOdOm1lGG+HrPh+XliEN5eXW4QJd/weGU9CmaR1CcTL6JiRIq31DH
	 1GPBXJAM5en5CRjMiCsMTIPaVnW7lTOzyQiOo7H/cMVFzdkRVBQQ0zHpc3ysPocC3ZzxZ
	 Vd0bDqK9v9PJaRPgXyXa+gfAgJro+1RBI+dnmEyh1XoKM/Jib2VcEimrDbVHK+TwumFq/
	 H/aTUCTIgpqa+Nf+xYI7CvYdb8t4/kA45T9STFEqxZrPP4tId43JZrPjlr/YFhSRUJS65
	 AEcECHG3kAKhs+5bUfAgcYGf03zfKa9O31ve/7ZZ8b6eWJT9Yi1a6prBO/Yh06QdwPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGyB+Nnr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90696606A33E;
	Tue,  8 Dec 2026 18:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGyB+Nnr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796754792;
	b=qdqvNpWA+vMLWa/LFai7NwY2KAE5JI41aNrTADhLc5eWZ1ZzznD9Hohjgd2sFphkAH3z
	 f5ssrch+tXlRsRtTclPaD2JuWPe4mUj6k3PA2MwyTb70+4HerOKzKYGYpFjdaQAEJS0ex
	 IRn5gLV86Hm0IH+RgGaNzl3c2fEZHqxcv9KjzQrYTJE3I7jJGjJQb+bh2NRdrixtkRgOC
	 hHw7IhtLWExiSfUqVxRRtsEFuo64jT3l5BXsK+cmxEE52JzeEVaa3oiOkjC3VvPIPoQOl
	 X4sg3ZHGRUqSpIpyqx/VfE8zqgbBznPfEE7jaRsLI+ExMpEtweiZ3mu95MqRhPbq24w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796754792;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=17hualXYgk5FPcX0pYEnoPHI+7gVzfK2Ht2z3Em2C2U=;
	b=pU3ooLUAbzT8mS4bhfklOGBACvGPcOf5sPipUyH0RD6gbSIZaef7tcbsmzhskcGhJ9hf
	 vKFwxftkj5qxIZFTpkVIjoo/z2p0jOGkTOoWfVyLgnJcwtrBnSbOspuzJ9asvjzE38ufT
	 TeNOSO39QeJTKIBuoSN8992PQq6rpgQIj3l0d/lcALK0/ufigMNVaxQ74Ggs7rMG9zmLY
	 KsJ0LkAHXtSEPPU8nbCLiQMVe63GWc6qB5IPtnPpSTDnJVmdzKvRZG2v73x+5oE4P7ebn
	 LlFP2weppv4hCHASPcU0bTK0svItAaNjlsn3Ng2XGiEHiu17DvG8anOM8Uuh9GnqCxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6FEE91F00A04;
	Tue,  8 Dec 2026 18:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754792;
	bh=17hualXYgk5FPcX0pYEnoPHI+7gVzfK2Ht2z3Em2C2U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AGyB+NnrMtSYv2hJ6funfhNAQadmf7RDa9HOXFbuQ2AVTMvzRZSH3/iSboSPTbwu2
	 Z1zWOUJx+o/PcuNlkdxKwpDGWaJlthPxB0gpuaAeqZQiOwiRKSYLYM1JLdUQVKZq08
	 5lh8rfAK8vAKAwTaagOaIzrUIXjAmE7M8UwJQGxKNZA0zdtJKYHwD32GRgM/ILcUHy
	 0phPg1Nt6j9xYMwDxaBu0n+InkI2fAbr1vUHv27MAO5AJvJYWS+yM6dBtw4BnVrpCH
	 1yRFLVDxfYFHhxLjlaoj21Sxn5L2vg2Yqi6unYdwY7bykdMb5hz3zFnoo3PjpwVx98
	 qHXJ1+4mL74jA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB9115148D;
	Tue,  8 Dec 2026 18:33:10 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 21:33:10 +0300
Subject: [PATCH v7 2/6] dt-bindings: soc: Add Cortina Systems CS7542 global
 controls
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
Message-Id: <20261208-cs7542-syscon-v7-2-94bc3b586968@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
In-Reply-To: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <masneyb@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796754789; l=5532;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=MebfV+/Ah85dVDf7O6KTu8AAiXPU6/GsAQ4eDe8/S+Y=;
 b=PLtMWaKjAZEnTbWG3EEb4szqiD5tLNkDRKb3ReQIrqd3c+qE3YyVX2179+Gs9ihT42cTH7sgy
 id4RQY2CgSlBYK2C79A1D5rkIhXPNichL3FB0bzIREDj5/pAMEy/VfF
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the CS7542 syscon, its clock and pinctrl children and the
individual reset lines. The clock child exposes the three rates
selected by the boot straps.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/clock/cortina,cs7542-clock.yaml       | 32 +++++++++
 .../soc/cortina/cortina,cs7542-syscon.yaml         | 79 ++++++++++++++++++++++
 include/dt-bindings/clock/cortina,cs7542-clock.h   |  9 +++
 include/dt-bindings/reset/cortina,cs7542-reset.h   | 18 +++++
 4 files changed, 138 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/cortina,cs7542-clock.yaml b/Documentation/devicetree/bindings/clock/cortina,cs7542-clock.yaml
new file mode 100644
index 000000000000..49ac9ec7f7fe
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/cortina,cs7542-clock.yaml
@@ -0,0 +1,32 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/cortina,cs7542-clock.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 clocks
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The clock controller is part of the CS7542 global control block. It
+  provides the APB, CPU and AXI rates selected by the boot straps.
+  The output identifiers are defined in
+  dt-bindings/clock/cortina,cs7542-clock.h.
+
+properties:
+  $nodename:
+    const: clock-controller
+
+  compatible:
+    const: cortina,cs7542-clock
+
+  "#clock-cells":
+    const: 1
+
+required:
+  - compatible
+  - "#clock-cells"
+
+additionalProperties: false
diff --git a/Documentation/devicetree/bindings/soc/cortina/cortina,cs7542-syscon.yaml b/Documentation/devicetree/bindings/soc/cortina/cortina,cs7542-syscon.yaml
new file mode 100644
index 000000000000..427c0311974a
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/cortina/cortina,cs7542-syscon.yaml
@@ -0,0 +1,79 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/cortina/cortina,cs7542-syscon.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 global control block
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The global control block contains the boot strap status, GPIO/peripheral
+  mux registers, reset controls and the secondary CPU release register.
+  It also contains controller reset lines. Individual
+  reset lines control NI, FE, TM, scheduler, QM, NI XRAM and the entire DMA
+  block (LSO and SSP). The network engine consumer must acquire all seven
+  lines exclusively; it cannot run concurrently with a separate SSP DMA
+  user. The flash controller has a separate reset. SDRAM is excluded.
+  Reset specifiers are defined in dt-bindings/reset/cortina,cs7542-reset.h.
+  The pin controller uses the same register map through its parent syscon.
+
+properties:
+  compatible:
+    items:
+      - const: cortina,cs7542-syscon
+      - const: syscon
+      - const: simple-mfd
+
+  reg:
+    maxItems: 1
+
+  "#reset-cells":
+    const: 1
+
+  clock-controller:
+    type: object
+    $ref: /schemas/clock/cortina,cs7542-clock.yaml#
+
+  pinctrl:
+    type: object
+    $ref: /schemas/pinctrl/cortina,cs7542-pinctrl.yaml#
+
+required:
+  - compatible
+  - reg
+  - clock-controller
+  - "#reset-cells"
+  - pinctrl
+
+additionalProperties: false
+
+examples:
+  - |
+    syscon@f0000000 {
+        compatible = "cortina,cs7542-syscon", "syscon", "simple-mfd";
+        reg = <0xf0000000 0x100>;
+        #reset-cells = <1>;
+
+        clock-controller {
+            compatible = "cortina,cs7542-clock";
+            #clock-cells = <1>;
+        };
+
+        pinctrl {
+            compatible = "cortina,cs7542-pinctrl";
+
+            reset-pins {
+                function = "gpio";
+                pins = "gpio37";
+            };
+
+            aux-uarts-pins {
+                function = "uart";
+                pins = "gpio72", "gpio73", "gpio74", "gpio75",
+                       "gpio76", "gpio77";
+            };
+        };
+    };
diff --git a/include/dt-bindings/clock/cortina,cs7542-clock.h b/include/dt-bindings/clock/cortina,cs7542-clock.h
new file mode 100644
index 000000000000..34d54423892b
--- /dev/null
+++ b/include/dt-bindings/clock/cortina,cs7542-clock.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_CLOCK_CORTINA_CS7542_H
+#define _DT_BINDINGS_CLOCK_CORTINA_CS7542_H
+
+#define CS7542_CLK_APB	0
+#define CS7542_CLK_CPU	1
+#define CS7542_CLK_AXI	2
+
+#endif
diff --git a/include/dt-bindings/reset/cortina,cs7542-reset.h b/include/dt-bindings/reset/cortina,cs7542-reset.h
new file mode 100644
index 000000000000..e27cea906c33
--- /dev/null
+++ b/include/dt-bindings/reset/cortina,cs7542-reset.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_RESET_CORTINA_CS7542_H
+#define _DT_BINDINGS_RESET_CORTINA_CS7542_H
+
+#define CS7542_RESET_PCIE0	0
+#define CS7542_RESET_PCIE1	1
+#define CS7542_RESET_PCIE2	2
+
+#define CS7542_RESET_NI		3
+#define CS7542_RESET_FE		4
+#define CS7542_RESET_TM		5
+#define CS7542_RESET_SCH		6
+#define CS7542_RESET_QM		7
+#define CS7542_RESET_DMA		8
+#define CS7542_RESET_NI_XRAM	9
+#define CS7542_RESET_FLASH	10
+
+#endif

-- 
2.53.0



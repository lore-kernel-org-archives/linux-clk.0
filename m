Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795953691;
	b=EgTkq3b81kL2sn8FSIU4J1qVUo1FqzBTQZN4VaFGGsDQXIx3s+XNOvbeKcWQ/5qNXrDR
	 tUgKxpwpwGZGaD3EVc8hVmeW3l/g7Rt4hEN1RSPKJSxjTmKFelwBt7FaGA1PJJwnO+y6+
	 rckhUdmgOn/Mo6No7HMaIy/uRPcZqLbq2moXgFgCn665QYIVjDnyARRkXBwjIDhPAedLU
	 TBbt8fOeSD/gKKq094mmyTn8g5AOnVJDG0ICpEL66kk8GZ3dKuo9N6zDXvSPjbvPFf9wo
	 nI+7RMLUDWrZbupOJAfp5Plm1265P7I4qYPTWn7fAMFqJYNpTg5vwnViCBjEZP0FBPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953691;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UPRnK5aZnNV/IXpQ8zCMO3eLYZpub5HRN80yCcAodEw=;
	b=oPe70V0L3k3q9vHjhMuq8wQZdIFAVnTsKa6RzXGBxJi9DyvsRs8tqRZjaxhnGWgK/SXC
	 KCPAXnAFVQYPj3bRNjpHK8WOEtQhe32tJf7wtVSif4aKTA8rbv/YBjpx9LEET2+mDzxxr
	 mmSNgLUHEguK0ZFScsxuTzljcpMzNmfFLjmq1WG2zF/in95kesKbOSfudPghKku71eCAV
	 rlpIxsS+pF7C9cNEDM4UmvIzbnqEnBRHeI5540xVnoiKChnSnv3kSh8dHn/WLd7v8ZLsP
	 L9teTfuFlF6KMD4iKCF3Yt5mSY/Jg0EY63ynQlM2+eh1ZG/khPZ1ssc69cfc+Ru9ifg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbQyRYrw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59810606A6B0;
	Sun, 29 Nov 2026 12:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbQyRYrw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795953691;
	b=RFsKIvHJ1kcINe6d9CyxZ3zwPzhlorgTaJc9DtJjQSA+uC0hU2bQj3tKGAACJbP4quxv
	 +GFim2s+R5ryE7LOdXsJ1HDTgVMMjzTy/BXNmGFuhhbG6JjyjyOnHWMkMT+cd4zA0r2bN
	 TLbB2V9hnvtp2v423UEsZh6QoP+g6VI4UdobcpC+Nl6EODPxPbC8vudvj0wBgBzQq05qg
	 JeO0DN5Rpk4k23pvbkHzm2xxZGsYDnSqa7n4td01P/6IE0seD/9Q9nWG3EPV1FjCXG2UO
	 x/XPDACn8swpcTH0VOwZhPexd0FPlt0h/tjHSXVDd9cGMze4cZUVuES/H+DqPklLmcQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795953691;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UPRnK5aZnNV/IXpQ8zCMO3eLYZpub5HRN80yCcAodEw=;
	b=3gGhE+2CyQQP6TIZiHN4k2uzYj0sARnUo2/PLd+LOA9IkQ7jll6sEnRHXWWgRfwlK6N3
	 9xLXBd/aL5hL/t+WOcktZCvvS/wFOcehBbT9KGYIhZL0OaHyzATUa/sB5SAB8OgA7TJK2
	 +VdURVl2R29TBcKAasmfJ68yEdrZHtXuisDdNl+w9XrHdE8hd52h5AKlQY1Zcznx9eIQH
	 q5Z8h1LMJiG+27XlKAV6w9kfHUWC0CXyhrb/MwJESAkBv5b6G/6pSKGflRYpyuP84VHtW
	 8nJjcG8X1vA1r+KHdT6dPHWHr/6n70n0n7YHAQkTOPzf0lJSLcV3FXU9dAdOuXezevQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D39C61F00899;
	Sun, 29 Nov 2026 12:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795953690;
	bh=UPRnK5aZnNV/IXpQ8zCMO3eLYZpub5HRN80yCcAodEw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JbQyRYrwMGXgspY8mBiW/mU2WMSgcrnotzEsk+3rxxZZzHvNdf/hbTgFVeOrUQJ75
	 t3fI/73vXT2378RQQvlD6z/kA9GP6b8V44HTBeadIkZF5jwy/lqLBfw+dfMHA6VGun
	 wdMA9w9jDKvX7J2Y/NgM+vq3NYDuWbO8jrSgEe4oKt9b1+stPowF63+NWb9LTDuKvX
	 0Z+R7XPZXLWON6tnTe2SQruXTDrSeMJJyEbqQ6NUE0VDiJdcfl8/nEYQ55dgWmSraH
	 4YF+fHRxD8gM6zuEF1FdCweH7Xh2mNmqQt0+TCDRBd7A+AWmmyFhZrxYm4iZBWPf/k
	 nDRe45tUbpq1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 60B9B4E460;
	Sun, 29 Nov 2026 12:01:19 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 15:00:51 +0300
Subject: [PATCH v6 2/6] dt-bindings: soc: Add Cortina Systems CS7542 global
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
Message-Id: <20261129-cs7542-syscon-v6-2-553dc4c01460@gmail.com>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
In-Reply-To: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795953678; l=4494;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=4Ryj6Un3/cogk5m+ZW5eXt02uPGP0dzpCRrcLvfpALo=;
 b=Ova1UIjb8EFx7AccNdtxgDk7NMmSBMMob2Jekjb75+Ky4aH1gWqtlI6FsFxyq0ynV4pd3RyyQ
 1BmY2fIdathDABFdTMSpmUyd2B5DKKXK1GwyAHp7UJJCAjolr29ANzb
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the syscon containing the CS7542 boot straps, clocks, resets
and pin multiplexer, including a complete example of its child node.
Define the clock gates and individual reset lines used by consumers.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../soc/cortina/cortina,cs7542-syscon.yaml         | 76 ++++++++++++++++++++++
 include/dt-bindings/clock/cortina,cs7542-clock.h   | 13 ++++
 include/dt-bindings/reset/cortina,cs7542-reset.h   | 18 +++++
 3 files changed, 107 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/cortina/cortina,cs7542-syscon.yaml b/Documentation/devicetree/bindings/soc/cortina/cortina,cs7542-syscon.yaml
new file mode 100644
index 000000000..633ded44d
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/cortina/cortina,cs7542-syscon.yaml
@@ -0,0 +1,76 @@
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
+  It provides the APB, CPU and AXI clock rates selected by the boot straps,
+  and the three PCIe clock gates and controller reset lines. Individual
+  reset lines control NI, FE, TM, scheduler, QM, NI XRAM and the entire DMA
+  block (LSO and SSP). The network engine consumer must acquire all seven
+  lines exclusively; it cannot run concurrently with a separate SSP DMA
+  user. The flash controller has a separate reset. SDRAM is excluded.
+  Clock specifiers are defined in dt-bindings/clock/cortina,cs7542-clock.h;
+  reset specifiers are defined in dt-bindings/reset/cortina,cs7542-reset.h.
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
+  "#clock-cells":
+    const: 1
+
+  "#reset-cells":
+    const: 1
+
+  pinctrl:
+    type: object
+    $ref: /schemas/pinctrl/cortina,cs7542-pinctrl.yaml#
+
+required:
+  - compatible
+  - reg
+  - "#clock-cells"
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
+        #clock-cells = <1>;
+        #reset-cells = <1>;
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
index 000000000..c68c6ba20
--- /dev/null
+++ b/include/dt-bindings/clock/cortina,cs7542-clock.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_CLOCK_CORTINA_CS7542_H
+#define _DT_BINDINGS_CLOCK_CORTINA_CS7542_H
+
+#define CS7542_CLK_APB	0
+#define CS7542_CLK_CPU	1
+#define CS7542_CLK_AXI	2
+
+#define CS7542_CLK_PCIE0	3
+#define CS7542_CLK_PCIE1	4
+#define CS7542_CLK_PCIE2	5
+
+#endif
diff --git a/include/dt-bindings/reset/cortina,cs7542-reset.h b/include/dt-bindings/reset/cortina,cs7542-reset.h
new file mode 100644
index 000000000..e27cea906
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



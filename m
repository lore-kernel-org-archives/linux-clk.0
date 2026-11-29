Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795953683;
	b=3qyDLoLEIZce1HUKshhmu0hvXPtfDLr0cG5EAiQaaaWCQVDELFVPvEwcbmCr21Fi1WkC
	 eR7RbSlwxY6/fn/pe1VFwXQk2SjkHT9T71hE31x9cczbjfwXMEp4Do2UuKxhiuanV4Tx+
	 uO2jmKPXxYFtY9MO8K1QMH7hnT8XkoMZ2Bqph4FSHQw2Cz3kRwUJBMomAvPxHvg9+tHgv
	 mn9hjQiwDN3SQ2UyNCv84MiYzQtKaEGSBs4E+y3cU+OO2EZF2OpPSzvXbyddsb63yUVTl
	 9ng1BcZ7YsF4aAGC1pp/tNM3mmPzr+JyuS6ByWt5XNgfyzF9MZ+vcldawFLv0pKkjxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953683;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HmMbfuR8qZWXedkWYy1Xowkem0CWmaZ0iAND1W1coJ4=;
	b=iqjvt0sy8BkrHG2GP7uiqwoQ6c3qdQsI16FUj1V6oJQ7Oz0BT2+yLsFQT6dtq/JmjXDk
	 N6cEXJ/ULToMrL2ORKCMbd0YyTovNtR0TWymj7xUbUwPu6lZ6OZEX99xlAoUU+d3hjfbg
	 b1PpRhUncTeiDdhv0xqNC5ONt2JjaE+OpCIhw1v1WcEOM3FkHMwvEF1+aZE8N9nzNoebq
	 2UEDxturgnUaAcBK8zsQF1lLCLhvtJGYj6DNspkr4cq7GVe0kTiFGLaF6OnVENf7UMTE1
	 5cmPxKGgmZKkfOhQn5pJpafm4GGlSSi5CmQACx77BHdWJK3fAUzj+4BPGAC9/GVJSww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dv5rtR8y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94D7606A331;
	Sun, 29 Nov 2026 12:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dv5rtR8y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795953682;
	b=eAeapwHHxNdJSdlaes+G539wS6Far4VB7YoqIJwZcIk2Ym8NZqxjShnU2yNgxitc3Izt
	 bh2pS4sFPFNN8Fvq8fwGP4wPYD+Y9sTbxTqNn0292T2X1LQELGvVIzv6kiNf3AoNNTSum
	 zdJGF50DdDIRXriXI7PUPJTq5WakT6BeMpXeUl44mO2tXKzQeb+ZSDms+4r9aPKCfKB13
	 Kv1itKu1+tIH+x9EVdtrhcPQRC9bdl2JhcR9XSPoss3fTYdYX63Vk9lEGLxo59CmEyVV2
	 xVwPUWNf7nTtgKtj5TnqV81BrO0HhPqfMpT/U5oRZQBfdzDMUVwKJ3aYnK9pCrxv22g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795953682;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HmMbfuR8qZWXedkWYy1Xowkem0CWmaZ0iAND1W1coJ4=;
	b=pd5aNn/JnMYGZwavQj+OK/wggI+j1e23WdI+sQf+NHfYn9aP67UHBuHWZQwwLUrxh1P5
	 B/aelO3vhd/BAdJVkDjMhJ8hD31g3r5WTKOFCeg7tOmTZKYaxnVRRbbxjG2015p8C+h6B
	 urj4/h+VDSAER0sxDyk8ln7IUA4u27SGOgXkZTeyqT3+kiz0xKg6Nrq/3nx9L3lr4YV/A
	 7O8Smca/fB9heWEABcrJK/qqIzJT2dt0q6n2qlox5pf1vQBOOyVpzgYe3q1LTvSE7NSyG
	 B17ZAn9bp6aJCabzwuwEgM1xaRnxRr5SOGxw/QZvvwCUWUx4B9B1u0MJuXdcbq0BK9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B5F541F00897;
	Sun, 29 Nov 2026 12:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795953682;
	bh=HmMbfuR8qZWXedkWYy1Xowkem0CWmaZ0iAND1W1coJ4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Dv5rtR8y+7JWzjMbR8WtBhcYea5zjGEy8SYPT+jXzBBybXNhjMzAph9648cfq4FOQ
	 J0J4CvNwnPTaFwzIzGe0DrqXVvW6jAsctSMWnUt80D64LgWIUldZm/s2DEHL8C3b79
	 sqwyicVLTOq7SRfoAxN2ndOiXFW2zKd1cXZj9TzLgpjfHywAm3obB0vrz0Uz5ajfPF
	 CiaHhKm0fVAde3nocbbTVV8FDnHGfVPrsfsCohsjmoq6jN/2pkBxlKo9MJkbtSE0JV
	 YT+/XBfQsJoSS2hV4RNWhDwJpJ3na3EKO6eYA28XYtBHgoPX79PnSfbiPrJ6d2Jnia
	 krVJfrjeNXByQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F70C4E450;
	Sun, 29 Nov 2026 12:01:19 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 15:00:50 +0300
Subject: [PATCH v6 1/6] dt-bindings: pinctrl: Add Cortina Systems CS7542
 pin mux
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
Message-Id: <20261129-cs7542-syscon-v6-1-553dc4c01460@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795953678; l=2245;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=olOwi3ogD3VBFxnp/upjChNi7umBmGpeu3uliBmjPVw=;
 b=oHDMQmhXd9thOkdAYXqexPSsd6IfUPQDx9mfhIhozrVWG7PJdSSz/a8B8bbqARZ2TSL5tSLcc
 uO95wctkS67CEyw2EYneQHGM7sfxewuKcxQi4YbKZi42sn+OVripiQU
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the GPIO and UART mux functions of the pin controller inside
the CS7542 global register block. The parent binding provides the
complete example.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/pinctrl/cortina,cs7542-pinctrl.yaml   | 61 ++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/cortina,cs7542-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/cortina,cs7542-pinctrl.yaml
new file mode 100644
index 000000000..90bf0ce6b
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/cortina,cs7542-pinctrl.yaml
@@ -0,0 +1,61 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/cortina,cs7542-pinctrl.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 pin multiplexer
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The pin multiplexer is a child of the CS7542 global control syscon.
+  Five 32-bit registers select GPIO mode when a pin's bit is set, or the
+  peripheral signal when it is clear. Pin numbers match the five GPIO
+  banks, from gpio0 to gpio159. Initially only GPIO mode and the UART
+  signals on gpio72 through gpio77 are supported. Other peripheral
+  routes and electrical configuration are not described here.
+
+allOf:
+  - $ref: pinctrl.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-pinctrl
+
+patternProperties:
+  '-pins$':
+    type: object
+    $ref: pinmux-node.yaml#
+    additionalProperties: false
+
+    properties:
+      function:
+        enum: [gpio, uart]
+
+      pins:
+        items:
+          pattern: '^gpio([0-9]|[1-9][0-9]|1[0-5][0-9])$'
+        minItems: 1
+        maxItems: 160
+
+    required:
+      - function
+      - pins
+
+    allOf:
+      - if:
+          properties:
+            function:
+              const: uart
+        then:
+          properties:
+            pins:
+              items:
+                enum: [gpio72, gpio73, gpio74, gpio75, gpio76, gpio77]
+
+required:
+  - compatible
+
+additionalProperties: false

-- 
2.53.0



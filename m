Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754792;
	b=YLzEoCl6FC4C7Gl31AdZQIluiK0/zcRhD7/9vzN++xQM5PzNmkJsVQyu2ULhMw7dZUuN
	 Hm8YyxoNHHpjI6yEGRIOzL8vUi85f33o+mx5fijX85RzY+cvVKNUXeTFYMVse77OnmKwx
	 qyd2Jtz9MzmXd3w6kyQhmV5di7e9HAVKOT4I2NhYaV+vmKTr9XyNCg/iZH1fAPsTIDhd5
	 DVm0z4Saxr5f4z3Eij1xY9Anzs2xIR7XVRkSVmfDG0JnoXh6xTCNOdsoPpCO5f8ZxzQ9Z
	 R+s0K2NgPoDqXOBzYxKvpajFyIT6IhweHiNpD64SMrSjEWbkcrwRQoPK8PyowPL3xzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754792;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=05RuNKuQnRXJBc6m4Dq4scnVxcyKZMewcz3xwUU0sWM=;
	b=DwPtw9e8IJkvD8W2LasRQdGYqs20wexNtA/UNaLHPCSpK6jbzUKV7nF0NuFUR3aPulzv
	 vSlO81yhsyZXqg8dHvDjps+Pya4rj5bEJD4fUw07AbHDESAPFckFgVU8yMPF4dLj3h/3z
	 Ap5Z+0rrLp/tbHzwXMOCkVBAUti+b8MAKdj8JVul1nwPHD4WC4BBL5ybhi9ogl8TKfWk9
	 eq8Krn3YXucHPMB7DxajKMjyXeKqDBhM5+twNbU6Jrdftw2NNJWCZe50oFjKgmsUOkLpW
	 ce+6FHgwqMdHvQECGmPZs3QyNx29WV+QZs7br6JRXeSaFPHnkrxHkOCmRvLeykCPFoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHcrxOkP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A548606A335;
	Tue,  8 Dec 2026 18:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHcrxOkP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796754791;
	b=oNaGE/nPBgG/+HZSbfhNGFTS2PotbwW7vwQhrlMMhQWDbCGYy6nC8oeAuB8LUW37HzjL
	 OR5FqjaaL0ELe7u068EVd585FFKzYpsCYnDUdI97kiDppT9rWmo+Ud61O/Va9pFowdtZX
	 Wc1nVKTywiBbwiCmakW4MCgYdMb6gJvNwvR6o60t6NVCjzYic0kk2JE4eTsURMMYeacg3
	 SjZRG9iHzZcGe/J5C3/2nslZVQq7/J1mJWOUTczHGK4rG+ckAueQM/MF5W/zMeKtchVHq
	 3XTl56Y5B1Ov5OwzcsjRmBbHUhN7dIzCEtYkuXrRQi3Qr57dTscmZuNuzfpUpwmd5CA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796754791;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=05RuNKuQnRXJBc6m4Dq4scnVxcyKZMewcz3xwUU0sWM=;
	b=X2fpTvZU5fAPNIldhyKFlh/7UL8pE7D1ENCTvwCkTqsfZSnax8AEtRcYI/Tn25uxkALg
	 cNx0S2tHR26rdxhhMGpEaNypEVS0nP/CKVR5Bpg+fKxg994bvDkG6zo+Cv2ek9IZnZ71x
	 vQVVqVx7S5Er+ljyfGdLU2XTIwLA7TLH007aG97iLzX2HYaX2Ob8VjgVjSEDxtLcwcReA
	 LuzCDKFw2jMd57wweW4e20+sM1t2jSCyXN3zhxw6vH9Gniq5PjqBnizc5tukat41CC0Dj
	 7TRE4Sqg1C9U3dMc18OdNnkqqVWuXhN9iOrgY8fEVe/P5DxkX7V5MYFy9BrZW2mSn/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 438DA1F00936;
	Tue,  8 Dec 2026 18:33:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754791;
	bh=05RuNKuQnRXJBc6m4Dq4scnVxcyKZMewcz3xwUU0sWM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EHcrxOkPGdWkRJgureuLm8Fa6TymBYOEvR0fkjUuI7hzZI3ZPgo6TQcGLb8N+U7Um
	 Qm/htEbj9c1nmqlsMpzNdl04TkUNW/J7E/kvPHJnJG1f/hJ+GE/JoPAiiSJQLDHh4n
	 BvU463+X676FYl0wi3qVsFSSeACbJfz3kd5gZM9sSSbk9ezjkUT3lIKebOTT1vY2aG
	 sonBDOR9OoBP9qFbRCKTwSkUuv8KFdvN4QBnbuV4kH/oW+L4RTkwe+LSli38BrUzvV
	 wRmP1f/6Km80F63v8U7mQRaB/BhjI0SDYp8ye5aVv10P5JK5R2OzLVj+nEAd5hSKr+
	 0UTLJ7/xTQqbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE9C85147D;
	Tue,  8 Dec 2026 18:33:10 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 21:33:09 +0300
Subject: [PATCH v7 1/6] dt-bindings: pinctrl: Add Cortina Systems CS7542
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
Message-Id: <20261208-cs7542-syscon-v7-1-94bc3b586968@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796754789; l=2301;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=5SYIFdd2pLHiLQmK7WtaD5MGkXFfa90Eg9aOA7txA+o=;
 b=3rWNYqaS3Z6nIe3EWZ/h2Y0G0j86RnGKsZc5pX3GNPqyx/6cB7SDleOvBpQwthfkB+kx/WPlj
 Ltx6AXcrYaQCugC5XMThowDm/n9d7k++YGGPhgLZOQaO0qT2rmJcmoH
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

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/pinctrl/cortina,cs7542-pinctrl.yaml   | 61 ++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/cortina,cs7542-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/cortina,cs7542-pinctrl.yaml
new file mode 100644
index 000000000000..90bf0ce6bc1d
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



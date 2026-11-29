Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795955553;
	b=DKNFe7jZkyEs6tpUFGX2VE+gpRw+o87bnD9xiUYJkTi16FWvIYn9HHVC2egDY/HOPHzd
	 1osir+LBYXyaEiEIRZ5dCnTuVfqgHHZYGGmDTVk/UYq8emLccYsLW8y1QPVR8GEh5eHrP
	 GxI+8X59+Qq82kHomqI4sJ871PllpdmJYoEOboER/B1Vhl8q6chYKKcsF180h4DADSZcw
	 6xmiAm/Bc7HK1fuhSslIsH2tfdau+f6ANedfhU8i+gUAy+3LMzvMXfGMw0Yt9vXgwSlI+
	 /ugVGT0cW5MY8hJ7hHIvc/4xHTE21e94XN0dFFyO62lW5C9DIyCSTX8PaNTcii6UPyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955553;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lrN8DqqvBRd6Owp6OOejlxUQjUQ4cevcWjv/zSRs8AA=;
	b=sV6lXhq/Hm6WgxkXU9G2U3eXsq99/mmZvoCQZFjcFHc5TUnqgjWi/49yfUDDInpYaFrR
	 tlA829VzJNVzv+scUtzjjJ8ob97LgsBBGa4fRmU4LoWdR5K2Wk8ORAzirSjhdloRG9Mpx
	 uCtq6+D92CcjjUDvgM1VYFXS8O82sqZs5pqrzSeOBNzago/yCEKpmlAaRaekmTOoEhT5x
	 NJbVegLy9Pz4NLlL74TSpj5YlH9Hp0R2GK1vgadTmIQnioNA6jrEO2gsrWUOzZwYbLuzp
	 AFZzbD9z/t9IWj7WrHlnSSvbjJieAtOHXUhAVcR9R/2c3fDBWS2Bk9rjzinpd87vCcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLii5zJq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449F2606A31C;
	Sun, 29 Nov 2026 12:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLii5zJq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795955552;
	b=QPBRnqllIgdix0sLm0xtcd8P+182ZFsO/j/b3cBz1cWSsKjQLvk7RYbY3295TAfjv3eT
	 R8AWvLw9RfTb8bQh40reIhu9iPl05XfRsRKSMjZzf0+DB79RnPG0oiH+ANOj796zVXmgE
	 dEPzZLtvV64ka/lRELs/Pnt40I+Uoh6YNftwCf5cbMCsoemq8T0tXOa5UZhxncpmXBQ85
	 gpnMag7ZEMYidz4DQXHGFVK0NttF8aUR1yiVf5JXD1K8fhb2G8DcXXhI8C/xW6g6uP/6Q
	 yEl2l8E5PRdgmPvDrLTjySNFhZ3c8EicXeWGJLyKql84BlzIa38JI7JMytfJ4e4ukeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795955552;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lrN8DqqvBRd6Owp6OOejlxUQjUQ4cevcWjv/zSRs8AA=;
	b=TY9QQEUV0eEoKAY42c97rLx5Oepn96S6MBXuzRd4Y9YhWA8dGhBmB9fjfA4JepbIRIrd
	 Q9LJAInf2bgPP8yiM98a8f1GiULdJ6rPtlTCcRdzQ4meiLX21pvPiaBgSi4L3uJTkdDNZ
	 kNGo0y4V0aCYUAh+xX4vX9vnugjTF2BIwSedih0dFsPcD+ZOlgXayIO4rd+Di14mIaAfv
	 MCFz5LnZQqMBa6zicpH/e/XX5rNuqcNaNKNwzbqfJTZbd0bwSc4nZ88P43bjukC5aFOIo
	 uWdSLTMNn10NgDmaYiRwYmHrpyOG9HuWEOIF1aKbzZlhF6P/yztVydu2QoSCegeXbPA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EBA5E1F00896;
	Sun, 29 Nov 2026 12:32:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795955552;
	bh=lrN8DqqvBRd6Owp6OOejlxUQjUQ4cevcWjv/zSRs8AA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NLii5zJq9Hcfa+RWAA3pVR52sfpO0ELn6Rnm4f8XhM7HNzmZk2/4d0Nw35C7azzE0
	 GqvGkc+nvs0xpcPVgke+eEA01gr5fdYnUy4qdgOmqWHB6PqmM3/6JWtcN7Xy8pZcPq
	 0aGWbZY3q2Z27dfjeKkbRKwMJcEy3YK6Qzof12GUugJW//UAiHOwkOcGfIGzq5vph2
	 NlNBkqVe2beW/QyDisbMdcuTNqa2Rp63QkUFrk8bn1BQ/yiQNaOOi/QW58MSsrt2Vn
	 IqVtC9axiZj3uoOkJpIiFkwBm2Y80BUNN1gBl0a72AXXhJItOUDOw4Crx4mwla35qN
	 T/K0SkB+sBSqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 74F074E484;
	Sun, 29 Nov 2026 12:32:29 +0000 (UTC)
From: Cody Kang via B4 Relay <devnull+codykang.hk.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 20:32:13 +0800
Subject: [PATCH v4 01/16] dt-bindings: display: spacemit: add K3 Saturn DPU
 controller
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-k3-display-v4-1-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
In-Reply-To: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Yao Zi <me@ziyao.cc>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Guodong Xu <docular.xu@gmail.com>, Icenowy Zheng <uwu@icenowy.me>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Sarah Emery <sarah.emery@canonical.com>, 
 Ze Huang <ze.huang@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>
Cc: Cody Kang <codykang@vsit.ai>, James Morris <jmorris@namei.org>, 
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org, 
 devicetree@vger.kernel.org, spacemit@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
 linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795955545; l=4722;
 i=codykang.hk@gmail.com; s=codykang; h=from:subject:message-id;
 bh=iDyzP7Xp1bIUBkwTuRQD9LguE28BhxSjb+6D8ApgCKM=;
 b=1M0qSwrc0P6Vd8JhUN+hWrddBjT5hCrevZ7oS/PwkyVmKOamVoFrI1dO1Zu5Tc7oOsFC9kRxK
 6z3ZaBaOEB3A5XgdO6gmYBwvjAty3dJBOoiKUtULRADWX9jN7Qnqv54
X-Developer-Key: i=codykang.hk@gmail.com; a=ed25519;
 pk=Osn6/cs9Su/mHHw4P19cmVc3v2FMQfiWahjsN0vEkuk=
X-Endpoint-Received: by B4 Relay for codykang.hk@gmail.com/codykang with
 auth_id=895
X-Original-From: Cody Kang <codykang.hk@gmail.com>
Reply-To: codykang.hk@gmail.com

From: Cody Kang <codykang@vsit.ai>

Document the Saturn display processing unit found on the SpacemiT K3 SoC.
The K3 instantiates two of them, one per display path. They share a
compatible: an instance differs only in which register window, interrupt,
clock and reset lines it takes.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Cody Kang <codykang@vsit.ai>

---
v4:
- no change
v3:
- no change
v2:
- add Reviewed-by: Rob Herring (Arm)
---
 .../display/spacemit/spacemit,k3-saturn-dpu.yaml   | 132 +++++++++++++++++++++
 1 file changed, 132 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/spacemit/spacemit,k3-saturn-dpu.yaml b/Documentation/devicetree/bindings/display/spacemit/spacemit,k3-saturn-dpu.yaml
new file mode 100644
index 0000000000000..97ea9da4b68e4
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/spacemit/spacemit,k3-saturn-dpu.yaml
@@ -0,0 +1,132 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/spacemit/spacemit,k3-saturn-dpu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SpacemiT K3 Saturn Display Processing Unit
+
+maintainers:
+  - Cody Kang <codykang.hk@gmail.com>
+
+description:
+  The Saturn DPU is the display processing unit of the SpacemiT K3 SoC. It
+  composes the display planes and drives the timing for one display path. Its
+  output goes to a DisplayPort or embedded DisplayPort controller. The K3 has
+  two instances.
+
+properties:
+  compatible:
+    const: spacemit,k3-saturn-dpu
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: Online (live display) compose path.
+      - description: Offline (writeback) compose path.
+
+  interrupt-names:
+    items:
+      - const: online
+      - const: offline
+
+  clocks:
+    items:
+      - description: Pixel clock.
+      - description: Memory clock for the compose pipeline.
+      - description: AXI bus clock.
+      - description: DSI escape clock.
+      - description: DSC clock.
+
+  clock-names:
+    items:
+      - const: pxclk
+      - const: mclk
+      - const: aclk
+      - const: escclk
+      - const: dscclk
+
+  resets:
+    items:
+      - description: Memory clock domain.
+      - description: LCD domain, shared with the downstream controller.
+      - description: DSI escape clock domain.
+      - description: AXI clock domain.
+      - description: DSC domain.
+
+  reset-names:
+    items:
+      - const: mclk
+      - const: lcd
+      - const: esc
+      - const: aclk
+      - const: dsc
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video output to the DisplayPort or eDP controller.
+
+    required:
+      - port@0
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/spacemit,k3-clocks.h>
+    #include <dt-bindings/reset/spacemit,k3-resets.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        dpu@c0340000 {
+            compatible = "spacemit,k3-saturn-dpu";
+            reg = <0x0 0xc0340000 0x0 0x54000>;
+            interrupts = <90 IRQ_TYPE_LEVEL_HIGH>,
+                         <89 IRQ_TYPE_LEVEL_HIGH>;
+            interrupt-names = "online", "offline";
+            clocks = <&syscon_apmu CLK_APMU_LCD_PXCLK>,
+                     <&syscon_apmu CLK_APMU_LCD_MCLK>,
+                     <&syscon_apmu CLK_APMU_DPU_ACLK>,
+                     <&syscon_apmu CLK_APMU_DSI_ESC>,
+                     <&syscon_apmu CLK_APMU_LCD_DSC>;
+            clock-names = "pxclk", "mclk", "aclk", "escclk", "dscclk";
+            resets = <&syscon_apmu RESET_APMU_LCD_MCLK>,
+                     <&syscon_apmu RESET_APMU_LCD>,
+                     <&syscon_apmu RESET_APMU_DSI_ESC>,
+                     <&syscon_apmu RESET_APMU_DPU_ACLK>,
+                     <&syscon_apmu RESET_APMU_LCD_DSCCLK>;
+            reset-names = "mclk", "lcd", "esc", "aclk", "dsc";
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+                    endpoint {
+                        remote-endpoint = <&edp0_in>;
+                    };
+                };
+            };
+        };
+    };

-- 
2.43.0



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795955563;
	b=ZktzFAOch7diBWgX7r7HEatnBpdLfuVr8JMhk2kwN8unzjyj4rQZyf8OpVE69EX71nH4
	 wQiOFEBJLvumLWp4WTmZmRU0JHOLjeshnea0Tg5PcwfYT1j45tysbmAFVxUiC0GO4SEX4
	 09uJvrj36s/u84vFhsFZh4fB1b4EEjs3YFDSevWpNYftJV3MvX5wpAZsSaj6wXXkKCvtC
	 y18flg2QPfZMnnRDEvlpJM3QfqkdX+jdI3iTbeLYwyaZqubNDEQmOwmG2CT/QoCsoUN6c
	 M9nH8nXsfZFb9IizgxNdo8j54X2ArncncplGrM/OtSDpo2/lGsisxALFmyS1/IOVx2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955563;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=rxPcNrgUaP2svkslKi8nDiUQQse9baF6Bpl+j1hnWts=;
	b=l8tY6LNSneiLOndcyaGEC0iM2X8DQFKvZhCNUfwPzGY6O48sZMXbG3zjc9asiNSwBnR1
	 Co1F7d6JTuXyiUNQBgRw6e7w5qXmkFO0wOlZgnZiiJ3zpoSajcQiubDV/ofauKYiD1boO
	 TmEYzfyyXe8kJAkT4vhbMVzSE4vBrcc6vMuVdpubz3HzByAGM45SpWVeHTMTGgcQdRrOd
	 ryE3iFWOi8MQdhSwqFWtoNsg5rVSZ6OnF4VGjQiFJ2XZeUFF5szRGars7rRbrIDSKqIil
	 sw44jW6AUWhF+KLXQT1/KSGpHOyPSt5CtrG+khzJz/YOII+6poQARbZmGRpaCz5GPRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipiRyfRa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA38F606A325;
	Sun, 29 Nov 2026 12:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipiRyfRa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795955563;
	b=WNyFGgupgzBk4W9a3aCj7WIOZVHJrnCGzxjg2UaHbhmcPo6d4/kZT3IzOGbD3T943wS8
	 Iwk72PtpLoqtA7ApIsa3uLv1yNUpW7HlEyZ1Yglc+IB7YkZaKL0aMvgS0SuyhD0yrqiaT
	 gRgH7soE4G8my8EkKPUUpfPSBNa648PHp8gXR3I6lzZMSSsNcZLoddW12fEbmhi0fVaH3
	 Uoh0QhY1PRK+EMgN1hh7eCRJqnDmudsG0J4JygwbpWvlBiujioOegJrcKFlEsY8cEhJ0f
	 kGk9JIDoHx8mvU2noazs2nNh8EroqRm9U44uU1+lq5I+mwM2SL0qCeuZagQvGqGYp0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795955563;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rxPcNrgUaP2svkslKi8nDiUQQse9baF6Bpl+j1hnWts=;
	b=RzW6vdnp6CBhk/3Jf7LHAl3vGOUsBR/2n1d6fA2BtWJyfhXVUKw0J8N6W/vvQrHz82Ty
	 ykuebfzjWp9ozfNDA/zZa4lRzVaE3Xj+JZ7eDYNg/ipOUhIr29Z3jJUHpyUq9WTRZv3jp
	 IkmORYolj/e37+R956W4LW7q4JimSjCFO+NQxX/w9hylI6eHtochfRcxJvpXXNcC9yXL1
	 0CG7Bn+WzPnh/FzkIFCOtDVquCoP2pPAakVnLi1FvAOiNpPzdS4iOsQLJUWswPIndwCgO
	 fS7EUhDUA1vbuAVY1vNsbAfDlf18BTx3xCow0sJOncs+TaCHsyO0dHnXy1N52QbfsjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 62F881F0089A;
	Sun, 29 Nov 2026 12:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795955563;
	bh=rxPcNrgUaP2svkslKi8nDiUQQse9baF6Bpl+j1hnWts=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ipiRyfRaZLqx+hMX4jxjn/j4bwBR47CHXkNbsDZ0Z2kl+z5Q3T22aJ7MPrvAuAgRP
	 nQa1rESmHZEfvwwphgm8BO3glGH9Pii/TzhnFhRMsDG/pMXVDzy+9alj6I8nJvRklC
	 9vAkmaduY7NCtbWSguznWc8SPW5KNYzmbjyzL+iUiwOS1ebbO9kxKiJrMw2Lj0S31q
	 NnLaB/CoUIfv0gQx0awkq5H+HCP0MiJNw+sEfr0f+ei19MLQDzyfRvfb1X2AihAgXb
	 xqy8Uzbynd94EUFGtbLm+LGipdLvCzsUjKdmx9QLymE2+VMySkteFF8NaG+Ltscl0i
	 m4mpFzpHuxuXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DEA8E4E491;
	Sun, 29 Nov 2026 12:32:29 +0000 (UTC)
From: Cody Kang via B4 Relay <devnull+codykang.hk.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 20:32:16 +0800
Subject: [PATCH v4 04/16] dt-bindings: soc: spacemit: allow eDP/DP PHY PLL
 pixel clocks on K3 APMU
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
Message-Id: <20261129-k3-display-v4-4-ce6cf7988202@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795955545; l=2019;
 i=codykang.hk@gmail.com; s=codykang; h=from:subject:message-id;
 bh=XYc2cyfV9FPAfCOeym1AExKf0pEA0s7urmM332I4YOo=;
 b=41tjsYQlfZq4uCFme5yFlRsXriRAYmPMrCb6OPX+PlyukDEQ/DpuGWmjpm3x1cp1Vh5xLE07z
 brR+6ob6I2tCxkXikXpEC46JUB57eR359M5V9GbQIrWaI7S8RR7nwSL
X-Developer-Key: i=codykang.hk@gmail.com; a=ed25519;
 pk=Osn6/cs9Su/mHHw4P19cmVc3v2FMQfiWahjsN0vEkuk=
X-Endpoint-Received: by B4 Relay for codykang.hk@gmail.com/codykang with
 auth_id=895
X-Original-From: Cody Kang <codykang.hk@gmail.com>
Reply-To: codykang.hk@gmail.com

From: Cody Kang <codykang@vsit.ai>

The APMU's eDP pixel-clock muxes select the DP PHY PLLs as parents, so the
K3 syscon takes two clock inputs the other variants do not have.

Gate them behind the K3 compatible instead of widening the shared clock
list, so a non-K3 syscon cannot silently accept clocks it has no mux for.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Cody Kang <codykang@vsit.ai>

---
v4:
- no change
v3:
- add Reviewed-by: Rob Herring (Arm)
v2:
- drop the redundant minItems: 4; four is already the minimum
  (Rob Herring)
---
 .../bindings/soc/spacemit/spacemit,k1-syscon.yaml   | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/soc/spacemit/spacemit,k1-syscon.yaml b/Documentation/devicetree/bindings/soc/spacemit/spacemit,k1-syscon.yaml
index d3a7c93c3c54f..a6ef456fe14be 100644
--- a/Documentation/devicetree/bindings/soc/spacemit/spacemit,k1-syscon.yaml
+++ b/Documentation/devicetree/bindings/soc/spacemit/spacemit,k1-syscon.yaml
@@ -31,14 +31,18 @@ properties:
     maxItems: 1
 
   clocks:
-    maxItems: 4
+    minItems: 4
+    maxItems: 6
 
   clock-names:
+    minItems: 4
     items:
       - const: osc
       - const: vctcxo_1m
       - const: vctcxo_3m
       - const: vctcxo_24m
+      - const: edp0_pll_pxclk
+      - const: edp1_pll_pxclk
 
   "#clock-cells":
     const: 1
@@ -95,6 +99,21 @@ allOf:
         - clocks
         - clock-names
         - "#clock-cells"
+  # Only the K3 APMU exposes the two eDP/DP PHY PLL pixel clocks as extra
+  # inputs (parents of its eDP pixel-clock muxes); every other variant has
+  # the four base oscillator inputs only.
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: spacemit,k3-syscon-apmu
+    then:
+      properties:
+        clocks:
+          maxItems: 4
+        clock-names:
+          maxItems: 4
 
 additionalProperties: false
 

-- 
2.43.0



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796094861;
	b=3Um3ztbyb7Zjb4Qgve0Rz5SQvCx2jUsPvKeWljj5PZSvWm8kr5zwDlL6bUqrPlJ+SUBj
	 PZMwFfCZJoaueOmztoPp2I883l2Y0MqZe3S74oyT1YG6BTwEylonaUwi8xf8xXHfz5p2u
	 Enb057LS6OkKpbkVZuqDFIYLeGDFMUNgdM2mPvcEoYuhceoap856MI41aULzIgpYBJQ4A
	 8Wq6MTJp/OfiVur5peuEvHaQ71fIfEaOw+jErFmbmWq6opW/QNhHkBPwbUo9wyAVVawRY
	 2kI/YItipf5/5V7JzSN69VXbNtBmRUwxkB8ozCFxcIVcp54yBzgfTpa3xuMZYn1HY+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094861;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e/uXeYSaxcOUT1FJ4OAWhkaf6Daua7GQxEZtnEpy6UM=;
	b=wv0ELrtEy7oxqvZt62xzWQ7YZAU3liRGmVw3Rw0vizKoPp4xybFyDsGR2szymcnUmNzA
	 W91kc25pW0L8rMDt8pyo2FVaLPdbFmD+sy6f8H2xmjewsTVp8aHqcIPZcB9b8nFPdJ0Z7
	 fTrOetwRwXmaI5MumllZ88fsmgM8NH8H3mqlcfpAqScGpt2FN2C+/lETuTv/Grl9d9pI7
	 tzeX4dAp149FR/FscIohwb9yqar+jYMZfsJu2SLtSHoe0mCbXg7p3uULNo7ahpV/EH0UA
	 0lMDgwMA/+EQvx9oCDtzlkdX4I/K48uKcJf8oesXefRltmks8Zpuln9oOhMs354fKxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOJE8A57;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8E5606A333;
	Tue,  1 Dec 2026 03:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOJE8A57
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796094860;
	b=lq6TGqx10EODsCBclgxkWjUNTyJYhgvQLBYx2hU3qSCEXypRHaa8GMCkVRgEN/msLkJG
	 FUKepfhYirGHrQcTaIcf1liAj7zfFJzjubN0vFHqPcXfhqiD3Z0tkVF93J4j3l18l/BNz
	 TNCy5Y3RX4pqX3s83PBB3gOHP5Bi0+uNcSub1K2MiAcwwnbcGbCmDT7aSiiG21rKoqw5U
	 XuHzLM19WajAb0/tNpCm5aO29pCeRBY/itymYiiyq5J7b03UEtQD6rk/hrsest8WSJand
	 V2uabS31PogVOwqHrbss4qO800rYI4xj/D6OL7UnFHksC/A5Qun8k/h8NdkRP6YC+Sg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796094860;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e/uXeYSaxcOUT1FJ4OAWhkaf6Daua7GQxEZtnEpy6UM=;
	b=NY7lk5/FaT3WewAcJ+hINjjYzQIJEWVzGMbxyKp37PxVYUE45d8N7zXGVZaNHHvf5akR
	 Lf8SI7jnsbOi/kPtjbpudZNaUutT0sdu9XJ41bCK2wtVIXk68AVbNCBiX2PEe2wwdzzpX
	 Ta5KTR54RyYMME/nEOXvcyA6KMdk4dEvhKRJxr2HH+BpIZMvTH39wzluUSLIkAp8cEsaL
	 K5SiwdLM/hllPo0DCw8JV31sFJhrP0xGMvxFxHDMlJ0dKoWL/cdQ+dDWRjBEaIRv0bBVS
	 DxRdOkrpJA/EYJUxXRM3GPlAHfLUDLsjSTfefqslFyT2g65xXpIXAVZzd7FfPFcfGVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 049001F0089C;
	Tue,  1 Dec 2026 03:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094860;
	bh=e/uXeYSaxcOUT1FJ4OAWhkaf6Daua7GQxEZtnEpy6UM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bOJE8A57hP+V1Wq73t3ikTuEPQHgoJLg0VCog0AeRFjbfNgiqYtlVM+jgJ62Zn9ce
	 8zuw32tiTMxLR3i8u2Pmm2oChXUk5CtUM0ZmJThPiLnwZ1QDY+8dK6KopS4Y+9AB+I
	 9UokIZUNqlRmutogf/RI4o62LtVft4rD/kSVDAhpj7KeibtxZXK6mh3PXuXrh4qQyU
	 1U3CYYpUEg6WXPiw9+eiaRJlgAHPV2eiwRnYZRWR0jvnRzZIQyCaEXobdzuR9Jotz7
	 SBiF6KlIx/WmCcz7ZH9DPRJxq4JBMe9wgmpqaXFAdQ1RfPQgXGktTBsn/guoAYDd9d
	 KTSztkhsjBi4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 852304EB78;
	Tue,  1 Dec 2026 03:14:14 +0000 (UTC)
From: Jiebing Chen via B4 Relay <devnull+jiebing.chen.amlogic.com@kernel.org>
Date: Tue, 01 Dec 2026 11:14:04 +0800
Subject: [PATCH v9 2/2] dt-bindings: clock: meson: Add audio power domain
 for S4 soc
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
Message-Id: <20261201-audio_drvier-v9-2-cab2614f3807@amlogic.com>
References: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
In-Reply-To: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 jian.xu@amlogic.com, shuai.li@amlogic.com, zhe.wang@amlogic.com, 
 jiebing chen <jiebing.chen@amlogic.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796094853; l=1692;
 i=jiebing.chen@amlogic.com; s=20250110; h=from:subject:message-id;
 bh=BW/1bhJRBKJ+S+HnCcBUVMZVn/6fLAm2uHf+E+YrLB4=;
 b=wHpeayly3isKwm8AFGXiN19MePyh6s1aWZ89m4c07iGMvAuHGqXMwiN54v5XznBSv6L4Evv++
 TknjRukyBLsBAxg8fCicIr0osYJUer1Zp5llI0drHEfEpRe+jo3SLnf
X-Developer-Key: i=jiebing.chen@amlogic.com; a=ed25519;
 pk=6rFvvF45A84pLNRy03hfUHeROxHCnZ+1KAGw/DoqKic=
X-Endpoint-Received: by B4 Relay for jiebing.chen@amlogic.com/20250110 with
 auth_id=316
X-Original-From: Jiebing Chen <jiebing.chen@amlogic.com>
Reply-To: jiebing.chen@amlogic.com
Content-Transfer-Encoding: 7bit

From: Jiebing Chen <jiebing.chen@amlogic.com>

The audio power domain has been found on S4 device.
It must be enabled prior to audio operations.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Jiebing Chen <jiebing.chen@amlogic.com>
---
 .../bindings/clock/amlogic,axg-audio-clkc.yaml          | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
index fd7982dd4cea..75ddaf8d8091 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,axg-audio-clkc.yaml
@@ -20,6 +20,7 @@ properties:
     enum:
       - amlogic,axg-audio-clkc
       - amlogic,g12a-audio-clkc
+      - amlogic,s4-audio-clkc
       - amlogic,sm1-audio-clkc
 
   '#clock-cells':
@@ -100,6 +101,9 @@ properties:
   resets:
     description: internal reset line
 
+  power-domains:
+    maxItems: 1
+
 required:
   - compatible
   - '#clock-cells'
@@ -115,6 +119,7 @@ allOf:
           contains:
             enum:
               - amlogic,g12a-audio-clkc
+              - amlogic,s4-audio-clkc
               - amlogic,sm1-audio-clkc
     then:
       required:
@@ -122,6 +127,18 @@ allOf:
     else:
       properties:
         '#reset-cells': false
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - amlogic,s4-audio-clkc
+    then:
+      required:
+        - power-domains
+    else:
+      properties:
+        power-domains: false
 
 additionalProperties: false
 

-- 
2.52.0



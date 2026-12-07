Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662575;
	b=KMlVWuAdiT+/hYUtkD7XEi3bLMZTc9VEsoHsvI5r//VgYB280ShevXpwm7ZKlO8eLtLd
	 cRs07oisndOfsBUZEHzcW1aYGeBh9B0FeShSavfvveFZpI1Dbc1uS9D/K4bTs0PwKYk8K
	 v4ellhb3vnTI/ziMTheKYGXPK86/fsSdr6TNW4Q70y0YEdR4WA/iJuzAWOycCYdLS3Hyu
	 4NLsyteAe0btgamsUMM1+2TaEzwl3/iIuShuPeauHBIN3AFhjg/SPnPT8F1rBnOY9nuTk
	 UoJeLAdD51rLsO9pDelh41VKZWUyPfQFM895V63TthLJIJtwBgj2f4nqkg3+WQUzQ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=rPxYIgDNOgROOLbp0U28kEFQeSUp4vqsui58na1lNVM=;
	b=gLlfWeu0N2qKCnhCFyBccUftZSg0vOudZMws6Wpdau9PJVDtsYBHxLG030S3V52/aTiW
	 E86qW8fqnGPxgl8MijiU+xe9VyDwEZ5V0CBRGrXR0FZrTstTs1JPlwhI/NXSRLPk2LMkb
	 cxQs/1AEKAnTzCOFRKZYx2A1qKFM4Ic9xcmj8xbWk66puuOyB1yK9r1tZR+jHUy9IuEJE
	 5380G9WjyC4dXaAKRezMK19x1ESf7BDQpOqqqVe3tldrmZdnNAfss+zL76ig8M7H0r6SY
	 AtrHdm8ppTrzQOB9lxAty4y7SUVItmKHCTT+76X+H9GUjKY5gcq2Q6GFTnFN/6fWF+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk0fNVW1;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E1B606A32F
	for <linux-clk@vger.kernel.org>; Mon,  7 Dec 2026 16:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E1B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk0fNVW1
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2998904f8f.1
        for <linux-clk@vger.kernel.org>; Mon, 07 Dec 2026 08:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662572; x=1797267372; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rPxYIgDNOgROOLbp0U28kEFQeSUp4vqsui58na1lNVM=;
        b=Sk0fNVW1SH7QD59kSzDtwUV6xk/UfWAiTRvSeH3HRwfQNe5a7bT5EldTMwGHn2cv/u
         FjlyV/JyqY3UOqlu5+m2bFnyiOQz4z2vzWtkzRfKXOCw2VMlPoGaRNv7U+gPrb52BhZd
         iGsn/DzkOWyhyE+FAJvA+cH8XQbB5diu0vAzh3FZQW4hRRTCdm9Nd74gc25t1x5tTldX
         54C5nB5kjFMDqfYXtxP8hbKgm99m0CthFluQYbkafCshPl36SZ0g60DSOhT8abi+UZgG
         kH5dlR4NpF/SMa+Xn3AsMgQPiR1e7xTQQ+an7cSF48t/bIXnUIw/msQYawrDJCy6X8HY
         dLfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662572; x=1797267372;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rPxYIgDNOgROOLbp0U28kEFQeSUp4vqsui58na1lNVM=;
        b=WQAwTuVT61Rc9pThtae/uaLnL68mJtFQRrkQ5kGPy28QEIBLSgNaFo0TnNL4+mIqu+
         30EBHBqfPJriGRb892XvsgKH3C3c5kYIsOeU1sequ8qTAWT1ZIDiXG8orZvPU8QXOmY9
         EsGWNGD95IoxCiu7lgS+uKI8etUkiF9uRYaB0Wax3XEx6SsMaJ3D1aUToBM6lon30dcN
         6mfj5Oa0JZRHy4aa8b6jFOOx4VcNdujgCRg8anAlGfEb8DFg6pTDLSuKvnFcZkE7Gyf+
         /yWLjhRXnXZ/tGoF9P7KBLzuzZyCtlXn21HztDUlWkVkSvP3DiBVnH95BHfkSmYcne1V
         3ASw==
X-Gm-Message-State: AB4q+uHWT4fMG/PzZffNZziYOb9f0CqsCf2BHgvh/uzw1CW6SonxAEuK
	9Z8WN3kXcFyONeSUCCiwjNHfce5mEeg5jKzNe7SgaXWmvb2lgSKyj1vx
X-Gm-Gg: AZFdTZeus2WQmCCfJd7pMGQGkvMWNZrXtG2fP73cG+77WBOWsXPE8wq08os2eOFmncl
	H+v6IuomtumY+91dfEX+aZAsn3CojJfBh1c96pAbKeeg7QCyEh72fBTqqEuUZ/TAB+sXusWanGe
	aXWt/RaAHLuCIn/kpWV5fHC3xp0R1UpYBA5VO1OgFB3deBY8A/j/2m9EO4+9nmEKURXBPpCybcH
	3J+s2fbYTMeuGGYxMb8k4STWsc7JQh4cDgMWBGsjlp9saCJhgEaaR3q8BdR6M2GUxY1x4fUDWG/
	/XyjbCSiYWFWrDAWeK6PhlCuTKs3t91Anh2nxDPKLp+23fua3kguZnLhlGoTSNUaoiusCtwJifI
	E9hEw+1kBrFK5eNXG3+qWTAaG71NOq3I9XC6E+/UrP1vodzc7XH7zn9z31RMYDzcmN2SxF/4PP1
	b98T2DfOartAaIG9YWR1GiMq2SR2cJMGspBqBcku7fPGlMXuYSmQlHY3ht064aBbUeVyfMME1dD
	XoPg1chWH1+8tJ/DH1lhW2hqFLeZeIf1/tI0gLrREpVlzZJ9kMSm7WfRqJX+Oy4T8EOW+up4Bc/
	UVHcD1M6Mekfhkcp/WlJoso9Qypd1qa1nA7ipJHsq4zut/1ZHbuflXs+vqrFQCGNaqZu8gEkVg=
	=
X-Received: by 2002:a05:6000:401e:b0:491:d224:aa78 with SMTP id ffacd0b85a97d-4d1e9379e42mr22492802f8f.26.1796662572330;
        Mon, 07 Dec 2026 08:56:12 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:11 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:52 +0300
Subject: [PATCH 04/19] dt-bindings: clock: mediatek: Describe MT6895 clock
 controllers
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
Message-Id: <20261207-clk-mt6895-v1-4-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

Add bindings for the MT6895 apmixedsys, topckgen, vlpckgen, infracfg_ao,
pericfg_ao, imp_iic_wrap, GPU PLL, UFS and multimedia (mminfra_config,
mdpsys, imgsys, camsys, ccusys, vdecsys, vencsys) clock controllers, and
the clock IDs.

Four of the PLLs and nine of the topckgen mux gates are shared with
other processors in the SoC and are enabled through the hardware voter
(HWV). As discussed for MT8196 [1][2], the HWV is not a separate clock
controller but another register interface to part of the same one: the
PLL rates, the mux parents and the actual state of the voted clocks are
still in the apmixedsys and topckgen registers, and the other clocks of
these controllers are not voted at all. Use the same
mediatek,hardware-voter phandle as MT8196 for it, require it on
apmixedsys and topckgen, which need it, and disallow it on the others.

The two GPU PLLs are in small controllers of their own, mfgpll and
mfgscpll. As on MT8196, describe them with the system clock
controllers.

The gate registers of the multimedia blocks and of ufscfg_pdn can only
be accessed while their power domain is on, so require power-domains
on the controllers of dip, wpe, ipe, venc and ufscfg_pdn. Disallow it
on those whose gates SCPSYS needs as subsys clocks to switch the
domains (mminfra_config, mdpsys, imgsys_main, camsys, ccusys, vdecsys):
a power domain that needs a clock from a controller in that same
domain could not be switched. imp_iic_wrap and ufscfg_ao are not in a
power domain, so disallow it there too.

The display gates of mmsys0 and mmsys1 only get clock IDs: these blocks
also hold the display routing, so their nodes belong to
mediatek,mmsys.yaml and the mmsys driver registers their clocks, as on
MT8196.

The infracfg_ao holds the reset lines of the thermal controller, and
the UFS clock controllers those of the UFS host controller, so add
the reset IDs and allow #reset-cells on these controllers.

[1] https://lore.kernel.org/all/20250701151149.136365-3-angelogioacchino.delregno@collabora.com/
[2] https://lore.kernel.org/all/20250730105653.64910-10-laura.nao@collabora.com/

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 .../bindings/clock/mediatek,mt6895-clock.yaml      | 151 +++++
 .../bindings/clock/mediatek,mt6895-sys-clock.yaml  | 119 ++++
 include/dt-bindings/clock/mediatek,mt6895-clock.h  | 627 +++++++++++++++++++++
 include/dt-bindings/reset/mediatek,mt6895-resets.h |  20 +
 4 files changed, 917 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/mediatek,mt6895-clock.yaml b/Documentation/devicetree/bindings/clock/mediatek,mt6895-clock.yaml
new file mode 100644
index 000000000000..291389fbdcbd
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/mediatek,mt6895-clock.yaml
@@ -0,0 +1,151 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/mediatek,mt6895-clock.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek Functional Clock Controller for MT6895
+
+maintainers:
+  - Alexander Letuchiy <asalde.le1@gmail.com>
+
+description: |
+  The clock architecture in MediaTek SoCs is structured like below:
+  PLLs -->
+          dividers -->
+                      muxes
+                           -->
+                              clock gate
+
+  The device nodes provide clock gate control in different IP blocks.
+  The ufscfg_ao and ufscfg_pdn also provide reset lines of the UFS host
+  controller.
+
+  The display clock gates of mmsys0 and mmsys1 are not described here:
+  those blocks also route the display paths and are described by
+  mediatek,mmsys.yaml.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - mediatek,mt6895-camsys-main
+          - mediatek,mt6895-camsys-mraw
+          - mediatek,mt6895-camsys-rawa
+          - mediatek,mt6895-camsys-rawb
+          - mediatek,mt6895-camsys-rawc
+          - mediatek,mt6895-camsys-yuva
+          - mediatek,mt6895-camsys-yuvb
+          - mediatek,mt6895-camsys-yuvc
+          - mediatek,mt6895-ccusys
+          - mediatek,mt6895-dip-nr-dip1
+          - mediatek,mt6895-dip-top-dip1
+          - mediatek,mt6895-imgsys-main
+          - mediatek,mt6895-imp-iic-wrap-c
+          - mediatek,mt6895-imp-iic-wrap-s
+          - mediatek,mt6895-imp-iic-wrap-w
+          - mediatek,mt6895-ipesys
+          - mediatek,mt6895-mdpsys0
+          - mediatek,mt6895-mdpsys1
+          - mediatek,mt6895-mminfra-config
+          - mediatek,mt6895-ufscfg-ao
+          - mediatek,mt6895-ufscfg-pdn
+          - mediatek,mt6895-vdecsys
+          - mediatek,mt6895-vdecsys-soc
+          - mediatek,mt6895-vencsys
+          - mediatek,mt6895-vencsys-c1
+          - mediatek,mt6895-wpe1-dip1
+          - mediatek,mt6895-wpe2-dip1
+          - mediatek,mt6895-wpe3-dip1
+      - const: syscon
+
+  reg:
+    maxItems: 1
+
+  '#clock-cells':
+    const: 1
+
+  '#reset-cells':
+    const: 1
+
+  power-domains:
+    description:
+      The power domain of the block, required on blocks whose gate
+      registers can only be accessed while it is on. Not allowed on
+      always-on blocks, nor on blocks whose gates SCPSYS needs as subsys
+      clocks to switch power domains.
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - '#clock-cells'
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - mediatek,mt6895-camsys-main
+              - mediatek,mt6895-camsys-mraw
+              - mediatek,mt6895-camsys-rawa
+              - mediatek,mt6895-camsys-rawb
+              - mediatek,mt6895-camsys-rawc
+              - mediatek,mt6895-camsys-yuva
+              - mediatek,mt6895-camsys-yuvb
+              - mediatek,mt6895-camsys-yuvc
+              - mediatek,mt6895-ccusys
+              - mediatek,mt6895-imgsys-main
+              - mediatek,mt6895-imp-iic-wrap-c
+              - mediatek,mt6895-imp-iic-wrap-s
+              - mediatek,mt6895-imp-iic-wrap-w
+              - mediatek,mt6895-mdpsys0
+              - mediatek,mt6895-mdpsys1
+              - mediatek,mt6895-mminfra-config
+              - mediatek,mt6895-ufscfg-ao
+              - mediatek,mt6895-vdecsys
+              - mediatek,mt6895-vdecsys-soc
+    then:
+      properties:
+        power-domains: false
+    else:
+      required:
+        - power-domains
+
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              enum:
+                - mediatek,mt6895-ufscfg-ao
+                - mediatek,mt6895-ufscfg-pdn
+    then:
+      properties:
+        '#reset-cells': false
+
+additionalProperties: false
+
+examples:
+  - |
+    clock-controller@11282000 {
+        compatible = "mediatek,mt6895-imp-iic-wrap-c", "syscon";
+        reg = <0x11282000 0x1000>;
+        #clock-cells = <1>;
+    };
+  - |
+    clock-controller@17000000 {
+        compatible = "mediatek,mt6895-vencsys", "syscon";
+        reg = <0x17000000 0x1000>;
+        power-domains = <&scpsys 23>;
+        #clock-cells = <1>;
+    };
+  - |
+    clock-controller@112bc000 {
+        compatible = "mediatek,mt6895-ufscfg-pdn", "syscon";
+        reg = <0x112bc000 0x1000>;
+        power-domains = <&scpsys 2>;
+        #clock-cells = <1>;
+        #reset-cells = <1>;
+    };
diff --git a/Documentation/devicetree/bindings/clock/mediatek,mt6895-sys-clock.yaml b/Documentation/devicetree/bindings/clock/mediatek,mt6895-sys-clock.yaml
new file mode 100644
index 000000000000..c3a26b56a095
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/mediatek,mt6895-sys-clock.yaml
@@ -0,0 +1,119 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/mediatek,mt6895-sys-clock.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek System Clock Controller for MT6895
+
+maintainers:
+  - Alexander Letuchiy <asalde.le1@gmail.com>
+
+description: |
+  The clock architecture in MediaTek SoCs is structured like below:
+  PLLs -->
+          dividers -->
+                      muxes
+                           -->
+                              clock gate
+
+  The apmixedsys, mfgpll and mfgscpll provide the PLLs, which are
+  generated from the SoC's 26 MHz crystal oscillator; mfgpll and mfgscpll
+  are the two GPU PLLs. The topckgen and vlpckgen provide dividers
+  and muxes which provide the clock source to other IP blocks. The
+  infracfg_ao and pericfg_ao provide clock gates in the infrastructure
+  and peripheral IP blocks, and also provide system control registers.
+  The infracfg_ao also provides reset lines.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - mediatek,mt6895-apmixedsys
+          - mediatek,mt6895-infracfg-ao
+          - mediatek,mt6895-mfgpll-pll-ctrl
+          - mediatek,mt6895-mfgscpll-pll-ctrl
+          - mediatek,mt6895-pericfg-ao
+          - mediatek,mt6895-topckgen
+          - mediatek,mt6895-vlpckgen
+      - const: syscon
+
+  reg:
+    maxItems: 1
+
+  '#clock-cells':
+    const: 1
+
+  '#reset-cells':
+    const: 1
+
+  mediatek,hardware-voter:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: |
+      Phandle to the "Hardware Voter" (HWV), as named in the vendor
+      documentation for MT6895, where it is also called HWCCF.
+
+      The HWV collects the enable requests of the Application Processor
+      and of other processors in the SoC for some of the PLLs and of the
+      topckgen mux gates, and keeps a clock running as long as any of
+      them requests it.
+
+      As on MT8196, it is not a separate controller but an alternative
+      interface to part of this clock controller: only the enable state
+      of the voted clocks goes through it. Software still has to program
+      the PLL rates and the mux parents in this controller's registers,
+      enable the parent clocks, read back from this controller whether a
+      clock is actually running, and control the clocks that are not
+      voted directly. Drivers therefore access the HWV registers in a
+      syscon-like fashion.
+
+      The name "hardware-voter" is retained to match the vendor
+      documentation, but this should not be reused or misunderstood as a
+      proper voting mechanism.
+
+required:
+  - compatible
+  - reg
+  - '#clock-cells'
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - mediatek,mt6895-apmixedsys
+              - mediatek,mt6895-topckgen
+    then:
+      required:
+        - mediatek,hardware-voter
+    else:
+      properties:
+        mediatek,hardware-voter: false
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              const: mediatek,mt6895-infracfg-ao
+    then:
+      properties:
+        '#reset-cells': false
+
+additionalProperties: false
+
+examples:
+  - |
+    clock-controller@1000c000 {
+        compatible = "mediatek,mt6895-apmixedsys", "syscon";
+        reg = <0x1000c000 0x1000>;
+        #clock-cells = <1>;
+        mediatek,hardware-voter = <&hwv>;
+    };
+  - |
+    clock-controller@10001000 {
+        compatible = "mediatek,mt6895-infracfg-ao", "syscon";
+        reg = <0x10001000 0x1000>;
+        #clock-cells = <1>;
+        #reset-cells = <1>;
+    };
diff --git a/include/dt-bindings/clock/mediatek,mt6895-clock.h b/include/dt-bindings/clock/mediatek,mt6895-clock.h
new file mode 100644
index 000000000000..2d6b9d398542
--- /dev/null
+++ b/include/dt-bindings/clock/mediatek,mt6895-clock.h
@@ -0,0 +1,627 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+
+#ifndef _DT_BINDINGS_CLK_MT6895_H
+#define _DT_BINDINGS_CLK_MT6895_H
+
+/* TOPCKGEN */
+#define CLK_TOP_AXI_SEL					0
+#define CLK_TOP_PERI_AXI_SEL				1
+#define CLK_TOP_UFS_HAXI_SEL				2
+#define CLK_TOP_BUS_AXIMEM_SEL				3
+#define CLK_TOP_DISP0_SEL				4
+#define CLK_TOP_DISP1_SEL				5
+#define CLK_TOP_MDP0_SEL				6
+#define CLK_TOP_MDP1_SEL				7
+#define CLK_TOP_MMINFRA_SEL				8
+#define CLK_TOP_MMUP_SEL				9
+#define CLK_TOP_DSP_SEL					10
+#define CLK_TOP_DSP1_SEL				11
+#define CLK_TOP_DSP2_SEL				12
+#define CLK_TOP_DSP3_SEL				13
+#define CLK_TOP_DSP4_SEL				14
+#define CLK_TOP_DSP5_SEL				15
+#define CLK_TOP_DSP6_SEL				16
+#define CLK_TOP_DSP7_SEL				17
+#define CLK_TOP_MFG_REF_SEL				18
+#define CLK_TOP_MFGSC_REF_SEL				19
+#define CLK_TOP_CAMTG_SEL				20
+#define CLK_TOP_CAMTG2_SEL				21
+#define CLK_TOP_CAMTG3_SEL				22
+#define CLK_TOP_CAMTG4_SEL				23
+#define CLK_TOP_CAMTG5_SEL				24
+#define CLK_TOP_CAMTG6_SEL				25
+#define CLK_TOP_CAMTG7_SEL				26
+#define CLK_TOP_UART_SEL				27
+#define CLK_TOP_SPI_SEL					28
+#define CLK_TOP_MSDC_MACRO_SEL				29
+#define CLK_TOP_MSDC30_1_SEL				30
+#define CLK_TOP_MSDC30_2_SEL				31
+#define CLK_TOP_AUDIO_SEL				32
+#define CLK_TOP_AUD_INTBUS_SEL				33
+#define CLK_TOP_ATB_SEL					34
+#define CLK_TOP_DP_SEL					35
+#define CLK_TOP_DISP_PWM_SEL				36
+#define CLK_TOP_USB_SEL					37
+#define CLK_TOP_SSUSB_XHCI_SEL				38
+#define CLK_TOP_USB_1P_SEL				39
+#define CLK_TOP_SSUSB_XHCI_1P_SEL			40
+#define CLK_TOP_I2C_SEL					41
+#define CLK_TOP_SENINF_SEL				42
+#define CLK_TOP_SENINF1_SEL				43
+#define CLK_TOP_SENINF2_SEL				44
+#define CLK_TOP_SENINF3_SEL				45
+#define CLK_TOP_SENINF4_SEL				46
+#define CLK_TOP_DXCC_SEL				47
+#define CLK_TOP_AUD_ENGEN1_SEL				48
+#define CLK_TOP_AUD_ENGEN2_SEL				49
+#define CLK_TOP_AES_UFSFDE_SEL				50
+#define CLK_TOP_UFS_SEL					51
+#define CLK_TOP_UFS_MBIST_SEL				52
+#define CLK_TOP_PEXTP_MBIST_SEL				53
+#define CLK_TOP_AUD_1_SEL				54
+#define CLK_TOP_AUD_2_SEL				55
+#define CLK_TOP_ADSP_SEL				56
+#define CLK_TOP_DPMAIF_MAIN_SEL				57
+#define CLK_TOP_VENC_SEL				58
+#define CLK_TOP_VDEC_SEL				59
+#define CLK_TOP_PWM_SEL					60
+#define CLK_TOP_AUDIO_H_SEL				61
+#define CLK_TOP_MCUPM_SEL				62
+#define CLK_TOP_MEM_SUB_SEL				63
+#define CLK_TOP_PERI_MEM_SEL				64
+#define CLK_TOP_UFS_MEM_SEL				65
+#define CLK_TOP_EMI_N_SEL				66
+#define CLK_TOP_EMI_S_SEL				67
+#define CLK_TOP_DSI_OCC_SEL				68
+#define CLK_TOP_CCU_AHB_SEL				69
+#define CLK_TOP_AP2CONN_HOST_SEL			70
+#define CLK_TOP_IMG1_SEL				71
+#define CLK_TOP_IPE_SEL					72
+#define CLK_TOP_CAM_SEL					73
+#define CLK_TOP_CCUSYS_SEL				74
+#define CLK_TOP_CAMTM_SEL				75
+#define CLK_TOP_MCU_ACP_SEL				76
+#define CLK_TOP_MFG_SEL_0_SEL				77
+#define CLK_TOP_MFG_SEL_1_SEL				78
+#define CLK_TOP_APLL_I2S0_MCK_SEL			79
+#define CLK_TOP_APLL_I2S1_MCK_SEL			80
+#define CLK_TOP_APLL_I2S2_MCK_SEL			81
+#define CLK_TOP_APLL_I2S3_MCK_SEL			82
+#define CLK_TOP_APLL_I2S4_MCK_SEL			83
+#define CLK_TOP_APLL_I2S5_MCK_SEL			84
+#define CLK_TOP_APLL_I2S6_MCK_SEL			85
+#define CLK_TOP_APLL_I2S7_MCK_SEL			86
+#define CLK_TOP_APLL_I2S8_MCK_SEL			87
+#define CLK_TOP_APLL_I2S9_MCK_SEL			88
+#define CLK_TOP_APLL12_DIV0				89
+#define CLK_TOP_APLL12_DIV1				90
+#define CLK_TOP_APLL12_DIV2				91
+#define CLK_TOP_APLL12_DIV3				92
+#define CLK_TOP_APLL12_DIV4				93
+#define CLK_TOP_APLL12_DIVB				94
+#define CLK_TOP_APLL12_DIV5				95
+#define CLK_TOP_APLL12_DIV6				96
+#define CLK_TOP_APLL12_DIV7				97
+#define CLK_TOP_APLL12_DIV8				98
+#define CLK_TOP_APLL12_DIV9				99
+#define CLK_TOP_MAINPLL_D3				100
+#define CLK_TOP_MAINPLL_D4				101
+#define CLK_TOP_MAINPLL_D4_D2				102
+#define CLK_TOP_MAINPLL_D4_D4				103
+#define CLK_TOP_MAINPLL_D4_D8				104
+#define CLK_TOP_MAINPLL_D4_D16				105
+#define CLK_TOP_MAINPLL_D5				106
+#define CLK_TOP_MAINPLL_D5_D2				107
+#define CLK_TOP_MAINPLL_D5_D4				108
+#define CLK_TOP_MAINPLL_D5_D8				109
+#define CLK_TOP_MAINPLL_D6				110
+#define CLK_TOP_MAINPLL_D6_D2				111
+#define CLK_TOP_MAINPLL_D6_D4				112
+#define CLK_TOP_MAINPLL_D6_D8				113
+#define CLK_TOP_MAINPLL_D7				114
+#define CLK_TOP_MAINPLL_D7_D2				115
+#define CLK_TOP_MAINPLL_D7_D4				116
+#define CLK_TOP_MAINPLL_D7_D8				117
+#define CLK_TOP_MAINPLL_D9				118
+#define CLK_TOP_UNIVPLL_D2				119
+#define CLK_TOP_UNIVPLL_D3				120
+#define CLK_TOP_UNIVPLL_D4				121
+#define CLK_TOP_UNIVPLL_D4_D2				122
+#define CLK_TOP_UNIVPLL_D4_D4				123
+#define CLK_TOP_UNIVPLL_D4_D8				124
+#define CLK_TOP_UNIVPLL_D5				125
+#define CLK_TOP_UNIVPLL_D5_D2				126
+#define CLK_TOP_UNIVPLL_D5_D4				127
+#define CLK_TOP_UNIVPLL_D6				128
+#define CLK_TOP_UNIVPLL_D6_D2				129
+#define CLK_TOP_UNIVPLL_D6_D4				130
+#define CLK_TOP_UNIVPLL_D6_D8				131
+#define CLK_TOP_UNIVPLL_D6_D16				132
+#define CLK_TOP_UNIVPLL_D7				133
+#define CLK_TOP_UNIVPLL_192M_D2				134
+#define CLK_TOP_UNIVPLL_192M_D4				135
+#define CLK_TOP_UNIVPLL_192M_D8				136
+#define CLK_TOP_UNIVPLL_192M_D10			137
+#define CLK_TOP_UNIVPLL_192M_D16			138
+#define CLK_TOP_UNIVPLL_192M_D32			139
+#define CLK_TOP_APLL1_D2				140
+#define CLK_TOP_APLL1_D4				141
+#define CLK_TOP_APLL1_D8				142
+#define CLK_TOP_APLL2_D2				143
+#define CLK_TOP_APLL2_D4				144
+#define CLK_TOP_APLL2_D8				145
+#define CLK_TOP_IMGPLL_D2				146
+#define CLK_TOP_IMGPLL_D5				147
+#define CLK_TOP_MMPLL_D4				148
+#define CLK_TOP_MMPLL_D4_D2				149
+#define CLK_TOP_MMPLL_D5				150
+#define CLK_TOP_MMPLL_D5_D2				151
+#define CLK_TOP_MMPLL_D6				152
+#define CLK_TOP_MMPLL_D6_D2				153
+#define CLK_TOP_MMPLL_D7				154
+#define CLK_TOP_MMPLL_D9				155
+#define CLK_TOP_TVDPLL_D2				156
+#define CLK_TOP_TVDPLL_D4				157
+#define CLK_TOP_TVDPLL_D8				158
+#define CLK_TOP_TVDPLL_D16				159
+#define CLK_TOP_MSDCPLL_D2				160
+#define CLK_TOP_TCK_26M_MX9				161
+#define CLK_TOP_OSC_D2					162
+#define CLK_TOP_OSC_D4					163
+#define CLK_TOP_OSC_D7					164
+#define CLK_TOP_OSC_D8					165
+#define CLK_TOP_OSC_D16					166
+#define CLK_TOP_OSC_D10					167
+
+/* INFRACFG_AO */
+#define CLK_IFRAO_THERM					0
+#define CLK_IFRAO_CCIF1_AP				1
+#define CLK_IFRAO_CCIF1_MD				2
+#define CLK_IFRAO_CCIF_AP				3
+#define CLK_IFRAO_CCIF_MD				4
+#define CLK_IFRAO_CLDMA_BCLK				5
+#define CLK_IFRAO_CQ_DMA				6
+#define CLK_IFRAO_CCIF5_MD				7
+#define CLK_IFRAO_CCIF2_AP				8
+#define CLK_IFRAO_CCIF2_MD				9
+#define CLK_IFRAO_FBIST2FPC				10
+#define CLK_IFRAO_DPMAIF_MAIN				11
+#define CLK_IFRAO_CCIF4_MD				12
+#define CLK_IFRAO_DPMAIF_26M				13
+
+/* APMIXEDSYS */
+#define CLK_APMIXED_ARMPLL_LL				0
+#define CLK_APMIXED_ARMPLL_BL				1
+#define CLK_APMIXED_ARMPLL_B				2
+#define CLK_APMIXED_CCIPLL				3
+#define CLK_APMIXED_MAINPLL				4
+#define CLK_APMIXED_UNIVPLL				5
+#define CLK_APMIXED_MSDCPLL				6
+#define CLK_APMIXED_MMPLL				7
+#define CLK_APMIXED_ADSPPLL				8
+#define CLK_APMIXED_TVDPLL				9
+#define CLK_APMIXED_APLL1				10
+#define CLK_APMIXED_APLL2				11
+#define CLK_APMIXED_MPLL				12
+#define CLK_APMIXED_IMGPLL				13
+
+/* PERICFG_AO */
+#define CLK_PERI_AO_UART0				0
+#define CLK_PERI_AO_UART1				1
+#define CLK_PERI_AO_UART2				2
+#define CLK_PERI_AO_PWM_HCLK				3
+#define CLK_PERI_AO_PWM_BCLK				4
+#define CLK_PERI_AO_PWM_FBCLK1				5
+#define CLK_PERI_AO_PWM_FBCLK2				6
+#define CLK_PERI_AO_PWM_FBCLK3				7
+#define CLK_PERI_AO_PWM_FBCLK4				8
+#define CLK_PERI_AO_BTIF				9
+#define CLK_PERI_AO_DISP				10
+#define CLK_PERI_AO_DISP_H				11
+#define CLK_PERI_AO_SPI0_BCLK				12
+#define CLK_PERI_AO_SPI1_BCLK				13
+#define CLK_PERI_AO_SPI2_BCLK				14
+#define CLK_PERI_AO_SPI3_BCLK				15
+#define CLK_PERI_AO_SPI4_BCLK				16
+#define CLK_PERI_AO_SPI5_BCLK				17
+#define CLK_PERI_AO_SPI6_BCLK				18
+#define CLK_PERI_AO_SPI7_BCLK				19
+#define CLK_PERI_AO_DMA_BCLK				20
+#define CLK_PERI_AO_USB_FRMC				21
+#define CLK_PERI_AO_USB_SYS				22
+#define CLK_PERI_AO_USB_XHCI				23
+#define CLK_PERI_AO_USB1P_FRMC				24
+#define CLK_PERI_AO_USB1P_SYS				25
+#define CLK_PERI_AO_USB1P_XHCI				26
+#define CLK_PERI_AO_MSDC1				27
+#define CLK_PERI_AO_MSDC1_HCLK				28
+#define CLK_PERI_AO_MSDC2				29
+#define CLK_PERI_AO_MSDC2_HCLK				30
+
+/* IMP_IIC_WRAP_C */
+#define CLK_IMPC_I2C5					0
+#define CLK_IMPC_I2C6					1
+
+/* IMP_IIC_WRAP_S */
+#define CLK_IMPS_I2C1					0
+#define CLK_IMPS_I2C2					1
+#define CLK_IMPS_I2C3					2
+#define CLK_IMPS_I2C4					3
+#define CLK_IMPS_I2C7					4
+#define CLK_IMPS_I2C8					5
+#define CLK_IMPS_I2C9					6
+
+/* IMP_IIC_WRAP_W */
+#define CLK_IMPW_I2C0					0
+
+/* VLPCKGEN */
+#define CLK_VLP_SCP_SEL					0
+#define CLK_VLP_PWRAP_ULPOSC_SEL			1
+#define CLK_VLP_GPT_BCLK_SEL				2
+#define CLK_VLP_DXCC_VLP_SEL				3
+#define CLK_VLP_SPMI_P_SEL				4
+#define CLK_VLP_SPMI_M_SEL				5
+#define CLK_VLP_DVFSRC_SEL				6
+#define CLK_VLP_PWM_VLP_SEL				7
+#define CLK_VLP_AXI_VLP_SEL				8
+#define CLK_VLP_DBGAO_26M_SEL				9
+#define CLK_VLP_SYSTIMER_26M_SEL			10
+#define CLK_VLP_SSPM_SEL				11
+#define CLK_VLP_SSPM_F26M_SEL				12
+#define CLK_VLP_APEINT_66M_SEL				13
+#define CLK_VLP_SRCK_SEL				14
+#define CLK_VLP_SRAMRC_SEL				15
+#define CLK_VLP_SCP_SPI_SEL				16
+#define CLK_VLP_SCP_IIC_SEL				17
+
+/* MFGPLL_PLL_CTRL */
+#define CLK_MFG_AO_MFGPLL				0
+
+/* MFGSCPLL_PLL_CTRL */
+#define CLK_MFGSC_AO_MFGSCPLL				0
+
+/* UFSCFG_AO */
+#define CLK_UFSAO_UNIPRO_TX_SYM				0
+#define CLK_UFSAO_UNIPRO_RX_SYM0			1
+#define CLK_UFSAO_UNIPRO_RX_SYM1			2
+#define CLK_UFSAO_UNIPRO_SYS				3
+#define CLK_UFSAO_UNIPRO_SAP				4
+#define CLK_UFSAO_PHY_SAP				5
+
+/* UFSCFG_PDN */
+#define CLK_UFSPDN_UFSHCI_UFS				0
+#define CLK_UFSPDN_UFSHCI_AES				1
+
+/* MMINFRA_CONFIG */
+#define CLK_MMINFRA_GCE_D				0
+#define CLK_MMINFRA_GCE_M				1
+#define CLK_MMINFRA_SMI					2
+#define CLK_MMINFRA_GCE_26M				3
+
+/* MMSYS0 */
+#define CLK_MM0_DISP_MUTEX0				0
+#define CLK_MM0_DISP_OVL0				1
+#define CLK_MM0_DISP_MERGE0				2
+#define CLK_MM0_DISP_FAKE_ENG0				3
+#define CLK_MM0_INLINEROT0				4
+#define CLK_MM0_DISP_WDMA0				5
+#define CLK_MM0_DISP_FAKE_ENG1				6
+#define CLK_MM0_DISP_DPI0				7
+#define CLK_MM0_DISP_OVL0_2L_NW				8
+#define CLK_MM0_DISP_RDMA0				9
+#define CLK_MM0_DISP_RDMA1				10
+#define CLK_MM0_DISP_DLI_ASYNC0				11
+#define CLK_MM0_DISP_DLI_ASYNC1				12
+#define CLK_MM0_DISP_DLI_ASYNC2				13
+#define CLK_MM0_DISP_DLO_ASYNC0				14
+#define CLK_MM0_DISP_DLO_ASYNC1				15
+#define CLK_MM0_DISP_DLO_ASYNC2				16
+#define CLK_MM0_DISP_RSZ0				17
+#define CLK_MM0_DISP_COLOR0				18
+#define CLK_MM0_DISP_CCORR0				19
+#define CLK_MM0_DISP_CCORR1				20
+#define CLK_MM0_DISP_AAL0				21
+#define CLK_MM0_DISP_GAMMA0				22
+#define CLK_MM0_DISP_POSTMASK0				23
+#define CLK_MM0_DISP_DITHER0				24
+#define CLK_MM0_DISP_CM0				25
+#define CLK_MM0_DISP_SPR0				26
+#define CLK_MM0_DISP_DSC_WRAP0				27
+#define CLK_MM0_FMM_DISP_DSI0				28
+#define CLK_MM0_DISP_UFBC_WDMA0				29
+#define CLK_MM0_DISP_WDMA1				30
+#define CLK_MM0_FMM_DISP_DP_INTF0			31
+#define CLK_MM0_APB_BUS					32
+#define CLK_MM0_DISP_TDSHP0				33
+#define CLK_MM0_DISP_C3D0				34
+#define CLK_MM0_DISP_Y2R0				35
+#define CLK_MM0_MDP_AAL0				36
+#define CLK_MM0_DISP_CHIST0				37
+#define CLK_MM0_DISP_CHIST1				38
+#define CLK_MM0_DISP_OVL0_2L				39
+#define CLK_MM0_DISP_DLI_ASYNC3				40
+#define CLK_MM0_DISP_DLO_ASYNC3				41
+#define CLK_MM0_DISP_OVL1_2L				42
+#define CLK_MM0_DISP_OVL1_2L_NW				43
+#define CLK_MM0_SMI_COMMON				44
+#define CLK_MM0_DISP_DSI				45
+#define CLK_MM0_DISP_DP_INTF0				46
+#define CLK_MM0_SIG_EMI					47
+
+/* MMSYS1 */
+#define CLK_MM1_DISP_MUTEX0				0
+#define CLK_MM1_DISP_OVL0				1
+#define CLK_MM1_DISP_MERGE0				2
+#define CLK_MM1_DISP_FAKE_ENG0				3
+#define CLK_MM1_INLINEROT0				4
+#define CLK_MM1_DISP_WDMA0				5
+#define CLK_MM1_DISP_FAKE_ENG1				6
+#define CLK_MM1_DISP_DPI0				7
+#define CLK_MM1_DISP_OVL0_2L_NW				8
+#define CLK_MM1_DISP_RDMA0				9
+#define CLK_MM1_DISP_RDMA1				10
+#define CLK_MM1_DISP_DLI_ASYNC0				11
+#define CLK_MM1_DISP_DLI_ASYNC1				12
+#define CLK_MM1_DISP_DLI_ASYNC2				13
+#define CLK_MM1_DISP_DLO_ASYNC0				14
+#define CLK_MM1_DISP_DLO_ASYNC1				15
+#define CLK_MM1_DISP_DLO_ASYNC2				16
+#define CLK_MM1_DISP_RSZ0				17
+#define CLK_MM1_DISP_COLOR0				18
+#define CLK_MM1_DISP_CCORR0				19
+#define CLK_MM1_DISP_CCORR1				20
+#define CLK_MM1_DISP_AAL0				21
+#define CLK_MM1_DISP_GAMMA0				22
+#define CLK_MM1_DISP_POSTMASK0				23
+#define CLK_MM1_DISP_DITHER0				24
+#define CLK_MM1_DISP_CM0				25
+#define CLK_MM1_DISP_SPR0				26
+#define CLK_MM1_DISP_DSC_WRAP0				27
+#define CLK_MM1_FMM_DISP_DSI0				28
+#define CLK_MM1_DISP_UFBC_WDMA0				29
+#define CLK_MM1_DISP_WDMA1				30
+#define CLK_MM1_FMM_DISP_DP_INTF0			31
+#define CLK_MM1_APB_BUS					32
+#define CLK_MM1_DISP_TDSHP0				33
+#define CLK_MM1_DISP_C3D0				34
+#define CLK_MM1_DISP_Y2R0				35
+#define CLK_MM1_MDP_AAL0				36
+#define CLK_MM1_DISP_CHIST0				37
+#define CLK_MM1_DISP_CHIST1				38
+#define CLK_MM1_DISP_OVL0_2L				39
+#define CLK_MM1_DISP_DLI_ASYNC3				40
+#define CLK_MM1_DISP_DLO_ASYNC3				41
+#define CLK_MM1_DISP_OVL1_2L				42
+#define CLK_MM1_DISP_OVL1_2L_NW				43
+#define CLK_MM1_SMI_COMMON				44
+#define CLK_MM1_DISP_DSI				45
+#define CLK_MM1_DISP_DP_INTF0				46
+#define CLK_MM1_SIG_EMI					47
+
+/* MDPSYS0 */
+#define CLK_MDP_MUTEX0					0
+#define CLK_MDP_APB_BUS					1
+#define CLK_MDP_SMI0					2
+#define CLK_MDP_RDMA0					3
+#define CLK_MDP_FG0					4
+#define CLK_MDP_HDR0					5
+#define CLK_MDP_AAL0					6
+#define CLK_MDP_RSZ0					7
+#define CLK_MDP_TDSHP0					8
+#define CLK_MDP_COLOR0					9
+#define CLK_MDP_WROT0					10
+#define CLK_MDP_FAKE_ENG0				11
+#define CLK_MDP_DLI_ASYNC0				12
+#define CLK_MDP_DLI_ASYNC1				13
+#define CLK_MDP_RDMA1					14
+#define CLK_MDP_FG1					15
+#define CLK_MDP_HDR1					16
+#define CLK_MDP_AAL1					17
+#define CLK_MDP_RSZ1					18
+#define CLK_MDP_TDSHP1					19
+#define CLK_MDP_COLOR1					20
+#define CLK_MDP_WROT1					21
+#define CLK_MDP_RSZ2					22
+#define CLK_MDP_WROT2					23
+#define CLK_MDP_DLO_ASYNC0				24
+#define CLK_MDP_RSZ3					25
+#define CLK_MDP_WROT3					26
+#define CLK_MDP_DLO_ASYNC1				27
+#define CLK_MDP_HRE_TOP_MDPSYS				28
+
+/* MDPSYS1 */
+#define CLK_MDP1_MDP_MUTEX0				0
+#define CLK_MDP1_APB_BUS				1
+#define CLK_MDP1_SMI0					2
+#define CLK_MDP1_MDP_RDMA0				3
+#define CLK_MDP1_MDP_FG0				4
+#define CLK_MDP1_MDP_HDR0				5
+#define CLK_MDP1_MDP_AAL0				6
+#define CLK_MDP1_MDP_RSZ0				7
+#define CLK_MDP1_MDP_TDSHP0				8
+#define CLK_MDP1_MDP_COLOR0				9
+#define CLK_MDP1_MDP_WROT0				10
+#define CLK_MDP1_MDP_FAKE_ENG0				11
+#define CLK_MDP1_MDP_DLI_ASYNC0				12
+#define CLK_MDP1_MDP_DLI_ASYNC1				13
+#define CLK_MDP1_MDP_RDMA1				14
+#define CLK_MDP1_MDP_FG1				15
+#define CLK_MDP1_MDP_HDR1				16
+#define CLK_MDP1_MDP_AAL1				17
+#define CLK_MDP1_MDP_RSZ1				18
+#define CLK_MDP1_MDP_TDSHP1				19
+#define CLK_MDP1_MDP_COLOR1				20
+#define CLK_MDP1_MDP_WROT1				21
+#define CLK_MDP1_MDP_RSZ2				22
+#define CLK_MDP1_MDP_WROT2				23
+#define CLK_MDP1_MDP_DLO_ASYNC0				24
+#define CLK_MDP1_MDP_RSZ3				25
+#define CLK_MDP1_MDP_WROT3				26
+#define CLK_MDP1_MDP_DLO_ASYNC1				27
+#define CLK_MDP1_HRE_TOP_MDPSYS				28
+
+/* IMGSYS_MAIN */
+#define CLK_IMG_LARB9					0
+#define CLK_IMG_TRAW0					1
+#define CLK_IMG_TRAW1					2
+#define CLK_IMG_VCORE_GALS				3
+#define CLK_IMG_DIP0					4
+#define CLK_IMG_WPE0					5
+#define CLK_IMG_IPE					6
+#define CLK_IMG_WPE1					7
+#define CLK_IMG_WPE2					8
+#define CLK_IMG_ADL_LARB				9
+#define CLK_IMG_ADL_TOP0				10
+#define CLK_IMG_ADL_TOP1				11
+#define CLK_IMG_GALS					12
+
+/* DIP_TOP_DIP1 */
+#define CLK_DIP_TOP_DIP1_LARB10				0
+#define CLK_DIP_TOP_DIP1_DIP_TOP			1
+
+/* DIP_NR_DIP1 */
+#define CLK_DIP_NR_DIP1_LARB15				0
+#define CLK_DIP_NR_DIP1_DIP_NR				1
+
+/* WPE1_DIP1 */
+#define CLK_WPE1_DIP1_LARB11				0
+#define CLK_WPE1_DIP1_WPE				1
+
+/* WPE2_DIP1 */
+#define CLK_WPE2_DIP1_LARB11				0
+#define CLK_WPE2_DIP1_WPE				1
+
+/* WPE3_DIP1 */
+#define CLK_WPE3_DIP1_LARB11				0
+#define CLK_WPE3_DIP1_WPE				1
+
+/* IPESYS */
+#define CLK_IPE_DPE					0
+#define CLK_IPE_FDVT					1
+#define CLK_IPE_ME					2
+#define CLK_IPESYS_TOP					3
+#define CLK_IPE_SMI_LARB12				4
+
+/* CAMSYS_MAIN */
+#define CLK_CAM_MAIN_LARB13_CON				0
+#define CLK_CAM_MAIN_LARB14_CON				1
+#define CLK_CAM_MAIN_CAM_CON				2
+#define CLK_CAM_MAIN_CAM_SUBA_CON			3
+#define CLK_CAM_MAIN_CAM_SUBB_CON			4
+#define CLK_CAM_MAIN_CAM_SUBC_CON			5
+#define CLK_CAM_MAIN_CAM_MRAW_CON			6
+#define CLK_CAM_MAIN_CAMTG_CON				7
+#define CLK_CAM_MAIN_SENINF_CON				8
+#define CLK_CAM_MAIN_GCAMSVA_CON			9
+#define CLK_CAM_MAIN_GCAMSVB_CON			10
+#define CLK_CAM_MAIN_GCAMSVC_CON			11
+#define CLK_CAM_MAIN_GCAMSVD_CON			12
+#define CLK_CAM_MAIN_GCAMSVE_CON			13
+#define CLK_CAM_MAIN_GCAMSVF_CON			14
+#define CLK_CAM_MAIN_GCAMSVG_CON			15
+#define CLK_CAM_MAIN_GCAMSVH_CON			16
+#define CLK_CAM_MAIN_GCAMSVI_CON			17
+#define CLK_CAM_MAIN_GCAMSVJ_CON			18
+#define CLK_CAM_MAIN_CAMSV_TOP_CON			19
+#define CLK_CAM_MAIN_CAMSV_CQ_A_CON			20
+#define CLK_CAM_MAIN_CAMSV_CQ_B_CON			21
+#define CLK_CAM_MAIN_CAMSV_CQ_C_CON			22
+#define CLK_CAM_MAIN_ADL_CON				23
+#define CLK_CAM_MAIN_ASG_CON				24
+#define CLK_CAM_MAIN_PDA0_CON				25
+#define CLK_CAM_MAIN_PDA1_CON				26
+#define CLK_CAM_MAIN_PDA2_CON				27
+#define CLK_CAM_MAIN_FAKE_ENG_CON			28
+#define CLK_CAM_MAIN_CAM2MM0_GALS_CON			29
+#define CLK_CAM_MAIN_CAM2MM1_GALS_CON			30
+#define CLK_CAM_MAIN_CAM2SYS_GALS_CON			31
+
+/* CAMSYS_RAWA */
+#define CLK_CAM_RA_LARBX				0
+#define CLK_CAM_RA_CAM					1
+#define CLK_CAM_RA_CAMTG				2
+
+/* CAMSYS_YUVA */
+#define CLK_CAM_YA_LARBX				0
+#define CLK_CAM_YA_CAM					1
+#define CLK_CAM_YA_CAMTG				2
+
+/* CAMSYS_RAWB */
+#define CLK_CAM_RB_LARBX				0
+#define CLK_CAM_RB_CAM					1
+#define CLK_CAM_RB_CAMTG				2
+
+/* CAMSYS_YUVB */
+#define CLK_CAM_YB_LARBX				0
+#define CLK_CAM_YB_CAM					1
+#define CLK_CAM_YB_CAMTG				2
+
+/* CAMSYS_RAWC */
+#define CLK_CAM_RC_LARBX				0
+#define CLK_CAM_RC_CAM					1
+#define CLK_CAM_RC_CAMTG				2
+
+/* CAMSYS_YUVC */
+#define CLK_CAM_YC_LARBX				0
+#define CLK_CAM_YC_CAM					1
+#define CLK_CAM_YC_CAMTG				2
+
+/* CAMSYS_MRAW */
+#define CLK_CAM_MR_LARBX				0
+#define CLK_CAM_MR_CAMTG				1
+#define CLK_CAM_MR_MRAW0				2
+#define CLK_CAM_MR_MRAW1				3
+#define CLK_CAM_MR_MRAW2				4
+#define CLK_CAM_MR_MRAW3				5
+#define CLK_CAM_MR_PDA0					6
+#define CLK_CAM_MR_PDA1					7
+
+/* CCUSYS */
+#define CLK_CCU_LARB19					0
+#define CLK_CCU_AHB					1
+#define CLK_CCUSYS_CCU0					2
+#define CLK_CCUSYS_CCU1					3
+
+/* VDECSYS_SOC */
+#define CLK_VDE1_VDEC_CKEN				0
+#define CLK_VDE1_VDEC_ACTIVE				1
+#define CLK_VDE1_VDEC_CKEN_ENG				2
+#define CLK_VDE1_MINI_MDP_CKEN_CFG_RG			3
+#define CLK_VDE1_LAT_CKEN				4
+#define CLK_VDE1_LAT_ACTIVE				5
+#define CLK_VDE1_LAT_CKEN_ENG				6
+#define CLK_VDE1_LARB1_CKEN				7
+
+/* VDECSYS */
+#define CLK_VDE2_VDEC_CKEN				0
+#define CLK_VDE2_VDEC_ACTIVE				1
+#define CLK_VDE2_VDEC_CKEN_ENG				2
+#define CLK_VDE2_LAT_CKEN				3
+#define CLK_VDE2_LAT_ACTIVE				4
+#define CLK_VDE2_LAT_CKEN_ENG				5
+#define CLK_VDE2_LARB1_CKEN				6
+
+/* VENCSYS */
+#define CLK_VEN1_CKE0_LARB				0
+#define CLK_VEN1_CKE1_VENC				1
+#define CLK_VEN1_CKE2_JPGENC				2
+#define CLK_VEN1_CKE3_JPGDEC				3
+#define CLK_VEN1_CKE4_JPGDEC_C1				4
+#define CLK_VEN1_CKE5_GALS				5
+#define CLK_VEN1_CKE6_GALS_SRAM				6
+
+/* VENCSYS_C1 */
+#define CLK_VEN2_CKE0_LARB				0
+#define CLK_VEN2_CKE1_VENC				1
+#define CLK_VEN2_CKE2_JPGENC				2
+#define CLK_VEN2_CKE3_JPGDEC				3
+#define CLK_VEN2_CKE4_JPGDEC_C1				4
+#define CLK_VEN2_CKE5_GALS				5
+#define CLK_VEN2_CKE6_GALS_SRAM				6
+
+#endif /* _DT_BINDINGS_CLK_MT6895_H */
diff --git a/include/dt-bindings/reset/mediatek,mt6895-resets.h b/include/dt-bindings/reset/mediatek,mt6895-resets.h
new file mode 100644
index 000000000000..5394393485e7
--- /dev/null
+++ b/include/dt-bindings/reset/mediatek,mt6895-resets.h
@@ -0,0 +1,20 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+
+#ifndef _DT_BINDINGS_RESET_CONTROLLER_MT6895
+#define _DT_BINDINGS_RESET_CONTROLLER_MT6895
+
+/* INFRACFG_AO resets */
+#define MT6895_INFRA_RST0_THERM_CTRL_SWRST		0
+#define MT6895_INFRA_RST4_THERM_CTRL_MCU_SWRST		1
+
+/* UFSCFG_AO resets */
+#define MT6895_UFSAO_RST0_UFS_UNIPRO			0
+
+/* UFSCFG_PDN resets */
+#define MT6895_UFSPDN_RST0_UFS_CRYPTO			0
+#define MT6895_UFSPDN_RST0_UFSHCI			1
+
+#endif  /* _DT_BINDINGS_RESET_CONTROLLER_MT6895 */

-- 
2.56.1


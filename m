Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891251;
	b=3xEHN63b5JhM3To6sq/roXV+Fc/AA6mGb/uUM3zmpN5FCBxW+MknwUiv4lPu678IyELL
	 SgrKT0I/j+fVeUP763YoBBiHpi58/Xs1FNhPuOpHGVjxyXOb1sYEN4XTrcoahMafvJ2q2
	 /pb7Mplet0EIT/VnaDtSHGWvYZnVFwNN42etGkXW+/Fqrj6xrHwHxTRM5FfrjCL6YqelO
	 0MAWSBcN1XGY1nzfxR1E1meiHtoLCpGDrHCNspcNJ/ZVBwQdxkfjQFB/UaAdQeGKzj96L
	 r2BOOQ9aVTjMj7iUDYtD5VIuUWsKXULiSsXimEZsQbIHRmTzb12wIPDfwGkM+TJTY0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891251;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=J6pRE5EpQH7oobdtvMW4rc2sdt2hBTyknnk3gzCOWaw=;
	b=xhWmYWYB57EpPZfeRjmQz0eqdFaDbgcl5aHK9wsQKIsKXIM+jdcjPHxOMlx6XOCTJsG2
	 bjXq0Bmz++ZTW9XbzpWUSqIbA+GCZ9eswNAC4Q1lKQ2c2S0MALIZBQM/LNhFcPkmD828Q
	 Ent/ZHMHU6hjgo609h6WbcZBn3od1MODx00C+LhKaeUiqXO0yPeUS2SMz3Vu6PIAJF3G2
	 nHpxEjMYC8UyYfigHn/wgkdfAJx7d798udK1DouJuVtIW1ZpL9ChQ+pADJvdjAUpLclrq
	 Ixyo07fjA4uK3s5w3K2kz+BV3HvhxGpiSfU4YCFaS4uwKcm6ExBTmdejmmPyBb5wIYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=N+5cpg5+;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE1C606A330;
	Thu, 10 Dec 2026 08:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCE1C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=N+5cpg5+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=J6pRE5EpQH7oobdtvMW4rc2sdt2hBTyknnk3gzCOWaw=; b=N+5cpg5+UEeRQ7aQgyqBgjuHGK
	Ptr30TDUTTo2BQecsbvtfYgikpSCLSSGZghhOgL1dz4WSXln1NU3iXRhuwxP3pNV6Y3XxMq3XDMlZ
	GKnfFqSPxhBa3oH6NLRWhUge9ujQVtJxYXD31Ei+F1S+VdUFbbG2F1aS0heffpaoTW4+Z2Zqyow6N
	yUc+wWiAg4TYuN3zVaQrOYhLutVVdyAhsSh43UMGSybl2SSFi4w3sDM5X/M1fweOUjN1x3Xi5fGoV
	VUv79PeHJzC3iSBnZjmYLmb1FenQm9RoeItKGDufWv66D7M2Oh39qA/4a1U6+iM/AhgPLkxmeAh95
	7xNZUFag==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbZUr-000OsO-1L;
	Thu, 10 Dec 2026 08:27:26 +0000
From: Emfox Zhou <emfox@debian.org>
To: Stephen Boyd <sboyd@kernel.org>,
	Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: clock: add the MStar M7642 eMMC PLL
Date: Thu, 10 Dec 2026 16:27:09 +0800
Message-ID: <20261210082710.7-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210082710.7-1-emfox@debian.org>
References: <20261210082710.7-1-emfox@debian.org>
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
X-Debian-User: emfox

The eMMC PLL on the MStar M7642 (MediaTek MT9652) has no continuous
frequency control: it is programmed from a table of sixteen enumerated
settings, each an integer part, a 16-bit fractional part and a post
divider.

The gate is not part of the PLL block but lives in CLKGEN0, hence the two
register ranges.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 .../bindings/clock/mstar,m7642-emmc-pll.yaml  | 71 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 72 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml

diff --git a/Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml b/Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml
new file mode 100644
index 000000000000..03da95b40ba7
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/mstar,m7642-emmc-pll.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MStar M7642 eMMC PLL
+
+maintainers:
+  - Emfox Zhou <emfox@debian.org>
+
+description: |
+  The eMMC PLL on the MStar M7642 (sold by MediaTek as the MT9652).
+
+  The block has no continuous frequency control: it is programmed from a
+  table of enumerated settings, each an integer part, a 16-bit fractional
+  part and a post divider.  Only the rates present in that table are
+  accepted by the driver.
+
+properties:
+  compatible:
+    const: mstar,m7642-emmc-pll
+
+  reg:
+    items:
+      - description: eMMC PLL programming registers
+      - description: clock gate for the eMMC PLL in CLKGEN0
+
+  reg-names:
+    items:
+      - const: pll
+      - const: gate
+
+  clocks:
+    items:
+      - description: reference oscillator the PLL multiplies
+
+  clock-names:
+    items:
+      - const: ref
+
+  "#clock-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - "#clock-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    xtal: oscillator {
+        compatible = "fixed-clock";
+        #clock-cells = <0>;
+        clock-frequency = <12000000>;
+    };
+
+    emmc-pll@1f247e00 {
+        compatible = "mstar,m7642-emmc-pll";
+        reg = <0x1f247e00 0x100>, <0x1f201790 0x4>;
+        reg-names = "pll", "gate";
+        clocks = <&xtal>;
+        clock-names = "ref";
+        #clock-cells = <0>;
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..4cc274b02d8b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3328,6 +3328,7 @@ S:	Maintained
 W:	http://linux-chenxing.org/
 T:	git https://github.com/linux-chenxing/linux.git
 F:	Documentation/devicetree/bindings/arm/mstar/*
+F:	Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml
 F:	Documentation/devicetree/bindings/clock/mstar,msc313-mpll.yaml
 F:	Documentation/devicetree/bindings/gpio/mstar,msc313-gpio.yaml
 F:	arch/arm/boot/dts/sigmastar/

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c

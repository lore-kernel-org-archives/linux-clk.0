Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796016896;
	b=iHEq74i06ydF4CsbrjlCOR50H6lJzXlnsXUDbWrsAKln3vMAfcf/PeEUgG6cKbTKhwJA
	 QkqF0zRmoNdBhm+D3y4jSvccUSEd+5R5w3UtH5i1qT7lzchAqGjwgrw84WL1Ak4PwyeQm
	 OtbnRUv/YWmGXyYAcCfwZt6HtVb8mONGzwbv0Jsi5NyN8pm+mRnuUTo7iBDcSiCjhm/g6
	 Ppw+XEyNEzdhEbdToFcRRi4zswwQX0CUzzAB4FVHgFz8NyYO1vkxENTTjFSZ+VKmf5h08
	 ml8Dgp9NLLfhol4Gsio8wVHeccY/hcQgC1uFBSzu4WlmmqpGVudrh89ExWZEHWq4HVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796016896;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Sp6CeB3i+9QDnX2n7Hg+tGc0xhh4Z5/7Rwd3WHA/S+U=;
	b=H6CWJBAnaa2zJAigIekpJtXdfSC0yNs0+x4CupyHKTG1wlx2HcYIhBxnbumGEUQ8ufiV
	 05ESfVAFF1/4Okl56qu9S9V0e8LSDM6azz4o1rU2a+k9vYI+zNyFuy8E6uj7DzfIc5OGg
	 GBSB2yvelOoCqbeR/jo2LosgvNn2BhMHSHfHBRxhIDqdGjy0Nbo10Lpw6RxwaMzCPI820
	 4QACigaUPFhcZmxgPceKQcaox3Is5nWzdsSaZR5hJreYyDF2mxXGpZix7srCTO7a68/f2
	 8ZNyKSqFfyosmp5o2L2lfQns6TLo8/5uOp7z9izp6DI4/vLh8rd8a7HK9PSrQstcfKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=r0XFMttt;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDDE606A31C;
	Mon, 30 Nov 2026 05:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDDE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=r0XFMttt
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 76E9E4B6B7;
	Mon, 30 Nov 2026 16:34:44 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016884;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Sp6CeB3i+9QDnX2n7Hg+tGc0xhh4Z5/7Rwd3WHA/S+U=;
	b=r0XFMtttwevWbfFEcFxqxuwR5r8rO1FFpzApmbihox5oNB++13wn22nPMFI0TGwT1vqsK2
	226qs4mmuTcRh5HrDLNRXa+XcfpdhkaRIDqyrfxm6/qlzjnvnx9zzvPVcO0Q2LvHxZ9WxJ
	vuhE4Eqrk2BtAepbVDOxMU5z/5kUoYV69BPGSaHBxdggf/jAYiNOSdGPTOT/iBWk43Mbyy
	tC9r/2mVFPjwdS6BTKnnn+p3EXh14ClGhTSh3LCpTToinpNA3WnAwcsj9uKx+dZJBybVnm
	dTO+x1/ALMHOAJ80/UMdx+0jUUPrM96NjFJaqE2qiSZXiDX0ncGVBlCcyOr0bg==
X-GPT-Reason: legitimate; the email is a technical patch submission
	for a software project (dt-bindings/phy) which matches the personal
	nature of the recipient's mailbox (alastair@d-silva.org); the sender
	domain (d-silva.org) perfectly matches the recipient's domain
	and the "Signed-off-by" signature; there are no signs of marketing,
	phishing, urgency, or suspicious links.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 02/14] dt-bindings: phy: allwinner,sun60i-a733-combophy: Add combophy0 USB 3.0 support
Date: Mon, 30 Nov 2026 16:33:57 +1100
Message-ID: <20261130053428.253765-3-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130053428.253765-1-alastair@d-silva.org>
References: <20261130053428.253765-1-alastair@d-silva.org>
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

Add the combophy0 compatible string and clarify #phy-cells usage.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../phy/allwinner,sun60i-a733-combophy.yaml   | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml b/Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml
index 5182884109f9..9c8eb5fbc29d 100644
--- a/Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml
+++ b/Documentation/devicetree/bindings/phy/allwinner,sun60i-a733-combophy.yaml
@@ -12,6 +12,7 @@ maintainers:
 properties:
   compatible:
     enum:
+      - allwinner,sun60i-a733-combophy0
       - allwinner,sun60i-a733-combophy1
 
   reg:
@@ -39,6 +40,9 @@ properties:
 
   "#phy-cells":
     const: 1
+    description: |
+      PHY type from <dt-bindings/phy/phy.h> (e.g. PHY_TYPE_USB3 for
+      combophy0, PHY_TYPE_PCIE for combophy1).
 
   allwinner,serdes-syscon:
     $ref: /schemas/types.yaml#/definitions/phandle
@@ -47,6 +51,27 @@ properties:
   phy-supply:
     description: 1.8V analog power supply for the SerDes PHY.
 
+  orientation-switch:
+    description:
+      Indicates the PHY handles USB Type-C lane orientation switching.
+    type: boolean
+
+  port:
+    $ref: /schemas/graph.yaml#/properties/port
+    description:
+      OF graph port connecting to a USB Type-C connector for orientation
+      switching.
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: allwinner,sun60i-a733-combophy1
+    then:
+      properties:
+        orientation-switch: false
+        port: false
+
 required:
   - compatible
   - reg
@@ -79,4 +104,5 @@ examples:
         power-domains = <&pck600 PD_PCIE>;
         #phy-cells = <1>;
         allwinner,serdes-syscon = <&serdes_syscon>;
+        phy-supply = <&reg_serdes1v8>;
     };
-- 
2.53.0


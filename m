Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309444;
	b=xQ1iPU5QUdqDhh0vzhpnDYKxqKW4+7mmmxLSzMLOLUjxoT0ro/U9qM9XIuqYJx5sU7xL
	 hmlF7UQPSYPQs7/maq661oQb7D7TRlYmrc72AVXixCOgeuI1mQMHdF3neBEX34T6PJjBN
	 FBU4T3A624bw7ndx4tsurRqgzbLC8otQJgQvQJWm0/dgM+dNTsIHj46+IL5cNKlq1ZgCd
	 YKwEb/TYjas45B3+p+TGo6xxkwhld1mZafpJp9DBXNqHl2ZxGUL07ugsRxgIBolPQvrmh
	 5Wl244d8CrF8X7rq8mfOeGWzZwfTltAGXN7YgpEEJSYyGQp3L0NLNJDOtxO940k1pVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309444;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ztx9SOOoWaajpq5IQrallRbSx+Waq5Z6ad1UGgQQvmI=;
	b=eY2wbMIXitUPGYa9u03DtzFbKnccXIa8zAe7Q5ZHRufatam0N6Qs3L4VLyjlIWIYokel
	 u+Npwdq0Z7Ouh6C9e1cTBB+g+f7uzFoyS1JxZ8j5Qc3p5dje7f2/CEvaY0dyq9fFmeVxo
	 kA4ftaKyUxGVHWKvLbcAdjTm+ikkO1dcOUyt0Io1KjWlT5EIGQrH3lgLDbKVvKiUmcZLR
	 xQ0lfweqcSuPCB+lRudsJv+FkJ1Yn6NkAARVkJof0HsILZUC7I1FL3FndWJ96cP0BdWpU
	 OYdCG5qAcDrbFqm2/7F69pLL+JpLEu+BYP4B/E9wn2crVWDqZ5pKyt01DOK+EXLcnGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oXT8u4lA;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9D4606A335;
	Thu,  3 Dec 2026 14:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A9D4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oXT8u4lA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796309442;
	bh=cMe+zkAg7yS1qcuK84fWpJVff0oFso8LESm7grlSyNA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=oXT8u4lAK2jpQrhWRpyGPmsCtD5au912DqXPhJu6UCHe0utQj0+h6ojiRHIvWifRu
	 9XCHPAT7H6KYuYsmfA9rcUZUpFHseF3E/tasP/PDMOVQ/FIN3MESQgQhHX6H24Lg1d
	 dmqpcx77vB9nvXp1Awwp4Bh0nUf1iD0Yw9CIPyTSwhZRukCsbwaMcffffs5WiH01gf
	 SRHIcdctDEZDgheOyo1c9vxP73BdsTsUfJBID0kLFq6zWhJS+WazwcbO7757EaxmoJ
	 K8bDGiJQS4AJWpcAuaVZs7zYhiHYrOJuPBgrZEsOc/6alZV6mtuBMQirUlshjQ9pqv
	 eekLSCTYJFa3g==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B949A17E09D8;
	Thu, 03 Dec 2026 15:50:41 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Thu, 03 Dec 2026 15:49:58 +0100
Subject: [PATCH 1/2] dt-bindings: clock: Add IDs for MediaTek MT8196
 Ethernet clocks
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
Message-Id: <20261203-mt8196-net-clocks-v1-1-c23567b55dff@collabora.com>
References: <20261203-mt8196-net-clocks-v1-0-c23567b55dff@collabora.com>
In-Reply-To: <20261203-mt8196-net-clocks-v1-0-c23567b55dff@collabora.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Richard Cochran <richardcochran@gmail.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
 kernel@collabora.com, Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1462;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=cMe+zkAg7yS1qcuK84fWpJVff0oFso8LESm7grlSyNA=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrEYHAvPmq/eHuCuoiY6QvKxklbQoDCPnb74sGN
 JosDs4Ez/OJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxGBwAAKCRDT67WWa7mR
 ljmtD/9sRLmpZxZfX71bylDBIfKIb+p98xPowAfO6mX63TMCNHO4kRqLyEoSoD1Yl2bGtPxsxPG
 f12l8IArgc2A2g1c5KWQhV2n4bZbE120qWPciontRUCHfHVgTshfo9Qt3UjH5MdR7XfqHBnn7wH
 bmc9kaInP4Cbk6TQYxK51R0rzYK+dxPHgvDSK4VJ9gadx7EG6j2rplGtjb9G5j8Gj1FhTD4EOX0
 +C7D5UFpWcKeD9IcTfQluPgoKYTHijh7OOJexLWpRBIizBN/kmk+/qis/5/539fR4CvG1palAgn
 JJB2De68U6eWQsVu6wSavcRnB0Y3AG1OEcaH3Wa8qQh2MlQpF1rTRBGfheiRSKlczGN9fK58W/a
 JtGQe5iVY8gnSalepkxUV07iO+pK3MWImJLW+QqPJzh9KgCTI7pci40YNnbEGgU8s+pKj6oDpcu
 wwLb0dGuKvT9JEoZpDfv71tIRIixMaZNa8Aab2xH0J2EzhpfWqihc/olge/4gB16tWJEPGeYIO1
 AIyQ8tvCVcALEXuWWER76UIF5bzkkC/wEb5b5wTNCpfIoURB6ERgTJ4/vqJ0YRbmyFKcFFT9p9u
 iF6njtmc8b+GXVIePOIGzvn7cBno5Rm1DqErLVlc/R6sd4eA4AnL0T3Z8qOflKlcoXPL4+wWkgB
 QU+1/b1L7DXnOkA==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196

Add the Ethernet-related clocks found in the MT8196 SoC, as well as the
missing fixed factor dividers those depend on.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 include/dt-bindings/clock/mediatek,mt8196-clock.h | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/include/dt-bindings/clock/mediatek,mt8196-clock.h b/include/dt-bindings/clock/mediatek,mt8196-clock.h
index ae0946ab7621b..498de4d43b5dd 100644
--- a/include/dt-bindings/clock/mediatek,mt8196-clock.h
+++ b/include/dt-bindings/clock/mediatek,mt8196-clock.h
@@ -140,6 +140,18 @@
 #define CLK_TOP_OSC_D32					127
 #define CLK_TOP_OSC_D40					128
 #define CLK_TOP_SFLASH					129
+#define CLK_TOP_NET1PLL_D4				130
+#define CLK_TOP_NET1PLL_D5				131
+#define CLK_TOP_NET1PLL_D5_D5				132
+#define CLK_TOP_UNIVPLL_D5_D8				133
+#define CLK_TOP_SGMII0_REF_325M				134
+#define CLK_TOP_SGMII0_REG				135
+#define CLK_TOP_SGMII1_REF_325M				136
+#define CLK_TOP_SGMII1_REG				137
+#define CLK_TOP_GMAC_312P5M				138
+#define CLK_TOP_GMAC_125M				139
+#define CLK_TOP_GMAC_RMII				140
+#define CLK_TOP_GMAC_62P4M_PTP				141
 
 /* APMIXEDSYS */
 #define CLK_APMIXED_MAINPLL				0
@@ -379,6 +391,8 @@
 #define CLK_VLP_APLL1_D8				46
 #define CLK_VLP_APLL2_D4				47
 #define CLK_VLP_APLL2_D8				48
+#define CLK_VLP_APLL1_D3				49
+#define CLK_VLP_APLL2_D3				50
 
 /* DISPSYS_CONFIG */
 #define CLK_MM_CONFIG					0

-- 
2.53.0


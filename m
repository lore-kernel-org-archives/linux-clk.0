Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310605;
	b=mGmHUvYadXdNRkE4ywpk4mZI2n+wQA0s4oTlTj0koS655NoJEYjMrWAufs96GDM4HRtF
	 EhUGuoopHKJt0oHkfO73oU0VbhV3tmrbKnyO6WCaBWKbTrgM7WCpQ03PTM6K5SjWW35ry
	 wmPgXTFEx0u/bR4FjGQ0MSNmy0JF1IdW0tr0Cqjl0k+6aFh13JA77kt/WgMEBAAQb44z7
	 nLH3CqO8HAf52lMJzKa7VP0iSpt0DxK2RNJ/LTZ//JC/yWxB0e3mDl4svEs6aiMWAgCGw
	 VpmCusNPz5j1d+L4KIw2GIt5Hy1LoMQg/Y2/RW0eLgAofis6OznnukyWWvOw2IpyGPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310605;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 X-Hop-Count:X-CMS-RootMailID:References;
	bh=02ADbsw4YNSwt/s1AHKfF03OyKsiJOwiIIj7Aa2E0Ik=;
	b=Ffb0F7tAIywczwUY/bGoIwbfYln4iPGOxNd7yGYAnq0rn91pArXTm7jVF5Qmkr/e7ZAA
	 Nw5SunxeJcXpBe4f+SJwqKhCzEMiKzaCYLrDluzR2R7X7urqYFUHdfv3IvEPiRuhQxvIs
	 nN0wEoLP2hD9FHasvUKeTV8Wv9V5txrgWiflBBs/4PVegInoGzriLMVYy+r8Zsx6HBH2I
	 MJUAbyXhXv4+bp7nCHDGjzUkxylg19lNVeDFcjVF0cHQSMPjSRUr0RdIEaa4RA6rDAOmb
	 ccLMRYjPCoNAx2R1WSxA5/FR8T9KaPlMeIo01FUFa4TUuopMsrV2bH3spy1oYdQFpUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=QzJ6z1Iq;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0913606A339
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 15:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0913606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=QzJ6z1Iq
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261203151003epoutp010173b07924cbab181c948d3f17ed070d~txvnxW1Cz2250022500epoutp01x
	for <linux-clk@vger.kernel.org>; Thu,  3 Dec 2026 15:10:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261203151003epoutp010173b07924cbab181c948d3f17ed070d~txvnxW1Cz2250022500epoutp01x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796310603;
	bh=02ADbsw4YNSwt/s1AHKfF03OyKsiJOwiIIj7Aa2E0Ik=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=QzJ6z1IqlLuqkwnnqBAQEvAhZAMCfHU7BcoszujpJbOizgR4lSEceyOhjD9qm2Js6
	 ZonKAKUrkEeIdQ9PRvwTmqbcoIL+E4nSrUXE2u23ulWzvA5X6zjUxy2IZyKaDAzgjY
	 WKda7rrT8q/TQ9C4dk9pMRkwp2IYP3tHcrFr7yHU=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261203151002epcas5p1ff75d293a2c120a010b9f628dc61dcb9~txvm_368q2091920919epcas5p1k;
	Thu,  3 Dec 2026 15:10:02 +0000 (GMT)
Received: from epcpadp1new (unknown [182.195.40.141]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jgJ2f25yvz6B9m6; Thu,  3 Dec
	2026 15:10:02 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261203145317epcas5p257fe406f5042dd691870b016cf6185c3~txg_xIVHQ0962409624epcas5p2j;
	Thu,  3 Dec 2026 14:53:17 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145313epsmtip145e3c484a2f43f2ab2f35ac575967d89~txg7zjA5u3161331613epsmtip1Q;
	Thu,  3 Dec 2026 14:53:13 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com, Krzysztof Kozlowski
	<krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 02/14] dt-bindings: clock: exynos8855: add peris clock
 definitions
Date: Thu,  3 Dec 2026 20:40:34 +0530
Message-Id: <1653986196.21796310602279.JavaMail.epsvc@epcpadp1new>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203151046.1562399-1-raghav.s@samsung.com>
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
X-CMS-MailID: 20261203145317epcas5p257fe406f5042dd691870b016cf6185c3
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261203145317epcas5p257fe406f5042dd691870b016cf6185c3
References: <20261203151046.1562399-1-raghav.s@samsung.com>
	<CGME20261203145317epcas5p257fe406f5042dd691870b016cf6185c3@epcas5p2.samsung.com>

Add device tree clock binding definitions for CMU_PERIS

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 .../clock/samsung,exynos8855-clock.yaml       | 21 +++++++++++++++++++
 .../dt-bindings/clock/samsung,exynos8855.h    | 18 ++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
index 486b7347ad44..53fc8040e173 100644
--- a/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
+++ b/Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
@@ -29,6 +29,7 @@ properties:
   compatible:
     enum:
       - samsung,exynos8855-cmu-peric
+      - samsung,exynos8855-cmu-peris
       - samsung,exynos8855-cmu-top
 
   clocks:
@@ -73,6 +74,26 @@ allOf:
             - const: mmc_card
             - const: ip
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos8855-cmu-peris
+
+    then:
+      properties:
+        clocks:
+          items:
+            - description: External reference clock (76.8 MHz)
+            - description: CMU_PERIS GIC clock (from CMU_TOP)
+            - description: CMU_PERIS NOC clock (from CMU_TOP)
+
+        clock-names:
+          items:
+            - const: oscclk
+            - const: gic
+            - const: bus
+
   - if:
       properties:
         compatible:
diff --git a/include/dt-bindings/clock/samsung,exynos8855.h b/include/dt-bindings/clock/samsung,exynos8855.h
index abd60dd7d077..2a86a2883445 100644
--- a/include/dt-bindings/clock/samsung,exynos8855.h
+++ b/include/dt-bindings/clock/samsung,exynos8855.h
@@ -335,4 +335,22 @@
 #define CLK_GOUT_PERIC_USI04_I2C_IPCLKPORT_IPCLK 92
 #define CLK_GOUT_PERIC_USI05_I2C_IPCLKPORT_IPCLK 93
 
+/* CMU_PERIS */
+#define CLK_MOUT_PERIS_NOC_USER            1
+#define CLK_MOUT_PERIS_GIC                 2
+#define CLK_MOUT_PERIS_GIC_USER            3
+#define CLK_DOUT_PERIS_NOCP                4
+#define CLK_DOUT_PERIS_OTP                 5
+#define CLK_GOUT_PERIS_CMU_PERIS_PCLK      6
+#define CLK_GOUT_PERIS_SYSREG_PERIS_PCLK   7
+#define CLK_GOUT_PERIS_WDT0_PERIS_PCLK     8
+#define CLK_GOUT_PERIS_WDT1_PERIS_PCLK     9
+#define CLK_GOUT_PERIS_GIC_IPCLKPORT_GICCLK      10
+#define CLK_GOUT_PERIS_D_TZPC_PERIS_IPCLKPORT_PCLK 11
+#define CLK_GOUT_PERIS_OTP_CON_SUB_IPCLKPORT_PCLK 12
+#define CLK_GOUT_PERIS_OTP_CON_TOP_IPCLKPORT_PCLK 13
+#define CLK_GOUT_PERIS_PWM_IPCLKPORT_I_PCLK_S0   14
+#define CLK_GOUT_PERIS_SPC_PERIS_IPCLKPORT_PCLK  15
+#define CLK_GOUT_PERIS_TMU_IPCLKPORT_PCLK        16
+
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS8855_H */
-- 
2.34.1



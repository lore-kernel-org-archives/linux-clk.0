Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114054;
	b=fNDsscc6ZtcwuSEQgylKFw6X3q1iGvw0mfu2xN9e8StfV+bStaQ7mLZ9eI+xoD0RtInq
	 guLWE9Q9no6nQJ7ip0P9HnjFsov2uhrkaO11o/0Ine39yiRbBSUWnM6PszhA+GCV9iqz6
	 k9BP6U7rHOp0zdXyuh+bDCFXjTL3GKglkEAoi2mluAhKN56/lA+k0qIJfgqdiSw2Vk+rW
	 vd6iXWMmtJKY8QScLSc1tB8dNxeRQFOr9+5rw5Xzxe0PGgou4OIcBTbyPBtIJxp7rtN0d
	 B6+KRtHO3FoLZrM9R41JdxVpyLrl5Bs2ACrTl0vDWkwTqnd3NmO7xVKqfoI5oEFYgXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114054;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=BQ2sUEZMKfCslqxbcKg+sk5wkYRMCyR7W5saMz91+rE=;
	b=zs2xziR4N3pRJAY+fZC2L3it3rchBmlTA+ShRQG3EgELDjCJ8ZPm9Y/6zBCyosub6JC1
	 UNgK6EAsqC8xuwmh78S5FdQE/wkG1GiyOOgcRA5l4XSfUVVdnYDfizfA+f6Njz5oU0vxk
	 6dmyxKfoLNkcFMSkVQVsBpofSf9+mHo1A4G0VyZdCu5OBBsBoGGcPx9zuHDzlLKdEeqFl
	 5K/OxmsrWWlbch501akOSVTwz7FduqvVmWWsAi+XgFP9/ySmz2Rd3HhRh7vIWhxMxmBdW
	 PAU8ERHrKtxik1nmHxMQLKfYwET1xldy8S0qZYz1jx8OH0Qc+hrtKHOD5NWNyvY0JBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=OROaA1uq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.6
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011006.outbound.protection.outlook.com [40.107.130.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0250C606A338;
	Tue,  1 Dec 2026 08:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0250C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=OROaA1uq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DahVeF/caFtREo08+eGhvFuVJVqoHNcTXZixy9Jn/mHXi+l4e9loGVgzf4BOZLKHpYLxnJPQkqoDJP00tkMqx7V5TQuFEjx0eBhJROR0ozNKbs3shz0n6eKcDOored1Pwx5NE+Nt83RsQKaj/7Q45Zu82A8BPsnLkB/qsV68FvK8LkvH2oN39lyszF+3Cz8YSTioBSan4Ap07in6U6eEMqGF17C6CKL9Xna+WKT3yqq+sYbW9zIMhxTiaz2hfriXXeO3/e9tIhaKYE03rbJos0usmg5lXP6hycsrpY6yuqF+I9xm/NxqPz5USu38ymUHbKjL2DtNoBJcp6HwU9mEmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BQ2sUEZMKfCslqxbcKg+sk5wkYRMCyR7W5saMz91+rE=;
 b=n+gR272FigYAYihH1HOu6gwZQEWLDD+AyrUqHEvMVx5zoqm5cqMFFnl1XnZitO2Xn340OtLFsfmhJcIx7zhCq3yCWg9WE8bugw2MPkFpF2yUJS6jhKWVItmiLi82dQ+Dwibho/XuVHTwEHmea4oFEK0wFG3VkZxLH31stRFQnhCTyZbntv0PVKDPL0jTafOlaY5zO3IRd4P4/JKKC891hW0PV/5Melq/40NyIBIpaAYLZait2q+lhCldHgO/cSG0ekcPBbappz3LFHXENk7nksyys/qJjRnM0FFCHfVEDD83CETww09ky5RFyOLuhC2I72SMkYyHHUgl8gmCdzyNqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BQ2sUEZMKfCslqxbcKg+sk5wkYRMCyR7W5saMz91+rE=;
 b=OROaA1uqkUU1xuF3J5Z0798j0lUlOysqMpKRrUN3N/qRyPPz3t6KWZ2znaJoBs8MRUiXh8I6euh9IDkT+NHmbjkKB/Swk3f5K3EOEViMVkGf0WWghFTjSoQznLSbQ7g7K9LkouSy0d9OVCzSBBO8bcmxAPheSobNZSYlrCSPLprr4zJ8WBYppA05/QgyigKZU6UMh96FR40a5VUZpGxgvzJRG1PHWJpkICWNzQZE57HpNlXXmfhl7d0iFgj+XZ89UgNFvG5Ear/R4HUJGuE1ZGy5cWzEuPhE/bZoWipuTyHhctkNvgQaVGTWOf2N2oQTECFZToX0nqYy+JVmgNq0YQ==
Received: from MA3P292CA0012.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250:2c::16)
 by PA1PR10MB8587.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:442::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Tue, 1 Dec 2026
 08:34:07 +0000
Received: from MAD0EPF000008B6.eurprd04.prod.outlook.com
 (2603:10a6:250:2c:cafe::52) by MA3P292CA0012.outlook.office365.com
 (2603:10a6:250:2c::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 08:34:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008B6.mail.protection.outlook.com (10.167.241.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 08:34:04 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 09:35:07 +0100
Received: from localhost (10.48.87.14) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 09:34:01 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Tue, 1 Dec 2026 09:33:47 +0100
Subject: [PATCH v5 1/5] dt-bindings: arm: stm32: Add clock inputs to
 STM32MP2 SYSCFG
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
Message-ID: <20261201-ups_mp25_clk_syscfg-v5-1-aaf559bf6c15@foss.st.com>
References: <20261201-ups_mp25_clk_syscfg-v5-0-aaf559bf6c15@foss.st.com>
In-Reply-To: <20261201-ups_mp25_clk_syscfg-v5-0-aaf559bf6c15@foss.st.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Christophe Roullier
	<christophe.roullier@foss.st.com>, <amelie.delaunay@foss.st.com>
CC: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	<linux-clk@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>, Krzysztof Kozlowski
	<krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796114040; l=3284;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=hyU2WRgSQnm+/MY2fC56QxzyEwT0faLA3TJn3zGKYRQ=;
 b=iSHJoU2HL+ifQZaLfhMgcu0Hp0SWTBa+VPkPvPlzU7VUSkXp/jp3q88N6e8IG62ml1GqbcHsF
 rBMn/FP3bkMDAtiBozBS2/5yC6Gk7fk1YJIaQ0QIX8VpAJyvgpDB/4h
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008B6:EE_|PA1PR10MB8587:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f8f3b6c-7650-44d4-1b62-08df4f85dbe0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|82310400026|23010399003|36860700016|921020|11063799006|261022105027099003|261028144727099003|261026140227099003|10067099003|261102123227099003|56012099006|261026121527099003|261021123027099003|261021121427099003|22082099003|18002099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	wEMk/R1ytN60Gw0VbrQCgqpEtu2ZNS5eB0068UqC2Kc6UGf51zLWXgUqgv+MmstVy4zKps4LoWuXE/nbPz/mJKzFcQ/rsZivDcGv0C6WjFV+w2d4rDIuWC5GBlQuM4I9X104rTRMMTmoBOuY+mPv894F3wrpFybgX6VK8NQIss3TUKrcSYvPnSsWPXCtsytDD3Y1sJf7vMxn4pVUZ9BAMmzZJOwc41TnlSIANFrUTdVzUCls7LYyXOtGuAup8aEbgIAPr15RJJiB+Bd9gKitpMbCAnDOb+Pnyuy1WflwJpTZ27XbGLKLYzy901fDltxe/6O8ic4/t4ofsCC9O3a9SzE/j7YOaQn2aWFQ4cLwwHIqci6cC9vcQrOOUZAzGqpfQu5uaqouENTHIWzlCxfsb/HxF4A8nKZardcKYB8jdmy9huEN58VUnb0vhYkH02XrA2DAuFJjH+/F046cL4L2vO1CuTrG1ijWu5s+76BxAT+iv2sc7amrw9XnaENK23JOhJzwM25agwn0olDaHwlZ+lvP9j9ZXmshfblBvaCeIIYGDaS6Sf7zxAGXIkn5WDWmj9oBbD5OF7y+reCtrj58BST/jbF4OjLlNB/z/wxgSE60Pw/m/Eoofo4OJ37IfW14oBDNyGRofFPmyaLeNvTAeOqtKkJLvyTcD/M9mXrtVGdVCacIyIO5eV5fUmc2+Q0vqe3BBfkjX/vSvdN98TJTvyjrFwe7KfXfHIk5fg9+qLGlRDulih0Bp1FrfQ8VE1XZ
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(82310400026)(23010399003)(36860700016)(921020)(11063799006)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TmDxJ/l7a2Y+i1M1VK8jCyyQvzUJCBnunoIcoTAGLYNAgBoinU6GF4cxb3yarYYQRd4OERwPzwIe6upoGovtIc8abR63f7Ys/K0YZ9+rBi3nZFvAuCPwYhDgwICKx7kpsJ2VRrLHLtMTBQBOWa8iC7+2k5Fjz0xxiLSjDQebL+H5HgtfCULokrKUM6EjfYh6TQx/2dTzqVFoaOLOTeMh2lfPYL4QNEp4jpFlTez4eXR/Gv/EVlFYybcwBF96Ntt3DQq4g+tigPWYKSONuRaFNSxIUKZqeVid5w4LE+rIGEzeVHofnwn9BwuTrUkNdULh+6gk+ZbMA+nzrE6ECR98LIK+SV2BvIbSeJSVRzsduisGbunYNa91I4z4+UzHMw44j2JqRvpyWcAFIHKLERQLbK9DlcdnhBpBpdCRp4TspaT14cOSTe3lieiDseQaIBgc
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:34:04.6904
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f8f3b6c-7650-44d4-1b62-08df4f85dbe0
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008B6.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8587

The SYSCFG of the STM32MP23x and STM32MP25x SoCs is the provider of the
LTDC pixel clock, which it selects in its DISPLAYCLKCR register among
the LTDC kernel clock, the LVDS PHY pixel clock and the DSI PHY byte
lane clock.

This clock is only used on STM32MP235 and STM32MP255, which have the
LVDS and the DSI: the LTDC of STM32MP231/233 and STM32MP251/253 takes
the LTDC kernel clock directly. As the SYSCFG compatibles are shared by
all the SoCs of a family, add the "st,stm32mp235-syscfg" and
"st,stm32mp255-syscfg" compatibles, with the family ones as fallback, as
done for the LVDS of these SoCs.

Describe the three inputs of the mux with the clocks and clock-names
properties, required with these compatibles only. The existing
devicetrees thus remain valid.

The LTDC kernel clock comes first: the SYSCFG node being a syscon, the
syscon core takes its first clock as the clock of the SYSCFG registers,
and the RCC always provides this one, while the LVDS may be disabled,
which would defer all the SYSCFG users.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
---
 .../bindings/arm/stm32/st,stm32-syscon.yaml        | 40 +++++++++++++++++++++-
 1 file changed, 39 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
index a559f8b03b84..2a3c0ce90391 100644
--- a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
+++ b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
@@ -25,6 +25,14 @@ properties:
               - st,stm32mp23-syscfg
               - st,stm32mp25-syscfg
           - const: syscon
+      - items:
+          - const: st,stm32mp235-syscfg
+          - const: st,stm32mp23-syscfg
+          - const: syscon
+      - items:
+          - const: st,stm32mp255-syscfg
+          - const: st,stm32mp25-syscfg
+          - const: syscon
       - items:
           - const: st,stm32-tamp
           - const: syscon
@@ -34,7 +42,14 @@ properties:
     maxItems: 1
 
   clocks:
-    maxItems: 1
+    minItems: 1
+    maxItems: 3
+
+  clock-names:
+    items:
+      - const: ltdc
+      - const: lvds
+      - const: dsi
 
   "#clock-cells":
     const: 0
@@ -62,12 +77,35 @@ allOf:
             enum:
               - st,stm32mp157-syscfg
               - st,stm32f4-gcan
+              - st,stm32mp235-syscfg
+              - st,stm32mp255-syscfg
     then:
       required:
         - clocks
     else:
       properties:
         clocks: false
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - st,stm32mp235-syscfg
+              - st,stm32mp255-syscfg
+    then:
+      properties:
+        clocks:
+          items:
+            - description: LTDC kernel clock
+            - description: LVDS PHY pixel clock
+            - description: DSI PHY byte lane clock
+      required:
+        - clock-names
+    else:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names: false
   - if:
       properties:
         compatible:

-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317919;
	b=lXwggn4yhZn3Z4e3ZcmgzGlGvuc0kWVWGJbojzHiKzYuv3rP0HgrfnlrgoqD4cRY7yTC
	 qoEbP75CFor6CEnRQSfA+8J4+fSs5rJQCxYBB1MkHv3tp7ERsNhuPgN8UMBZhtYLzBORn
	 pf8hYPiHDZrtSGqBff2dp1ZZASHV/6dWhumqO9Du4Pld/rujm1I32yV/ee8Y2On4/VXNM
	 xsaZo0nZ0uX0GNfP/5yP9uLQ7DwkAxsp+1piYwje235hNo8z9Gt4LjgaM720xYk6XR04d
	 PT+bmIqMSbPkwDrukQoPWxh3FaXg4gjzz7XjUJ5wCKi51iN7/P4XkBGINHwktIuUvcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317919;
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
	b=dJgYENWzodQpPi+FYUl0zv95GfZI3bQoDxywVdelE5dCOvgKHE5wA1MCFC/12KFFz5sL
	 s/j7ARWGbs6d8cwyxZZi09Su+TVMDTgPHWHrVaGp/HtAleAe0qGVRQhZxhns6/30/NEDT
	 zv4Tee5By9e1lL/WSeD1Ukbrv/Z4Oh+eRkRcDugJNRuinGJduWIImdCDPxQdk7JQgSE3K
	 55y0TF1/c/kgzLIWd/XtOJrTfSi3qqVURlySmyGJse1HHloTpMg50FZ5o3pV5XhUq+FFg
	 ZleXfteNP76IdZREPrJPa7ktA1pEkfN6ym8jd7IpY8UWMuVPnTPi3rnckjDAWxqRdcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=be9m12p1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.28
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011028.outbound.protection.outlook.com [40.107.130.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F473606A322;
	Thu,  3 Dec 2026 17:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F473606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=be9m12p1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E/wwwVHdWPhR4RyCKsOZ9pjUICVbXDmMkkgy4GhBIMq0A5LB7KLN9iBjzU4toRcsU6SPPLxYq9AmWt3r6k63ns/3M4kbSfhxVi6zLFKXVOXT5VN8q/0OE9d4lkAp0VswZVDY/EUbC7vmu8CsQPG9IFaKSAnki2/uayBWVXkObA1/zrdxjKTVPSv9Vcrs0Mg8d805VBO60UToljD6ALN6lXmf/g19eb9oWlZ1KFU7bEoC4uKj4D/70BLhR/pmI+Bi/vmTNu1otL+wTI+xyxC43CbCiO6yCzY144nqzMGmlMIgss7arzr07J0Sg8LHEm98KB6cOLKOl1Hm5yXazYncWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BQ2sUEZMKfCslqxbcKg+sk5wkYRMCyR7W5saMz91+rE=;
 b=N2uhrYd2Azl50zkE2cyplb9HUsA4AeqgP4Z7EfeqNWYQGbuXzn/v6363Qe5zoFcivFwS+zznXy1uVL1RiM6Z3gnagrQ52a3IYFk2vpPBwwaAaEW1+/3yD6lZM6KJxwgoaTzxUhcw5IPrY9LyQ0nuttbIINY+x0zzHQjBlrsIjcxKvhNyLLQr+AQOXqK6eDVSOoK4Y37GNZXNjXDEWjd2YpYeizsvkIE8gKwmBjP1Frhzirzu0nuhmi7q/bF9B8sEO6ouXAoSrYalLvDFsbYqSCh207YUlstPpU6opolqlP0iYZ1HkvVFhYcwzfmVw0jnJAYQ/EkBAuDFovj8APVWlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BQ2sUEZMKfCslqxbcKg+sk5wkYRMCyR7W5saMz91+rE=;
 b=be9m12p1iSt6kGrRgvOv7wO6yhGj3NNDwhIvmn2fbVCuXN7mxf1qwbsxffmW2LEhrXIvQVOS2ZAnooWTv/uvp4weLnn+3mz8M9RRkHPJ+Loua7dZayS2rEM94ehM/0ZPnabUf1Kw8xv5Lo8B4Az84Um8VgbwRCapTtgRhrvNWnI5GuDPBwwOuUjLvZQwDsfK9l0uPrRaEXpGGT/OTr2YzZwZ2p8M79Xj7M5d6sugNy4so8c7fOx2jJWyHq23mt3XoT0s3k+paiur4OBieGDo8d7QyubRjdn0Lp3lWLJaO7St8eIh6KM/bBO43gH2JtjCcrisrHYNmXXyzqWQbTt4uQ==
Received: from AS4P195CA0054.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:65a::14)
 by PA1PR10MB9033.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:452::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 17:11:54 +0000
Received: from AMS0EPF00000569.eurprd02.prod.outlook.com
 (2603:10a6:20b:65a:cafe::5d) by AS4P195CA0054.outlook.office365.com
 (2603:10a6:20b:65a::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:11:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS0EPF00000569.mail.protection.outlook.com (10.167.242.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:11:52 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:13:12 +0100
Received: from localhost (10.48.87.14) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:11:52 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Thu, 3 Dec 2026 18:11:39 +0100
Subject: [PATCH v6 1/5] dt-bindings: arm: stm32: Add clock inputs to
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
Message-ID: <20261203-ups_mp25_clk_syscfg-v6-1-76d65d1b811d@foss.st.com>
References: <20261203-ups_mp25_clk_syscfg-v6-0-76d65d1b811d@foss.st.com>
In-Reply-To: <20261203-ups_mp25_clk_syscfg-v6-0-76d65d1b811d@foss.st.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Christophe Roullier
	<christophe.roullier@foss.st.com>
CC: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	<linux-clk@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>, Krzysztof Kozlowski
	<krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317910; l=3284;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=hyU2WRgSQnm+/MY2fC56QxzyEwT0faLA3TJn3zGKYRQ=;
 b=G7rBkIQ0IwTLLOEzt7YwryDRfK1eBfe+UujK6yKWz6mOen0+bwnK0/0neFrwffVfkPzH6L7uT
 PG+XWfbMvbODO28ufvnYx+rBdOZDu+bDLSTNJT9gndP0jZvC0A8US0d
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS0EPF00000569:EE_|PA1PR10MB9033:EE_
X-MS-Office365-Filtering-Correlation-Id: 16c5e57e-cd38-4ba8-15f6-08df516086c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|82310400026|376014|36860700016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	dZ1/AbO/tumXJNwOv7duZNeKxQ4WYgJIgCo3Oe3fd7AedzumSiO26V4y7kj/p/FyLiYNj9bmHbukIeuz5Ojf54HN8r3f0RMh3t7ve4l0/FnP37cJ+dHYMNiT3ouZtEj2zT0EyjuX0qbro00hu7AfpucpjCHWlWd9/NAaZD/wlKmiA0sFNDcmYiksxk/ALtFf82Pw2w1V0/JhEw2jromn934YPYrT8BDOAWpR8ZKOdksQkWnsTXqJsFMtamYYRqUZ8gkAOxt+8iVMFFuURD0uD998EZX11LWcSyPwjOttDybDAH/A5I4O6bHnTQ3C2l+k9n8RXdQ5Faiw3E8AhyzlSghSB+uMTkGHKt597Pgjufjqwbu9un/bhojEbauezxWmrRw25llv3HkaEeEyirBQNgIWSBh2hanP36scy4JOTG8/Lsa0sJeWVaw8qUsIRnDiFz5wU3Bl8XAtBqps5+e38B9A8SRuYFcCv9tRDAc0DT42fLJLvBpBCZ9omXU4iOKoh/BGfi8dGi0XLA/ZjfPphMQRzScMpmT46AKZuUCbHMGhAUJnzhGWGFJ1ob9ttHoTxdV775vImdDOA75icwQnXDKOLKqijI5aWjgleG5yZk9mUjFrTrFomiaf7bk9lIS1YEx0fuN8fOrs8gbu0xi4BGmu9FXEE5OF0lkIXPTyoeXfVGUBcIVEE4CWl+WqtYaohIClmX5EsrF8TGElbpx29g==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(82310400026)(376014)(36860700016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WHe0e2oFce0dmm0HoBRQwZvPzx1ghE8CkG7xGq+XtH01Y4oiMgYEaoTH5kWpAk8d/ypUo6fetJDDZDo35YAtuxiZ/hbLE080tDbNbMMqxRBa5kQBzNuvcb0mWGFXP8zTT3N2K86BzMMufO+05E9QwivCKVFj0iC+E+8YaIkwgdhx/5p8ZOVaJAlmEsMYmZ718JBiHoYI+GEbALtl4JT+7tw6UelNDLHUrjYF5NSbtKp4NwDYmltJBUz2RsiRu8p2Wcl7V0InVTKqDl6Z7yknK0QgA9n03YWyR1r4pToHTFVbSz6GThZXOwcNRkQrmhGWsTGhaWdCfpXiYu9DPC00UphUPt2podcTStKU7c2Ajem6bYdEWpi1Zs7bJZlkrghwQuq3p9Y7FD1/dp40osc/zmwOa8nxj/LulKLSsCbs8SUzg3Xd8OH3xFgJLXv1145d
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:11:52.8521
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 16c5e57e-cd38-4ba8-15f6-08df516086c1
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS0EPF00000569.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB9033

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


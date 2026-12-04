Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390578;
	b=0FlNJQ7Bokg4oHiNSlnJtL57XGHtnmIfCT05gNmdYx7wyuoXbQ5cdmDmEdZtXA9/ORzk
	 dkzM1M0/n2qCTMedbj4BZI+wyEy6AJ1F19uwbpTU5Bzp/26bPDoQHFSpX0MBzCrFivZHE
	 G4RktHTKDo8XLyxBeNuCs3ZkYVZaiIEEJ/tXtEb3A4CoUzXNpD0fror8gElwu5zRyc4mr
	 4HrfCod1r6crGmCDxqckyatQXQHLIQENlSrvVm+cZ7weY6xQLUQr76UBPGK3ZvlPjppxD
	 q/sOhq5j1u3l8LwIe1pD3nl/aaydwD6Ju0A5yknhx0EyZ0N/ep2FlQVKrXhLgcZqIYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390578;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=UPK/odcPOAcRCFAk9RkNSMSHtY/1BokE5Nk8SlfKbDQ=;
	b=RTMOOV7k1Dt7BakIrL8BU6CI1UPW9tPAh8nb4dmBHXiWc4LnNlQBA96i9RVLg5h7n5+l
	 1KBtiC7lg86xuS6IJAGiMtarhWixSVnmBs1nhJkmZJN1iHZXsFgke9oUUNfQV8yBaBARv
	 TT2eT7griioc9Oo3eQSHATGX49fOGX88wTzWG/4VeH3Z/H5z1Bow6OJ+X5bRBNO+tDREU
	 u8+gbDw0fTrhJaTIOs1Fdr/24+kayCHz/wkB3Dn16cKhDnGqkhdUbvb6fGxRjFVuK/9uv
	 OMl7xgxN9b1lChNxHTcikKDpEj17pkUjNIWfs1Ue4icUNq0qx8cCfUsp0tYGFMhXwvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fpX26FBA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.17
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011017.outbound.protection.outlook.com [52.101.125.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE6D606A337;
	Fri,  4 Dec 2026 13:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE6D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fpX26FBA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WnGtRtwJ35LKvxeoRI6C0s68hKHJSQ/exrxZoKUbYKQzWmBg8beQTRfO81Y75ecuFmV71THPztRqkoQ6omr6JonGfJNyPaQ2haU00XoA0WsdduSKYJZup+qx6xnBkMk4Ube7SYDMhAtbnlmlcfaBA7S+QlWs5GN6LmxQJBynnwoNdwGMROzimf8O9MQGBenoOzkK5syNQMTagiXZSPrhZgcosxCG8yTxDkm12QWLtHd0oRaDvcxFe9/Nqxy598K9VH4XcOH+bIOWwmMeq2S+/mhG7WhrcIuwnRZcp5Diz9+Ho8BrRuqK5xjNj8JPqSAttV3c9O6tbNrDAUM0IvF63g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UPK/odcPOAcRCFAk9RkNSMSHtY/1BokE5Nk8SlfKbDQ=;
 b=nwqnTcJj8ahXHDs2DwYG7ReKB4BKVYwejaut62MxHj6/aMT+omV/qpyzmYczLhHUqpF3ydbT5glBlFtwt8DKfJid1OIT4cx8HRuTx1P4WC9sXJPizMjhSK83kO2hMMc21kjJMKv5MItO7TickcOfM0YpLRux2+SMJdZoFgtEKsS0cAMLzgKMRvhS8jvWXVReDJEqVrwQajaJD3OYLyPDAL6GxhEglQeT+VxX9t+NsICVBE78ZEbPPBSMpB1j4w1O3VZOkdRblAWj4u61C5z06804TEHe1OLXB4C/Tla9GyQhLkQhEup4N3zWQJ/uqplbLgQjJyV50GgGj+bhfUnZNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UPK/odcPOAcRCFAk9RkNSMSHtY/1BokE5Nk8SlfKbDQ=;
 b=fpX26FBA1A/O4y/xd4FVvon9lQnhDiAtuL5usP8EzaK2rn9ahkhbMx1MUw440jvkNzKfGyWQiIRNvQ4BTbl8sWoV5UvzTDafU1B3z5L+9SVKrqdgFy97yWlc9M5Mpm6SHClonTPeya9HkzJ9qd5andZNu71/FXjN2M5TwNfclmA=
Received: from OSTPR01CA0031.jpnprd01.prod.outlook.com (2603:1096:604:21b::17)
 by OS7PR01MB18539.jpnprd01.prod.outlook.com (2603:1096:604:4c3::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:22:54 +0000
Received: from OS1PEPF0000D213.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:21b:cafe::26) by OSTPR01CA0031.outlook.office365.com
 (2603:1096:604:21b::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:22:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D213.mail.protection.outlook.com (10.167.240.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 13:22:54 +0000
Received: from [192.168.1.82] (unknown [10.226.93.179])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id EF6353000226;
	Fri,  4 Dec 2026 22:22:46 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Fri, 04 Dec 2026 13:22:03 +0000
Subject: [PATCH v3 3/6] dt-bindings: i3c: renesas,i3c: Add RZ/G3L support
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
Message-Id: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-3-f502c6f6947d@renesas.com>
References: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-0-f502c6f6947d@renesas.com>
In-Reply-To: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-0-f502c6f6947d@renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796390540; l=3256;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=//LwlGyryJJrB5emz32zH7/HKHQ+pyatCSNr0Ayjbhs=;
 b=fAqaPPHBnoTQu28SVfm3lPVvbkujMhYmC2KHINABZLYH8SdXu1lMdunNAKdkVCOD8yCnuloFY
 DvQnJ8TuJdYDjkAlT4qhoW8gAaXJq6FrxLlmuwuuHBvQpDLNgjMtj+I
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D213:EE_|OS7PR01MB18539:EE_
X-MS-Office365-Filtering-Correlation-Id: 23fb6ab7-e5fc-4615-676b-08df5209b43b
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|7416014|376014|36860700016|11063799006|18002099003|22082099003|3023799007|921020|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	7LWKbgub1Tf0iYlWdwRFeCjQx35p3bwyDTQMsIUUrub6p+tEfTnwtC1GZ8jWtBZ9fb9Jf1uE3XgbfMJwEbkxXuROOOiX88Y9k5DVCt/2TVVpyfw+Bfh52UC7mY+Sl2LhWDnTQHfhFei7JhVaBgEufmXPEQrQjk3SHm/wCUiY54w4rZH0CIClOgn59YfZPmzH0jxi4d1n1Dpvf01VkbhHe6Tw4n9esue1gEn4n8FFsrqsDZcvPk3hSRrPeiAEam++1SJFJ0abX7cnEzz6TWXRB1c+aQeCHVXi+2yy4FZKa3Bqk4u6JvwZskv755c/T3KZgyDe8MwxYS/ZSoq2GkSWW4ePsFiqfedUEdSe8GdZeOc/P2QPG8Ux4jZrmAH39mJTM3dfX2FjFL6jZLEmS3yoYjBgE0M1vw1E/troQmyVfmOuj19iKDrOtmyPGPbljUu4S9Tq5QDOu5WaN8W3zJzSibK/TTfqP0p659Z2vPztCc+lAOeM4uKthSCLkypXsjLx4jD8FW6Atmxqn4jnzDTLsEMXauZbtN8HGv6ruQ5XlTY8cxXCvbeh+obtuezz629lh9Jz3ULkeqmjwxQbzEACpSKtemjc/qpgJdkyRVFTdfIBI6UzG/FOxMJQswyogP9aA9ttvQmaCfJFsd7i25mamVuHVDpb/GHqkgde2z/90My1SMcwAUbhahkEUAEPENxAJHsLucgjQPk6toAAlWE/2/pkLxn5WHoZN+bfJDp4X4Qaieowt6+aIdryjH/IdHpT
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(7416014)(376014)(36860700016)(11063799006)(18002099003)(22082099003)(3023799007)(921020)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PTuQfzfmDwkNJPlQdWY4zWdj1Ra4fz/s8A0shIvYy1mOgp8M7F+VQCKpcWWXfL0A1RPza2dbAqsq+UIXtLs6AMlhOhusn7o7KXQzd5lYYYOrp2z8J7bxtvMgvsLq9bDiH3zoLReJU5VG0WJEzSA22r1YHVAGIqtkS1n7FFdbczeGoBHw0oXTSBXzYUyj5cssxImirzPw4QD+sRmaonaPgvmTL6QrW7pOl55DGTVJE29ajYCDH2jfZMR3w669s2UN3BFhpiegvHfRdltxdZUrDhhI355ozWfD8UnrvlElBOfvDChB6cUIGHwngra0Zdu+yGrPmqcz4tQfmGDM4zfOLNyBm1orI0m52u83n9ss/SlRiL6NXJn7wxl8lyBFO/e4PsiRvviG8N5Jet2xwj0Z+3MzrzIPqLH/FXY4XkkuHFQ4BWd08g02FI069LlSq58A
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:22:54.1231
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 23fb6ab7-e5fc-4615-676b-08df5209b43b
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D213.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB18539

Add device tree binding support for I3C on the Renesas RZ/G3L
(R9A08G046) SoC.

The I3C IP on the RZ/G3L is a subset of the one on the RZ/G3S, as the
RZ/G3L has no HDR Exit Pattern detection interrupt. The resources are
consumed by name (the tclk clock, the presetn and tresetn resets and
seven of the named interrupts), all of which the RZ/G3L provides, so
software can match and bind a RZ/G3L node through the RZ/G3S
compatible. Add the RZ/G3L-specific "renesas,r9a08g046-i3c" compatible
with a fallback to the RZ/G3S "renesas,r9a08g045-i3c" compatible.

The RZ/G3L is not compatible with the RZ/G3E, which has no input analog
filters and supports high-speed mode (up to 3.4 Mbps).

Split the clock and interrupt constraints into separate if/else blocks
so that RZ/G3L nodes inherit the 2-clock limit from the RZ/G3S fallback
while being constrained to 16 interrupts alongside the RZ/G3E.

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Changes in v2:
- Describe the RZ/G3L by a SoC-specific compatible with a fallback to
  the renesas,r9a08g045-i3c compatible of the RZ/G3S, instead of a
  plain compatible, and drop the corresponding driver patch.
- Split the clock and interrupt constraints into separate if/else
  blocks to handle the RZ/G3S fallback on RZ/G3L nodes.
- Explain in the commit message why the RZ/G3L is not made compatible
  with the RZ/G3E.
---
 .../devicetree/bindings/i3c/renesas,i3c.yaml       | 27 ++++++++++++++--------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml b/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml
index a20d875086d4..9f69766df07c 100644
--- a/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml
+++ b/Documentation/devicetree/bindings/i3c/renesas,i3c.yaml
@@ -17,6 +17,9 @@ properties:
           - enum:
               - renesas,r9a08g045-i3c # RZ/G3S
               - renesas,r9a09g047-i3c # RZ/G3E
+      - items:
+          - const: renesas,r9a08g046-i3c # RZ/G3L
+          - const: renesas,r9a08g045-i3c
       - items:
           - enum:
               - renesas,r9a09g056-i3c # RZ/V2N
@@ -120,26 +123,32 @@ allOf:
           maxItems: 2
         clock-names:
           maxItems: 2
-        interrupts:
-          minItems: 17
-        interrupt-names:
-          minItems: 17
+    else:
+      properties:
+        clocks:
+          minItems: 3
+        clock-names:
+          minItems: 3
 
   - if:
       properties:
         compatible:
           contains:
-            const: renesas,r9a09g047-i3c
+            enum:
+              - renesas,r9a08g046-i3c
+              - renesas,r9a09g047-i3c
     then:
       properties:
-        clocks:
-          minItems: 3
-        clock-names:
-          minItems: 3
         interrupts:
           maxItems: 16
         interrupt-names:
           maxItems: 16
+    else:
+      properties:
+        interrupts:
+          minItems: 17
+        interrupt-names:
+          minItems: 17
 
 unevaluatedProperties: false
 

-- 
2.56.1


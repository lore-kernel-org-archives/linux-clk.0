Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816272;
	b=0peAzinTBkX3KpeRNJnuvgtiLxPWhQGNQhEpRhwnUofomPjLSj5dnR3JXtgcGN4Hot2a
	 tPYA/bXV2NqzwcGmBXpfrdZ3sZNOpOtVkEzjzBBtsKZL9KT4aA1l0+t9A8Xqqews8blyg
	 Vv2mYYd6emiJ0dyvp8pWrDavG3HFqPjPB/zyx+d21J6Pr4Vp1/+OrxwTQX9iR6Dnd/wP4
	 YvoMYYQK7Rc8wkFor7WRN6yGvaPqK3Kd9ewgSSyNmDIyrazzaNcfUMryr4QweDXtWkHSp
	 mV8wU+A/F9cv5gRzrDSQWfFC0ojcNa3CgQg/8Um+/vDkL912kUIvtGLlHGkqNz9F7BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816272;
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
	b=PPInqZenbhg+SmqLeOuFHGrOh4Eaj6mRtgLMH0QLzovMkASP9MG7hxPKPxgb+NdJD5fJ
	 m6N9fZMeqj+qbxxIo0xFRJrdU0gy3s8vim98rRhgjFIyTIFudF7hsp88k7XRUAtYTqVgC
	 5Geow8OYECx4r89GEOSoM+URz/rJzVCUf4XVUclpfZtPf/jLK98t3Eg2Hndar0IMAM6mM
	 mxgBJyJU50UccuRnVCZSBXMZ6OagfVAuKbiC8p7k+fmcRmSdj8BELab7WIpgtFrQa5pUU
	 hg6jp9Uw7+KOnMGnIUuMYFO7LTXAS8VYZ9XV1a0Beg8dwMGNAxj1IOBSkrHmSfxN4FA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=eE88KuWn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.3
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011003.outbound.protection.outlook.com [52.101.125.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B129606A33A;
	Wed,  9 Dec 2026 11:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B129606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=eE88KuWn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HOBthyLXiTGcu/noOWN55CZEbFuZxBR4AId6SIb/BqLH8q2sUdz7ZgxLLu4yxVq9Ons3pk+sgUYEkGtn64UvXAFJpSuBYKvzoYNkFPe14P2bvFRX5yFmj+KdwEPgBX54uN4OZv9DbpOXcYOUpTVZ6p8S7Tqs1RnaXtDGP4jQf6D5tjiQVGMZv/2jRZEh9XJVMoh0yheVuxOlJqnwLgOb8y7SziZJ8Chtjn1NvaGUca04c84tVf8mbR/i9QboeV4NxIPCqMHdqSrsGK6Ny2uo+oxkX6LIp3zju6Fm58l0vPXdD7Umt7oO4osIKJ7f6FdLxm4GLWXMHSNfpkrARxo+Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UPK/odcPOAcRCFAk9RkNSMSHtY/1BokE5Nk8SlfKbDQ=;
 b=YEykkeNVnZIIDLMthEz2kK0Lm3qWZsmlkGADHuhI+Ws8ziYb2LtJhvVEbrRpWysnVugvkxAu6fmkEw3tPsXD9jM47JRUJ4ULfeqnzcriYMdYJP+adrqdX4yMB5DiuYt7TxqYCYev9fz4r3KXWOXst6f6Akd57Iqus7yh7npqjqCUU3eqM93HB7XPCtFhp54WyjE7cF1lg9QBJ8i3ywiiMVTFvRMgCUNdzDf2xRLahInYRg9HleHlBmcKNCAFQnXMeQH/0wxB3jQhp/1qbQFsSMuIxamZOUqU7AL4s8rkObjJL+km2BIAck2ZupukVoW5VkIwGTkWHeLLMVPY7tJVvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UPK/odcPOAcRCFAk9RkNSMSHtY/1BokE5Nk8SlfKbDQ=;
 b=eE88KuWn7+l3wxzN0n2X5T/x1tsuYeOdthe7LOReQDuvsXvJVDaRdsjP2oJTEMDSWNkcqu4G2btp8Q0nnstO3dMiHTWOannejaLEeHKV2+4EMC58lUE8ncwSx+q1sP3/RxnhLJ2urfII7vr41Zd1ohts3WBxUeO8ktaAPtMlN0U=
Received: from OS7PR01CA0182.jpnprd01.prod.outlook.com (2603:1096:604:250::8)
 by TY4PR01MB13887.jpnprd01.prod.outlook.com (2603:1096:405:1fa::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 11:37:45 +0000
Received: from OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:250:cafe::67) by OS7PR01CA0182.outlook.office365.com
 (2603:1096:604:250::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 11:37:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003D.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:37:44 +0000
Received: from [192.168.1.82] (DEU-5CG6192QFB.adwin.renesas.com [10.226.92.71])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id F2DCC3000229;
	Wed,  9 Dec 2026 20:37:35 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 09 Dec 2026 11:37:01 +0000
Subject: [PATCH v4 3/6] dt-bindings: i3c: renesas,i3c: Add RZ/G3L support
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
Message-Id: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-3-6e3098ede5b7@renesas.com>
References: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
In-Reply-To: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816225; l=3256;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=//LwlGyryJJrB5emz32zH7/HKHQ+pyatCSNr0Ayjbhs=;
 b=P61ayWUzPCPcrUTJNQ07dhrXNCrZPnaIQBl7UEBvVaXVxpJ3zKGr9FV73caS61p47Wxmolajz
 EWIr3RuzfmiDou5Y2JdCKuE8T5+301DhzfG91prYb1XTe+XWU7D4aE0
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003D:EE_|TY4PR01MB13887:EE_
X-MS-Office365-Filtering-Correlation-Id: e676f56f-35a1-4e1b-ce7c-08df55e8d7be
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|921020|261021123027099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|18002099003|22082099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	16Ds8xJeWCg8cHf+Ejr9PfswlMB+JAq0IVYfIdunBtflpMIcCOiHBqdFuZBtjI7l3xeC6w1Bl86S67PqSoz8vbeuaYYOXQRYjxfa3RbaoFbs9C2Is4svDZt6DCusdec+9R8qE9nDWs9IiGkx5klKKWS/s/V4yJDRl6J/7Jp6EVxxfs7PE3ziMswPeTUTSkvKLfaP7OafJyzUtulNWz4igIRK5gj714v21lRd1jH6TkzYHwS/W4xI36oPPbHV+OZuFaRX8B8w3D1/IGWZXHQOVQ6JF3U8xrD9/w3KpdSppEcoKa2VJMev9Vxz2RIGmxTm9dy+HEbUO3Wj72Y5jwViGX2Wp0a97YQx2FIpbs1N3RSPwOYnLsWD1BclkHlTrlW6c8XIRibWc1MzLFNohUKyxmdjtQhCzI9xiZoD4XV2FC3TgCaml04U8/M2NdeQKqKpnoyaTBUnrf5RAVTnWIDxBawn57+qJHzT/sZ2m3f9J8kRzxvmKOLe/d7Uf6M0DkD4admL+9nw38Ba/3uKUVj0y4SqBA+U1E1+vF/sW5rZVmj+iFO8y97/MZ69VySxXP4YSErGRZqzkL53qXjIoLiR3qiZcVYJlnCk+S2ucncs+KIi4Y1oFqH8nnsdycK/ILEO4tmUZQLkGMkPZWC6GO+zKQgNq9uPSD04r+Ao57vZd55HIAJljlekTkmLJwBUUyS4s2t8nz9bndhSlzpeh2E0NbH/w1Vna7XuM8YcWq/4ImZbuP8eduBADzbYRyqxgvJh
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(921020)(261021123027099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(18002099003)(22082099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+0QIbRCG+W9r5JpNHjTwcC0n6CSu6j+sJlMnqHaKDdJOc9ps3+hm48C7c6rWk20+XJ9RXguoeB39fA6HvAkiy1u/zjEx78y9P6gyeC9hVPLuf+9ivBp381X0HKjAyYi3+U54aVoS4Hjj2v03MUi1waRvwTcOMF42+XmeWW3ehuLD/9HlWKtmunfiMvae29KRIUUPoJNEZ+UBCXxeEeS9erSMCds9HAqM9qORhlhx8dRZVUxznjrl6v2T9mqyjlUS7oe/ZvanbV24UctmES0viGuEpgl6C4JJ8OvDgfCUmVY91Y2DCefYjXyrVTCynKR8r9yh/GZUTtxzdorfcpvYU8YlSv6ofWHiVv9coZwbqRg9o0ZfSLIZImB30Msuf6cHcbtDOXyD+uWrhjdr7LEoyXARjAbnPWMw+l89uUOpSCtCNhZZVw7FkhFDPrsIjkjt
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:37:44.9641
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e676f56f-35a1-4e1b-ce7c-08df55e8d7be
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB13887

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


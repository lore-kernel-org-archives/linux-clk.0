Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797421359;
	b=2yUDDAQU/UfczrfaqJGOZ9H7vgcfAAABoYMnSxsLUwfRCk+Ut6DXrqWqvq8BqbjxJQh2
	 qeedcmCUazrWyGxjdRBbmTOr7pBRGIOx+7+Al/y6Gt1/sjD8c8h23I3jvJxUCfahwfi9y
	 YfVy3X1ZQcCZLvZ1jv0DDDhZb3DrY6KuVa8r34SmK2Hh3olL3zvdngq/PJ0XPQF/daIRh
	 nfNv1nVsXxjE0+JL1BDcpjkl7MMph0EyIBSQOsxSu9+RpVZEeYpckj5JWhJ+TUXcjcvFb
	 t3e2ivq5FqsWOVrP7npygVQoqWwgmRi+DA4XLi8MNbBwhEA6Kt/nB674MBoiNED9vDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421359;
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
	bh=hUhGb59+KTycKCsCHAnSixtFOzfJVDe2nUp/fCpwFSY=;
	b=1Ix323vzttl3wEq8eP/+xry0FI1la2gjIjL78uavPtbSB7Bm+RkF2Ae4wbsD59SpUGdI
	 CrkXohAaBs4Z2fTqviJWEocF0jp8cf6cEnYkaAe6a/4+LJr1kUfjeRQlG2ohetsK2YOxh
	 Ay4EVKR1PNhqx9DJxdV7PBCYhPZBCP0cjZBHXORxvpdjeV/hdTpCpbC0vqc+DS59dGLL0
	 BGceyXbTz86v9dUzzfyXdbMXmUvGpOaIDVPaOkTkZkpy07D7hpnBQ0GJBSet3DFYpQ3LM
	 CfNTOkvgwnQL6u8Wyh20JfG+TseGI4fzkV5TYd4ZTmh5G3Akd4vDOMXd7aDtmoNqmsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=UmAc9D1k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.37
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011037.outbound.protection.outlook.com [40.107.74.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00589606A324;
	Wed, 16 Dec 2026 11:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00589606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=UmAc9D1k
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=go3GexWDp4D6b/v7HdV2Qv/46oQ/neMvfweCmR9UCQaMiexzD8UqZ6QB2QGFBviorrB3IDEaUTsplPyM8y8BLaKp2+x+aiR/ru2GM9mVnER4ruwCEj9B5xtNCv5Dfzn1iuURBJ1/gKwY9LuTK0MaOXnxcXHayyxwbKhYQqJwi66U6SeG13pH3QZe3Q+9qj41+JYzWo9AhmICd8npBIqzYvIplakftU0caEWW9FAY2ldKABh+gOFfrpIUfhBZD9zxV2CBehF2PJJb2rN0+BtzRYS3xEuAs4MFJMJ5JaX/ZdkpFVoPCIUmFfHy3APSDUqsGjfgEaDEi6Gfeza3+bu5nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hUhGb59+KTycKCsCHAnSixtFOzfJVDe2nUp/fCpwFSY=;
 b=xyJWlqG011+kqjfqnaZViKCyr2bxETpF78TYW291RillORwqulZp3bh2kGq7EXTf1bbBEFMKMsaCwWNF4lC8cftWLHhW2jiN4dvsZQcVLe8zDvHEW+NwNWvUDyP5EswcP3Ut35CQq1U/9fjC5ZuRk1sMJKfU1M/IoXbznN5IpzUyGynGQXlw4fP4hqhecVNTLSrBxiEvlsuQiygRKW+2Y/UAvid9fOIkaBUXnBDFrZUNIVqDTZcdh1vZdYLrPVK65d+ZTvzpxN2SAVK7ajsgC6RBeVvSxNW6u7TV1h4jEQwJZvaQXvhiIluyaATYJ6Mrv3QKAunhzf5ZBccB/yNkzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hUhGb59+KTycKCsCHAnSixtFOzfJVDe2nUp/fCpwFSY=;
 b=UmAc9D1klu8YfC3XlO+ZBgfOEYokSD0l4G4Q65yrUb96WCv+NoKeScyWIAMn2pF9NndxjJlMYyGLVVSYuFpfIu86YQnUcpcyaPPS+81xEZmh+Bif8aD7RtkRPJ9hhBzpiUrDrpIj8z51Es+2xWlP4gqhYDYzBT1kRGYSZj+VRco=
Received: from TY6PR01CA0026.jpnprd01.prod.outlook.com (2603:1096:405:3bb::19)
 by TY5PR01MB18298.jpnprd01.prod.outlook.com (2603:1096:405:3e3::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 11:42:32 +0000
Received: from TY1PEPF00046B4D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3bb:cafe::66) by TY6PR01CA0026.outlook.office365.com
 (2603:1096:405:3bb::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 11:42:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF00046B4D.mail.protection.outlook.com (10.167.253.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 11:42:32 +0000
Received: from [192.168.1.82] (UKR-5CG1330JPZ.adwin.renesas.com [10.226.92.155])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 48421300024B;
	Wed, 16 Dec 2026 20:42:23 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 16 Dec 2026 11:42:07 +0000
Subject: [PATCH 2/7] media: dt-bindings: renesas,rzg2l-csi2: Document
 Renesas RZ/G3L CSI-2 block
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
Message-Id: <20261216-divo-ssgrlpcsrc-2954-cru-v1-2-c86c73762e16@renesas.com>
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797421327; l=1807;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=MkkCzD442ilwjbXKb+UmRR4IK7eapH/45zmrlt9jilc=;
 b=Ad4lkvwsXOrAv9tvbeQPPx8tcaiiRuDezD8qm7jhiYtM7iDNjOqHsWVC4OmEZrWdm5FmYG163
 OeKxisv2ZMNDCTxchLQtmP0kx0h6mfj2IAkx95AGAonTGIFBRVnUcuS
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY1PEPF00046B4D:EE_|TY5PR01MB18298:EE_
X-MS-Office365-Filtering-Correlation-Id: 1761fc26-7228-4c26-2238-08df5b69abcd
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|36860700016|82310400026|56012099006|11063799006|261009223027099003|921020|22082099003|18002099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	JL2jW3DXbgpF2Nng/bz+WVoLfsKrbTyFv6BDapiZqdIw9xqaOIGkIZIuGKXIRLbCmd2Y1dGtrwH5yCvv9USa4ZQCL0rW6/rCXrTYmIxHHQQ/jkYWcGaFMxa5cBGbgAb9IKEeskoxVhK7KcR5wsrriwWIWZvaacki63qpni8mfJ2UDZYgGpXatryUN2M8oywpF1ejRGVavPrhFF/CXJr15KnAH6+f+t0ylpAljctSHosIbJF7niPDlfP8PCy7jA7QsrXJuTHSl03rwEQL2sjyf9TCs/tsmOa6OBDHikcNLevmA5rqg/1D6ReEG0JWu3C6KUCoBXpwx68OUWi0sKVN9vpBCO2q6+lKyV/euTqzEw++RoIQ+DI0O4q7+uEEU3H9ChWENlbrFa/Aq7GtHbwrbdCEKgWHcmqOXr3rvZV/TRSCyZrNuGPEn/pUrQmg1Z7AWOhE0x3YFcNoVRJM7RPuufGO4iXINEdzyadPnFhWlkYMko3RmgVV5phfEgJ58z4UdbwHvyoZha+XEae79Zhqp//1n/DU16SOhIEZnOEVDOM41JP7Qa1GH/C1eiC8dlKTFwFKEMU2GCVIsd6ylOrH8GZDrTOBwylp1UKhchUAPaPeOjU+w+sZIiqASffzfDU0f7224S7SEtHi8IOKB5nsD3jEfWz8i5ho9wtqPREvNWMAgsQRpdjIclHLru05ZbQ2+HoHJUkJmSh52eP1WHpOT7MNplmlDYecRq03I2KPfNJ1A09l/NCYUbDLIfSIWFw3
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(36860700016)(82310400026)(56012099006)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VEPVFtCJqSUfTvalOvYobAZ+JBqw9VTIC6nvn7jp0sW959Tg1SlMY+Jgo/w9ed5mE1rXgPRDtaAQ9iDln3Ho8XNtMfNmQ3XtcwOCwh/FznwlwpM+95uYPXEe44XBuWCDXhZNzwVqjqPNt/cp3i50C5u0CheTuBNYLhns4XKsiOKHoq+nHGEa4M35Xy2TTKWUQjkGwZu5paeQ87FSq1W5e4hV5MenMFbA/t+PLdGxGbh7NEoaOL1LAe3QM+O/8zvQC3It72AITuswVap3HSd3wE1by1YvfHfZg7TBdtRK30JTolJjVZ9MJtoikbUZvd7LOsjB9nIfgLvXaNwbbPoH4igAC0Hw8LzymwfIWyCbJQlMtKFRQIlb2zqfii/lva70vAnqfIZ+7Wko9vGGv8HOc7eTc72nPhqEMYIfA7o6k//FahJW7G5dyzLCnAvfPc2G
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:42:32.1420
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1761fc26-7228-4c26-2238-08df5b69abcd
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF00046B4D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB18298

Document the CSI-2 IP block found on the RZ/G3L SoC. This block is
similar to the one found in RZ/G2L platforms but requires a different
set of timing values for the D-PHY block, supports higher maximum width
and height in comparison to the RZ/G2L, only supports up to 2 data lanes
and does not have the CSIDPHYSKW0 register.

Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
 .../bindings/media/renesas,rzg2l-csi2.yaml         | 23 +++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml b/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml
index c5c511c9f0db..ad78b662f9a3 100644
--- a/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml
+++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-csi2.yaml
@@ -27,7 +27,9 @@ properties:
       - items:
           - const: renesas,r9a09g047-csi2 # RZ/G3E
           - const: renesas,r9a09g057-csi2
-      - const: renesas,r9a09g057-csi2 # RZ/V2H(P)
+      - enum:
+          - renesas,r9a08g046-csi2 # RZ/G3L
+          - renesas,r9a09g057-csi2 # RZ/V2H(P)
 
   reg:
     maxItems: 1
@@ -133,6 +135,25 @@ allOf:
         clock-names:
           minItems: 3
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: renesas,r9a08g046-csi2
+    then:
+      properties:
+        ports:
+          properties:
+            port@0:
+              properties:
+                endpoint:
+                  properties:
+                    data-lanes:
+                      maxItems: 2
+                      items:
+                        minimum: 1
+                        maximum: 2
+
 additionalProperties: false
 
 examples:

-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797421370;
	b=UadmPxldESM25MIT85TfDjOQcq8XBTRkfDHEoUgN5tugc1q994l3Y0x9WqBkU2qJCUSw
	 j61GIzcJUTufSOqOGUfVBoT+uUqS+CZ0SIe6lk8YLfMfzv/f+tebrbFbCjSko4nzvA1e5
	 zKJuQdTmDI/dJnAimp7pFegXsMl42Ndr9lufy7vGZS3ZROC0BY6i1azXlMavjs1+PbSHO
	 Y+yzdyPc6jXz5aUm6qC0vkBkHkmjGBaiaeKI523RM8dH5PT/vt1447h9m/TknXJSXypv1
	 Qvm1xwfldx+f8qsSZopQUABWb/+z45ecE3BO8L2cOvKvKFZQh+8Me2LFyUgYzVevRPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421370;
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
	bh=iJ0Fu9GRFA6jR8/6PBX8Lg+ogixG+dZwCgRTQgrn5pY=;
	b=QngYkPYsJUsnqMStJFNLqEW6OfHNlByFM4S5+Yni8BmOQcXd2COkfkR3Yx5331nor3ND
	 eLcgcU8w/c/pqk27yIrZ5GIqu/dEkqgtrpnjBK2am6bFjWnbGgNNu5aHURPNgtmXtsgCk
	 6vwhv1tBhEUZ51rdxPSMttzqfqtTZjpihxmBiSMdZzUyJ8Z9Ns0keukrugLBuVil6JRBD
	 Dq31hjCEoNUKuErHRmorJv0XhbLdCgMtyi3lZ3oeO1xeikiFhcr4qjrBN5tkaFZ4J0aWJ
	 brH0JI7bB/dUZruRnc3k9/mC6nQ3xVP9MecGY180zoMrNVaum/0+nDGaBinUpC4Okeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NO4wPKnB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.69
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011069.outbound.protection.outlook.com [52.101.125.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFAD606A327;
	Wed, 16 Dec 2026 11:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BFAD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NO4wPKnB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ucMHImHABXGbaP+0h3wVKVXpopm1FhFfV41dd8QnKMj0ClqsCtTmSwbS1E3DnaTFoWJUHUlddGuQU6A79GSrkOIqIv4UmxxvW/hjPDPEmRJQ6QkDEbo+hN8q7rncJfocEuGfBQ/K3blbgtqwL4NG1ShT/gTEKBpbuB/AqorKQO3ipZtkYJbogG2XA8LS5eNzg0H6q/44CsmtOioRWJMm/NuohBSvMzDTOZ9RgYE6UN8U4RE0bM+RMK6TpNSuIOb9BbC9+ZzyEFGLwH73gETHKvX78qXNOGBfZE0nfKcEtMAYh6H9Gu4/QRUsODWI3KZJntHcK7qfp7ivxkUj3ceNLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iJ0Fu9GRFA6jR8/6PBX8Lg+ogixG+dZwCgRTQgrn5pY=;
 b=ua5FHw8fPl2XWnYARd9zyFyVWjOzMV1z+xryMp5ZMoYXjne7WqScTk1ufOD+bVm+1j+DjVEXQfdhmO86pxpFDjTdVqAR2fit6bCFgihL95jc/3LtR15ZkJY+GJ6TOnSvZSI6SbKckxZtTnftBcFSd71ZAeBFk8m09RNJuaUD+9FPEaLhWbNo68fcB2e7pJYVloddVNyKD/uQ5QcnThLhJhqH028VMaaXsdb/SYAX40OcQji3sPgWQ/0dGxXb5Zl5KrtElkUvTASf2bVbjqxJ23KIcd4600C+o/pZ0XIXXBova7ApBzEcnA61fbBFZVZy2ncIQfqqh6fxSuMI9Voq6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iJ0Fu9GRFA6jR8/6PBX8Lg+ogixG+dZwCgRTQgrn5pY=;
 b=NO4wPKnBluI4vU91yOfKCnJ9ugKzvwIqxjaR1XnSa7gOq2KXPdhbaFCtBNKYjD3j1xVuxyp9aucKwQ/xB/fizk5JnKFQ2NpzKCIOfPImbKj2lLgmVBA7296WcVb7zhF8R6t4ULi74T8RDAO/hqoaRXkQIHd4jt7CkdaCJVLNUr8=
Received: from TY4PR01CA0060.jpnprd01.prod.outlook.com (2603:1096:405:370::13)
 by TY5PR01MB18556.jpnprd01.prod.outlook.com (2603:1096:405:3e6::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 11:42:47 +0000
Received: from TY1PEPF0000BAD9.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:370:cafe::7a) by TY4PR01CA0060.outlook.office365.com
 (2603:1096:405:370::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 11:42:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF0000BAD9.mail.protection.outlook.com (10.167.240.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 11:42:46 +0000
Received: from [192.168.1.82] (UKR-5CG1330JPZ.adwin.renesas.com [10.226.92.155])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 3FA44300024B;
	Wed, 16 Dec 2026 20:42:39 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 16 Dec 2026 11:42:09 +0000
Subject: [PATCH 4/7] media: rzg2l-cru: csi-2: Reorder struct
 rzg2l_csi2_info to avoid holes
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
Message-Id: <20261216-divo-ssgrlpcsrc-2954-cru-v1-4-c86c73762e16@renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797421327; l=1907;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=9V+OnB5P9JKS8E8BN12TPwtenP9JyF6IOpFFfzO8+d0=;
 b=wHyVV2mcKd1jU7Sf0YrgVLGdmrmhcKmLAvp5qKTjby+mwXOQqPYoo3ejLLpugh3KpiOv0hRCG
 nCVHEenhGd6ARf74SRGBLuSvuy4mhNsppidX1pkMwnKPZG11FhGJ9Kq
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY1PEPF0000BAD9:EE_|TY5PR01MB18556:EE_
X-MS-Office365-Filtering-Correlation-Id: d839c4e6-8039-4773-3e3c-08df5b69b4a6
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|23010399003|82310400026|376014|36860700016|22082099003|921020|18002099003|10067099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	d7ZBIckEhNmVz0SQIMOiHuEZ+g9A67VqsdQda2teJMlH1YUOsT5N9jkZguFId6aMGxINLIZDHmSrVODHZKLF7r7651dIe2eUUCC/XpAFKWOETGZdkDJBr4gpcnNN1Kkajg6lWUzXhRyldQNsCfWCA+0v/c889tAf9RKsmEl80Q+JrOEGCeRAGwaxjYManNjsgTr7N1vmV7uVrj3VBXyt00/eNSsuqVP4ZFxIsXFMy7LGSjLuE9lRmlrnK3oc6AzBJX3t4swI3A2mqVKqdfZtaYGPOegEBYnhnpUfHDSM3dwq2gfqIIfpQOS8Ev0x6keDwuwq5iSdKRLMGId3O1hXqiZIeEGM2Yw25bT2DRv6SKlUlqYEbczxTz9EMMdZ2f913mqnYPVPVk0xXtcEP7jqWGJRef53Eg04ra30QUVlGhB6cXqAVVtxBbtaR7fVhtB6+b/sqWGo79X/paoGq96qOfflzz6Xbwxfw1i63JncKg9WFs2qgBAThkBUlYz9fCQnVBOyAbhlqgqiEXK5hXwMbrpjLPV1l3M4stcnC8nJukMr550Wc94LLqVZkh7R7uOKoTdeyDkcxVJtelEwrHjX0qwEmBCALwFr8HWAJtTA2TcetRtrwaTgdYIGA0E6146lMwsTxQMKPC3kROwD5UE+aI1X9IW5KR78O88asPSVoKjykDO5GIGd9KQDh52EhfMW0T6ZyYmcyQWq9p9QZCL8P5P7zdHpQGUP4YY6GT+0Tp5lXnFQGcEbhCtmCql4OCKZ
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(23010399003)(82310400026)(376014)(36860700016)(22082099003)(921020)(18002099003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	o2kNpg0aFewDcAlO4SuVSdAcfA4VediuzyZQ2GbRee/B1qdj7eNfcsMNst+m5FI+Z8nYfaurh7XNceGpw+zdCYweEdpOO39/SRGTP5avpMo825Bbp67R+GT7cqHBlkZ/Zj6eN6v7Qt1eS6q3FQCFj87o5sBW+X7rWe7S4dTdP7qfLpQ35PaLZ3DImfr+2zg4GESTRTrYkoh5PM6Mu9bYawcmH9dEpoRpqUnvJl8/G7kDa2ytNfxeDE/c7osib08nIm/q36+Yo2RJAQ+24ap3/eBusHTKBpfPnlrwL682KWUv5dj9xMqehxEsct0V50cbecQW/JrnJ0EH4G+yRzkP+jHA38c8G8mkGyigjDL0jvfaR8JUsVUFPjFvbnXbHPJc6vusSXHqcnsJtA4r0HXzFKNT7ZzUOAv/cGr/8BwuMbQKyC8RbdVlON6DLHfwKplp
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:42:46.9869
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d839c4e6-8039-4773-3e3c-08df5b69b4a6
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF0000BAD9.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB18556

Move the bool in struct rzg2l_csi2_info to the end of the struct to
avoid holes. Move the assignment of the bool in the instances of the
struct for consistency.

Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
index ffa2f138cbac..59bd0faea8c4 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
@@ -129,11 +129,11 @@ struct rzg2l_csi2 {
 struct rzg2l_csi2_info {
 	int (*dphy_enable)(struct rzg2l_csi2 *csi2);
 	int (*dphy_disable)(struct rzg2l_csi2 *csi2);
-	bool has_system_clk;
 	unsigned int min_width;
 	unsigned int min_height;
 	unsigned int max_width;
 	unsigned int max_height;
+	bool has_system_clk;
 };
 
 struct rzg2l_csi2_timings {
@@ -441,11 +441,11 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2 *csi2)
 static const struct rzg2l_csi2_info rzg2l_csi2_info = {
 	.dphy_enable = rzg2l_csi2_dphy_enable,
 	.dphy_disable = rzg2l_csi2_dphy_disable,
-	.has_system_clk = true,
 	.min_width = 320,
 	.min_height = 240,
 	.max_width = 2800,
 	.max_height = 4095,
+	.has_system_clk = true,
 };
 
 static int rzg2l_csi2_dphy_setting(struct v4l2_subdev *sd, bool on)
@@ -569,11 +569,11 @@ static int rzv2h_csi2_dphy_enable(struct rzg2l_csi2 *csi2)
 static const struct rzg2l_csi2_info rzv2h_csi2_info = {
 	.dphy_enable = rzv2h_csi2_dphy_enable,
 	.dphy_disable = rzv2h_csi2_dphy_disable,
-	.has_system_clk = false,
 	.min_width = 320,
 	.min_height = 240,
 	.max_width = 4096,
 	.max_height = 4096,
+	.has_system_clk = false,
 };
 
 static int rzg2l_csi2_mipi_link_setting(struct v4l2_subdev *sd, bool on)

-- 
2.56.1


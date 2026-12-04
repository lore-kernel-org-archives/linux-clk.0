Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390589;
	b=ZZeulwJQlcOFubfASm+UTP+XHrlfPT66dNd31xzBzioMDi4QQ009MzLW7mystSRg3OB/
	 /yG0cPZe23ep+b1KEd5sGHsRNEDu+EetJztimw4dUFV6zLuMG3RgnfjhnA+FvEvgLVlig
	 iZ/0WxMtL1IYDcuxZEq9c5/ac5jEh9UtO8lYZlJNaS6IOb3M6ScJyRqfl9jxsNfHUkmO5
	 Bd/HSIjz92Zwj5g4Y2sX7ShTw+6e6Nldrl7fJO0Og8lhai4QGzKNrhWe0+2sFMHwNon08
	 W/+5JgwDD/HgpoIlX299a7FfLObvAmaS8MBAY8/nxkeAWji2w7yoB6XxxggkyLv1bFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390589;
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
	bh=C9hHnSel1xXxvqhpqiUjfdIIu9jhjMD0dMpbMzGcoH8=;
	b=vw/tU2hGG0FaUvD8AsBY7XCZh4hr7lYTYBbE0/HR165PMMnSEHR8ZrSs9QjBAvPnUAq+
	 XJqPXRLh4DjuDsqThvJfzW9JIWYqImyo5p+Eqt5QtpwHtoQGEkLaSxCAyZFfJ4V9NL6WJ
	 1LUvnMJ3et5jyCo5eJ37uqeKlAvBNyAf4OVkniBMD+ftUmeE1/nFM/I1NcTucBugSB6J/
	 2glOz1W+ht+TKASI+wcgFCiO4r+9oCTr7PNBZdOXSkYL7JW6qoxdzQPNQsJVF7GLYbHGX
	 JcHSe0VDCLUAa0B35AbCjVTGv4x9WByXk3xe3Nm4I13f5nriRix9MMWM8+uBvRwlD9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=AwyGrBmF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.57
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010057.outbound.protection.outlook.com [52.101.229.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A649606A32C;
	Fri,  4 Dec 2026 13:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A649606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=AwyGrBmF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x/clm7Hbv06ee0SVhvBuT9uvDEgafGe56uSKk+grkaclG9AImQ6r/SF5migHbDJ9jbA2MA2sdlIBzLRQwlIZHOyFtnioSf1HwwbFFVVf8DqJ5Sk/Z46XZONALtbBU64oChFfhRP0uOA7lsZCViz0BJb2RecKEBa0iFw8bt9nP+JM0GOfqS7nVyOv6VjdqtWZtgsGUObxGyXA09agFOji6x9HETNd0+2fHvhxOgS3dWWsB34DaDJPSwlh+pjEq/3nTAGO26+XtOOlqkskZCbiK6M2Peu0zwSx18aU8KZOeTq73qfZiKXPY85rLc4v0zpJD6a6kQPPzp6D5Z0mVoXXPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C9hHnSel1xXxvqhpqiUjfdIIu9jhjMD0dMpbMzGcoH8=;
 b=lrf5moIf2sPgW28kJEPirawo3Th/RQAB9FKqxeRkKdtZ/0fcbuZMh5Ky5PH5HZgOkxVfa9JdfW4OpSG3UGxIloa13LMslZOtwEXGo3KUEaOKn6QTTYlw4rJQ4VX5ddsgOUmyiVUyyj0odL0DT0u3rmhZGU28XXFTdZ+mDLWESj2msMrJ7tLkAfUblbUVuKMwjWkhgIdTHH0LLhBA/zuNI8GReTXkllELtfdc8u/T/JjxzwDJ4Pf4DyUUdt8EXviC5/vnUzEKqhL8klM2HY/5EoqNmwJaqfNxyzqbe47zdIdJb2a3uPIahjUmC8bLkuvC2uEr1ixNYg7KE0OKlyMeNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C9hHnSel1xXxvqhpqiUjfdIIu9jhjMD0dMpbMzGcoH8=;
 b=AwyGrBmFpa0g3OfJdHMkZE0sTSFzmQre7oLRL0I+7E6YhAA7DHY0dLogVYenu4csln+98It3hKcI4SeFfYJLQW0v2T5Q7eZj1EQJpiMPgqhn2W/FIq1juQODb7y2/MxmoU2zRTtRon5mDfTK2N8V7W2U2Rq50sMiIGd0FiaLICY=
Received: from TYCP301CA0049.JPNP301.PROD.OUTLOOK.COM (2603:1096:400:384::13)
 by TYYPR01MB8181.jpnprd01.prod.outlook.com (2603:1096:400:114::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:23:01 +0000
Received: from TY1PEPF0000BAD8.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:384:cafe::50) by TYCP301CA0049.outlook.office365.com
 (2603:1096:400:384::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:23:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF0000BAD8.mail.protection.outlook.com (10.167.240.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 13:23:01 +0000
Received: from [192.168.1.82] (unknown [10.226.93.179])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id A0ED83000226;
	Fri,  4 Dec 2026 22:22:54 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Fri, 04 Dec 2026 13:22:04 +0000
Subject: [PATCH v3 4/6] pinctrl: renesas: rzg2l: Split SoC-specific masks
 in struct rzg2l_register_masks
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
Message-Id: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-4-f502c6f6947d@renesas.com>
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
 Diogo Ivo <diogo.ivo.sx@renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796390540; l=1663;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=q7vSsnwRNfKw2J6nT65fEWZU2jte6SjhBcgTDZGESok=;
 b=mHlQmDvVKiwQ89QzSJLBSISv9Kx50AsdLWHwvEsvgnleLgGejDfcjLv1f6Wlr9+wFhhnZKQzK
 nw0P3G86RchA4Ened5TSDpCf9si60nFlpsgYxcX+0ieBDq234klsTDF
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY1PEPF0000BAD8:EE_|TYYPR01MB8181:EE_
X-MS-Office365-Filtering-Correlation-Id: d1b05c16-8941-44c4-6996-08df5209b877
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|7416014|11063799006|261009223027099003|3023799007|921020|18002099003|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261021135927099003|261021123027099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	RTslvQKUCBElwnpXwz0CqNuAXF+hIkMfCgSMt1ully756412Ui17RSITkD/SrvCyU2gU8KkM+8WF33z35gy5A01O23VSG1Z36yKa39OF3A+SmdIx2uEpeJYroelh1NUBGgWkhLnCUxQbgsALyAzmV0PpeLhZQIRJdU0S9mOb5J/VE7jYV5CHV35ThmFEzoz/IWPYkP1YfWYSb6nYLNqFPBzITwAlW6SdVJeOq2SG99lupHDRJKS9MD4eQJ/8Gq2eFMJYwqK8fF2kFrWcTAQOJCqIB20UGxxhwi2dHEAmMudxR9EVsL7G8wjnf4hjRigceU/+lXmH0B69lLdtZaL0v43KrzhVwtkvuP4CeO0lkiFu7y2D2gb/BDDB8R5ZfJSJL1VziOf/qtP68cxK7+nOul7ezOPbOe7bfHDgeAimluJGSlTuvlqmbiAaskX0Q8NNJLS0ZTyFKTFFnTTVw17o9hyWWhnbQPwIQk813GAF/JOW5v9phhLLLSXRaVeyxiLqnpVwcqRaDPVjgtEPe44B+Y2542y2ojzaV/6uDR+SbVih1ncJd3F17Ps6/Ecc/FcdbpbXd2zUYMOdT9xEA4h5C7B6X/4xP25NDLqX+R5rcmuHqO+O1tQfGSOrViAWoawoixRZg1rbeVSMOXDQirOwkIEcWuOcY4fw/fFKaDyVFXxC0Wknhhvu0qlctxO4tfBII5zr+7H0TGlXWh+Xl1apkGDN81gndqU52cP8iqP+IlYkI6C1eYrbFjwb+uTzAXt2
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(7416014)(11063799006)(261009223027099003)(3023799007)(921020)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261021135927099003)(261021123027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rhhnlWrEP8kZasVtHqxl47msSvqft8+0ZQGKi2Ficw8henmSyBedAButiPEhSkwDphhXAmBJQao2yZSfHNPUZD5tG4HuOZeus4sZht+HNLTQvUFN8n3iMpmaqEKx5AGTlvaXOj7kZNtehuhiF0hgprWdNf4tYTwqhXM8kauyC0Ps/NY3yVUZ3DxPaM8kSAlgp2NsdN3kEXWkOn5B5GTGyIw1wxxQjkAFjj0uTbKSsNA7zFwpOnQ3X28MuQ5wbT4ELz7ljsD62jCOdZhepnj24YvZO0PLHDPREmRf943yU81oat82x816Ztr7xD3yIX9O5G1jz6g/s9GlOgk1CV18T1sMYi9n8xh25l5LszcI10rK8J17S8t1JN0yckT0IWp3CxexJ1oUpe+YMZjuYwJfNadFRBmFGCqRa7x6EKPUkUqLJ93yR3Pif6fC6CeLb+ap
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:23:01.2405
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d1b05c16-8941-44c4-6996-08df5209b877
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF0000BAD8.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB8181

struct rzg2l_register_masks declares the masks of the OTHER_POC register
of RZ/G3L and of the I3C_SET_POC register of RZ/G3S in two branches of an
anonymous union. As both branches share the same storage, initializing both
other_poc_pvdd1833_oth_awo_poc and i3c_set_poc on RZ/G3L would have the
designated initializers override each other, ending up with the I3C_SET_POC
value in the PVDD1833_OTH_AWO_POC mask.

Fix this by declaring all masks in a flat struct. While this technically
wastes a few bytes in SoCs that don't need all the masks it makes adding
new masks simpler, so the trade-off is worth it.

Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Changes in v3:
 - Flatten the layout to a single struct containing all masks
Changes in v2:
 - No changes
---
 drivers/pinctrl/renesas/pinctrl-rzg2l.c | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/drivers/pinctrl/renesas/pinctrl-rzg2l.c b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
index ca2f36c46c39..d8075671e803 100644
--- a/drivers/pinctrl/renesas/pinctrl-rzg2l.c
+++ b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
@@ -278,19 +278,10 @@ struct rzg2l_register_offsets {
  * @i3c_set_poc: I3C_SET_POC mask
  */
 struct rzg2l_register_masks {
-	union {
-		/* RZ/G3L masks */
-		struct {
-			u8 other_poc_pvdd1833_oth_awo_poc;
-			u8 other_poc_pvdd1833_oth_iso_poc;
-			u8 other_poc_wdtovf_n_poc;
-		};
-
-		/* RZ/G3S masks */
-		struct {
-			u8 i3c_set_poc;
-		};
-	};
+	u8 other_poc_pvdd1833_oth_awo_poc;
+	u8 other_poc_pvdd1833_oth_iso_poc;
+	u8 other_poc_wdtovf_n_poc;
+	u8 i3c_set_poc;
 };
 
 /**

-- 
2.56.1


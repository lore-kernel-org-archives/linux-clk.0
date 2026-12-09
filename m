Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816283;
	b=CdpqascnBcNXEVMsV+Vk38pHrbVW7ZySw0ETma9j2vW8wf6wi27lxbGUigVpju/CfUoK
	 gQnuiKwA7v9bmzfHmB4pGaS9ONayt8N0aUGahsvQyn2znjT0nx1wlbBbMjneYAVO1Y7e8
	 ssI6Gm0Rt3XGKRAufeJDpFmOmQ8xe0eTf6+KS0+Dh8E68tBiQPAz3jHt17wWRG6RYkmqU
	 Zt17QjIJPiG1fTV7V924g1wiLddUihMxgc/+2HxdF4EtTLWn0ynNIhQFd9e8QO3dpC0sv
	 5OaFlBjbD7WyMH/Whrkxa1SblehwSafNmmItZUG7ZE+vVKH/dyP8c0h+NV/q6YlYiTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816283;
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
	b=pwfUxMvTjTo112Vlui5L5p6lkKCa5pjoCLRNnwDGZRFedyPvyjJquuM8LYUCflI5F3bB
	 yq8eBZobtuE+27sP64O0+PIdnRZ11WUwBiS5WfnT/28nmybRCWjSkc3qO4JdthWnpvpOD
	 5RwL6b77uMjhL7ohHGb8IkSIVtqkNbXG5Xq89B2+PCtgDncl4oEGQRazIQ6m9ySgYM0f7
	 kiVwQHzXlZbnL7b8PGDCNBPcI9bckefJj8fU9mBHaLdXdj4cnppzaHLY8S7iVOE+6MFSg
	 22a0/MQDXqkN4rqj8YqRsCCiWdmtt4o3Ogdh0/c+qJQCKd8aQyb3CBOtCJP4Qnvu8Nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=jUskkgdF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.37
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011037.outbound.protection.outlook.com [52.101.125.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48DC606A32D;
	Wed,  9 Dec 2026 11:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48DC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=jUskkgdF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TL89hcB00I257tmby0nBIIfCwEy/aBDs5bjtQjBBFcHj13uSgQV34eY91GpYOZdQSku9W4XPEiqFyJUrenoaTPvlsJSmT4M2Ydt6KKQro31z8ae+18sFpZyudRh3eHWhSvYBeKiuB61nGpTmA+xDVjnLSXo+0t//5UcmpXlFg6krRnZsaGbhv6SdQhalmEkvH40dqGjsGb24AoidiAwrrSIjOdzxwoEq8HOt1Cvwtz6WF+WvRPTAveMMFc8oH9D+5okp+eJENmIqkiltDq4h/eIg6yXIrfP6v0yJ35ApaQi9HiYt6oxdjnAKoHb182gwtoW6RKlLvCSwEb6zpBYUUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C9hHnSel1xXxvqhpqiUjfdIIu9jhjMD0dMpbMzGcoH8=;
 b=sZBcuqOnrqZzvFr9LJgdUYz2s3AhSm3Lnu6qeDVexDTHg3KXu+Lsef7WuNzq0bM1aXHzekMwSRz1vifYHgcvKlMd7TxGfmxBp3rjo0JUIGPF14gcbXXDC0vrtMCa8Mbzi6H4/82OCwOrliBG1z08luGcCIwbMrdyInQXLn6Yd26riFQ0t3755j++fkRdrFAhVq1kEfg/IVvnEMhaqPMt053hGPwIyh8+ag6q1FyvtBt0NzK/FN/FanZ0CwYCYkE0gQBkbAUvNWqG1hycnPY6bIBRuIinKe9CtdjK3+qN5PKoADz/ynVkS0p95s+pFklW14N7VvkLIFtYrusz22yfYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C9hHnSel1xXxvqhpqiUjfdIIu9jhjMD0dMpbMzGcoH8=;
 b=jUskkgdF/65EO7nyHC3J3eSMmjxNAPaAaPCjx5ha/HflwhDb+8ysPJ+EfUxO7CWfXSAsPLWiRdf8drrIsPK4rHiNPUXZQtFYsZOTqyg4VkyGTuMlsQZinYPrWczMVSI+CjhpbgQfwAi0TcPWiQ7RbE7hBRLRCOdMd+RfKLfsV+8=
Received: from OS7PR01CA0192.jpnprd01.prod.outlook.com (2603:1096:604:250::7)
 by TYRPR01MB15632.jpnprd01.prod.outlook.com (2603:1096:405:285::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:37:54 +0000
Received: from OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:250:cafe::a3) by OS7PR01CA0192.outlook.office365.com
 (2603:1096:604:250::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 11:37:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003D.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:37:54 +0000
Received: from [192.168.1.82] (DEU-5CG6192QFB.adwin.renesas.com [10.226.92.71])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 97D703000207;
	Wed,  9 Dec 2026 20:37:45 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 09 Dec 2026 11:37:02 +0000
Subject: [PATCH v4 4/6] pinctrl: renesas: rzg2l: Split SoC-specific masks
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
Message-Id: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-4-6e3098ede5b7@renesas.com>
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
 Diogo Ivo <diogo.ivo.sx@renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816225; l=1663;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=q7vSsnwRNfKw2J6nT65fEWZU2jte6SjhBcgTDZGESok=;
 b=VMYbYHjd0sFWecfMWt1C44cXNw1tAm0XitHldYgvLEFmyk5KTZMXt68BpdWAnMwVzOSoBKGwk
 G0dv6Mc0AGNDQiKxwcbcvGVOwEFFuAqtbwWTgS7fG1VZVI+wJXxdA/j
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003D:EE_|TYRPR01MB15632:EE_
X-MS-Office365-Filtering-Correlation-Id: 83f9bc7f-d9c0-442c-f5ce-08df55e8dd2f
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|7416014|921020|10067099003|261102123227099003|56012099006|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261021135927099003|261009223027099003|11063799006|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	x3FUOuzoGo9HhJlKYHg9RYu6AuXDPHKVw5qhNAbLSL5LZ7FpS9YSxWmbz9UVI6BtcISSECS54TQfQkT+lmvjnXbx6SMAtiWw/PxT5vLBHD3gzep9uHt4IhmKp3gWeHD+8AFDdRDkdg4XRgS2QonrW9KxOBdVMpi8iUtldXR6B2rcDkz4omEluIEwS2mBa9vNtxqcR8eJZ8gbeHKVLLnqUG9LObNcoLxazxeqxWtBvl0PgZyTUZiiBqMfOmxWWIoFXhf9yc4EYE/QDtXWsLTQ7cQsRyfiaDhUJK+pInY+OMGI9BsZDi2LB83byIgAJSaURPNd+XgdTPuSuGwpGUsguc/yCRsJmx9hI9lE0dd5as19PCBe/GCSliW+ZXbjDV+9NgVPkY9IRBLyp6ZTUvfpTf+ColwM8HXPs6VeiMI/iubGFu4mDZI85883oTnXvwWbQwwcjN90oGvIZRtapJ9n0Yj7z8c8HkAz6gd4qA95/XTSyB/2Pdh1L8nnRKCiD6MAXYnsehPiHpMxXcb7IneOkgB0rWrQkkGYpi0cZyYXhlXovULzdnkwivCe59iuNIlv3Fav+bEPlGO/QrK8zr307j29Lh+wSJo++AcoI++O9DumgmbKqYZQDx+CzJ0l7oO2r8nDdN2oPIDre+BuVS5InY+OMc/WAUgBzOVaOvUu+18LPI6ejc8vkLK6Uk8DplAo1TdzFEmtg0Pv7pZ5TIVihMWdClFc+i05Bx4UOZYUGJhzr4khYIVlg5I1TJmMEmpz
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(7416014)(921020)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261009223027099003)(11063799006)(18002099003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	335PrE20bohj22LEhaJFBpTAQhD6jGE7pIouv/2Ow9QaDf4ytIBC2bg/hfqfzJWY56dSKKpvyYJB6g3nHZchorbLVFy09aVqUrm6B7WMjMebT8//v1H61WwBJLtLYlaqZPA36F+zXq4ddI+vN1Mx6JfsC6M7+r3tSKfCb1gTxmGtW+j3OekDk6eKwRz4kQ8cPB1CzervE8opg6kzx6OBj3WOwdT/kqycQggD7azTEOBt8JcMrL8M2O25Id4DkVd0+SQENgLTeYLwk48uI0BUuLvXBaiunh8anLLd3JjgreuNg/CCAoCL38dN7m0VD40gvIvrjWQgp5+zH46DVhp1HNqN69ZK7PDSl8o6khUJuLNhyVTzIRH9DkWe1LRUW74sOfpZC2InlN9nEBbYtiTd6jymfZV4pi6nxi0p80RqgB2uCTkXfh/12uFaO7+FpgD6
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:37:54.0917
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 83f9bc7f-d9c0-442c-f5ce-08df55e8dd2f
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB15632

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


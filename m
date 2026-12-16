Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797421351;
	b=YbZq5TloXrSsPkfcGWmB8G34u95SpYGE134YTIY2BfIKgYc1U2di3gjcRrGY8ZI2JxMA
	 Qf5ZHo/N0AO+YkTZvTv3TtYT/U/UeuYaV0LMgKY6VpHlRSna0PordOkA5nhHfo6sTX/t8
	 Wn5WWU0WZa5F5ghpZmrmBhhtVjnQKkH8cgQLP40QR+4zoUVHrY9yE9cvgrwtljlSsN/Hi
	 yLw0Gwi+n5+GstEuGqLOQFUDlNhMPy7xHxysDeKvdWZa7T4eLA8HnZoQ+CATY0hImA5cH
	 IUxAR7OeVlLQt67e0stP0xxNXS5P+YmYBtv/keGpQ3Dat3EIzuHYXORFLM1h3+l8jaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421351;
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
	bh=2+SKdh6KT8gMmgA1lu+xS3lPWgHaYdpbe+cTRPIfASc=;
	b=mkZ9vVCVJdEfP9R7LDzTP/W+E2nwiYYzz3Hm2WmEryNLYTqX1gy4wrAHBVWNNrBuhHeE
	 bW7LHoaARmOKtiTPFKRa1LFn0iVNJeQxD1GqZ1LAeZq7cOeeLEhEY4MSzU3fzkfkgyHUr
	 tKWJ6buPBTgocbeWRB4HJMVcRHWl02TRvyfwy4qmDGv+ITpqBGpT4b7jf3pL+6T6BLBJZ
	 QTDFyVMZVNBpm6bHA2EcUTEM2I52tsYN4WPaP0FCkLuFR0v6ZK2eR/4jx57WwxgnkiF9V
	 y2bF6y9jQi3hjJkPTGxVzdNGgV7WzmHHTgTPHK/X2Xq4kvtD6/us17RGFb9xoh+887g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=PSXRaU5S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.37
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010037.outbound.protection.outlook.com [52.101.229.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AF8606A320;
	Wed, 16 Dec 2026 11:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41AF8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=PSXRaU5S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qO+YvNjRmKZ4OlkJUdGqzkJEqPFaaD4v07OVZbkv/SUaaqdynS3KOryoPvRFIj55S6apC8bKOdFLsQr+hpj8V728BjbC23U9Tdkqpoy0OoWDkTVCRDD8pqGRFltBPOwZmjQRgl4CT7fKEhqrsEocO3VV4jxeV6HrALzPYWKlKWpGBIhOLsJ/xolgYEtYBJx0/vKWRCFdYymPIqWVc+UzIKF6VYBNtMq3ySLP3a6ibH5aGT+5TNl0kosatacNyE4vFgNNLSUvfC6+yZus54mnwSEhx4RUAVwIuJtCOtAJMz+/+bQZ8eMPOsYxiwnvtU1UpfSRsj6K8obiEMF7GweJtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2+SKdh6KT8gMmgA1lu+xS3lPWgHaYdpbe+cTRPIfASc=;
 b=M1sHRK/nNhLOF0VmfLOLSWDf2cJzIfFvHUb+cUe37YgZY2ZTMz+JTYLYbbSLLZWEGYtZRJ3jKLAnOyAPPxl1x7WArHFrZKyPTOvM9Z8uivv54+3zcy9secVdaUJGM6/SBVNRsO2W4/OI51ofSustwDWOdWp5yXcoOBlw9hxd5H3gTj/1bBMnNMwnJ9RgPnAjEa6rd5QP/IX3azR5smTsrbjHRZmmcHZ3SxB5W7XSq6wKzNCqsKaR38P/X6fPPQqmPEO0tIvaZzpfpT5JLShSgYVGE979uDX6nb7YloMhBQlb2mhbncnlughc7xGDkdZP6NokRo+y1BLvGMUYrj/moQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2+SKdh6KT8gMmgA1lu+xS3lPWgHaYdpbe+cTRPIfASc=;
 b=PSXRaU5Sd0seIlfqL7zdg9sVPHu5CsgrNRDGGRvl8dhsYFx1eplepuAOa+pw6NGgs+QfxFQF6voeoJbXjbNv/bV7XC/KPzyUnx3NNS7tcdy84Pb/Aks75oczP5QRXRtADcTfVlb3u3JFIwq0phcJxtAkCi4/zxJT0p2H6CS9wcM=
Received: from OS7PR01CA0255.jpnprd01.prod.outlook.com (2603:1096:604:24b::9)
 by TYRPR01MB12918.jpnprd01.prod.outlook.com (2603:1096:405:1b8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 11:42:23 +0000
Received: from OS1PEPF0000D215.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:24b:cafe::12) by OS7PR01CA0255.outlook.office365.com
 (2603:1096:604:24b::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 11:42:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D215.mail.protection.outlook.com (10.167.240.22) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 11:42:23 +0000
Received: from [192.168.1.82] (UKR-5CG1330JPZ.adwin.renesas.com [10.226.92.155])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 1A51830002BA;
	Wed, 16 Dec 2026 20:42:15 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 16 Dec 2026 11:42:06 +0000
Subject: [PATCH 1/7] clk: renesas: r9a08g046: Add CRU and CSI-2 clocks and
 resets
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
Message-Id: <20261216-divo-ssgrlpcsrc-2954-cru-v1-1-c86c73762e16@renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797421327; l=3634;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=QCSfjD/TX7qmuW9TtVyQfymDyrqBnMliNhs99HEhBxQ=;
 b=vYRE/NrMIK+bWzTSiGo2Uh6lryYTYWdesJHydf8VMRMI1nUboFNWClwLVg4lJBH5nLK365jpR
 qA4pMfA180uAlocF1JQ+jAscQzRx8kCrsF4GukD8Y+Lv3bz9OXbdFsS
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D215:EE_|TYRPR01MB12918:EE_
X-MS-Office365-Filtering-Correlation-Id: 349d073f-03e4-41b5-d454-08df5b69a6b5
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|22082099003|18002099003|921020|10067099003|261021121427099003|261102123227099003|261009221227099003|261009223027099003|261022075727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	Voewtl0t7hlCgDj8IgAPHxS9u7oahsq7iz60IGheXoIJP3gp5GtYmm2nT5DB67qobqfuV0IF5pFkZ+bImP9WzgtCAfZpzmeBNSXunE6X9ljNqzZj5N2YMVNJ/YXs7RrH0tFG6nkM97CG1LkHYibWyC9ZB7JdMShu9laOPgY/o1viOl6SXsiVaxgdLcge5XQW4zIwsFNA0wYZ1HDVFcmpZW0EsxJ98W1xbElGWpYgXhpZbL7UGweOJo0HQj3NeZxXUgSOFz3LlKhzbZqxY233PK4OzY1MF6kkmB/s8CwdUQdMsDVVaBIkUP/ASKy5mR3NzqP5MG23QUJyR8mtg0DB6oeCr2DSJUpQIT1ywt+pK5bkNoN39CcfwRyWEIANWh2dyirC3t8lZHHeb9Otb96XTx+L9yKwBz892TJTOt9yjjCIaOF/SHVENtq4baeQvVYaxBNbRGRduV84qIJg49hnK51wQyMLBmFlZNh1hL54d+k5SCJULWNKTMExLEkw8eSm1XyNC7Ur9GfvQSnMiDk9rkOII52HQVTZA0t3LMTjc71rjmAjyGiSC/G5r475VwKG+xYDZXvWcIX6YX1WVKuIhvXeqw/5KPKGnj+0jzxNcVYquuQAMQga5tXjbCCO8hxWPwDygAOPUTthKDrID1LbGp8nqCA3N+bM/kKvmIJm9lg2g1dxXFJsd7RlQn8/opjuUvkaFgf/IRifW9SWIKBK9YcmHoPh9PXgGyp+GuifKJdN0TdM2cCx1ahFvxO0UoR6
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(22082099003)(18002099003)(921020)(10067099003)(261021121427099003)(261102123227099003)(261009221227099003)(261009223027099003)(261022075727099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	c8H82JvXGgvLTyTR5eoCWEasgAm1UkDZps5IvV/W5HHKxUGovKQ2yNMTpCNPp8tPqScvZr3ARxIZhZx2rGiLMW9g8AgP6NI7/ktn0LCBcM0zNW/C0eq8fUeTuQWHZOHVPi3O3vEeS2zIr0GcATeIyxXUoflbwpxA+wHhNKaqoIWRbnRpf9uqDXVwnTlaJ5JdJo6VbRANCxjnepINSCM0MwdYDMDcQ1DILKfcbiUJ4GrqxZAZ9Su14qaEHfCLLczpIVvcmE3jMsAa1ol8VRoBrkevq5gP+Pm91O4USo2fbSIAirLmG20yzeRYazV218vf4GA8Nla4ec+aAi97tiBQV2CA8/8FBvT1Nbd64wqffChQN9Y5PV3X/1Hlk0A6IYBlfsVQwJiueOJDZMTfN0tJ8IILfIHjoLue8V5wSNlyVmiXIQ9Cl0oIDJwOP3bZIb/u
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:42:23.5883
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 349d073f-03e4-41b5-d454-08df5b69a6b5
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D215.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12918

Add the CRU and CSI-2 modules clocks (cru_sysclk, cru_vclk, cru_pclk,
cru_aclk), with parent clocks P9, P10 and M6, and module resets
(CRU_CMN_RSTB, CRU_PRESETN, CRU_ARESETN) for the RZ/G3L SoC.

Exclude CRU_SYSCLK and CRU_VCLK from automatic PM clock control so the
CSI-2 driver can sequence them during PHY and link initialization.

Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
 drivers/clk/renesas/r9a08g046-cpg.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/clk/renesas/r9a08g046-cpg.c b/drivers/clk/renesas/r9a08g046-cpg.c
index 3833f88125ea..313d89e37427 100644
--- a/drivers/clk/renesas/r9a08g046-cpg.c
+++ b/drivers/clk/renesas/r9a08g046-cpg.c
@@ -342,6 +342,8 @@ static const struct cpg_core_clk r9a08g046_core_clks[] __initconst = {
 	DEF_FIXED(".p4_div2", CLK_P4_DIV2, R9A08G046_CLK_P4, 1, 2),
 	DEF_FIXED("P5", R9A08G046_CLK_P5, CLK_PLL2_DIV2, 1, 4),
 	DEF_FIXED("P8", R9A08G046_CLK_P8, CLK_PLL3_DIV2, 1, 8),
+	DEF_FIXED("P9", R9A08G046_CLK_P9, CLK_PLL3_DIV6, 1, 1),
+	DEF_FIXED("P10", R9A08G046_CLK_P10, CLK_PLL3_DIV6, 1, 2),
 	DEF_G3S_DIV("P13", R9A08G046_CLK_P13, CLK_SEL_RSCI0, G3L_DIV_RSCI0, G3L_DIV_RSCI0_STS,
 		    dtable_2_16, 0, 100000000UL, 0, NULL),
 	DEF_G3S_DIV("P14", R9A08G046_CLK_P14, CLK_SEL_RSCI1, G3L_DIV_RSCI1, G3L_DIV_RSCI1_STS,
@@ -378,6 +380,7 @@ static const struct cpg_core_clk r9a08g046_core_clks[] __initconst = {
 	DEF_G3L_SEL_DSI_MUX("M3", R9A08G046_CLK_M3, G3L_SEL_DSI, sel_dsi),
 	DEF_FIXED("M4", R9A08G046_CLK_M4, CLK_PLL7, 1, 1),
 	DEF_FIXED("M5", R9A08G046_CLK_M5, CLK_PLL3_DIV6, 1, 2),
+	DEF_FIXED("M6", R9A08G046_CLK_M6, R9A08G046_CLK_P1, 1, 2),
 	DEF_FIXED("HP", R9A08G046_CLK_HP, CLK_PLL6_DIV10, 1, 1),
 	DEF_MUX_FLAGS("ETHTX01", R9A08G046_CLK_ETHTX01, G3L_SEL_ETH0_CLK_TX_I, sel_eth0_clk_tx_i,
 		      CLK_SET_RATE_PARENT),
@@ -450,6 +453,14 @@ static const struct rzg2l_mod_clk r9a08g046_mod_clks[] = {
 					MSTOP(BUS_PERI_VIDEO, BIT(12))),
 	DEF_MOD("ge3d_ace_clk",		R9A08G046_GE3D_ACE_CLK, R9A08G046_CLK_P1, 0x558, 2,
 					MSTOP(BUS_PERI_VIDEO, BIT(12))),
+	DEF_MOD("cru_sysclk",		R9A08G046_CRU_SYSCLK, R9A08G046_CLK_P10, 0x564, 0,
+					MSTOP(BUS_PERI_VIDEO, BIT(3))),
+	DEF_MOD("cru_vclk",		R9A08G046_CRU_VCLK, R9A08G046_CLK_P9, 0x564, 1,
+					MSTOP(BUS_PERI_VIDEO, BIT(3))),
+	DEF_MOD("cru_pclk",		R9A08G046_CRU_PCLK, R9A08G046_CLK_M6, 0x564, 2,
+					MSTOP(BUS_PERI_VIDEO, BIT(3))),
+	DEF_MOD("cru_aclk",		R9A08G046_CRU_ACLK, R9A08G046_CLK_P1, 0x564, 3,
+					MSTOP(BUS_PERI_VIDEO, BIT(3))),
 	DEF_MOD("mipi_dsi_sysclk",	R9A08G046_MIPI_DSI_SYSCLK, R9A08G046_CLK_M5, 0x568, 1,
 					MSTOP(BUS_PERI_VIDEO, BIT(5) | BIT(6))),
 	DEF_MOD("mipi_dsi_aclk",	R9A08G046_MIPI_DSI_ACLK, R9A08G046_CLK_P1, 0x568, 2,
@@ -627,6 +638,9 @@ static const struct rzg2l_reset r9a08g046_resets[] = {
 	DEF_RST(R9A08G046_GE3D_RESETN, 0x858, 0),
 	DEF_RST(R9A08G046_GE3D_AXI_RESETN, 0x858, 1),
 	DEF_RST(R9A08G046_GE3D_ACE_RESETN, 0x858, 2),
+	DEF_RST(R9A08G046_CRU_CMN_RSTB, 0x864, 0),
+	DEF_RST(R9A08G046_CRU_PRESETN, 0x864, 1),
+	DEF_RST(R9A08G046_CRU_ARESETN, 0x864, 2),
 	DEF_RST(R9A08G046_MIPI_DSI_CMN_RSTB, 0x868, 0),
 	DEF_RST(R9A08G046_MIPI_DSI_ARESET_N, 0x868, 1),
 	DEF_RST(R9A08G046_MIPI_DSI_PRESET_N, 0x868, 2),
@@ -693,6 +707,8 @@ static const unsigned int r9a08g046_crit_resets[] = {
 };
 
 static const unsigned int r9a08g046_no_pm_mod_clks[] = {
+	MOD_CLK_BASE + R9A08G046_CRU_SYSCLK,
+	MOD_CLK_BASE + R9A08G046_CRU_VCLK,
 	MOD_CLK_BASE + R9A08G046_ETH0_CLK_TX_I,
 	MOD_CLK_BASE + R9A08G046_ETH0_CLK_TX_180_I,
 	MOD_CLK_BASE + R9A08G046_ETH0_CLK_RX_I,

-- 
2.56.1


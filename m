Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797421398;
	b=o+svo1Ax6wRjDmmbJLxLJ51nzMvwyHEg6A87ZJ1ioddl/eSNVKyI7jDpkb5oqggxMnUE
	 mzvjQhsdP3ykyxF797iQIgkb0tzxYUMdKlRDrsjmXRZ5U/1Ms7jZ9F1rukSupn7/M8zZc
	 VZCTg8lC7miaY9N9FD5BQDkyl3iVsC1xUJdEItacVecLV0q1gODI/48tigpoOW51tde05
	 oIZVhfZEaoyhGqz0acz3Uo/UyjY/GNfnmrNlNDlzz3o0k/cvBhaNk6voyvuN45ue5Ao+r
	 lyDb65gdHVEk/CepbwodcTIfGsmH5sZdU14f+P0mmNM8NREzoZw3CDzihgF+lUj7KDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421398;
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
	bh=bwwvIGpvLMToY9dWIImiz4PG0s8O5TbLaZrH/A/1Sx0=;
	b=05Beb6xVOTT9G+hfa/YG62PuDqv4x8td4Q32hUejhWv6zBWexps1JhSPS6dxuloRp8dI
	 uUw1jCV6cMjXP7nrqgtWpj0tK39TUZPkiyzk5qLl9YedPFRDes6IDKux/qpurVW2x3c0T
	 nkccN3gzvbjqiq7qTG2JGwLC6hsurNgfoCavBegsHQcOzoMx7rPjylpmXuHGcnBbjAwao
	 oXHSpTdojoR8Y9k9UZ2WD1Q9jRQM+cUULZGbXaKgblyvHLuGY9wAdTNo44A+PLlLWGI6H
	 bGoXuNo4uJTU7IT2u4mDhSqiH0kMfDbrNXCEQDWaMUyEra1t8H+CNeuuWP3cHseQ2RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="L/R73R4m";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.28
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010028.outbound.protection.outlook.com [52.101.228.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49BF606A31D;
	Wed, 16 Dec 2026 11:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B49BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=L/R73R4m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P0H/B0AL/ak0/wL/Bn2gRYGxnnFZ/RWV46D5V9AjS6PtvxK/vXbEltdwgoB8q9VunjHyoKPruaTV1ZNYVtPgF9SkViaJ8UQDQNxfYX+jVFhpe7RUtjhS28DMSVar5mK/rU/u+sNwrXjsXW3FhoHsiIs/c87lPgNBCxObLZWB7RNW/e47N0mREuHDUy7a4bi/S1Vzz40Suh42JBT931zgmrVg12J2Nvut7NrLhlQLkiW+ykDi8rd+JVeSfO+ZvPp5AKsnCTlaiixeRJQdVrvVsSIEntKwWjg/G7sxiDQZtY7DeAINx6I3a9lrnTf7p0N5W8s9KLJYenEnUmIaR+70uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bwwvIGpvLMToY9dWIImiz4PG0s8O5TbLaZrH/A/1Sx0=;
 b=iVF4Ugl7iuw2rusTL19qzsF8EGQvyZy4rki4tPEDzKttmy6DQ/2qY0IDIX28ee4SRmdIaYMtin1vy23QSiUuB2Uk2HgTK5jQLH+eVYsknct4VtF1FOHGqHPyBZBsR/+wULVYIeWFSCR/Xecz8U5iMcp0tjlECf7sYQWtmcxEuVbmAl/39Bpqr/2oiljI2lHbEE/UQUAoppwR8Eh3E25hwY5OZhBvJnXlkpLLQ0RKZq1avbeTk+5Evfdo+WPTzI52PVcmdgte2Bx6VksK+9bKK0Mj46ogybVOAZIZb5ahE795nMOn8TG9d7NjJ9fDSRWdaeJJpVDKvGdZFMbxx73Pug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bwwvIGpvLMToY9dWIImiz4PG0s8O5TbLaZrH/A/1Sx0=;
 b=L/R73R4m91rlmYXHXabHt1Td2IsKwCLJWcLieboQNI0j8iYFIpEso5n+TuxhIb6EM2sLYTNckgSi3n3I+N1zWfW2Oq++L1t9GgHHxarnMf75qZ+7JqqaXkVubVTA/irhAq8p2pwDRhEroh+LmVk84D5ioiOIPHgMso+Z33VYqnk=
Received: from OS7PR01CA0315.jpnprd01.prod.outlook.com (2603:1096:604:26f::8)
 by OS3PR01MB8617.jpnprd01.prod.outlook.com (2603:1096:604:19d::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 11:43:14 +0000
Received: from OS1PEPF0000D20E.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:26f:cafe::2f) by OS7PR01CA0315.outlook.office365.com
 (2603:1096:604:26f::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 11:43:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D20E.mail.protection.outlook.com (10.167.240.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 11:43:10 +0000
Received: from [192.168.1.82] (UKR-5CG1330JPZ.adwin.renesas.com [10.226.92.155])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 4D385300024B;
	Wed, 16 Dec 2026 20:43:02 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 16 Dec 2026 11:42:12 +0000
Subject: [PATCH 7/7] arm64: dts: renesas: r9a08g046: Add CSI-2 and CRU
 nodes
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
Message-Id: <20261216-divo-ssgrlpcsrc-2954-cru-v1-7-c86c73762e16@renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797421327; l=2571;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=7MxG3czl8/GognV0vvd9ZSY91ibkQsWW6blHcb3fltg=;
 b=njnM7gRvsmZdnEjfQhI2QotMmoi31+lxZMOhvFfIHYBkRcbLGShfJDEAxdYvnWptzoAHFotJo
 msu6GprTt87DroOuIPJYGdJGajfo0c2ARIL46iIAkiBrfZ22xzKLfu1
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D20E:EE_|OS3PR01MB8617:EE_
X-MS-Office365-Filtering-Correlation-Id: 8809b89a-8f95-4d8f-253b-08df5b69c2a1
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|7416014|56012099006|11063799006|261009223027099003|921020|22082099003|18002099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022115727099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zzninIVpwOjZXN3vFS07TQr/EhgvEt3OE2VfefqaZ4kfPjbOVP09iu1DiLrOTIuZ/hEUWTYx7a8rXRkkKichx0AdhTHOjWyk6C0p6yTnIguGjFZ4JzDIss8f4UZ7tyzVkssONrroJpYJXAIl+qGNEB+YfMlRPQSFAv79A11suzx8CQcozLCpMo2e02+xxt6kcMHq2qK2BmxziHhc6LrJgCB5dHfsd6HDOrpL4No3gdpTf21c8Hg3q1zLARBlUAyZexjle1xS8dvpoqmlUkyaglD/LT+ITjERKnta9oDDfzskxE4K1JCQ7om07BxelNApevGHwphP1A01KR1PvlHZI7znMtlO3kYHbRVChcmwJGAtJsrazj9aNkQrNYeLFajNxIrjt3+LkRb26bmogvNgx9Wi+w155PXp0vdU8FsQnVN6zRJCtAVR3boWI7QZTegPj6TdhaG3RUGHAWT7WcJ1Vw4TjMp8obDHivKoGZ+zDx6Rrpk77dMSoHg94+Tx/w5RMCQI/E73tE4oybo7AaDdgAGOHT/9s5XLEW7p6K3tjQP/+0umQp9E1KfOHm/YSFs+QjA57KsO5nycHjJobON1c5bM9c+iM4/xmosXRBY5Uox2WhUtJSJt/nr4F7EkeomCteA0kjjAykaol4iArK7vmO4bSA60o7lC5YYXAM/s4UWFbkt7DE8zSnuKDH7Z6xLsD8NlOPKmOCBcIhAkELoUHHollDprmtigf/Zf9n+Fz1KFZmbHWPogDsqTjQbq9UNM
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(7416014)(56012099006)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022115727099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fUCNurfDy1x+93x7bmpmbDpiFKHtjs4vyqenEF4t+2b/Kc66K+g5tDTMwD9sUwAK+eVqncInu6haExSSCKilt2+LsHbdRQwShzJsun8mztxeVa03GdcP5BlxdF1PhQvCd0sGafULGFJyCYwcoYmIVkGFkm/oR78TqQwUtmLQDaDTKP3EUxFY8DORN37xjToESMVdfSLFUU1fuJ4xxSQsKCT8EoP2nmNnWtwedBYx7wJfzau38Kd2UNN6efwQYHpssQPwWOA9E9w97G4gBL2WXrUl0gmCQw1omXxzhT0yppUB9OXy+ePKbk4al94JdLRTtuNIJ9tn+XxJygzsk0draA5Lit/bChzL0lFrrl5aqAUQJMfQx0EoMoeg0g8ikzY5UWYCUCD+fJqgleRRPGDAhtJTYgtVbRgUBV/TiAMHNFeZT6yKbDUnhMCWrZi4dzSm
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:43:10.4300
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8809b89a-8f95-4d8f-253b-08df5b69c2a1
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D20E.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB8617

Add the CSI-2 and CRU nodes for the RZ/G3L SoC.

Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi | 70 ++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
index 95f940cf61ae..cd75c885e78a 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
@@ -772,6 +772,76 @@ ssi3: ssi@100e4c00 {
 			status = "disabled";
 		};
 
+		cru: video@10830000 {
+			compatible = "renesas,r9a08g046-cru", "renesas,r9a09g047-cru";
+			reg = <0 0x10830000 0 0x400>;
+			clocks = <&cpg CPG_MOD R9A08G046_CRU_VCLK>,
+				 <&cpg CPG_MOD R9A08G046_CRU_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_CRU_ACLK>;
+			clock-names = "video", "apb", "axi";
+			interrupts = <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 197 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 198 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 199 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 200 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "image_conv", "axi_mst_err",
+					  "vd_addr_wend", "sd_addr_wend",
+					  "vsd_addr_wend";
+			resets = <&cpg R9A08G046_CRU_PRESETN>,
+				 <&cpg R9A08G046_CRU_ARESETN>;
+			reset-names = "presetn", "aresetn";
+			power-domains = <&cpg>;
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@1 {
+					reg = <1>;
+
+					crucsi2: endpoint {
+						remote-endpoint = <&csi2cru>;
+					};
+				};
+			};
+		};
+
+		csi2: csi2@10830400 {
+			compatible = "renesas,r9a08g046-csi2";
+			reg = <0 0x10830400 0 0xfc00>;
+			interrupts = <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD R9A08G046_CRU_SYSCLK>,
+				 <&cpg CPG_MOD R9A08G046_CRU_VCLK>,
+				 <&cpg CPG_MOD R9A08G046_CRU_PCLK>;
+			clock-names = "system", "video", "apb";
+			resets = <&cpg R9A08G046_CRU_PRESETN>,
+				 <&cpg R9A08G046_CRU_CMN_RSTB>;
+			reset-names = "presetn", "cmn-rstb";
+			power-domains = <&cpg>;
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+				};
+
+				port@1 {
+					#address-cells = <1>;
+					#size-cells = <0>;
+					reg = <1>;
+
+					csi2cru: endpoint@0 {
+						reg = <0>;
+						remote-endpoint = <&crucsi2>;
+					};
+				};
+			};
+		};
+
 		dsi: dsi@10850000 {
 			compatible = "renesas,r9a08g046-mipi-dsi";
 			reg = <0 0x10850000 0 0x20000>;

-- 
2.56.1


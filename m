Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390600;
	b=tXtd0UHHB1zmKVlBhWL5qNjbN3Qy1Vgxe9Bqfx4cIp3R8I/LBdbI8y7Jn1pOKAosOeZO
	 JvEiBgits7PEU57Ue83yLX1OSw4KyCP4MYDdImsIVY78/5NNo9q6Ri3igTg2R7VAgoMTB
	 Xm8TWk84AnpJkZUyAOMAiGxxqXMUNv6CbrbW46lia+y+p86hc+DyS+8oNXK9pzTWM0980
	 RdHm/hQQR8sjDRLhPrpcdPT2U+RmCVPbaJiA3sUwJ28SuLxLFk9+GtyTtAgunGCvAmSAh
	 dWbqLaeoQ9sanbyMloa3+B92h5tFL3yPDQJZmnIobZAJZVK7SNcnLf+7z3OsYBko1Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390600;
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
	bh=QLDljE9ZyhMuxCSxCAM/6c+IpvHPtqhaTInJkwxi5hk=;
	b=MnCNm7gJfBNlNbndbObsXz0C6e5csTry+x8+fGwIcGWW5OfPjYeez9LGdgibxz3RemjS
	 pm969SGrHOUlVC2RacTWC5du7t/+eNk2fIpB/QLrGoIN/WlvDn5xnr9GVEVJcXGt+g39b
	 8yAYMivXB9GmT2IoVYYBib+LG+s8kxgbQ3QbrrU5wx0KI5P1W2iqXh0DWPoWIPshTte/G
	 wtdv7tPAS5QcEP6VhV90FLZyB+J3bhu/UFeZfe2WUUPFAWLP/A5ko0ykcy90l7tVjXVM9
	 MI8ECYWlntfKySBPLoND1xeKVCxge+cOy8mwmHi3HF9Dshj4PGJn9yKkwmkQO2tvZPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=lYYRkrzV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.30
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011030.outbound.protection.outlook.com [40.107.74.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE54B606A322;
	Fri,  4 Dec 2026 13:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE54B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=lYYRkrzV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eukR1CDoQfyHk4E26SKye2rB9AzGhCpgBkfyPFa/mnFWo9+VXywQIb8322py7tEM6n2yfPbO00JgHqYwd7jZy0SnvZ7aUqeNR7I0AzIFYYi1ZIFFyPFTaGmsxUsDhxCqIGsIHzIkFE5yjW2OF+WiVSPmU1j/BvbLfSx+3vEkrbpvAaIt1thWVttJFwi4nVjogZXppgYMaBZXUWGQhnmcpezrzkY2Z16zjfARO8eKxpErYN9m4BNZvmqmcRMpkl7i5PgsP5Jf0KDI2ZHuVYk/HvJejIeokKmalAUQ149EdugdaBaVeidvxxrLIKUoTyRdyUIa8JTUAj6cBjPX0KcqlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QLDljE9ZyhMuxCSxCAM/6c+IpvHPtqhaTInJkwxi5hk=;
 b=KxaekANdIaa1cod5xmgwbx6AiBeePQQn6l99NUulH203n3hZS3irS235xnvQlyzfXU6x4qBZQauDvHgq2lgk/N7GQHhxdtCEBAMM+wOOwj2t9iRCV3Pos0R1NTzkY+Bq5cwV3t8xD9LDG/VuWuwunoD33AwTTZgXKB4j/hKFdL19dAeC1/vs2Jgg/DtzoP/hVHWb5vNwtqP4X2zaTP8DEYE8KsN+cCIzlRI9ZkpZl5fYgdoNGmnKaPb0lkrBJi2Kr0cwj2btb7b+QBVY6b9rz2duVZBhkTmPZYBOE03MRp7JTwge70fTEIj9xrzM7c1ZRUjqg++aU/6OlLnMgF7/vA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QLDljE9ZyhMuxCSxCAM/6c+IpvHPtqhaTInJkwxi5hk=;
 b=lYYRkrzVqyjQQbbE45eQuu8JPNrj+z5epy4o3npH/I12uSt/c6gjYo3aBy0m00VtyJpv8Edn52VXIR8rMLBn0pdSwMbQf9L/Iqwhd7nUnFm6uTil5wnrx5JAlb7JkYvXD8uVB5NK7PeE3ZTDZT3jlxZeJR4zswG1jkvWWmxwzjw=
Received: from TYZPR06CA0049.apcprd06.prod.outlook.com (2603:1096:405:1a5::15)
 by OS9PR01MB16196.jpnprd01.prod.outlook.com (2603:1096:604:3de::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:23:16 +0000
Received: from TYO1EPF00005021.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:1a5:cafe::79) by TYZPR06CA0049.outlook.office365.com
 (2603:1096:405:1a5::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:23:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005021.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 13:23:16 +0000
Received: from [192.168.1.82] (unknown [10.226.93.179])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 7C1BD3000290;
	Fri,  4 Dec 2026 22:23:09 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Fri, 04 Dec 2026 13:22:06 +0000
Subject: [PATCH v3 6/6] arm64: dts: renesas: r9a08g046: Add I3C support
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
Message-Id: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-6-f502c6f6947d@renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796390540; l=4840;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=pILNgjY+XWRdynN1n3QQMToQ4x99+JCx/okvQqaHPsk=;
 b=aELj3bK7PllkSxbj1Mjl/2UjxmBdmLvJhgPHUfKOYMcUuUpemSDJ4ymyHL9M4F9u41ZNuH4Gf
 j753faijRnPBku9zUgfRVbUOUouHjKZNuFD90nJ4aVnA00fEZW7rSBI
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYO1EPF00005021:EE_|OS9PR01MB16196:EE_
X-MS-Office365-Filtering-Correlation-Id: fc711202-c1cc-44b5-d634-08df5209c15e
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|7416014|36860700016|82310400026|1800799024|921020|56012099006|10067099003|261009223027099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	xA6dyvrUqhjukR23r7nZsi93EeSTnxQYDXqsOjMdl+rr8BcCvTBNXJaYclY8He9JvnY6Pg/iKdr70RCR9tkA4WtqKXAojWKGn+MhUxmNe+gnWYCHCyxgqsFwPWdOPCPd6yLJ5JChN0L9fPcj6kkpiEOaRVMC5ZH4w2ym0iy/c+mfVmSm/HxU8Nx5sx9ZNXb0ItJZkHjv9zbtqlXpfRiXUFL4sUCcT8fbM7eO7SvR/u0d7Afz4JqnztFVRvjMjZckrTbOueKz9Zx8mtUoLjLLNMoFbNC1re1iAWr2RmXAYWCjTGBoabtcuDyIZps26eCkluh9AGcGTyy7mbWllvDAyoZ7s5Ndc1n5RtI+o7/jY1LPAtmc7+HiPocFoBrHyrQ/iFZ3vPIaTZ/UI7hfHy+lV9qY+OvwPGdDMtGODO8cshlMJOW1RY8N8MzBgCkM4P7Tq8hC9rpohFbK5LpU4nCk6O5OM1LLRW8UQuZGPu9LCVkxRc4fY2GSYDD9VMpdb6rZa5MU2b/H7lfK1oD61SOTtRi7NRl/e/RwLgVdwBA4z1iRBvBx1mio/2emJpEzcc5GhJdrpgooLwCZCMGXkO0qh2VgZPpzRnfkiZOYsHGbKlLRW1bNDPSaZxnzCtn0VY0jhYaSqV23cDUALLa8oJOTGjcMukExK5YlhDTSONJA6jcDGBDbotzBO9iMie5+cOMRE4E2A3jvihT7QK8MZMVdgaADXAtIjjf5vAchvYuuOdXdt1NIfAU56GBlbpZlBacb
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(7416014)(36860700016)(82310400026)(1800799024)(921020)(56012099006)(10067099003)(261009223027099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	QZn+uIjN5t0jgLHBkxFPP/fezLR8kDBsV4xfmHNT/Pcp9hDjaG087yaWrIW2EqMSgRVkHCxlBMxtd6vuk/+hf3w4TTIYvwTC61NEwMDvSW5Wj5F/43E2UheHJ28FPYDg9u9tVKmHAGF2SJrSs2c0XUkJ2nAS72jqAMmyDeJUJTVJ/zH6/I24NX5xCyl1Alamn0iKWxJG2nSy0VMzv0BJrTSLogLk/XqrX/NSuL5Jhsh2rusayf9B67sj3bPa5FqVGhXQnX/afNsyd2yMvBtpOmYJyVxGmN9ZQEjsLJvxvp2iRBlRFah6EIIgNLAltSaH0geD2SzOqKhdREsqHM2hZKjsmMPX894VQIvkPCnhkA+BfYnnLXsPd7E1insdDL5Vx5sEgNp8hHVCznrb/0YYSsq+ew6t263IUD7gkBlXLgGxBxo1NDTH6QSo+wiVfO40
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:23:16.1787
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fc711202-c1cc-44b5-d634-08df5209c15e
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005021.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB16196

Add the I3C Bus Interface node to the RZ/G3L (R9A08G046) SoC DTSI and
enable it on the RZ/G3L SMARC EVK, together with the required pin
control.

The driver only consumes resources that are common to the RZ/G3L and
the RZ/G3S (R9A08G045), so the node uses the SoC-specific
renesas,r9a08g046-i3c compatible with a fallback to the
renesas,r9a08g045-i3c compatible of the RZ/G3S, following the bindings.

The I3C pins are shared with RIIC3, so the controller is only enabled
when the SW_I3C_EN switch is on.

The I3C I/O voltage can be set to 1.2V or 1.8V on the board through
the SYS.3 (I3C_IOVS) switch, so configure the pin controller for the
selected voltage through the power-source property.

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Changes in v2:
 - Declare compatible with G3S fallback
 - Sort the &i3c and i3c_pins nodes alphabetically in
   r9a08g046l48-smarc.dts
---
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi         | 35 ++++++++++++++++++++++
 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts | 21 +++++++++++++
 arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi   |  4 +++
 3 files changed, 60 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
index bb69e5e3528d..7df7e80d1b00 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
@@ -661,6 +661,41 @@ channel2 {
 			};
 		};
 
+		i3c: i3c@100e0000 {
+			compatible = "renesas,r9a08g046-i3c", "renesas,r9a08g045-i3c";
+			reg = <0 0x100e0000 0 0x1000>;
+			interrupts = <GIC_SPI 354 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 355 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 358 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 359 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 360 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 361 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 362 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 363 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 364 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 369 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 370 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 372 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 373 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 374 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 375 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 376 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "ierr", "terr", "abort", "resp",
+					  "cmd", "ibi", "rx", "tx", "rcv",
+					  "st", "sp", "tend", "nack", "al",
+					  "tmo", "wu";
+			clocks = <&cpg CPG_MOD R9A08G046_I3C_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_I3C_TCLK>;
+			clock-names = "pclk", "tclk";
+			resets = <&cpg R9A08G046_I3C_PRESETN>,
+				 <&cpg R9A08G046_I3C_TRESETN>;
+			reset-names = "presetn", "tresetn";
+			power-domains = <&cpg>;
+			#address-cells = <3>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
 		ssi0: ssi@100e4000 {
 			compatible = "renesas,r9a08g046-ssi", "renesas,rz-ssi";
 			reg = <0 0x100e4000 0 0x400>;
diff --git a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
index 517747aef36e..a924adb43200 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
@@ -15,6 +15,7 @@
 #define SW_GPIO8_CAN0_STB	0
 #define SW_GPIO9_CAN1_STB	0
 #define SW_I3C_EN		0
+#define SW_I3C_IOVS		0
 #define SW_SER0_PMOD		1
 
 #define PMOD_GPIO4		0
@@ -154,6 +155,16 @@ da7212: codec@1a {
 };
 #endif
 
+#if SW_I3C_EN
+&i3c {
+	pinctrl-0 = <&i3c_pins>;
+	pinctrl-names = "default";
+	i2c-scl-hz = <400000>;
+	i3c-scl-hz = <12500000>;
+	status = "okay";
+};
+#endif
+
 &keys {
 #if !RZ_BOOT_MODE3 || !SW_GPIO4 || PMOD_GPIO4
 	/delete-node/ key-1;
@@ -209,6 +220,16 @@ i2c3_pins: i2c3 {
 			 <RZG3L_PORT_PINMUX(2, 1, 4)>; /* RIIC3_SDA */
 	};
 
+	i3c_pins: i3c {
+		pinmux = <RZG3L_PORT_PINMUX(2, 0, 2)>, /* I3C_SCL */
+			 <RZG3L_PORT_PINMUX(2, 1, 2)>; /* I3C_SDA */
+#if SW_I3C_IOVS
+		power-source = <1800>;
+#else
+		power-source = <1200>;
+#endif
+	};
+
 	pcie-clkreq-n-hog {
 		gpio-hog;
 		gpios = <RZG3L_GPIO(G, 6) GPIO_ACTIVE_HIGH>;
diff --git a/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi b/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
index 91b2d0d43104..5959e62ad7ed 100644
--- a/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
@@ -13,6 +13,10 @@
  *      0 - SMARC_I2C_GP is enabled
  *      1 - I3C is enabled
  *
+ * Switch position SYS.3, Macro SW_I3C_IOVS:
+ *      0 - I3C voltage is 1.2V (when SW_I3C_EN == 1)
+ *      1 - I3C voltage is 1.8V
+ *
  * Switch position SYS.4, Macro SW_SD2_EN:
  *      0 - Select I2S0
  *      1 - Select SD2

-- 
2.56.1


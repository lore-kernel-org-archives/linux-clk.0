Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317922;
	b=5QEaSR9BCgcTuaealMsqXyNzlsR4i8DzKx3QTqyb26d9lrF/kN7R7RsgfDlzB/QfaAFB
	 lC4hS0zOwicB9H50/fbKvD1ragtBGijiPcQMCt07Crutg0IAIoTz50BJttbLMAOivpukK
	 jgOy8AtjqT5tOr6zO+vrfuN68dR6Klzbsem7YJkKzamXSY4Kxf9vAWT7/MlgGZ0ZVPzM2
	 6Yj7NTJhEH3F4Tin9cseennudmEGqzEhDcdkoXmrxRZuPGaUkQcFNqcJABqgyJin37eGd
	 YlsmnCvZQeUnsUu4zEY5GwSyjRtq7onO/zkw2i6rxtvVcjAgehWZlG/xdbuyzHiRMHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317922;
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
	bh=iwxjIFueQv5uNA1oE/1jQ2ngGI+Dv4rXUgClN4oXCFE=;
	b=OZ6K6wHcL5xfBBTmV5VVa1QH2yj2WvhskmXb+8/RkLLkNdUHW75af4vP/mD6nYsckomY
	 u37qUDMqLv6W+gG0RJKi2KntYQViyvdKouWQPtv0CB1W9Xv2c09C3GVtkVtcqqYeVd8Tw
	 B52DwTFCWTO+E1tkGKFAgSDZe0bt/Cfn2oKkmA10VU7Ux879JtvhLKUoMY+HU/a7E8Z6x
	 +mgvm7P4k4+e4qITqBg/jLkCO8TKqemue2hZVtrouZXl1Y8xrs64ydNrlG4ZeZAJdCXRK
	 gea2KdZFcUSB+e0TKBotVcU/8N1icxolVO40/EQuHPEzxihbdCrDcpQ05PltFJiM3VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fB5q4PTV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.6
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013006.outbound.protection.outlook.com [40.107.162.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37B6606A337;
	Thu,  3 Dec 2026 17:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C37B6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fB5q4PTV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OSxpb4todn4jnunyci9uQSqlDqIgFSaKktsc0AEHclgMdNA5SDHQ90eP2SU6Mxwd8XYwT3YWDZeYVnxDkU+psC3mowX46WAd/wNIalcBk0tElljh0i51qH1pgJ1aF/3WJzrOJN9p2Ucek0X6+vAw5c+VXPyloDGmN886BkNaV8mYleznVnPhiIlUmTObRXy3PvuWX1nLJrBl8Q62b7dvNgU2RTNvstRqOxl9Db4yiviox0jxqhXDltel1HR9lWOY17MoMaG3HDvRtuqhNvuzQ663AzRmfwgRvu4wIyZ/unWISVn3bTpcc3Kd9QtPq2QG5OARkHov0cb24Y6Ey99qmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iwxjIFueQv5uNA1oE/1jQ2ngGI+Dv4rXUgClN4oXCFE=;
 b=oquGGe9naJIb6mbHpiCcxfUrpKtdOIR2Z6Egz8Os19TiLZikfK5I7j4dUGlN8TuuJB93qYSSgbXq56CNy9TOVeSMO2+/gnDZTgVTVHV+dqf4IFCzdnfbeLxwiBBEFhs1ENLj9esSlgmJxL344ySlrJGDsNZtBX05N4ilJGPak9CxCYRP0NFxUHIrTtIpfmGJ3G3PN2nBTxfRYfTrBOugiT9uHtUDp/AFSgejkkNjNi5LfwSTfueCzcAn4Gczrl/mDOMAbX+j6AqjFy7IIU2U3R98gXvNUSTg/NLOQuBMuA4HsLwEmY/D8Qfxwf+RJTmRhjiZlUlurhXcnxb6WhAaIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iwxjIFueQv5uNA1oE/1jQ2ngGI+Dv4rXUgClN4oXCFE=;
 b=fB5q4PTVOXLngesNp3RnXk+HRg/rNZpy5wE3CSZEH70jbmNIHE2QBs1qoxy1ixkyRtHdLBNbF2qDMgakt4RqK3G0RuIKQWK61C+WUftURS0Q6jAEus4boIjokc1F782ZFIA2VgxZMpgRjrfNz6iGUegfDjxPxoRaBj0q+PusHsksKMuKRTnPRqffXcMzMjxu9KCEyFJIHoLhWLWKQ1Dk8fTP9v87jb9SVD3W08Zejd8x3/zgdl5vlPPWWDEhA9kO/jXa02CDQfCd5/INDQTUxpIZIiHMCQQLIV8zwNy4cMQvZ9tt1uT63GYGKU7fXsXuFpaQJbwgOWoYd2FOnKvp0A==
Received: from OS6P279CA0074.NORP279.PROD.OUTLOOK.COM (2603:10a6:e10:3f::11)
 by AS4PR10MB5223.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:4b3::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:11:57 +0000
Received: from CPH1EPF00000524.eurprd05.prod.outlook.com
 (2603:10a6:e10:3f:cafe::96) by OS6P279CA0074.outlook.office365.com
 (2603:10a6:e10:3f::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:11:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 CPH1EPF00000524.mail.protection.outlook.com (10.167.241.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:11:57 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:13:01 +0100
Received: from localhost (10.48.87.14) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:11:54 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Thu, 3 Dec 2026 18:11:42 +0100
Subject: [PATCH v6 4/5] arm64: dts: st: add LTDC pixel clock mux inputs on
 stm32mp23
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
Message-ID: <20261203-ups_mp25_clk_syscfg-v6-4-76d65d1b811d@foss.st.com>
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
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>, Amelie Delaunay
	<amelie.delaunay@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317910; l=1062;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=QyRvk8Ad+duS2yBqpiTNOtezjJPyeiGNsUFBB3YipfQ=;
 b=DpVglfU1Ol7m7C52dHU9mAet6d8Znib7c6tsd+R7DfjbVPYLpgCEyUwxpKmH+8PIBe0Nb7Sfb
 h/jwi10Jep5BPS7/FdWb241j6KRc+DZC7lIqjP+qi1FI6jPCQqmOb9s
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000524:EE_|AS4PR10MB5223:EE_
X-MS-Office365-Filtering-Correlation-Id: 17f3368e-0feb-4e63-0e03-08df51608974
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261021121427099003|261021123027099003|10067099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	eHwxqI+gMyRkx7Cn4vJLacfq0yAs/xVY8Re1A6oCsdz2hhr8JGUXlKLqvyX3TxDpMY9kkeXBegqyCtTQHYQEnatUgKFAgnXBQTG+FO1n0IQCgz01AN7Lpw0gIUwxDIQGEHiy45LPRhhYXF1ED5Y9J0uh/qpLoA5HaSrzKqw6siMF7WwEXlW2hGqbP3mV6thiuga29K4bgoNOhGZ7vLWyY1YZPyTG6ecTlpbtMe2nt60ZZPW1/SxXjxFetJEktonfrx6O0nFP0nw08pVMXdCuOMy6uZpdiCdIciaMgZ4Iy58HjOZFRRZ1MX7Se030jyZSae6f7Bbj1geD2M+fbLdMrZYNKz1L1Q2PWGcPmL80GrdDwm44AZDPMZeBue3XfGFUmr65xcqxv3ZJsz0T5GkOlmkSAeCIFM3L0GkGGRK1l3sEq0E4mEwBTLPMHmevgfnU7wrfKAvI6Ac/SVJkpr5zZiejHIfUtcaC1bjus3LQFxB0CUD15iVQTQnMii1a+C2N0zi8bJt/918blm4QYJru80KXGz56/VyuL97IuOMzQnxHBjS1yoiv+dR723Ee2VO4ZfRYciS4+bnVsPDZRKWv8dwkbCsXKQwuNzIE+fPEZh8SFjX7QwEdxZLYHODfLN2/FC8jIRIw1iPpOuJV6Uux7arEMrFBXDYtteIQrO4KnHRPvbJWUbZyMcbr3Ci6j0Tbo41rus3xmcYkQj5zHcy7Ag==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261021121427099003)(261021123027099003)(10067099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cj9hDvySrR3hg82vuqN9s8prGascLcaCU5LbC4kSYwCitEdOwiW7bcnXhhCa/Syb10GDvaGZ5ovImA4eUaoRRqWmLkf0TvZ24EPpHrOeqWTAqY0TcMR2RKErs45TppagaGDSzZIp73fE+z6bgpwfOAeOnJwSOKFV33lMTUuPie1FbAaa5WSiUtfwoQMll/IrpxL6VzItQ6OD7+14MmOvuisL2XKHhHiqC+bYBWXnsJAcN+T39iIX2rEC63yW8OjmoqRyBxjUvu36hFRnpfJPSzucBRWteFxjCgqD8i7lJvqKZ9OftZg8l08AT5elk5HUXr/QkPj+Y8PZ1CLq1FQOdFrWUSG7K+wCkcLKFYyR5FtaVlUlavqXwH+pGk4+Wbp4Fvj3Jza81C9fnlllFXM9rhq6WsrVevQc2QUiESjtFJpMP3ipEanQBtKcSqPvacr1
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:11:57.3726
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 17f3368e-0feb-4e63-0e03-08df51608974
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF00000524.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5223

Describe the inputs of the LTDC pixel clock mux in the SYSCFG node of
STM32MP235, which is the provider of the LTDC "ref" clock, and add its
SoC specific compatible.

The LTDC of STM32MP231 and STM32MP233 doesn't use this clock, it takes
the LTDC kernel clock directly, so their SYSCFG node is left unchanged.

Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
---
 arch/arm64/boot/dts/st/stm32mp235.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp235.dtsi b/arch/arm64/boot/dts/st/stm32mp235.dtsi
index 7a87c344a4fe..a3423c247df5 100644
--- a/arch/arm64/boot/dts/st/stm32mp235.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp235.dtsi
@@ -32,3 +32,9 @@ vdec: vdec@480d0000 {
 		access-controllers = <&rifsc 89>;
 	};
 };
+
+&syscfg {
+	compatible = "st,stm32mp235-syscfg", "st,stm32mp23-syscfg", "syscon";
+	clocks = <&rcc CK_KER_LTDC>, <&lvds>, <&clk_dsi_txbyte>;
+	clock-names = "ltdc", "lvds", "dsi";
+};

-- 
2.43.0


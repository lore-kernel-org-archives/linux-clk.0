Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001438;
	b=a5PjxmJ6vjfYNInpDPMSQU25kU5fC3zOLp/QJT9EVDl+dYDwGGqnnVC8Qr7GKuPFZy0s
	 jws+F9EzVN64dfxa+0PRcUuBqJjDXnIZ8vpLnykHsAFFMWD5H7ieIhhD6nCdhI0irOdoW
	 DFEfJKcuQq1d08t3vIlhWZ8Oomqp8lvZFLWWEFiI51RWObVHcOfMFEY6lL0BN0Rg8IvP7
	 H6cvSdgAo5YLgbRCJumddx+w/7vUvu1BOsGtcslET2z3wSal2FFB68yttl8iODM0jGmZf
	 oWF2+y3FBk3mYxFIry/u7yFtK5kOXL0SZadNmE1rRola0idGY/WwjjyDjro2NTzcQ1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001438;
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
	bh=MNLJdnBCpCTJibSXVdbAe7BuFzO+TW/CMweNH9V6n94=;
	b=LBHpHJUkzVu2B1epCkA3hLRBmuqPkwDqgP9sgHcU/UUyYdO6sPWqGhyFmV9jZYvr2iHi
	 ObT6VZ5K8zF68A+Mp7u9StZity4JB7ZClHBPuxbBwRW5fsWPiLRbKtMi8E4nJBquxvz6M
	 cvsrMMtY6GkfjtJCblUCIoj4OYI9J5EnfdoN3gKmEoCzRoC1VgiIZTmQ6m1yor1XsWz3O
	 jP+2V3hR4Jae4ptLz7FZGa7YtLfhSzlIzaPFCgLFfK2d1dD7cPSrth1br8xq6koWDbbAl
	 OubnQl9kN59l20oLzOkvCw/NxSonrU0Clc5h8KTC1+lAcnexI5WrEsMRhpK2kbM5IBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="ZrNU/POj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.16
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010016.outbound.protection.outlook.com [52.101.69.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9AE606A335;
	Fri, 11 Dec 2026 15:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA9AE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ZrNU/POj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kg3ok0T3BzafCizhxd2+YZxt5Ac/M8n5E7AQPO0BWrb9q1+ISgm4kDX+JEZdbtPRctCYAFlJAyfgXygmvoC8tnHCK/LypM3/LqKa6AGRVJi/GDY+HCwODxRIXFkpt4wAPXm9qI7op9KHi4Z3RaI4FUDzG00pKueDAFCkFBYjuZunL2z/vkJy+qxY2i4G32d7gh+p/t0H6Ir3rA9+Alb6LkUqdYeHjcoBUbhGjFehOCzoRsi2TiHbnfOvHSi2jBXUKwJeChLj6mG2auCE/xxJh5TA5VRaVnFnIQWqrNq/QqRW1PGwm7RgIyqzqGyAMFE3M0anE6y0hNt2tDiQweHRbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MNLJdnBCpCTJibSXVdbAe7BuFzO+TW/CMweNH9V6n94=;
 b=dAdQKyQSSwx45DCSp9B89yN1/+HObhyyb7yqkC9Qp6TsQWoJMBxPRHxekt3Wx2rOWC8qJ4UF3108zRSyI+0usGnLWkPkUfOj1LyFcjmJdq3Un9gMBP411abjbsR82ijuzSq0RDb1CijcuEfnxYiI73lU9VAuZ8kbrYZi6Gm40WJK392MKQlCGMYOMiMf0j9yWURdb1AirqpT1QcAmcJNdj7J/m1Y7rjVQVXE5uaL977FAu2p0MF18JQH3OtPLKe+YinABiynoHNDotrPDbWLUZrOuEVlxu9AT+XL7e9V1dMzLCIHDpURxLOnCpujpmzoZWJvxg7owrcRZMzQEqDZUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MNLJdnBCpCTJibSXVdbAe7BuFzO+TW/CMweNH9V6n94=;
 b=ZrNU/POjDE485kyxCmpd0FBhZZuvBltPHBugZ88IBj4AAzNcU2ey0xLITjXlPElaYbKGSmTgy4ZE342Do9pNweMETkPmY9W8sw3PYdH2izOoaZiDlYzv9yYkwYHL7NCe5DucHPsGqppHZJK/rCGg7mGeekW8jpHnWgTithrCUQWwATgz4+XcNa7JJ8N7mVCk20OlV6ih+ee+aMh5FYiEiLyZmxkeaHWDRrxNUtdYrNB7i7Q1MKXBJ2aiuWqXFTCHtDh3LpbkUm1LTvPNWwQGBbzdoxwyTycwKejdFA5iVKXTU2CGDYd/oEcTs9S7q1VwVAG6iHNdXkLTJ6+W475mbg==
Received: from PA7P264CA0225.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:374::8)
 by DU0PR10MB6558.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:405::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Fri, 11 Dec
 2026 15:03:53 +0000
Received: from MAD0EPF000008C6.eurprd05.prod.outlook.com
 (2603:10a6:102:374:cafe::77) by PA7P264CA0225.outlook.office365.com
 (2603:10a6:102:374::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 15:03:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008C6.mail.protection.outlook.com (10.167.241.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:03:53 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 16:05:04 +0100
Received: from localhost (10.252.7.191) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 16:03:51 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Fri, 11 Dec 2026 16:03:45 +0100
Subject: [PATCH v7 2/6] clk: stm32: Add STM32MP25 SYSCFG clock driver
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
Message-ID: <20261211-ups_mp25_clk_syscfg-v7-2-f7b709d9eb76@foss.st.com>
References: <20261211-ups_mp25_clk_syscfg-v7-0-f7b709d9eb76@foss.st.com>
In-Reply-To: <20261211-ups_mp25_clk_syscfg-v7-0-f7b709d9eb76@foss.st.com>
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
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>, Brian Masney
	<masneyb@kernel.org>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797001424; l=6981;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=qjAMW6R6pEcyYhfoy1L8ladpY6kh4RX2O7UfFDpsOE8=;
 b=r0ttL77Aj0bXB1co/Tp6aPNPoQe/Fd/DvvcngBtSx1XDEgTnBQkacgjArkxlqtVuN8ZqxKu8u
 j+PUb4mfn6WCq80jnVNUWUrHNFVPZfTuIPl6GD0BzkCUFIPq0SMVXOa
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C6:EE_|DU0PR10MB6558:EE_
X-MS-Office365-Filtering-Correlation-Id: 942652a6-0758-4aea-8330-08df5797f8b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|36860700016|23010399003|1800799024|82310400026|18002099003|22082099003|261102123227099003|10067099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261021135927099003|261028144727099003|261009223027099003|261009221227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	y8fHFhmIu39mPNTEiU4G7xAXxx0S7VTPJEm6P2bU33MjOhqg9NiloNIquJAWPzAAQ3C+rPaaK/8pOvnbXzWvAuIxrDVOKfJPKGAr4q59kD13KQ99PW+Afn0ieFe90rlmJWgrxOlFtdcmwzusKt+EOMwZ3hTsrCwOqUJtN/pS4e76Z/zgtais2M+RMgZ1CVxSi+tC1/LLS22ufmhP+tzvMJiZTF+IU4waVE0mHmnGtzU+XbD/kPFLDf96RcNpid9AK6yyDJUYfBIClEWy78tGhUPfd6jANoxBQq+x0OMk0RCcIWHrCo1MKO6i59XRhTRSDIZ/45A90938xrfmIZ30o7lQ/TBJI+0vHYJZmqVMxm6V3YLzuOFHzmhSmJBqkPtFbqWL3oM0MbVnJn4AUAFGi2NVHQh1c+lhoyQZzAb3LbNdybsXCRevjlJ9VA8kNoW9NwT90c7yirPw3N0BxEO1dWs5p/484TFY02zqB/KtUkbKHpnAjSPrdojVGJdPqRcxPqRlUrSl4POJp+IC8MRDaG9ajPS+aP0gG+coE7jDrDm6fHFIZD9lvpqDcFC8Y7BWNcPxNEQmjfqQn4ZIH9MDtbjlkyGXMzaf/nn/ppoqNVajRNxAy+f4SkNXEQWSZZfQ6iPzaR2GgVqVloLLzqptLrHzkZUWJVGXQ8WNEGMnTtVApymSdcrnNAR+Dy8cUtj+ZJkK4jZv5M8QRfCFaoyiUg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(36860700016)(23010399003)(1800799024)(82310400026)(18002099003)(22082099003)(261102123227099003)(10067099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021135927099003)(261028144727099003)(261009223027099003)(261009221227099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bKDwiPDXeJ4tymKvcihxty9gOHBrZyR2auEfPUpC37McSbpFXeAMZ1hlkGpAkw+UnIDNOjK1/LPYwXeMzObPbInZGZ6ljloVu69uU3yXQerCiAS/t908JI0arRlgjYrrFzO+AxUdUsIrPMQG12SA8Ux/7jn5xXBxJFQ70KKcAdv/BXDWyrBEPMs+lcSzZ6nYBixrZM+DhXcvkR6m6pneP3qJscYCG1SV5zfI4kvxSih9P/LjTF+9MP1DoUjitWlfjJJhXG/G1pRfDE24SERl1mg5mLfUm8CU206sMNUvoM2/A+40XAHnHNZbrY5R9ZS1RrlxLPrUJfJUkiX3Ja+zes5q8tjzzyKobV2zfVU7admpFGJIh+xc7k7KW1T6g6RX/qLeeKHiKBEYfLSoqk/hPBSkCEs12SESgQKJgi7qRkYFi69DoYeRrRdSDohqpT3z
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:03:53.2757
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 942652a6-0758-4aea-8330-08df5797f8b0
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C6.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6558

On STM32MP23x and STM32MP25x, the LTDC pixel clock is selected in the
SYSCFG DISPLAYCLKCR register among the DSI PHY byte lane clock, the LVDS
PHY pixel clock (reset value) and the LTDC kernel clock, the latter
being the one needed by the RGB (DPI) output.

The SYSCFG node is described as the provider of this clock, but no
driver registers it, so the selection can't be changed from its reset
value and a display connected to the LTDC RGB output can't work.

Add a driver registering this clock as a mux. The SYSCFG node is bound
to the STM32MP2 SYSCFG driver, so this driver is an auxiliary driver,
probed from an auxiliary device which shares the SYSCFG node. The mux
parents are taken from the "clocks" property of the SYSCFG node, which
remains the clock provider.

The DISPLAYCLKCR register is accessed through the syscon regmap of the
SYSCFG node.

Co-developed-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Reviewed-by: Brian Masney <masneyb@kernel.org>
---
 drivers/clk/stm32/Kconfig                |  13 ++++
 drivers/clk/stm32/Makefile               |   1 +
 drivers/clk/stm32/clk-stm32mp25-syscfg.c | 127 +++++++++++++++++++++++++++++++
 3 files changed, 141 insertions(+)

diff --git a/drivers/clk/stm32/Kconfig b/drivers/clk/stm32/Kconfig
index 5dbd75cde657..18289816f030 100644
--- a/drivers/clk/stm32/Kconfig
+++ b/drivers/clk/stm32/Kconfig
@@ -39,5 +39,18 @@ config COMMON_CLK_STM32MP257
 	help
 	  Support for stm32mp25x SoC family clocks.
 
+config COMMON_CLK_STM32MP25_SYSCFG
+	tristate "Clock driver for stm32mp25x SYSCFG clocks"
+	depends on COMMON_CLK_STM32MP257
+	depends on SOC_STM32MP2 || COMPILE_TEST
+	select AUXILIARY_BUS
+	select MFD_SYSCON
+	default COMMON_CLK_STM32MP257
+	help
+	  Support for the clocks provided by the stm32mp25x SYSCFG, i.e.
+	  the LTDC pixel clock source selection between the LTDC kernel
+	  clock (RGB output), the LVDS PHY pixel clock and the DSI byte
+	  lane clock.
+
 endif
 
diff --git a/drivers/clk/stm32/Makefile b/drivers/clk/stm32/Makefile
index e04727b59449..8088d172651f 100644
--- a/drivers/clk/stm32/Makefile
+++ b/drivers/clk/stm32/Makefile
@@ -2,3 +2,4 @@ obj-$(CONFIG_COMMON_CLK_STM32MP135)	+= clk-stm32mp13.o clk-stm32-core.o reset-st
 obj-$(CONFIG_COMMON_CLK_STM32MP157)	+= clk-stm32mp1.o reset-stm32.o
 obj-$(CONFIG_COMMON_CLK_STM32MP215)	+= clk-stm32mp21.o clk-stm32-core.o reset-stm32.o
 obj-$(CONFIG_COMMON_CLK_STM32MP257)	+= clk-stm32mp25.o clk-stm32-core.o reset-stm32.o
+obj-$(CONFIG_COMMON_CLK_STM32MP25_SYSCFG)	+= clk-stm32mp25-syscfg.o
diff --git a/drivers/clk/stm32/clk-stm32mp25-syscfg.c b/drivers/clk/stm32/clk-stm32mp25-syscfg.c
new file mode 100644
index 000000000000..c7e840fb2d95
--- /dev/null
+++ b/drivers/clk/stm32/clk-stm32mp25-syscfg.c
@@ -0,0 +1,127 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) STMicroelectronics 2026 - All Rights Reserved
+ * Author: Gabriel Fernandez <gabriel.fernandez@foss.st.com> for STMicroelectronics.
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/clk-provider.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/limits.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/regmap.h>
+
+#define SYSCFG_DISPLAYCLKCR		0x5000
+#define DISPLAYCLKCR_DPIVSLVDS		GENMASK(1, 0)
+
+/*
+ * The LTDC pixel clock source is selected in SYSCFG_DISPLAYCLKCR among
+ * the DSI byte lane clock, the LVDS PHY pixel clock (reset value) and
+ * the LTDC kernel clock, which is used with the RGB (DPI) output.
+ *
+ * The parents are listed in the DPIVSLVDS field order, while .index refers
+ * to the "clocks" property of the SYSCFG node, ordered "ltdc", "lvds", "dsi".
+ */
+static const struct clk_parent_data clk_pix_ltdc_parents[] = {
+	{ .index = 2 },	/* dsi */
+	{ .index = 1 },	/* lvds */
+	{ .index = 0 },	/* ltdc */
+};
+
+struct stm32mp25_syscfg_mux {
+	struct clk_hw hw;
+	struct device *dev;
+	struct regmap *regmap;
+};
+
+static inline struct stm32mp25_syscfg_mux *to_syscfg_mux(struct clk_hw *hw)
+{
+	return container_of(hw, struct stm32mp25_syscfg_mux, hw);
+}
+
+static u8 stm32mp25_syscfg_mux_get_parent(struct clk_hw *hw)
+{
+	struct stm32mp25_syscfg_mux *mux = to_syscfg_mux(hw);
+	unsigned int val;
+	int ret;
+
+	ret = regmap_read(mux->regmap, SYSCFG_DISPLAYCLKCR, &val);
+	if (ret) {
+		dev_err(mux->dev, "%s: failed to read the parent: %pe\n",
+			clk_hw_get_name(hw), ERR_PTR(ret));
+		/* An out of range index leaves the clock orphan */
+		return U8_MAX;
+	}
+
+	return FIELD_GET(DISPLAYCLKCR_DPIVSLVDS, val);
+}
+
+static int stm32mp25_syscfg_mux_set_parent(struct clk_hw *hw, u8 index)
+{
+	struct stm32mp25_syscfg_mux *mux = to_syscfg_mux(hw);
+
+	return regmap_update_bits(mux->regmap, SYSCFG_DISPLAYCLKCR,
+				  DISPLAYCLKCR_DPIVSLVDS,
+				  FIELD_PREP(DISPLAYCLKCR_DPIVSLVDS, index));
+}
+
+static const struct clk_ops stm32mp25_syscfg_mux_ops = {
+	.get_parent = stm32mp25_syscfg_mux_get_parent,
+	.set_parent = stm32mp25_syscfg_mux_set_parent,
+	.determine_rate = clk_hw_determine_rate_no_reparent,
+};
+
+static int stm32mp25_syscfg_clk_probe(struct auxiliary_device *adev,
+				      const struct auxiliary_device_id *id)
+{
+	struct stm32mp25_syscfg_mux *mux;
+	struct device *dev = &adev->dev;
+	struct clk_init_data init = { };
+	int ret;
+
+	mux = devm_kzalloc_obj(dev, *mux);
+	if (!mux)
+		return -ENOMEM;
+
+	mux->dev = dev;
+
+	/* The auxiliary device shares the node of the SYSCFG */
+	mux->regmap = syscon_node_to_regmap(dev->of_node);
+	if (IS_ERR(mux->regmap))
+		return dev_err_probe(dev, PTR_ERR(mux->regmap),
+				     "failed to get the SYSCFG regmap\n");
+
+	init.name = "clk_pix_ltdc";
+	init.ops = &stm32mp25_syscfg_mux_ops;
+	init.parent_data = clk_pix_ltdc_parents;
+	init.num_parents = ARRAY_SIZE(clk_pix_ltdc_parents);
+	init.flags = CLK_SET_RATE_PARENT;
+	mux->hw.init = &init;
+
+	ret = devm_clk_hw_register(dev, &mux->hw);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to register %s\n",
+				     init.name);
+
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &mux->hw);
+}
+
+static const struct auxiliary_device_id stm32mp25_syscfg_clk_ids[] = {
+	{ .name = "stm32mp2_syscfg.clk" },
+	{ }
+};
+MODULE_DEVICE_TABLE(auxiliary, stm32mp25_syscfg_clk_ids);
+
+static struct auxiliary_driver stm32mp25_syscfg_clk_driver = {
+	.probe = stm32mp25_syscfg_clk_probe,
+	.id_table = stm32mp25_syscfg_clk_ids,
+};
+module_auxiliary_driver(stm32mp25_syscfg_clk_driver);
+
+MODULE_AUTHOR("Gabriel Fernandez <gabriel.fernandez@foss.st.com>");
+MODULE_DESCRIPTION("STM32MP25 SYSCFG clock driver");
+MODULE_LICENSE("GPL");

-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317922;
	b=ZWVeQdv1VPDQeKdoaWIKsGHzJD8hntE19UWwHz48COuCf/Msj3K4FtbqvdnsH+motvkQ
	 yRDJ6AycNVYajKDL+tvvbCWPQS8Pebx3cdHvD9EdjPOZW0PXA1QsT8+yLz6SFHUyQ7SYR
	 LJ3dPl6c3ump3ysZ0WxQHP3hzR4HUfJtCHY0jikrjwTy6QK38pjp4dWA8XM9eCj/4lnKz
	 gOKpIYJsUGOxd0o+ehNNJGDnwzf2HY9GBlvYZD2cuX92jpWy3aq3lzYokILnUMocSG0z+
	 ExjYxCSrwHeCNr/il9gj6uzOsFW08V0HnyAG96SmbkLsMUovx4AYkCQRd173Nk8rcyg==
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
	bh=vuHx05spKY/6xfnmN70QpzaHhVH2yuVGIk0dlUQ7N4E=;
	b=lkR7shhu5d+Suanm+OTaPmaaZ98CYc0ORr1csROekukMsZ2NyEczrXoYBiukkshrijN9
	 wIeohD6efluLIhXccaJ5FNQgLoGoRE64gYa4FOxvB9WT9uZbO05hQN5ntmQi4MTvt7/kT
	 QX6wX3tUgQoh8wds4TSNeFWPPqI4Jvf3j4t1K54lJnCF6yhPzDRP0OU45kxVWRywbD4lW
	 /rvc9MUB574XywYE09PE8DFlqQT/kTWFmjqDjGj+nGDQGdQITc8X1+V1cq+u13Ym8V7mE
	 L6G8xLp2HDuCYz6BdY5Mojvt8pBWXHzbuvOrzy9b5VbO1veVhn/95qanizpaogBuv2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dGoqWRIO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.7
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011007.outbound.protection.outlook.com [52.101.65.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2EC606A338;
	Thu,  3 Dec 2026 17:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF2EC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=dGoqWRIO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p3Kj2pAGkEbKJb4LkMhw3jTh/wCgb+Bquh8Fq8dxppB+rkl9S/a6zUgdJ7DKe8QxqkPACLbJJvy/ru5nRNZYkZcq7/ZmAWBhYPId0wgx9HY1cB2AYEIPcrUMW24EGdnqwMXXxRi+Yx3NxaK/k2UFNeu3DcvT+U+6sPhVNR4AE+uiRAY9sqnolI2oPIKc3J5OQOApd9m6njKVs3gqFjz5B6v5nkMsrn3KpubOVZLfQxwfk4WXbcG1q+OjPhnq0Brr3eAMGm3rov4FOZdb1zFrcRLj0b0NITJTwTuKPxnFhXj63gZbrhR+hrLv0ipUlKo/zApHkeLjshYivyshFID78A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vuHx05spKY/6xfnmN70QpzaHhVH2yuVGIk0dlUQ7N4E=;
 b=LrA1QjVYapCwlRQ+UNOGnCwpW9DIQcRPpKK4OJEy0w9QP8zDRZli1zCYAkrUFq0riggoECdyi9AjHzGEbx1dkPjgcANlguBunQkPz2lBh7yQBBJqjfFPYCyMJJgRa+6jzammaQYAUcJdqJMkBx1SDLOmaA9D9HUpbtXx/SToDTovnKsQo5KnsK3Fslc/3sdtfs8iECZQGjxwaAAO/ZKk7tYlAZjRG/QSBS/jncBg0if5LOw8YYadgMOAqv3GnANScUQeuIwBwU5Gr+7HiLYw8+eCLLxl4S4H6cEvp1FNu19zBcv9PIJLtkfRkvpV4PxOOyA0X0yGLZEtV2ynn88FCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vuHx05spKY/6xfnmN70QpzaHhVH2yuVGIk0dlUQ7N4E=;
 b=dGoqWRIO7aSYA+GUq5aAnk4xv7qHYyQXOAMNyrb8m2MvJjqlNdOzGXAaM79xqCkzuo1BN3B3Cya/5pNZFYu4rtfhklBz0N9TbqW3Q938IkAS3UOwLtPM99lf7J5o56jXLR3LilzVH1V1SWaCkW4ronV6nXJ+WjdNBBX3COxzprFkv79rvHCwceFa7qWCVxWpdIvD9r+GUrJOkJFWcRWbAIEFTJTLks0ikvwj1NwU811lcG2mw0FxQ8xwJx3bNiOkHhDZEF+FFtRm7RFSCW6wzda0c3XGcIhlAz6jzLg3wPq8KmwDbapu/WASC3gFeWHICSWv1fav0UJ0MBQBJxAOnA==
Received: from AS4P195CA0032.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:65a::6)
 by PAXPR10MB7927.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:24d::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 17:11:54 +0000
Received: from AMS0EPF00000569.eurprd02.prod.outlook.com
 (2603:10a6:20b:65a:cafe::25) by AS4P195CA0032.outlook.office365.com
 (2603:10a6:20b:65a::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:11:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS0EPF00000569.mail.protection.outlook.com (10.167.242.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:11:54 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:13:14 +0100
Received: from localhost (10.48.87.14) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:11:53 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Thu, 3 Dec 2026 18:11:41 +0100
Subject: [PATCH v6 3/5] soc: st: stm32mp2-syscfg: register the clock device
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
Message-ID: <20261203-ups_mp25_clk_syscfg-v6-3-76d65d1b811d@foss.st.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317910; l=2186;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=A22Z0Y2LYAqu2HiDVG7uGr3DEOiiRrYGl1NLK8MfXZ4=;
 b=4dGKA61mUAcdHUQmADBvothIH19aB+kQGqcifUFztYUHpC2BsGdTpTES7jFI6TePNZ5PS9S11
 UwcEBy3ApkkCjEmktDL4n02s6/RUDyZWkCxwnf+TJcH16V1U43f4yGC
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS0EPF00000569:EE_|PAXPR10MB7927:EE_
X-MS-Office365-Filtering-Correlation-Id: d807282e-f634-4a44-4944-08df516087f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|7416014|18002099003|22082099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261022075727099003|261026140227099003|261022105027099003|10067099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	h58ZKq9namN4ye9rVlu2H0CKVOyifVUc4GPMSSSNrW9Qg3uelkGyaGd/93XYHkq80dKJ/xnd3ov6fs9G4Mzvytj5E1i7c+L8nsFtxJBIRX2Ww7Z7qfQ6E1f0H26cNyPdiUIEceIGqfg2+NCxQTy1M/0h2PXLrPVPZLpCKQMig5Hi5EVjYKDQNZa2yL0bVQDl8gyrITP7pzOFQVnVCcPFPgIOCF5enR2Gi+sb9BH+oujxOCC4layXiUy4QSO97IAQpIRGHrHQ+eqkmzWEvHl4kWvyKZFyKmifCSc486bXEjY4VgPRrCUcNJZjgPVBDMltvHlQjZfPJqpnmLXPTMtYM9nQJsoeC+CeRA6LppzZAjvO35J0uoC5OTLOpWXc+wipr0AEZgfI6s4+7BBGiSkg8+TMN0pJdIAGq78oGB1Lp2Wj6mqjI6GjWyQCecgRO25D5Outv84NKNfI2FH4fplq5RpeFvmuFPnyijWDPyXXdQdZOu63KhgjWmuuvRccvy+L073bzeRmqXKhcjaEYkByPhFu8sl0Ukl7NKlTj5QLd4KgLESLqAQQ7+zCgAN7IOiHxGs5BT3W8LUyLI0dtLH6/S/RKkubASRdkVkKSmPHdJ9gtBJwG5ZwMk2Blrvgsk8ZXmAKA/NHpI05fx7a9M+jg1d2zqCKs9qdtZJ/pOYP/myeBUrbZy2ikNm0PrXjFT4uly2PJCUcnghwXN0/39mTbw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(7416014)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026140227099003)(261022105027099003)(10067099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KAZ0v9akG1xVyrtLf25hevtIg/ZUjrkhqE7rssuoe8SNip4XmZLF4sakqPu3VGAnxYt4gzrXGcjy4GP6Nu4Dr7XidQ2qUUi8Ko8Ah13EaASiTdh4N5DURgxSBhBRY9Zvg1qYblpDZhzuVdM4c+q41G5EVfLCpMWlEUhGUg8dYPwLWIMM7DLe3bu92C1GAJBN6D8T2Vdf9zBUHwNQ/4svt+1zPsWgrywg0nRR6zpTUd+o4ZfFkclM2L53VSFPgMfJC4Cnt+GeEDsv6YbU5FYV687oMelOTaY2vZwq8CYrn1pXrph4uH/S+4JfQQER4YDqmsPLzwtyyKC3RtZkAYngcFWEgsCxU6F+pV3bu4oaFdeHMeTfWxFN5hMgdcIMEIvMmRoil3UpuqalXDoW9FgMTXGa2gZoXLscm9p21HkHI3pWlqr/BnwSruYEB+zYp4Vf
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:11:54.8656
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d807282e-f634-4a44-4944-08df516087f4
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS0EPF00000569.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR10MB7927

From: Dario Binacchi <dario.binacchi@amarulasolutions.com>

The STM32MP23x and STM32MP25x SYSCFG provides the LTDC pixel clock mux,
whose driver is an auxiliary driver since the SYSCFG node is bound to
this driver.

Create the auxiliary device for the clock driver.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
[gabriel.fernandez@foss.st.com: create the device on STM32MP23x too]
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
---
 drivers/soc/st/Kconfig           |  1 +
 drivers/soc/st/stm32mp2-syscfg.c | 20 +++++++++++++++++++-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/st/Kconfig b/drivers/soc/st/Kconfig
index 2a9d6a77be45..62bbe8c63238 100644
--- a/drivers/soc/st/Kconfig
+++ b/drivers/soc/st/Kconfig
@@ -5,6 +5,7 @@ config SOC_STM32MP2
 	tristate "STM32MP2 SoC family support"
 	depends on ARCH_STM32 || COMPILE_TEST
 	default ARCH_STM32 && ARM64
+	select AUXILIARY_BUS
 	select SOC_BUS
 	help
 	  If you say yes here, you get support for the ST STM32MP2 family
diff --git a/drivers/soc/st/stm32mp2-syscfg.c b/drivers/soc/st/stm32mp2-syscfg.c
index 770321a4a6f7..f7666ba23172 100644
--- a/drivers/soc/st/stm32mp2-syscfg.c
+++ b/drivers/soc/st/stm32mp2-syscfg.c
@@ -3,13 +3,31 @@
  * Copyright 2026 Marek Vasut
  */
 
+#include <linux/auxiliary_bus.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 
 static int stm32mp2_syscfg_probe(struct platform_device *pdev)
 {
-	return devm_of_platform_populate(&pdev->dev);
+	struct device *dev = &pdev->dev;
+	int ret;
+
+	ret = devm_of_platform_populate(dev);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to populate child devices\n");
+
+	/* The LTDC pixel clock mux needs the SYSCFG clock inputs */
+	if (!of_property_present(dev->of_node, "clocks"))
+		return 0;
+
+	if (!devm_auxiliary_device_create(dev, "clk", NULL))
+		return dev_err_probe(dev, -ENODEV,
+				     "failed to register the clock device\n");
+
+	return 0;
 }
 
 static const struct of_device_id stm32mp2_syscfg_ids[] = {

-- 
2.43.0


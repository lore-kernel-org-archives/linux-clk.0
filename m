Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001440;
	b=OO7Mj0ijyqM6ZdzTFtwq9/Wfm4yOb3PfeqlNCYPn/v1ZAFRGlIE8C4TceosYyz2t1vsk
	 NZQks4vm7mzwjBUf0d1VPqAOdidAVSFz91KeqI9ukuCGR9PN+UINbWtbaH93yii/ejExQ
	 PKxuM49Pyl1qN6xw/iHjWNGq4J5FAmtp7t9YEKFSzgmj72fyD4vpeNoKRzpqf9ebQkVpm
	 ZK3TKRuZ5qBdurIXktEWCGA/1JH+vaihDaaRsd7u0ljMxTzonjw/FMlycjFf7thAMsEwL
	 CKX1I9QZnfTdFlmMr1vfHwwlDZFzA245L6Y8pXgvuex5P1T7hBTkNnTrWM9E6eSqMPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001440;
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
	bh=aIyqgkid30gwEtOoC59+5whr01y5NEyVmI6M0CIAqqY=;
	b=eiIaEiIXxlsjklebD8GbCNqsrEuW9rq1zIkWI9Ew2Ef6EgNH28+VM1fGomNRu+snUh/g
	 ioCJYec+/+3XdK/4mpRMorhOeNLYvGw5LxWE7Pt6rEMi8ogCHy0I1SNg5SrUhZjGsfu/h
	 a7iH6T3XfcjJ9zBqq+6ZkOZCCcwavoRygQqPDS0EJD8ZUqEPTZvHhbWI4P8+5IvqHyyQ5
	 tbnK8uRSYuyS0WS2O29kflzxF1R7eEzxAmmnMQRgN7XFDhOFcYBHBbVHZfwFbaQ7zpp2X
	 y4F52Z00S+7F9fYSO3lIhsZXh0/Aj5+7IuZvdkwTK6y3NmkvesOY9aPbBE/CkIPOzMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Hl+heja2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.12
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013012.outbound.protection.outlook.com [52.101.72.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 986FE606A338;
	Fri, 11 Dec 2026 15:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 986FE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Hl+heja2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E++NebC7sqGBlY75LjdXUXZnmf7c91rtcqmlGuSLKldYXMbA3RvY1RzfdPlKqFVGsnicq05MLbNdtIW8doimJk4dg2dx8jkK1kw/cxABWqOwBkCPlAlYeAgpfWUs6V6QDNNRBhF8Y0/s2eNWZQoIeMvgdBb/CWXf7KOPRJXG8sxliu3/f6JmzGtYYBEfpjzSHTzuxmTehXsTpqrx9m839Y6cRA3Pht1Ofp1HkrA4XLx1AC/0DxDIlbFNiu/BqZxBhyVZHlzNFDIwQGjhgs7D5FlDBh/EUHl/NDSZII/Qxhk9EIFzALO2wNdMC2d0NGy8aHNGlnz5vfZHQsiP1Y9mNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aIyqgkid30gwEtOoC59+5whr01y5NEyVmI6M0CIAqqY=;
 b=wp7pT9OxCiYz/wgUtMrXQIlXMtixG6IIERMaIG14NYsf5Culq3ptNu6bWuCTLT9490G7SKyHxTMu6QjycAN0qh4PrAb/d0HqZetwyieoqYcV7ozd3iEUuNQSbn6JRQA8fVauzfnFj6mTSCrrqTjCByuoBRQyJ06Vtkiouxu+q2fFxavPRjZUpiF14k3pCPt/C1BEFopMqWMEkrf3UJxQ+LFpoG9JW8fIHfS0QoAbhVTGUor7eVFvzlvEk1trXHo6IU/o/vIzHyQF4ha+ruC7f7U6ToCmprmNuliDwPy1F/fNsavgJKX1r5gNdEIyQcNz92K2LA8uBwK/gAwHLdH3jQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aIyqgkid30gwEtOoC59+5whr01y5NEyVmI6M0CIAqqY=;
 b=Hl+heja2ICdIq778yPHYcS5bVDzv4OVuGEoj3j5ZVYen5b99idDTXUeSb48oUfXeM1CXno+9z2R5DnRK0LetSrOr4zeqJLoVzn/VsRR4Cb9vB1aXRPgaENrt1o7Lz6PdvwLD0VqZde3jjwJ8WqDfERvzSGf8u2Ry5qQHBKnav3f1O0VAp20snvJfvgKEOnsrdiY4t0fMUPZHiuTvL25q+pJsdSxYVkvb7RMfYfm8uinJwDDOOJuKU5awVoxpjX8KH61BncZY5trZT9Fu2QC+cp1Vw6idSyNhqddOsogrA202xzuDpRwUQmzMvw6632hbnEx4DaNcBTfT7oppXu/24g==
Received: from PA7P264CA0220.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:374::16)
 by VI0PR10MB8623.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:23a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Fri, 11 Dec
 2026 15:03:54 +0000
Received: from MAD0EPF000008C6.eurprd05.prod.outlook.com
 (2603:10a6:102:374:cafe::85) by PA7P264CA0220.outlook.office365.com
 (2603:10a6:102:374::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 15:03:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008C6.mail.protection.outlook.com (10.167.241.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:03:54 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 16:05:05 +0100
Received: from localhost (10.252.7.191) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 16:03:53 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Fri, 11 Dec 2026 16:03:47 +0100
Subject: [PATCH v7 4/6] soc: st: stm32mp2-syscfg: register the syscon
 regmap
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
Message-ID: <20261211-ups_mp25_clk_syscfg-v7-4-f7b709d9eb76@foss.st.com>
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
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797001424; l=5132;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=fJ//deaPunhkxvOLGdYQWxq/QwDdnUoYXwmzUu9rDq8=;
 b=eLmRmunXoNxoGIlS0yqpUPKH4BEFXELrvFRbq2ZoEprm5u2Y/C441J/07tVF7DZxtkgkdl1sW
 aCKIG8pMy7uBnZhTr9kYnh2npyciO6lT5IK4JvjKA9ckdCeHoRLtWW9
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C6:EE_|VI0PR10MB8623:EE_
X-MS-Office365-Filtering-Correlation-Id: 27a8fdd9-718c-4c30-8ecc-08df5797f971
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|36860700016|82310400026|23010399003|1800799024|22082099003|261022105027099003|261026121527099003|10067099003|261102123227099003|261009223027099003|261022075727099003|261026140227099003|261021123027099003|261028144727099003|261021121427099003|18002099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	etJXIXLja2b9bX7M9hJhFyDO49i7FQTglHeBQAYblRhPSEvJpiIYVJOWNdbdYajaKdw8sxwURfQv+cCjyrbYA2k9w3/5GTyg6VEILfUpVErLTEZz7TonXxe5WCOReAuXBEZDWxHlYIoFoPkQyJBjNWgbgzQNtCZFx9QSEj/r3UQKumPLUB8sfCjljtWYFmFu/99+bI6i10L4pDTcUKuKaXiy7J3HKHfjlL40FIxfn4KJZCTUFahZ+p/Umhe0eaaDG5oaxNHkgl3ST43z+fHlqv/popRmlc8UDUFzgBMTDJZCpzDYFoD3IKoogGt7GBmNnNt7iZCEmNbJSPO/CAIyClCpkRAAo+4QmFT/vtKYVfCJH9o8xlqCTs3CuaozQH1ijGk59dBht4Lb0K3AmxL2p8IBkzcb/X7GHvGB8XbF8DhGZ70gfnJTDT6Z61LpMzBEZ3Qdq1YNAm8chKIX/8wazVEnM9Thx9TmfN64V/+po0DkolNLUs1CW42P0Gpf1gK0XoRgM1eKgP4bq/8vRC3AaO16GUsefcDVyYt8RewLP/uwMFmP4cTYojhw+CFw4+3Iu+SSB+UFqsVDFGEJZtWGZotC8yxbGuw8q40oqcniZBfZVHxfZWrKOsiyARC2MTxs0OIMWpZy3UfbpM9Y4mfMMQs+9eSxL8IdnVGDFMArzYKhj+5qMNb/ubrOnosZeMBnTdDpJTuETiGOgd4OY0Tuyw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(36860700016)(82310400026)(23010399003)(1800799024)(22082099003)(261022105027099003)(261026121527099003)(10067099003)(261102123227099003)(261009223027099003)(261022075727099003)(261026140227099003)(261021123027099003)(261028144727099003)(261021121427099003)(18002099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bg/l7bX5ZtMxzsPIwOpt9FJ7q13hGuM3G+Qb0XEPxGDRNxzUK8VybhLbr364u6J54azj0iTt0zt8xlZJ6quSa3K0yxpS/GTFVZAjp84KVJc8oIeIvmkSEtbjuYDQxGgqThbujXQfzk7ESfxHAKiq51955PN2ba0NvhwMK15s1oR6XJRe/OdfGJsGFWVlMexNG6QCOS5igdZ6y+Zd7GHls4b8Vu2mHv0wDJgL5GnhTV5qxIChnlG2wrWeFEYoNeia5Zj53KEVUMM9ss0vJD8cJQFYH5irOVGWJEOZlDIJba7Ci9ELpPBLPDLh7yzFSggDsIuYJEd17ZHWRemvF0kt0EBRA7FQ6MaPfhbVZKeRa+SdMso3uVz3/glcNL3wXiTjvE2MUylmG0xYZXWVReDOfUbqJ4wiKJpqtEtDp70wR6XtsAHecltwQWsVsHPkewZV
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:03:54.5419
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 27a8fdd9-718c-4c30-8ecc-08df5797f971
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C6.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB8623

The "clocks" property of the SYSCFG node lists the inputs of the LTDC
pixel clock mux. When the syscon core creates the regmap of the node, it
attaches the first one, the LTDC kernel clock, which then stays prepared
and gets enabled and disabled around each SYSCFG register access,
although the SYSCFG registers don't need any clock.

This is not harmless: the LTDC kernel and bus clocks share the same RCC
gate, which the SYSCFG accesses done before the display drivers take
their clocks switch off and on again. This hangs the Engicam
MicroGEA-STM32MP257D-RMM at boot when the bootloader leaves the display
on.

Create a MMIO regmap without clock and register it with the syscon core,
so that syscon_node_to_regmap() and the phandle lookups return it. This
must be done before any syscon user looks the regmap up, which the SYSCFG
probe can't guarantee: the syscon users don't depend on it, and
fw_devlink defers it until the mux inputs are available. Do it from a
postcore initcall, which runs before the devices are created from the
devicetree. On error, the regmap is freed and the syscon core falls back
to creating its own one.

As the syscon core does, map the registers without requesting the
region: the SDMMC delay blocks lie in the SYSCFG range and are requested
by the SDMMC driver.

The initcall requires the driver to be built-in, and the regmap can't be
unregistered from the syscon core anyway, so make SOC_STM32MP2 a bool.
Select MFD_SYSCON, without which of_syscon_register_regmap() returns
-EOPNOTSUPP. Its HAS_IOMEM dependency is always met, as ARCH_STM32 and
COMPILE_TEST both imply it.

Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Tested-by: Dario Binacchi <dario.binacchi@amarulasolutions.com> # Engicam MicroGEA-STM32MP257D-RMM
---
 drivers/soc/st/Kconfig           |  3 +-
 drivers/soc/st/stm32mp2-syscfg.c | 74 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 76 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/st/Kconfig b/drivers/soc/st/Kconfig
index 62bbe8c63238..085bf63f525b 100644
--- a/drivers/soc/st/Kconfig
+++ b/drivers/soc/st/Kconfig
@@ -2,10 +2,11 @@
 menu "ST SoC drivers"
 
 config SOC_STM32MP2
-	tristate "STM32MP2 SoC family support"
+	bool "STM32MP2 SoC family support"
 	depends on ARCH_STM32 || COMPILE_TEST
 	default ARCH_STM32 && ARM64
 	select AUXILIARY_BUS
+	select MFD_SYSCON
 	select SOC_BUS
 	help
 	  If you say yes here, you get support for the ST STM32MP2 family
diff --git a/drivers/soc/st/stm32mp2-syscfg.c b/drivers/soc/st/stm32mp2-syscfg.c
index f7666ba23172..1ff0eedeadcf 100644
--- a/drivers/soc/st/stm32mp2-syscfg.c
+++ b/drivers/soc/st/stm32mp2-syscfg.c
@@ -4,10 +4,58 @@
  */
 
 #include <linux/auxiliary_bus.h>
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/of_address.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+static const struct regmap_config stm32mp2_syscfg_regmap_config = {
+	.name = "stm32mp2-syscfg",
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+};
+
+static int __init stm32mp2_syscfg_register_regmap(struct device_node *np)
+{
+	struct regmap_config config = stm32mp2_syscfg_regmap_config;
+	struct regmap *regmap;
+	struct resource res;
+	void __iomem *base;
+	int ret;
+
+	ret = of_address_to_resource(np, 0, &res);
+	if (ret)
+		return ret;
+
+	base = of_iomap(np, 0);
+	if (!base)
+		return -ENOMEM;
+
+	config.max_register = resource_size(&res) - config.reg_stride;
+	regmap = regmap_init_mmio(NULL, base, &config);
+	if (IS_ERR(regmap)) {
+		ret = PTR_ERR(regmap);
+		goto err_unmap;
+	}
+
+	ret = of_syscon_register_regmap(np, regmap);
+	if (ret)
+		goto err_exit;
+
+	return 0;
+
+err_exit:
+	regmap_exit(regmap);
+err_unmap:
+	iounmap(base);
+	return ret;
+}
 
 static int stm32mp2_syscfg_probe(struct platform_device *pdev)
 {
@@ -46,6 +94,32 @@ static struct platform_driver stm32mp2_syscfg_driver = {
 };
 module_platform_driver(stm32mp2_syscfg_driver);
 
+/*
+ * The "clocks" of the SYSCFG are the inputs of the LTDC pixel clock mux, not
+ * the clock of its registers, but the syscon core would take the first one
+ * for them, keeping it prepared and enabled around each register access.
+ * Register a clock-less regmap before any syscon user, which can't probe
+ * before the devices are created, nor be deferred by the SYSCFG probe.
+ */
+static int __init stm32mp2_syscfg_init(void)
+{
+	struct device_node *np;
+	int ret;
+
+	for_each_matching_node(np, stm32mp2_syscfg_ids) {
+		if (!of_device_is_available(np))
+			continue;
+
+		ret = stm32mp2_syscfg_register_regmap(np);
+		if (ret)
+			pr_err("%pOF: failed to register the regmap: %pe\n", np,
+			       ERR_PTR(ret));
+	}
+
+	return 0;
+}
+postcore_initcall(stm32mp2_syscfg_init);
+
 MODULE_AUTHOR("Marek Vasut <marex@nabladev.com>");
 MODULE_DESCRIPTION("ST STM32MP2 SYSCFG driver");
 MODULE_LICENSE("GPL");

-- 
2.43.0


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317922;
	b=XNw+O4NrRK4BnNa1Jrmxo6aMJLVABhwYZCPXoSl7fDNVzHLLiyTzZjFb7HkoEExi/+/t
	 tW9FnX/V73KH4C6W55a5kO/PoCow/h13VmOdcUFA8Nmq9qiHyzmBuj68J0TNiI1NF1cwx
	 JBoUFIR7jI6CLdBFVG75hwg4CHBuN6vOUXuYb5ulXnjHk7sdIZiI39tszKkAEW1toA7IR
	 APeue79ScVJB4KhjWucn+cp38rx8uFZxDluRj3JMFXhBTXUlAp2/u3gyUuOWVAPYnC7AD
	 oIV3aFPkgC5Cfbf3E2GXpqtE5nutx7WqWfQT6P3WQlvCUD316GuuNaHnggV08Y/xDEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317922;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:CC:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Originating-IP:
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
	bh=9pL0hwPbFPpN+DhWDWAbQPUgMKbeqkNZwHS2q4R6r48=;
	b=JE6pRKTTGvEqDgj/zRoZaK8fG7V2nvbJ9Vyh9P7syHaNlViZQjC649M87NC1zsDY4jrO
	 SJ2+jQqTUObCxrxdOXb4BFCDlsM7cnDzReTVa+Dcz6vP7qss/2a8JrQiaDSesa3k9e3qU
	 sxpISL59IfQJafLppsRTJCYPpLq8g4Pb0h4aYMbfJOxzmpltJNfc7ExXqVBKF9Jm212SI
	 9CEaoyIqRh2u9M7ISnBMmxEASmFUincdNL6ZA0lVw1xfWuwJIQuE7ZCVF8Aswonls4Yny
	 hNIbFsjBvVnbx6F3uC6u3+OVFr3XqrD8/0bJdya4qKQdgg9ubKs2XgzGCELUkzzTq0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Zah72MdJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.21
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013021.outbound.protection.outlook.com [40.107.162.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7D8606A333;
	Thu,  3 Dec 2026 17:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B7D8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Zah72MdJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YFTuLBi38jF41kKvdRb308JFaUIiPWmrBIunTyTL7B41oEg/9d9iJgKAs2tvDqlVF0QyTA4wknpgnlGchd6gQ/M/qxvbgQh8WXLah+MEdJIawwOjPtXb+aD3pxbsSWGxVrSa3glHNfgvVBjJQe5aaf1AEXEEKOLV6ciGjByrGCw3kxqYeJNTJZRQ3N4wTCcoB2n8Idm4qQSNLPUElwulrKYqWkRHXmOfMRCrnsYT0j54zKXtaKEhy/KLjxNEiKyVTCXFV/m/T8WoA1Xex+JIF8TATwO2ezACsRbQliBIWqwBC0jIFYgzP//y/w+WfmAr78rUU2qD2PDSLN7WMhHpVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9pL0hwPbFPpN+DhWDWAbQPUgMKbeqkNZwHS2q4R6r48=;
 b=H0PVufmOKcR30boXMGlr//rOEtG83TLP0gsP5lKoZ6gKRuoAu7lDW82+vifdgNs1JK/jyw/ABitTOj0i5KJeRukG6b/Pm1hzuxcYzE7DwkN6noX4Uz4bCQinuPZNV+HIOyGKrwhNVwaF/fOfWenW7bRs09gnYAPbDaG+sBe/qrfnvqH/RHVr+KBlnUwxrQrCENizdIPvH96g2EIJ4sFMQAKKLL6xUojyuNUzqBXQzS+dDWpZHYNSXTu/lTVZpXj5CNe/bnNTLIzs3Ftji8d4TcYxmKK8vRy7I/h7OyJRKUiJq3VCIEDzc2Z1yFpojRRFoCjojiCD5cGTdrrShX2CoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=oss.qualcomm.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9pL0hwPbFPpN+DhWDWAbQPUgMKbeqkNZwHS2q4R6r48=;
 b=Zah72MdJ6VncL6m/0b+M/pVKtct5RrF8oCWFX2AUcMdCH6CgkDlwNrRGSDgc8TXquTCvmSNBbhplj+tS/jqopsGul5OHFw4M+q86EZdZv2Dl8aNzpOZasiF31cg2ZZEmTiqoBRWE9itGWarT1dH9/UXak5CpRZQCJLosCcg/1rji64klbHKHMZmD7mO1xQulvC++w6LoxVhOTKsUYQkJ14D9HkD+QY5haMEBfWKXDa1n4Ivbw5wCieiNhGHpO9y6ofU2Sz8mU1cQOksGkQQ1b2bRHST0PfFa+tiv5dLblNeaaH9srFtt7wnOgM4wh2JU5wGZLfdnJ+xjRznweAKEKA==
Received: from OS6P279CA0066.NORP279.PROD.OUTLOOK.COM (2603:10a6:e10:3f::13)
 by PAWPR10MB440592.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:3b4::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 17:11:55 +0000
Received: from CPH1EPF00000524.eurprd05.prod.outlook.com
 (2603:10a6:e10:3f:cafe::94) by OS6P279CA0066.outlook.office365.com
 (2603:10a6:e10:3f::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 17:11:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 CPH1EPF00000524.mail.protection.outlook.com (10.167.241.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:11:52 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:12:58 +0100
Received: from localhost (10.48.87.14) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:11:51 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Subject: [PATCH v6 0/5] clk: stm32: Add the STM32MP2 SYSCFG LTDC pixel
 clock mux
Date: Thu, 3 Dec 2026 18:11:38 +0100
Message-ID: <20261203-ups_mp25_clk_syscfg-v6-0-76d65d1b811d@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAMqiEWsC/43PzWrDMAzA8VcpPi/FkmUn3mnvMUpw/dGarU2Iu
 tBS8u5zymAdyWHHv0A/obvgOOTI4nVzF0McM+fuXMK8bIQ/uvMhVjmUFijRAEhVffXcnnrUrf/
 8aPnGPh0q4wiRQBtSIMpmP8SUrw/1fVf6mPnSDbfHkRHm6Y8HctUboZKVMXWD1ge00r2ljnnLl
 63vTmIWR/yHgrOCpLXd75vo66WinpVmXVFFsUqHWFtw5ONSoScFaV2hojSWgtUhpehpqehfBSW
 sK7oozqX5o2Q86L/KNE3fhw738dABAAA=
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
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>, Krzysztof Kozlowski
	<krzysztof.kozlowski@oss.qualcomm.com>, Brian Masney <masneyb@kernel.org>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317910; l=6711;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=Os3MLvMlcbveuDrV2UrhlH2KqCREwd0KPtVc5yg2wAk=;
 b=uwliPQie7OSFnkJ4oqR1+pcDyPmpFs4rffI7qpyRtZ7NQ9jYx6YGVkbF4YFVQOtlI9/QJH9wN
 9jpf7zbz4jsCbyYrtTpnvRuZt05Nokib/YtgSDVEMba32TRPRAxvq+P
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000524:EE_|PAWPR10MB440592:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c8a0ab8-e085-468c-d11e-08df51608663
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|36860700016|23010399003|1800799024|82310400026|260925021311599003|261021123027099003|261022105027099003|10067099003|260925021911599003|56012099006|260925022911599003|11063799006|261009223027099003|261009221227099003|261021121427099003|5023799004|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|18002099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	Url/7OE6V92QH8Kxq5dqj1AXC8StXE1InHBO+KmFPnUJhwm+F3qXcTcSeqf6PxPfhxNJeC9BoVo/BCOSffHEE3t/lohWNWESgyARhDuOoifJ27VT8qI3wfDzhXPiFsysklMCduM6TdbUcdGWrfWhQDal4KgQsfVa6N7Gcw39a/bERQ9EXD59G5NYq0KBsURyqx6rIKxPd5d1VehpceOaQ0PcIRwJ1PRNERvyuFl6OAkeZYhS9FR3oZVntvibIDEHKKvtaZBuThnll27cHQFJCeZYho4bx/LZoWpjXH5eHNeNu+nFNeMErFPo/H9drR5YAjsdZkxnHLO8HySx9OSuIxnZ8jBSc5GD1pD3yUFwYnqsNlYeC+n7+Ielnv7Y+EX+EsZ3qoHmZhKWNGBC02cndPB6PJYHuHwPPLaEFSItojH7PXpM9afBvadoSA2I25bt+cRWxzuh2qqI1Ulm3bMWrP0M3CvsTopMJu9q0ajvVD+hNAyU0bVoUWEgKDgboXtt3PPFNXuoP3GCTd/5GhgIjL3MTaaM7fy2nB6Dp1Ux2YsC6UZktzLpBRdeC5arxGzKKg8NV8dCItticqju+VVRqiOXEP1nNHjX/kY3Nd//N3ESyeQBPwVYI47HnsTtgxLSsl/6dLH5FeIYTxDQ3GQ6Tw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(36860700016)(23010399003)(1800799024)(82310400026)(260925021311599003)(261021123027099003)(261022105027099003)(10067099003)(260925021911599003)(56012099006)(260925022911599003)(11063799006)(261009223027099003)(261009221227099003)(261021121427099003)(5023799004)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Mh6tlxnCsMEAj1OiVKdtdJmrEAQkU6JO4CK44DR2rOdtHw66E677RGzW67KlEAz/3OuDdsvJnsM00RZbpmWJZ7p0K55MJxwvoI75O1Q4ROz05T24iPHJ8mAbmssFBXECTLt4I8kjMxI0GDXePtK2iHkZpAgjV7VXAB5P9lEOdPy1dNrza5o++OmdSUAoWXlvx8DE51bDFHtuYNWcjO4lslnbCQF8d97nniApkAVlh+FhbXFr0CBETKPfnjUadpBoSnnVfaU8kwb2EOaSvSAsF3x5bGoMa0LsWFnwqATVDQCtj/FSsaiZ8XS2jdmTWDjtUZcdIj39TbGXwOIfupQ8kXsnyTSQoKKc/sGHzTK9RKUvRumCQJKGmGxwIVY5bgj4CdM/u36XxfjTycSN5ReZR5NCB9zQUSJBf46G12C8fTFrZlp+0ILFU076aTC2R36B
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:11:52.2286
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c8a0ab8-e085-468c-d11e-08df51608663
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF00000524.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB440592

On STM32MP23x and STM32MP25x, the LTDC pixel clock is selected in the
SYSCFG DISPLAYCLKCR register among the LTDC kernel clock (RGB output),
the LVDS PHY pixel clock (reset value) and the DSI PHY byte lane clock.
The SYSCFG node is already described as the provider of this clock, used
as the LTDC "ref" clock, but no driver registers it, so the RGB output
can't be used.

This series adds a clock driver for this mux. It is based on the RFC
sent by Dario [1] and on the driver delivered in the ST downstream
kernel.

The SYSCFG node remains the clock provider ('#clock-cells = <0>'), and
the inputs of the mux are described by its "clocks" property. They are
only described on STM32MP235 and STM32MP255, which have the LVDS and the
DSI and whose LTDC uses this clock, with new SoC specific SYSCFG
compatibles. As the SYSCFG node is bound to the STM32MP2 SYSCFG driver,
the clock driver is an auxiliary driver, whose device is created by the
SYSCFG driver. The LTDC "ref" clock is left unchanged.

As the SYSCFG node is a syscon, the syscon core attaches its first
clock to the SYSCFG regmap, i.e. the LTDC kernel clock on STM32MP235 and
STM32MP255: this clock is kept prepared, with its parents, and enabled
around each register access. The SYSCFG registers don't need it, but
this has no functional impact. The LTDC kernel clock is listed first as
it is always provided by the RCC, while the LVDS may be disabled, which
would defer all the SYSCFG users.

v3 avoided this by registering the SYSCFG regmap from the SYSCFG
driver, but the syscon users could create it before, all the more as
fw_devlink defers the SYSCFG probe until its clocks are available. As
doing it reliably would require an early initcall, this patch is
dropped. Please let me know if you would prefer this approach.

Changes compared to the RFC [1]:
- parents described by clocks/clock-names instead of global names
- auxiliary device created on STM32MP23x too
- SoC devicetrees updated, Engicam board patches dropped

[1] https://lore.kernel.org/all/20261028135915.2665857-1-dario.binacchi@amarulasolutions.com/

Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
---
Changes in v6:
- soc: st: stm32mp2-syscfg: return dev_err_probe() when
  devm_of_platform_populate() fails (Amelie)
- soc: st: stm32mp2-syscfg, arm64: dts: st: add Amelie's Reviewed-by
  on patches 3 to 5
- Link to v5: https://lore.kernel.org/r/20261201-ups_mp25_clk_syscfg-v5-0-aaf559bf6c15@foss.st.com

Changes in v5:
- soc: st: stm32mp2-syscfg: create the clock auxiliary device only if
  the SYSCFG node has a "clocks" property, i.e. on STM32MP235 and
  STM32MP255. Otherwise the mux would be registered without any parent on
  the other SoCs, and with the existing devicetrees which don't describe
  its inputs
- dt-bindings: arm: stm32: add Krzysztof's Reviewed-by
- Link to v4: https://lore.kernel.org/r/20261124-ups_mp25_clk_syscfg-v4-0-894d95dffec4@foss.st.com

Changes in v4:
- Describe the mux inputs only on STM32MP235 and STM32MP255, whose LTDC
  uses the SYSCFG clock, and make them fixed for each compatible instead
  of a variable minItems list (Krzysztof): add the "st,stm32mp235-syscfg"
  and "st,stm32mp255-syscfg" compatibles, the family ones being shared
  with the SoCs which don't have this mux
- dt-bindings: arm: stm32: drop Krzysztof's Reviewed-by from v3, as the
  binding changed substantially (minItems removed, SoC-specific
  compatibles added); it needs a new review
- Drop "soc: st: stm32mp2-syscfg: register the syscon regmap": the
  syscon users could create the SYSCFG regmap before the SYSCFG driver
  probes, and the regmap was leaked or left registered on errors
  (Sashiko). The syscon core thus attaches the LTDC kernel clock to the
  SYSCFG regmap, see above
- soc: st: stm32mp2-syscfg: add my missing Signed-off-by to the patch
  from Dario (Sashiko)
- Link to v3: https://lore.kernel.org/r/20261118-ups_mp25_clk_syscfg-v3-0-935de791a4ce@foss.st.com

Changes in v3:
- Drop the clock-controller sub-node, its binding and the dt-bindings
  header: describe the mux inputs in the SYSCFG node, which remains the
  clock provider with '#clock-cells = <0>' (Krzysztof, Conor)
- Keep '#clock-cells' in the SoC devicetrees and the SYSCFG node as LTDC
  "ref" clock, not to break the existing users (Krzysztof)
- Make the clock driver an auxiliary driver, whose device is created by
  the STM32MP2 SYSCFG driver (RFC patch 3/4 from Dario)
- New patch: create the SYSCFG regmap in the STM32MP2 SYSCFG driver, so
  that the syscon core doesn't attach the LTDC kernel clock to it
- clk driver: depend on SOC_STM32MP2 || COMPILE_TEST, check the
  regmap_read() return value, drop the redundant CLK_SET_RATE_NO_REPARENT
  flag, fix the copyright year and the order of the local variables
  (Brian). The of_get_parent() change doesn't apply anymore, the driver
  using the SYSCFG node directly
- clk driver: drop <linux/mod_devicetable.h> (Uwe)
- Link to v2: https://lore.kernel.org/r/20261110-ups_mp25_clk_syscfg-v2-0-624559bb8ec7@foss.st.com

Changes in v2:
- Deprecate the '#clock-cells' property of the SYSCFG node and remove it
  from the SoC devicetrees, the clock-controller sub-node being the only
  provider of the LTDC pixel clock (Sashiko)
- Explain why the mux needs a sub-node: its inputs can't be described by
  the "clocks" property of the SYSCFG node, which is a syscon (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261110-ups_mp25_clk_syscfg-v1-0-667829cd290a@foss.st.com

---
Dario Binacchi (1):
      soc: st: stm32mp2-syscfg: register the clock device

Gabriel Fernandez (4):
      dt-bindings: arm: stm32: Add clock inputs to STM32MP2 SYSCFG
      clk: stm32: Add STM32MP25 SYSCFG clock driver
      arm64: dts: st: add LTDC pixel clock mux inputs on stm32mp23
      arm64: dts: st: add LTDC pixel clock mux inputs on stm32mp25

 .../bindings/arm/stm32/st,stm32-syscon.yaml        |  40 ++++++-
 arch/arm64/boot/dts/st/stm32mp235.dtsi             |   6 +
 arch/arm64/boot/dts/st/stm32mp255.dtsi             |   8 +-
 drivers/clk/stm32/Kconfig                          |  13 +++
 drivers/clk/stm32/Makefile                         |   1 +
 drivers/clk/stm32/clk-stm32mp25-syscfg.c           | 127 +++++++++++++++++++++
 drivers/soc/st/Kconfig                             |   1 +
 drivers/soc/st/stm32mp2-syscfg.c                   |  20 +++-
 8 files changed, 213 insertions(+), 3 deletions(-)
---
base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
change-id: 20261103-ups_mp25_clk_syscfg-6a4224156431

Best regards,
-- 
Gabriel Fernandez <gabriel.fernandez@foss.st.com>


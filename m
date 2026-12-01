Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114056;
	b=4RKRqDfUcbpZ7jfLHmDp1QXt1y9nJrjkcPxYPXedEk4hNv2aK2aJzccbllu42aKZnNUm
	 iTPy5GFjEpboglrjH4zy3uUsDC2LFBKwj6YKoPSpYbO6TlZ6Gx1JhSYyxyIaeJKXNfVGR
	 3Z5SXtCrJkiUIkttc5f6r6KAwTQS7Lbgw/u/WVNm9U2oCzxR/+ETbQkAGpGnpbFAZOecI
	 2rYkRG4SyuojSb3R/ZTT2jdZ72XsN0TMZH2xF2Xjg6HYdzorSLO4GWZ4Nj8G/Iv0zLWlx
	 GjDk2oRnc6kH8QOxWKp97kf7H520c/w3YAeXSAHedWn5ToCotvV4WRFalojWf3EwRhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114056;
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
	bh=4v3R0Itvxmrf02YpTT8KpMFo+ARUtQ7MJspDoz+XcpU=;
	b=Gh8yMu9oUZDMOv51tP5MwPAjK8Gr/hwGkcK8O+Rkt3qDlvAEKOdMXNnYc4CykTGecYDU
	 +sl7wZJmK5rRuSa0luJ5lzW2iFZ+vWhk4nC0tpXMhw8tZnv/eXcuEnQzCLTp72Gm5t3Ke
	 qfakk0a9rKnFOJtNe394AS98EYvYbDZ9967TbZ7AWxy+c9b4U8kQPEvmFVIKQREa0UL62
	 uYagHkoKQiHLDW1hWjt4QO4espYK406lahwTTK+wyfBt2Ig9ct3hEN7/mOrF1xOvY3V8c
	 BTJdUQ82lJNMXrYY/epl6Su8tIpNRs3M2qDv8OIyob0ZY324ZRjgI5Bf/ZKDJnaCPxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Af4jSDzo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.66
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013066.outbound.protection.outlook.com [40.107.162.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB43606A327;
	Tue,  1 Dec 2026 08:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB43606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Af4jSDzo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZlFTDqhmhomWbKsE2tHDmAgfga0R14t2jIKO3oe8qbwp6UU1lAxVhZAsYVNrr15waU8s+aABNtrmFgkUrVWWAgIhqbdUVLuRsVSpuA1T677NwIEEAr33bjEXm6P9Sm0Kru4/lP47DexO9c5nV523EZANVyP1whdoEj6QuKNYZcc8Fdw3fVHgT6PoZU30WN0aSjc7FcFxc7NV3wGdhTqC6wuCf6s1mNlkNATM0fX/ducJgpx59+hROsSpewN/dAaD7riQkzmf0k9MwlVN85enR0scckmccjVX94oqa1oie1KJ/qZxSDV0KyMiQrjVlNWbJzC2Q2rq0jW6NVVSsem43g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4v3R0Itvxmrf02YpTT8KpMFo+ARUtQ7MJspDoz+XcpU=;
 b=VMXj+/bhamb98dGoa9CN8unoTPUsor9Zp/qnacQRUG8qZLhwLZlyDnkU0PJaFNLQgZu9lGH9LvJ3dklrLmAoLlgxaq4Slh0mbT248jvRVDy7GtU2lJZ38ViN07ZoWeBZBFnhbYDqjzEiKsRJIW/C9F4tfwS5l6hlgbn03mshLWrl/CITZv99pYyZq2T/z5Sp1YW5vlLsNLjnKq/LK45cAR/fyhvvM/CxnIMMkRfV1FKPVk9OS5dTP1nVFl7cVO7BZcSU3unRBR8U8mzP+B3fo53GWr8leMGVvIOUeUo5gVGR4K1RqzEquT3MGBaaKW6LBOpFaDevSssq3whn7RMPZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4v3R0Itvxmrf02YpTT8KpMFo+ARUtQ7MJspDoz+XcpU=;
 b=Af4jSDzomPPGGjuD+aZt+QI4JcQiceceeM73I4ms4hCojn+eBx/KXbdT/tFYk0iICR1O3OlaaKr+0b0MOhHMOM3NGdYXHajCQD6qPKZIDk5mWqnBFvb8NvwN/mdmjGX9X10B9Cbzs5FjhW4N5IfegTsFPw8kg9HVmxavwgBAN9KSuKp4YBmbDmnEkvl8yI5tGvU7y+EitsdgiZJ+SEVhrWVF5ehPIBmYsog+O94KB3HWZbn9OqicyM94VMQUuJbEyYf1jgLwrIhI2Zg4QPuEdv0iJdrg8m7Z+U3uChEoJlBFgi4MTOrl+ljE1a7eKQEtBH0fcFyrpsY3oHEHjtK8Jw==
Received: from DU2PR04CA0269.eurprd04.prod.outlook.com (2603:10a6:10:28e::34)
 by GVXPR10MB8274.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:11d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Tue, 1 Dec 2026
 08:34:04 +0000
Received: from DB1PEPF000509E9.eurprd03.prod.outlook.com
 (2603:10a6:10:28e:cafe::ae) by DU2PR04CA0269.outlook.office365.com
 (2603:10a6:10:28e::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 08:34:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509E9.mail.protection.outlook.com (10.167.242.59) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 08:34:04 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 09:35:20 +0100
Received: from localhost (10.48.87.14) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 09:34:01 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Subject: [PATCH v5 0/5] clk: stm32: Add the STM32MP2 SYSCFG LTDC pixel
 clock mux
Date: Tue, 1 Dec 2026 09:33:46 +0100
Message-ID: <20261201-ups_mp25_clk_syscfg-v5-0-aaf559bf6c15@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAGqGDmsC/43NQW7CMBCF4asgr2tkj8dOzIp7oCoK9hisFhJla
 FSEcvc6iAWILLr8nzTf3ATTkInFZnUTA42Zc3cuYT9WIhzb84FkjqUFKHBaKyN/em5OPdgmfH8
 1fOWQDtK1CIDaOjRalMt+oJR/7+rus/Qx86Ubrvcno57Xh6fVojdqqaRzVQ0+RPCq3aaOec2Xd
 ehOYhZH+IcCswJord/vawrVu2KelXpZMUXxxkaqvG4x0LuCTwrgsoJFqT1Gb2NKFPBVmabpD3/
 CmKGKAQAA
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Christophe Roullier
	<christophe.roullier@foss.st.com>, <amelie.delaunay@foss.st.com>
CC: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	<linux-clk@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>, Krzysztof Kozlowski
	<krzysztof.kozlowski@oss.qualcomm.com>, Brian Masney <masneyb@kernel.org>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796114040; l=6398;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=msnVYKg0G+JjOXxqa0db6dP+TT0rtymrNsi75y1mxUE=;
 b=INGtuhj47gUkzpISnlBaSTzVUgFS5rSs/zrnAGOYbTX2II1UQlXup41//QUnhbLANtHHLzv5a
 vPilYmiTc5UDyAVAkhvUHg3kMFJItJGpgwgWJUgoILNVJTk32sqM+lk
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E9:EE_|GVXPR10MB8274:EE_
X-MS-Office365-Filtering-Correlation-Id: 65ad7f54-b9fa-47b1-f576-08df4f85db7d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|1800799024|36860700016|23010399003|11063799006|5023799004|261009221227099003|261009223027099003|18002099003|3023799007|13003099007|921020|261026140227099003|260925021311599003|260925021911599003|260925022911599003|10067099003|56012099006|261028144727099003|261026121527099003|261022075727099003|261022105027099003|261021123027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	RNI0zrjt2ze7LGZYH4l48j9Pz6LTKnZ2yy6Dzbs5DrPnfgQJPU86yZEVN9/TY7X907Ge85PLc+0sfJ7LVQ9eepiOVW1Yqq5M/lXN+VzBYYjjfFE+SJ7MJhUzkQJaQ9nFSYtsIPSQ9M8xr5oKwKfgbbWboD1obIuvkL3VsB46iajoJS1ZQ/GwqH3rqRjXRMmG+b81sOeUMKgadv9ZrioG9azC3LS+zyJUEms37L+/7webdWKj2RAkV1IcTPPeaEYdQfPVF0CBRYAOvK2jtQTbVQbYchEaix9kj8z6uASUE096YYRhnGv45X/7d2xrD7wQM4W2SzaEknCjAdsfbdVetvneSuR+r3BB2JfpYG1hAqrdBtNfwcsQ/cfOYKR6raEeK4G8qohYRmegGmjwToO6P1lf8a3ScSXWqtX6+iVMjVTIaSpO4ZhBvdoYxVbmqeoh9l5gRbg3lKBwSdKtbUJaCahXfSJxO3WAU5Cis4kkVUDMbBgRMu31h6CXwFR9X9/usiKgKluVpYpnFPdCz2lyyS+Gt1j1ICFhkgtCa6ClV2scq+TGgfLsbBaIIShhjDVmkHfpbf1CtPZDA5mezLNDpy3HO21sMECIC5+kgcnImVaiVU9t0ioufwZUQMEXTZybIgeVnk09/j5qHNCgToSgHNpiXAa9YzOiPKJRmJr7ublGMI4ckugjJenmbJuq6quoZALzjGp9Y3MVKoLaz55Z4Q==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(1800799024)(36860700016)(23010399003)(11063799006)(5023799004)(261009221227099003)(261009223027099003)(18002099003)(3023799007)(13003099007)(921020)(261026140227099003)(260925021311599003)(260925021911599003)(260925022911599003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	aDOG/reinSvX3rlZUvBChtxuR8kFa3Sgg++NbLpxYRcThP/N1qbmBtsTFworL2OrIJmOkB6SAQuDdrgACaoL/0LUE690/yWeyvs7Cbf9fXKI0A2RCb1REv1XXUhCGUUcy1amTpgB85KObSB/8jO+4tb4XOBOXGmJwsXpzR9058EI8avWvg9UCo138knmqRSFqr9Vv3SlgYg70pFZZGx1DAn/jTs9LYG5lKBI/BL9LJLXvv1pzwzZ7mo8BmQGfsBiKXpZm91XEaDyXWGCPTsHhB43dbFYRE+BM/pMth4lXjUh3LAiNDDpifz3KebqKOSUmlCFFT2BLTqhcT3o8LA29lVjvX2FGhWf5XTgC26R3N01ABbEDDBD5wbXRJZJYDUTUdJmGz4wxGiATG6jBEFEyKiAJFEld+6dpEFT0op+qvXeMfr8qfpLWNKS8/9Gl6MA
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:34:04.0449
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 65ad7f54-b9fa-47b1-f576-08df4f85db7d
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509E9.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8274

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
 drivers/soc/st/stm32mp2-syscfg.c                   |  19 ++-
 8 files changed, 212 insertions(+), 3 deletions(-)
---
base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
change-id: 20261103-ups_mp25_clk_syscfg-6a4224156431

Best regards,
-- 
Gabriel Fernandez <gabriel.fernandez@foss.st.com>


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001440;
	b=AXdjFccVY0d8B9fj/T/UXionvQ23iqWQyc/XWJu2ZNixBEUYw/gXGgd4TYYFmNzrkRWb
	 F6LQ2RZX1Q3VWAkrcufgQ4wAOPrOhaFN9u73lZLPa+NGtebXzN9cdBwqmdMwWtZg8i0PE
	 0E40t07Myg9OeJtwDHMjkksgTjt81MNgVpZtponYn4FbpsF5rGRvaEdS+MuTmpiPRSoYm
	 E9iAGbsZ345tTE4f2JjOgIIA6eo8NjeYFME2kmW8O+ZH4jUFncOe8EwyLI6qkSh/8hUSP
	 NcKieauHTo5yfy15QWteX9es3snupqggd4dRDu0X66BoOpz1tmPwROvR2f0pa65lLFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001440;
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
	bh=vqz5nFtaBZndhxGKWXN9z9AXucFdmk4SM6m3S7woqBs=;
	b=teosmLM9VcVP06oxL4SvjGiemv/LnuaPLHEZJavGodEy98j/7yuq8zts3+0FdtP+2UlX
	 PYFZ/QRoVEwrCWCtueRNYOAFRbIErlyKa5gYcGnrTnHVNX1fqC4+bWXCoOwJhXz0GCWrr
	 BkTxkbDYRwv1hM4+Jnw5RJiUYKABLZAHBBKIi60T2IdMIbj4txu81tV7M2l6jfAebfaCR
	 ZtD7YfSXfQX+bKMEWZGr4caGmJk7IoZZMhDkUoAD16uNqYl6xZhiPNhU1jstMiS06N3C5
	 BeTW+ldcrxXE2p9ipjdlaApfXXePqfVQoAWKYve/P67ZFciK8g6j/M0N827VKD75eBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="X51r/CST";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.27
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011027.outbound.protection.outlook.com [52.101.65.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B60606A33C;
	Fri, 11 Dec 2026 15:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B60606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=X51r/CST
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mYIUA8MtjxzZLUh6LGp9NsXEyC+mjuSWX2sE0cG7ndAi5aoh/Kcr5GhinH9DnaLZ0fcMg3n2P2s2ssf6FtjHSGG1imy0qgjzMZoo0SJNVyAW14RGuXzPl+uHuTKurHW5M6ruSCLaa40Ys4fFrPXTlDmCOXvawR2zpp21g102+wCtGiuor/JLdCo0tsJdCzjl1x1dhnrbpzwoUV1oQnWeDjv+/uDfnokKCfNySQZ3cbCGCT7Ulof+In77j2TJWYrx1GX4S3QWaQIvujBlEMxCOiSGjEcK+L5Ip78yehK01pdW/lTbArExlKtw/Jv/mvqTE3d16cs92vW4ztkcQWVk+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vqz5nFtaBZndhxGKWXN9z9AXucFdmk4SM6m3S7woqBs=;
 b=wIt8VC82pUKLwWMCRM+AZ6GcN34NJa0anUiIRJY5DIuD/r8TRhqO9QL3N6NoI857h/1nIWHyuWJK2cSS4UpbtFr0GmQmaK0rK7kfFV+Es7A2rfP42HIOPuUIU8Bc7+51z+3cB5ROfecuLHZlkDGYPpn3PBUb3Y3cah8WmeWAPefW0ZOOfNyK9denCR6Pw/6Ch9FWTIFwPDWJrw2PvgJT15Yn3oWvPymXmTksnubRXg0laNkOTyb2413UKjdsa6PbPQq95vVIaPw4Z4Y20+P8lrPAdhcr3Lg5n/rhSzXsD8C7vp95Rjb0h1g/BEV+nFo4sUF0+uuNVqYjT66dmNfJ2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vqz5nFtaBZndhxGKWXN9z9AXucFdmk4SM6m3S7woqBs=;
 b=X51r/CST4WNflSF4b88KeW8aHb+1UusszgX7GDfyOWHsdnEJboqb3NzSLy0cFDu3w2n1tzaTL3upHAbw5Ra4rxxDBtQl+4A4yC1LSsmgrxRREGAwlQXKsOsAjp3E0A4yZ1dRLhaSihbNptKJ6nf1e2CCWxkgevCXeIpaUfbcDvS5s/a6ymzToe0gg//VlnbP4QaG+BDJUhNEDnNK8ac/O6BwmDpl24lkW7YsRmnNkzvFglyNL6LicKEmCWKm0buATeMV1xysukpQK6HRB5li99cakBbluOk4cQsaaZ9tkWWj9vnpLTI/91hI1CIfTmYhsjjm6ErHuRiniBdpoIDLSw==
Received: from PA7P264CA0220.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:374::16)
 by GVXPR10MB8861.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1d9::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Fri, 11 Dec
 2026 15:03:51 +0000
Received: from MAD0EPF000008C6.eurprd05.prod.outlook.com
 (2603:10a6:102:374:cafe::90) by PA7P264CA0220.outlook.office365.com
 (2603:10a6:102:374::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 15:03:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008C6.mail.protection.outlook.com (10.167.241.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:03:50 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 16:05:02 +0100
Received: from localhost (10.252.7.191) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 16:03:50 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Subject: [PATCH v7 0/6] clk: stm32: Add the STM32MP2 SYSCFG LTDC pixel
 clock mux
Date: Fri, 11 Dec 2026 16:03:43 +0100
Message-ID: <20261211-ups_mp25_clk_syscfg-v7-0-f7b709d9eb76@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAM8QHGsC/43Ry2rDMBAF0F8JWtdBMx69uup/lGBkPRLRJjZWa
 hKC/71yKNTFXnR5B+ZchnmwHIYUMnvdPdgQxpRTdylBveyYO9nLMVTJl8yQowTgdfXV5+bco2j
 c50eT79nFYyUtIRIISTWwstkPIabbU30/lHxK+doN92fJCPP0xwO+6Y1Q8UpKpdE4j4bbt9jlv
 M/XvevObBZH/IeCs4IkhGlbHZxaK/VS0dtKXRRTCx+UAUsurBVaKEjbChVFG/JG+BiDo7UifhX
 ksK2Iolgb54uidCDWilwq298aZVGU9FJ4aDWA/6tM0/QNqALcZhYCAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797001424; l=8337;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=puZOEAL0EUjhanj+lY+wR7Lq9V6cXWLfsfO2bWf7/9k=;
 b=p1d6GPR0ZrcNLdWNmAaAxfdHQlPD7/gJ+bQNdJvuQM3k2631cIkC8D4gynIBl/ni3xDq6EjFC
 WOPIAHvDYCmB43rep4WvMME/iwYjPqcZZrCsu7Y+0H9Miegp4YKOqPi
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C6:EE_|GVXPR10MB8861:EE_
X-MS-Office365-Filtering-Correlation-Id: c4d4e615-7003-462e-679f-08df5797f73a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|36860700016|23010399003|1800799024|82310400026|18002099003|261102123227099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|261009221227099003|11063799006|56012099006|5023799004|3023799007|4133799003;
X-Microsoft-Antispam-Message-Info:
	aXZRq6BGkNIQDy3ZmCXFTtwLyZDoWiruw7HXxf/RNw5jCNptLIAmx66dFTj/RA7N8DAvxI1PNTNzJIbUaKgQ1LKD/X1dBjbTuBbeRM9CVtAgAwJJJcfOA7bXICjkeFjvFmBp/lOQ3Ycef3QPF8ch95RtbNtqKvHED5qGMP+PwfVPDWIlyqIHLk5QNBKGFD2tHugiqAnvsqCSMSrlqb7ZyyfM/8YcAx95aIpQRFcZw59BwPHyqechBUAm8nT2Au7yI1ql3g38Xe1mdBMTJrKOy0rsBcRH6X+0oPP/SZCMMXrG3D+Q5LOUD5Lnvu7Q2jd926D54AHivl7yUvN2xioMchAaGrLv21lUnIxnso1ktghMB9T0zfjeWKtY/KNVguvV4D+aCw7lNQ0B3uqKVT77xkAYHli3P1KZElKQsGQdpcvoq+bj9MjlrTpu5y3eV64+q6y8JZ6+UMQRaC/C3coO1Pq3N4RIuvAy8YiP3YPvacrZy6vWwHdvvpBrMlP9QDynPchtERrcWS9Bb958V0c6dez59JKIw4U/NrZtARbdhZ8xpb/cyQvXxUoPGci9z+FAqwv5q7zEgfvnAZxibqzvZsdbrEPh/DuLiscyLFSTtlYqDJXQL1OKAgXp8G55r71idvsEA/Sq8zDh1ONA/yaIWw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(36860700016)(23010399003)(1800799024)(82310400026)(18002099003)(261102123227099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(261009221227099003)(11063799006)(56012099006)(5023799004)(3023799007)(4133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	du74X9SWEtAvBzgUNl0DplBKvsW5o+oUikD46/iDAEK2EOfoLdKFgMotk3pl/cyvbwyXaCp1yJCuNiltjmlECHUlKvtxYLOmA/X/PW635DQVdTdlKlwfb9Er83A7yl+UyEIkjv+AomL0zW637cSqA3DdRLkXocALkPKJc7nxerqJyMQgfw+AZKtbSVzSaU4BnDT0leoXkVb3+yyOgvkE+jDxHaVYDGaEc2rw0lAGRlJiilGbN6i565evEgs1Hd7gvrSQ4fhoZ0zsctXGGzIQ4B4P6WJYv6giU8Niq03JojQpwOFmeSfX+GDn0GX7oXTGQtF0xJsms11jypQ+BM/BfPgaLic/nIvAXfSAoAISUsug48TRARGCqI4vzTDtYz0n8nh3FB5Y9nTSNEtgHe5GUql4VO6Fy9/gYRVHEtirluGO14KPusBsTszoaRHGl4Hw
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:03:50.8254
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c4d4e615-7003-462e-679f-08df5797f73a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C6.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8861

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

As the SYSCFG node is a syscon, the syscon core would attach its first
clock, the LTDC kernel clock, to the SYSCFG regmap, keeping it prepared
and enabling it around each register access. The SYSCFG registers don't
need it, and Dario reported that it hangs the Engicam
MicroGEA-STM32MP257D-RMM at boot when the bootloader leaves the display
on [2]. The STM32MP2 SYSCFG driver thus registers a regmap without clock
from a postcore initcall, before any syscon user can look it up, which
requires the driver to be built-in. v3 registered it from the probe,
which was too late as fw_devlink defers the SYSCFG probe until its
clocks are available.

There is no build or bisect dependency between the clk and the stm32
parts of the series, so they can go through their own tree, without an
immutable branch:
- patches 1 and 2 (binding and clk driver) through the clk tree. The
  clk driver binds on the "stm32mp2_syscfg.clk" auxiliary device, so it
  is never probed as long as this device is not created.
- patches 3 to 6 (SYSCFG driver and devicetrees) through the stm32
  tree. The SYSCFG driver only creates the auxiliary device when the
  SYSCFG node has a "clocks" property, which is added by patches 5 and
  6. They come after patch 4, which keeps the syscon core from
  attaching the first of these clocks to the SYSCFG regmap. They use
  the compatibles added by patch 1, which is only needed by dtbs_check.

Changes compared to the RFC [1]:
- parents described by clocks/clock-names instead of global names
- auxiliary device created on STM32MP23x too
- SoC devicetrees updated, Engicam board patches dropped

[1] https://lore.kernel.org/all/20261028135915.2665857-1-dario.binacchi@amarulasolutions.com/
[2] https://lore.kernel.org/all/CABGWkvr87PqUAgP=XZB5tZVQT6fVhfNn0v1KZP7vPRyHxRzwuQ@mail.gmail.com/

Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
---
Changes in v7:
- Bring back "soc: st: stm32mp2-syscfg: register the syscon regmap"
  from v3, before the devicetree patches: the LTDC kernel clock attached
  to the SYSCFG regmap by the syscon core hangs the Engicam
  MicroGEA-STM32MP257D-RMM at boot when the bootloader leaves the
  display on (Dario, Sashiko). The regmap is now registered from a
  postcore initcall instead of the probe, so that it is in place before
  any syscon user looks it up, and SOC_STM32MP2 becomes a bool
- Restoring SYSCFG_DISPLAYCLKCR on resume (Sashiko) will be handled
  together with the power management support of the whole STM32MP25
  clock driver, not in this series
- Describe the merge plan in the cover letter (Brian)
- Link to v6: https://lore.kernel.org/r/20261203-ups_mp25_clk_syscfg-v6-0-76d65d1b811d@foss.st.com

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

Gabriel Fernandez (5):
      dt-bindings: arm: stm32: Add clock inputs to STM32MP2 SYSCFG
      clk: stm32: Add STM32MP25 SYSCFG clock driver
      soc: st: stm32mp2-syscfg: register the syscon regmap
      arm64: dts: st: add LTDC pixel clock mux inputs on stm32mp23
      arm64: dts: st: add LTDC pixel clock mux inputs on stm32mp25

 .../bindings/arm/stm32/st,stm32-syscon.yaml        |  40 ++++++-
 arch/arm64/boot/dts/st/stm32mp235.dtsi             |   6 +
 arch/arm64/boot/dts/st/stm32mp255.dtsi             |   8 +-
 drivers/clk/stm32/Kconfig                          |  13 +++
 drivers/clk/stm32/Makefile                         |   1 +
 drivers/clk/stm32/clk-stm32mp25-syscfg.c           | 127 +++++++++++++++++++++
 drivers/soc/st/Kconfig                             |   4 +-
 drivers/soc/st/stm32mp2-syscfg.c                   |  94 ++++++++++++++-
 8 files changed, 289 insertions(+), 4 deletions(-)
---
base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
change-id: 20261103-ups_mp25_clk_syscfg-6a4224156431

Best regards,
-- 
Gabriel Fernandez <gabriel.fernandez@foss.st.com>


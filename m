Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.102
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796876679;
	b=aYqstVl+ptWvQCIjg2S3M3VhMf4mKx6HV0P7pjp8Wocb6N9wMvD1ZNGvA6tJAWgeCH46
	 S+0xhbmXM9AnQa1sh0E99a39OohXFuhRa6i0gHkIYRiiCiGWoQ+k2iX52Hh8EMkgP9+2/
	 5Oym7TNmVy4mXFe3wLMCLt3w/JPvCXg7TeWww3ScXtuaXqG/HTcJE3t2SkILY1EH02+QP
	 jCcmtr50iM+lDTPKqFqlcFCpPcXhviwUZrCAtEMOAxJ7ZGNchvLVN1FpXi7ISakfxcPuw
	 c4R/KGQ6mpSc5ukh9bwYT6FllnOhwEMBk9LQiyvJgLnb1uHIo1HiMksjD0uasclwaWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876679;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=47Hii5TsO7z+DRaCx6o3NpYB7wsO83k00yxbn2+zJ/A=;
	b=N+66FnGC1CNbIwrUaguNx/2in1mwmyug2aocEMS989YWInGAuwzk9g0a1h/WHDpGv4kz
	 cFzznQPB7qZ89Gfvpillzdg5B1bgFCm9p0fefVbIsXbsxBRa+41Ydl0qsM01cOVFGr9CB
	 f4/e91RfTpx9aD/JWlWopqksaszPEHfPpX3rImuW+I3nXaurFLiVp7akkicPIPxiOpRtp
	 3LSGf1TEW0kDm+G31TdtxVZfyVwp/I2h58A1T7rF0cTuxTFNUAzmNZj/Ois0N02ExnJ5R
	 hfDv03nIZhpp3qUo2NLx4RdKs4vobjU/n22vD4lnHj83sFKiOCO2//0m6arZ0xGn68A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.102
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2102.outbound.protection.partner.outlook.cn [139.219.17.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BA1606A32E;
	Thu, 10 Dec 2026 04:24:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BA1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=E9LkSn0tCsYpC+3FH+PMsobJt1qgFxAfHBCWof8YyHc0nduKNW6o3czIAXxJyiDnZaYPEWnYN4Zft4Zfw64ezoNl6bEggBnUaMdvPfVvTOhR3eSsmiWILl3I1Rfx4mQL4dHO/JnCGM5eme3490GwjmxulCHypZKLgWnWs897ZN7iuG7L9TrM3UmpOP8nfEE96S9d2CtinOGfEdrM1Onz95Jbmc8yG4+rJSe9+LJgock02tmK8gGMMKD20qU0e56/g/wtV/6+nEp0X+QheAYF3Nt5jRlAY3fdka1LyWSh7vDQXryd+jQSw8JibO1Ms8ZgF8Y3F4w3vABtrVh8xHqG9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=47Hii5TsO7z+DRaCx6o3NpYB7wsO83k00yxbn2+zJ/A=;
 b=XOv8BC0j6Yeua1oInh/NiPSRWfryMlNl9E1lNaHspzzbD39l6auSedD42Rk46xd1psmJ/gwo8b4//uzd3Z7fN2nFxrOGOPTcFDHO1TsA4WOLOi5ka+QqkSENMVyo+t91u0T7SezqvdDffObBR7cMe4mVysjpmbAltw7SsUxQC+vaE5m5+oD3Bgvbfj691TuUJY0sFHq4bmx4dC4HYXzl2l/bS+tdv+nRVTJmiPwHfthQxflMzu26EQn0tmNuQjpgJbzV/2yv7qGLuI0re3r+JbfbLbJwb6Xvl0eFrBGqSp0HlfPc1f4HcKE6M7ExHXmyV2cphPXfJQWsuYN66+li1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from NT0PR01MB1216.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:11::9) by NT0PR01MB1328.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:11::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 04:24:25 +0000
Received: from NT0PR01MB1216.CHNPR01.prod.partner.outlook.cn
 ([fe80::1666:48e8:19e9:ad29]) by
 NT0PR01MB1216.CHNPR01.prod.partner.outlook.cn ([fe80::1666:48e8:19e9:ad29%6])
 with mapi id 15.21.0688.013; Thu, 10 Dec 2026 04:24:24 +0000
From: Changhuang Liang <changhuang.liang@starfivetech.com>
To: Brian Masney <bmasney@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Changhuang Liang <changhuang.liang@starfivetech.com>
Subject: [PATCH v7 2/2] clk: starfive: Add JHB100 System-2 clock generator driver
Date: Wed,  9 Dec 2026 20:24:13 -0800
Message-Id: <20261210042413.44951-3-changhuang.liang@starfivetech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210042413.44951-1-changhuang.liang@starfivetech.com>
References: <20261210042413.44951-1-changhuang.liang@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0026.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::21) To NT0PR01MB1216.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:11::9)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: NT0PR01MB1216:EE_|NT0PR01MB1328:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c441a65-af6b-4ffc-ec5f-08df567578c2
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|52116014|1800799024|56012099006|18002099003|22082099003|10067099003|261026135527099003|261026140227099003|261026121527099003|261026130827099003|261028144727099003|261021133027099003|261021121427099003|261021135927099003|261021130227099003|261021123027099003|261009223027099003|261022113327099003|261022105027099003|261022075727099003|261022115727099003|261102123227099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	omksWVrN/p8Asm+8umKaYmPA1VdTuzqeIKDd+uoQob98KS/mSZZSUq4lhkWTE2M6wa7mIkfMLKLhVztvWUDL8jX1w3JtOJNsL7czxsalUFp0BChBFmvBqGwhthpOTWknl+AThfOHfSKRj/A98a86IwqK/8zA560F65jTPDJ2KqzjE06VVQpxkcLFY9DSAnS8hi2g43LRGKg/kel9h3VcWTHFVwBcXnOJCw9rwl47YTqs008C3Iwu0Raya5j7yFv/Zyv4tGlQTPnq2+cTU9NhYYclDjr5iipQGUpsog8jxjqGKmWetUeVN17TknO1bBvQX7Y6Na0gjgjs2Bue80cMuGSiQmA0m17zetgd0GSsvTzcufGCG6J4+ERg7e8uLU5G/g3spB67hwJRiBEynJP48R1fzvsE6BpRF7pWZ4DPR+u4QiddwmcoHrJK5G3DUfFG+v0i+pc/HKoyHSh4FzHp9SQLG7no4FU4DG17y7GSm7p4Q5tfH7VJXekrYPtckfdoscclVBsG8MsVYpV/2uQc//vhl287oFXD4+6ucZV8cZtmPqyMtm/cdLDp5ExT7NP4
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1216.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(52116014)(1800799024)(56012099006)(18002099003)(22082099003)(10067099003)(261026135527099003)(261026140227099003)(261026121527099003)(261026130827099003)(261028144727099003)(261021133027099003)(261021121427099003)(261021135927099003)(261021130227099003)(261021123027099003)(261009223027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261022115727099003)(261102123227099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HaAQsEcoDf25W+x/saCZKPaI1jOdv9SyuPz2G90lYM0rkFnvRWn7AUbeZiJ9?=
 =?us-ascii?Q?hkpJrYkCHAOsug/yhmk40W2Phcu3IfdtNeBAw6blYtyNQhqRcKkNCV35VSMM?=
 =?us-ascii?Q?3+EQOz0wWKNlm+J7SvT7hGSIddcR49DAuMADjmOIigOyqB/szhn86sy9+Ihd?=
 =?us-ascii?Q?gPwgzzafCzsXM93yNqxeNZ+v/TcvgsJdAjz9sZLkQ/dNAYIPlxdgtGSYbpFg?=
 =?us-ascii?Q?HNSE51O/vfKVRUAwZ1Iy08nslnQltddpdZRDOGEngFw3HET3qpPRjtIqYmNQ?=
 =?us-ascii?Q?fZFG0bGihdAryemcMzgliZIWpdoS0/jkzX6BR89MvbnGVvXEtlmizylP9H1s?=
 =?us-ascii?Q?TnLXJM1nXZHp7Rm48ZP7XyLIb2rmNX1zS4FrbtRpp3ZDwzMA/l0EPL8RSw+a?=
 =?us-ascii?Q?iPIFeXUdaSFkExpgj2eaxOQjLVE3WWTaQbYiD/p+I/WgEcms682N4xLcqyOb?=
 =?us-ascii?Q?HHeQPycgEJDjkBy/NDkBZvLYj89i7GUEX/0i4lfS51O2DpqepyUrNc5WhGH2?=
 =?us-ascii?Q?xNOW1JHCyoCx6Z9G+mKCvPD1YoTHtqiYl0XHHSMOzP9Zpyqx4sbhc3JgWLNd?=
 =?us-ascii?Q?sqng0XAz76yqm+r9Ig0jc7pZ5tevhreEA7MRHZvnOablceCJq2AL4vwJHw9Z?=
 =?us-ascii?Q?rTHpwy0Fytv2yYeMCYlEihUOCvW1LQd/I96Vkdf8nEHQXCDhBpSg9Bi4ublF?=
 =?us-ascii?Q?AFspQB9He4D8nFl2siOvMiHil3qgdw5G6ABmw9rZ8HAXVgyGDVr0YZFgwyn7?=
 =?us-ascii?Q?FQRXl+Fag19bouhjadj8UZzEHO0kkNaY3cLFQ2una2BsdkGAq91EBvBJLIy3?=
 =?us-ascii?Q?hQW/i1MFrQ9T0E9WUNfPpog3oiTC+oQLG5kR1+nV8f/w+LGnXmuNlPeRe+ca?=
 =?us-ascii?Q?wK5gyujCsiBRo9BQPhCakucxBsOI9J+PvDjR9jsitkog7hC01vBwkrCM+tR2?=
 =?us-ascii?Q?0AiJd6RSxjWWTx8ubB3TdpFLwP9z46oNZMZMLYqunZ7dQORhly9q8/QTzURZ?=
 =?us-ascii?Q?ZSmnyDL+L1zCIzIPMi0/5a5t5yun//CiU0+V2mLFxXK9Mp8Rjd3DSexrTdHb?=
 =?us-ascii?Q?MrQzmW9m7pGGIaM60aLHeZcdcEsKFWa8N+wL3nm+UL0clIM1V75Hqi7fZJQU?=
 =?us-ascii?Q?nePisr9QMoS814ZX+AM52KI3D5uQI5hPlQaWX2S9P+Xw8jeHB1JvYNsmpdMD?=
 =?us-ascii?Q?3PRyVHfEQV0iGmO5dXZRsTrE/7qZWobaIhca1x2jEOoYAFkb8GKl1zt54a0w?=
 =?us-ascii?Q?lv+asrSPz4C1RFODsQbS6nte3RC5Ja3zZIdcEy27z4oDWY/8z9F68x3EpuOU?=
 =?us-ascii?Q?OyELhr9mrIqwJUIy4u3auv7iKpfCU3iTFzaR4zyRudnaoc6unk+w7mBxgZzx?=
 =?us-ascii?Q?HyDo6pf7vPZq6DkHnTXTXhOmjTStQertoY1R2gmHLd/Gw0e8rRcuGEGjiJAE?=
 =?us-ascii?Q?aGm6fdDwPdnNp+YjZE3xDTmO+R/RRwWcm0bXg6yrlBJPQW/GspP1qeu3/olu?=
 =?us-ascii?Q?2/J9ZA52f7s7AmYYlkOET30kH3LkxTlaUzMOxvoxdZQkjo3T7ktqdzZ1vPQ3?=
 =?us-ascii?Q?9S0rLqfaulBEZ8+eo0l3W7CVzxRPPSRkzDmu3Rqw0Jln36Ln+iOOB1DgnZgA?=
 =?us-ascii?Q?tpurUCg+GC4H6Kmxo68Xaa/CduzI2ott8spklFWrPe146adj7/tyGtGx30kz?=
 =?us-ascii?Q?LTusGat1N7QXJ7T2HuPyk97kDUwaoUVj666qvP7oMcyE7EqZ5T8qkqDjTjRG?=
 =?us-ascii?Q?OFt04nyz3pclZsWqW3TZrwy2bBrE2D3c7gTA6ovbIhnQSFhQ7RUr?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c441a65-af6b-4ffc-ec5f-08df567578c2
X-MS-Exchange-CrossTenant-AuthSource: NT0PR01MB1216.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:24:24.7982
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1sFZ2fdp1PzlDN0svK2+3R2G6bD75sOyj7k+ZFo5W81BsY+1C/D5oUA3247Evt/e7hyfLA5eZRhndvhTlDJPnUfwkm31a8VkCOaJBHt1yA4Gxcvrkw5trUcvkhLu5eqL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB1328

Add support for JHB100 System-2 clock generator (SYS2CRG).

Signed-off-by: Changhuang Liang <changhuang.liang@starfivetech.com>
---
 drivers/clk/starfive/Kconfig                  |  10 ++
 drivers/clk/starfive/Makefile                 |   1 +
 .../clk/starfive/clk-starfive-jhb100-sys2.c   | 113 ++++++++++++++++++
 3 files changed, 124 insertions(+)
 create mode 100644 drivers/clk/starfive/clk-starfive-jhb100-sys2.c

diff --git a/drivers/clk/starfive/Kconfig b/drivers/clk/starfive/Kconfig
index 324a04f0880b..80be7dff387a 100644
--- a/drivers/clk/starfive/Kconfig
+++ b/drivers/clk/starfive/Kconfig
@@ -92,3 +92,13 @@ config CLK_STARFIVE_JHB100_SYS1
 	help
 	  Say yes here to support the system-1 clock controller on the
 	  StarFive JHB100 SoC.
+
+config CLK_STARFIVE_JHB100_SYS2
+	bool "StarFive JHB100 system-2 clock support"
+	depends on ARCH_STARFIVE || COMPILE_TEST
+	select CLK_STARFIVE_JH71X0
+	imply RESET_STARFIVE_JHB100
+	default ARCH_STARFIVE
+	help
+	  Say yes here to support the system-2 clock controller on the
+	  StarFive JHB100 SoC.
diff --git a/drivers/clk/starfive/Makefile b/drivers/clk/starfive/Makefile
index 0061550e0f7e..29cdef20575e 100644
--- a/drivers/clk/starfive/Makefile
+++ b/drivers/clk/starfive/Makefile
@@ -13,3 +13,4 @@ obj-$(CONFIG_CLK_STARFIVE_JH7110_VOUT)	+= clk-starfive-jh7110-vout.o
 
 obj-$(CONFIG_CLK_STARFIVE_JHB100_SYS0)		+= clk-starfive-jhb100-sys0.o
 obj-$(CONFIG_CLK_STARFIVE_JHB100_SYS1)		+= clk-starfive-jhb100-sys1.o
+obj-$(CONFIG_CLK_STARFIVE_JHB100_SYS2)		+= clk-starfive-jhb100-sys2.o
diff --git a/drivers/clk/starfive/clk-starfive-jhb100-sys2.c b/drivers/clk/starfive/clk-starfive-jhb100-sys2.c
new file mode 100644
index 000000000000..98c09e925ed4
--- /dev/null
+++ b/drivers/clk/starfive/clk-starfive-jhb100-sys2.c
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * StarFive JHB100 System-2 Clock Driver
+ *
+ * Copyright (C) 2024 StarFive Technology Co., Ltd.
+ *
+ * Author: Changhuang Liang <changhuang.liang@starfivetech.com>
+ *
+ */
+
+#include <dt-bindings/clock/starfive,jhb100-crg.h>
+#include <linux/init.h>
+#include <linux/platform_device.h>
+
+#include "clk-starfive-jh71x0.h"
+
+/* external clocks */
+#define JHB100_SYS2CLK_OSC			JH71X0_EXT_PARENT("osc")
+#define JHB100_SYS2CLK_PLL1			JH71X0_EXT_PARENT("pll1")
+#define JHB100_SYS2CLK_GPU0_NCNOC_INIT		JH71X0_EXT_PARENT("gpu0_ncnoc_init")
+#define JHB100_SYS2CLK_GPU1_NCNOC_INIT		JH71X0_EXT_PARENT("gpu1_ncnoc_init")
+
+static const struct jh71x0_crg_clk_data jhb100_sys2crg_clk_data[] = {
+	/* jtag mst */
+	JH71X0__DIV(JHB100_SYS2CLK_JTAGM0_HCLK, "jtagm0_hclk", 6,
+		    JHB100_SYS2CLK_PLL1),
+	JH71X0__DIV(JHB100_SYS2CLK_JTAGM1_HCLK, "jtagm1_hclk", 6,
+		    JHB100_SYS2CLK_PLL1),
+	JH71X0__DIV(JHB100_SYS2CLK_JTAGM0_ATPG, "jtagm0_atpg", 12,
+		    JHB100_SYS2CLK_PLL1),
+	JH71X0__DIV(JHB100_SYS2CLK_JTAGM1_ATPG, "jtagm1_atpg", 12,
+		    JHB100_SYS2CLK_PLL1),
+	JH71X0__DIV(JHB100_SYS2CLK_JTAGM0_ATPG_TCLOCK, "jtagm0_atpg_tclock", 2,
+		    JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM0_ATPG)),
+	JH71X0__DIV(JHB100_SYS2CLK_JTAGM1_ATPG_TCLOCK, "jtagm1_atpg_tclock", 2,
+		    JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM1_ATPG)),
+	JH71X0_GATE(JHB100_SYS2CLK_JTAG0_MST_WRAP_HCLK, "jtag0_mst_wrap_hclk",
+		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM0_HCLK)),
+	JH71X0_GATE(JHB100_SYS2CLK_JTAG0_MST_WRAP_CLK_JTAG, "jtag0_mst_wrap_clk_jtag",
+		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM0_HCLK)),
+	JH71X0_GATE(JHB100_SYS2CLK_JTAG0_MST_WRAP_APB_PCLK, "jtag0_mst_wrap_apb_pclk",
+		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM0_ATPG)),
+	JH71X0_GATE(JHB100_SYS2CLK_JTAG0_MST_WRAP_ATPG_TCLOCK, "jtag0_mst_wrap_atpg_tclock",
+		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM0_ATPG)),
+	JH71X0_GATE(JHB100_SYS2CLK_JTAG1_MST_WRAP_HCLK, "jtag1_mst_wrap_hclk",
+		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM1_HCLK)),
+	JH71X0_GATE(JHB100_SYS2CLK_JTAG1_MST_WRAP_CLK_JTAG, "jtag1_mst_wrap_clk_jtag",
+		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM1_HCLK)),
+	JH71X0_GATE(JHB100_SYS2CLK_JTAG1_MST_WRAP_APB_PCLK, "jtag1_mst_wrap_apb_pclk",
+		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM1_ATPG)),
+	JH71X0_GATE(JHB100_SYS2CLK_JTAG1_MST_WRAP_ATPG_TCLOCK, "jtag1_mst_wrap_atpg_tclock",
+		    0, JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM1_ATPG)),
+	/* hostusbcmn */
+	JH71X0__DIV(JHB100_SYS2CLK_HOSTUSB_NCNOC_TARG, "hostusb_ncnoc_targ", 12,
+		    JHB100_SYS2CLK_PLL1),
+	JH71X0__DIV(JHB100_SYS2CLK_HOSTUSBCMN_CFG_500, "hostusbcmn_cfg_500", 4,
+		    JHB100_SYS2CLK_PLL1),
+	/* bmcperiph1 */
+	JH71X0__DIV(JHB100_SYS2CLK_BMCPER1_NCNOC_TARG, "bmcper1_ncnoc_targ", 6,
+		    JHB100_SYS2CLK_PLL1),
+	JH71X0__DIV(JHB100_SYS2CLK_BMCPER1_CFG_250, "bmcper1_cfg_250", 5,
+		    JHB100_SYS2CLK_PLL1),
+	JH71X0__DIV(JHB100_SYS2CLK_BMCPER1_CFG_143_DFT, "bmcper1_cfg_143_dft", 8,
+		    JHB100_SYS2CLK_PLL1),
+	JH71X0_GATE(JHB100_SYS2CLK_BMCPER1_CFG_143, "bmcper1_cfg_143", 0,
+		    JH71X0_INT_PARENT(JHB100_SYS2CLK_BMCPER1_CFG_143_DFT)),
+	/* bmcperiph0 */
+	JH71X0__DIV(JHB100_SYS2CLK_BMCPER0_NCNOC_TARG, "bmcper0_ncnoc_targ", 6,
+		    JHB100_SYS2CLK_PLL1),
+	/* gpu0 */
+	JH71X0__DIV(JHB100_SYS2CLK_GPU0_NCNOC_TARG, "gpu0_ncnoc_targ", 12,
+		    JHB100_SYS2CLK_PLL1),
+	JH71X0_GATE(JHB100_SYS2CLK_GPU0_BUS_CLK, "gpu0_bus_clk", 0, JHB100_SYS2CLK_GPU0_NCNOC_INIT),
+	JH71X0_GATE(JHB100_SYS2CLK_GPU0_APB_CLK, "gpu0_apb_clk", 0,
+		    JH71X0_INT_PARENT(JHB100_SYS2CLK_GPU0_NCNOC_TARG)),
+	JH71X0_GATE(JHB100_SYS2CLK_GPU0_OSC_CLK, "gpu0_osc_clk", 0, JHB100_SYS2CLK_OSC),
+	/* gpu1 */
+	JH71X0__DIV(JHB100_SYS2CLK_GPU1_NCNOC_TARG, "gpu1_ncnoc_targ", 12,
+		    JHB100_SYS2CLK_PLL1),
+	JH71X0_GATE(JHB100_SYS2CLK_GPU1_BUS_CLK, "gpu1_bus_clk", 0, JHB100_SYS2CLK_GPU1_NCNOC_INIT),
+	JH71X0_GATE(JHB100_SYS2CLK_GPU1_APB_CLK, "gpu1_apb_clk", 0,
+		    JH71X0_INT_PARENT(JHB100_SYS2CLK_GPU1_NCNOC_TARG)),
+	JH71X0_GATE(JHB100_SYS2CLK_GPU1_OSC_CLK, "gpu1_osc_clk", 0, JHB100_SYS2CLK_OSC),
+	/* main icg */
+	JH71X0_GATE(JHB100_SYS2CLK_MAIN_ICG_EN_JTAG0, "main_icg_en_jtag0", 0,
+		    JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM0_HCLK)),
+	JH71X0_GATE(JHB100_SYS2CLK_MAIN_ICG_EN_JTAG1, "main_icg_en_jtag1", 0,
+		    JH71X0_INT_PARENT(JHB100_SYS2CLK_JTAGM1_HCLK)),
+};
+
+static const struct jh71x0_crg_domain_info jhb100_sys2crg_info = {
+	.clk_data	= jhb100_sys2crg_clk_data,
+	.num_clk	= ARRAY_SIZE(jhb100_sys2crg_clk_data),
+	.rst_name	= "jhb100-r-sys2",
+};
+
+static const struct of_device_id jhb100_sys2crg_match[] = {
+	{
+		.compatible = "starfive,jhb100-sys2crg",
+		.data = &jhb100_sys2crg_info,
+	},
+	{ /* sentinel */ }
+};
+
+static struct platform_driver jhb100_sys2crg_driver = {
+	.probe = jh71x0_crg_probe,
+	.driver = {
+		.name = "clk-starfive-jhb100-sys2",
+		.of_match_table = jhb100_sys2crg_match,
+		.suppress_bind_attrs = true,
+	},
+};
+builtin_platform_driver(jhb100_sys2crg_driver);
-- 
2.25.1


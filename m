Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796226906;
	b=MGO3JCE65ERoMVGCiP8NNnw3QHIA2oGvSV/zVVVs2pqMlRAVgiDmyLfDS68D9Jh5F8Cm
	 z1G/eB4m8/ZmqhRh3sKSkRTbirfj4GQW8rZGh0kJsuQVwxLZCTlHesMSMll8R5tj55ed8
	 qSUzbd5Rc8xgAq3sDdc5WnNFwixNEI832EEMm0KwKFN+aLanRlif7+dkMEX2SF8F0mUD0
	 sG0lYpiD+Gu5tmeih4JEtnWomhbg98fb1spaNYtRXyPwhiHq3eKO9RP+KqGn74Nwbz1hW
	 4RAobssMTb2wVgVwipoKNTIZsYrzvZt+AxUj4xLoomO5avE3fdg31jqeurg0J3N27fA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226906;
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
	bh=cx4DFVon5v1wL8qeJKRAwklxvPsQc3JenDWuO0Fh/BE=;
	b=XbR3dzq+0/dLmBxvXKrj3FHLvxzXtkcwFgAKeCzlo7wRfqkH+6IfYEJYhVIfyWfK9O9g
	 62OKIQ+qSA9IDps5/vwDTxlOhoZG8F6Yu95Ubob9lvURBNbcm+Gm1ADzzapycuw1ShiQh
	 RvGnI10VJLPY/lzUAkkclxPYPakDnPjR0iDgBxbmG5/8u7giPSSK/ICrOneCAMq2t4tUK
	 TE+0CopWNqtL5w0Op/NulP3BKfQM7TOB2JoGBUf/lTeKV5QDVh06Jjh7jcrFGbenFxJWb
	 p7BDxzkWRg1Rc5VmlB4xlvsOeHti2d2nZOKDRI8Sse50Wa6CILjARCFOTq0Edp+92EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=c9+cHDDS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.65
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011065.outbound.protection.outlook.com [52.101.70.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4CE606A323;
	Wed,  2 Dec 2026 15:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA4CE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=c9+cHDDS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dzep65vAZVtVgAeDrL5Nj7XVla9tvngRhsGp389yyBegOv+azf5/Ti9WyEMafMFHfNsod6f2h/uOga+wHfB5oZR9eysm6y6V78o5UjtGL4ZJHcwDNiNxMXZTfHa7lv3YiUsZnJkrh2jz3dIN9gRRhSwV73ZbPwolbJjfIU9LzLYFa6gHwGvn7/B4rv/OiUhir+TzwDRnIpxkCtOsjQGA2RVZFgK+LlIzkSoDhJaqBVB59amAK3c+CXKJyJ9kZxqlUG0uXD0uW7PuWQ5qPhTE5JyXWeosQhNnGfnokDq9YlxUayD7jREHXb5NIjffwXvHRx0IKCSdUVexsL7gVoxFdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cx4DFVon5v1wL8qeJKRAwklxvPsQc3JenDWuO0Fh/BE=;
 b=SR9p/Rxhn1jTg60YIbT5Xhq9QN9ncxQSLb1VUrhDl4jcUNy1zhszqN5fcTIxKTUqmznkTapRF5+l9To5ba3gBWJ/wLJgg1SjnHzFLv0X+s4PREboPauC1GaPUJaiAPFRINVtAUIgKRqVpgGDaCGUqmrN3/5Wdd8pIO0Q0U7na1JDci9aPIsr5zYa0B/7GolboI36tWtXAzQpM8AzpM6GnCcV43bDsYmLIZI6wApWT5q60jd/7KflNX8DYAlsIl1WcvKkZ5xCYlE1xVSumxpHKpG85ieAulbGfDwtzYwFj3P81ILGzy3NGifY2GSGYCt6i4QMYloWIAnohTekNd3qSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cx4DFVon5v1wL8qeJKRAwklxvPsQc3JenDWuO0Fh/BE=;
 b=c9+cHDDSZx7UIqL/EboVls0eJ3/mEoZn80sV5hsFD4ZLp3+MvY1vx1Z7g2NIpp4FLU/nSkmN2wWmUHdeAmNmHr2EZs+KbKroyE9okIXaKCFklTlvlOs7sElryc27vibRset6T7gcrAJN5qo3D1n+9ofVA0PVgkyyRUF0fCqMi5CAHR30bp/ZI8v6OOYZKUREhcwPGZ+YM7wYhmLmmPwbA1vQ2zy+vxjx1s+ag1Xk4xIuinmO07Jt09P4CGlRy0tqoY5LohK6G/KFYnnU9FdS0ooqm9xHflj1WccPIW5UsC5r5U7Z3iYovuFV1RfaQXyoHof9Ir7a0OsMoKwJid2XOw==
Received: from AS9PR05CA0307.eurprd05.prod.outlook.com (2603:10a6:20b:491::31)
 by AM7PR10MB3733.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:10c::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Wed, 2 Dec 2026
 15:55:02 +0000
Received: from DB3PEPF00008859.eurprd02.prod.outlook.com
 (2603:10a6:20b:491:cafe::12) by AS9PR05CA0307.outlook.office365.com
 (2603:10a6:20b:491::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 15:55:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB3PEPF00008859.mail.protection.outlook.com (10.167.242.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:55:01 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 16:55:49 +0100
Received: from localhost (10.252.9.7) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 16:54:42 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Subject: [PATCH v2 0/2] clk: stm32mp13: remove LSE from the RNG1 kernel
 clock sources
Date: Wed, 2 Dec 2026 16:54:23 +0100
Message-ID: <20261202-ups_mp13_clk_rng-v2-0-269dd27234c4@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAC8/EGsC/2WNQQ6CMBBFr0JmbUmnxIKuuIchxNYpNAolHSQaw
 t2tuHT5XvLfX4EpemI4ZytEWjz7MCZQhwxsfx07Ev6WGJRUGiVq8Zy4HSYsWvu4t3HshCON2hR
 lZYyFNJsiOf/ak5cmce95DvG9Pyz4tb8YqvI/tqCQotKGXGXl0dKpdoE55zm3YYBm27YPFZcsC
 rIAAAA=
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>
CC: <linux-clk@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226881; l=2142;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=CSEag2T5tFUl7ACk/kvgHYCeKxb1n6o2q1wZTgB4I1E=;
 b=edut8jdUZrNGpeMMbQyvFLuKtqrlaByarr4KjmjW+AqFKqLCpUuZKsj//aYsla2XuXimMfrMM
 JhlEc6LNR6EDfsStkn3yz1LFRUTVNu/QRruUIdg1sumeQYIyA87vvtA
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB3PEPF00008859:EE_|AM7PR10MB3733:EE_
X-MS-Office365-Filtering-Correlation-Id: afa6be0d-25a3-4620-983a-08df508c9fe2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|82310400026|36860700016|23010399003|11063799006|6133799003|261009223027099003|18002099003|3023799007|13003099007|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	bq/HUv26G4SbVH5BYYlhc14Y3e0ppxDXPHm4oRK43AAmXSuai+7XrmzYkYPjBvtA3R1+xcc+XUcTJWbIMV2n0rRC8g5sX++wehFJinmXqDk1pHOcvuqd0y0PyQ6/gjiWqVqfwrRPru0cd9ZqGoKFFgMmsfe155sO9Us21ul9PKUCmRtXsYrNwm9LNjC8wvXfAsdej2wJvCgIYT7FPPgKoPUNJD1O0GpT9QLkBadmgMDBRLklaJlKJPm+VM45x8idSSU2WNTJebkULXDScMRMxGL/FwdDnkblFYmPvrjW/3spb9VC+hg5AJn898BoC637xk2MgzeVm5Ri6fyNEVDSioUPAhQ51N/OJzVE24DfbPTA39QJqmix5aYPSXqkmse+vX383ZC40pGQmrmGxQw4tG4ee3Mpzzr0RPHPmIHacnU3lk+NBg+x+mq7uS/cADkPkUcazTzcEoe1GzdGgghPlmZrubPOtgItIwtpJpAf51LiPWQA+G4aivU4QWOBhgMPFnQm4nLeudgSQL5HcQ8liGC8CcsCKSnvZ2ZOoqPncoCwV1JN+LPvUnZ2BNXHwpHUeWDqeWGgWtQ9GLwd/UEyWCrkvEw+eshVcqcBmkBai+0WSemt4qbs15TijFeo1radYbxX9trJ7KYeBqV8s5lGN+M2M649voqp903wMc7i3C8=
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(82310400026)(36860700016)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(3023799007)(13003099007)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WZDAhrec7cLanTcQ7AxMWoV3dl3JFDCvX5B539WY6iEprt8TeIJzCn8R5HYolero5IGqBhFSuT1TpPgLu0Cfobyade9SOPrEYgVGRDnvdHzq80DTdNRTVhqezBY80SrazLEK8HnQ29eVNBcl+6QxsVwxgA3vxkb2T0b6nbVrYkOlaUhKpKTbZyNRpkJGBFGaj8x2mBKwhrZ9WJ5QIBTqYMYwapBNunnQ9eWMp8zxpJhFYsfW12ln8C1krnHRFxaAnppPOUMw0FpyrMyygYz8WaRGW/+m9qpgdzg/TwrFoO25CKF8YAJIwl/2vRKrXlKwVjjj47ujBKgqiCYgeGeCSHMqdzwumhda08Uh3HLZpVjCdb2YriQJSzlcfx2yMXTGGhR02DqTAb7/yK+AUGzxO09wI56TkhJ5XZset8f87i00ZLsx4Dx8O5U+CgZO4Z4L
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:55:01.6889
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: afa6be0d-25a3-4620-983a-08df508c9fe2
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF00008859.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3733

On STM32MP13 silicon cut 1.1, the value 0b10 of the RNG1SRC field of
RCC_RNG1CKSELR is reserved: LSE can no longer be selected as the RNG1
kernel clock source.

The clock framework assumes that the parent index is the value of the
mux selector field, so the LSE entry can't simply be dropped from the
parent list: ck_lsi, which is encoded as 0b11, would then end up at
index 2 and the driver would write the reserved value 0b10 to select it.

This series therefore:
 - makes use of the (so far unused) "table" member of struct
   stm32_mux_cfg to translate between the parent index and the value of
   the selector field, as the generic clk-mux does. Muxes without a
   table are not affected;
 - removes ck_lse from the parents of rng1_k and describes the remaining
   ones (ck_csi, pll4_r, ck_lsi) with a table { 0, 1, 3 }.

If the hardware reports a value that is not in the table (e.g. LSE left
selected by an earlier boot stage), the clock is reported as an orphan
instead of being given a wrong parent.

rng1_k is not registered when RNG1 is secured (RNG1SECF set), for
instance when OP-TEE owns the RNG, so the series only matters for
configurations where Linux owns RNG1.

No in-tree device tree selects LSE as the parent of RNG1_K.

---
Changes in v2:
- Use clk_mux_val_to_index() and clk_mux_index_to_val() to translate
  between the parent index and the register value (Brian)
- Drop the num_table field and its -EINVAL check in set_parent (Brian)
- Link to v1: https://lore.kernel.org/r/20261127-ups_mp13_clk_rng-v1-0-86bef8c05ce9@foss.st.com

---
Gabriel Fernandez (2):
      clk: stm32: add support for a parent table in the muxes
      clk: stm32mp13: remove LSE from the RNG1 clock sources

 drivers/clk/stm32/clk-stm32-core.c | 11 ++++++-----
 drivers/clk/stm32/clk-stm32-core.h |  2 +-
 drivers/clk/stm32/clk-stm32mp13.c  | 17 ++++++++++++-----
 3 files changed, 19 insertions(+), 11 deletions(-)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261016-ups_mp13_clk_rng-fe616b378bbc

Best regards,
-- 
Gabriel Fernandez <gabriel.fernandez@foss.st.com>


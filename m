Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796226909;
	b=QhHLUBUf7RRyZLLvKPqsCYylqe2JWldARbjD/rke4LHbcjPC7qmXfweiw9n7txwGkcEA
	 HRayZc70qol9sIFIdUTdZdonYRJVAVfYF4bgsebdlU9KfeP7gfGugA0Le6guJJ6BPYX3i
	 6rSTGq520BOldNBo0DdgpyVKiBHWTj2PhiAiOO3t7riQb2mMHRJfXPOKDMZlxkm69ZuMt
	 7WGZ44g99QYywXZ+52suUyLusGh+aW8Z489njWEyf4afFxZ/fdWpKQVoMha6KPY4fI8J1
	 Ai/R8rHsCrCCM3lhLXfBPWJeowBaoc3UydCyJcVzQRIopYNBVYtpRZfqLGkCa7RAb8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226909;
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
	bh=huOI54AzGpLJ7v2tef53+MqrTNI2McL3OUofmO4l6IY=;
	b=pm9YSysQY4VxGR/XS0y+hjUxCy5E7aS9vDIeIji3xOAqJGlolhuMhrFj3hVfto+bKqkS
	 uz/dIgdqo4QG7rODDxboXALCyVLfXk6ss7cSHfnMTGDoBCcpRkTI+D8Flvg1w4rvmJ+F4
	 nZs8NpZ24r28JxOUW1ORL6UyVB+Ed8NYbNwLUpTxM/34R2bxnlQC8nuru42BGKdhwjL36
	 MtisQ2Ljvra1UvYv0VwFrgJ3gIOhe9ltEHUNhi3ZbhvljSCZstTswZAxKRzGr70cmhvRF
	 xjVUCuVOniFb/gzAhk4rRrOCUuQ6QAJF+wx+p/3c/Os+vKuL1K55lO1QyH2dTMmc3Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=XrnngUaY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.35
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011035.outbound.protection.outlook.com [52.101.65.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67982606A33E;
	Wed,  2 Dec 2026 15:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67982606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=XrnngUaY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S5q2vTlLi+bFdehJxQGlEjIlOmYUX5OaAtQFyHUs/ftbQYDo3TFdJyeBeKvdhYuVYf76y9RqFEg73M0CaOi/zlKq+7rLiBvfZYX+t1UUAP1XJYdFx6jlaCK/SlDqhmDgzXjUiE4kI3UrjHNk9SiIGGoPr33g4tJn0uq0b0x7lomoaMziR1eD5A4VYqx/mCsHJAyeH1nWkM4LVWWGjX8UxOa+fhrfEOSrTWA5JlZM5RvcFvk7bYXqx46Dv3jl9DOTEo2OQSkrLtgcaGOygO48+5ly2QGNRirs2rBFaaE58nXVSfD8C811r9VeidwylPYF5jrD6CKvuSmgmak0Z9kGfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=huOI54AzGpLJ7v2tef53+MqrTNI2McL3OUofmO4l6IY=;
 b=fs+Kf8axtKQkIqyb63jmhTp8/vpJUom4m9N5JvFsoxJC5KyArOG2BKiGKCRQ8b/bENZEXyyAVbKal0qzKJCdScNIB7rNprb1U8fYjQKDDduEIbrKJKd4tG5Seda6wZFEuTzvuDern0F4UMOb1p73hgWxN7bXYoPzvciOAYBctB53rUzW1RBB5pJfdtCHqDMyI+jjk90NdDnbxFuCZgPu4C7W94h1jNyLWbzUcAIZRvXRxQKH754HFAuPebqfWLK5N9drNhj+v3XDsNfK6sJ/y/8S8XF4+pvEalR3cGlY8ooa6TbikmkeXEgptiQsuNMpXyWr3XFf2jEDEm3Wb7x5og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=huOI54AzGpLJ7v2tef53+MqrTNI2McL3OUofmO4l6IY=;
 b=XrnngUaY5luLQu08tvHesgChMgOZS0eDyaDkqYMOJBiQOJEeu75Kz5TrV+x8jAFkfBTn7UIbndNqenC1gjL9nKXJt5XA6oaX8frJ5eV4tHDlAxu40rP3bnCVSRrCKiOPPCQxgNLCDuoBkdQ0YUqnmuzSOC4oZUussrK4z/Jze4yROD1Spxj6O+4LbHrv6g6FobURxso1/N0mmA7sgIAnZCZg8zlajYfwYaeLVY1RiETPo8QxVTDdKhoXGe8I623d0TChqewT+XpbxC6i7yOD3DQAzjUyJVkb5Q29Zk//573PRK7gU5BtvccHeKXdhngcOzj5VXx1xwzJl8eNJUEtPw==
Received: from AS9PR05CA0320.eurprd05.prod.outlook.com (2603:10a6:20b:491::27)
 by GV1PR10MB6395.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:87::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:55:02 +0000
Received: from DB3PEPF00008859.eurprd02.prod.outlook.com
 (2603:10a6:20b:491:cafe::d) by AS9PR05CA0320.outlook.office365.com
 (2603:10a6:20b:491::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 15:55:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB3PEPF00008859.mail.protection.outlook.com (10.167.242.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:55:02 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 16:55:50 +0100
Received: from localhost (10.252.9.7) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 16:54:43 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Wed, 2 Dec 2026 16:54:25 +0100
Subject: [PATCH v2 2/2] clk: stm32mp13: remove LSE from the RNG1 clock
 sources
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
Message-ID: <20261202-ups_mp13_clk_rng-v2-2-269dd27234c4@foss.st.com>
References: <20261202-ups_mp13_clk_rng-v2-0-269dd27234c4@foss.st.com>
In-Reply-To: <20261202-ups_mp13_clk_rng-v2-0-269dd27234c4@foss.st.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>
CC: <linux-clk@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226881; l=3065;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=bRv7RAQa22ylsjZ2hkTv7FaiVFVLJu9ywwN3KscrRq8=;
 b=GMcMr7SYmQAaf3wsJdxyBEqioP5VThKrGUy085rhv2gIdRdA4I2iGN9A5nc6rMz5wC149wVuB
 hky4UaZq/M0AOJT+kJRPMN88RUk1rJYnfY3q5YiRVrvaQ+G/zgL7NZ+
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB3PEPF00008859:EE_|GV1PR10MB6395:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b2a2738-a8c8-4e38-f45d-08df508ca041
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|10067099003|56012099006|261022105027099003|261022075727099003|261026140227099003|261021123027099003|261102123227099003|261021121427099003|261028144727099003|261009223027099003|22082099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	vs0RaQVBtdTLGp8jlOigzre9Bx58zbsUGSywdR1mC+tCe86K1csOwEM/dgiEukIpcHflqFfdsQt7SveEx8UzoDRRSr95TYiQ+2amo5y0VbbaHZxKTLzDKiq5zhardXCFA7Cfn6zk0pW4g/+dUSrXURjDajK0/ASEn13hIQqOXyqpe8SY+aXTFeJQpiJuP4sPnM/+Y2TxBE5SYkJhNIvVwt/oz0lGtPEOrJWbSYLQ0OYX+EZfeRWDxjDEdsxHP5DUwpRlxzQGX4e4gOU0G1Rqf4RcSGcErvVOr6ylcLj7BQun0Of48Hukyz35HKjaUNSTd3PJ1xpzmDhCY+BvpO2ntHOo/gpSJDzxoiFaRJo9E4z66cDfsVyBiGpQwHDL++aBOxtF7kaCTiWpKF8Ix3lZPTCe8n/T6OfgjwXBrYN8Dz/6xHq/Y3qC1H7Wu9gK8WssvEoubU3eOEbj74k5y4KQshn2/GWjsD/YCtE3FtfJDHzJlyVqzfJxAXDZyzNtV+wn/A1QKuuPPUbFvc3YEvdyUgK5hLpTamXk9OWb4Ulgy26TKA5dm8Lgpi6BdzK88xhasrwa656SHT7i67194tNTQ1pqXa0kCMEf6CVbwWyRJsiZ1XR+SrLHAeWBtsHS3WdEZwqw4KghlNmefRpXNcTwFMgho8zOt9TewfG9EQhP1YApWiE+ec14e5k7XGps2BnnZSqa6MPf7ot2x3xFdGsx+Q==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261026140227099003)(261021123027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Cx65ddH1UKQpQfz0PHjYaBsLnAd2JJXwLgvMTsoZDr3tcLFD6yFvN7UnxSmRGc3wzvQQVCC7A3tFHbDU0xefVuYC5iwY7BfOOx9+jGY1OajYE3gz7eMg/BZHxNyBE+LhyPyo7wlH9DEeBHaFV4y0YJuOE71faFyiFfb82G17i6EKH7bxIy7II2P9tn3zKjmPXKir7gRhSv5JEDwZ0zglODIoAdfvcdFnDcgbeLqv4l4D2Oyn/f358Qb3FW8RfCXH8NuSwky1rXMa0lYTtzN6Y1JlQ+vBn3jnyO/QsGOm9jEQJ0J2NvUWa4wvleXfYQwQKnADOlUopROdRRvmP2H3EB/7NWJ2onnbgAiJHaJNFTKPSpKI50OgD6RtxLCu9ZLlNqC/GkZseAQHOCgTjsKtNje+tRBp+FtSZI7qZFk+bxvMsunlOdnKXnYGxdrF/2k9
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:55:02.3049
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b2a2738-a8c8-4e38-f45d-08df508ca041
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF00008859.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB6395

On STM32MP13 silicon cut 1.1, the value 0b10 of the RNG1SRC field of
RCC_RNG1CKSELR is reserved: LSE can no longer be selected as the RNG1
kernel clock source.

Simply dropping ck_lse from the parents of rng1_k is not enough: the
parent index would no longer match the register value, and ck_lsi,
encoded as 0b11, would be at index 2, so selecting it would write the
reserved value 0b10. Remove ck_lse and describe the remaining parents
(ck_csi, pll4_r and ck_lsi) with a mux table { 0, 1, 3 }, so that the
reserved value is never written to the register.

If the register holds a value that is not in the table, for instance if
LSE was left selected by an earlier boot stage, rng1_k is reported as an
orphan instead of being given a wrong parent.

rng1_k is not registered when RNG1 is secured (RNG1SECF set), so this
only concerns configurations where Linux owns RNG1.

Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
---
 drivers/clk/stm32/clk-stm32mp13.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/stm32/clk-stm32mp13.c b/drivers/clk/stm32/clk-stm32mp13.c
index 90c4bfe1b2c4..45ebb8a1bfa8 100644
--- a/drivers/clk/stm32/clk-stm32mp13.c
+++ b/drivers/clk/stm32/clk-stm32mp13.c
@@ -352,20 +352,27 @@ enum enum_mux_cfg {
 	MUX_NB
 };
 
-#define _CFG_MUX(_id, _offset, _shift, _witdh, _ready, _flags)\
+#define _CFG_MUX(_id, _offset, _shift, _witdh, _ready, _table, _flags)\
 	[_id] = {\
 		.offset		= (_offset),\
 		.shift		= (_shift),\
 		.width		= (_witdh),\
 		.ready		= (_ready),\
+		.table		= (_table),\
 		.flags		= (_flags),\
 	}
 
 #define CFG_MUX(_id, _offset, _shift, _witdh)\
-	_CFG_MUX(_id, _offset, _shift, _witdh, MUX_NO_RDY, 0)
+	_CFG_MUX(_id, _offset, _shift, _witdh, MUX_NO_RDY, NULL, 0)
+
+#define CFG_MUX_TABLE(_id, _offset, _shift, _witdh, _table)\
+	_CFG_MUX(_id, _offset, _shift, _witdh, MUX_NO_RDY, _table, 0)
 
 #define CFG_MUX_SAFE(_id, _offset, _shift, _witdh)\
-	_CFG_MUX(_id, _offset, _shift, _witdh, MUX_NO_RDY, MUX_SAFE)
+	_CFG_MUX(_id, _offset, _shift, _witdh, MUX_NO_RDY, NULL, MUX_SAFE)
+
+/* RCC_RNG1CKSELR value 0b10 is reserved */
+static const u32 rng1_mux_table[] = { 0, 1, 3 };
 
 static const struct stm32_mux_cfg stm32mp13_muxes[] = {
 	CFG_MUX(MUX_I2C12,	RCC_I2C12CKSELR,	0, 3),
@@ -387,7 +394,7 @@ static const struct stm32_mux_cfg stm32mp13_muxes[] = {
 	CFG_MUX(MUX_LPTIM3,	RCC_LPTIM23CKSELR,	3, 3),
 	CFG_MUX(MUX_MCO1,	RCC_MCO1CFGR,		0, 3),
 	CFG_MUX(MUX_MCO2,	RCC_MCO2CFGR,		0, 3),
-	CFG_MUX(MUX_RNG1,	RCC_RNG1CKSELR,		0, 2),
+	CFG_MUX_TABLE(MUX_RNG1,	RCC_RNG1CKSELR,		0, 2, rng1_mux_table),
 	CFG_MUX(MUX_SAES,	RCC_SAESCKSELR,		0, 2),
 	CFG_MUX(MUX_SAI1,	RCC_SAI1CKSELR,		0, 3),
 	CFG_MUX(MUX_SAI2,	RCC_SAI2CKSELR,		0, 3),
@@ -586,7 +593,7 @@ static const char * const qspi_src[] = {
 };
 
 static const char * const rng1_src[] = {
-	"ck_csi", "pll4_r", "ck_lse", "ck_lsi"
+	"ck_csi", "pll4_r", "ck_lsi"
 };
 
 static const char * const saes_src[] = {

-- 
2.43.0


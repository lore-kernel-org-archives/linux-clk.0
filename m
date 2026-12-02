Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796226905;
	b=h3NLRustG5paUr6FBF6lumDaEweN4Yp/IbyoiO308NVaX5qZFPZWbE9OV292GAtA2ao0
	 eOcXT1syEzjp0qXQCXscETlWJHDuNO8rhJDerYlm1HTiabLz9v+8ziHaX232RVYVMYQqH
	 EUQSTwnMKW+iAeGiC/x4P+dWkJW/8Jxwg6+bImg64gyyCwpxOe1vK7k8f7S8T3L5bc0xw
	 4luDcL7DxE3IFbAbtSs8mwds462BOOTwsGJsXJjdNHjFcIkM2xUVkDkVyRP1WTcU8VJMl
	 +hkuxgRL/9giQhdnNjXHnE9Hc/S54R3Fu+zEuCHmji6Wo1age+tJqO6EKvdLH3SYC2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226905;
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
	bh=vX8O1z/wCsK0a/QkbFQbFW/W6xGdJHLpiEg+LyQ27h0=;
	b=xqBzck28XdG4iG9f8l37V0K/XTGWFkXBXvr3pFQPoXSVqN+OrmQTEMsPKRe53bbTpw1p
	 GMqrML7avq+upxs3TsZ5M22KUXa8Y/8xbRS83L19DbVqHTn48SnwOSVJM5QXrRWGNHXGu
	 TBJ1PaML1JTJcHTz9Ges2C86g7Zlx3Uvpj7ibgCOBR2ZAYy+Qm7j+it7lLIlJXgNAzto7
	 voPDkB8VFQDz8j4fJ5dtpRPc5k4u4QzASiJKLLaj57zXW/sDKzsmvkLuzSY4G1ofb3ByL
	 oqCvPaVB3J+mEOxeZYAYCIrvwbA443PRfUWUmI69gp8/Xt8fsEewjCy4Vom1SEDczPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ksbDO9ue;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.44
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011044.outbound.protection.outlook.com [52.101.65.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9759606A31A;
	Wed,  2 Dec 2026 15:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9759606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ksbDO9ue
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iP1PsNWDMqC6y2vjs9QVneOHzlhjuOHND8rSOjKUEhRxiRfc1aC9RwKP88OXfWtylgzZ8oaZa66TzvYgdbeVQahGzdbfK25EYO6JYcCqV5PXnQKtVdYeAXKbWrvepSHZCn5eeVRF0VfboVz7QYns/zf9ZtxeAWqzQeOSkg2PC+OMcmdZ6ajKvxbupvD7m5vgW/mn8NBZO8nbKgldevOgQKd4G457SU3ix15u1PH+IP62Q1NFingh7rJosD/af7O3xotgK+oGfEc8JYZgOHbqB+UR15bpVR2lCtLBJBziAvOFeb/EK3nxaDPf8CavNjV66rFT4vsBWWO/WhEWV1SpVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vX8O1z/wCsK0a/QkbFQbFW/W6xGdJHLpiEg+LyQ27h0=;
 b=YO6bTdne+LD3jL2gwCk+PwwKFKs22hwuPoZjHoJVhJ0SO6e1FkwbEem+GN+7x+cz/g2oju0BETSDkLH9jm59J91c+wr/T0WaX/+wKf1vUu4+SSI6wjU3oz5oaUqZVf4QxdhRt4Z0oUPyyon30BAsxQNO7Lx4uj5FBzRlE54ggNMEDfHOl7sZKZXOCj1US2URitXOImeVx5X59rOZNFpFzhqFzjpT3w9x+MDvu9WNdIIMGPPC9cKLrZpvGgiamgjF4kxX+hxSF6gws/En5oy62HysAi6rVcwlGz4dn2QTW5YOLX45Z1WHTF56K2ImFO1gG0FUTUa3CCYx1zNyDYfxnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vX8O1z/wCsK0a/QkbFQbFW/W6xGdJHLpiEg+LyQ27h0=;
 b=ksbDO9ueYy7sDQfj1PcG64jX4MO57n7RtEzV3+PYIvgXl6GcO0H+i88wtL0LSq9273B1ZJ2Lep6re/wl9UYlM/ntIDajxxRV9R4ERNS5T49ptQ7g8sLyddbMF/lmcdc6KHC2gDpyHU9x55EN7Sj1C4O899WrNnYvVuuuvw0g00/tLvGcvmUtIY7v6u/H+BmBsLCwrHlv92APBBUVGriDBW1wfg1C7dwydTord+4YoTFBna3N7hhP/vxVZUGWFT5KVjA47KCv6IMf+hqjswKf3+MGsnGMYYpYyK+SA2oOuOuyB/4FnpabErzMztbul0gg5e4sVN4p8/mEJmMSX38DrA==
Received: from AS9PR05CA0279.eurprd05.prod.outlook.com (2603:10a6:20b:492::11)
 by VI1PR10MB7877.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:1bc::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:54:57 +0000
Received: from CPH1EPF00000523.eurprd05.prod.outlook.com
 (2603:10a6:20b:492:cafe::61) by AS9PR05CA0279.outlook.office365.com
 (2603:10a6:20b:492::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 15:54:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF00000523.mail.protection.outlook.com (10.167.241.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:54:56 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 16:56:02 +0100
Received: from localhost (10.252.9.7) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 16:54:43 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Wed, 2 Dec 2026 16:54:24 +0100
Subject: [PATCH v2 1/2] clk: stm32: add support for a parent table in the
 muxes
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
Message-ID: <20261202-ups_mp13_clk_rng-v2-1-269dd27234c4@foss.st.com>
References: <20261202-ups_mp13_clk_rng-v2-0-269dd27234c4@foss.st.com>
In-Reply-To: <20261202-ups_mp13_clk_rng-v2-0-269dd27234c4@foss.st.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>
CC: <linux-clk@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226881; l=3148;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=sjsy0hbz2BlMItXTUHiuEVEtyDwFxUPydn45rxx9fVA=;
 b=2/vU2xUAmrjp6bzqgZmGN/4gOgaaeP6CoNSkv7Z+Rtp3Ct9P+XLimjSWlvvM5mVCX9YE2XCUi
 5VHu5ucnAYnDnMDBNCM8HDPZ2C1n04no9UHKTeMyT6A9VlyIrkeTehz
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000523:EE_|VI1PR10MB7877:EE_
X-MS-Office365-Filtering-Correlation-Id: 638d5cfa-d8e4-4e7d-aa9d-08df508c9d14
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|82310400026|23010399003|10067099003|11063799006|56012099006|261021121427099003|261026121527099003|261009223027099003|261102123227099003|261021123027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	X//Lefgm3cRp9ANkITQY73IdK2uRGuEH2aCbvGT36Fmq9ey81xlQrZkO2PTHVwxv/aZHqcsp3ydLleMlHQSi9e1jfzFuKqkbMtPjwEJ6GsBiVriV38myAm2Mnlu7oPMK8iulgDs0YptVmtFu6IolWSN/Kjxnrf9xjiG3QNjfsi7QXl7uBsm60G9Fh29dS3TX+fnf1fX6R2z7cOgUNJfMRC5SrYUdx29qmCUtDKOJXZs6fWwcUMre7jvFi8Ob5dSBvSVMg7lCXCkXfaBVkvm3iQIVtO8gQNjdTfHI5mYdrna5jDGC/jHKWYhq/jYrdw/0pS/LQSobQnRQxhMfHZq6Yrn7ifLlz8vyRZvVVCb+trEwRk2MIsECi7NLd7WBVkM8PbH7342kjpmRNIq3YjXrIe6gUK0RVf0vwDRzqbRT0Z0I9AoxywTkNIRahX5OLmbptxzmorJWFigpNYl5XwwymYl+rI8G3u4Z1hY+gHWGMM9Mar5hVMYT+4sf93i5EtBt3s1XaoJxC4SOkvfD8Et7sj5rdfJYOUzEcTCoiGxNnJIRLfoD7ehBUPO+HsxcYr6hHh8K9GzeI2xfV5kmwYA3aqJvx6yyTiJtPr4TzoMqHxkjd30Hr5xG6y2XO5HE6P6Y/IQ0kQJjTpAEaOTeE7besQXIlWRTQE1/FjnSXCNfq+HK2Yyr1eVUK04vUK8RaGxNbERvarUgsOrsCXf11iiqeA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(82310400026)(23010399003)(10067099003)(11063799006)(56012099006)(261021121427099003)(261026121527099003)(261009223027099003)(261102123227099003)(261021123027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vYZpT1B5UOPZKX63ElASe630aKyMIb0iSG0T3c2DP4US5V2E4uaqphClloTm7zVsX0rviI33VZUUNUCt2GmyrU3dYfwDzZT3mIWe51bW+aYLbTUDeSi8yMxY6IwvEudYAYBXDIUdRuQaEI9qnmCbKTVMTkvOgokNy82iOzP6XoQj06gwuC9SJfsAlrCS+0xnBbmcSfqYvlQGBa828GCqOTrAFijEOjKkmUZbd2kVM8/TlKjXeGTIi9O64rk6O6E+Y/5AkodQoMCrf99wzIUaxTvidL4iiS0r6mztPn26S5COafGHdIEkb/mObiTnwPwJ3N9fhK6Ihf77Zw1B7d/NvC2uigPx7nX90/3P1txr4bZM2D1sPry2g4HWOPsBNY1/RZCttu7Ma7cfPih4UADzLBBWgH3pLCTWMzr4jPkkw9DTXXkUeAcDJD1841oZps8x
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:54:56.9968
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 638d5cfa-d8e4-4e7d-aa9d-08df508c9d14
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF00000523.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB7877

Some muxes have values of their selector field that are reserved and
must not be selected, so the parent index can't always be taken as the
register value.

struct stm32_mux_cfg already has a table member that is not used by the
muxes. Use it to translate between the parent index and the value of the
selector field with clk_mux_val_to_index() and clk_mux_index_to_val(), as
the generic clk-mux does. The table must have one entry per parent. When
no table is provided, the behavior is unchanged.

A value read from the hardware that is not in the table is reported as an
out of range index, so the clock is seen as an orphan by the framework.

Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
---
 drivers/clk/stm32/clk-stm32-core.c | 11 ++++++-----
 drivers/clk/stm32/clk-stm32-core.h |  2 +-
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/stm32/clk-stm32-core.c b/drivers/clk/stm32/clk-stm32-core.c
index edabc160a6f2..0c0a847d0e65 100644
--- a/drivers/clk/stm32/clk-stm32-core.c
+++ b/drivers/clk/stm32/clk-stm32-core.c
@@ -98,7 +98,7 @@ int stm32_rcc_init(struct device *dev, const struct of_device_id *match_data,
 	return 0;
 }
 
-static u8 stm32_mux_get_parent(void __iomem *base,
+static u8 stm32_mux_get_parent(struct clk_hw *hw, void __iomem *base,
 			       struct clk_stm32_clock_data *data,
 			       u16 mux_id)
 {
@@ -109,7 +109,7 @@ static u8 stm32_mux_get_parent(void __iomem *base,
 	val = readl(base + mux->offset) >> mux->shift;
 	val &= mask;
 
-	return val;
+	return clk_mux_val_to_index(hw, mux->table, 0, val);
 }
 
 static int stm32_mux_set_parent(void __iomem *base,
@@ -120,7 +120,7 @@ static int stm32_mux_set_parent(void __iomem *base,
 
 	u32 mask = BIT(mux->width) - 1;
 	u32 reg = readl(base + mux->offset);
-	u32 val = index << mux->shift;
+	u32 val = clk_mux_index_to_val(mux->table, 0, index) << mux->shift;
 
 	reg &= ~(mask << mux->shift);
 	reg |= val;
@@ -259,7 +259,7 @@ static u8 clk_stm32_mux_get_parent(struct clk_hw *hw)
 {
 	struct clk_stm32_mux *mux = to_clk_stm32_mux(hw);
 
-	return stm32_mux_get_parent(mux->base, mux->clock_data, mux->mux_id);
+	return stm32_mux_get_parent(hw, mux->base, mux->clock_data, mux->mux_id);
 }
 
 static int clk_stm32_mux_set_parent(struct clk_hw *hw, u8 index)
@@ -459,7 +459,8 @@ static u8 clk_stm32_composite_get_parent(struct clk_hw *hw)
 {
 	struct clk_stm32_composite *composite = to_clk_stm32_composite(hw);
 
-	return stm32_mux_get_parent(composite->base, composite->clock_data, composite->mux_id);
+	return stm32_mux_get_parent(hw, composite->base, composite->clock_data,
+				    composite->mux_id);
 }
 
 static int clk_stm32_composite_set_parent(struct clk_hw *hw, u8 index)
diff --git a/drivers/clk/stm32/clk-stm32-core.h b/drivers/clk/stm32/clk-stm32-core.h
index 4be103710e12..813d7e874f82 100644
--- a/drivers/clk/stm32/clk-stm32-core.h
+++ b/drivers/clk/stm32/clk-stm32-core.h
@@ -13,7 +13,7 @@ struct stm32_mux_cfg {
 	u8	shift;
 	u8	width;
 	u8	flags;
-	u32	*table;
+	const u32 *table;
 	u8	ready;
 };
 

-- 
2.43.0


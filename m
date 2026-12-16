Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797421387;
	b=jeaXaN83Ct+VxcTRuD/5JGUxgcwtote7LzLSiMax3bSO8NQMQ0nvP+rZOttZ66wRfWGK
	 OS/927mZta0Bu5XjWAm7K7vpx8unQEocnIftuiLnvdtXOuhGZJQv1ZkVqXjBiOSxsLmEe
	 8vfRL+ckGHlYkxIywqUprh3nr2+Neqc0yJI5NL2GfOKRI7YXwIbyUTQSCtbJq+PJRJEm3
	 aqHx4IzriHZ9HBjEdM92z3sTQfJ0XyWQEXVBd2THq9jQgq/D7NUjWvvWROb5gLRXQaFcw
	 K90oDLTxirSvCUe5zuajpHWam2Lbx0sV8y6hF5cCpawf2pNvSzIVYXJ5UmY2J9FB+Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421387;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=MrAymIVTnqSRuUsrr2ed3Al/VkKsisPe388b7v7qMLg=;
	b=j5dcIslmXrfLLHEIaRFp8BXRtZsX/HMXovXERnH9a3t6uYxeUMEH/jngqN3M25HN0KRz
	 f1A0lADdJIqJLJze7Sv/MHdQT8Xi2fmO39QZp0BxJ3Xui+mfOKqaFRA4EqalqVFMZIE8q
	 O6z31Q45NPO/v6HhV3vbHoB9cVanVW5254IBSMfPfirl0Sb7PjXIJ7E9G3As0zKFAb/9h
	 Lkx8i8pcC3j8Kw/Cn9nEqCHvPgVxlU2RabQFc1jV0Lk3tQW76OutmAneKMe+QguD7mFA5
	 3XNkrikJ9d8zzVxYzeUsIudjdJIcpzdXa2otcS7dNRlYgaR/8mRsbcHLjVQi/+9hS9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Hazvyolr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.48
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010048.outbound.protection.outlook.com [52.101.228.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79266606A324;
	Wed, 16 Dec 2026 11:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79266606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Hazvyolr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B35rDFMwUGkPO+uvA66+hm9fJVWClaK2uh/Wr/EZovlJqW/vR/buIf85Myhsg5UHPlSNJ72I4YJl9YsVV7W4oy/5IDTvAwPD7dIGeHkhnUMBEIhwdD2erRdzDbHTT7f/Cce2AKUxb3xxZnlgbqKxlboSGwrOrXY7lFck+3k4PTEUupD+ZPAcMOm2E96YjW+oF7qI6NDHKPWZHbWDag7/GDAXuw8Z0Ufct90IRZqR+PTFarP7dt2V5yeLkXAnVfwzcuvi62iuZuGCAqCsY/q8MKux//kxPEOL70jraFv/N/lDqRZ2HzAgnxqSGvChpcVOlubsBuYyXYHWCGU8QomFvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MrAymIVTnqSRuUsrr2ed3Al/VkKsisPe388b7v7qMLg=;
 b=SwlZR3UyccjqqVnYpubnOgEK9KHonILOb2Inngx9suqv15KpiFK2aihsAGprbj0GDw7A7o14OKi7gguJjkO+6RQuqZD/ib3hwYL8TUXzaGDyVBFTrnyi4goJwhJM6F7Dot638+vco2JcVwsv3auLAdgWW75e8ffCjIFyRV6cDwPxqWAgrL8Dh2TQBs11I38CwJS/ZpEs0y9+/qawDmKAJvzhZFEFfTwq9Q7ZsdgKQrz8GpIOAcou5CE3tfcSZVWSLk3AaCU75N9Ff2DNEZP8Mrj0ZL5ee23hnJ9Ywgv04YLcyfrCvSIbJbAX7m7CVGnYP7OKepBLCbjJcvNDPShakA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MrAymIVTnqSRuUsrr2ed3Al/VkKsisPe388b7v7qMLg=;
 b=Hazvyolr9NIpvri49V6BhPiZ3K0cG3xn4vaN+fb83VNmaL/XvmiDmXgF7v7kbkcvn05l9s9R8y4YQxi+ZvzA4z4MvP370HlkgtW8vON6018MXt/uJ9R+whla++Z/vBSQHVm08ymnCtaGqgM1kB8kGK8bp59aJCJBCkBOy7UoO/Y=
Received: from TYCP286CA0364.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:79::8) by
 TYWPR01MB8789.jpnprd01.prod.outlook.com (2603:1096:400:16d::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 11:43:02 +0000
Received: from TY2PEPF00005624.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:79:cafe::21) by TYCP286CA0364.outlook.office365.com
 (2603:1096:405:79::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 11:43:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY2PEPF00005624.mail.protection.outlook.com (10.167.240.55) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 11:43:02 +0000
Received: from [192.168.1.82] (UKR-5CG1330JPZ.adwin.renesas.com [10.226.92.155])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 93578300024B;
	Wed, 16 Dec 2026 20:42:55 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 16 Dec 2026 11:42:11 +0000
Subject: [PATCH 6/7] media: rzg2l-cru: csi-2: Add RZ/G3L support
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
Message-Id: <20261216-divo-ssgrlpcsrc-2954-cru-v1-6-c86c73762e16@renesas.com>
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
In-Reply-To: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Magnus Damm <magnus.damm@gmail.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797421327; l=3268;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=r2d0ljyNw0Z430PVtf6OJUIRodKH2iM8sZm8vZImJeQ=;
 b=A2Cw/j+ClK8NPg/xBtIbCBpVt1KSDgZWMxgIE4eCxcHaTvfUO9zjPlY6KfBzRbRLvY8qkOJoS
 5l28ztFk2D2CGcxp3TXV2wpa0en00FR4WMxD13gSCMKd219rMQFJA7t
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY2PEPF00005624:EE_|TYWPR01MB8789:EE_
X-MS-Office365-Filtering-Correlation-Id: bfab7f3d-34b8-4c38-7ea5-08df5b69bdf5
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|376014|7416014|1800799024|82310400026|18002099003|22082099003|921020|10067099003|261026121527099003|261009223027099003|261102123227099003|261021121427099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	mnKnSc6NqeAkxFX6lcd/7/7EPXPADNOwXe8ogmODROwQyjwO9cMgOsLF8uOdNd/rXrfGkm2CmcHnaO8btgZDlculqqHdg/vkB6zzQDr1lZDCwkUjCN29XUPZZfJ8HrKWvTOqAotSY3HDQx8g05qaZo1m29f3FNNkq6sfla92GBOpwkbRNBBCn1mjUcjc3wCQIzSOYv0OeNVBE7nZ5bw7gN8y4TkjUWXhTJFMrL+zy6bApOVoLpU22mC/FetxFXGpBdAI7qiIqJFmV8tqBbCtFMeyidA9FzIgl0u5JciOKATRhDZrz6rqbc2UrSWcIaIGzhdR+mE9QqnC0udOENXXoeRL5jMPRPamfUr15h8iw6SDwbzhVSWkmKC7or5unatICfEAQiQDYBCpLLIeiqJBXwMdiKUViPHP9bk8JdcVM2txBmu6wnmYbXzC/ufKmUGdQ9RtUQLgTXt39iTa/0PPbDhVAhvJZrgiH32+zE4+yTjA4Y7DLM01tEvcZj3P9yMvaDl0l//8vzpqTt2q4AxrK3t1o0RW4HWXOCGn686mMrEeem1AYAaKsbGWxviHccu6XkmOrswnMsfmSqSrLZ83sVRt6l9LabuEazTHW1WFHvpguiU34PcJQdwSdHIGnLxMVeZ9nmcnxhJbxxaImd0kKDAl0vcgeLmmxev+jiX+4L/qlWEtAVI/ACP3IhtHGf5boLdAriqAm8xTKLnhhazumYNGuz+4Hy9FCnOrvvY2VYzboUw5wX+ErTRXmk92CzgP
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(376014)(7416014)(1800799024)(82310400026)(18002099003)(22082099003)(921020)(10067099003)(261026121527099003)(261009223027099003)(261102123227099003)(261021121427099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iHsvHt1XV6xBPurtifzuv5ZJu9R7lmQg8CcD0mTUrEcw3E5hPN32NX44FEFeViNhO2RZL63eyELnVhUa8E+Cp5N64sOVoT2tL6PJPYmh2mY0g38qM1OgIk/rJ/5S/xqA91z36COMXRQ1GGORmuRMl0FA/BBcV+RDI/P7XxrzkiHknin6qj/Z8+fI1351ND13dNg5blv835cQ0Bytvd54hKPftZkTCLCR7431s/wb0JIYT2KlX0aV4zaG5hbMNCG6NHln3dNxFatZWX2DMZgwq6213vemwRpH7plxIzSMUZw0U6RXrF+1iUe8jmF/AbQI+30SHK2jh1oQnDZ9k7XA4HlOnQ+MezcDh0beuoUS0pPo8GgxlXgi4t+SMdCQu3ytdQKqB3AorlbwBGriKrdi/b6RDkD3hwbH8C/sBPR4H0s8+Qs8MT6ApukRlKB3zaDO
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:43:02.6066
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bfab7f3d-34b8-4c38-7ea5-08df5b69bdf5
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF00005624.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB8789

Add support for the RZ/G3L SoC to the CSI-2 driver. The CSI-2 IP block
on the RZ/G3L is similar to the one found in RZ/G2L platforms but
differs in the CSI-2 D-PHY timing values, maximum picture width and
height supported and does not have the CSIDPHYSKW0 register.

Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
 .../media/platform/renesas/rzg2l-cru/rzg2l-csi2.c  | 92 ++++++++++++++++++++++
 1 file changed, 92 insertions(+)

diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
index 8f6f5cad0764..5fee793607bc 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
@@ -248,6 +248,81 @@ static const struct rzg2l_csi2_timings rzg2l_csi2_global_timings[] = {
 	},
 };
 
+static const struct rzg2l_csi2_timings rzg3l_csi2_global_timings[] = {
+	{
+		.max_hsfreq = 100,
+		.t_init = 79801,
+		.tclk_miss = 4,
+		.tclk_settle = 18,
+		.ths_settle = 20,
+		.tclk_prepare = 14,
+		.ths_prepare = 19,
+	},
+	{
+		.max_hsfreq = 130,
+		.t_init = 79801,
+		.tclk_miss = 4,
+		.tclk_settle = 18,
+		.ths_settle = 17,
+		.tclk_prepare = 14,
+		.ths_prepare = 17,
+	},
+	{
+		.max_hsfreq = 200,
+		.t_init = 79801,
+		.tclk_miss = 4,
+		.tclk_settle = 18,
+		.ths_settle = 16,
+		.tclk_prepare = 14,
+		.ths_prepare = 15,
+	},
+	{
+		.max_hsfreq = 300,
+		.t_init = 79801,
+		.tclk_miss = 4,
+		.tclk_settle = 18,
+		.ths_settle = 15,
+		.tclk_prepare = 14,
+		.ths_prepare = 13,
+	},
+	{
+		.max_hsfreq = 400,
+		.t_init = 79801,
+		.tclk_miss = 4,
+		.tclk_settle = 18,
+		.ths_settle = 14,
+		.tclk_prepare = 14,
+		.ths_prepare = 12,
+	},
+	{
+		.max_hsfreq = 700,
+		.t_init = 79801,
+		.tclk_miss = 4,
+		.tclk_settle = 18,
+		.ths_settle = 12,
+		.tclk_prepare = 14,
+		.ths_prepare = 11,
+	},
+	{
+		.max_hsfreq = 1000,
+		.t_init = 79801,
+		.tclk_miss = 4,
+		.tclk_settle = 18,
+		.ths_settle = 11,
+		.tclk_prepare = 14,
+		.ths_prepare = 10,
+	},
+	{
+		.max_hsfreq = 1500,
+		.t_init = 79801,
+		.tclk_miss = 4,
+		.tclk_settle = 18,
+		.ths_settle = 9,
+		.tclk_prepare = 14,
+		.ths_prepare = 9,
+	},
+};
+
 struct rzg2l_csi2_format {
 	u32 code;
 	unsigned int bpp;
@@ -455,6 +530,19 @@ static const struct rzg2l_csi2_info rzg2l_csi2_info = {
 	.has_skew_reg = true,
 };
 
+static const struct rzg2l_csi2_info rzg3l_csi2_info = {
+	.dphy_enable = rzg2l_csi2_dphy_enable,
+	.dphy_disable = rzg2l_csi2_dphy_disable,
+	.timings = rzg3l_csi2_global_timings,
+	.num_timings = ARRAY_SIZE(rzg3l_csi2_global_timings),
+	.min_width = 320,
+	.min_height = 240,
+	.max_width = 4096,
+	.max_height = 4096,
+	.has_system_clk = true,
+	.has_skew_reg = false,
+};
+
 static int rzg2l_csi2_dphy_setting(struct v4l2_subdev *sd, bool on)
 {
 	struct rzg2l_csi2 *csi2 = sd_to_csi2(sd);
@@ -1067,6 +1155,10 @@ static const struct dev_pm_ops rzg2l_csi2_pm_ops = {
 };
 
 static const struct of_device_id rzg2l_csi2_of_table[] = {
+	{
+		.compatible = "renesas,r9a08g046-csi2",
+		.data = &rzg3l_csi2_info,
+	},
 	{
 		.compatible = "renesas,r9a09g057-csi2",
 		.data = &rzv2h_csi2_info,

-- 
2.56.1


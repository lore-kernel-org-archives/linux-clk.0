Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797421379;
	b=b2yU+C4KrMu5kAAD7Yj7D0OLofFeWxM+rORJFzID3PkDJ7bOrN1x01Pt/G4JUz4wdO6f
	 7rxNpxEn+U3pwlcmEr4DtR96+ebIr/3biR66U2Ofh+D1NLOVj9o9j+dg56YBp1FOh1iuB
	 +0iVZwxyh9+3RAQQ0df/ql6Pe9G6gQpWPeR4vL9pxi3S+vgsMjZ+ygd7gDrbiMWAwZzwK
	 iceupIxmAreC8AK75dJm8yyAbEZ7KYh/m737KmuGxoTEgRIa7tJFUb2EIpwmkv4yQUuUR
	 Kj/j0TVyvVeQIqfgjP5qDKRc3EJ7dcnbtO4bKyUBohBoTIqCOwgcgPK7x/JKJFKTYUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421379;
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
	bh=73p21lL2ZPAvdnwNf2CO9r9NFnm15Cb+GzaLxxfTW9Y=;
	b=eMP78HdQp+xOTdJ0ETkFQQ1R4NrCzo6phpJs6NC48JSNimTiolA5RGFkME68h/vsj9Bc
	 yPDoMQ3yih8nKbDMvr0d2Ua1Voad0ncvBGnMPnhPk0j6qgUdazCxI4rI6Wwl3S5o/jgEu
	 TDf+qI1lltRMARkd/id5ve/HsSq+Q1uWwz8d1BtV7GOqp+4eFBH98BoBZpalZQzn1X5p0
	 0vB71Dz9MyEkrNT8huq84RAFYv53cFTd3ktDbjSJMw4pxlig4grBauoC19HOqkEApKGV9
	 hVhwvJrNS82aMtlWfNaLVmmqz3X8FVgSy8Jp8KcaK+tyhq2oRXjOWKW/a9b+hinLgqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=UF43wJOa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.45
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011045.outbound.protection.outlook.com [52.101.125.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26D2606A332;
	Wed, 16 Dec 2026 11:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A26D2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=UF43wJOa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s1ioDMRZWUJoBTvCTk7SUwnd1gIHQB+YHFN8+4XS+irbMxtk3M3YiExruVOhWYUh+/qN5yg63XjG9Toq+Dwywb5GB1nvNxHXZiHog28ONAbgh+qPFOJWov+AITcyUKsjz2P4dge9tQmBWmIbaShU40Sk6M3IauvBPeYtNoSZYemJ3u2eEdXRat7lqRqLT7ZBZ7ZItI9XpP+8X64aQ+Y1dG83lcUBKqPxkIQVAuEuU6AzYANpsX4ZpeXgkxrWgOhg9Hoj9baVZ1lYBqCFq3mv3ykZ6EsG13NVpdV3wwK+A5pPeDpjM5ZTqwOTB+U3ZE8VCMu6Nn1TVOJJFSkRmAebEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=73p21lL2ZPAvdnwNf2CO9r9NFnm15Cb+GzaLxxfTW9Y=;
 b=vE+m0OoYFHuX2Eeectnz79GRYbSBT8o7Ettg6hmD0V3EcFCnxr+ckxvJMkGFRDPB5PTALokQryJzzZtXkdu7d1dHI0z7D/jA3uUioJ53PJbJS8HTCaTFKu6tF5y2IVaW14Cj1CRzCslFMEEh/9odI9N/78KTRBJK6ciKDFpv9VHFQInKOT2KVcg1AvLe3bOhHtccpEs8ULyPObAxmx2HyGAqfCtwztqfFP82uX6P+xSL0l79jFWblpUPx2RF61epghNdEpQdpveP4j0j/zFrX05ym54oh9IuZNvjLnkXkai0mwZ0jJ7QUEGOt+muFJYaCmtjuGjgNbVE+4I0IG7E5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=73p21lL2ZPAvdnwNf2CO9r9NFnm15Cb+GzaLxxfTW9Y=;
 b=UF43wJOafb5JzN9XoYt6lqtZ2KREtgL1LYNdXkmiVIKkhf68/g1XRStXXouZeOMcQR4P+IdDVlIzsvhSI82vvLEzWUT2qkh9857ceIP5dj7+dJZPD77hDCz5chLmM5AJ8ob5Zy9OZhNK7HzSaYtyoXo0G6wSX9oRjF6aOfYnkjk=
Received: from OSTPR01CA0003.jpnprd01.prod.outlook.com (2603:1096:604:220::13)
 by OSAPR01MB7304.jpnprd01.prod.outlook.com (2603:1096:604:145::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 11:42:55 +0000
Received: from OS1PEPF0000D210.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:220:cafe::12) by OSTPR01CA0003.outlook.office365.com
 (2603:1096:604:220::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 11:42:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D210.mail.protection.outlook.com (10.167.240.39) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 11:42:54 +0000
Received: from [192.168.1.82] (UKR-5CG1330JPZ.adwin.renesas.com [10.226.92.155])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 8411D300024B;
	Wed, 16 Dec 2026 20:42:47 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 16 Dec 2026 11:42:10 +0000
Subject: [PATCH 5/7] media: rzg2l-cru: csi-2: Prepare driver for more
 generic G2L-like support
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
Message-Id: <20261216-divo-ssgrlpcsrc-2954-cru-v1-5-c86c73762e16@renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797421327; l=3294;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=UXz2aZjKFdCXysSra63v2Dc7jTMteg6E6VUhFYw7NQg=;
 b=od3+dzaE+UMvweLNALks/bnylo+eFms+uqvoDgxgbq5bLsqGV5+T3viCzi+onX5e0yXaVvO4V
 W1wcDPO2lpGDPCOKP3aX4koVK33a7XrEO5TKiwmoejIEttXJjC6/9K1
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D210:EE_|OSAPR01MB7304:EE_
X-MS-Office365-Filtering-Correlation-Id: ccd763a6-28a2-4ad2-192a-08df5b69b95d
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|376014|7416014|1800799024|82310400026|18002099003|22082099003|921020|261009223027099003|10067099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	9ju79sY8J0ps4K/fb4szVzdFCYd3VEYtEXz5DXlN4eE+W70AyxiGxuHI7Aouf6TLHh8riRud1/i8G3cJ8Y0mNk/Ow3J4zrH9+m40XsBexXW1QRdD6eZmePgUM7ea8ivgQI1FqnSSBOmYxFzTR1cd2be5kDLZObASIJwNu/xsHXHF+a5/RF+/LwN8yVpGaHj3+R4Q8Qk18hYhA7udVboNzfKRWPZv2R0sCSYuKEI67JgujwgrA3SJE5RxcFjUkqhS7TcmmfHWvYye84wrN+xWABQ/Jw9Zvsras9aqC4fxrsunsat+ZBkPIIOzVT9JPv6FWQNPjREBvcSzPMYotmmuUtR2Hma7mKO9gVAQ3Ephx3EugKoldcjvATInGbUpFuIlkiQP3hlUeuBLbyQ5Cq87wke9eu6TJ02jgmdb9N4Nxz7Z/x02vL14czMOLZ+dfOL+yeuQ+FKIKYWjDOvUFGCR/QMxicS1f6/o9fWfbLa13qERz/IiObgncM61r/dv9FlZq5/XH0vZubPajfweJRP3/T7cV9kpzhSIuFDZt5SZeUcwj179FZXLZqzSsnLeCIJvl0q9pZqH2visP84UDYmYmO9x+F9v6NcbLfIy39jQHJLziyqd1ghwtYug6WeX8uuWqnwChbLn0gbFP2J46u/fDrgyd/f/KJU7G4HTQYSCVhpCdeOhXTEt3zCkh69/rFFgDagSY4ybDLMJ5H7gVRvNSAA2evCgSS6+VaQ2kIuEE5rwJUgu75VK4SqiHmfosWxz
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(7416014)(1800799024)(82310400026)(18002099003)(22082099003)(921020)(261009223027099003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nYrOtObMYbdD8pRJIvRJbOX6HzlX/GAe3u8seW+hK8hjjuyv/omjnHrIlLttF5Kpkq3kAviyANansTmBp233/m9PI8Dr0SaFd1Ui31qdQ1/DJ9Pg9ISJQ+oiNhC9bS1DWcmAWWp3GzH+wxqbU4753lTpSYOYCROYS865l9erdh0b+YNZ2TxzJdTUEgPGKqu6UCETHbr1mVp14Vns5Yzig5SrY0HTrZuUN6KTSfP1RTfIIG3cZ3GS3qAwINFN0UrzIIx5NR4NLgDwJL1tQKwAsxrfwIo1l80WN8+WJF9AqBTVZGEqh3LJYMa5BolL3h22l/hVMxQiCmzFjG7cSvNgResT41pQfoVgRrKQf8sqcfEqZ7gHJN36Rjr/+4Oo9h51YNCUxAVWp07WcOlXSJSQ53bWGKpIERwZMCMvNryHFMhx3GgFEniGyrgsjju4vP6N
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:42:54.8832
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ccd763a6-28a2-4ad2-192a-08df5b69b95d
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D210.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSAPR01MB7304

Currently, for RZ/G2L-like CSI-2 IP blocks the driver only supports ones
that are fully compatible with the one found on the RZ/G2L: it hardcodes
the D-PHY timing table lookup and writes to the CSIDPHYSKW0 register
unconditionally, which does not exist in the RZ/G3L SoC for example.

Address both of these limitations in preparation for adding RZ/G3L
support. While at it fix an erroneous comment around the skew register.

No functional changes intended.

Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
 drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
index 59bd0faea8c4..8f6f5cad0764 100644
--- a/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
+++ b/drivers/media/platform/renesas/rzg2l-cru/rzg2l-csi2.c
@@ -129,11 +129,14 @@ struct rzg2l_csi2 {
 struct rzg2l_csi2_info {
 	int (*dphy_enable)(struct rzg2l_csi2 *csi2);
 	int (*dphy_disable)(struct rzg2l_csi2 *csi2);
+	const struct rzg2l_csi2_timings *timings;
+	unsigned int num_timings;
 	unsigned int min_width;
 	unsigned int min_height;
 	unsigned int max_width;
 	unsigned int max_height;
 	bool has_system_clk;
+	bool has_skew_reg;
 };
 
 struct rzg2l_csi2_timings {
@@ -393,14 +396,14 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2 *csi2)
 	csi2->hsfreq = mbps;
 
 	/* Set DPHY timing parameters */
-	for (i = 0; i < ARRAY_SIZE(rzg2l_csi2_global_timings); ++i) {
-		dphy_timing = &rzg2l_csi2_global_timings[i];
+	for (i = 0; i < csi2->info->num_timings; ++i) {
+		dphy_timing = &csi2->info->timings[i];
 
 		if (csi2->hsfreq <= dphy_timing->max_hsfreq)
 			break;
 	}
 
-	if (i >= ARRAY_SIZE(rzg2l_csi2_global_timings))
+	if (i >= csi2->info->num_timings)
 		return -EINVAL;
 
 	/* Set D-PHY timing parameters */
@@ -413,8 +416,9 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2 *csi2)
 	rzg2l_csi2_write(csi2, CSIDPHYTIM0, dphytim0);
 	rzg2l_csi2_write(csi2, CSIDPHYTIM1, dphytim1);
 
-	/* Enable D-PHY power control 0 */
-	rzg2l_csi2_write(csi2, CSIDPHYSKW0, CSIDPHYSKW0_DEFAULT_SKW);
+	/* Set the default D-PHY skew adjustment. */
+	if (csi2->info->has_skew_reg)
+		rzg2l_csi2_write(csi2, CSIDPHYSKW0, CSIDPHYSKW0_DEFAULT_SKW);
 
 	/* Set the EN_BGR bit */
 	rzg2l_csi2_set(csi2, CSIDPHYCTRL0, CSIDPHYCTRL0_EN_BGR);
@@ -441,11 +445,14 @@ static int rzg2l_csi2_dphy_enable(struct rzg2l_csi2 *csi2)
 static const struct rzg2l_csi2_info rzg2l_csi2_info = {
 	.dphy_enable = rzg2l_csi2_dphy_enable,
 	.dphy_disable = rzg2l_csi2_dphy_disable,
+	.timings = rzg2l_csi2_global_timings,
+	.num_timings = ARRAY_SIZE(rzg2l_csi2_global_timings),
 	.min_width = 320,
 	.min_height = 240,
 	.max_width = 2800,
 	.max_height = 4095,
 	.has_system_clk = true,
+	.has_skew_reg = true,
 };
 
 static int rzg2l_csi2_dphy_setting(struct v4l2_subdev *sd, bool on)
@@ -574,6 +581,7 @@ static const struct rzg2l_csi2_info rzv2h_csi2_info = {
 	.max_width = 4096,
 	.max_height = 4096,
 	.has_system_clk = false,
+	.has_skew_reg = false,
 };
 
 static int rzg2l_csi2_mipi_link_setting(struct v4l2_subdev *sd, bool on)

-- 
2.56.1


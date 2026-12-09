Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816289;
	b=NAFM9LXNKXMXkGyrntI/Dl+I6NnzbpMqc65Z2qcn6UZVCRbwcDcQOBa9YFuw23jrLAkC
	 nXhwlgJFrDVV9NkAj/eKdO7bb1pxekSuz8CfBHxXfOdJozNRgt28E7aDxjsb4dXAYX4wK
	 ka2sMOv26xGmPYjsl2RdKYFjbsk78XTOOW18XBgzx88kEBWOAx5NEBCccm5W6gGse8nLt
	 isDGjTUv07Hgg9bU+38J0kJuBBKObgW2/RDxpcbJXEGStH2DW9pIeQSkinwT/zgmHndfz
	 kwJvMN5u7qp98NJX0pdLRNHxVC3zYf4TeITYYrUPOaGEOvqnMRe6m/2R4kRQr3eL98w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816289;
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
	bh=zS5u1YWrbekGGDE5D6bIHg4umiTIHWEzQ+bErmoiYf4=;
	b=Dfnk3phRQXieKrDRjLuibtMGzuMldTTT4BKT0PkA7JXOaibZm8DAnwa3z4SXZ2YKzvhz
	 2QMZ6PQXDexgw74EYso8Sc1ejULPS/oKMK7PGLFZWFzKkxJJPAIfl70Mbtz81E1qEnSHN
	 rK9V5R6EJNhUUA0t6ABkhaoEnKi00bpBI3heIlETzH38dxj/OOT9jFlpiSsKO99e6lg9e
	 yZQ6ggzBuW+3gMFlzK1jlh5EzYKwGRbiuJFhmOaT7SVSh5TPBFAqiqIE+4KiZMgrZNrB1
	 4eo83mnl9uwrhjkmXJju6hoH/yYq1wXRP+jG15l0Oqu0UzF5SrtEOxq9nFwOkI9Jm1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=YkVsBENz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.49
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011049.outbound.protection.outlook.com [40.107.74.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8799606A31D;
	Wed,  9 Dec 2026 11:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8799606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=YkVsBENz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XmB4YI6MTiw7ZbwV5mJAcmvjepms3T7JT8EQs2FuNtw58adlEg1KUCeWsQKZNgGDOutB9alv670DE7UviPQ/YbKR+NNc/1sJs+M8teJWQB80JxwQvXL3XZFM3ORkoFAHNfCrTn5RHm5oOvJgjlD9+CKWGUBipODCWkRh/SSaLHvNtfywB1MsBiY5jTdBG943KHFvLgMt8+9IHMjpaadF944lKXJxQx8/dO+wdWBXfgGajmc6ypU0jlV5T4MIx2OBXrEQhWn27bb3rntbjucZKx5/asYYT7+rrSM6XRXMBn0oiPxDUKIxf6uGGQFTNxb5X+wc14N0JIy9G5vhefCO0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zS5u1YWrbekGGDE5D6bIHg4umiTIHWEzQ+bErmoiYf4=;
 b=Q+h/CkLVgIzmHYL4ld/IbTO83ubJ308Sl4flriq82hP2kcBALnr2Mb8Y/sDR8Pwjvrc48H2SeHajWfIqt9qZnaSKuvFjKig8djj2SyFbewV0NtKRcu1FvTYUpG7bsD8x1EAUouvbcnsL8vvabJg2X2C61nf2/r8nCIGApwfcl0pZNbchQ/L7psS7OuzF7niyYXGQ9BTdN/vNvkCW9qeThQlWBH+iJ/ntspl0fUV9Y78YLL8AMOyVgXuDSx0CJmTHvuQNlNxMzNLYdG0vkZyp0c+xFxR4rtXeKKxgUwu/2tlxlyDu5uoiub9ChIbbxbTgi8sbvM7tk6FtH3mbFGk/SQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zS5u1YWrbekGGDE5D6bIHg4umiTIHWEzQ+bErmoiYf4=;
 b=YkVsBENzD6Gnkq47+zN8P8keiKrlYpm1FD4YmMUikZl5clHWRNCKyoEzQI8Tq8EcBR7v2DvAcYAyE2+Mw3kafpELutvDBi/aVoTVLX/+5Bmg2w59BDae5E08rldPgNTgXFX7vt3NraPawzBx1ZX57EE4LOkYFm/XTC5GUPx0hUk=
Received: from OSTPR01CA0012.jpnprd01.prod.outlook.com (2603:1096:604:220::12)
 by TY7PR01MB13925.jpnprd01.prod.outlook.com (2603:1096:405:200::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:38:04 +0000
Received: from OS3PEPF0000003B.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:220:cafe::a7) by OSTPR01CA0012.outlook.office365.com
 (2603:1096:604:220::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed, 9
 Dec 2026 11:38:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003B.mail.protection.outlook.com (10.167.240.4) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:38:03 +0000
Received: from [192.168.1.82] (DEU-5CG6192QFB.adwin.renesas.com [10.226.92.71])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id B40CE3000224;
	Wed,  9 Dec 2026 20:37:54 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 09 Dec 2026 11:37:03 +0000
Subject: [PATCH v4 5/6] pinctrl: renesas: rzg2l: Add RZ/G3L support for
 selecting I3C power source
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
Message-Id: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-5-6e3098ede5b7@renesas.com>
References: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
In-Reply-To: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816225; l=1739;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=rfHlcmYRaQtPQTEndnqJAkqB/FLcRdG8/TNApitySGc=;
 b=of/5sp396rRmREfZ+6zBl4nRPMUKdiSmtCOppYE5ArZ1VZ13OtgYckfF99i8IOSXME20x0btt
 EzUjWMgUtboAm+Yoc2vryrTP7LAX2Naeju5lrutyrCImJe/mlCDr/II
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003B:EE_|TY7PR01MB13925:EE_
X-MS-Office365-Filtering-Correlation-Id: 52d37d1d-e236-4821-5da6-08df55e8e2ff
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|7416014|18002099003|22082099003|921020|56012099006|261102123227099003|261021121427099003|261021123027099003|10067099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	eh+JEMvYUAFFsPdTQLVFH2xHw4HLOBp100spqj7TgRZKU5paFYhq3hg32se/U3wKFExE2DGCk5FGz4Pur+u/mPiSMIydmRbX4hQwj/jOWMVhMZNd4M/d8WQUYYVcI9d+Xq0h60Tjd38bV4NViaJuEIyT4rxDspKoCxpZlhAL1bbm5YlwvfbKnmkB1GM8PxOoKawn4azAYd0R88HcLYDUg058bzjgfjs9ZoSVHcS/KjbmL2gX2t8Y+SzYxlG5tacCWVbENRHcBmWSMtFGPIQsVpJKU06n4a0iFBAL+Z5NptAticTyaMTapBqySvy5X2k4z0AQCfLYO1T+p0OyrMTsL1N0w3Wp+LqfXuDF1BpmlzI+nEtNS1YTvRtBdS4BWDyEnFDpMDF4gCWzADvjti64dcRjtnb4siNF/Qj9WnMBPuQjGaSDmQYf+3ou9qfQYD/6h4uxTwdcwc3SmkWWvOQqHxR/MQd7el7SVvJDH8MymzTYE1/vM2syX6DRMerUvdLkkJuiE+rRtYbyh/eNfDsUQuX6ovgKOBQLyclZEpPMJTJEPoHZFynQ1h1NmtlQWcsgMQBmkK29i5a7J2XUZoKPfbzW7aC5MiEL3fn4xFCh6LbBwQxZBpl4Z8IMGY03tbo23rvKXS/DM7aO3hgAG3GKyPPYY9X3Ds5/S5WJPFjKHfzzYLlGSSVx3G6+KwNJuSLebOhatmyFy2nycpwhZlVcvI+4QaQdWBUzpXxYMTph+fygwJH/xCyauNx2O6EGbAil
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(7416014)(18002099003)(22082099003)(921020)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	G97DsLhhthQ6ZCEuifBkb5Z4UsBm5GLZEKt6StdJleT1gIthB5y22Foudqi3fBbhoWBx+sIkQOFsjNTwG7epSJVGZb8xZddHRsn6cn6Oh3Qgz6obN7tNCK38dEDYka6OS/Arr65TtgdAwM1buS+PwD0bmOm/2AUPtTbasR0D9a8soUJG/hsZx6UtUl4fUAGtI5oT1D+wkCYANe0yjMV6kMU29E2cSaDF/OC2IUSJzdYxxBD/QHO/sIdDvuWFkfUmnVigXU+nDPdoKovoUrWmDk2l9Qf1KWi2dN4y0BLtS+jlOryrXI7UIGd0qdNG2mJB+l0zYImcN5710iywUY3uWbrGciFT+Qi+7AwDp3lfxuYu0MqkxZr+IStZUu1VRi9+gmHcLvdGqyeDjpgwHZipqOP5YZfni+KlP3PUA6bxFxNNxWUkk6LD/DUB5P3DjMA9
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:38:03.8428
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 52d37d1d-e236-4821-5da6-08df55e8e2ff
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003B.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB13925

The Renesas RZ/G3L I3C pins can be powered at either 1.8V or 1.2V.  The
pin controller provides a register to select between these two options.
On RZ/G3L the I3C signals are multiplexed on the P2 port pins.  Update
the Renesas RZ/G2L pin controller driver to allow selecting the I3C
power source on RZ/G3L SoC.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Changes in v2:
 - No changes
---
 drivers/pinctrl/renesas/pinctrl-rzg2l.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/renesas/pinctrl-rzg2l.c b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
index d8075671e803..e7369527f995 100644
--- a/drivers/pinctrl/renesas/pinctrl-rzg2l.c
+++ b/drivers/pinctrl/renesas/pinctrl-rzg2l.c
@@ -2425,7 +2425,8 @@ static const char * const rzg3l_gpio_names[] = {
 static const u64 r9a08g046_gpio_configs[] = {
 	0x0,
 	0x0,
-	RZG2L_GPIO_PORT_PACK(2, 0x22, PIN_CFG_NF | PIN_CFG_IEN),	/* P2 */
+	RZG2L_GPIO_PORT_PACK(2, 0x22, PIN_CFG_NF | PIN_CFG_IEN |
+				      PIN_CFG_IO_VMC_I3C),		/* P2 */
 	RZG2L_GPIO_PORT_PACK(7, 0x23, RZG3L_MPXED_PIN_FUNCS_POC(A, AWO)), /* P3 */
 	0x0,
 	RZG2L_GPIO_PORT_PACK(7, 0x25, RZG3L_MPXED_PIN_FUNCS_POC(A, ISO)), /* P5 */
@@ -3926,10 +3927,12 @@ static const struct rzg2l_hwcfg rzg3l_hwcfg = {
 		.sd_ch = 0x3004,
 		.sd_ch2 = 0x3024,
 		.eth_poc = 0x3010,
+		.i3c_set = 0x301c,
 		.oen = 0x3018,
 		.other_poc = 0x3028,
 	},
 	.masks = {
+		.i3c_set_poc = BIT(2),
 		.other_poc_pvdd1833_oth_awo_poc = BIT(0),
 		.other_poc_pvdd1833_oth_iso_poc = BIT(1),
 		.other_poc_wdtovf_n_poc = BIT(2),

-- 
2.56.1


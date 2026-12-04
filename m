Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390630;
	b=AGEgyQobbWZ0OtjDMxVJGZx9NEw8gGp/h71P4juY2V6/YGeYqeg+g/bsLmsjaYOEXDJI
	 Jmoxjc9aMc1hGBej4GFnFwGO/272iz+BSqL71M1ZD0iGO78No3K+kGS6rQvXaRCfD1b5B
	 AKdvRMLQxfRcWM7WkmWdCIK2gwI2wfbyRYTHzMvTj3ce5uYSG4kjqe5bmuEhmMKivZuqT
	 HWyF/RRdGF2Ohlo+tIPUF0ahMCep6P83Rvv1Tnob+GhOuILRmygoxaekVJqmtoDAnYaem
	 9ElzBYmriHtRQaSWLquU5qx2FoH/G1kZctlgjZ4g+nNPWb2PQOeKxLCTqHG4thTFMFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390630;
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
	b=IruSYRXjKijoRogDuCRSSjopJEEojZ3dpA9dUehNwvgRxhQQnfTFIhsbhIErRN8Ia9cP
	 MLCc5+KOPOxzxkI/UlVu18d0VjSMMhFTt0pMggs+5Px3nuPXmsW13R8rOZNmgaDqkqRJP
	 5icL2R89H3Fkov2ixgrQW7SlofiALCZRg8sNcGk/9b6Awb+mQrssPWYdrht3LHecyHFl9
	 bE9ANTmPJHM7oa21cZ0TFQ2NSIV2ibgvMhWb4zmMzG79AV9vwkp18TlPYKQCysZ6kOErv
	 +cME662fft9tqKP2nQmH/pgQIwqcmqVvqO0gafMopmCRYNYy0tSJdZ76+4blvyWEFjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NDxoK01j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.49
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010049.outbound.protection.outlook.com [52.101.228.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4122E606A32F;
	Fri,  4 Dec 2026 13:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4122E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=NDxoK01j
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pt18rHZMewabcMV4n0e0JkltlIdebC+zBobLSGQ3WdwnE1knoVXKtruNYSzkY1/Oo3AZjFSCCrWqKrwG+fcyvH0V8/7P9Y/HJFU2ia1aUtqPEb1aZBsyJ7wM3LZI2H9pROO21Dp/o0MHP645ogIunMnT1SRTCj2mVELbIvrFiKTDX6w1vjHfLiC/SEZND2uQlDkts4akkqCkuqzCW7jMflvkF5e4EQFu0w5hsxcDm6z/9LSbh5xXnQJKPqGEpmYfJ0THfr4aw4SSM3BTbrfvsawBS2U8+hpaerC/x/afCbTaQoleRsTZwoUgk8fQr81h/Z9Zb0PIGsAo9yF9E64zZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zS5u1YWrbekGGDE5D6bIHg4umiTIHWEzQ+bErmoiYf4=;
 b=MWkPMpH2d3uCk+YaEMemBjZ4wUJPo3ly3nHWvwT7gyMpipGiXWwCxJRLcc3/i+xHEtBs81uuoRvEDIpREUKuxe+SsujLY0lwXJbKpzu4tr+dtAKm/CI3I1sqOs9qZxcKrN1avNAfol4Z+J5eRJam9cmVoyYKkRYcBcligRftB6bIZ2TAMB2zs5EIxcBu2UJ2iCkVfH3ESU3PU6CAmv3sAuqpP6BVY/QLshKNTnc69k96tqpUw5TIkaNx86v/DPIeon/YvL7wx6yCBtOGzof2hcV1LnnsBhrVakXd1buG6fqvCItEVSqwRKrRM4BJra1D+rNuGVwlh01rDxgZ+crWTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zS5u1YWrbekGGDE5D6bIHg4umiTIHWEzQ+bErmoiYf4=;
 b=NDxoK01j41KuhovMfxQqS2BSCTGJ8VyZ4JLFt+axdfJmdwKXWu/BfGSudlX5nhOJI+3IG95Sk2LfElPyhTpvsKg5o5T5At3a6QFs59QSGJ+/PApeQ25OzEtIkEgCt+AX0dy4c2PDr/HNiuX00CcBH8y4YQiIHywkopy0F62VFRw=
Received: from TY4P301CA0009.JPNP301.PROD.OUTLOOK.COM (2603:1096:405:26f::16)
 by OS3PR01MB9961.jpnprd01.prod.outlook.com (2603:1096:604:1de::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:23:39 +0000
Received: from TY1PEPF0000BAD9.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:26f:cafe::5) by TY4P301CA0009.outlook.office365.com
 (2603:1096:405:26f::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:23:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF0000BAD9.mail.protection.outlook.com (10.167.240.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 13:23:08 +0000
Received: from [192.168.1.82] (unknown [10.226.93.179])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 08A0B300020C;
	Fri,  4 Dec 2026 22:23:01 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Fri, 04 Dec 2026 13:22:05 +0000
Subject: [PATCH v3 5/6] pinctrl: renesas: rzg2l: Add RZ/G3L support for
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
Message-Id: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-5-f502c6f6947d@renesas.com>
References: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-0-f502c6f6947d@renesas.com>
In-Reply-To: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-0-f502c6f6947d@renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796390540; l=1739;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=rfHlcmYRaQtPQTEndnqJAkqB/FLcRdG8/TNApitySGc=;
 b=Rar1GgjP7vXVHFi8h/Ej9hPIMgqES5N9b1HpRRnux9qIXoC6ZPSul8E50O2G4V4rarJ4C23aU
 ntFMf0qVBTmC8O2UcmVjtkxNz7quS8qRXuOyBS8XERY1tB0c6RshOVf
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY1PEPF0000BAD9:EE_|OS3PR01MB9961:EE_
X-MS-Office365-Filtering-Correlation-Id: 9998e98c-e722-4097-f503-08df5209bd0a
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|23010399003|1800799024|36860700016|11063799006|261009223027099003|18002099003|22082099003|921020|10067099003|261021123027099003|56012099006|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	WREbdN4+aAgv5Bxb55Hov28I0dlVbsWXvWgFaPLReHO31RiIPH42uCACLrBnFDwh/FvxRs9Y9tLZjuRJuHas9Wxbw7rw3wf0CvXWPaofzIPRHe/d9dlyYuuZaJU+6tNUWhjb5hi7m+nenT8GSCaGSNunIGFYF+5NxkEzzqNqkrV3uoL8M6qASZrDznMZ2sqHUuNaBLIqWY4/pL0AtlwvQ17QrTxgirkB9cBrlXIzDcVh0SPB0BZ1wmaOEGDdkzpRWY2GaozgEUejVQr4+nBZFQAZkBEmrT3ioQHSmnCqCkLv4YA7RH4kXdRu3/aV+BkNuNQ4JtXK+vNuXgsQ+dR9pKl5S5WOnGQZOc3ihRn1Up0N7ijHK3PsyvAwXrBIWNneUxWEoNqhqxYHDa5eo4LA7fLX2BJDn0xq5M3JAy9rp/F0BQKFGYLGuLPPRiaWAds+VcKT0EZUmCTeuR1S4QbX6x8cwVYHEXbVkVViha3XpEXflf1Ya7Scjmdy45HPtkukWvdZ4+TVpPIMe4Rmjsn1qwj7HtuIS+rwxn2JqKYv3HNRhZxbPKlGKR6VElYRMWrDIJY/1jz5RnpUEfmfOLpf6RHgFqnCiRzMnP3raIGoykkLAd4Z/OJt9UvB0Ach3PtAEGnl8G2cAVEQowFiuVlbTngQpU3l2J78LWQWOi7mlioOGHN/oMy5lhWiiAX7dacz70rrxfPN2PHOJhV5ZZYBj3wXrozZTd1U8rP9YHOFvDUbT1BHvOnDYzGRWF6rmb9i
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(261021123027099003)(56012099006)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8wvhVVkdMgDcymY1pDOiA2eLETyNicy3UmBF8JwCj585AjG7tfkMvbp7qRxJtGMpbsXAhKSXHlOhfDyLDAmE/Zu2b7We43MMT4pTnmEgRLl/FS0WUIsX8WOrEi7IpL7nzv/XiscCjNSPDt/pU9X40cGrk/dXYv9Inb3pSTDQTIH52JVsgpzIOkdh9Gtx1E2tVFLcsJX2WsM388aiUlioieF05MmjvM0GKuE9XQgDHlKncuRzgvo6PAs6UAKh0wxjzVn9dmaFOChx+IsLVModtjdrBYU5AbDuoJwcxE0tKI5Iv7QC4z0aLsjqsr6R4GUvpRe3YZsKqd7hEYmghrMfwNatBZiK4gveIk5Ku20h4mqZpmTNILoh0zbaNjaaTzWKbW7IC+1AyDKLB1o1MKL4ugvcmtCX1n+85YzOlD1QNaYXCDzo4NcD7wct9qEEfela
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:23:08.9181
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9998e98c-e722-4097-f503-08df5209bd0a
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF0000BAD9.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9961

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


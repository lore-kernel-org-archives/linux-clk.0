Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816296;
	b=p/aeBXM/WhZpbNZOdSGJvplm7XAB9AXQHv8dvfgoLxL82BPpt3vdAZDOB4omkZEzvFIQ
	 3+7sKVK08R1segCdetHgIQZsJnD33ZVJ1M7T6b6InH3TlCk33w8XkLXa6/yrgjfuStoGn
	 82tPXrjSG8v/vhehZtkR0nA2RGSqtNrjcz6+2JKlNdKYOKKsxMFCH+Z5gEUXr+8pPAVCj
	 CvWFV694bB+CSP6G0ktVGsnyPgkXAw5wBCbUyNTjjGDaSvwedl/OEyGUFAQHVYAd2YFZO
	 SLwEefSbEdDxHM/Scb4E3eePo/U9V/pwr6M3So9+egvUzCE7woH/nWYi60Udw9F6L8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816296;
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
	bh=QLDljE9ZyhMuxCSxCAM/6c+IpvHPtqhaTInJkwxi5hk=;
	b=M4gbbtI/KI8VkzG6NkZswVq0zfGK6RMszyAn+e8pKSP37Q+v8WXzEkRUnNDtQ//3UXbJ
	 As5O6iXZBfj5eMaPtoYG22GO4gdn6Y25rM4K6B+LffouXhTd++eF3kT/L3HClfqIGgHHc
	 gseVhxvMDHFBUAUj8WD/Wbdh1iisgVsOzPksvWhFPO3KYVgvaf6uN3Z9udIsmFSlJ++lZ
	 daxFdw3dXJgM3Och88fzkx5QzKt7d8smJg4sBlSmthOYYj6PVWs6AVaqK6xz9hrXK9I0n
	 TtGKVzltLX4UpB+y70HVdEA4nXrwIJpmMrVtr8OxfKDslE6JwGdfwwIsu9oCVl3/jcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=RZCdM2pq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.50
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011050.outbound.protection.outlook.com [40.107.74.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49250606A31D;
	Wed,  9 Dec 2026 11:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49250606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=RZCdM2pq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C2pY/O0JO5jbmTQsYJhMHmavlBcmMz42thv85gox59bpPEuyn1zWFMS1FGnv9unwmEuVXF2BFrxdnHCYMivfbX2OTWgtnFi9+hGk5Ku2ur80qBJf5IPELKaK6CsQUofB8cpkAfzGkKVn3Z7rg5KPLvqB+/dk8tetak3UNa+Ks5CoxvwOHuwQeOFwLfksmnyqqpu8HPS3VACkPupyxaogxojS8ivi8aKYpVTaz8sRlzLdKJfZdgrrF81aazLIDx7etFzoFFqkRUX4e481VbNhe4ftbdfcrFIkISGta44S6eM7j0Bc3gWwbyS4bkaHZoR9HZrOrzqRBoGz7SeHFjvD+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QLDljE9ZyhMuxCSxCAM/6c+IpvHPtqhaTInJkwxi5hk=;
 b=GLO44W/eCManyGOkExIKEPYpR08MiJAurmFi7gVXpI+COXoZ2x/GTiaad0VKaSQZW2XHATA9mp3Koj5TgBGg/XWfVh+DLO3ll6LxrMLuqlfeqh/mwROlcU/QVYGw5Hva0UHgwYItURc8/IPZfaX2W8uUpwwZgrfu3BvBt/lv0mUWRi+2e7K/UosLi+/3wfmYfc1eW+dXaFADCUPcp99M8ht9wafqWKXLbB5wNZeiR6QBCeGXnWuYAaGC/+Z9SpIv01ScRzchKAM4jeQ5PI8G1S5j5NgapO68sZxZ2qCjyrpwrrXLUuouiMTNT4JocCD7FEsMSBPDaA3j49HULTqe2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QLDljE9ZyhMuxCSxCAM/6c+IpvHPtqhaTInJkwxi5hk=;
 b=RZCdM2pq/0FoFlJt6lLA92/hU7VACLdeSwRUJGPru0tkKdgwSxiFec7+6wtYAqdHHcgGLOigUD7UfAuiN9ShEmKnMaVgV2Am6+dmM4VpuGpj7BAl2JUaROql9CUzRS/Htv3g7p0DzAaDvmJInC79kiRTlCuswOcqCPBXKrRuvpc=
Received: from OS3PR01CA0060.jpnprd01.prod.outlook.com (2603:1096:604:de::11)
 by OS9PR01MB14010.jpnprd01.prod.outlook.com (2603:1096:604:367::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:38:12 +0000
Received: from OS3PEPF0000003C.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:de:cafe::a1) by OS3PR01CA0060.outlook.office365.com
 (2603:1096:604:de::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed, 9
 Dec 2026 11:38:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003C.mail.protection.outlook.com (10.167.240.5) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:38:12 +0000
Received: from [192.168.1.82] (DEU-5CG6192QFB.adwin.renesas.com [10.226.92.71])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id A3F733000224;
	Wed,  9 Dec 2026 20:38:04 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 09 Dec 2026 11:37:04 +0000
Subject: [PATCH v4 6/6] arm64: dts: renesas: r9a08g046: Add I3C support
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
Message-Id: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-6-6e3098ede5b7@renesas.com>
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
 Diogo Ivo <diogo.ivo.sx@renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816225; l=4840;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=pILNgjY+XWRdynN1n3QQMToQ4x99+JCx/okvQqaHPsk=;
 b=K6slW2w0BOX3VHwu68BrxI1yzI8R2QV1MLrIdHk0DkJChs9+VryFzuAwm+bAJ0oVDxJy//FaG
 Pa4RSRE+oBvBzEL8Cwyyzhu74v616dNsdbz++n89S6MNqNNEVHTbSaU
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003C:EE_|OS9PR01MB14010:EE_
X-MS-Office365-Filtering-Correlation-Id: 90896b5e-f437-4a55-5247-08df55e8e851
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|376014|7416014|23010399003|36860700016|11063799006|261021123027099003|261021121427099003|261009223027099003|921020|18002099003|22082099003|56012099006|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1pWQ6JU9DjnWCCuk6tnr4pY439v+8g18QgxiWlJ30sg7qU99UFrS7xcT6HoGztT7pkm14thNpZxEfSmMnXj6f0Yzyy376I4uUL9ZpUWASdixB67Dx5V8g3/sR9KP9ydksFArmRrB866/WvKab5YJ9Ysg4WZjVjOD7I0b1WcK4BgL0cVW9wG9HXkMQLGI/G5AqQCqpX634gzPUit35MmChsPz7Xu67t5QrO9VFsi5s1UajeZ3qxEBLWM3YZG9Wc1ud9WtaDyhtArKWrxqNJVnrcnGbWm1w8L6IRIgjkEMHwDgX91D9cqtY8axiwMFkzqE6sxBhS7Tl6swTMK/IEc+n7hjIQObD3kOl2U/kfvHcpEpg0OTneBRCyplXCI+Ht4zwOsQI99i9gKW4s1A4ZYZsbU4v1Wx+mwKG9vVnT4hM3DtPPM0NSWpZa436++G6/4aCFbkYbSZbI5dIAoVbst+lBQGP6T82qWkC5CktqPlZqhu7bra1PYMWExhJet634u4JVEyJ7uTtDP8jK7jFWnikpbgposHwlSt3pb6zTUk4QJbYWaRTaJnEhNHcM3hBLgeeIM5lCIyEQcoqVmHTdV3ctcWXx3ntgRbWXQ28VELQZyPVWtJJZVruo5lBKyVecRdnMtqe2aQTtALREyPDJ5iQeNC2Wfjso3aqFOeW3Kt7RwKytQJ+rCChGCMH2ys18jMw2OGlswQ8Mz4bHHcFeuUCXhehBGEGBwBB70OkmBnbB/JDgIUDSyodeX7LQcXthEN
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(7416014)(23010399003)(36860700016)(11063799006)(261021123027099003)(261021121427099003)(261009223027099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JSldeHEWdbw8cUAoGRH4VcIujEmlLFGrxdSvkLBOfuRafiMnubMmSAfAQMHZLpTsIWKFUf/Wi8rPtLPT3cO+ycPS/NLzijrQB/Y+0JMqTfarWmhdIt+6wQ003v1JgzfGn/DCUdvNP3d9666tY18kz54oJ/Ialra4zNwf/U6gQK7EOsHFB4SIt2TiB53yGwbe8fsa7SuRS/U1HpZiTzE2erfznriKS9lGuvTV+Mt/Q16AV0J2uUaH+xILj/idmoR7vrtlZhF0dKTheCNn8Ky4JkX1C/mZJX5BE626gceiiITzCWRG/f619Fd1lpTF6+ZfUVjZHidhcxSnjTki+HuYGtwCiHXtnJdH4UmXS9i7mDxilUmUeWydZkZAwayyOyfTe3GZFsK5UZWhfb5hYXgu6WrH+yM8+LX3j68u8vvL9YWNQumXF+qYiLXoyAvlWrXv
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:38:12.7695
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 90896b5e-f437-4a55-5247-08df55e8e851
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003C.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB14010

Add the I3C Bus Interface node to the RZ/G3L (R9A08G046) SoC DTSI and
enable it on the RZ/G3L SMARC EVK, together with the required pin
control.

The driver only consumes resources that are common to the RZ/G3L and
the RZ/G3S (R9A08G045), so the node uses the SoC-specific
renesas,r9a08g046-i3c compatible with a fallback to the
renesas,r9a08g045-i3c compatible of the RZ/G3S, following the bindings.

The I3C pins are shared with RIIC3, so the controller is only enabled
when the SW_I3C_EN switch is on.

The I3C I/O voltage can be set to 1.2V or 1.8V on the board through
the SYS.3 (I3C_IOVS) switch, so configure the pin controller for the
selected voltage through the power-source property.

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Changes in v2:
 - Declare compatible with G3S fallback
 - Sort the &i3c and i3c_pins nodes alphabetically in
   r9a08g046l48-smarc.dts
---
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi         | 35 ++++++++++++++++++++++
 arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts | 21 +++++++++++++
 arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi   |  4 +++
 3 files changed, 60 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
index bb69e5e3528d..7df7e80d1b00 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
@@ -661,6 +661,41 @@ channel2 {
 			};
 		};
 
+		i3c: i3c@100e0000 {
+			compatible = "renesas,r9a08g046-i3c", "renesas,r9a08g045-i3c";
+			reg = <0 0x100e0000 0 0x1000>;
+			interrupts = <GIC_SPI 354 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 355 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 358 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 359 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 360 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 361 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 362 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 363 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 364 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 369 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 370 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 372 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 373 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 374 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 375 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 376 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "ierr", "terr", "abort", "resp",
+					  "cmd", "ibi", "rx", "tx", "rcv",
+					  "st", "sp", "tend", "nack", "al",
+					  "tmo", "wu";
+			clocks = <&cpg CPG_MOD R9A08G046_I3C_PCLK>,
+				 <&cpg CPG_MOD R9A08G046_I3C_TCLK>;
+			clock-names = "pclk", "tclk";
+			resets = <&cpg R9A08G046_I3C_PRESETN>,
+				 <&cpg R9A08G046_I3C_TRESETN>;
+			reset-names = "presetn", "tresetn";
+			power-domains = <&cpg>;
+			#address-cells = <3>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
 		ssi0: ssi@100e4000 {
 			compatible = "renesas,r9a08g046-ssi", "renesas,rz-ssi";
 			reg = <0 0x100e4000 0 0x400>;
diff --git a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
index 517747aef36e..a924adb43200 100644
--- a/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
+++ b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc.dts
@@ -15,6 +15,7 @@
 #define SW_GPIO8_CAN0_STB	0
 #define SW_GPIO9_CAN1_STB	0
 #define SW_I3C_EN		0
+#define SW_I3C_IOVS		0
 #define SW_SER0_PMOD		1
 
 #define PMOD_GPIO4		0
@@ -154,6 +155,16 @@ da7212: codec@1a {
 };
 #endif
 
+#if SW_I3C_EN
+&i3c {
+	pinctrl-0 = <&i3c_pins>;
+	pinctrl-names = "default";
+	i2c-scl-hz = <400000>;
+	i3c-scl-hz = <12500000>;
+	status = "okay";
+};
+#endif
+
 &keys {
 #if !RZ_BOOT_MODE3 || !SW_GPIO4 || PMOD_GPIO4
 	/delete-node/ key-1;
@@ -209,6 +220,16 @@ i2c3_pins: i2c3 {
 			 <RZG3L_PORT_PINMUX(2, 1, 4)>; /* RIIC3_SDA */
 	};
 
+	i3c_pins: i3c {
+		pinmux = <RZG3L_PORT_PINMUX(2, 0, 2)>, /* I3C_SCL */
+			 <RZG3L_PORT_PINMUX(2, 1, 2)>; /* I3C_SDA */
+#if SW_I3C_IOVS
+		power-source = <1800>;
+#else
+		power-source = <1200>;
+#endif
+	};
+
 	pcie-clkreq-n-hog {
 		gpio-hog;
 		gpios = <RZG3L_GPIO(G, 6) GPIO_ACTIVE_HIGH>;
diff --git a/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi b/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
index 91b2d0d43104..5959e62ad7ed 100644
--- a/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
@@ -13,6 +13,10 @@
  *      0 - SMARC_I2C_GP is enabled
  *      1 - I3C is enabled
  *
+ * Switch position SYS.3, Macro SW_I3C_IOVS:
+ *      0 - I3C voltage is 1.2V (when SW_I3C_EN == 1)
+ *      1 - I3C voltage is 1.8V
+ *
  * Switch position SYS.4, Macro SW_SD2_EN:
  *      0 - Select I2S0
  *      1 - Select SD2

-- 
2.56.1


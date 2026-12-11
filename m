Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001445;
	b=axzl8kyDTn9z4cZ0xXglApp2NWBTkTKq/l1Pn6NTJrAagkrD2Kdf+zz7PUielBFw7wMZ
	 S6kU/HOuRlbdjt9o2IDPkZAf3yquQOXzeHCZE/2JcRmrIB1UnrHgbS4MF/HF685AuEi8P
	 aWk/1CZ73jI5YD6KWk5Be9i0cN7QksaXyQOabNqC3YXsA1JyCI9FbGZuBe7oYf4ZHzIBn
	 bPvvHMeL4ZgH6ay80rjIY874a+/ZPjxSo86T7EpFaqBECq685bw3ts19WHiJL+ubouad7
	 p81w3CoJcYadlP0l08cEjsJW4bf6Ah3PcKZpRkfH01izN34E5GWdIIiYrKeUETXX+zQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001445;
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
	bh=iwxjIFueQv5uNA1oE/1jQ2ngGI+Dv4rXUgClN4oXCFE=;
	b=MS4yIgRI6uv5rw+90N4WEWwekPHY1NrJy45LEY9nBxuo1/NMXhgdu56FuFiCK9HsoRfH
	 pyqvyOySeZzXFQX+plrv/cNwUkkxT+5t8wmKTMqt6ziKMNThJLOuK5yv0JaBHbh0Bsi8v
	 sSTYDYoNvLbFzZ2MfdUscBhxmYsUshkgmrLhnGX9x6Y4izVfOk2u4XNOGvrUZ7rTj9mzA
	 flPnltG9WZqW13rk2yd/E+Phm594nu8FjVoHbHSKFjYY00+qJA98eLMO8vLBTNCnv9Rwz
	 2vcDnLOCAjVnFrqhtFzbg0Ge9qAywCAFSuNKqZy6md8uKhEyoeBAyeguEjVwgxgornA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="d/VbcB4H";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.0
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010000.outbound.protection.outlook.com [52.101.69.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B159606A32D;
	Fri, 11 Dec 2026 15:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B159606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=d/VbcB4H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xWjIlU0/Qd5u370lHDvbETGWy7NDuraXjjy6I/6tVhLRfkrTee7XB3o1TlBSST/tAwNhKhyqcMuzd7Nyr4tVvnPCwLt2f4twRM+91m/65c4phVyNPrmIxluYwMXvF7rWNvllsZ5u4YZHv21N6zZI6JfSZ+rFIIRrlx9X0D0AYlF5BqCYyQBuunK+SZc1uHX9jCm9ZtQedBoAAdSvr2JXO3SX8XNbNkuV3y3XKowkiWsdMAKzzABgYEtlUZTyEZEPqv/ogG+3MCsHDiuDModNlhqt42NuA/kPLrhB1GGy7FdxlsERT8cdcopvc7J2sVWtXrCG5Ibtbo7HcCCiDKZ4lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iwxjIFueQv5uNA1oE/1jQ2ngGI+Dv4rXUgClN4oXCFE=;
 b=HPCiaWRK4BDEXFz6NviCiIfbyTrSVx/XUH8EyzdYysQHFGng9k4HHGZu9UMEM8Kr8bYrMZNeHP5N6La+fTAEnL6n1/lb8breJz/Ts1sg8GW0trLdx+4KRCcb/DW6bP6/+zhLfQoO0KGzsaZaTqwKDzlbjfkyR9UgLHLjzq0odGU0lUDG3tpzFwICxUgoC0xVrqxL4EO3Bm+Kkn9Q63+VgKSm0opQWOBinqVIsMZbARV7cmihgmOW6ZLwh25avNy+e3hyfzoNg046J6qsw1kg9YBdx3NixwaO84N6kUI5GTZAm/KI4c8uA29lEQZaa3vdTk4VTZaTw1RuMX7djY0YDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iwxjIFueQv5uNA1oE/1jQ2ngGI+Dv4rXUgClN4oXCFE=;
 b=d/VbcB4HGcIk9vp+io+uHECejdjYdTB6BZQrbmf6C10707pHN75rxwMdx6v+tCzHm4axriuLnDq85EehqZlmHgvEtqOJ1Scnjc26vbCNVhhGGeQK7KNZWuaErjF7oSbNQUa6PTQHWtOtjXsLV+AZrId04NFNmzZkMyQ0cteSYh3iMUjX6VzIA36tWNjg2/kJkDmcv85BTHfzBKnMXmHw97U8apFtSk7otEE5DomFPoZlM31b92D5Y5TbZpGePkvR9NboJpAhuOEpgqsqXsKKr5viV4sXyTnUiX6vR2EbhrGyfFuvfoSpsYK/GdeBNLXRz44m+CBmTEDpo0i2THnXTw==
Received: from DUZPR01CA0245.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b5::25) by MRWPR10MB9810.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:501:83::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Fri, 11 Dec
 2026 15:03:59 +0000
Received: from MAD0EPF000008C1.eurprd05.prod.outlook.com
 (2603:10a6:10:4b5:cafe::96) by DUZPR01CA0245.outlook.office365.com
 (2603:10a6:10:4b5::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 15:03:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008C1.mail.protection.outlook.com (10.167.241.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:03:59 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 16:05:19 +0100
Received: from localhost (10.252.7.191) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 16:03:54 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Fri, 11 Dec 2026 16:03:48 +0100
Subject: [PATCH v7 5/6] arm64: dts: st: add LTDC pixel clock mux inputs on
 stm32mp23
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
Message-ID: <20261211-ups_mp25_clk_syscfg-v7-5-f7b709d9eb76@foss.st.com>
References: <20261211-ups_mp25_clk_syscfg-v7-0-f7b709d9eb76@foss.st.com>
In-Reply-To: <20261211-ups_mp25_clk_syscfg-v7-0-f7b709d9eb76@foss.st.com>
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
	Gabriel Fernandez <gabriel.fernandez@foss.st.com>, Amelie Delaunay
	<amelie.delaunay@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797001424; l=1062;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=QyRvk8Ad+duS2yBqpiTNOtezjJPyeiGNsUFBB3YipfQ=;
 b=NOpFNTrXEdcgdEPv09FiafIzDlAr9z68LFjgR4XkjBPFI50qs1URdv7yKzvHP7FCwWc+JC5e2
 QPZ3473P5rxBn/9h3Er0HN8R95H0ZrlufjjbDDngo4S2SXQCK6wQKXG
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C1:EE_|MRWPR10MB9810:EE_
X-MS-Office365-Filtering-Correlation-Id: c2030fae-7a19-4653-9f57-08df5797fc32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|36860700016|82310400026|23010399003|261009223027099003|22082099003|18002099003|10067099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	2dmyQXc5OpfrBUeQ5viMdvUkLucVP08IiEk+UBDZOQVHhZ4veDYhvXSYFajrw9RaEvQ5wwYxDY8EXg0lRUl+/jBvSCIuc1GgoQFwZHLWAM0Rqsk2xxTRWYaKHV3igFAn98QypZoETmnTxtX7Y0JGToIUEsvY7r5C4X9iX7bw3Vt+qAzChaQ7z2S/L4kPssHfdYmiH8aUW8RUb2HQgiqcwzlrOLRmm7or6EoFtDJkxUAAET9gARPc+AlfVy/izcZ8+hyfoB/EP/zi2Bu/Gu5kra6txycaQ7NMN1DB/fqeh7OP8FLQsVMVj/mS1RSarX8yiYPvq7CBt74RQWOJoR2Mh5PmOS6f+JaqLntF9glr91FlveeyY+4KJihesh6+js2u7p56ALDD4z0SiaSrTriTsgP8NZx96iXU9CD+Kx7jW6+18MZK6j/T6aqWvL80hJJ5y0HTzhZkfIEpH6R19DOS8QzXtg7tGBu+Q/0pbi0QXwaytllBKsRQOHIEPAx+VkOuZb6u5XVQW6/eQaU26SdTx0TjWGtYRgwroLv6sJlFwjBNvML2uk3ygOQhLPCWzVWJAwzM3u6yiDuJI4DKFR38Dp083LHvtAViaIGyqmxhaQR5sGcETHgTLPMZ7TTFqfxixFwg6nyD88GgdCZbXsnoSvg7tXPgrwZ7v46lD6xQblCcxqCZuWMNiCcNiEe1rSf+KwbqSq70Be3kamVUq3jUdQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(36860700016)(82310400026)(23010399003)(261009223027099003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mczktoxgAP3gDXfIpk879vT9vUvdjd+A1uz3vetWfGAi20XByFk329k1Epwnj1JWkAML4jKPqBZZwbJJMAX87AJz1+ApkrVJl2sBzjuO6JV8chC3pb1nA+XMZccTSdeeRQ2HbClLeyS6w9WW7MnuCgjWDxqEq+oDPt9JhQC0O9JTcW+WTdtDWSRtBDXTtCKXRSpIRKa0u3Sq2aNIaHd65rvGOOfbY6e9/OEZKyUNWewsYEnRQ1OBoeGwxm6qHlmfNWjy4Xv3edDrMETlzN6Lt2u6E5ynr7gyZ9q0pNk28ybg2evfRLg4eAb7E+5cG+ch+d94yB5UbcQ96o7ph14gE0zpnuthKEQwfnT8TXwVwXYm9QvC//EQNsmnD9sn1X34ElhV+8Tx80SrIiLWQE0ijL9Jr2mSs+8KpHavqc5/qjThVM6fQ1onkZVoU69rUyRu
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:03:59.1565
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c2030fae-7a19-4653-9f57-08df5797fc32
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C1.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR10MB9810

Describe the inputs of the LTDC pixel clock mux in the SYSCFG node of
STM32MP235, which is the provider of the LTDC "ref" clock, and add its
SoC specific compatible.

The LTDC of STM32MP231 and STM32MP233 doesn't use this clock, it takes
the LTDC kernel clock directly, so their SYSCFG node is left unchanged.

Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
---
 arch/arm64/boot/dts/st/stm32mp235.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp235.dtsi b/arch/arm64/boot/dts/st/stm32mp235.dtsi
index 7a87c344a4fe..a3423c247df5 100644
--- a/arch/arm64/boot/dts/st/stm32mp235.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp235.dtsi
@@ -32,3 +32,9 @@ vdec: vdec@480d0000 {
 		access-controllers = <&rifsc 89>;
 	};
 };
+
+&syscfg {
+	compatible = "st,stm32mp235-syscfg", "st,stm32mp23-syscfg", "syscon";
+	clocks = <&rcc CK_KER_LTDC>, <&lvds>, <&clk_dsi_txbyte>;
+	clock-names = "ltdc", "lvds", "dsi";
+};

-- 
2.43.0


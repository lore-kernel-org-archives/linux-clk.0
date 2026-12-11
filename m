Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001442;
	b=w1BZ2SUCOPzE12vnWsgf3LyOYmumPkhShJu7jXIR9XZVWJ10iw9zQ0WpE5mBGM9k/oZw
	 yJBQAxs/TEc9Gby5LNS8AKKIV1crLxszzl6imC6mFDz0CfL4uri4yyBYKOOIMYn5e+Vfi
	 gxR0bonSHsK07yvehJdLOnmO4IycDyvUkWWWgqeDI7sXZ3bjZXXlCCnY6kdFPio3x92n2
	 cZy24JKbCY5UvhrQCk3iB1qj0H0o58CtL8P4vMiRpCBbAaD9HdhM7IxvdPiBGfQO7G/P4
	 r0weRGJuhLYbti+F35dZnHnE2PeSgigbQ7JX6OVSa3Uf3ssXMD3+5aQVPe8XUZTahZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001442;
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
	bh=Jl7aF7UwtlPmMXkcrso0wUFENFSadm1QiuilRpvQw/Q=;
	b=GahFbmXqr5tkN8EpEehT24rT+FwdJ2XHrCkRvOqtAdY1hhX47N9M2OVl/4+kXbYWFE0z
	 09R0jmYVkFp+45tKl00OMtExWImKG1lnLD9LB0a5rchIRfegNSSWizD5j+xuHMiSyNyWX
	 n7ohvjT9PLKUcHNWlUfKC7UcJhQwCgeO4KIsR3t/J4M8EJD+LXY5J8CtOHQ/iHK+KlpsB
	 vOcCFP2HtJhWFnS+3VRICqXLe8Ojx9sX6cI4a1fAMjhatxw1UwLeArY/s3RuaqJXh4tfU
	 ypzdUzXaamBKJ14AUONhJjYFheuySaWbA/g6ZfNYCjacGboWS8uS0iBvjLW9M/rTG8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hFWPUcos;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.45
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010045.outbound.protection.outlook.com [52.101.84.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327D8606A687;
	Fri, 11 Dec 2026 15:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327D8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hFWPUcos
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z+MYQHnQWM0ednvSBPDA7tpXWaIeW8AcN5645rROrkvrPvBkGQ2fTluLz1gd+YhVkdU54RHbryczg/+ftPh1HrA8+P8kaP14HJG0jMAj6Puk6r47tgqAaqL+CKYjTV4g6833PF8XCLzRQu0GUAQmTqbNVWoqP7pWi8Do7OnvurVOJzq6+bwnWfTqhSCrLI1U5+9RICAlF8Pe+ttPMi5nLjdVSEspEilX+c9Khg1ymPcMuJ7ZG+bA1mAqFLJ56xJPs/x2OzoarMUca05j43iSCZnz2U6EP7+DAzQygjhz7zYVbH9ZS8/5wBsl5dPMhSg9lFIvMnsrSBiUaDz34KYhyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jl7aF7UwtlPmMXkcrso0wUFENFSadm1QiuilRpvQw/Q=;
 b=RByM7HyKkE9hqGI4zV8HFCQaBY45zmEPHFPP+DfWYbAR7pGqapJfsiLrloW7UEZSE3hRCglZuQ+bH2E83CGJ98ZXzheYs7RLy6MWyT3s5Zx4fGra4TrTPCREeWmgraaRTf7L0yCZso6LX52M8GXvdQieUY4AprU4U9mHD8nMruK/6+sHeMMHtVjJ1Td9WOc6y1POdQuUBE7Yw5FnJQAuj6W8oc2+xEm/nvY9g5Rh9Uf4Brgspib2Pfr773fqv/coztpNOoWMt14EOKIbf0n9M/fCWWh+TmH+oISDUy4Hm++dWoxwOKS8/lwhrEmGjkMkWXKYYcWSLBxSAKSyRcLWpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Jl7aF7UwtlPmMXkcrso0wUFENFSadm1QiuilRpvQw/Q=;
 b=hFWPUcosCdE5pzkmVsnRrrsLiEIoe/CXQeoOr+WPiBB7/1uMhpNmKzApVG2Y8WEHa4uWcQ0W2vv5UxXaL91gST0CcFg1Sv7OnSJfBQOgHCwcCflS98uAhAlOWgayxsRWBrwNdvDB5NYTZ2bS2LxejWgNjn77LUYBmJtgwRkSx5gTDKTQ89KgKv3DfsYuJGHc+VIbvroF3hTLqnGT6cvKF4IgyuviL1KFKUIx15SUo2dYO/XhhglxsdVdJywVOlLm4hSPGRNFG0ycilH8wV65CS2NnQKEiLdBsg368lQLJY5R7YWFvrzxTa11Y506ioxE23/KAZ7r6+s9FmFBNghDxg==
Received: from MAD0EPF000008ED.ESPP292.PROD.OUTLOOK.COM (2603:10b6:140::319)
 by MI7PR10MB430971.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:290:10f::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.2; Fri, 11 Dec
 2026 15:03:57 +0000
Received: from MAD0EPF000008C4.eurprd05.prod.outlook.com (2603:10b6:140::1c8)
 by MAD0EPF000008ED.outlook.office365.com (2603:10b6:140::319) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11
 via Frontend Transport; Fri, 11 Dec 2026 15:03:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MAD0EPF000008C4.mail.protection.outlook.com (10.167.241.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 15:03:56 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 16:05:07 +0100
Received: from localhost (10.252.7.191) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 16:03:55 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Fri, 11 Dec 2026 16:03:49 +0100
Subject: [PATCH v7 6/6] arm64: dts: st: add LTDC pixel clock mux inputs on
 stm32mp25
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
Message-ID: <20261211-ups_mp25_clk_syscfg-v7-6-f7b709d9eb76@foss.st.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797001424; l=1147;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=tR4Rqrlw5vuxx8P0/L9MKBeltnaDmeO5PU2JD72EL/I=;
 b=SYqU+aYncw9vCfF8C8FjzACmKP1e6jUyueo/sPs3pBr+8bSaLkfI9lLXUxmnZilOo702ZbQne
 Y/FlMiaUXcBB1uxdGoxTJa1y3g0fmWYOZTYuVL4tkvZYBy7tPSW4C1L
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C4:EE_|MI7PR10MB430971:EE_
X-MS-Office365-Filtering-Correlation-Id: bd220704-a09c-4fed-13c8-08df5797fa99
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	3HO2Q5B2LPQzxBWuBG74R/W6TsELoifje5x9H7cbVHkZfoTp03F8g76ZWdND8/UfjsoxmJCNblSjfQTcCfPUp6ntkXFcXQUsP+PdDvjDipfgE+Kg29GzllhfYAX+WHaGTcxuBG5+GgDTx48ac49XzzBfotRccjXHyJorUMNuDE+L/n3YjFQl8KTgimkeGzu85DDuXNcddtdoL8LswBQLuzV58/itZp+xg/xjiv4TRsfY8U3iPGq+okFeVZAn7nB2G9N3h07lV78toG8N4oUFRYocmbbG01S/cJTJIb4D7d6HyigbvQT4KUwGZCrRwwk5c2nWK0LVNkKcIdG/chJOvZfzedLuXSGidA2KmPnmmQy5ubpfBPGkc/tX8ovxjG6I8oDIEXbskCXPlxkMofgUNKH3baxCbo/Ztx55uCaS6qGbsPz4243mRc3QTKbp+mtzSZsAiomuNlXoxRlYJWfXXE199UgX7I/dqVim+CBkxDHFRVzXCnPi92cj/7KeBVaviypHbglJn3ITIKYgx87diY+WQAlzsIx9dUnC14foxql5SU6X/DjKicLoE2FXN3ui2Tn8FS5iy4avqYUg0om9Q1EnPMZFilS+kweo39zlaMlpWAm47d7iHYriW/XNNJ2al2t5CMuYu0b5kUIkiZ8pi8siyBKuY4wNkiQ6ol5fgnlAXh4imla7iCJ6Bac8XO3NI4qUK9Qkf3ZBHPtcldihhA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YgIHUi1f/VPGRRjH+XRQDa9fr2Omcx/dlGryyyzquSwhACFYdscDlfw6m0C8HIBTJEPxmAJnnp+kYS8M8Ah7vS5IJlPY6OU98STH710wQPBrDp9iOgBR3I3WJPUQmG/2QP77B/Xa6s40fAHuob8YsqbiOsenRX8YBTVyXN4WyY9t8m+bJxvWx96Pt9tRMeYxtGEvqE61UZFQNJoJFGQLefkctOGVS7TExt2lCDR3SlfZH9Ft5DTrWJC3rro55q7Qb16QCZQUv01kGTXyhlLr9e2M5X1nWSp3nVvWUwJ8AeVynoKwXON1hS1nAzG58O9H45kiBHompW6NZVLQ/gDCacIu8bq+HeE7nQT1t9IZvf+Yhjg6Kv5ASYIAIm4E6RKmIU5wLV2/lO2+PDaXDt7k/zwjBdOi0EjWAtZwqZeIbjFCb0cKXPaLUlRoZv5UsdUl
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:03:56.4756
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bd220704-a09c-4fed-13c8-08df5797fa99
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008C4.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR10MB430971

Describe the inputs of the LTDC pixel clock mux in the SYSCFG node of
STM32MP255, which is the provider of the LTDC "ref" clock, and add its
SoC specific compatible.

The LTDC of STM32MP251 and STM32MP253 doesn't use this clock, it takes
the LTDC kernel clock directly, so their SYSCFG node is left unchanged.

Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
---
 arch/arm64/boot/dts/st/stm32mp255.dtsi | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/st/stm32mp255.dtsi b/arch/arm64/boot/dts/st/stm32mp255.dtsi
index 7a598f53a2a0..4d4d100d3f89 100644
--- a/arch/arm64/boot/dts/st/stm32mp255.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp255.dtsi
@@ -40,4 +40,10 @@ venc: venc@480e0000 {
 		clocks = <&rcc CK_BUS_VENC>;
 		access-controllers = <&rifsc 90>;
 	};
-};
\ No newline at end of file
+};
+
+&syscfg {
+	compatible = "st,stm32mp255-syscfg", "st,stm32mp25-syscfg", "syscon";
+	clocks = <&rcc CK_KER_LTDC>, <&lvds>, <&clk_dsi_txbyte>;
+	clock-names = "ltdc", "lvds", "dsi";
+};

-- 
2.43.0


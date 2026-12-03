Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317920;
	b=u8unEiRMxYjb+jUacG0E5Eo697oqm25yV/V4x1dhD/bbLCbjxqmpAEn8MMyuT3N7o05Y
	 JBSgLLw7G/BmI1m0lzkYg+v68e0w2K6Tpo0pwxe2PU3t8pZfumkqoKzbUFoZyMvjmk87Y
	 YIR9Q0UfmQsCxlSLa/txlym/Exp6OGwHRHIP/qwL3X2oDhM/I6HqSv1DvKtlZSdGoa8zT
	 EKSPWw4jV+ks8gUl+2lrkS/gzN+N5eEpd3jqvWhwF+rUpk2Tj5XYnbGRwiJVagm4veRoC
	 d5XRdKbjgS1C79ky4ZH9hq3kj09FAm0IbxmbQFYxwro+U2aUowUyQJEc8h+76CkX/DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317920;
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
	b=t3OmHpMTfTMJAcghsDkl+hgx3FBkzm5D7R58OdOsEuLTlEQL5vFIaxIFFCJnK+bnGMnN
	 IWACw2eGc94H5gmDGMzC/gQO/NeX3I8qX9Ox1L9ZTNQjckM55od0Ire1SkvYsYccDqaAi
	 toWColmyPQ0G4Ix9iEVVirHqXSoSZUVfz0XdQmLq1DaBLF/IO2zWEU2GDF/H3A8gvqJbj
	 e4ERZJCUZ04movrTArxejRxIiONeBj84dEF/M0KREpHtRHuJyDgTxoL+eHAgdGkWubYMK
	 bLCq0WCBiQnmS0rvq5WQbHXnVcZvnUXO/Dtjmqd/wQ0ltZhIiHAeWKut513ItbtD1yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=TcBiNnnQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.14
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013014.outbound.protection.outlook.com [40.107.162.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE08606A32C;
	Thu,  3 Dec 2026 17:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE08606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=TcBiNnnQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c6bT2a3p4DqKhvF07pZyq4INtDz6eI5wJqRcWLGb2N/yUSs0i4KKn2azTbmR+kZwnoE5V1lYPmGdRL/fQHcxFf8rAKoYMS3sP4F0X+4Orf14xZ1bOxeBs/Ch60DMJxlAiZJWA4dGeGbILoI+gS24ZI/6Ajn6T/x6xLCPkMyD2FGsBKoj3wuUR82yLLbW7ExEvjxqfE7zbJTglErsoZy+5oQ4oZ7SV4kAg/xeo+PL8ElKJIfF+UkZiireQpstK+truGxhNFbOoINgrWaYstm77Ga6EQLa6cUIrYd99b6uydRleaQg1E+Kbsa+hzQL6DseSS+ERqUhuPvgQPZlda5DMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jl7aF7UwtlPmMXkcrso0wUFENFSadm1QiuilRpvQw/Q=;
 b=x2q+cQGMoFC1k2W/6TiSzgpVwymJhIo59DLvbpJTSq/mu5Muk8pXljsJJPjdSPmUKifVd1sjQVgm9SDSs/EVyoPlFIrJaj5MurawWfg6gij4QhlU/dRX02zxmmcaOUly+P+xTOsufcUTzG/3s3Mz0Z8CKAXVeQ0rIa1twRp1ZvhPz7sMgwqsA6Qq4yDV0pFdd03eQm/E/rGDOk2BEwXhDGhNQa1I3lcTBRc5dGzfaUHHJz6sCwtMdw3g8PExwx4PiTa+uvIIRSzqVWlv9bc8VX1r7R/RjmB1n6lV0bclpMpLDpzmseqakM55VQ2B5ZDW09thuVDxA0CGHPQqXf/yzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Jl7aF7UwtlPmMXkcrso0wUFENFSadm1QiuilRpvQw/Q=;
 b=TcBiNnnQ5KRU7UAxG/MsfAw501H/zkQdLTMxFoSpMSkoGRrowMPOdcR+wKmqTai3XQwUIt6V2Ra1PGzW9k9VMxMtv7OA/QY1rZqJ1DDjIAZHBNxUrATsOIFxgf6L5Pg1qoO89+c/PmCvRlenBYqNc1PIBTw5g/B2VCL0c2SjuH/lP9fzT/gXnzhy7mLJWqN/Fae1WCj3PCFOfVeBDP9KxrbCI+LZHXTmjBnLnNXvWU5nJ5boAhk0AEwd6473mYfimNgebYEr6JtW/cstGlcNSJOPrh6wLCGbtfbksxZCRtbG6NlnyGYOSoMDOrtb5u6PLLR9DPI9Jlvx/ptxVLLHKQ==
Received: from AM8P189CA0007.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:218::12)
 by VI1PR10MB3261.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:803:13a::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.6; Thu, 3 Dec 2026
 17:11:56 +0000
Received: from AMS0EPF0000056D.eurprd02.prod.outlook.com
 (2603:10a6:20b:218:cafe::67) by AM8P189CA0007.outlook.office365.com
 (2603:10a6:20b:218::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 17:11:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS0EPF0000056D.mail.protection.outlook.com (10.167.242.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 17:11:55 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:13:15 +0100
Received: from localhost (10.48.87.14) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 18:11:54 +0100
From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
Date: Thu, 3 Dec 2026 18:11:43 +0100
Subject: [PATCH v6 5/5] arm64: dts: st: add LTDC pixel clock mux inputs on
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
Message-ID: <20261203-ups_mp25_clk_syscfg-v6-5-76d65d1b811d@foss.st.com>
References: <20261203-ups_mp25_clk_syscfg-v6-0-76d65d1b811d@foss.st.com>
In-Reply-To: <20261203-ups_mp25_clk_syscfg-v6-0-76d65d1b811d@foss.st.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317910; l=1147;
 i=gabriel.fernandez@foss.st.com; s=20261013; h=from:subject:message-id;
 bh=tR4Rqrlw5vuxx8P0/L9MKBeltnaDmeO5PU2JD72EL/I=;
 b=/8aumscPHAbLjrerWHkZ+dZEOyWyVliI572TrvhWV6oieqJQlJUrHBH/+Ps5rv6ISZo/+HGwD
 S6Lt209H5WiDovX/po+t02K1YialYq5PFSDiGoXcL6DPYAgE+BF9eqQ
X-Developer-Key: i=gabriel.fernandez@foss.st.com; a=ed25519;
 pk=BVZE1QjIfcrviw9RyyOGQGGsg9CNbaxyjYn9pAlkNyQ=
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS0EPF0000056D:EE_|VI1PR10MB3261:EE_
X-MS-Office365-Filtering-Correlation-Id: 386f936c-b27d-4b56-4de6-08df5160885f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|7416014|376014|23010399003|36860700016|1800799024|18002099003|22082099003|10067099003|56012099006|11063799006|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	F5loabbF/BQi7gex5cMlBMSC2zuNluUGz7jGd5FJgI2mBQaT1N+sEipz2I4xkeVU87pU92g+13YlRhVlXtdRNDA5DFaK0DYtT8c+8Zn3tVs5kv9hYfpmQZ2XQ9rroIVJ1uFSDUmnASYCGjxSMHBstWsv/tj2gXNomtYwrl/7KEJQpqEqpHAtyGnYuGSlQREEVS2UpJ5+OiotfSKGbGRGTz9WRyIMCM0Rdr9UOlBvrkwazicGjR2UU/39hQdF1/Og712WZ3akTBO9XvHI5AOcd+ZQ7nrK8AD3Ap9vBwhLvK5tvPZVQGvXFlxZHUerksh6kHIZKpQghkXu5fe4UQEUoN8dKqMHcW0QyU2kw7i2VU6Gr3P5ziWyRlNIv6yoov5Eaz+OW6dqEPTupSnMywiJrXRDW/i1ewXgj9eDXmQp6OY0AcvybyO5RP63zb5xs2akYkBJI2CfdV3BfcaCd83HpnpAR+JZIlaMn8+Nhz2h46kmXjGagq6C/1MZ8XHojL0fFokbVMY3b2j1zN9K94XQcBhK8+wfu1QOiSMOC3QeTH3IU66ujGuEUevZ3vkRJkpIDoV296vHFn4jvz3RyGSqNUqPg2ptEEAeJwN0ZFsbhTY5OxNhVefGdYkEP9LXyc8OMiCREjyaZ96LsPTx4KXXTA/shV+NneST1wKesl+qvpUh/eTU2di0p5cYMfBvECL1TtDsuM1whZJVVJNECwOlvg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(7416014)(376014)(23010399003)(36860700016)(1800799024)(18002099003)(22082099003)(10067099003)(56012099006)(11063799006)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	r/wVUPlUFQPeUKw9ktV77VRIj7TqkVyV/MXqvaFxPiwNs4Ufa3hvWW6HZUWePmgOfeGsdvUWQTvYVNSVDfBwmepEOY08assMMPz9LtFxAGwxb79FcGznvH4ACUAjsJzas9H9oO0Jt0Mdmfoh7JNkBcbstwVD2u8nJ7/TzU8qByVW+wvBcmXhQpCc3MrFk7Jz0SUHIaE1bi4IJ4vaewz9QSHNSiAJsNJAB8uO+lHTCM2Jx/mbrJRs+CpM2ianKG3EcQgBImebuupVfukLO/xQZ+svS88jSfqYGY7ucQh950rz8tMNsPTBxrALp9sBiFtpX02d4iA3OlcKXr0612tKkhkldOLkryWPLCKBATaMmDAsa2EolVuXKMZ+1HUp8I1/oFvi901udKJDt44N+71/ZxA5RxgkrovP5NSu4Uu6C4WkHmI0yDlPIRLnjQxT8DYs
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:11:55.5712
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 386f936c-b27d-4b56-4de6-08df5160885f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS0EPF0000056D.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB3261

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


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796292313;
	b=BXWPEZxTY34aaVCjgPCfM2Fdr16GXPpmdu4Dsifjl3nAIu/yNAEvkdo4dqjpgRU615St
	 n2tDYujWkElSAtd8whdcoh+yYJgcfTOV/SUtCK/U1HruElcmJnZUCB9n6de6y1QXcbRfP
	 gxgdnFyrTojBChQHEdMpavJAWgo69osKnhGAQOHM4Jz8z4fZf4aEm4lowGDoyIFoeVZGg
	 qONJKDSQHkhcL/mIJ8SmNyBZ3WBdyTHL37C9EijhQXIKZaHfLNXBhsh2rAs+yk6viYszK
	 FPpcOaUfcbu5C+IuxvXIWyC43hLhtABaDc8OfO0zC99YV8YpNUHUkXC4SAq6pmoNmaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292313;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=0KkiqBgUL8PJ8e4kRfepfL0NJXmLOkqiXOJc/1lxfhk=;
	b=2/SRS2iDd9S2We1d0E0AiifzXPJqNeyXeBnqzcQ5aohx9gjt4RdK4e2ryEv42p+eBdnp
	 B4ngfo4w5GG8iknLt8OsL4r5Ncw0Qw7CJsGTzcbwPF0HlTwIGMrTzwHUJnXY2b78o7GJk
	 2ylQd4I9zDoJgj6B/G3Hl6jZSGZrpG2wFX2ahmlQX20eIj/gl+N4G0kMmgeCFl4yOFSHq
	 pBEExm1R3jPkcsOmL3gIxlsmnvXAiymEPFMtsxmnDtyijVq1T0Rx0bzc6dFFEfG6xEXjI
	 bYMWTG1ASmben6R7f7P0jMvyQqRyZ9V9P4VboI8KHEe1wD9Pgr+KcVG30cpJZK0Jm7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=c2XsI19W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.57
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013057.outbound.protection.outlook.com [40.107.159.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E94C606A32C;
	Thu,  3 Dec 2026 10:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E94C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=c2XsI19W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZmRxyD/3xhjG6gNbBmB12viyMNIosRQes6SVQrVpzyBjmS4nVTGnDJfku1VsAIduZv9mxbTzgKFcBWJ4SuFdLXRgtfLmFFwaTNDBlRZ1xp4YX0k0cwxQXGPZM8BRw+NW8m+3iEMq7s65IlwiB/BK4RLnnZ8ekUrVkC80Sn9MpIkj+sX1agqj9MVWaFca7ySBfrgi/wswoGJtmO4DKViUbqBJqgxFzmYWVbLQm7aTPxJcLb6IP8rRthTIwxXpEycKQVuoQd1/rbXvjS63NeNcNc8rHRpSND0eo3DEUjG22VBBZg1T0fgIHPtd8G+scVZF0x9swmMTnVA3opMZCsOA5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0KkiqBgUL8PJ8e4kRfepfL0NJXmLOkqiXOJc/1lxfhk=;
 b=KlEXbGxGYOJBNoCTplAndMbRCzii3rTRAkDapgPE74hKJtKGQRPATraRXrz3NmLqqozcS0TCqo4LNlbuFYj0Zb+Czg70cpcciySJ+fx03VJkdMKkYRzKHCTH5YwmitZKQq3MtxZn1SzzRN+Zot/2ItNdyUUXkr2bghYQ+B/ygfco1Oju+9xwOmuFtjfJ+GrRPzFm+zvS5laFFfEqaIvvAzWisKiFMqBpo8P6zkNnO+bB9aplhQ73FZK45shz59V0rO5sWXuWtOSVUj8bZGsjuCt7X9asNB3uj9ebkUmwml+xVZ6dUJ5/n6F2ayprwA3Oh0QfYXJr4U7Q5qoYz6hKGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0KkiqBgUL8PJ8e4kRfepfL0NJXmLOkqiXOJc/1lxfhk=;
 b=c2XsI19WDb4YWYz4izHnU1AtefzmBUJa5kDJE9+XXAZLH785lAOuVw2XzTVIpbjWKfZmMGWAA31YvPDuF22aXsKUg6SThcJ/NaTbGsdBnmN4D6uozz/KUFNqew5wBQ0FF8qIgo6tNAODv4WsMQBzVaf9HtPj/zV8xGm0xLZ/XSRCi3giW3rj7FFopl2Ju3ME+YQ7iTtahga8RHMSdGJWse43HsWruRv7BoNgP1zM964PCa1osk81ymXw7gPlDTXWiQMeX8gNgzkfx6SumWrk4+me1yLx8belnk59Vz5lUbVkw/fv27x1k30nrAOhldemkTe7ckxFFoqe35URqJYqTQ==
Received: from AS9PR04CA0112.eurprd04.prod.outlook.com (2603:10a6:20b:531::13)
 by DU0PR10MB6274.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3ed::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 10:05:07 +0000
Received: from AM1PEPF000C1AD5.eurprd02.prod.outlook.com
 (2603:10a6:20b:531:cafe::67) by AS9PR04CA0112.outlook.office365.com
 (2603:10a6:20b:531::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 10:05:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM1PEPF000C1AD5.mail.protection.outlook.com (10.167.242.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 10:05:06 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 11:06:13 +0100
Received: from [10.48.87.222] (10.48.87.222) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 11:05:05 +0100
Message-ID: <69d80521-0fce-4f3d-9435-d013b671fd3d@foss.st.com>
Date: Thu, 3 Dec 2026 11:05:04 +0100
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 5/5] arm64: dts: st: add LTDC pixel clock mux inputs on
 stm32mp25
To: Gabriel Fernandez <gabriel.fernandez@foss.st.com>, Stephen Boyd
	<sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
	<jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Christophe Roullier
	<christophe.roullier@foss.st.com>
CC: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	<linux-clk@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261201-ups_mp25_clk_syscfg-v5-0-aaf559bf6c15@foss.st.com>
 <20261201-ups_mp25_clk_syscfg-v5-5-aaf559bf6c15@foss.st.com>
Content-Language: en-US
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
In-Reply-To: <20261201-ups_mp25_clk_syscfg-v5-5-aaf559bf6c15@foss.st.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD5:EE_|DU0PR10MB6274:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c65fadc-7f8e-4dbc-afcf-08df5124e83b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|7416014|376014|1800799024|4143699003|22082099003|18002099003|921020|261021123027099003|10067099003|56012099006|11063799006|261026121527099003|261009223027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	aDlN+xhlXQ5ti554uKflYwUNJA7ZbPR0J5vrMzZI64PZVKg3+5l2zc5CE1eBQ8e+4F7Bq3ElzDr2bRnpxzd3843LcY1H4DjpsF4lZL5VXiNtB5c5iOQ9Buc6vicBQSFdRSf2AfqLCSKl0xXAXdLZCczz+SffRyPNymmbnZEXT1plxDCOEtlsNASHtG12wgVnwtYd4hPNA6IEAHosioh2j4XU0zIvOeLCfEDzN5Ujq2nOPBhGjtuJkPhpd33qOusf5365iwt8W2A0zXV+EsxND2WqRm5mL8JwKd6nfb1IFaMxIyZsmYNeiSHhSXXm/dAO//OvtUEyJPEqKzJxFhSglTYvwqY9NfgQ3flIaxtSEz2tNzrBzTr4EWwZ8BOkvN/+bwkBBz0jedPHnJ/f97dxawErZVuWN6qEJbYX4vV+Ae8rA6o6cgOMbgS3G2iflNB2LWoDmV5P+mF0XF1ZVegac2c0BkrYJsOVJR4YNqs0xO5yBvX1HSJvjEg0z1FdZGqWVRXCf2ey6xavb8/tiWqx3DVLHS3HDgFAje7DLh8LWWlr8lqnkRM8lGQFXujQfrG1qmIWe5aTSlE71G+ybn0QI0tcDS1/bWsFA0vFYSR2E82ff5zfzebexyQM3jmBmhF8u1fiwUmC4ta0Ak09t/nNqVBsya9anEPt9NaRHZGRaxFv5kqLRiUAXrtLhppNtThzWlmsdlvukbzSsA2eC5WmpeWraHBY1u8PrSfK9RWLRNGsB9sac5OYJDB3S74H8Lmr
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(7416014)(376014)(1800799024)(4143699003)(22082099003)(18002099003)(921020)(261021123027099003)(10067099003)(56012099006)(11063799006)(261026121527099003)(261009223027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	S97TeVy509l8EtW4ybwKW1aMXzxG6fwoulLRgUyPiYC8lkYRp30E96hlai0hzgnxoz/tCa681SK/73+oMk8j3sdwgWLMODc6TbRDPljuKGqTsQAzXF5NzfI0ZHzYP4ekzJkeO7AiZBny9FkHorPx1UznIGlgHEnfbuAR9PtaJG+BGqJj9pqMZTPgd3IvA7c9XrtrSGallBHUvr6y6nkWZ5wZFFCfcQDpxIRrGbZUY02o5xs04Ii0orCGjhx7suApl3JhmRnxFHpkqZKIUxp4uBn3dSTBdAUPsKcK5NA5WeJm2w5mp8lWN5vnwKzE8aBJvS2VPd7/nMTcojK/51POcSnu9fISc4/bhGMdTWQ8UH3rYB6zsvnRQFczpRS/y78zzsM7k1vGu8ofO2tufc7r1BsgQoINYFC4pxTc9Ra9H8zC2TrDIkDQ/Pqufw4ZHsdl
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:05:06.6015
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c65fadc-7f8e-4dbc-afcf-08df5124e83b
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1AD5.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6274

On 12/1/26 09:33, Gabriel Fernandez wrote:
> Describe the inputs of the LTDC pixel clock mux in the SYSCFG node of
> STM32MP255, which is the provider of the LTDC "ref" clock, and add its
> SoC specific compatible.
> 
> The LTDC of STM32MP251 and STM32MP253 doesn't use this clock, it takes
> the LTDC kernel clock directly, so their SYSCFG node is left unchanged.
> 
> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>

Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>

Thanks,
Amélie

> ---
>   arch/arm64/boot/dts/st/stm32mp255.dtsi | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/boot/dts/st/stm32mp255.dtsi b/arch/arm64/boot/dts/st/stm32mp255.dtsi
> index 7a598f53a2a0..4d4d100d3f89 100644
> --- a/arch/arm64/boot/dts/st/stm32mp255.dtsi
> +++ b/arch/arm64/boot/dts/st/stm32mp255.dtsi
> @@ -40,4 +40,10 @@ venc: venc@480e0000 {
>   		clocks = <&rcc CK_BUS_VENC>;
>   		access-controllers = <&rifsc 90>;
>   	};
> -};
> \ No newline at end of file
> +};
> +
> +&syscfg {
> +	compatible = "st,stm32mp255-syscfg", "st,stm32mp25-syscfg", "syscon";
> +	clocks = <&rcc CK_KER_LTDC>, <&lvds>, <&clk_dsi_txbyte>;
> +	clock-names = "ltdc", "lvds", "dsi";
> +};
> 


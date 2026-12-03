Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796292276;
	b=NhfsCkn6xcpj/WnjSsPYTcJe16wKkIMRusQ0kZ0TntMAoUFSYtv3VbQy6n3Y1+d9eN7s
	 Fase/1oZvsUHkACtrRz+Tmnt1VR1PVIy1aBao0SQjMU35oqs3F9O6jdFWMJQHPB3BBs6z
	 AEl0lJoFWBZkPzC3Y+QhZnnRyAeuoZgd/EE4571VkPN8PV6SKSAmI4blDSLxAhBqjQcvI
	 9g+1+gPPEVg3HTBF8oBR/B70ApsdwIj3FN/il2P4WHgzB+036393p4FTgJBBOJD7hQ1Dp
	 GpLZnzyO8KuafMLMmJUf7de0ewmNDSi6GT8pbezi5TF6JvFq7/Ig0tWpEmbEBhbRpEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292276;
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
	bh=MHlGrold8IP1QKyhtWxpZTaeVoI5PGGRKtdkDRUwXWU=;
	b=Iodj1depO2tjZSdyuyL0mcolPFzV7W/ihodWYSXaa99YBShETyrLDNmQdbp6RPU7xsci
	 OuAklK8e8wn2IXrVf4iVvVWIwttrNgNfJgz/OgE50lyRGbyVSJhPI3I8zt2yJdBTVoGNM
	 ZjFTxjr8ZKCC2gaAccAvoYzxbguUzYuCuyyq1eBwn+FY2b3ChqjqGRlFsTF2q4TSwKAQc
	 WoMxuA57ao5PKsPE48OD3GhM+nII0h6/Lwfu0teNvcnQW57o2dGZmIwRrdBT9+U+hjwDF
	 ov8FdGcZN8PNKyNXcA9j7k1xDNxcQkZ2Tk0D+BFWbrQ8qFEICoW6i/zLZAiKYOVwyNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=EU3gMobV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.47
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011047.outbound.protection.outlook.com [52.101.70.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3F6606A322;
	Thu,  3 Dec 2026 10:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B3F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=EU3gMobV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VDAUq+5UY8DGBH/ldE5vPSCVxhaW+gOcDIcoUyiZxeY3J+itm/HiYbueS3/HJOwx0r340Jv8HAtzmDr4HZ20oCQNQGMp8UGCEN44U0bYfxR/QwCLQKGDPHBoVO1WO0ajOMxSoy7+oSD5LTC+2uwHp6jaapwv+UOJn0SAtL0O3se8b0C4TBQ+fFycwZp0Sk5bUrdbGqFfCTH42VCG2MVsWJ+87z875PmTMUFPYtjQEMAFfg21pUv1od2QKiTv+r43lG8gfHonh7u1rLBZfpKFe5DmNiuqfyiosdcWXm0ZfwCCl3C03k7hqMFsL3gr999YBxr5antZ/Q+QE3NGi9L86w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MHlGrold8IP1QKyhtWxpZTaeVoI5PGGRKtdkDRUwXWU=;
 b=XAjTcH0FqAU4RpuKzHhlinparvCVns0TLDtUAX+t7t+IY0ynW14mv7qBTwV8nvMwzFji2sHIIdJlWX2cL94OrddQ+pGLwpksDn6n4dWuAAU2vEe1JsT28ePnBrPK1VXhX0JUb/7v10GMLfxEOQTdXLLgWffxKHhDWg8H5uZZWtByo13GfLJxIN/Zbf6BbsxaCYcsrpSgmHkxQJ79n3MRSWGC08hVgjkTQB4j3I/iq8Hu68Yoo7QCFkl6ORwxh9qmvvkHlGi6b/7qQSvwMtAP/0du389e4vO08HigBqggZ/YD+0JZGISasbPuv1mSqjZOoCg6j8em1gaK5jeeGrYkCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MHlGrold8IP1QKyhtWxpZTaeVoI5PGGRKtdkDRUwXWU=;
 b=EU3gMobVU/HgwS5tgtmPLRxNrjA2fUBcO3I8hSMWwcgMV/w4rpgHjeCKPmmvMgZDcM/0upFaP6G0MWfll8hY/H6kkWzmB6zUDxSPGBfhFmCNzrZE8D8O/xrL04vjiEkiCla/iexV1H+ZNACc35C5X6UDHTmzcthErUDdovorQ7cF5htlcA9qI9XB7zM2h1nKQrRo+lRLdaJ3uzUUeT66EIiO3CcWTAvfxf8xWRHO4Pxp/C9jNUgbuXOhYhj0R8t8G3FhNcj8suzN3SidYbiJ97DHIcOoVLsrZc+zCsctI9BQWuHi/rwiEykAADg/YstMRpIbNSL/tpNPd+XhecZMVg==
Received: from AS9PR05CA0269.eurprd05.prod.outlook.com (2603:10a6:20b:493::15)
 by PA1PR10MB8548.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:451::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 10:04:33 +0000
Received: from AM1PEPF000C1AD8.eurprd02.prod.outlook.com
 (2603:10a6:20b:493:cafe::4e) by AS9PR05CA0269.outlook.office365.com
 (2603:10a6:20b:493::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 10:04:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM1PEPF000C1AD8.mail.protection.outlook.com (10.167.242.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 10:04:32 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 11:05:38 +0100
Received: from [10.48.87.222] (10.48.87.222) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 11:04:30 +0100
Message-ID: <32ae9ea0-d325-4888-9c78-8282cd6c3ea7@foss.st.com>
Date: Thu, 3 Dec 2026 11:04:30 +0100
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
Subject: Re: [PATCH v5 4/5] arm64: dts: st: add LTDC pixel clock mux inputs on
 stm32mp23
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
 <20261201-ups_mp25_clk_syscfg-v5-4-aaf559bf6c15@foss.st.com>
Content-Language: en-US
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
In-Reply-To: <20261201-ups_mp25_clk_syscfg-v5-4-aaf559bf6c15@foss.st.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD8:EE_|PA1PR10MB8548:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e565729-eea7-4a81-8764-08df5124d421
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|1800799024|36860700016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|921020|56012099006|10067099003|261026121527099003|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	v67wEP9xEAIHWpS7yL4ZoGOMhF35uwqFvh2avtnbYQdpvM9nS8iQghde18s5e/tmBO2WlrZpw3muR7orC8uxAAXbe3fTVtKL45vbGKPulxHBYp+itxIAUmhjJcLA+PeBLxDgxQQ1E1MaQddrzh8y6pCZV5JaCJnNzGqr1vcNX8iWcYmC+88IkzIXnWTmcu4Pu8SHhjMuK77BaZDcWsDz58bnPactPmN42UN92V7dvHdy5SboKCNwVBcucU0AAHSR6f22IgPIrYMTeOgniPK3FSSdQU5H8FGcViTfrhgY4o9cukBwvRIpaZY6Yl9A4LL3X1UPIbuqiQnw/F5NadH/Q+PH3B0a8Gvw9d90l9SmRhkrjSdV6ceq5In3xGiAG8OfNCeTGKpquM5nbkMZgsCzHdbgW7rQcURimUIVfEfcN2Q97mibBj4B6GX4EFK6r2COOsi+o0r/hSf3opYI4EUhejRPY3LZYyEV1g09CVPker8ylXvZdBy867YnhP4vxu1uwoG9k/vynmNsJdYnwWxuUuXlujzQo7kn6V0+2tI2rq320wbkvRMvYHAZ2xylMsrTKWPUo7CyoSM+uhIVy6mQD1HoQ/6a+7aL+POK8JpL3hxWkZ9DdmQekHypmI+uASNl0z0ST7N2Og9Z1W45HAfJ2Ip2K6zm4RSpth91ApOW227I7K1cKiBACx5YY6ibzyNWXV+C2m+ps7rD0WytyATQ6X3YEjfF29zIaap5cIwMiMeSb/qKGr/oStCfyE0f43SV
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(1800799024)(36860700016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(921020)(56012099006)(10067099003)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vKEnZib5YjLFA9qFcPpxQy3Io1gEYIGs43/XLz4FBiCYo/2JM7TViR6RaKpnSBuG/Shzcto+ailY6lehGEFz4Iq5/1a1Srw2qXiQIQwTyJG/+xypaiOIQC3wTUyYSdV0knjj8EmmvUxEhAVqexI1Oz0sS1li1ovNkJlynpSMFPlmYq03pZVtDfHAboCYfyQqOjAm6u+eUbX17cgtY7HkHLuBClgbMl/rw9rc+KDcK2WDu6aVeR3gYVYJY7+XgBDiDBwdbdRs1MuYr2f7uyzbTGI7fVLlJJIPLsJIhFbzOSaFZzf9cTCBU6oP7Y+JDv0cOJwKX1+URaPJgzOUjBwC9/ua3U8vYJFAaFWFUrIgagdH7zgiaZM3dPIg/tx0ozB9o/XxPnMI9TGfGGsaioCLs08Qxwq7IU7SE0Has9KSYZNABInVZBEn4Kgt/aOPRPgr
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:04:32.8732
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e565729-eea7-4a81-8764-08df5124d421
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1AD8.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8548

On 12/1/26 09:33, Gabriel Fernandez wrote:
> Describe the inputs of the LTDC pixel clock mux in the SYSCFG node of
> STM32MP235, which is the provider of the LTDC "ref" clock, and add its
> SoC specific compatible.
> 
> The LTDC of STM32MP231 and STM32MP233 doesn't use this clock, it takes
> the LTDC kernel clock directly, so their SYSCFG node is left unchanged.
> 
> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>

Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>

Thanks,
Amélie

> ---
>   arch/arm64/boot/dts/st/stm32mp235.dtsi | 6 ++++++
>   1 file changed, 6 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/st/stm32mp235.dtsi b/arch/arm64/boot/dts/st/stm32mp235.dtsi
> index 7a87c344a4fe..a3423c247df5 100644
> --- a/arch/arm64/boot/dts/st/stm32mp235.dtsi
> +++ b/arch/arm64/boot/dts/st/stm32mp235.dtsi
> @@ -32,3 +32,9 @@ vdec: vdec@480d0000 {
>   		access-controllers = <&rifsc 89>;
>   	};
>   };
> +
> +&syscfg {
> +	compatible = "st,stm32mp235-syscfg", "st,stm32mp23-syscfg", "syscon";
> +	clocks = <&rcc CK_KER_LTDC>, <&lvds>, <&clk_dsi_txbyte>;
> +	clock-names = "ltdc", "lvds", "dsi";
> +};
> 


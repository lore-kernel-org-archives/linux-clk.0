Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796292088;
	b=ROjh02kKrJSPM/ZA1SEAL+SqWZWC5ih9NQ1cFJSxWYm3kxU4yd/bZSHqylOiLQ+6QTHN
	 SUSt4iA9zhFaV5z406DcRDE4h+1ou/KPVWD0wCqTD29cjjqG2RhXCYbrjX5jRNyC+0JJS
	 Dc59ewuI+B8i6KYHk4/YdQrK3AVUbPp9kipHvbvGBN53+dUJSNMCF31/qZqvPzcXSZEBu
	 ljRs2m0wMXsxC04cIuVSN3v7qcS3FnAMQyUKyUPFRIfjcKs5064DQHDYayBrG0kE3zsa3
	 oiy3qOJV+566pdUIueB0KpQ0TbXtvRSrZjzeDUZSjDJ6eV9+feV7c1b2Vkn7C6Tcc0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292088;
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
	bh=i/9Bx40DgXACW6VkvtuQDPhLcUIbMq0sHOAD34XQyL8=;
	b=PtexwK51Y2NSODjqNDwdjbvC8PeycCshwtn2rpfytVJjyKZmlSZ0YDPafl4w7yfXSI+i
	 pVwnmL2sjQz6bCMeGcVcyWgt1r5ZFtZ5Kou5abeAv2nkHb523GQPOG+2bA0GS3tMDaMNL
	 vZZLJ8u5F05FRKrZG+qzamtMfbjAtpsaDtpq1KxVwPh4TAfRKxN+EFHxt76TQt723qr+i
	 ssYO1QBaiEIwYwWpF0uw0AXU2nnEniPJu4Q4xEXErgmHra3IHt51Ie9cfnWBMITYr7kRr
	 z8QOaRLiMxXniR1XySD4pnMB/5lJwArBGccHhzSsEkCGGZgV0Zvf0yPSobwcIu4h7xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=YIJRe4fj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.24
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011024.outbound.protection.outlook.com [52.101.70.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE6B606A322;
	Thu,  3 Dec 2026 10:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE6B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=YIJRe4fj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C6/CBv54VReUmL8mD+gLqSd3OuSy62LwexiE1xaOa53IrpP2xFSW8PJKteurjR+/fGWZjU4qFUdMYLeBEZ5xT6SHZmIUTD8KnqO5yNBcrPs1XqanbZq4+nNYCxMbevvXe40ZbAiopVdAjxdJ4biyVX6/MILi1CWiRogSHKtQtTEyVpCSESRPb7254MswtHTZnTceAu7h0RRNKBdw/W/pN2k+E3kDPD6j74p1t4nzSHRuYLmqbrCXWOHXIJL9jCqUbxLQ4vr4CHLU8CH2Fft/kvJFoveEKnQXz9iXIh1sg0vBgZq0uY2xpVSlkAp+fR3h3AyLvZ8IuMcgK2/Xw8JGTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i/9Bx40DgXACW6VkvtuQDPhLcUIbMq0sHOAD34XQyL8=;
 b=Uq6HBHwm0RQPxWmiaZbu/0sTF2Xv8liXVsr5UH+Bpx0nwN5P3yr/ZBnBZdQVeXxSt+vVYvbE9m9zjyYJHakKHCAD6olhHXW/7LV1ph9VUyKM2syiAG5m1jINjuDWEyXEi1H6TNLHAypQfXqM5WcrMYtwoBW/dHW7/CdgKXbIXCGfOM8T16e1qDrBGiczMeYeGm9REVS2SYsYpQqraBgoW98Mum9Abe9r6CSkWZr9VOpIuDuT0VnSiBEfEtBNpvg02L8RpssyiQxPIuwqJlKI2jUbrKonkPQK7vMHM8LJ5JjzwfJbbbARuEwtTT6ZTrDjp5NT1Dq8tvaEDTTwl6aNPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i/9Bx40DgXACW6VkvtuQDPhLcUIbMq0sHOAD34XQyL8=;
 b=YIJRe4fjUFqgl4rMXhOymKbmTB9TR+Gio74acONFyy32dw/IvGiIQrWNv9FISOmM5jHjpRihxvQN0EktWGuW21hHLOR6rzlvL4wRUADKEaS9FAxgvFGiH7UYPNXtYdPcQ2gPqY7ri588F/HzDV219W9YAppb7yHf3057z0jzCd6pfMsHxaksQ0SFDImOkA9+9jv6SzUlTzYJ2sC7ZHk6X7TYOiqJzbyfsveGKSvnyY12VAfHA92x2vknvj36V3pBFVXo5ijWvu18T8DRloZJeq4jDL1v9yBdfN3I2E1g1vZnSC4ZdjUNOoRjrflzw+5uG5kv41nJarCl9buMAppSVw==
Received: from DU7PR01CA0023.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50f::20) by PAVPR10MB7235.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:31a::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Thu, 3 Dec 2026
 10:01:20 +0000
Received: from MAD0EPF000008B3.eurprd04.prod.outlook.com
 (2603:10a6:10:50f:cafe::26) by DU7PR01CA0023.outlook.office365.com
 (2603:10a6:10:50f::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 10:01:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008B3.mail.protection.outlook.com (10.167.241.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Thu, 3 Dec 2026 10:01:20 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 11:02:39 +0100
Received: from [10.48.87.222] (10.48.87.222) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 11:01:18 +0100
Message-ID: <1f8c776b-1aa5-4e47-a234-d012dc1e9641@foss.st.com>
Date: Thu, 3 Dec 2026 11:01:18 +0100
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
Subject: Re: [PATCH v5 3/5] soc: st: stm32mp2-syscfg: register the clock
 device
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
 <20261201-ups_mp25_clk_syscfg-v5-3-aaf559bf6c15@foss.st.com>
Content-Language: en-US
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
In-Reply-To: <20261201-ups_mp25_clk_syscfg-v5-3-aaf559bf6c15@foss.st.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008B3:EE_|PAVPR10MB7235:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d2257f4-e06c-46b4-893c-08df5124613f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|921020|56012099006|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261022075727099003|261026140227099003|261021121427099003|10067099003|261009223027099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	3mTcYSQgqLl+sCyc+6p58eBghuVbMt0r6E9H6IPgVeR2bkmxoBccc9kK1DIVl1zwzePEdwTnh1+IpnX6EungFhp/m/kc8J3qG7kGUrGhcC3IqLTVlldk7qauMYlcKjyf6sYDwiN8nCMJbCkzERNAPsvfuZip2zYcNHFysF2m2uWCVGGhRwQPXQETLvvRffUy/PQmlftOP5uftITAF3YOjBL5RiWr/9urRo8kVMtrXNFFSC0AtPvI9Zk3C7tl6Go/+PzjuGVyQaWgfwiQRgNaPOocQxI4m/6QBHGdha6rXPZhgdBZ1kE7gQEjMZBWfwN9iQwkPTppQ7+uRDw8gESf5+LRbm+d0uh9ircGP4IoKX/HZhUOPSgeegtsfg+xEKrM3LoAzw9ZyMQLYLk+d0isjGfmTNLGIC41JLFpvWSUshCoL/gB/hMXGu98ONPpHse8OjP0g1OIfVJkvqbFb8NU8Mnic70tw/5CgSUHmP1UBdV4juD6htK2E8UaawsXNGq1KrLnWbrjU5LFBGocmjszQR7ChOkjrUjQakhpewXGk4680Dax8LcZ4uM1M27CwvQBgpjW96SnigA94HDBTMONS00lZTXsE6AOsBzwbn2hgF/t+2Jq/5woMZm/Gv0QfbHIaZ1lRKKAbpw2bna+6FFs95WS9zF8FnX+MbnW08wUQrUD7bb3IgvvGGz+cwBpZoN2Sv7abq0myf2A/Wp0ZjR3sj9PL5cT79K0Mml/Py/ZlSZkIe8UB8ss11lVe9B94Tkd
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(921020)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261022075727099003)(261026140227099003)(261021121427099003)(10067099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	o6ZpKSjmDVfTS7/Y0hBIz+Kdi3Cx7otLoDFIeKLe3gpHNTBw0Z6vRCN1ZEPnbe7t8zm1m1ib1X7UmcvoMs1igrEUZbHg5+/PBXyHackabkxKPMpDnys5KchDsapQ3UfLaz8DP7S7y1j+iStWzQiaSJfcBEGnG6UOPT+eIAOyQgyWPgEgpBcxtIp+7eQhXA/s8j40V6xzF86SYYO7bBukK+uSLYUuEozXwL/t0u+5+60442XC8yWy304ffBZhZeMJnQS/wzzSeYfYxY8ybrAilEiJIM5l8Umb9VRlm4/4s1d1GZzI8VGwIgy8o/x4CLTnUsVU2d++JSx1K8AaQbd9xGkggMf4mrXN72eDsQa8VU8pOO8VMQjQwf6cSUr/C8xBggvOM9n1nlFH5pNVO6zVyNJ/SqkwqbSAXZYQcA0gTZ2dK6ojIT60XpRnLS9m9HAC
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:01:20.0921
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d2257f4-e06c-46b4-893c-08df5124613f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008B3.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7235

On 12/1/26 09:33, Gabriel Fernandez wrote:
> From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> 
> The STM32MP23x and STM32MP25x SYSCFG provides the LTDC pixel clock mux,
> whose driver is an auxiliary driver since the SYSCFG node is bound to
> this driver.
> 
> Create the auxiliary device for the clock driver.
> 
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> [gabriel.fernandez@foss.st.com: create the device on STM32MP23x too]
> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> ---
>   drivers/soc/st/Kconfig           |  1 +
>   drivers/soc/st/stm32mp2-syscfg.c | 19 ++++++++++++++++++-
>   2 files changed, 19 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/soc/st/Kconfig b/drivers/soc/st/Kconfig
> index 2a9d6a77be45..62bbe8c63238 100644
> --- a/drivers/soc/st/Kconfig
> +++ b/drivers/soc/st/Kconfig
> @@ -5,6 +5,7 @@ config SOC_STM32MP2
>   	tristate "STM32MP2 SoC family support"
>   	depends on ARCH_STM32 || COMPILE_TEST
>   	default ARCH_STM32 && ARM64
> +	select AUXILIARY_BUS
>   	select SOC_BUS
>   	help
>   	  If you say yes here, you get support for the ST STM32MP2 family
> diff --git a/drivers/soc/st/stm32mp2-syscfg.c b/drivers/soc/st/stm32mp2-syscfg.c
> index 770321a4a6f7..f77f41e38d97 100644
> --- a/drivers/soc/st/stm32mp2-syscfg.c
> +++ b/drivers/soc/st/stm32mp2-syscfg.c
> @@ -3,13 +3,30 @@
>    * Copyright 2026 Marek Vasut
>    */
>   
> +#include <linux/auxiliary_bus.h>
>   #include <linux/module.h>
> +#include <linux/of.h>
>   #include <linux/of_platform.h>
>   #include <linux/platform_device.h>
>   
>   static int stm32mp2_syscfg_probe(struct platform_device *pdev)
>   {
> -	return devm_of_platform_populate(&pdev->dev);
> +	struct device *dev = &pdev->dev;
> +	int ret;
> +
> +	ret = devm_of_platform_populate(dev);
> +	if (ret)
> +		return ret;

Minor improvement, return dev_err_probe() here?
Anyway, since the existing driver already returns the error without 
logging it,

Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>

Thanks,
Amélie

> +
> +	/* The LTDC pixel clock mux needs the SYSCFG clock inputs */
> +	if (!of_property_present(dev->of_node, "clocks"))
> +		return 0;
> +
> +	if (!devm_auxiliary_device_create(dev, "clk", NULL))
> +		return dev_err_probe(dev, -ENODEV,
> +				     "failed to register the clock device\n");
> +
> +	return 0;
>   }
>   
>   static const struct of_device_id stm32mp2_syscfg_ids[] = {
> 


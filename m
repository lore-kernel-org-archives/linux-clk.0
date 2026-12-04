Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410131;
	b=YRUJjm3GoYQRSyX6xagnnhDStoItb/CDabK/F405Z+pYeoKmcjYsY+zi32EfFmj8U/v6
	 8Lu8GIGh1uSIJmX4YfG9aNBXBbkgvbhFfFed5ZnIVnkxo467Eh4O71qYssC82abRJ1uNQ
	 AFEWrKMwdrDBQPf+dUJYzDWj0wrR8+qIGB1iluiFf5HbDe5gamc2ZGd3O/NRLqvd2NqzE
	 2lTChJaNFU8z32wgNvr0qCzPfeGSe7g2rjwx9hA577O1Re04BKyjK3KZ0o8tc716/BvHj
	 q5PVc3SNzqGHIaPiJGOuTtbm/srnhg8CJOr3qMac4E6g4F7BK4hZioNiW9u8nWxkvuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410131;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=qM2TyjIdqgQsTUtDPIP3FzaahYtmRPqQ3nXGoSrPkvw=;
	b=Da3I55dxJSv/iznHysDNGp5lxGqFigpNIx1b7t6QHJd4G8GdA8MiZLTqRAaRa1IfXrOv
	 ZxKNJqyfp4NOLtDmloPQmhhOdtwxSh2w0PtGppm8OZF1hlzOZpYyFo8cJhIhbiOjNa2GL
	 kSKgx8hegmCPuj5i6wCY4vHKRN0ag/0XIOq7O3WvrcLSznzB6GdJy3AkYFCeXBeP3IC6S
	 KHGjgaz9sGlIeBWQ726Nukgy2/pbxZpUESsJ8CgfHSAdzyqQy7GsWRL3cgFWZzhjqbWAg
	 XKVKabjTr1v5zCUaIHGNRSry9YCL4ox3yzhKLGfi8GHHJVh6yGIEG6fpcjZMKEEil5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=VLwarKWv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.7
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010007.outbound.protection.outlook.com [52.101.228.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D9B606A33C;
	Fri,  4 Dec 2026 18:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D9B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=VLwarKWv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yn/6Fsjj03xwLvjaQ0bqmqpqUgOjCwBJrim0NxcvXzvy2n5H1kXdOQBhKLcqi0Leq7lO9uDUiBlx8C/KcHRAH4CDkZfJaglHDtyyWM0j1DCsWTUfWtiQEj26wFxqOkOdzTm7CTR+pVLK8D12k8K8a7SSGHju2S6TNA6Xn9IEmttIqSzwEHuHzDhdPyAepaVvy8s6j4vguupGokvjWDms7KPBYt+PbHZozgv/I6XphtXKRCNyXIyPFNXKsEqVxTnmTxK5LtyvMoI7/mY3sHPWiQzV18APoFMY5qXw4lynPdE9hSU+SYM9D7WvCzq3PDEye/vtzBQ5yc9Cj9CCeP/Fgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qM2TyjIdqgQsTUtDPIP3FzaahYtmRPqQ3nXGoSrPkvw=;
 b=ibm0A32NAYt/LjRVduV6l33Jw+MoMuTXJ9IDaVtBYxmh9+/PWx1l+uapEijjhh5OIbScZeOZYfozCovqUqzeVWo5twsirpIIMrS+LYwHcm6dZSc5MYWrGfL9BXSUiXUgXRd4Hwo65s1MXM9u7taPIZtAQo/EIMofNfmfkh47jd1zDRg+oOZtyFwNh9tjIeUhaYkJjkebE8p9LfKeisrdtbfDTgCk7GXV6db1+dnVlDWvl94/aX3WEh/RDRNEe2k+y5omy4qy7fvnKFpMa+qcNbzmSMKM618irwiTZPnmR/vmlZ1yctaacoLsJy6n3Ju8As6CetiaUwgG26TsuIFIxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qM2TyjIdqgQsTUtDPIP3FzaahYtmRPqQ3nXGoSrPkvw=;
 b=VLwarKWv6h2tlYNjhaL7l5AqZ52DPQkBuBRj1KYoTU9pOD+lS1we7CgEhEyjQDgcfGoAgg2xEVjxUG1bHYYR9Sb54HHZiaKuES02vd0RLhXPGAfQq0h91iBm1WKMFkSV22poesX2U6/xfevTbmSLxquD10nxJMD89PPHg2UMhPo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11) by TYTPR01MB11012.jpnprd01.prod.outlook.com
 (2603:1096:400:39c::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:48:47 +0000
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4]) by TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:48:43 +0000
Message-ID: <6656aa2b-c9eb-45a8-9945-36f42f2c5803@renesas.com>
Date: Fri, 4 Dec 2026 18:48:35 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/6] i3c: renesas: Fix zero I2C SCL rate on pure I3C
 buses
To: sashiko-reviews@lists.linux.dev
Cc: linux-i3c@lists.infradead.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, Frank.Li@kernel.org,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 wsa+renesas@sang-engineering.com
References: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-0-f502c6f6947d@renesas.com>
 <20261204-divo-ssgrlpcsrc-2966-i3c-v3-1-f502c6f6947d@renesas.com>
 <sashiko-outbox-249892@kernel.org>
Content-Language: en-US
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
In-Reply-To: <sashiko-outbox-249892@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MR1P264CA0146.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:54::7) To TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYYPR01MB15118:EE_|TYTPR01MB11012:EE_
X-MS-Office365-Filtering-Correlation-Id: 587f27e4-81e7-42c9-c770-08df52373817
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|7416014|10067099003|261028144727099003|56012099006|261022105027099003|261026140227099003|22082099003|261009223027099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	BNNTcEvg4q9SFV5GYdygeGJvH4OY4mgrfD6CwFi0is+S6rLEPXMJCtHhz6oZtRf1yBAwRKcNmFjX2N9aXIU7RZb4YsDQyybSWeRRPaoqV5OTZKyZHgAugaMh+BMdluhfo9jKhdraBndAboD8ZX5CqT1KB3P0b/tKBFclHe3jiVaTqi6o1IsxKH3hw3rc1DlCwr0sM5HkCJ7qoCbsdPh2d6JVWGU29JgnDEjAPxzi6cUh5hwP1ulUxxHxUEBKL7M4cTRmcmsug7uOkxlBFRAnLplj4Wa15CMqZkV0OeF4MSCIADgset/WhfYF4rzrcmPqeMIZt7ZerNNgXvFfiwEvDkpx8g7Q8aeLmmwdDiIvkFyzxdK/YK/OaFrQ6wMojTZcw0El4V8hRd8l2w2Wj8ZN97L/KdfrvozVx7yDzGJuT6BZBV4mCE0Q48KirFoJh/VRscJekcgGK295AX2I2k2aYULBu9DpoaQ+P9Yjt7l8nax+A3MwpPz9j1Qs0004oFSiHL6Q0Xd0VFZ9emEd6Bta56/UBUMLjTiaM5Z5gOm4EVW/ybEW6ZxKJAu6Ql2U9YRu5mdZ+9fgfRZA40CQua7QrL6yfSE5YJNfECXbSnoZV0mN0rithypCuGlYraDQdZJiBbUqbZXIwz2kYrTiq64AVsH4NnRUXUD6rZr/Fi6Z4Pg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB15118.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(7416014)(10067099003)(261028144727099003)(56012099006)(261022105027099003)(261026140227099003)(22082099003)(261009223027099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bDN1U1RaR3M0ODZsRUNGdUphVUwyTmdQYzYxK0NtSmZ2N2tBT3BwaG90QkVX?=
 =?utf-8?B?QTdkNE42cksxUEJmNW9NWGNBRGtPbVc0aWVlQ25IYnZ2QlZkM2s4WVVuUEpr?=
 =?utf-8?B?VUxSM3NscFpjU3Z2NEFqSTA3V1JuVUJSN01jT2dLeU5jakpQV1h5amRlKytO?=
 =?utf-8?B?SERSR3VlcEhGN1dMUDY4R0N2cSsvbW83UlJ3T2ZzcEwweEVjYmVsK3hjT0h3?=
 =?utf-8?B?c2ZvRHFwZ21BamY4SWNwK0puaUpycFZyUFlmM3RwYjdOUEJkRHFNQmxnUUlH?=
 =?utf-8?B?MDI3WStOYm1kbzBBNmVOQ2J2ak03YUZDa0pCbXR6RU1NbmJ0OEZKWEpMVWI3?=
 =?utf-8?B?Z29VSVJHQzBITFFEcXZuR2dXWHMxaFUzQlM0OXp6Q0F4OU1YRzdLT2R4ZjBW?=
 =?utf-8?B?aHI3dVRJTGVGYXJCRjZNanNVYUYyRFI3bTBFWEZNZ25GVDlpak5BaHcyRktt?=
 =?utf-8?B?QTg3UmZ2QlQwTlRlbGp4ZEgraCt4OHhGNytZMXNjdDlWQ1NGRDFBQjN2SElp?=
 =?utf-8?B?eGZqTWYvcHp5OUxJRVptckVBeTNZNnQwYnZrd0VJQ3hqMGEwSG5PMjlUSXls?=
 =?utf-8?B?cHU0aEdkbXg4WWQvNTg2Q0ozdndFL2VEY044VGNMTzdBVDRLSUpXUTMwTzhq?=
 =?utf-8?B?cXpDNk1FcDN2TkRqWXAvak01VEpncjBaNWMwUTI0RTdmTUI4RmxSL2Z6TmdS?=
 =?utf-8?B?L2lFVG1nQy9VZXoyblBkL2s5RTQwU0FvUFJJbEhORDUvczhvSDVidGlhdHlt?=
 =?utf-8?B?dEMwY283Wmx3cm52cHRyby9QdDM5QW1uZ0tNWW5OZEZFbThTRkRJQTB4RTFS?=
 =?utf-8?B?SHYzMk1EYzhZOTRHRHlFSzY1Vm5Ba09lNlF6cXMyRjlVd0F1SW5hR1lRTTVY?=
 =?utf-8?B?UXZHajdsL0xMU2NKSjJTYzFmZlhsTWJkSHlmbnM0K0ozRFI4bTdWWCs3V3Fj?=
 =?utf-8?B?K29BcnA5eVhzNE1xUkJ6amlleXBwVmkzdWlqbFZCd25uN25jOVNsZld2bEN0?=
 =?utf-8?B?OHdQQ3pxMitmUHlnTGt1eU85N0I0WVIwbW0xQlprRTk0NXNZYjNSV2RtNkpP?=
 =?utf-8?B?ay9QL0JGWkxhZ2xtQ3ZoQ2RUWEhQQzBURjRJLzFhQ3JDRHhsYWpsWXl1T3RK?=
 =?utf-8?B?WHBJRFVJT0QzZHo3TUQzc3Vwa3R1dUxnb05CZHdjcUs3L1puUU15MVc2NVpi?=
 =?utf-8?B?ZXFWYjFzTGF6RE03YkRNOFRBbWFxS1RyQTJrYlRDOHo5U3crTGY3OTRkcGlY?=
 =?utf-8?B?TDM2emRVeHBFK3pxbFR1L0lNRUpLelJFb0J2anllZityS2ZpZEZYbHR4U0s0?=
 =?utf-8?B?YmY0aWxBUCs4L29IMHVENjZDZkRpT1NVUVBuRy9WL1JYcXFwUDFpM1BrV0po?=
 =?utf-8?B?eXkzeXA0L25JNUxOTjFMaWdkbFRBK0tvRVFCQmxkUVQ4ZGF2MUxpMWx5QTB0?=
 =?utf-8?B?SUZhYm1KODdNQXJ6bkVvdjNmUUFuM29leXNRWWpqNzdYMmRRS0VjVjlHMDI0?=
 =?utf-8?B?aEZnQjdMMVlVd2E0SkVOcVJaSjI4d29IUzV3REcwZFdwK1Y3L0swU2lWdTJW?=
 =?utf-8?B?OUsybEpMZDc1MGwzYnhFN0luZFNoL1JDZGhUd0NYdHJSeDJ1TE1XeE5XbXFl?=
 =?utf-8?B?UmRqY1BuMmdhcFhhaFM4aks3V1IxWkZ5dmwwMEdzLzVCWlhnV09HN3JxKzhy?=
 =?utf-8?B?czlRb0FUeHVVUEhKT1k1d3lZTGNIUjNGUnB3akRPVlJoYndFMVUzVng4MzBE?=
 =?utf-8?B?MXJDWU04d0VudlFUdGhqcHBWWTA1QStwVytZVU9XUFprRzZXekQrdVFsbUtK?=
 =?utf-8?B?akdsZlpKUzZKVEVsVEZDaDlzNktjSXJNS2pvTXlmRFVJVTZmZjh5L2pTYWNB?=
 =?utf-8?B?elJraFlNSWd6SHV1SE9kUUJPQ203RjhMNnB2QTdBZlJXMThBNjg1L1J5ZXJ1?=
 =?utf-8?B?SE9FYXRDNktHL3k5MFpEOFNQY1RaR09adk5xR0VmZkxDUDR4dlk5QWFWOC80?=
 =?utf-8?B?YUJoRno2ckVXS1piejVFVUs4YU5ud0JLNExoYmVCa2dXUXVZOFNxMWpTN0dT?=
 =?utf-8?B?enRKQzJzQ1hFWGRvTkprZVhqd0FLMG11UlJkMTQ4Mnk1SWpEdXl0ZjdFR1ha?=
 =?utf-8?B?T2pnbWNTOGtuUWhpOVBrSU9tbEpxMTZqQVQyZ0xUQWpaZUVTbGpzVmFNOE9z?=
 =?utf-8?B?VklDOHc1T1FJbGZQQmZ6Y1VrQ2laUzdQY0JteDZvdlB1bG9ocDRYbktUSjdI?=
 =?utf-8?B?Vmg0ZU40Unp4dHhlTDY0NmVTUXhzaWRHRXE5eHBTVlFjSlVURkJ6c2dja3Zv?=
 =?utf-8?B?ZXc3ZUNwdW5tVm5aVXJwZEg4Z29qcnhVRjB1QXpCck9oOVFNelFBRlQrUVVs?=
 =?utf-8?Q?ADaILpCSRFoGb4Io=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 587f27e4-81e7-42c9-c770-08df52373817
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB15118.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:48:43.1454
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VOl0VHi6O80bqQ73J/jrrQIf4+KrepSCasMPjvcKBq4YfFmzUiNaUgNEF4zRslXt+C891MqyIq3dtf4lDD5aEEC1WZeo9+Mc+ElGu7uDc2o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYTPR01MB11012

On 12/4/2026 1:44 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] i3c: renesas: uncapped 1 MHz OD fallback exceeds low
>    i3c-scl-hz
> --
> 
> commit ea7d51bd4ae0958787be77dec64c429b5eefe33b
> Author: Diogo Ivo <diogo.ivo.sx@renesas.com>
> 
> i3c: renesas: Fix zero I2C SCL rate on pure I3C buses
> 
> This patch falls back to I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE (1 MHz) when
> calculating i2c_total_ticks in renesas_i3c_bus_init() if bus->scl_rate.i2c
> is zero on a pure I3C bus.
> 
>> diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
>> index 5719b78f05036..9ae901008c6c5 100644
>> --- a/drivers/i3c/master/renesas-i3c.c
>> +++ b/drivers/i3c/master/renesas-i3c.c
>> @@ -579,7 +579,15 @@ static int renesas_i3c_bus_init(struct i3c_master_controller *m)
>>   	if (!i3c->rate)
>>   		return -EINVAL;
>>   
>> -	i2c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i2c);
>> +	/*
>> +	 * A pure I3C bus has no I2C devices, so the I3C core leaves
>> +	 * scl_rate.i2c at zero if not explicitly defined in DT. The
>> +	 * open-drain SCL fields of STDBR, which are used for the DAA
>> +	 * pending read, are derived from it though, so fall back to
>> +	 * the 1 MHz FM+ limit instead of programming a zero-width clock.
>> +	 */
>> +	i2c_total_ticks = DIV_ROUND_UP(i3c->rate,
>> +				       bus->scl_rate.i2c ?: I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE);
>>   	i3c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i3c);
> 
> [Severity: Medium]
> Can this fall back to 1 MHz even when bus->scl_rate.i3c is configured
> below 1 MHz?
> 
> On a pure I3C bus with i2c-scl-hz omitted, i3c_bus_set_mode() allows any
> i3c-scl-hz below 1 MHz while leaving bus->scl_rate.i2c at zero.  In that
> case open-drain SCL runs faster than the configured push-pull rate.
> 
> The shared cks prescaler loop also halves i2c_total_ticks alongside
> i3c_total_ticks to fit pp_low_ticks.  At 25 kHz on a 200 MHz tclk,
> i2c_total_ticks shrinks to 1 with od_low_ticks = 1, leaving
> od_high_ticks = 0 in STDBR_SBRHO and breaking open-drain transfers.
> 
> Capping the fallback to min_t(unsigned long, bus->scl_rate.i3c,
> I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE) would keep open-drain SCL bounded by
> the configured I3C rate.

I was not expecting this review on v3 when v1 and v2 were identical in 
content but oh well. I will take a deeper look but the rest of the 
series is independent of this patch, so the G3L enablement can still be 
picked up. Let me know if there are any problems in the other patches.

Thank you,
Diogo

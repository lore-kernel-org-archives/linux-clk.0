Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797319045;
	b=ttmdzeB5/b2DP1D+ArZ8eagQ5cThm9djsDxklfvtPvZQ7Fle7RiYW+60CwgfKs1u80wL
	 ieBLyDeqR4rnpkXELVl80Z7qKXyxCZFFZG0Ns37QfUVTWye4YT+x9qzuW6jYssoawoWMW
	 p8VTMdFZbnki3uIOJVbW6aL41Of6NaR65qpsvWKr4NH3mugTeg5W9NbMKNWZPTkongWOS
	 WEYEB1rj073RWhKFDLlwMHqoSQzGNTZlLaO03Ua9B2x7JcP0vj1y9LDvywA/kFA1BjkAk
	 KrsGyzzVeDvWhlca/rtCj5xVwfgjzU0sgC7mPTbPhAd0VP4KN1XeyKU3Qntn8ZK/UyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319045;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=xPNnyXGlTgMX8paAYPGUBa5wagqboZFWVH1geLYnjZc=;
	b=fzW0JUBq6q87HwuvcLZesHeY/87VfF6fC4o9Zcd6IdMLUY3nojmOgFozWhGJDntEwg2q
	 GDmOmPulmIWG5FUIBld0O/mxbjdlRkqtX7Wkbgx2bEWyMKBdYizOdv0tM2P40pHrbts9D
	 idEo9isMVpz1XbeT+kPA+uieN4862kL3BINE1m2eE/g/rvfgjiKpVUxq2V4PL7mhQwf26
	 4/aW/+A1NtCM6RsIICh0kso9llSYEfjGpbQwcMV98MX+YcD8qBV0FMxFWBKUn2PuBFVec
	 ff4xUzn0mn9YqP5DndEDpk97eczksLqs0KIQtpo2OvPWxqgLbCVl78j9VgB3TxBZG4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=J2pN+VGv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.119
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023119.outbound.protection.outlook.com [40.107.44.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E75606A31D;
	Tue, 15 Dec 2026 07:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=J2pN+VGv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VHCnO2ASOqCFZiqMe3LF4Oj65hcf1XNClqh1zlbfkDxTGNhVoFd3+EeqkBIsbESbgMmUIZpOjLi9KgAlHlZDswthZp3VlPreFSMKRbfYjGnpbmFPhHt4Lkixdt0FSx5cfc/sqiVrPPCvmJgXDMzpjU76MmKJQ5C6P47lKA6pU1JOPJJSHcd6KntxPmBrlusiWlymDjrK3joR27zC1WZi+2tPu1wGyvGlKNnJQY1LyhzNr76UfMjV8h3d39sRAPh6VdBt/xRusNsnqH0u9YdHKgtvVoBpbs5cnRvk2UX5rTUzFncIRoGlJM7mRE2gtpvV5jH8s0XjWvbvjKXoWkKCFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xPNnyXGlTgMX8paAYPGUBa5wagqboZFWVH1geLYnjZc=;
 b=Yok5pfRvx/ZFZLRw0H24dWrOi7KyCmCFlEOukgjBI7LlrNk/nihta+sq/ldH1ARnjwg2iogJyy/UUiNZ9zGxcuO5t0IPpHlqBcWV5xnsJm62oRwOVOEUAYeJL0tFqD1YvnNsNYLgnhdoJZsQaUO80QIUubOqkB4O9PkjUV5DJ1OB5o0QcrlkQfk1iqauOQacptCXWapN2xKs+WHfluDlYlIffqMYtz/MNq4wspfORAdIDAdYaTWycDG/eD/jX9GBQbybum0peMR5yAd7pHsyxBVAtVeBUAUsXEz+sCEVxrwc5hpND/IczItCce5dQKmbLYDWWtdnM0YJrBUzcOdBlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xPNnyXGlTgMX8paAYPGUBa5wagqboZFWVH1geLYnjZc=;
 b=J2pN+VGvJdQFA3Wr4CaD9HKOAJws24UgmxaIRWq83w9LvuGBNc2zTAlE8mP8nFPpPtAcbfIsODdlVpJQxi+dK/hqHGTFMFmUGnHWINUfDCEp9AHWi/pArluPziWTMB2I8oYnwUqk0bk13+jlnv5BCM/2Np+5L+pbZUGpB0XYLpoHyv5cK9fzxBxf0LKewN9tK9mXHuptBBnYdkg7O1BaM/rISKC8MDUfNW3X9dFbnzNp33GI1T06pE6JpIyq4zd8gzoyjpF0V2xI2RqT+bk3CEIMQKTwoAWjD2vd9tRbQkJj2lE3E/Ynq/NFzvZZiis7yKFKzOGqNABKAb40YK4qug==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SEYPR03MB7561.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 07:17:21 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 07:17:21 +0000
Message-ID: <a56189ec-1ea2-4488-859e-75857589653a@amlogic.com>
Date: Tue, 15 Dec 2026 15:17:19 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT v4 07/14] clk: meson: c3: Model the PLL pre-divider as
 a divider clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-7-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260935@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-260935@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI3PR03CA0001.apcprd03.prod.outlook.com
 (2603:1096:4:297::16) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SEYPR03MB7561:EE_
X-MS-PublicTrafficType: Email
client-request-id: fdf907c8-661f-4d06-88ac-9f47f3db8d1e
request-id: 3d17398e-5170-43f2-1f87-08df5a7b75d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|56012099006|11063799006|4143699003|261009223027099003|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|261021121427099003|261102123227099003|261028144727099003|261021123027099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+IBVs6+ZGKjHkAG992HYFsFKTmC2MvPeC4aPtYbCMD9GtJF/Tf/QNa/Dw/EL8exT1DZedo96nkbIbxA1dUDa7+M3Tjgnw5tsUti840LrilD6z3bTA/K/BS3ozC9tYW4xrK5M0bkM0AyWp9W5VAVrqoD/Mp8vT002rqk3NZCnqufRqTc6A4y/K4Ujv44mgchScTBo+avgEdZYETCoUi1C2n0L2S+97HT1mfgaZCW1bJVfF3Bz8in6D3bp6UXDONG/ywusOS9YCbJYbEzFnQ/q4qxYUWnlGa77PHTc3yVpL/j1f4iv678tF5loBYt01hVhFMHPxUAkmJhovuLMVNyrnC+foEbNzBBQR+L/0L0gCErcqooDE2sW5BGUJl3/q61Ir97yiUGFRUKO788VjAQ5Y7olRC8xi2doJqk70AOh9gGJa5gwGhlImp4A0P6p/KBCpHTNfv25oFJ4VvnW+Mxps939Ov2KDOSXKqyE84tLROjhKF2tu6/Vt78XqNjwxxPYvO81jYi3+3S6cLc+8VF//zu5Jv6NzslH0sdwa0adbIv+X3eBkKWlofwZrdXW4KqoO/x10/riXE3ABEpWTTdzg/fAS/qyltMOutPRPk5DtZE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021121427099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VUZjRGxvV0lkL2ZSK0g0UEwwOGtoYW1oRkdyUElkd1kwSzZSQ0FpajBBVHp1?=
 =?utf-8?B?dldsaStxQjJLVTg5aTI4aE4xRlRCOUMxR0JFeVZ1bkI4KzBVMkNhYktHRDE1?=
 =?utf-8?B?LzJkYUdGQy9NSXJMNjFId09VSm85VGY3UWRqb1IrcGRmVEJ3KzZkalJZb3l3?=
 =?utf-8?B?QXMrbjBPeUQzSGlxL1lENE1lVUJwQUptaFZEcHgrcW16Z3NTMnBHS01QUEdF?=
 =?utf-8?B?RUprN1BsVUMrbzJBcEMzWHpDZCtuZ0VkdjNVMnpWSlZ1SzdycGw2VjVMcDFx?=
 =?utf-8?B?b2I3SC9xNDVtNUFVYTFvN0FoSy9CRURpb1dJR1JXS09JNU9id3EvbWJ1MnMx?=
 =?utf-8?B?Y0cvTDN1VnZab1VhdDJOWkVyUlk1UVdLd0YwU01CWHVQUU5nOUVtcUFOdVFG?=
 =?utf-8?B?bjV3ekR1RTNlTHBVYUp4UWNYdVZhNVVreDgwNjhKVXF3OFIzTTBCTi9SeVJW?=
 =?utf-8?B?TU5MNFBTWTQ5Z0N1MmhCVUh6UmtxdEtubldLMFNFRExGSEh3UkphWDRYTlZD?=
 =?utf-8?B?b2FDU0IxTEh3SEV1M0E5b1N0bFhScG1ESW9VMnNucFQ0bGpIcUYzVEpISE9H?=
 =?utf-8?B?VTI3RXpNK1hkNExJVlBiR0FZZ0F5YVRHblZ4KzF4MFk3VUZNclJkS1FIb2pN?=
 =?utf-8?B?Y0wyQ2ptZjRlajExazB3MEp3UFlHby9GVURyQm1tVnBZbDlnV2FtalI0UXJR?=
 =?utf-8?B?cnRvcEZpd0RvdjFwNlFBWnJ1Smt2bXZ6d3YwanJ4aUFDRmRNNXFmR1pBdHk2?=
 =?utf-8?B?YzhzbXFHWXZKb1hhWnlzNmFwMTNRZGczYTBRcjBHdkNpUzdKaG1CbVM2SmtB?=
 =?utf-8?B?emh2RmF5aUR5Y1hTWVlZVjFuaW0weUJOV2RYMDRHZk9PZngxOTd5VTM3N0Rr?=
 =?utf-8?B?YWc2aXRDT2FnVnFYY003aU93UnNEZTV6V0h5cU10TGZKMENhVC83VEJwMkN2?=
 =?utf-8?B?NDVsNTBJS3dNZXdadTQ0TVhPZko4R3VQaUdkYzZla2lEbUxMRzd5VVN0Vmdx?=
 =?utf-8?B?cU9GM2N4MjMvR1djSHdNMlZDUisyT2hML1FGaDRSV2FtTm5xWWZzZytRQ2lS?=
 =?utf-8?B?YS85ZU1KQjBKZmxqN0Vla1FxTFJ2dVJlbHRKdnBSWVErOFhjUi9MUkIyWSt6?=
 =?utf-8?B?SVJnSzRIblE0b0dCLy9KNjlFOE5WL2ZqSVN0bzJWQ2ZxMGN5eTRyZThEelZB?=
 =?utf-8?B?ajJPSnB3T3YrVzNmQllWSVhiMFhhUWlyeFp0RjlCZTFSNi8zZ1VUaGQxYnQz?=
 =?utf-8?B?dkppWEZsTW5aWE9QbGQ5Skt5OW9GN3RTR1RyZnZ0R2N3N2xGekc5WjU0NGt5?=
 =?utf-8?B?aTAzSEdvbnFRaDBicWtKc29CNThZNGs0Z2R0dFRXWXNPQnJ2TE5uSXZvT3BP?=
 =?utf-8?B?eDNYeHNleEpKR0dLQlBkM0ZSckcwMTFiSi9JY1A1QjNLVlR0QjdNVzF2ZXl1?=
 =?utf-8?B?TUM1dStuTkkrb0prUUEwUUgrM0FiSCtiSTA2b2tLb2R4R3l5QmNrYnNmU3R3?=
 =?utf-8?B?Q3lWNi9JaUZSVTNPS2dXY0diaTRRUVJ6Tzg5c3JoakZPUnpmNWJNejZvendH?=
 =?utf-8?B?aVk2V0IzNnAwenpibXZHU1c2WEpDMkd0NGlxTmlVUU5sd0w3VEcvQzZYREJa?=
 =?utf-8?B?R1ZHbjlXd25GN3lKRUVjRXhyZW9SRGNXMkVOT05FS1diR2sySjJqcGg0N2t1?=
 =?utf-8?B?cnVtN053d0oxZmJxR0VmTE1zdTFkcjlsczltZnVHbm9OcThpS1hwSWthaWk2?=
 =?utf-8?B?VHBVcGdxeENGN2xpZldWRUJkL3Q0ZlR3MU50ZmxOa2JiK25ONnZBUE9uN2Nx?=
 =?utf-8?B?WVZVcWNydDVZUkpVSTZtc1FMNFNvNG5JYkIwb3phTWpYTUJjOXViSmNlZ0dC?=
 =?utf-8?B?K1RaNDBETHJKNGJGWVlhcGVlcUQ3VEl2VWVraVFPUERoWjJZOVVYUDlaVkFs?=
 =?utf-8?B?NzQ5Lys2dCtRZHhSZzRwbzFkN2lVM1AyM3FFUG94T3duclMwdkdjU2FVL0N6?=
 =?utf-8?B?amdBdVdnV3A1TW5RS1BNdkhiRGVOM2IzSWJPTytUVVFac3JUakM2dkpMV1lC?=
 =?utf-8?B?YmV5QVpPQ2lQRXhqZDRLVExjVUxYSitaaFh0KzQyVmpWeWdoY3JBK2lVVGVR?=
 =?utf-8?B?YlRuTEpaNHQ1NTZIRW9aWEpab1c1dFVtSWczS0dRN25zZENBM3o5TmhheXpx?=
 =?utf-8?B?L0ZKc1g4eWRQOWgxeHN4dUc3MHRrMWM5T2srSmx3bHJCc0ljRzZ2cGRKNjZz?=
 =?utf-8?B?d1QyM2xnWkdjV05jOGg3SnhTSWt0Q0djNDBtU1plakMvejBpUGEydTc3eDM1?=
 =?utf-8?B?akNMRmNjMUNWcWNpaTRzYTlScmxuRkFLUENnWi9VVnhJaTdhcWdqUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d17398e-5170-43f2-1f87-08df5a7b75d1
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:17:21.5479
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: enrd67FN8Q2FC/87D51IZeqp5xYKoZ/YXDXYXKKl6VK/3epX4HaYS3zButjFuwDwv4Pt8Yl+jsFxgVlCp5+DwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB7561


On 12/10/2026 7:43 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: meson: c3: 1-entry prediv table reports n>=2 as 0 Hz and
>    drops n>1
> --
>
> commit eb6a4d6108872708c017932af1a289ecf826d098
> Author: Jian Hu <jian.hu@amlogic.com>
>
> clk: meson: c3: Model the PLL pre-divider as a divider clock
>
> This commit removes the dedicated n parameter from the C3 GP0, HIFI, and
> MCLK PLL DCOs and models each pre-divider as a separate divider clock.
>
>> diff --git a/drivers/clk/meson/c3-pll.c b/drivers/clk/meson/c3-pll.c
>> index dd047d17488c1..d1f53f1c7c981 100644
>> --- a/drivers/clk/meson/c3-pll.c
>> +++ b/drivers/clk/meson/c3-pll.c
>> @@ -230,6 +230,30 @@ static struct clk_regmap c3_fclk_div7 = {
>>        },
>>   };
>>
>> +/* Force the pre-divider at 1 to minimize PLL jitter */
>> +static const struct clk_div_table c3_pll_prediv_div_table[] = {
>> +     { .val = 1, .div = 1 },
>> +     { /* sentinel */ }
>> +};
>> +
>> +static struct clk_regmap c3_gp0_prediv = {
>> +     .data = &(struct clk_regmap_div_data) {
>> +             .offset = ANACTRL_GP0PLL_CTRL0,
>> +             .shift  = 10,
>> +             .width  = 5,
>> +             .table  = c3_pll_prediv_div_table,
>> +             .flags = CLK_DIVIDER_INVALID_ZERO,
>> +     },
>> +     .hw.init = &(struct clk_init_data) {
>> +             .name = "gp0_prediv",
>> +             .ops = &clk_regmap_divider_ops,
>> +             .parent_data = &(const struct clk_parent_data) {
>> +                     .fw_name = "top",
>> +             },
>> +             .num_parents = 1,
>> +     },
>> +};
> [Severity: Medium]
> Can c3_pll_prediv_div_table with CLK_DIVIDER_INVALID_ZERO cause valid
> hardware pre-divider values to be reported as 0 Hz?
>
> In divider_recalc_rate(), _get_table_div() returns 0 for any register value
> absent from c3_pll_prediv_div_table, not only 0.  If the bootloader leaves
> n in 2..31 on c3_gp0_prediv, c3_hifi_prediv, or c3_mclk_prediv, the PLL
> reports 0 Hz until clk_set_rate() rewrites it to 1.
>
> Previously, meson_clk_pll_recalc_rate() returned 0 only when n == 0.
> Forcing the pre-divider to 1 also drops previously reachable n = 2 and
> n = 3 ratios on the integer-only c3_mclk_pll_dco (which has no fractional
> divider), a behavioral change not mentioned in the commit message.


The bootloader and the kernel pll follow the same rule: the valid value 
for N is fixed at 1.

I mentioned in the cover letter that for most PLLs, N=1.

> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com?part=7

--

Jian


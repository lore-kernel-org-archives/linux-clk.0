Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.107
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512157;
	b=LjIJv12jRArbRWKgOyO64N8m+JCiRR6b3iynp1A+27L+65zO83attnnpPxjf/zIlXBeu
	 BDUROpFNwJ/EmrU6v8+X65csc2dTNUrbsSbxZpaLtgjsn27ki6fzRoJMg90wlUXP40brk
	 340pAVnvOxy+1ceWWZyc/0wuRPJblEoBHGz4Bc4G5ygmqPXESmvHmeBYwA7ftfLsyM2Lh
	 eaFEcl3kgQAwilSW+Zu3EngAbnb1VKY0cCge7Z50kCrTGO3fxuKwbvRtr+Bxw+t+rC65l
	 cGWb7BxBu1zDjisikiHnD7bNjQgVNgx0RkS0OqgztApH5GlnqKRn2rn6u39sIxELKeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512157;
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
	bh=fvzuK/Peqfyp2W70xbWuQI3yOLdNluaVGb4+1vTnJo4=;
	b=tc9ii0mWhHHIW0QyhqUW7dLDtGmi3IunGWe4/LkpgMkGCeUa/bjYv8aOV/u70Szh6sJB
	 sbR43Q5LS4iK+gKVNxsYR630QdEeEP3ERlfvSor6qNPNonV7GOxYQipom8bHu4letecUD
	 EjrYy5kgKxpLElU0tIDiX2E+HCPmWZl9xvCuoLc3eVQyZaSA/116OjqzYBvW5rEZeSP6C
	 TIgZFA5dIe3OnnbLeqrfRf7dthmwvQ7uqTWxxZpMW4c4M2KlpZy01nVpOysGELhXDtKIN
	 O5T/sw2r8cVgxUr3nE7Khj6er6Isko+Pntx2f5XDMcAakLMUkVhtYoOGxNeZB/qPsmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=InAst9BY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.107
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023107.outbound.protection.outlook.com [52.101.127.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB4C606A33A;
	Thu, 17 Dec 2026 12:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB4C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=InAst9BY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PJ/HarbLuWxcAZzXcN5/DZi0aJh5aiptgWOGaZl+gXzUfenjq5z+P07drZA+Vv1cq6lzEe1rhjk78gZJH4E79w3iG6VC1YzxOKVMNN8Hf7gBoLxFN9GwVh950h/7HdBf3E1jzqaqkEd1U+HjDZ1TFJjIiX892Q400iAShsrYhTtV9Rq/y6/Ybn01my7gEEA4+6Vh7buCuF/z94UyprhTUWmWyuoef9Ng2AcaUZG+yH9BBgarsJJEuzKaQqdae0h38zNkXgjgm5I2ylBrB0oe7j15JUkvuM6Y1JLArgwxOmywHUGWe4X1DG0rVChzTmNeCS7EUFF37GbmVfIJdqsLYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fvzuK/Peqfyp2W70xbWuQI3yOLdNluaVGb4+1vTnJo4=;
 b=fYn3FkxUnl85DWZGlyAb5RSXaTE2gIMpzQinGAiis/8gqIlTZ2b0fp8ohq1lNlilNcOa5Wg+FCZrX23Xy1XoxdJAimJlsee3br4tCHj9Xqfwpa8a3utov8pdKLzzujSx1jukWr6XRpEzPk70kIOwqnoYR0H43Amj9pw9h/4PZs/FGtt5r/7MUFlmAL9rzL3eq2AKHFl/4TMgx9JQIlvI4n2hwsQrb5nf9ZYgraM78oqIszUGKNAb+saju5rWEIfp0Z7uAYx/WD2Mq+y5B8gXHzGS+70SvVtrPQvSl8dpU2uoZxeaiJD6aCWgfcZRek+EByE/OcuPG5aXbSL30Os7IA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fvzuK/Peqfyp2W70xbWuQI3yOLdNluaVGb4+1vTnJo4=;
 b=InAst9BYvoIflCaQxXtTGRZjQSjJPKOPsoXtS5q42U31MmcqOydWzQwg/dmIRsTkl/m3Q2p6n3d3ZSwAbV5jg7WZgqXmckazEPKLmJQrbodn2bW8lJa7/pGpyORQHW6DlmY3rgI9YeYlHJiEKlKMFdrBv/8UwGZGTDKUYlNswCY21OW4xyDaXCjd/Kvw2OT86tV5EciWEDXQNfIQpLg8QnZMVKpsYA6nAB8Llubq+LkbBurGXI/Qn88qs9iR60Hr1QQv2ROLW/IGi95W+p9ZvDQmQXD45J/M7XBrAFrlFiuhLQnxmi2Z2V5SHimoz0n+dCOtRtyxI5VDrcF7YrbwQw==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by KUXPR03MB9715.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 12:55:52 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 12:55:51 +0000
Message-ID: <7931a0ae-0da0-471a-bc56-81d541622f21@amlogic.com>
Date: Thu, 17 Dec 2026 20:55:48 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT v4 14/14] clk: meson: pll: Remove the dedicated n
 parameter
To: sashiko-reviews@lists.linux.dev, Jerome Brunet <jbrunet@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-14-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260980@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-260980@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SE2P216CA0137.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c8::12) To KL1PR03MB7149.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|KUXPR03MB9715:EE_
X-MS-PublicTrafficType: Email
client-request-id: 36496920-9ab5-4557-bc46-32616f040ff9
request-id: 91e7fc7d-49e7-4560-6b30-08df5c3d146b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|56012099006|4143699003|5023799004|11063799006|261009223027099003|18002099003|22082099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261102123227099003|261022105027099003|261021123027099003|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	oGLjqWekrr5R988ePKAC2UKTlFkWPS3fwAHrKggMVxAVQ/1+kv0t4Ov+1o6XlO+Zi38uAvxeg0lkO7fqIOQhR/Ya+j5tsilaiznmB3jE6q/l8n3On1ScOrnW7pNd5EqZmjB9JfHtoEAMydAglSaaXyJTL3Hb+ut/ciUFFDfajpqncApSiBJIeuFfsKPSBHegfs++scdS+WqcAJkByiqCn6BRlCAemecayS6CsDAeY+joi+nwim636dul3BTbWFivvi4+e9KySwfb/w5MWPY5AgzV3aHUKgJo8phrs/9CFIfmrk5QvoyA2PcvkB3ngnOohGqlegBB90ypZSW6GPAnOZ32CIzSBLNa2p97/K2LHWtuq2eVfGRIsTMRkD1fvDJ7nzwcJxmN8Ga5MkR2fSNiZ+Rp8N2Z4tVL6s2vNXOnvr3fVirZHeWl9ydmA3k1at6b5QhM6A2fvsjttFJ1U6mQYVxkT7DRXdgIkuma/Nxhz29H4XQn2lPvr3EIPP4K9bSMfOuO0CuI9He1Jbk1XDztbhTrgif0qACLeAd+e5Ktwepji4apK4S7ZeluSsLp5YWdZlCzrq/e+WKwQaPZOc7/cQRU2I/Ldwaa6OSepIS6tI8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(56012099006)(4143699003)(5023799004)(11063799006)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021123027099003)(10067099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OHVIZmtVSm9lcmhNWXk3NDY1M3p1cmhCWSsxd09BKzlrclNzZm9NU251RnZu?=
 =?utf-8?B?b0pQNjBPRkdsTXY2QWgxYW95MHo2ektxeTM0VWZleFdSeXRpU1Q1RDMzeURJ?=
 =?utf-8?B?ZVJ5cEhiK25HbXVwaUVFS1htWXRaMWR0M2pZb2pacGRhTURyODd4UEU3SXV6?=
 =?utf-8?B?VnhjcFZwY08zRXVBSXlWT1loWVdDVzhoMW1kNzBqR3BkL2lBZjhCekg5UFJw?=
 =?utf-8?B?VEM5OC9WWWRIYXlhejZ6aDd3Um0zSWlYT3lxUE11N1I0ZFJrcW9wMy9QVXpL?=
 =?utf-8?B?dDNpWEpEOUk3aHhReCtkdXJ6aUVGaE5nSlR5aEhOb3h4d0YxNFdpK0NKNGla?=
 =?utf-8?B?RFA2RGdFZjBXdXZoaHRJVlkwOWtReGY0djJXOGRuVytZMU54YVl3K3E0bTh6?=
 =?utf-8?B?d2dBMjVXWHRvZlpiYmVPT2krT3NBZHprNTJMdUlTTy9kNFZTUnJPdU5TdDV4?=
 =?utf-8?B?QTZnZVc1UFJtUnh0Um9SeFVaaXdiNHk2eWJsemxNellCWnZ5dHg0MHAxSGxJ?=
 =?utf-8?B?K3pxbkV4RnBGaHhuMk5tYVdNRkYvNnhwbTZKZnFsNnp1eWF4eFFMWUsyS1Qw?=
 =?utf-8?B?ZFBPSWQ1aGl5OVkwSVRrV3VpUHc4M0UrdUpST3hhL0dDSnN5Z0hoVHpMU0Rk?=
 =?utf-8?B?YktDNWFFRm11S3oyQkU0enV3Nk1XeWhmaDBicC92SjNFN0E5NmcyYWxoOHBq?=
 =?utf-8?B?WGJKSE9qOHNQS1VvUnFsMjNYaVhjT1RGdU9QMUJ3R1laWjhPbWVIcktTa29p?=
 =?utf-8?B?bVp1TzhiWVJRTzJ5RXppTG1DbXV2ZWZxWUJ0a0QvelJxTkNXcnhlaWxBSEhH?=
 =?utf-8?B?TkZMMjBHVnl6L3E2bjZDajNyeVc5Rld3eHlyaGZZK2lxUjBzbFE4c0hkalRT?=
 =?utf-8?B?eE15bWpxdVk3Wi9RV2VIMjZybk9iSEtqTlB0THliMDh6UjJjWW1kdnJhOWVz?=
 =?utf-8?B?Qk96VWdaWkZ1WFRiVUZWdFg4STZ4VHg1RWdiS1YrRXdob3B3YUI1OTltYlJt?=
 =?utf-8?B?cWFrdzRMd0xJVTREU0FRVTRGblRndFg1VHZIWmtzNmQzVUFGallkOUg4OTVF?=
 =?utf-8?B?MFpLT0pnMVArVkY5Znl2bFpQbEtRd2V1NmY3MEkvaThnRTB2NWpvYnpESzZ5?=
 =?utf-8?B?cUJxSS9WbWE5dCtWWXZHUDIvZ0dpZVJ4OVRLb3liMDV0R0lFdm5zUDFzalJh?=
 =?utf-8?B?YU5keElBOXl5TWtTd25HazQzUEN3aGlkb3VRZVNPNFhZRnI3WU93cEhhZTdP?=
 =?utf-8?B?S1hTOS9QcTFnM0pKMUE4blNsOExmQUJWMXFNM3pzc3JUNkhUNWs0V1gzRjI2?=
 =?utf-8?B?b043NWY4ZU95a0x6czkyQWdtRGhRNzZVbU1SbTFKaHhLbkwyb0JzdHNsa3Ir?=
 =?utf-8?B?Z3EraXl3eVROZW9DRFRnVEJ2KzNWWUhNdmM2V2pObi9wZmdMODRjSHdQRUNN?=
 =?utf-8?B?cWdHOC9LQU9xaG9hbVRTZlJiMEdXY2YvaVUrV1BSNW12K1pvaDdGR2JpcEND?=
 =?utf-8?B?WW85MWFobkxrNHM3eEpzMmt5YldmQjZ2THB0UlUwcmdvM0dqY1RQWU9acXRB?=
 =?utf-8?B?ZDU4VFRhYlBPWmFsVFp2VDZrVjZtU05sM0lZZWpoS0NNT3BtZHl5bHU2alB4?=
 =?utf-8?B?NzZtYlN0L3BKbk1hQU0zTXZaQTVvZmdNWXVjc20vczRZMVN1KzBHOFVjdGdx?=
 =?utf-8?B?YTQ3T1NOTnJ5VTNRSGhqNWNGS2prdDZWdGZ1ZVlwbDB4bi96NHlsaXhpL2NX?=
 =?utf-8?B?RUlSd1dmWTBXNDRtUHNoL1JUMCt2MHdRZWoyT1lzL0dzakZUcXVsY3p1cW1M?=
 =?utf-8?B?QTRhTlJoREI4blRrN0Y1eVhsd2tTcDIyTWEzaTd6QlNYaG42YlFxYndJYVV5?=
 =?utf-8?B?ZUo0Tlh6SEVyRCtvZlkzS2l6WFRvalpvSzEwelkwL2hpcW9pZ1VtR1BlNTV0?=
 =?utf-8?B?dU02THd5MzZjMEhFdmlScnhUMXgyZE5DNStwTTVCNnNpbUdUcHZkT1AvZERI?=
 =?utf-8?B?VjdNK2ZuL0dwR1BaTGplVHkxZE5WdkZ0bzFiV3E1ejFtWVpxNWRIeDBpTS8y?=
 =?utf-8?B?VjlNTERTS1UzOG5hcEplc282WGpBelZLRkdxMi9TaDZxQ0Vpc1FKT1V3c3VS?=
 =?utf-8?B?RjNLdVNFSU5YSWVCYnRaVitNWUszN3pNLzZxZWpOS29zUjhNL2VPczJKMWNO?=
 =?utf-8?B?WXgzMHc2R2ZMbGJvK3Z2WVBhb0hteGJiRUltOXhOYSt5aGdTVXB4OGVrZDlq?=
 =?utf-8?B?ZERYUW5YdWU1M2l5d1RiMExmWG5wSXlpMnJ5emJCdWpiZno0Z2xjamd6WU5o?=
 =?utf-8?B?dnNWZzRTcTgxL3BZYXZoeVdiVjZvdXlpUHQvK0gycndia2gwVENNZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91e7fc7d-49e7-4560-6b30-08df5c3d146b
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:55:51.6710
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hbHkAJZNkXqe1lKtpmO3QYHZ4PKJmsFobns0fvC9NuBTgYNbGZPDBduVKuIC5SsxGvkAi4UHX81kCOaQPEcQVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR03MB9715


On 12/10/2026 8:04 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [Medium] clk: meson: 64-bit overflow and 32-bit truncation in PLL
>    parent negotiation
> - [Medium] clk: meson: t7: missing CLK_GET_RATE_NOCACHE on
>    t7_pcie_prediv
> - [Medium] clk: meson: pll: below-min -EINVAL breaks best-effort
>    determine_rate()
> - [Medium] clk: meson: pll: parent pre-divider N updated while PLL is
>    still enabled
> - [Low] clk: meson: pll: meson_clk_pll_determine_rate() ignores
>    CLK_SET_RATE_PARENT
> - [Low] clk: meson: meson_clk_pll_determine_rate() drops valid parent on
>    retry
> --
>
> commit a5e9c4ffcfe19703e5960dac97a7ef79aa73c86a
> Author: Jian Hu <jian.hu@amlogic.com>
>
> clk: meson: pll: Remove the dedicated n parameter
>
> This commit removes the dedicated pre-divider (n) field from
> struct meson_clk_pll_data, replaces pll_params_table arrays with
> 0-terminated multiplier arrays, and updates meson_clk_pll_determine_rate()
> to negotiate the parent rate on every rate request.
>
>> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
>> index 29b5222983df4..c7ef84c8a23f7 100644
>> --- a/drivers/clk/meson/clk-pll.c
>> +++ b/drivers/clk/meson/clk-pll.c
> [ ... ]
>
>> @@ -139,58 +126,77 @@ static bool meson_clk_pll_is_better(unsigned long rate,
> [ ... ]
>
>> +static unsigned int meson_clk_pll_rate_to_mult(unsigned long rate,
>> +                                            unsigned long parent_rate,
>> +                                            struct meson_clk_pll_data *pll)
>> +{
>>        if (__pll_round_closest_mult(pll))
>> -             return DIV_ROUND_CLOSEST_ULL(val, parent_rate);
>> +             return DIV_ROUND_CLOSEST_ULL(rate, parent_rate);
>>
>> -     return div_u64(val,  parent_rate);
>> +     return div_u64(rate, parent_rate);
>>   }
>>
>> -static int meson_clk_get_pll_range_index(unsigned long rate,
>> -                                      unsigned long parent_rate,
>> -                                      unsigned int index,
>> +/* m_hint must be non-zero */
>> +static int meson_clk_get_pll_parent_rate(struct clk_rate_request *req,
>> +                                      unsigned int m_hint,
>> +                                      unsigned long *parent_rate,
>>                                         unsigned int *m,
>> -                                      unsigned int *n,
>>                                         struct meson_clk_pll_data *pll)
>>   {
>> -     *n = index + 1;
>> +     unsigned long pr;
>>
>> -     /* Check the predivider range */
>> -     if (*n >= (MESON_PARM_APPLICABLE(&pll->n) ? 1 << pll->n.width : 2))
>> +     pr = clk_hw_round_rate(req->best_parent_hw,
>> +                            DIV_ROUND_UP_ULL(req->rate, m_hint));
>> +     if (!pr)
>>                return -EINVAL;
>>
>> -     if (*n == 1) {
>> -             /* Get the boundaries out the way */
>> -             if (rate <= pll->range->min * parent_rate) {
>> -                     *m = pll->range->min;
>> -                     return -ENODATA;
>> -             } else if (rate >= pll->range->max * parent_rate) {
>> -                     *m = pll->range->max;
>> -                     return -ENODATA;
>> -             }
>> +     *parent_rate = pr;
>> +     *m = meson_clk_pll_rate_to_mult(req->rate, pr, pll);
>> +
>> +     return 0;
>> +}
> [Severity: Medium]
> Can DIV_ROUND_UP_ULL() and meson_clk_pll_rate_to_mult() overflow or
> truncate on 64-bit platforms when req->rate is large?
>
> Child post-dividers in clk_divider_bestdiv() clamp target_parent_rate to
> ULONG_MAX on multiplication overflow and pass it here.  On 64-bit
> platforms, DIV_ROUND_UP_ULL(ULONG_MAX, m_hint) overflows the 64-bit
> addition (ll) + (d) - 1 and wraps to 0, asking the parent for 0 Hz.
>
> In addition, meson_clk_pll_rate_to_mult() truncates the 64-bit quotient
> to unsigned int before meson_clk_get_pll_mult() can clamp to m_max, and
> DIV_ROUND_CLOSEST_ULL() overflows for rates near ULONG_MAX.  If the
> truncated or overflowed value lands below m_min (for example
> req->rate = (1ULL << 32) * parent_rate), meson_clk_pll_determine_rate()
> fails with -EINVAL instead of clamping to m_max.


Hi Jerome,

I found two overflow spots. They predate the
series (the old code used the same DIV_ROUND_UP_ULL /
DIV_ROUND_CLOSEST_ULL helpers).

1. DIV_ROUND_UP_ULL() wraps in __meson_clk_get_pll_parent_rate()
The macro computes (ll) + (d) - 1 in the u64 domain before dividing
(include/linux/math.h:54). For req->rate close to ULONG_MAX the addition
wraps and ceil(rate / m_hint) collapses to a small value or 0, asking the
parent for 0 Hz.

Fix: compute the ceiling by hand, rate / m_hint + !!(rate % m_hint).
The quotient of a division can never exceed its input, so there is
nothing to wrap.

2.DIV_ROUND_CLOSEST_ULL() wraps too
The macro adds divisor / 2 to the dividend in the u64 domain
(include/linux/math.h:97), which wraps for rates near ULONG_MAX.

Fix: do this by hand.express round-closest as q + (r >= d - d/2) using 
the division
remainder. It is bit-identical to (x + d/2) / d and involves no addition.

The Amlogic PLL frequency will not approach `ULONG_MAX`.

Is it necessary to fix it? What do you think?


another is truncation:
3.The quotient is truncated to 32 bits in meson_clk_pll_rate_to_mult()
The function returned unsigned int while the true range of
rate / parent_rate is 64-bit.

Fix: compute the quotient in unsigned long and saturate with
min_t(unsigned long, mult, UINT_MAX) on return.


The code after fix is:

static unsigned int meson_clk_pll_rate_to_mult(unsigned long rate,
                                                unsigned long parent_rate,
                                                struct 
meson_clk_pll_data *pll)
{
         unsigned long mult = rate / parent_rate;

         if (__pll_round_closest_mult(pll) &&
             rate % parent_rate >= parent_rate - parent_rate / 2)
                 mult++;

         return min_t(unsigned long, mult, UINT_MAX);
}

/* m_hint must be non-zero */
static int __meson_clk_get_pll_parent_rate(struct clk_rate_request *req,
                                            unsigned int m_hint,
                                            unsigned long *parent_rate,
                                            unsigned int *m,
                                            struct meson_clk_pll_data *pll)
{
         unsigned long pr;

         pr = clk_hw_round_rate(req->best_parent_hw,
                                req->rate / m_hint + !!(req->rate % 
m_hint));
         if (!pr)
                 return -EINVAL;

         *parent_rate = pr;
         *m = meson_clk_pll_rate_to_mult(req->rate, pr, pll);

         return 0;
}

> [ ... ]
>
>> @@ -199,67 +205,89 @@ static int meson_clk_get_pll_range_index(unsigned long rate,
> [ ... ]
>
>>   static int meson_clk_pll_determine_rate(struct clk_hw *hw,
>>                                        struct clk_rate_request *req)
>>   {
>>        struct clk_regmap *clk = to_clk_regmap(hw);
>>        struct meson_clk_pll_data *pll = meson_clk_pll_data(clk);
>> -     unsigned int m, n, frac;
>> -     unsigned long round;
>> +     unsigned int m, m_min, m_max, frac;
>> +     unsigned long parent_rate, round;
>>        int ret;
>>
>> -     ret = meson_clk_get_pll_settings(req->rate, req->best_parent_rate,
>> -                                      &m, &n, pll);
>> +     if (!req->best_parent_hw)
>> +             return -EINVAL;
>> +
>> +     m_min = meson_clk_pll_min_mult(pll);
>> +     m_max = meson_clk_pll_max_mult(pll);
>> +     if (!m_min || !m_max)
>> +             return -EINVAL;
> [Severity: Medium]
> Does this leave t7_pcie_prediv stuck at a cached 0 Hz rate on Amlogic T7?
>
> In commit "clk: meson: t7: Model the PLL pre-divider as a divider clock",
> t7_pcie_prediv omits CLK_GET_RATE_NOCACHE, so if PCIEPLL_CTRL0 has N = 0
> at probe time CCF caches 0 Hz.  Because t7_pcie_pll_dco defines neither
> .range nor .table, meson_clk_pll_determine_rate() now returns -EINVAL and
> clk_set_rate() can never update t7_pcie_prediv, while
> meson_clk_pcie_pll_enable() writes N = 1 directly to PCIEPLL_CTRL0
> without refreshing the cached parent rate.
>
> Adding CLK_GET_RATE_NOCACHE to t7_pcie_prediv would prevent stale 0 Hz
> rate reporting after the PCIe PLL is enabled.


CLK_GET_RATE_NOCACHE will be added back to the PCIe pre-dividers.

>> +     /*
>> +      * The pre-divider is a regular clock now, so the parent rate must be
>> +      * negotiated. Aim for the middle of the multiplier range first, so a
>> +      * divider parent, which can only round down, still leaves the
>> +      * multiplier within [m_min, m_max].
>> +      */
>> +     ret = meson_clk_get_pll_parent_rate(req,
>> +                                         DIV_ROUND_UP(m_min + m_max, 2),
>> +                                         &parent_rate, &m, pll);
>> +     if (ret)
>> +             return ret;
> [Severity: Low]
> Should parent-rate negotiation be skipped when CLK_SET_RATE_PARENT is not
> set on the PLL?
>
> clk_calc_new_rates() only propagates req->best_parent_rate when
> CLK_SET_RATE_PARENT is set, so negotiating a new parent rate without it
> would compute req->rate against a parent rate CCF will not apply.  On S7,
> where the four s7_*_pll_vco clocks omit CLK_SET_RATE_PARENT, this also
> causes unnecessary clk_hw_round_rate() calls into
> clk_regmap_div_ro_determine_rate(), adding hundreds of redundant regmap
> spinlock acquisitions and MMIO reads during s7_hdmi_pll rate searches.
>
> Checking clk_hw_get_flags(hw) & CLK_SET_RATE_PARENT and otherwise using
> req->best_parent_rate directly would match other CCF providers such as
> sclk_div_bestdiv().


determine_rate() only negotiates the parent when the PLL has
CLK_SET_RATE_PARENT, and uses req->best_parent_rate otherwise.

Add the flag check in v5.

>> +     /* Parent rounded too far: retry from the other end of the range */
>> +     if (m > m_max)
>> +             ret = meson_clk_get_pll_parent_rate(req, m_min, &parent_rate,
>> +                                                 &m, pll);
>> +     else if (!m || m < m_min)
>> +             ret = meson_clk_get_pll_parent_rate(req, m_max, &parent_rate,
>> +                                                 &m, pll);
>> +     if (ret)
>> +             return ret;
> [Severity: Low]
> Can the m > m_max retry discard a valid clampable parent rate from the
> first attempt?
>
> When req->rate is not divisible by m_min, DIV_ROUND_UP_ULL(req->rate,
> m_min) rounds up above req->rate / m_min.  With a round-down multi-rate
> parent offering 12 MHz and 24 MHz and a PLL with m_min = 40 and
> m_max = 68, req->rate = 959999999 first gets 12 MHz (m = 79 > m_max),
> then retries with 24 MHz and gets m = 39 < m_min.
>
> Because parent_rate and m were overwritten in place, the check below
> returns -EINVAL instead of falling back to the 12 MHz parent clamped to
> m_max.  Storing the retry result in temporary variables and keeping the
> first attempt when the retry fails or undershoots m_min would avoid this.


On the retry discarding the first parent: in this series every DCO PLL 
parent
is a fixed-rate pre-divider (a read-only divider, or a divider with a
single-entry table), fed by the xtal (or a fixed factor). 
clk_hw_round_rate()
therefore returns the same rate for the mid, m_min and m_max hints, so the
retry can never select a different, undershooting parent. The scenario
requires a multi-rate parent, which does not exist in this series.

>> +     if (!m || m < m_min)
>> +             return -EINVAL;
> [Severity: Medium]
> As reported by Jerome Brunet on RFC v3 [1], should below-minimum rate
> requests be clamped instead of returning -EINVAL?
>
> CCF determine_rate() is a best-effort operation; returning -EINVAL here
> (and in meson_clk_get_pll_table() on round-down PLLs) breaks
> clk_divider_bestdiv()'s fallback clk_hw_round_rate(parent, 1), causing
> child post-dividers to round below-minimum requests to 0 Hz instead of
> the minimum achievable rate.
>
> This also leaves range-based PLLs inconsistent: meson_clk_get_pll_range()
> clamps rate <= pll->range->min * parent_rate to pll->range->min when
> called directly from meson_clk_pll_set_rate(), whereas
> meson_clk_pll_determine_rate() rejects those same rates with -EINVAL.


I will follow carlo. Maintain the same logic as before the refactoring.

Rejects a multiplier below the minimum.

(For the S7 DCO clock, a request for 1 GHz will be rejected rather than 
being set to 1.6 GHz.)

> [ ... ]
>
>> @@ -457,12 +485,10 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
>>        if (enabled)
>>                meson_clk_pll_disable(hw);
>>
>> -     if (MESON_PARM_APPLICABLE(&pll->n))
>> -             meson_parm_write(clk->map, &pll->n, n);
>>        meson_parm_write(clk->map, &pll->m, m);
> [Severity: Medium]
> As reported by Jerome Brunet on RFC v2 [2], can the parent pre-divider
> now change N while the PLL is still enabled and out of reset?
>
> None of the Meson pre-divider or PLL clocks set CLK_SET_RATE_GATE, so
> clk_change_rate() runs clk_regmap_div_set_rate() on the parent before
> recursing into meson_clk_pll_set_rate().  When N changes on a running PLL
> (such as a bootloader-enabled g12a_sys_pll_dco left with a non-table N,
> or any future multi-entry pre-divider), the new N is written into the PLL
> control register with the old M still active before meson_clk_pll_disable()
> is called.
>
> On lock failure, the recursive rollback meson_clk_pll_set_rate(hw,
> old_rate, parent_rate) also runs with the already-changed parent_rate and
> cannot restore N, or fails immediately with -EINVAL if old_rate was 0.


The bootloader and the kernel pll follow the same rule: the valid value
for N is fixed at 1.

So the bootloader will not use other value.

The scenario does not exist.

>
> [1] https://lore.kernel.org/r/179631186464.3767986.17231959955084064873.b4-review@b4
> [2] https://lore.kernel.org/r/179390104085.2573818.48733523079260500.b4-review@b4
>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com?part=14

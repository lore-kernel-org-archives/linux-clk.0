Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.107
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797336605;
	b=tguYGCY3BFyIbOnil49w1YI/wtzxNUWlOGBMx1+MgZw2nSFbJZb3lqbdoaiTjV+S/M5K
	 zgbGS6NTncy+RDTOEc0c58Vi+GmWSsIGoX4DR8YWQpHJVX1tRFYuPbZoOGv13CmRLygfr
	 kzLnxgrwixs8LCWZlM/66w2wolcmC3OU/uBWXzkFM2q2bZ6Iq8xKVQpR9LSjJqxRDnMmK
	 xOI9tjSm9bNhEinD9veSrm4YLG9Ktim+j0iFS3EXaornA8j00EGPVjRhUSPPtGDapnZIm
	 KxM6F+74pwjccpUyEIFsAIhS5xbLmhv675f1hnQqEI+8BvCwnmzHP3zxHgHHzXZDKrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336605;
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
	bh=mVQarqnkrIkol9gh2ChlfdLPkiAPCbTwPblXygwGrrM=;
	b=FsCh6VHuZVJyREQDsU1EN6262DH6YRfX4NQbQKbSJ9IpZ+MdBBFLIXhqCOwIZfhPoRSz
	 5pKobCxxm/b7wXJqD7m2wfX5qpqp9cpvtcgJ38jBLLUrrsTu4o+uNdG/EIzKkUqe/Bo24
	 Jzys2sdVGL8Digu/gXf5DoIC6pOefmAkvwO7I0h3BSm0YIt6HVoYp+F1p+okDvkzmsjtH
	 AIon86bFiZQIyQyMnSGH/XTqx1imVX3cIkTRsxvHZs+EXdp5G6Z8vZBgZYJ/qBBEeFWh6
	 sWbpalAm22bSHllHXommYNUexzWxjJXc52RBwe5W5FvLas1MI10sZDqklXWL1SrOyUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=UAxub72z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.107
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023107.outbound.protection.outlook.com [40.107.44.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D177D606A31F;
	Tue, 15 Dec 2026 12:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D177D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=UAxub72z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bNkHSQQB/e+OtXJOV6OZz0HOlZT8xklLPzsbOCKQmU258Gr1kncuKs0vjdXOvTXRNPzHv8TlsLVLAu5Q+tZ6n4KRK5e2ovFXjuQT/kljGr2UBCXdOFAzRMEAbzMRWiLm9V2EVImSg6e28JTRvxWMRLvh8ugGtL6MzFdyQlJ8oRax2eyWAJWRC2fz42dH0sDUObgkJ7KheFOUiSCPB0HsC0Z8gdJDuez4n/C1sDg9Mfklv/zUAdbeFa5c9NmLLLqSthcFw59Ra2q9psF7xkwZY96AFbiJ/tEUHzdcg8QZvZFLsHjWZL9u5YmI+qHmlMbGJarzJcFLXu6Hskg0RjAXvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mVQarqnkrIkol9gh2ChlfdLPkiAPCbTwPblXygwGrrM=;
 b=lw9RKloY22RPgD5pd+IoKX4v/AYoaH5+aiTp3M4RzndX/qOKwDSzyvEV46zkyex7ed0qHlPHa8xVouzBns1YKK/zZtdGlsvCAnM3M8XK8cMa/FM1iESo/RpE0Ykug8FMNwedOfRLbMmCML7Zt9y36oXlScIMeXfRPYsZTHv85sCPVJUM+iqTPy0XbITW3s8NqwjCAbImssv/FK8dzmtZmlR/muYVOE0/dt4pm0+qv1FQ6WHNrIVnktHCVU+MXas0rIeJeQ1sNlMK2clTpxAn9hbfP3iXDy/ENBH/xBMwGMmFvwWAVX95B1W6toONCRiWg4KHFupwZKPY7Pg8N/ANtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mVQarqnkrIkol9gh2ChlfdLPkiAPCbTwPblXygwGrrM=;
 b=UAxub72zJJ+JRbaL81PxIZgZdSJJe0H1O3Frd8sIPUIG8kWoWV1nKkkILVyg3rANIsoGYmZmEDUq2YJUl4jTyfoPiVJ1ZEPn/RzT3zZwDTbPYe/vBjkX9NtFx7udTm0oXn7gVRUEwHAHUWzblDmZHs7+nC3BxnuxJRTR8iKeXctDra9os3Jz245I3IqvcWEySjhQL2N/YB/A+6kx3jgNZwzaRYI9YD/jQT7RcxEYMS3IiA2dHE4UofgfFOT5sskp3H1s7iGjjzMP9r6KFyTvbURDD3KZA/fXiyWZZxlMKnsEcbUtnmJf1pPTj0CJkcBxKUMYxqdVzeN3G7vwFol8Sg==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SEYPR03MB9485.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:09:59 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 12:09:59 +0000
Message-ID: <e070be0d-3166-4ceb-9203-4ca028bed7da@amlogic.com>
Date: Tue, 15 Dec 2026 20:09:56 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT v4 13/14] clk: meson: t7: Model the PLL pre-divider as
 a divider clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-13-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260967@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-260967@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SE2P216CA0013.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:117::8) To KL1PR03MB7149.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SEYPR03MB9485:EE_
X-MS-PublicTrafficType: Email
client-request-id: f9418851-5afb-45dd-89b9-51cc0cf12a06
request-id: 9646dfee-2628-4886-81d6-08df5aa45723
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|18002099003|22082099003|10067099003|261028144727099003|261022113327099003|261026140227099003|261022105027099003|261021123027099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	sxiOsYS0JXP1NSDuSXIix4OAORAECG8RMnIOryMSrZBD2nOt/pGduL7/YmrhKiOkX4tyOcRRnn1RI5Z2ZmPxGpuTBYCFFJCPxs/pTp1ezy8OD2djA6HNs7OjnmI2XDZLQ8qU4V1Sw1hfwlY9GUwYmKUgpL0Fu9o3df8GqOLvSKxX5cnsjXpXqq+3T1j7mO2iLpny0An/BK7WnIBAljjcKbY5sxtCbcxGLd+RmqmKtE9nMscyfjeffnpctH8KeZ1ZGPcDhFYpdGHUewwAoJynZjfbUuwsvwgpiGQjTRqU2ahl53FjM2h3yk7mQ0zXAB6KdMi2dwut30Tf6jposYdecJdM0AlEee+seNwz9qaBIkSjraKioHhTVHBAY7MuT5aBWX49olV8uNooCo9kg9e6INUkxQ2WafPLsUddaXUJkIZ54Gq8YtL1goyapw085cMg6z3ky9j4eBber985xB9oVwoCRsDrjG4vrgV3jzxpWM25VDvtT3r0jroZtxH9bPrwpJPo+jNQun7GzSJw2RuWD09D9EKc5tChFB6dJkUlt6L7RCOMS7QfbRnZui2l3B8QjMHDx1WPuJ7sllVm01WDee/V4bgafZLB/njBW7kNyN0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022113327099003)(261026140227099003)(261022105027099003)(261021123027099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VFp6MHVuU2xpQ01FMGg2aVZ3Zk8yb0FkV1M5WVFXNUZMSFR0b1hyNEVsZlE2?=
 =?utf-8?B?ckZyL2VCL0llcDJEVHU3THovWWk4T0xHYkZFaExXdUVZcjF5bGJ1cEM1RjlS?=
 =?utf-8?B?K0dGTEV3WTVYcWhaZXM3YU5qMHRNQ1U1d1VFSnJhM1V6N2VrZWVxNkcvZndU?=
 =?utf-8?B?RlYyVU9ZUCtOYS9EMi9RQ1dncndmUG43NEY3SUVWa2NzSzh5WGlERFRCWGMx?=
 =?utf-8?B?OGF5aEg4WXJIOWFyc0FlMVE4WUw3aFk2VVlzWnhvclY5T0dFc3Z2cWpGUjk5?=
 =?utf-8?B?eWYySEIyV2ZzVGhGa254S1JuWHFURnBLYkFBMUE0U0E3aXFEMVRlTmpKamtD?=
 =?utf-8?B?SGtYK3U1dlhQVEZUM0p4MG81RVYrQjVWbXpOMmJLREV2aVhZc3dva2xMR3NH?=
 =?utf-8?B?eVhXOThnbzJSYTN4Y1EwMHU3eFJzOTM3R1RxUmsvamJST296S0JxYlhGd1Zh?=
 =?utf-8?B?b3YvaDRzQXBlSkcycVo5NVlGdE55d2dsU3BnZkFyL0k4dEVKOGgySDNkWEk2?=
 =?utf-8?B?K0hYMTJXSXdibnZBQ09GcG1ERU1ZMVVOT0VrUFBLbmRKeXNqUkJFdW9sZVRH?=
 =?utf-8?B?SjlaOHdnalEvUGVLMUlJYnV3WVhQOGxnbm90V1dKNmE1Rm5wVXgzRTkvNHFE?=
 =?utf-8?B?MVpFajRZcml5MkxYNHhVdFpFVHJFbi9sSE02WXN5aWtTRy9zSVlScVVXY29l?=
 =?utf-8?B?OXRvTHYvY0p6aWI0ZjhidnRoMk1DV2NYM2hkaGUyQ1B0bzFWbWYrRVh2TDh1?=
 =?utf-8?B?dGo5ektydjZCdU52cHUxRFpBUFNXK2pESXA1Z2djSGNOTEtQUExuVXozTTFW?=
 =?utf-8?B?aldHWnlmOGVBSDBtWjdrdnZ6dmVMZmhEVFdPVU9iNXJYOWllU2p0SVpXdUlJ?=
 =?utf-8?B?LzR6bzFobWplRmhJODNRaXBoSm5WWXlWR29rbGZGRGZIa09SQitXZVVPR2hs?=
 =?utf-8?B?NmJVeU9TN3FxTWl1azc0cXVMRlA4d3JIbVJDSFVHeG1mcUQ2a2dvOTdrck5R?=
 =?utf-8?B?U2twR0lTTmFJeFRyZjlEWlE3UjZMUE9XdGtFNlZNRjJhMWRYeUxUSlRUdk15?=
 =?utf-8?B?L1BpRHhXSklCZXhiSDE1bENuaWU1ek9odHpTUytVZWVrRVJDRWxONlZtYWF1?=
 =?utf-8?B?dTF3elh5TU16UUN4K0htK2JQMGpNN3JGd01hRnNSWUZGS3BMTUpiUEg3RVpp?=
 =?utf-8?B?UU9pazZJRUF6R0tZQW40bVdPazhwenFjZkc3NVc3QytQRlpHaEp6SFdNTmda?=
 =?utf-8?B?MUxkRG5jWHlmWmIvUnY0VS9lQ1Y5aURlSnIrK0pQZTFyM0NxZFVMY1pGUksx?=
 =?utf-8?B?djhaUmZmMU1IVHgxblp3eGtsSVFzMUtiby9acWVFU2UrWFNCckx6Mm40aGpQ?=
 =?utf-8?B?MUREbXVudVJpZldnSHJtcnM2YlZ3SFI2Mk9xWndTNjNKbGE2VDlJbnp3RnpG?=
 =?utf-8?B?YkZzSWhzd2FUS0h5aGlHaFVoYW0vZ0t1R1FMSHBTSDYzUSs4ajN3S2VVRS9U?=
 =?utf-8?B?KzduaDBjWEJPOUY1R3Z4RDBCM0F6dlpOWmFYWm0zcW9WQWFIMUZiQjBrMS84?=
 =?utf-8?B?UHhsTU9vYU56cUxrNTRKc3dpa1ZSQkdoVkw5akoyMzVYVDc5R1NndjlRNUZ5?=
 =?utf-8?B?Q2dPQi9PSGFSQ1JZK3djWUFPRDBwU01MMyt0YXZDZEluSUtoU1p3V2M5Wk9Q?=
 =?utf-8?B?Z2tYUm9YZGp2Q1JiUmQvemJUUEJ6Ni9kRnFaSXh4bkhLZGlXWFc3RGsybkkx?=
 =?utf-8?B?eldMMlVxbXFjNHkxajMvM2RqU0EzYVZsd0didUVUemY5bmtVZU80K0ttaE9K?=
 =?utf-8?B?Z2hqZjcrWG1RZVdiaUE0SW5CSGlKZENlaWZXRHRUTzBBSHdkdGZCRzdXL2lw?=
 =?utf-8?B?MXZMeDRFbHowRDdCSnJRbUdmdGpFendjNnZYTUpueE44ZFFSM21wNGhzTkNa?=
 =?utf-8?B?Z0YwaHNzQzFGYVBzWXpUcGRqN0JQNWw1U0t2RlBnemQ2Q1lXZXg5d25iQ0NN?=
 =?utf-8?B?VlpxWTVlMW1BMldvVDh0aS9HclkwMk1UYWZSaDNUWExZQVJLUy9RdEdJdnFL?=
 =?utf-8?B?TWkxb1I5OU1kcnFCNkhINlNmbysxZ1NEUFEvNEFDVW5PZVdyRzJqRXpKeW9Y?=
 =?utf-8?B?RGM3Wml2VVNPcU9hWkZyUUM1Snp4YjBZQUc2U0s0cEREbWNESy9RSndoN0ZD?=
 =?utf-8?B?bHd0YXZmdVMwUnF2aks1R1FXaUsrcGRmZFQ2ODRmamZYL2pYRjgwZG9VQVB3?=
 =?utf-8?B?QjEwOU5ReDVLbnkvTEtDRVRmOEorOWxZSnd3N20wUmpSYjhsQk9nSTFVWjJU?=
 =?utf-8?B?Qmc4M1EzZG5GbUhKVzFmTVRqRzRzL09mNW1RcWo3NFMrdTBBM2xlUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9646dfee-2628-4886-81d6-08df5aa45723
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:09:59.4084
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: julxUsm+3RZ9VgobuXXuWv9QSroH7ZcAKjIG4kXshkqTQt+5bgKaPpEP9rtMKA/cRVJ4MWGdy134PeGWNtRtQg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB9485


On 12/10/2026 8:00 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: meson: t7: stale 0 Hz rate on t7_pcie_prediv without
>    CLK_GET_RATE_NOCACHE
> --
>
> commit 475385efb759c7c0a82344aa98201ea403b5eccd
> Author: Jian Hu <jian.hu@amlogic.com>
>
> clk: meson: t7: Model the PLL pre-divider as a divider clock
>
> This commit replaces the PLL n pre-divider parameter on Amlogic T7 PLLs
> with standalone divider clocks and makes each pre-divider the parent of
> its PLL DCO.
>
>> diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
>> index 0a622f45fa368..ac6a3c0340488 100644
>> --- a/drivers/clk/meson/t7-pll.c
>> +++ b/drivers/clk/meson/t7-pll.c
> [ ... ]
>
>> @@ -292,6 +340,24 @@ static struct clk_regmap t7_hifi_pll = {
>>        },
>>   };
>>
>> +static struct clk_regmap t7_pcie_prediv = {
>> +     .data = &(struct clk_regmap_div_data){
>> +             .offset = PCIEPLL_CTRL0,
>> +             .shift  = 10,
>> +             .width  = 5,
>> +             .table  = t7_pll_prediv_div_table,
>> +             .flags  = CLK_DIVIDER_INVALID_ZERO,
>> +     },
>> +     .hw.init = &(struct clk_init_data) {
>> +             .name = "pcie_prediv",
>> +             .ops = &clk_regmap_divider_ops,
>> +             .parent_data = &(const struct clk_parent_data) {
>> +                     .fw_name = "in0",
>> +             },
>> +             .num_parents = 1,
>> +     },
>> +};
>> +
>>   /*
>>    * The T7 PCIE PLL is fined tuned to deliver a very precise
>>    * 100MHz reference clock for the PCIe Analog PHY, and thus requires
> [ ... ]
>
>> @@ -345,10 +406,11 @@ static struct clk_regmap t7_pcie_pll_dco = {
>>        .hw.init = &(struct clk_init_data){
>>                .name = "pcie_pll_dco",
>>                .ops = &meson_clk_pcie_pll_ops,
>> -             .parent_data = &(const struct clk_parent_data) {
>> -                     .fw_name = "in0",
>> +             .parent_hws = (const struct clk_hw *[]) {
>> +                     &t7_pcie_prediv.hw
>>                },
>>                .num_parents = 1,
>> +             .flags = CLK_SET_RATE_PARENT,
>>        },
>>   };
> [Severity: Medium]
> Can t7_pcie_prediv stay stuck at a cached rate of 0 Hz after the PCIe PLL
> is enabled?
>
> t7_pcie_pll_dco uses meson_clk_pcie_pll_ops, which runs meson_clk_pll_init()
> only on enable rather than at probe time.  If PCIEPLL_CTRL0 bits [14:10]
> start at their reset value of 0, CLK_DIVIDER_INVALID_ZERO makes
> t7_pcie_prediv cache a 0 Hz rate at probe.
>
> When meson_clk_pcie_pll_enable() later writes t7_pcie_pll_init_regs
> (setting PCIEPLL_CTRL0 to 0x140c04c8) directly to hardware, cached rates
> are not refreshed.  Without CLK_GET_RATE_NOCACHE on t7_pcie_prediv, its
> rate stays 0 Hz and t7_pcie_pll_dco and its children recalculate to 0 Hz.


Correct.

The pcie_pll_dco init callback is clk_regmap_init, not meson_clk_pll_init.

The N value in init_regs will not be written in DCO clock registration.

The PCIe prediv's rate is caches as 0 HZ when t7_pcie_prediv is registered.
And read 0 via debugfs after enables t7_pcie_pll_dco.

registering DCO -->registering prediv --> .enable PCIe pll--> cat clk_summay

I will add CLK_GET_RATE_NOCACHE back to t7_pcie_prediv, as it was
in v3, so that reading the pre-divider refreshes it.

The G12A and AXG PCIe pre-dividers will get the same treatment for
consistency.

> In addition, CLK_SET_RATE_PARENT on t7_pcie_pll_dco has no effect because
> meson_clk_pcie_pll_ops defines no .set_rate callback and t7_pcie_pll_dco
> has neither .range nor .table.


Correct.

meson_clk_pcie_pll_ops has no .set_rate and t7_pcie_pll_dco has neither 
.range

nor .table, so its determine_rate() always fails and the flag has no effect.

I will drop the flag from t7_pcie_pll_dco.

The G12A and AXG PCIe pre-dividers will get the same treatment for
consistency.

> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com?part=13

--

Jian


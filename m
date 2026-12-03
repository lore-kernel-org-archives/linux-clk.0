Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.93
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796284704;
	b=h4nnbSsDydhW3XvB2MFM/ifnnODBC6xCiMClW2k1U0oQEcSS6VzDAVbQIrzOJ/ohsJAt
	 2tkK49BeLWkxTcWLfUTyVT4OEi3kDEKK55YPn9xFxQSl9X+efK6Qy45YI8tnaACKyGtoq
	 FkhnFlHVkO9668IZFblINAZ9EYDzcEgfPE6mDVM5BGYfAeIPJrPur5qsTtmNOhkBiYVSU
	 holaLsfvj6R3Y2UoobXLTPIbEkQe8a1/vl1vwlEFyZDe7xkTjgf5nIhnzVbQ0+a9ZzwQ6
	 EBJMVE8ttssTMQAjDPlu0V/eatz3BgbIQ+lPILcdkrEBF+NKRjY6mqYBacsceqOyBXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284704;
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
	bh=YUuCnJc60QVtWm+y8+Sc36Fc0XW6tlxae49G/vMk8UE=;
	b=ymlighiSqw+m9NQ9Q6i3V+vE3k3jluwfkVsTHhoTIiPkEu5XfpkLN7Ub77+FXsA5BeTQ
	 kg8TAU4DykxcqWzH5bwuDDax8xhm8JWpMOex6lZtI92/LhAH9oQRFceoHnFd16lli0GRA
	 zNu9s6aI278eiaWf8o6rGvf3LBtprPEIk55ZKDv+w1FcJGSpUd5OgVZDfuq/lzZ349VEP
	 +wumRe3tkndMp7ZiDZqCJqkNzRHki7XtEIqC4zxr9YYxXreSORE5I00ZI0S0ooTNXEE1A
	 f2bHk5ea4TqOpYvoWN5fqd/GWo9Ldd0jWVRRyUd//3yr1VjznsP/g8GggxnZ7JuPIlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=wN7nnrOE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.93
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023093.outbound.protection.outlook.com [40.107.44.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC25B606A683;
	Thu,  3 Dec 2026 07:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC25B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=wN7nnrOE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dpg+jP+NWvI5iL13WJUbiNxlBiejwCSqhstHJU1slmOl0Gjjmoto+5wkp7Qeh8SI1pY46AYvfc1lcYxwmvvlMXcQACXOvbxcWklxgoveZNRIty5Z3Yb2sauJJcuXMgVlSOqE41keQZbLoXL3gjGi/0Oo2fdwhReWe4V6ZUThXTE8yoXBbrd+iX6mjF9I2TWxJ/V8m8Ukqtb54d3vbVw6lXw8b4D/acYk6ex25m+KWzzWGo2ovrSLSaDo9LCjw6vbT39zwiz5A/iOx9cHeAHbI9XxWsqtWfO6EcbTNnbOYbBrXOrM9LPNs1X0ZoavdbXanb4gaw58BUFu//o55gST5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YUuCnJc60QVtWm+y8+Sc36Fc0XW6tlxae49G/vMk8UE=;
 b=dMwVrtz8UMbtFkxtctPUctXQyW00KKOwsOxXNjF1O6eR7nBgXRdxdfbo+CmhbibOUcnWog91kPSK7mS81vGHzKlXCmm5SpWXqZnn/2YJIBMraY3pvn4E4ITpA0BYTJ/W8GiAu8bOqRCgJYjSH4toDCZvbrX21zKr7cv1m1M3njhJCsRK/llZS0D5i8fHhpF4Fx2VKrtPwggKyKtBaUZWpSe05gcCigQfYkWemqqtcxyscNqvp8ZGmaY3oneUd0vTXUEu0oTIflecOpqy8IrEM60NQYirF9hTVbL+RroT7kUAa/SY5TO8LQsR//fhN6GjeQ8jxtaO+p0GhK17Fbq5ZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YUuCnJc60QVtWm+y8+Sc36Fc0XW6tlxae49G/vMk8UE=;
 b=wN7nnrOE2mnrKlYwF/GVPbi+jaCs02tBCj553zCDlJngiL0cALhnBZHE5Qq/MCcp6melDe05RxblCwQtWgty+X6TL9B6qqq0N1m3JyceHluidgUY+L8SEpypz1MyiSPwTRg1hOofFNE3f34fq/KOdL87vcFuDfgpuoAazyfogN+AblCwk40X4tOyXTi/S1kqdxGMqwmDH2dNCGwGYDvTyPP/T3sYsYqB6r+/GBxm/awaSpIjVYQnMhYAVYHsox+khW7T/IdipVEvLCT4cnMa9K4ljtnr8K4YnuA7+pMpcOynfW4fV8o/zw6vf7KEB6+xMfxoqDKTKKCMWyNjFDoZfA==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SEZPR03MB8183.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 3 Dec 2026
 07:58:18 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Thu, 3 Dec 2026
 07:58:18 +0000
Message-ID: <64c28a7f-9efd-488c-b78c-4f44b90a5d0b@amlogic.com>
Date: Thu, 3 Dec 2026 15:58:16 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v3 01/13] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
 <sashiko-outbox-242919@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-242919@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI2PR02CA0050.apcprd02.prod.outlook.com
 (2603:1096:4:196::11) To KL1PR03MB7149.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SEZPR03MB8183:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6002f0ae-a92f-4216-85cc-0013b1ad6859
request-id: 48184e42-5afe-4bd4-b38c-08df51133127
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|11063799006|4143699003|261009221227099003|261009223027099003|18002099003|22082099003|261013131602099003|10067099003|261028144727099003|261026140227099003|56012099006|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	cgsfx/2twYCXmZsqH46rNAAIBhR2sQSJJZ3y3bETTEaby+AHjKNU+gjn3HmbpIfGiuO+n53Q5sEt3Be/1ZEQqMa+R6vyyoCN0vDdecZhIJOy9nWKBvi0YVhbcISBiJnom2kODlEm1w/bMMFfp/dRyF/3bi7RAWuYbRwkKe8CPqjqGB944p6h7S/iY2lakBK6stO8iT3M/5sescrXCStAjRqr5AxdCtTS6ZnOjEVVfqAp7omJGPkQSNWUAtRbXLd9qN4iHkSW/ibHULstn0E7eA1TGGp20o10j+6b8XS7nfS/WO1S7Kz3xc758rEA8Oe9nJLXt3rjQxt1YS4POAoyrcLNiLx6MXNPMQd+ILuvsJU4QRgc5Y7Btn4PD8wir8kg8cOkUOjzgNDYoNyXf2orkogga1b1ZpohwM0+S+ox6HEMqsqP0xboOrQe0WKHMcwm7doBPRSn7tacfM/ojygsDWlbJkzuMWOTOdHvgM+zmFPIZZngSYC2pSKkgUdVfNcw3jjM7wPTn4lqkw4knBmmmdr5DBysCZB3ErFLhpaTtIvGGLXTlYL/doSja5FNugRZ5t1L5xbm/cYBfZSel5JiukW0cy7QWZYq1c2Z8nPzcDc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(11063799006)(4143699003)(261009221227099003)(261009223027099003)(18002099003)(22082099003)(261013131602099003)(10067099003)(261028144727099003)(261026140227099003)(56012099006)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OGxXTG1MR09ORFhtSitzS0VHT2hpK3dZaDJCYVNXOVoxUURKVVRURjVlR0p3?=
 =?utf-8?B?cU96enhWTUlmVSt2K0ljK2Z1ejJ3R2tHOG1Qclc4a1A5MFhVUWJXbXNzdlln?=
 =?utf-8?B?d2pDaWkreHVDakZBajNhdG1vQitMT0taM3RBUndmTXBlLy9raW52Wlk2cXJw?=
 =?utf-8?B?cXFtUHVtQjJvNTYxOE8zellvblRYUFNUQnB0alYwSWtYdWJvUXdUQTBFY3ow?=
 =?utf-8?B?U2hrMS90dVFoZnhOd3lQQ0ltcHZOaHUwd2ozanFWNkVNTnpKeTJ0N2Vxb0di?=
 =?utf-8?B?dTNEMEUvcnNNYTFMOWdvRC9MWWJnMHUxQ1Z3aVlWakRtT0JvZUlXZ2Rla2xI?=
 =?utf-8?B?bk5ieCtkMXZoT3ZVa3YwMjJSNUhMemduYVd1Z0p3SERvaytmSHFSRmJzOUxn?=
 =?utf-8?B?eTIyd2U5aERQVU5WcFQ4Z1pEYVE3bEdzN25MY1liNFFzMXRlQjJtVllaTmp6?=
 =?utf-8?B?WjAwSnBWWmNPVm1tamROdlhBUVUxL0Izc3YxUm5tRmZkcmFCVWRJMHBnNWZ1?=
 =?utf-8?B?anJzdXFKT1dGdllhMjdGeHNaZjdIMnJzN2NLZndsdTR6T0ptVE9wVkE4U3R5?=
 =?utf-8?B?UzVoZ1dXcnc2bitVYTRWTkJkMUhYMWtPUnk4YllIZU8xcTZCZjI5eldRR3Zh?=
 =?utf-8?B?M3dtK2JxdkZvN3RodmpQWlE2WmF6OFpqRXdKVGNFOUp4U0h2RG1WMkRBcmRJ?=
 =?utf-8?B?UWt3M21OQnlPTUNYN0lNam9sck9jVWRUczRkckNRZnA4Qjdydk1CYmVnRmZT?=
 =?utf-8?B?QTVHM0c0eFl0NWVqY0FxNGVDWjdlcDhTWkowcUxSbVdDZjZjWjJZVU5HNk5V?=
 =?utf-8?B?cVpSL0JJNnR0OHRzVlFUYkZXajZuQllkd3dsYnh4NXlKUVhGVm9uMmVlaWZq?=
 =?utf-8?B?QzR6RHlubTNXV2N1enQxUFQ5elI1R0psU3k1cXdQNSszTDlPQVB4VEZoQkkw?=
 =?utf-8?B?VDRpVklXczVadTRZUkZ6aTNzZ041TVc5aUhkVG9CU3hrcVR6bHNWVTZBVFpr?=
 =?utf-8?B?K2Z2OTdyK1A1L2VyeHhhTjhwOUpENVNObnR5RUZXeFBKMkFLS0Znazl4ZXdG?=
 =?utf-8?B?cmQ1Lyt3ekh4dWdCQXAySFZBSmU1dUFUSFFaOTQ4UGtZZlF2bXlVb1hRR1Mx?=
 =?utf-8?B?azNSbFltVVdFdFhNYmJUelZlUnFNVS8yY3MraTJkeXhhbWJnazBHQnp4MHE3?=
 =?utf-8?B?Z0kraVNGak4xbWQxZ2xLQjBvOHZLYUlMbzltcXcyTlg2TWc0QU90R2syeGhU?=
 =?utf-8?B?K3BSZDhnZFdmVGwzczNKNmp0R1dtZUU3cDNYb0R2QVdzMkZVbk8xY0YrY2dM?=
 =?utf-8?B?MXo3UHF5K09lS0lRTUJXM2RzUi9YeU5sQUg5UkVqQldiUlM0VzNDT1NRbTZR?=
 =?utf-8?B?cGhuQTVpYmN2RTZtcUdSYnJCSG5MT3ZtbE43bmFiRXJqeS9FQU1BNFo5OWsr?=
 =?utf-8?B?dWc2eFVVUzVhL0IzcXRaOUdKRXVuWnlESnZQd293dVpCaVJPdmtPTEovWXd0?=
 =?utf-8?B?bi9mTktRbmJJZEZXR3l3VTBVZFYvRi85N2l6UVF3U1NwaS96U25xNytETExD?=
 =?utf-8?B?TThkUVpCVzJJZFVnUlpQM3JFdUM1YXpFOHA3T1d0cWNUOVFWNndWTFFaSTEv?=
 =?utf-8?B?amsvSVl5S2hDSUdVNHVVNVBybnMrM2c0ZVpBcktYSGRmczlCeWtDSElPbTJa?=
 =?utf-8?B?SCtLNmloWFA4OCt4bWw2eDM4aVB1S0ZpSktIamJMNUkyNnRYMTdPTVZ0SWlu?=
 =?utf-8?B?RWk5cmRySXZhQ0s5S3JMQ2ZUUU9iWHNNT0JQQ1pleWw5aThVUXU1ckp1NEtH?=
 =?utf-8?B?ZDMrTGhqdDVUdEM4RDYrRGZJVTArQ1ZmTkFiTDYzbU5DQW5rR3ZhTGNMcDgr?=
 =?utf-8?B?V1BlYzVKWXdrVTdOVFM2ZENlSjJQdUc3dUJpY3djU08yWStZY3JsS2R2NFJq?=
 =?utf-8?B?QXg0YkJ3OUU2cURsT2hGRi8vVE91WG8rckJpdDBsc3oxanVUTVpHakxvT2dj?=
 =?utf-8?B?M1ZHZTQydXJBcHlHV2RrTU5BNEFOQW4xaTRnOWtId29wV2ZrV1VJNTlLUk0y?=
 =?utf-8?B?Y25GSEM3Y1lpZ0VNS3hCRnh6STcvSVBzaEdrWUpBM0oyVzhCU2wvd05YOG9F?=
 =?utf-8?B?dVlUSnhmeTd5RUlLeElTbnJCM3RKNnlFU0VucGZTWDFqMnczVG5MZFMyUEVX?=
 =?utf-8?B?anZyM0dIWTI2VVh2TGZvUytwdFdHOWlpazUrL2N4L1JVWFpaNHk3aUorSFJT?=
 =?utf-8?B?MU1uUU1JQVB3czBEMW9kZFVsYWNyQkFlRkZrVDdrb3g2R2ZIS0ZHYUVrVExL?=
 =?utf-8?B?Y05lRHBzUlVHMnBuN1hENEdLdnJZQUhUNGlwd0l4ZmlmUHlUZjZ1dz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48184e42-5afe-4bd4-b38c-08df51133127
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:58:18.2121
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AK5WkF4vYQVFZlvwS2or1M66tsbRurWN3KCS0NjC8oLcw0ojmFrqUBgX7J/Odwk5wzHGMUaiBgfxycau4+ILLA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB8183


On 12/1/2026 5:10 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: divider: divider_ro_determine_rate() ignores
>    CLK_DIVIDER_ALLOW_ZERO
> --
>
> commit 4e759b85217f16d179883cd2a607d512a8a7c0a5
> Author: Jian Hu <jian.hu@amlogic.com>
>
> clk: divider: Add CLK_DIVIDER_INVALID_ZERO flag
>
> This commit adds the CLK_DIVIDER_INVALID_ZERO flag so divider_recalc_rate()
> returns 0 instead of parent_rate when the decoded divisor is zero, and
> makes divider_ro_determine_rate() return -EINVAL on a zero divisor.
>
>> diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
>> index f68216c65d3df..74ae203e5ff8a 100644
>> --- a/drivers/clk/clk-divider.c
>> +++ b/drivers/clk/clk-divider.c
>> @@ -143,6 +143,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
>>
>>        div = _get_div(table, val, flags, width);
>>        if (!div) {
>> +             if (flags & CLK_DIVIDER_INVALID_ZERO)
>> +                     return 0;
>> +
>>                WARN(!(flags & CLK_DIVIDER_ALLOW_ZERO),
>>                        "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
>>                        clk_hw_get_name(hw));
>> @@ -380,6 +383,8 @@ int divider_ro_determine_rate(struct clk_hw *hw, struct clk_rate_request *req,
>>        int div;
>>
>>        div = _get_div(table, val, flags, width);
>> +     if (!div)
>> +             return -EINVAL;
> [Severity: Medium]
> Does returning -EINVAL here unconditionally break read-only dividers where
> a zero divisor is a valid divide-by-one bypass (such as those using
> CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO, like DEFINE_SG2044_DIV_RO
> in drivers/clk/sophgo/clk-sg2044.c)?
>
> When CLK_DIVIDER_INVALID_ZERO is not set, divider_recalc_rate() treats
> !div as a pass-through and returns parent_rate, whereas
> divider_ro_determine_rate() now rejects it with -EINVAL instead of treating
> div as 1.  This breaks clk_round_rate(), clk_set_rate() and parent rate
> propagation across read-only bypass dividers when the register reads 0.


You are right. 'CLK_DIVIDER_ALLOW_ZERO' is not taken into account here.

I will update the change like this:

376 int divider_ro_determine_rate(struct clk_hw *hw, struct 
clk_rate_request *req,
377                               const struct clk_div_table *table, u8 
width,
378                               unsigned long flags, unsigned int val)
379 {
380         int div;
381
382         div = _get_div(table, val, flags, width);
383         if (!div) {
384                 if (flags & CLK_DIVIDER_INVALID_ZERO)
385                         return -EINVAL;
386
387                 /* Same as divider_recalc_rate(): a zero divisor is 
a bypass */
388                 WARN(!(flags & CLK_DIVIDER_ALLOW_ZERO),
389                         "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO 
not set\n",
390                         clk_hw_get_name(hw));
391                 div = 1;
392         }

Lines 387–391 will be addressed in a separate patch to fix a 
pre-existing division-by-zero issue.

Line 384-385 will be add in the 01/13 patch.


With these modifications, the logic for `recalc_rate` and 
`ro_determine_rate` is as follows:

                                              recalc                     
         ro_determine

INVALID_ZERO                     return 0                return -EINVAL

ALLOW_ZERO                       return parent_rate         div = 1, 
Continue calculation

None                                    WARN + return parent_rate        
WARN + div = 1, Continue calculation


> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com?part=1

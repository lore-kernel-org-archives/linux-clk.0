Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797324039;
	b=qfp0f3G5IPcdLcX48y6FAgxeeYFbSmJSMiGcBfj3m4IE+QqdGrkoBzI8ZTPknuM6oNL+
	 0dN+otgmxpoC3jxnbcBOne/PrzdgBbZc9yFNm/KwNvB5f7ikp70zZ64gIKsx4HoA7GexS
	 tqq+Ghnsw5rNsi7/Wqm6Y3IKPf3URufj5yUakF78Vs/ccjxNsp6nt8er699DcPfPwlVTL
	 ZwehpEc2GPudCdYj6vdCa1Xg4Lr8Ap87KRr7GoJEgN61Oxy/bVSM9fwCVVb6qs41d/a2G
	 hCgQYXb+SXV6VPFCYA7XV60LIkpzrho59BOe9U8tk/FSAXxPbMp+RcAID7qahiZ8aNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324039;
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
	bh=tX1nG+OvarxHizy7MsyTUjqqe72+8jtMyggNzWWLKeg=;
	b=s7d3H9Q22BfoJO3g1SjprhJm+K5xuAOnOQCNP4rCc5f4Hut1WIVB8l33ukwjDB0rgV/9
	 58BE/ONfV/ejtkN0UlPtCfddjU+17yk4ZmuNWKf/2lFaDqzxX1BfDUN6RfAouRmW+cJDy
	 p5YFQwSRytYolG+MS/T7Z5IJ7JixKhWJpkkQEgNzerkrWo9RvarrFl+FUp3KMLsa0sMND
	 CjrA5E1X44D3DBPqdB09+9j9U6LwU9f0uuCJjU4mQY8M1Fd+MhZlGGkDhPZR8at3bOGqL
	 H3E4jrd2IWGUeeSsSNTjqOjdBWzGSNLip9Z0vr9gDjhEQgQN+9SmHVy7qp970SZjdtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=ykVI98Sx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.124
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023124.outbound.protection.outlook.com [52.101.127.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C79F606A31D;
	Tue, 15 Dec 2026 08:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C79F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=ykVI98Sx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t7tEqqLEl5Z3PgPMcUC45vm/Dbl0DdIrka+nAEXjjwEtwoNvm7BMxBzx+BtsEZ1ZRBlmfVQq/e2b+U3arM3Q1FeSVenOGjNnBTE7NnNUFlRJpu1by7mw4N/cAxacrqRpleSgmC0zq+Cb7kIgxU1L7YjJkXriYuVUQX1MpZJjyYQjG4Y1jnlJOANRlEidCdKgBmvBLjQIOBPoSX1dAsOluXDuzGVq7bekeEUC6B07ftvrK6KyRq35EUVWs7TnT2IPMYFtuSP3XsdxYV4KQ+RR3RH0CoT86cLaehB6r7hr1ek0a3UgUY01vMS8HffR2cYIjKusyCUssIwtMSAgLaCJUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tX1nG+OvarxHizy7MsyTUjqqe72+8jtMyggNzWWLKeg=;
 b=avn5ioDfoeFneHc34Y2nLTtiSQz6WQk4vcKVRMVGHdnoxjsX0rVU2bDBAmKZgKo+i2L3rCrP3YkmowIhCdqE5p8fM9NsQnnDTyxzFHPwGmhwWw+5xxD962EKCxKaXkPUcI/yeItTTj9oIw+xtrSPoxIZMovBGBW2ElXhduHPcp7SvWHU5H1Pc+DhCMSt0YoRQjcj0sSSysEnFs6rJwHdY4EbsbxfVZ8osgX9wXk6Urnch6NcNrk78RqP4S0byhal8oBYKlIarwJ9zYECixutE2+yqdx19ygg+A/qiIWwtzHQyf0ji4b+EgkFg8MwQjFhDPzuQt2FBL/hljxzZu8sRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tX1nG+OvarxHizy7MsyTUjqqe72+8jtMyggNzWWLKeg=;
 b=ykVI98SxfrY4I1jPVJk7JKmmwaROm5fYSNMEfn4WPa2XEe5EOLSe9YPgFCoX7Avv7SSyeYxrs8CcrDv5VT9XiUpYikFVvOeEoS6vhgHKJt1lCm3C7aH/0sFhaxMG5+FVg7Uz5ReDk1ckNVYiqdhBT38yAXolHrkduRR5g8j7LCjPmE6Y4R6ueqcF0xGeSDH1r0/DbnlEVghok+KZp6uWT6RjoNELMeovJIVH+CaMC3yn6KO+mvGmR6dKkOHll9099LXQezxR1sFoafuj5dq0ADpLNDnDlprDluqAJY0YPUm2u2AUclgXrzSjAKoYnIV9xAg6booe8m+55D9Mwqt7tQ==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by KUXPR03MB10526.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 08:40:35 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 08:40:35 +0000
Message-ID: <e1c93d57-09f6-4fbe-86f8-6a0a753678ca@amlogic.com>
Date: Tue, 15 Dec 2026 16:40:33 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT v4 08/14] clk: meson: gxbb: Model the PLL pre-divider
 as a divider clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-8-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260942@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-260942@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI3PR03CA0011.apcprd03.prod.outlook.com
 (2603:1096:4:297::6) To KL1PR03MB7149.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|KUXPR03MB10526:EE_
X-MS-PublicTrafficType: Email
client-request-id: b92eb186-7a2e-4375-b783-1ee70a82ff31
request-id: df5fe4af-fa25-4b55-4b8e-08df5a871625
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|10067099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|261021123027099003|261009223027099003|4143699003|11063799006|22082099003|56012099006|18002099003;
X-Microsoft-Antispam-Message-Info:
	O7O3FtUkHQ/jJ+/SXXjy5tKMAkfBtoKVirlvfF9yfUb4G+gbxZ17R+EaLK3XemCi48vSX8s0FpoAtJlFi6DexstqD2lIrIJFi/APKewdzAaam4QDkH3lLySkKQaipBHQtFbRXCjHCx/ArBDqSEfGLfBUnOxrfU2xrTGUjNXynXKSrThr2WSOvUrTZNC5YvPHX1Gf5C3wgGFjCnXo48SKvZ3CkH+ofiD/WdK43qXYdrG/YavS4bB1/XGUKCtalpS9ltMP6+y9KiG3PrNcJB9Fw7Xe20wrppfGZEO+CVsScOW7SdEug90K5sn9OtLSy2IItlmpCPY6TQd6yXP1jzY6USxrB0uFIMyegJHF27m58Pk48iUsGT3jWyFE8K86tRSPu4VYfX//dGuC9otL8oXmvL6V5zwPNZgATByi2Tylfeab4MuaHt3mWXIRlTq10czv/w8T1pAizaUntC+lTHJA2xxykbKqPHM+dV5ylmGYnxF2aIWjSV/1NtVISUQl8W018gHo9TvX+YvxVJT1zJr5eI4dmmNvoq7sRiaw8zys/inpfN4Hz/Oo8zEyFO0fR01ez2260njYMZ5C3i8y8jdCbTdOFH9JgCilEQk4QtHYlF4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021123027099003)(261009223027099003)(4143699003)(11063799006)(22082099003)(56012099006)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Y2xGL0YwYS8vUTM5OHZpeTNtUEkwK3dpNEkyTFg0WjRqb3FYT0RiSVlPVlVB?=
 =?utf-8?B?TFc2czFmK3F6UHQySWtlbitJVmVsWHF0bkpQMnBUR0g3OVg1aC94cFBCNjIy?=
 =?utf-8?B?amJsT0lUT0owcWxTNy9LTlowS3k2ays0TmhEcTJxWHZDQXJYVllEeTBaNTg4?=
 =?utf-8?B?OEtMZEJ1eEtxcXpwdGE2ODQzRUp5dHIvem1rZU0wZ1Q5N3V4ZFFkbC9Yd1BZ?=
 =?utf-8?B?dEVJcnkraEtjeFRvWFZYbi9rWE40aVF2ZHh4TWNvNnE4cllKWEJkQUtuRlZ5?=
 =?utf-8?B?YkR6TkhPcGQ2dTdsSDNjcUl5WkM5UzRZTWgycmZINnJ6QnZMeXBqSFJmYzZG?=
 =?utf-8?B?ZXFhUUp5dnE0L2RYLzkrNWgzek5xNkFKWXNSZXBaMGZ3VWZUcHhaRGh6QklN?=
 =?utf-8?B?bkp4WmI3WDhLQ0NPY2h0QVBvVy80bjJIcGIxWXZmTmVFTFE5Q3ZQQ0VMSVZZ?=
 =?utf-8?B?TkcvMjJSai9qcWNreXZkbWtubmpYemVjT1h3N3N0QzR4OWxCd3NkWXJQcUxj?=
 =?utf-8?B?aWxZa1BsUmlGcEkzUEwyQUU5QkNEdzB0bXY1K29qTWwybUpOcnE2dnVjUnAy?=
 =?utf-8?B?MTZkWHdISnhYK2ZOcURYZ0lCWE9XTWFrd1QzdytoVHdpeUp3UHRuWWc0Yy9Z?=
 =?utf-8?B?aVBxNE5kcm5IYVgrdmkzNlpXRUxDQkppOXRkYUdDR0c5bWlJUldRaXo4WHkv?=
 =?utf-8?B?MEFVbit0WHZtK1ZuVEIrR3E3ZnZ2emdvOGZZSnFHQ3VGYUZhRjBHRXN2bnU5?=
 =?utf-8?B?T0FYaVRHeFNycWNmM3lDYjlYSmNna0t1SkhYbXBYZVBCN2xXcWovWVp0OUZo?=
 =?utf-8?B?Yk1yM2VWdG15eEU0aWl3MHY5bTFZeXdQRDB4dFVMdzYwVGo4WUNnWnFyUlM5?=
 =?utf-8?B?VURYTFE0aDFZMXo5R2xuaDFLd1dHUjkySXZ2SXEvTGpWWms2L0pLd1JiOVJX?=
 =?utf-8?B?UGMyQ1R2UWZVY0I3emlJYVViVlFYOGptUGREQ1ZmMzFkWHZFam1uNElCUFR6?=
 =?utf-8?B?cUlqMnFmZzlPdi9GWWgraFdZOHlmQUtNR21IeGNoRGdGTC9ZL1YrWmZXc1F6?=
 =?utf-8?B?Q1U1RXpCcXhFYjVVWkFpREpkd29jZExVQklYMFB0VjhwSFRTYVQzcko5NlFY?=
 =?utf-8?B?UGZ2SlhmbTNzVVoxemorMXhKd3lXZVlTd0NEUmRGbHB2Q0lGNE05U3FvaG5m?=
 =?utf-8?B?Qm5LWVZSYkh4WEtlTDBNZ2E0TDF0Q3Z1L29FbC9ZL1RTSGJwZVdGOG9RSkxv?=
 =?utf-8?B?VFo0bGlyYnFwcisvclI4Q1lWQm4zTEN5ZmVtZnhwOFpBa3ErM1BVSXQwbFA3?=
 =?utf-8?B?NTJ2T3VvYVJMdk5sV053MVpobUJONHpBTFVZbjBGZDNPSHJmbDVLREg4YWZ0?=
 =?utf-8?B?azRkcjdLa3hlSkNPaUVoRnRWWVdSNWl5NktieVgrOTE0QTJDZ3ZJekQxdmph?=
 =?utf-8?B?em1ROXdFUTZGQ1JzaWpvVTRKdVhtYUE4RG1sSVduM2Rnc284SGp0TGdiMlJt?=
 =?utf-8?B?SDJMU1pIcmV1WUZORDE0WVFLa2ZMcmxodUhmN1Q5M01hS3dLTTRJazZpenpY?=
 =?utf-8?B?eVlDSU1kNHRBeU0wQnBOL1FycDI2RXg0UmNaWFozK1MrUlV1VjM0RG9zNEhY?=
 =?utf-8?B?ZnBOMm9JOE5WVWlOZE9FbFA2VXVpb3RwdDlubDE5RTVyNTNlVDJaZFJtY01k?=
 =?utf-8?B?VkdNWDVwOG15YkJqa0dPM1lLWmhEN2R0Vk9oamd3WXEyR1Y4UGU4NmUydkl3?=
 =?utf-8?B?NWRMcjJ3L1JZdXkxYWNZa05XU0w4YzVWYzl5SVg2bVE4OVltQnZmemFLVis5?=
 =?utf-8?B?TXp2VFR3ajEzcmVmbHFacVcrRFdOMTJsVC91dDY1MXJtV2oxZDdEVXFsMnhi?=
 =?utf-8?B?WDREYXBpNnAranc3a0IzUFlsQ0llS1hKTStLYWFKaWhlczZkQ29BN2ZEOHNF?=
 =?utf-8?B?MC9LNjhncXRmdGZZQkNQbnhjdTV1U1hMK1FUYjJhS0lwd1NFeUx3akZUekpa?=
 =?utf-8?B?cm9hZ0dOalYvMUFDYVFJOXVvQ1hWeDIrRWNUUXdKQ0s0WU1LNTlxY29UUGZq?=
 =?utf-8?B?eWsyQVZJOTJXWVM5NHpVQ0h1bTlNeEJJYXlRd0JIMjJnTSsvcWZZQmhJZ1Zo?=
 =?utf-8?B?MnBuUnFxbmtKc0ZSbW82OHpYellqRDYramhnOU9EZk11SDBYN2JzTnRnb3pB?=
 =?utf-8?B?bmt6OHV4SjV3S1I2ZE1GUndoc2h2KzFYZy9xMURGbGFzTHdjU2FiZURYdTdI?=
 =?utf-8?B?a1R2MFFhT3VyMCttQWpSM0VIaWxjSHBYNmN6aVFvWFdJekxianE0NUtaak15?=
 =?utf-8?B?THU3VjJqTlh4NllTY3ZBVEVVZGkrQ2Y3ZWI3bGJNYVZaY3BFbEJsdz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df5fe4af-fa25-4b55-4b8e-08df5a871625
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:40:35.0328
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XA8RYZtACkWl/GEbLprZTyn0LvIYUS8j1tlL7HtzxXxKG3pNO0Nem4f10uFuleUIh9JLpQtyh4jyrrw6ooqcWA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR03MB10526


On 12/10/2026 7:46 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] clk: meson: gxbb: HDMI pre-dividers use ALLOW_ZERO instead of
>    INVALID_ZERO
> - [Low] clk: meson: gxbb: redundant duplicate gxl_gp0_prediv clock
>    definition
> --
>
> commit 2f11ddcd7b26641826e9e3ffcd54fb53e990dac4
> Author: Jian Hu <jian.hu@amlogic.com>
>
> clk: meson: gxbb: Model the PLL pre-divider as a divider clock
>
> This commit splits the PLL pre-dividers out of the GXBB and GXL PLL DCO
> definitions into separate regmap divider clocks and converts the GP0 PLL
> parameter tables to pll_mult_range descriptions.
>
>> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
>> index 2d5128c0bf9e6..69ba06c367f24 100644
>> --- a/drivers/clk/meson/gxbb.c
>> +++ b/drivers/clk/meson/gxbb.c
> [ ... ]
>
>> @@ -192,6 +210,29 @@ static struct clk_fixed_factor gxbb_hdmi_pll_pre_mult = {
>>        },
>>   };
>>
>> +static struct clk_regmap gxbb_hdmi_prediv = {
>> +     .data = &(struct clk_regmap_div_data){
>> +             .offset = HHI_HDMI_PLL_CNTL,
>> +             .shift  = 9,
>> +             .width  = 5,
>> +             /* The pre-divider: divide by 1, 48 MHz input */
>> +             .flags  = CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO,
>> +     },
> [ ... ]
>
>> +static struct clk_regmap gxl_hdmi_prediv = {
>> +     .data = &(struct clk_regmap_div_data){
>> +             .offset = HHI_HDMI_PLL_CNTL,
>> +             .shift  = 9,
>> +             .width  = 5,
>> +             /*
>> +              * The pre-divider: divide by 1, 24 MHz input.
>> +              * The same applies to below.
>> +              */
>> +             .flags  = CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO,
>> +     },
> [Severity: Medium]
> Should gxbb_hdmi_prediv and gxl_hdmi_prediv use CLK_DIVIDER_INVALID_ZERO
> instead of CLK_DIVIDER_ALLOW_ZERO?
>
> With CLK_DIVIDER_ALLOW_ZERO, _get_div() turns an uninitialized zero
> pre-divider into a divide-by-1 bypass.  When HHI_HDMI_PLL_CNTL[13:9] reads
> zero out of reset before the DRM driver programs the HDMI PLL,
> divider_recalc_rate() reports 48 MHz on GXBB or 24 MHz on GXL instead of
> 0 Hz, and divider_ro_determine_rate() succeeds instead of returning -EINVAL.
>
> Before this change, meson_clk_pll_recalc_rate() returned 0 when n == 0,
> and meson_hdmi_pll_set_params() always programs N = 1 (0x200) rather than
> 0.  Earlier commit "clk: divider: Add CLK_DIVIDER_INVALID_ZERO flag" in
> this series added CLK_DIVIDER_INVALID_ZERO for this reset state.


Yes,  it should be CLK_DIVIDER_INVALID_ZERO.

This is my mistake; I will fix it.

> [ ... ]
>
>> +static struct clk_regmap gxbb_gp0_prediv = {
>> +     .data = &(struct clk_regmap_div_data){
>> +             .offset = HHI_GP0_PLL_CNTL,
>> +             .shift  = 9,
>> +             .width  = 5,
>> +             .table  = gxbb_gp0_pll_prediv_div_table,
>> +             .flags = CLK_DIVIDER_INVALID_ZERO,
>> +     },
>> +     .hw.init = &(struct clk_init_data){
>> +             .name = "gp0_prediv",
>> +             .ops = &clk_regmap_divider_ops,
>> +             .parent_data = &(const struct clk_parent_data) {
>> +                     .fw_name = "xtal",
>> +             },
>> +             .num_parents = 1,
>> +     },
>> +};
> [ ... ]
>
>> +static struct clk_regmap gxl_gp0_prediv = {
>> +     .data = &(struct clk_regmap_div_data){
>> +             .offset = HHI_GP0_PLL_CNTL,
>> +             .shift  = 9,
>> +             .width  = 5,
>> +             .table  = gxbb_gp0_pll_prediv_div_table,
>> +             .flags  = CLK_DIVIDER_INVALID_ZERO,
>> +     },
>> +     .hw.init = &(struct clk_init_data){
>> +             .name = "gp0_prediv",
>> +             .ops = &clk_regmap_divider_ops,
>>                .parent_data = &(const struct clk_parent_data) {
>>                        .fw_name = "xtal",
>>                },
>>                .num_parents = 1,
>>        },
>>   };
> [Severity: Low]
> Is gxl_gp0_prediv needed here?  It is identical to gxbb_gp0_prediv, so
> gxl_gp0_pll_dco and gxl_hw_clks[CLKID_GP0_PREDIV] can share
> &gxbb_gp0_prediv.hw directly, like gxbb_fixed_prediv and gxbb_sys_prediv.


Yes, gxbb_gp0_prediv is enough. Let GXBB and GXL share it.

I will remove gxl_gp0_prediv in v5.

> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com?part=8

--

Jian


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.81
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797325921;
	b=b6UXD+xx2YNmpo5PtmWKQ3mcSby9ibo9JjL+Bpc4Mi8Cjgl+94IbLR0HTcguU275SMON
	 E21QRTbXnLdfcqNWjW62Xa2SsADT3wEa8H4JRNIE9waEdnaqYUmrTgsX7WeCp9FCFs3pi
	 kKl/IolctS2xJ6VmAigPYbxLHdCgBkiYw2tfos4h0qSC9zlCEz153CWsXaB0qZBS2K57Z
	 JQNA40a6J0R7ewuSpyeOEVNv//pSiDUAeJ+8RfgXV8hXFaw1zcX3AtvT4kRT8Nr+88hys
	 WEDdZGLBZkyfvlBITODnIdsy2EZcfTi46jasmlqjZ0GChVibVIW4kNXZWUr0sADAReA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325921;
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
	bh=S6GscqwBvHfAajzXJdtPQNf5A3AMTx5gzKLETUcbkuA=;
	b=oyDq53Wy57wcQYOKcs7Emz5vhvb+z7aSosXSQFTssBHn4FkRJiKYkwHYFaCBdz0qNrTK
	 75sWRX4jWgp/jWZoiCMifiiv+3Sz5MAsEeLVJVqHXlHXbda5VyK0ccC5WRpaUEa0brAxq
	 DLLDtDJ3/BW5jcaLtTA7AJ2bBitPjspBtp3VNFX16gU0P5+2HIYRpy2TarS2ubMyZk03h
	 QggOClSlg1ZY9kvgfoFungAnj4D0pLHIYv0F0zJIBjLb5+eUbFkbJCJtyqbqqBotVw9pi
	 bT4fSBtmokycFUKWz28mc4IF6FyOToss6NvIsmiT5TTyQaxDNLFI+977eYRm6pqosYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=e3dowrym;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.81
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023081.outbound.protection.outlook.com [40.107.44.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25573606A31F;
	Tue, 15 Dec 2026 09:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25573606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=e3dowrym
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FfopUQtz2YjU0cGJy5ULZ7JjdAFbqpu0IvKG6mWlB2csBTYngKO8RRGT2yO3eDxQhvKX2Lulj3nqfl20+kQv/IMFjwm0e8RoYJyIecWe/WdEowpbr+k5GvjTQpWR9dvobVA1USgXDOm4hW3Rt+ChiwtaOodpWB8/0ECeq6KqEr34RjiaplnblGTPbp+uqLXvtPT6tC+jtGwG1zO15jYHOfOz3yc9J6t5c180mlyp86y1HmNWrqvDsla2MuWLCeYQayguR4TVbdJmUNCyivJrs9AbKMvtJpQCPIFU7PZaqlT16aLtXHh3ulugrHI8nSm3HYbc/5/d+OCcdxZlsHw52w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S6GscqwBvHfAajzXJdtPQNf5A3AMTx5gzKLETUcbkuA=;
 b=SFn1F/7i7KPPGb+rh5c/8YhNjPIxQ3S7Towhu77pI+I9LNP2ZfowtEFnrNG0sVu6m/pwlJJXqbT9VRWV2G02qzRtfePa5rl7Egfpyjt/WgPiv2FBhoiXJ8Wlhxug60eDfF6QkOP+cMRjgbpWrjJ8Mq6AbJJcsaeQJjf1mRWhg/b3qJqm/PJrcC8wWRG9mtioVu0LapJO6lUuGFUJbTMAc6u1jzyh6OkXsa18fT7mJ4EK0lApf2GfNQYrqJhC7w3UP7wl0GxV5AscqWY5Uzq3Kp6iKN3yPGMVNCLyeR9s4A5EFNtLdoXOhsEYzZJXn3aKz8Yv8Xd7X30rGmC87pSomg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S6GscqwBvHfAajzXJdtPQNf5A3AMTx5gzKLETUcbkuA=;
 b=e3dowrymd+yzjzOogsbdmM14PvQtGt3OQ6hUVe4LBPWWVJZwrhBHZOhkPMv5Z0BZIHGvoA+LgNseet7r7j1cYBNzYub26Y/loPr9QdWbmSABjUm3uVDjBLX1brKyDNdAq5CqM/+RMw6CzMKzY9fD3wbDobbpdUnXNkLN6kRpTCwiHZoMdGVfKk9yOg8VKwTDhyJ+/t3ZZPLpEt4I38/sMGD6T1KDlVd8IXiLhgIki05rZ1AiOvthBGdj0bi16sRvJhvcbYcvxGG272Nm3UsELwqLsdPR1Btk9oFzKrOGz6ISLlpFARHyT7bhiXkNd9dZU2fv44GjKCcDl5TGcjBeQQ==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SETPR03MB10538.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:11:57 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 09:11:56 +0000
Message-ID: <9e545f4e-6424-40a6-83e6-528051a161cd@amlogic.com>
Date: Tue, 15 Dec 2026 17:11:55 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT v4 10/14] clk: meson: meson8: Model the PLL
 pre-divider as a divider clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-10-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260953@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-260953@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SG2PR01CA0188.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::10) To KL1PR03MB7149.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SETPR03MB10538:EE_
X-MS-PublicTrafficType: Email
client-request-id: b049b638-8fa2-4752-80bd-b233a3d57618
request-id: 1fa37fa6-24f0-4fb8-a94e-08df5a8b77c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|4143699003|11063799006|261021123027099003|261026140227099003|261026121527099003|261022105027099003|18002099003|22082099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6jbmE6lJmPREUFyYTUAr2YwZN9Y/ZMSk6ZpnyMNrCWD979siHD5mQ69vkYkmejN7GlOCC89Qgb9jUohTssO+4Fc3ADs03kohlreWEq6EEcWSZocTaUDmfRjeyqw7QBsjpBuTvYGQi99qwDnnpW9mRrP5ttbXp9AsU6AUY92ZJW3TBaQ++xOnBOgK77u/TZjyfpyaTAGBUR0YLTMA4GHGkzkQs3f96VYEbrkHSg0k2Qa5nyTtj6eUaZ5gb4vDXZcE37PTglzPjqS5VkppUizu/doiMNd/pMGXPE5nvbirjTZJOCtiv72kY2IjniRGsvxLU7YSh8sb6NQN+SIxm/rS7OyWR9ilARMWFIZ8iYD7m4Huxz/aeMGGzb1BfsVb9kLwFse913Ec9l6vFt3+xgtJSRfDDNG1bY1CIHJ+3QpNVRDHeTKc+3O/KCU81PTXFNPBICcCvH8qfLToAZcotQXB04wNbMIwkK/pnFYwE7jRbwL7AKP3FTJVQuFx9tfBkaxTyO9YkuInEk6fL1veBBGaa+BO61e7N8Vl5bIFTPm/GTTu64N6bxtxZFMkmboe1USj9uXTxlbOvn/DtBTr59etv0jFm5rhlwF5WKfJE6UB8+4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(4143699003)(11063799006)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(18002099003)(22082099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261009223027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SExONDYwNGVDc3RkeTdJZmZDcmYzVWxSWDRUL0V0ZzJCV3RPRGdyRmY2SW5z?=
 =?utf-8?B?R0JwR2Y3TjlSSmJuMmwzTEdBaTdsekM1WGtYZndtNGJ2c3pRY09yT2FsL2h4?=
 =?utf-8?B?UzcwRlZNOUNYUDYyTXRxR2dRd2ViUHAzbnlraVIrOE5SQjg0dE1wL29uYVlr?=
 =?utf-8?B?UEhjb1FFbmJpTk9JNDZqc21DdDhBM2NDeGhTSElxYzhNM2E4MjlvUnBJNjFK?=
 =?utf-8?B?VzJHRFlGMkwva3FBSDVITVA3d2FydmVhMEVza0RnaU93eCtqeVVZRVpJWW9u?=
 =?utf-8?B?a05wT0xHU0RzK0pDNG8ySjU2RDc2VHVCMUFhNXphaHFIalQvK3RNWE0wajAv?=
 =?utf-8?B?MXcxWHo2UEx3VjFVU284YXE1Y2NPOTN1cXpCMTYwaC9DMUpidXk3a0I3T1hs?=
 =?utf-8?B?WldYSjhCOU1yT283aWRBZkhYRjlla2pMOGh6RUFWSkxpK3ZNQmt1LzUxUDdW?=
 =?utf-8?B?K2hja0V6Sis3QlczMTI3aHJLTVRRNTNJL0duTFJpVGVkSkZlbWNubkhDcmtk?=
 =?utf-8?B?QWZXNEdOaTJsMG5RbDI3NFhENE5VcG44ZUFmWHd5Z3hQOXNPS0c2TVZnS0t3?=
 =?utf-8?B?bkx4MkFmR3NremNLcWt0NktLbGhSTWJ1RHVBMmk3MlJHQkZCMzN1bFNBWGV1?=
 =?utf-8?B?eHREbktkLzRCZVRQVFZDamloTzMwNjZRQ1BkVzgxV3BLdXRzMUh0TnNta3Vp?=
 =?utf-8?B?dzRsUGR5MTV1S05IOVZTOE9JOUpieGFQSGVmM3Z1RGIrNHlEd0FUUTRSaXhZ?=
 =?utf-8?B?WVNPclQzOUZXVHpJcjI0ZmhJYnhRTHZheDJIYnRVZDllSkN1YlJJUGNEWFAy?=
 =?utf-8?B?c1FoMHRiSjQ3Z2lJSXk3UzdiWW92alFwb2M4ZnRlZDVEYW5takNtYlF4S3Na?=
 =?utf-8?B?MTBHV0Ixc0hsRGtZUWFWcE42b2pZcU1oQURNYXJ6bmczMEFIZ01DKy9mYmdE?=
 =?utf-8?B?MlFYei9sMC91azFSNkxnZzBYbnpCMG5RNUczblJhMFNiMFJSdXdiMVpFTms2?=
 =?utf-8?B?ckhqSk5yQm1pbFVucHBqa0s5Ryt3UUgvZXhWSzYyb3RkeUJVa2NuQVZaM04v?=
 =?utf-8?B?QWIvZzg5RW5STDdHOG5xaCtVTUtuOTVkQ013N2tyUXlFZG9iRmgvSUxMNENF?=
 =?utf-8?B?bExyQjl6cGxMK3cyWitOdzhtWVZVblVpR0tLU0doV1FSUU1qVTlYWTFEeU9o?=
 =?utf-8?B?Z0dVa0EzWFROMWhYYUI3Q2NIc2tpd1Q0eHh6MDlMTEFCbm1TR0Y0Y0xIVlBt?=
 =?utf-8?B?SGc5UkdlN1FBK1U4cTIycHpWd1d1WllTY1hPQmlqUDZCRU8vV2pMSHE4WWpj?=
 =?utf-8?B?NjU2cHFOWUE1SlZRakYxZzBRTWQwbUxtUlVjRDh5N0g3NUhMWURkVUFhRUpG?=
 =?utf-8?B?bmJBd2lESEJwcTR3cHpKVjU5L0FlZjYra0tuWUZJZlh4d0lEZEVCUEVnZ2Rp?=
 =?utf-8?B?Q0pzTmNOazF3LzIrRWpkcVRGSkZhWmpOcVBZVWlSSXNnTXZHSENCYjdoNlpQ?=
 =?utf-8?B?cHdwNlZqaWNTV1pXOC93Wmt0QXRGVCsxUXNYY1VHd3B4RXJWVFUzSENLdEgv?=
 =?utf-8?B?TlhkSHRkUTVDak1McWlxVnpPNjFZSHcxTkdIaE1JTU1aQks2YWxEakhKRFlx?=
 =?utf-8?B?ZWNPMlJ5dnhrT0dQOWVxMDVBQ01aN3dOVzBPR2VyRDJSVDFhS2NqVm5Yb25T?=
 =?utf-8?B?QU55M3Fmek1wMnQ1TTd4UjhBMjgwTDlwb25VUXN2bUlqQ2ZrcDlob1AyOWJn?=
 =?utf-8?B?V1JST0ZpTTRNU0MwcndTU3NkSHBXUnJld1Q5cGhuUHdQQy9YRmI2aEx1Q05I?=
 =?utf-8?B?YVFKQTlFRTUveFpCWFlYb0VPemxyTVZsa2lld0xLUGFLaG40Q01HTEEvb1o4?=
 =?utf-8?B?UzFLT2dESVV2S0lLZloxTjJRQm9sS0s5bW5ROThwVkxYeG95VUhCZVlhQnNX?=
 =?utf-8?B?MnlncEdsU1QyTXNmekNFeWxpTWpTUE1CZ1h2YlVXV3E0QVZlc3RFc0FCdmo5?=
 =?utf-8?B?d1Fwa0tSMEZJM1hlaTh5c1lOVUJJcHVzMmloRHc2YVB3LzFORWlwd0kzSDZO?=
 =?utf-8?B?Y1IxRnI2bjdOemhnUnpGMHVLMElsbWFoS3Z2MWlNSHNxbk1NS3phUDhTbitT?=
 =?utf-8?B?T3hEOEkvd1FTNWZsUDArZjVaRC9hREJSNEw0MnpIYkkwMEFGd0hSajBBVjhl?=
 =?utf-8?B?RUp5WXVWc2xMWCtkZVJkZlg3TldFS1VGL01hMWNWMHR0YWFNMUZFZ09IUVNU?=
 =?utf-8?B?NmgyTHc4NXBUR2xpdmhNRWh4SlEvbEJGeHhnZjl4c3RXWDVhd1Vxd3Awcjha?=
 =?utf-8?B?SytoY0FMZjN0cGhoTkQrdldPYktWa1J5Z2pzZDdDdVdCSWIxNDkrZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1fa37fa6-24f0-4fb8-a94e-08df5a8b77c7
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:11:56.7531
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 57wKpUWYSaC2MPn/t1B3XVvDH1fxI3VYy18A0NpZHq+R5t+oKe3plHiGTCP+VqzWVm5G3ltbG+YetRiXK1yYag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SETPR03MB10538


On 12/10/2026 7:53 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: meson: meson8b: single-entry prediv tables report 0 Hz
>    for valid N
> --
>
> commit 7b37b750a8a70079107e1573066038bec716cd64
> Author: Jian Hu <jian.hu@amlogic.com>
>
> clk: meson: meson8: Model the PLL pre-divider as a divider clock
>
> This commit replaces the embedded n pre-divider parameter in the Meson8,
> Meson8b, and Meson8m2 PLL DCO clocks with separate divider clocks wired
> as their parents, and updates the GP PLL parameter table accordingly.
>
>> diff --git a/drivers/clk/meson/meson8b.c b/drivers/clk/meson/meson8b.c
>> index bc029c6ab622d..41919e950a0bc 100644
>> --- a/drivers/clk/meson/meson8b.c
>> +++ b/drivers/clk/meson/meson8b.c
> [ ... ]
>
>> @@ -185,17 +201,42 @@ static struct clk_regmap meson8b_fixed_pll = {
>>        },
>>   };
>>
>> +/* Force the pre-divider at 1 to minimize PLL jitter */
>> +static const struct clk_div_table meson8b_pll_prediv_div_table[] = {
>> +     { .val = 1, .div = 1 },
>> +     { /* sentinel */ }
>> +};
>> +
>> +static struct clk_regmap meson8b_hdmi_prediv = {
>> +     .data = &(struct clk_regmap_div_data){
>> +             .offset = HHI_VID_PLL_CNTL,
>> +             .shift  = 10,
>> +             .width  = 5,
>> +             .table  = meson8b_pll_prediv_div_table,
>> +             .flags  = CLK_DIVIDER_INVALID_ZERO,
>> +     },
> [Severity: Medium]
> Can this single-entry divider table combined with CLK_DIVIDER_INVALID_ZERO
> cause divider_recalc_rate() to report 0 Hz for valid boot-time pre-divider
> settings?
>
> Previously, meson_clk_pll_recalc_rate() divided by any non-zero 5-bit n
> value (1..31).  With a table-backed divider, _get_table_div() returns 0
> for any register value not in the table, which divider_recalc_rate()
> converts to 0 Hz when CLK_DIVIDER_INVALID_ZERO is set.
>
> If the bootloader leaves HDMI PLL, SYS PLL (meson8b_sys_prediv), or GP PLL
> (meson8m2_gp_prediv with meson8b_gp_prediv_div_table) using any other
> valid pre-divider value, the pre-divider, PLL, and downstream clocks will
> report 0 Hz until reprogrammed.


The bootloader and the kernel pll follow the same rule: the valid value 
for N is

fixed at 1.

And meson8b gp N is fixed at 3 now.

The hardware requirement N is a fixed value.

So the bootloader will not use other value.

> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com?part=10

--

Jian


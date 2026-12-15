Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.103
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797324733;
	b=RbrZea49citaAO4Fn8Qgzhu2LeYzR9pBu7GAxRLxKAUVLcxiaxWRYGaNwks/k+DOPvMj
	 sztjx+iOYnfCVb2H9/Pj1nhJnkIWKWYX+DnSo8UXqDhupd/xe2IwEMAhv3pKn1UkB36f/
	 NuGyWnYZ/Z765uqDAaWw9lpfObqww5dYHWCKO2IQeoHp2QKyE4h1wjHlBm1w87C5hN5Hb
	 AzrOUjkS2/MvWoYLUSdqwsBZvV8oS/Brv1RcFa3JUKNm9tP43JJMnTkVR7VCgQcG559jI
	 zD8FfJiVS4aUAmlBt1Xx0yo8k05HtGFq2JpijajYiieFH/DJFs2dcidL91+bIkwK+nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324733;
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
	bh=lbjmDOrHPhW9079I9MWm7BnDxqVSfM4BWbTlQaP8R0E=;
	b=Uor57Qjdr8Pt5psK5AC0dCoSeIO4LUxByU08jPsh+AykiZgR/T3S9dWcUvLNB5IVqTvE
	 zsmElFl0J5I9yFCxWCEBPfCTfiADpb2lBI00OG6nLxHPh+/Dtplbl/a4AraxvgiUSVAf2
	 lwtIFayQEBWQg1f/GfSeg6YQuhDVD01DkiTOacN7ODiTlF3WdDfV+tW2vAMyF8TtalOVx
	 knbbKf9Ocih9SaNQCbwiPrIZJSTUCxD4IQTMzusSmspoKj5ateqnCIlE6E/KGZQjZojQU
	 IfJzyXOBJaEqxc7SUDGOCqDheAaD1Muc9FVLVyHWA+EiL1D3bmC1v0TttQES5vBvNXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=lPVZ8skX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.103
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023103.outbound.protection.outlook.com [52.101.127.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CEF2606A31F;
	Tue, 15 Dec 2026 08:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CEF2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=lPVZ8skX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LsP6JJwQJcdc3tYGx28ssQjGNVyUAAUkIFnudp+QP+u3FjLTeWSHBYA6ai9WC7Z4Srq8Stk8sU/MLqVVfq7PLLDJXi7KYSKU6rSvCBrVrg9X49H/kVfQ+RyLh4ZoX7pLgEAHcwqLjQ+TFeywXeexeb/chZjGy3FUaYQsrCEGDMHU9iAco+mks5wK5D/tA1YH8EzXn5DNSV9o2XiHzuTmc1FZybf9wkle5OK7mW85hUgcLu0APX6I0I8Kz46+OjM8oeZNoaf7tTtJ9MKGgM+/MxMy+1lovyE1CgwMwg/n2DFcMTk2E4MMwDMuI/U3RBmP0FeRBlVFNGX7/XY6k5Rw+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lbjmDOrHPhW9079I9MWm7BnDxqVSfM4BWbTlQaP8R0E=;
 b=ASm518+Ib55vit52oeH123zQ4tP9PGzvDt4fHy7+l4wW0Sb1oT/Op0eOhOy64tyHOKaLxGHQrhpWPDXfuTez7rZPS+x1LD2OzdpVhM83ktvhf2ZHaX15Kr1iOOX3Doa2siqTM9A77MDw6/Dvgo1aw8odLB4YK1j/OF/ZvAjf7ksh3sVuAzCqIpTqwi13GmVw3MfOUsEkYyhRXwBMbt2PND38mRT1G8nMWOg28/0r+JKGl5qXLPxlFoyUQq9UVJJG71jLMoSpka4A4y1Wmmwx7BJHUn5Gz2fSl308mjdV7xJiUxDFdIB3PDe7piRXnJHpqW2OwtwU0OgF4lksB4Fi3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lbjmDOrHPhW9079I9MWm7BnDxqVSfM4BWbTlQaP8R0E=;
 b=lPVZ8skXMhDPLPkp/DPTayxI+IWTsae9nq9T67blK3YZ+cT4Eb+S5T2gEj3NiDRGQpy8NiEH8ktf6BhvLZ3Uo3IKW7A5qSehHmq9TBcMaxSDFPQU1cjaNxUGDhW/nsZql0HlmFv5KGhsHTQydilvKh20CfbyoUndDilmK4MfDQzjT8ZJ0+GoVpHC+OaINQK9Rc5F5Jst+ef8voohsgqzafuDDeCjEKCrmZPrJhrN+wq+CE5oQGTn5bKUeOsUvTgPB9yDfPwPJPpAoQbXgDc4ZRFEkvDH7yJ9eAi5nOTiwOISnHVF+Jhh7LWpJNS/w74l3H7qadOvE6VYqLAT4nRO1w==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SG2PR03MB6586.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 08:52:07 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 08:52:07 +0000
Message-ID: <b824def1-386b-4510-a6ff-a76857b65baf@amlogic.com>
Date: Tue, 15 Dec 2026 16:52:04 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT v4 09/14] clk: meson: g12a: Model the PLL pre-divider
 as a divider clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-9-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260945@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-260945@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SL2P216CA0165.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:1b::15) To KL1PR03MB7149.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SG2PR03MB6586:EE_
X-MS-PublicTrafficType: Email
client-request-id: e5c95e3f-493d-416c-bb56-0dc48e05333b
request-id: a491b613-b9ec-4c56-35f3-08df5a88b298
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|56012099006|11063799006|4143699003|18002099003|22082099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	d1+CkUcRDsmTNSjwmUK2bTD3kmjK2zIyhmkJ/KEQOzNev6Nwisyli8nBWc6L2kxetGM71+NnRJo2mEKgbjacMDoFZtfZ4E0Ps6tBe4ktgWc18/axVK4/KBmt1xa+EX3b1lsNyn6xZhuBa4KXq+SlyK6kJAnzLqZjoT0z9ZHJ8z2SN4A/BIkW6Mh7Q3paUvmzP81poLA1vTrmftltBDOV0+W6UbjaClYHsEjqHGjMuFdxUMlobcRn4eIcC6hSJb8OEH+o8zW1hxJk1YnEFkRtVxCKsQMXbKptwgPhqfeLIoPLZQOaQPmosDMk8Kh9hsyRp/2XDvDB+4mhP2mFRwAUXQclGgNKz9Z7iDlZUhUskMs/5RQX1oTrSOXyP0pXFFVw7U5ISxVXzACEVamNERROBWotTrKLLPWQSgwIxYZGobVNa1Cn0DZuLI03UZNgnjmbbU7Ucs6Kv99p0i5ngMO4ly0i6ZSI29ihU/76JH+/5BcFCyWafsLFgliodqO8FlWF1ZOFt7uQFLsMCF7M3f9MyEK44howP53OjBFHFYMsUUnPpP4T3QT2DsRxsDGwmsskoKhKiNwd0iQ5ul1/WZ6CD9LRrcjaaVekLxzABVtRihg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cmFOZmNrMXMvQVBMWlAyQWJpQzI4OGNLanIyK1V5b0dwUXE0V01lTHFraE92?=
 =?utf-8?B?cjV0MFNmdE5IQjduRzN0MWI4WnFCdmJyelpabERlcWdqL2V3VTRNOWEvUXlV?=
 =?utf-8?B?amh4dlZwa3NZOUZxclI3ejJWUktTbktGMEJrTkpJY3F4ekVHdytETnVNeTVx?=
 =?utf-8?B?OEZjUXUvVnc3Y081OGFyYVQrK1pBazhtV0pramF5VFVTN3JBeWU4ZnZsNVJP?=
 =?utf-8?B?Ync0RVVHdGtMaWM0OXd3cVA3aitHZmkxYWNLM21iaUtadzVab0RMN0xzTjZT?=
 =?utf-8?B?VDNBWTlnTWJoYlZWL3RsSWVJcVhxSGVlVW1PZm9IczcySkRCWDRmSjVSTG9K?=
 =?utf-8?B?ck5JNWdDWUlTcW5qcWRicXExL3VEeE1ZTzl4RHk2VjJvQ3J5MHNwT3hKTGtV?=
 =?utf-8?B?VWtGUE56TUdaU3ZVb3pEeXNaOEJQNjB2UE42M3FaaE1EblQyWFN3aUgzVmFi?=
 =?utf-8?B?U1Z1bUFlZU1BZlkzUGVIbzkyVXhDQ3dkUmdLVTJFckcxVTBoSTUxSGZIMVNC?=
 =?utf-8?B?S096QWNqVXZDUGE0RUY5VC8yeUl1S2duT1c2dWtJc3VFK1lZZlQvQ2ZLOEYr?=
 =?utf-8?B?V2ZNL1o2NnJyL09PaUw4bjl1RU5LWCtHQUxGOWVMSGY4cmRpanBvVGhhN3U0?=
 =?utf-8?B?ZXdHZ0ZETlhKVGRQOXpubEtXMGJzMTlXL3VhdFUrWGRPYkh4b2grTVFsR01n?=
 =?utf-8?B?eVgwRFdIaGovSlB4ZmczYmU4QmkwQVJETkdBU0ZWTDdnT0QzQllzTDR1SGlC?=
 =?utf-8?B?SGVyVC8vL3hXR3pjTWdGSkI3R0loc3luc2pDYmhuMGRSM1dqVjdiZS9lY1JU?=
 =?utf-8?B?d2NwUkk3M3F4VytTaFFBVUZIUU9vb1RqV09VTGFMdktBWmJvK2R4NjFVUHEy?=
 =?utf-8?B?WFJHKzRWL3VLT3IrbWtDU2tqczFNMG1qK29lenFNd1pITGd4bjR3RWlBWmdP?=
 =?utf-8?B?QS8yY1NyaGRSaGhvVTZkYnRkUGt1ZFNPdUVTT1hoV1pVYmx2OTBKVjZEeDc3?=
 =?utf-8?B?RC83VkZrSEdzNUtVd2Vpd29mTytvdE9sMW8wTnpjOEVvTWR3cWZXWXk1TVFP?=
 =?utf-8?B?SS9kT2xVWDcyYUdaRkpBMU1oZkNpZUtwb28vYjdoY09ISVA5UDVHK1J6S2Fp?=
 =?utf-8?B?V2J3MjhZNVRqaU5WaGpTUk9qMVU2L2ZPS0dtT09BU1JRMzhscXZJSmg3Mjdk?=
 =?utf-8?B?NlJiTVZVYi9YRHJzY1YwV3hsanhURWpqTlZ6UXlwWXRFaUZNNmhEWm50eGJj?=
 =?utf-8?B?TitiT01DMDIvaG00VmJqMEwxWGIzTHVYVHlNcDRnNmNqbHhHNDRDMDV5WFhz?=
 =?utf-8?B?dDZYdit3QnNDWWpYRFhhVGVzcHJFdjh0SFVPaFRFMGdpZGoxOURUdC9JZTE0?=
 =?utf-8?B?aVBtV2RHSnBZc3Y3V2VydGpENEZyeWFoeWtFLzMyMjJEUU1SNDVPS0ZaTXVk?=
 =?utf-8?B?OURBa0hYVnJROCsvdUl0K0tDcHFHWG9mYjljU242U0YwK3MwUFRmWmlCQWtP?=
 =?utf-8?B?WldJWkR2ZEpNVTNEazdxOTNWclhWYkNOWkNTbXVKWCszUnpvZ2VaRXZCSFpO?=
 =?utf-8?B?NFRucGQ5aDBKU0V2MFpicHBLbHBmWXFqYmZrTGdIdGdiaUthL0xHQ2E4REV3?=
 =?utf-8?B?d00vVVMvcmNweWc3MjBtNEd6RVN0eEp1S1RlanQydjI1STE5WVNqTUVRL25y?=
 =?utf-8?B?elY2OFhCTG5PUUh1YkNiME9nYk83Z09OVlFrTnlxSm1aK1VDOVpxVC8vYWlN?=
 =?utf-8?B?SVltK3V3T2xJMlczZ21CNEl4M2lTTnlvTmRUYUsvRGQrS0hEc2VjOEZsMVRp?=
 =?utf-8?B?Wk5ybmJJVE5XeW1GZVRvT09ndmN5dUR3QUtzNW1iVG96U01JTmJxZUl3NnhK?=
 =?utf-8?B?VElqL211L3dZNlJnWkpBcEdLRWNtcFJWZklTZG9MNTkzb3REcTVGRXpyOW0w?=
 =?utf-8?B?UUthTTRtRmNOR21KRDNLR1dJa0JwS2k3aUFXV2pqUjk0OXFBb09OWG1sV2Jr?=
 =?utf-8?B?T1c0Y2VqNStKUm9yZnMrblhXcVcxZjhuUU51WmVOamV2UjFEMm1yZTRvS0hx?=
 =?utf-8?B?ZWZTSWZ4SjJrN2tTcUhmWWJ5UGhvMzB2RExML1FkWCtLb0pVKzY1aXlwSVNp?=
 =?utf-8?B?d0lmR1NDRVUrZnlzMHZaVUZjTG05bmdmUjNQbStUekRabkxHYXIwRlpjZVlt?=
 =?utf-8?B?cnJmeWdheFh2d1JhMERNV09lR3d5UGUzYktNZ3BSc29rSU9vWTlNVXJrMmk5?=
 =?utf-8?B?dWhIekY5ajEybDc3VmExOFFJZzRjeDN1Z2NGSmRjNm9NbUwwbFN6V29WYTgw?=
 =?utf-8?B?UzE1bjdtVGtrYm9waEFib2wxbjJuK0NFNHIrNGdsK2NFOHpPVXlydz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a491b613-b9ec-4c56-35f3-08df5a88b298
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:52:06.9775
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 79AGCnItY31icV8clR2T4LBVpSlcRHRkkpR8ka6Ch6fajc2iXCRPrjlYzSqaJylZ1Ix93WdN6lE3vaEYhGWQLg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SG2PR03MB6586


On 12/10/2026 7:47 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] clk: meson: g12a: removing PLL n breaks clk_set_rate() until
>    later patch
> - [Medium] clk: meson: g12a: wrong zero-divisor flag on g12a_hdmi_prediv
> --
>

[ ... ]

> +static struct clk_regmap g12a_hdmi_prediv = {
> +     .data = &(struct clk_regmap_div_data){
> +             .offset = HHI_HDMI_PLL_CNTL0,
> +             .shift  = 10,
> +             .width  = 5,
> +             .flags  = CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO,
> +     },
> +     .hw.init = &(struct clk_init_data){
> +             .name = "hdmi_prediv",
> +             .ops = &clk_regmap_divider_ro_ops,
> +             .parent_data = &(const struct clk_parent_data) {
> +                     .fw_name = "xtal",
> +             },
> +             .num_parents = 1,
> +             /*
> +              * Display directly handle hdmi pll registers ATM, we need
> +              * NOCACHE to keep our view of the clock as accurate as possible
> +              */
> +             .flags = CLK_GET_RATE_NOCACHE,
> +     },
> +};
> [Severity: Medium]
> Should g12a_hdmi_prediv use CLK_DIVIDER_INVALID_ZERO instead of
> CLK_DIVIDER_ALLOW_ZERO?
>
> With CLK_DIVIDER_ALLOW_ZERO, _get_div() maps an uninitialized zero
> pre-divider (for example on headless boot before DRM configures HDMI) to
> a divisor of 1.  That causes g12a_hdmi_prediv to report 24 MHz instead of
> 0 Hz (and divider_ro_determine_rate() to succeed instead of returning
> -EINVAL), so g12a_hdmi_pll_dco and its children report a bogus non-zero
> rate whenever m or frac is non-zero.
>
> Previously, meson_clk_pll_recalc_rate() returned 0 Hz when n == 0,
> matching the hardware encoding where N = 1 is divide-by-1 and N = 0 is
> invalid.


Yes, It should be CLK_DIVIDER_ALLOW_ZERO.

>
> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com?part=9

--

Jian


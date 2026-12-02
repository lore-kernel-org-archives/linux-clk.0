Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.143
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796203179;
	b=ZkKqHwNdVSugfgrr4SfK4/uLpHSh1soaFAspLEJLZJfZXARwHQ6DST4sREcEgftcYvXF
	 OjXvTh+jwjLvXMQz7cVzlLPRUGCbsTHk4ZXIhTFxj3zQsTr6IybxLZkm4o15ll2gLzb1F
	 pwPNJV02H+52VrHbebolaaDUrA4DSPaqSplapaGCLrsS75AKX+SYQT9b6IgfkXK4WWVD4
	 fz42uTBePK/7p+7JcA4S2e8Vv9y68mBrTUaKrWB2WyWJV1rEYel5GQAbKWjbyxUgqtaRb
	 KIeICdGYaIWafkVgVXixn16JYsVF7YGxC8ytrFr95mApOEbY53ycaJ8/4LgiVAUn8Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203179;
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
	bh=YK5zBWr+rJ7aZOcSE8lUVzk3sZxeG1rWmOP+7EyqzsQ=;
	b=AJPZuwd6n+vDbdynJxYqaxATkiVVKTNMiWj+Ji4UodaB6W+XE7Y9XfS2/DVKD7W9Uc4a
	 U59ASZ9sA0fMEqMDA2ZEdZj1y/aiw2TcFuwGT6a2Jv2qYtxHd0qakC11qWJ3AvlOPnBQy
	 q9+vCtnjngKWteE6SxnWgHaaXNogbw9MsGHJAhybGqdFW5D/7ywfMH7Knq1TZjlrcx/aX
	 o8KEHp7hhKA3j9eWE+1IPXqm6E1W7XRg4YI4Eogf4DoTPbuLlv/4C/fx8Fqd412GdHblM
	 ZTgWqEjOhzjroTDBWFZEQZBRAD6O0dDj6DKZ0HM8LHWm+L759T1lsUMksZy2kPAxntA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=QClijkW+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.143
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023143.outbound.protection.outlook.com [40.107.44.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D79A606A31A;
	Wed,  2 Dec 2026 09:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D79A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=QClijkW+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fm19bq7vN5EniVdniI0QIBgjW/ithBjFn3wbvVcZXw5qC1OrogncltzByUYhMfEhN0wFZIFEqUA5Mh9Vpq4i+pd8pTYiuxeKvo2lLTRB1OU4Pnwg0Th3KEibk7b1pUwZRPmbdyJ52YcfK3Z/B9u8SvBbpMPwlHSombubVAWtDgRSzQub2fcLfmYAOsx1RtjJrSMo2i6sp/7zCrA+lkbj8CqFw0oWfKDRkias756URFtMXqLZNZE+5l2SzzmfRGd8hWbFoWD7io0UneAS89kIE9A3IbibiYsypSzVsDqux2ZZOf1V9lSS9ecF4jYOilzgPV64HltSckVjj1w3AZjnwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YK5zBWr+rJ7aZOcSE8lUVzk3sZxeG1rWmOP+7EyqzsQ=;
 b=RkTASXFSBCrQLs1dciNRWJ1iRhmS9tsCnYDDlpFzkK75GOXbI5WrxY1oZc3OOdD4s7M3IxVob4oXi4Je9jqto/nmAm27frYqnZsHZGHf+Rjjxs4cPmlfjurnZDwkU/kwtrWXc3Lovd8Xn+sC1BQg1P/2+Ky75e1rJKgtwyFyENB4QayH/wE8Ip2j8jkzwbp8J8zXzzlurfWlyUirS5tH+IYuPmyDdOINsptijyH49GinJXI7nS/bKM5FsJKzVbUcR2ggxJQofNNRLaWag9XTKI756hTL3iT/2JBEOhvMgrBoqkBCDBKfb0Im8IKY1wYlE2hbFNFFrjM8BuppXINkcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YK5zBWr+rJ7aZOcSE8lUVzk3sZxeG1rWmOP+7EyqzsQ=;
 b=QClijkW+97NTgLErrCDXX6AYe7QpRxk+okUCWRmQIpq18PZZ4XROilNYcxqN2KAtYS4KmE426PS6t0Lm8VuakojVEITsEUkMYOegiAtj5FCHh2mtG0r9A4WZ5sWdck3XtluVgDchthg6ENxFcFYZtN5un6L7xRoQ82KruV1wkJtYPEKPBG4g/vC5kGr2y4JDMVJ9GhvxtlPCQ0liX+svhXziErtXgPPMOr3GcjRvQ4YfADkdwP2/ObzZPb+ijFx7+EZFZQ1Q6FPi7fTC/jkTM8c9eGFJJkBontFQlmczn8C8i1g+z1B0/4MKuDLL3fKy+lmzcGVV/Oubq9dWn21MzA==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by KU2PPF5FB3746AA.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 2 Dec
 2026 09:19:32 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 09:19:32 +0000
Message-ID: <77c5295f-f5f9-4b43-b4ab-265300d0897a@amlogic.com>
Date: Wed, 2 Dec 2026 17:19:31 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v3 07/13] clk: meson: gxbb: Model the PLL
 pre-divider as a divider clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
 <sashiko-outbox-242942@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-242942@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SG2P153CA0027.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::14)
 To KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|KU2PPF5FB3746AA:EE_
X-MS-PublicTrafficType: Email
client-request-id: 64fa87df-80f9-4be0-869f-4add3cf18acf
request-id: 9f18f7e0-a7ae-43d2-e192-08df50556008
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	5kKylCZmMv62LrR4HEEf2LVJtQXqRUo0RIXxKAj+mbwERRBmembbuIXng3873Z2UFwk7/eZO1e31NaVYyyVPjxRVHshvsvCitIkvXg54287trERxTolQs8Ru4v0xLg5KYrC12e0ajzjDPeTiXmwIQO1KUBbzHeGEQ/64EY5Iq6BZ/8t7vNmju+RL7ii+xngo99B4dvOyIqvD4NRZCZknflun3sJ+mZLsH1S6G9O60j0Q6WNhx5RBPBDh9xyhb0vYQEvJ9ZbUcQclqePC44sucN7UG2Xhrq3OJiphI4KOQ620fZLABO5inBJYlt0liIbYDpFh6+YJu8F2JsrHyt2CjcURlEkXRtz5QQNTc9zePQ0VVtPcSrUft4MXPHs0cTACpyXSU9sgQZ4AUTgKWXqSNVBOYVc+qLnTQCL2ywBhumIpLlezPsyiUpoLJ1hKPBEOHbkrlB7ltGNzcs+6GlKfjc2aiUhPDpulbPaKyyP3WdnBWjUxYZ9byF3ceFDOAsUeFzofg1lC47FLNVjvG+2rsRpZBNxBgqFUenyYfbCpvt2jCj85kM+r47kemJ/ZZguwCkTwCzsh+VaiwK8KdcHolt9gWYTv9ZikwXyObRjrLVw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Njk3Nnd6aFFTckM5QysyUlBicVIxUFpxZjJQaTFOS3V0K01uUkk5aU90WHUy?=
 =?utf-8?B?NWRqRzRSeDFxYWZ0Q2hRalB3VHIycTZmOUFmVFBWdjRTZzl6VzNjS1BHTmVw?=
 =?utf-8?B?eVIwMVJaT1ZocldIeDVaZTlvKyt3RUVlNUVYQkg2WnJZbjQvR3VzRitKVUZN?=
 =?utf-8?B?bkRocW1vUVpRaTF0N3R5Qk1kTzVoc0U2bmhOdUlkUURXZUNjSVhESWJ4d2Ja?=
 =?utf-8?B?ZGNLRzMvODBXQ0pkRXVCeVp2MmJwVXB5VjJLOFVrK09ZVGZHS0pSd1pLZ1RM?=
 =?utf-8?B?NDFkZmtUQXVGeWYwcUNNdUI0N0Q0Wk1hQ1hoOUg5ZUdXSEsyTS9XaHF1NE5q?=
 =?utf-8?B?RUwrV2pOL1l4M3F3ZjFUdjBjbTNVdG80QnUzVUZmQ295NmNlbFNFU3ZFUVlW?=
 =?utf-8?B?QmNNMWNwOUozN0dqbEFZbnQ2UkN5UWYvWkwxcVNrdUdvZzZCMXJtODlIMTdi?=
 =?utf-8?B?MXplTS9ZLy9zTjIzaFl2bWcva3NXWDJzTU85RFREMmgvQjl5WWVwY1R6d1l1?=
 =?utf-8?B?V3hINTducTdoSnFHSlYybkZwK1IzVmxJK2c3dStiM0JWYTVKbjROOHUwTXJu?=
 =?utf-8?B?N3hBNmhjUDl3KzFXUXE4ZWEvY0EwY21NYlhLRldRTEtLTjNnaDY0OWw2emZ6?=
 =?utf-8?B?KzZleUEzTlM1TnJMNzRrdEREV0VDbjltMC91REgrTW1jQzk3dm42UVYyMXBJ?=
 =?utf-8?B?NGs5Ym95Uy9kb1VOR1dNdzZ5TUhKVzM4WUxheG0ySXRjV2oxRWMxZ05mYndQ?=
 =?utf-8?B?QkRIc24rRmhFWUF5MFhFaDliVXkzUWJTcDhDRnpBdUhsRTBBdCtmV1Z6UVpj?=
 =?utf-8?B?N0s1b0NMVy9lWTRDWXRRK2Z0Qmp2LzMrcW4rOHF3QXlDdVQ2TXpPeG9ieVEv?=
 =?utf-8?B?ZGJyUjZDQ0oxVGsvNFBOci9veGdWUTRWbFhrSTQvcjJ4Q21Ud29TY216c2ZG?=
 =?utf-8?B?VnlleHVDNXRLeTMxQitpd0RUV0ZTUTJMSnByb254ZkdwYXFvU0t1ZEdra0Z5?=
 =?utf-8?B?MW1DQUhZWC9oR0gyVzhWajV6UzZBN3VPc1E2WHZaYTB1OGVXMzhzRjQrNFVW?=
 =?utf-8?B?NnBBZHdqUWhXL3lSNnRBWlVLc1dYWWhlK3BHOHA1eTZuMW1zR0ZGS1NKbE9m?=
 =?utf-8?B?SC9mNlI4RnhpdmNKL3ZNZjZVWDZvQzVEektubEdtbkV5KzdWMlNrdGRKbHFo?=
 =?utf-8?B?eDV3MlZDYjZIemhlMFR1UVgzMytVM1Y4dkVwUG5wY1JYcEw0dU5ScGtNdnQr?=
 =?utf-8?B?T3Y5VjFQUjBwSzgwODBGWVduUXhTc1dTcEpmQWN6bGtkZ0lxaTBaN3NqTitE?=
 =?utf-8?B?VEkrWklVNDI0aEwzZGhkWWNQRVk0YUtTYm1ybmVZOU51NElrdlV2dzB3ZWZC?=
 =?utf-8?B?eDE0cndhYzBkYmZ3V0VHSzVsemNaMjloSUE5ajdzckh0NnRYTnI2MU1uMEtt?=
 =?utf-8?B?U1RXaFhma2QyKzZOanRLUFdmUE15aDNDQnhsd1hJT0haTXFVMnlZdXh5eEpL?=
 =?utf-8?B?MFVlWVpWaVNEME9vc3BxeDVpc1JPa0hJUDgzMmhkRnVvUlFKSHdWb1JLK2Np?=
 =?utf-8?B?dlBGRVVuRTQ5Rnd6MDJzSDltZDUwblUxN2NjT3NTbUVHNnNnZTNLMDRQSmtx?=
 =?utf-8?B?VE9HSFJlRDFOVlJ1TW9Bako5NTJsT1VDbFdyT0RhQzhCVGV4U2dMaFF5Nk9a?=
 =?utf-8?B?U1FwcVhCbzBzTHdVZGlXTHRLWFBGQ3FzUjlTRjcwbnRLZ2lqOTRkbjZjakM1?=
 =?utf-8?B?dnVMUks5R2Z4d25LbFFwR2tjQkdVSEVRMG4yOVdOb0FROEJPOHQyVDdqeUto?=
 =?utf-8?B?YUhZMnRFSVFsdjFzNkJ6VHcxemF0cDRhTFd0eUdDRlZSNkM2RVZsUDF1Y2VF?=
 =?utf-8?B?ZElia2FzdDhId3RHU05XL05XMEJuK2svWFNKcmdHZWZsbmNnZ3V6dGcyYy9n?=
 =?utf-8?B?SzY5SVhDcFFETnduQkhYUUNEWFdRdmo0S0QyOERCc2hwdmRNcFNHSi9RNSth?=
 =?utf-8?B?L09JaWhhNnRUYVNINUFFcDlFK0dqK2NWSk1LTnhObHIvTjd3cGJCOU1VR05S?=
 =?utf-8?B?TnhyQ2MxTnRjTUViblBUcnFPMmlVbm9FcllmTFdpQjBWRStCMUM4V2RCK3I2?=
 =?utf-8?B?NSs2VExyNm4zNzhUbXBlald1ZDMxZ1JZTWc4TXNYcDYvSWU5VmhFMWdmWU8x?=
 =?utf-8?B?L0ZwN3lNY1FBT3hRbnJKemI3WksrVS9QK1NlZ2I3cXF6VEtuc1JhTVFKYU91?=
 =?utf-8?B?cDArNDd6d0lwMGpJRGVEZ0VBYlBUVDdsaDF6aXAveGxJSE16Y0RYWUg1RVJZ?=
 =?utf-8?B?U2I1ZG5LZ1ZmZ01Qc3BSU1NvSGFzT0prcmVGRS9BVVhaayt5K09nQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f18f7e0-a7ae-43d2-e192-08df50556008
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:19:32.4718
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Tfrc8zScRzHrycI7FWQRz5cYe2rh2zv3jgIZSuzSheen1oL80cnfKGtMETyE+IWepyMF6cVzpjEC0gk5rlW4xw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU2PPF5FB3746AA


On 12/1/2026 5:16 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] clk: meson: gxbb: accidental revert of gxbb_cts_encp_sel mux
>    shift to 20
> - [Medium] clk: meson: gxbb: missing zero-divisor flag on gxbb and gxl
>    hdmi_prediv
> --
>
> commit 3ea24038e4185d59261a086515637e35e0fcb1ea
> Author: Jian Hu <jian.hu@amlogic.com>
>
> clk: meson: gxbb: Model the PLL pre-divider as a divider clock
>
> This commit models the GXBB and GXL PLL pre-dividers as separate divider
> clocks parenting the DCOs and replaces the GP0 PLL parameter tables with
> multiplier ranges.
>
>> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
>> index 2d5128c0bf9e6..b7350788b73ed 100644
>> --- a/drivers/clk/meson/gxbb.c
>> +++ b/drivers/clk/meson/gxbb.c
> [ ... ]
>> @@ -192,6 +210,28 @@ static struct clk_fixed_factor gxbb_hdmi_pll_pre_mult = {
>>        },
>>   };
>>
>> +static struct clk_regmap gxbb_hdmi_prediv = {
>> +     .data = &(struct clk_regmap_div_data){
>> +             .offset = HHI_HDMI_PLL_CNTL,
>> +             .shift  = 9,
>> +             .width  = 5,
>> +             .flags  = CLK_DIVIDER_ONE_BASED,
>> +     },
>> +     .hw.init = &(struct clk_init_data){
>> +             .name = "hdmi_prediv",
>> +             .ops = &clk_regmap_divider_ro_ops,
>> +             .parent_hws = (const struct clk_hw *[]) {
>> +                     &gxbb_hdmi_pll_pre_mult.hw
>> +             },
>> +             .num_parents = 1,
>> +             /*
>> +              * Display directly handle hdmi pll registers ATM, we need
>> +              * NOCACHE to keep our view of the clock as accurate as possible
>> +              */
>> +             .flags = CLK_GET_RATE_NOCACHE,
>> +     },
>> +};
> [ ... ]
>> @@ -229,7 +264,29 @@ static struct clk_regmap gxbb_hdmi_pll_dco = {
>>                .name = "hdmi_pll_dco",
>>                .ops = &meson_clk_pll_ro_ops,
>>                .parent_hws = (const struct clk_hw *[]) {
>> -                     &gxbb_hdmi_pll_pre_mult.hw
>> +                     &gxbb_hdmi_prediv.hw
>> +             },
>> +             .num_parents = 1,
>> +             /*
>> +              * Display directly handle hdmi pll registers ATM, we need
>> +              * NOCACHE to keep our view of the clock as accurate as possible
>> +              */
>> +             .flags = CLK_GET_RATE_NOCACHE,
>> +     },
>> +};
>> +
>> +static struct clk_regmap gxl_hdmi_prediv = {
>> +     .data = &(struct clk_regmap_div_data){
>> +             .offset = HHI_HDMI_PLL_CNTL,
>> +             .shift  = 9,
>> +             .width  = 5,
>> +             .flags  = CLK_DIVIDER_ONE_BASED,
>> +     },
> [Severity: Medium]
> Should gxbb_hdmi_prediv and gxl_hdmi_prediv also set
> CLK_DIVIDER_INVALID_ZERO?
>
> Previously, meson_clk_pll_recalc_rate() returned 0 when the pre-divider n
> field read 0.  With only CLK_DIVIDER_ONE_BASED, if HHI_HDMI_PLL_CNTL[13:9]
> is 0 at boot before the display driver initializes the HDMI PLL,
> divider_recalc_rate() triggers a WARN() during clock registration and
> returns the parent rate instead of 0 Hz.


Unlike G12A, the HDMI PLL on GXL and GXBB is pre-initialized by firmware.
The divider register reads back as 1 rather than 0 at clock registration 
time,
so we do not need `CLK_DIVIDER_INVALID_ZERO` and no WARN will be triggered.


I will add comment for hdmi_prediv in v3.

>
> [ ... ]
>
>> @@ -2371,7 +2419,7 @@ static struct clk_regmap gxbb_cts_encp_sel = {
>>        .data = &(struct clk_regmap_mux_data){
>>                .offset = HHI_VID_CLK_DIV,
>>                .mask = 0xf,
>> -             .shift = 24,
>> +             .shift = 20,
>>                .table = gxbb_cts_parents_val_table,
>>        },
>>        .hw.init = &(struct clk_init_data){
> [Severity: High]
> Was this change to gxbb_cts_encp_sel.data.shift accidental?
>
> It reverts ebffd9ffac2c ("clk: meson: gxbb: fix ENCP clock selection"),
> causing cts_encp_sel to access the ENCT clock selector at bits [23:20] of
> HHI_VID_CLK_DIV instead of the ENCP clock selector at bits [27:24].


Ok, I will restore it.

> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com?part=7

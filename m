Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.142
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796645102;
	b=K6bfk0LX/hX3G35Cm8bpwGp82K3/0oSO+Zj1O0S0i6s9Me+VgQe0jxNHXkNz/5j66CX6
	 0uZ3own5d+SoApH7aKkZCWyhaAlrBOCP68ckrSxfmSr0JLWILqlfPysXBrGCInyl5KcX2
	 A+Oacww07x2rbt1dMklaWROcv4jkUpI4XsxI8J+0pv9mAQjIUJyMRfU9gItRyBJ8OM0ro
	 2r7S7wRTb7PcuYs/PQ1JlyTp25h6wIqY+eHQYJCdOFLKlmxJUNBd5i5eeUvHQBwKaAi+k
	 +a81OBnGjSoZrBTTBbtgerNa+o5v20TZjOUhNQ40AgDG0H8rruI0f3TNSg1Sp3LZNPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645102;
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
	bh=+GkzLGOBVMs8KDbl8H8Z43qm/HKu1KwvUT8VZgMZhW8=;
	b=OR70lvi5/dJXU9Fr0eRXLSRZc4LoPbLSra6TAI1dTom56FiqR1r2AsKSUquiR5oxShO6
	 kMeG0yCFrh2mrwBkTgzpz4tFqx1dKz6J8yGd9Ws/6QF1Qn4nQCj2Cp+XYNwbKEz2z9SEn
	 ZztnY2eadiWoc6xOBxyvr1rSvRhnvsYzVhDr49W/kDCUECFI1aNTPGKEo/mfRSy2zgAvP
	 eO/UuBSM4Yz8M5efonukbm7bHX4N8SKGnj8i/it8nY3EcpeVdnNgNgHX7opnTL8hZwiDp
	 n+QlcbfR33zZrvv4b+yDkzlELvrHfVzsZQO6xMffdKG7xdqlavK/REvqIuSauOHB9Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=RrlmwnJ5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.142
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022142.outbound.protection.outlook.com [52.101.126.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38608606A31D;
	Mon,  7 Dec 2026 12:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38608606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=RrlmwnJ5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UZBUed3gIKLz8vwo9eMIgZLuB5/npLuBIBHb0fmem6cG0i8BS8Sk+ixxA+rTeaYOUjj1fovqUdmKs5ZNm4KF0K0bY7tNMr8b72RVpItSfVIlZW0a7/kATYnOPky6GmW12R7i3Rimhj+8bLf3IRQlrQhDq/k7CJ7Yvv4xH9/txSbc4Z9e2Csz2INdf2Uf4fyOf2LMzZ65BoaDVayFeovjF1HH6uP6FVIiw9bACMbEb1Kgv64qF8VBIzzNKsFlI1KGkXFGxNdRaU0JLEbrdaBqloCe9xLKqDaHj1k8Kqe/jzTic4EJOgK2aKleiMbmDG99N6B6tx8Ho+0/plUJR0B0cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+GkzLGOBVMs8KDbl8H8Z43qm/HKu1KwvUT8VZgMZhW8=;
 b=PQKmwYuq8wJe3MmUmRp0PE/hrfQCfT2QCLQUSYulu8kg8ownP3TZYml+h0pcP/zwIsKDI3gcGGosenz4b9MYXnxXHYNEvFouPYJbSTCN/jcGTxAi1N75wauTN3EzHrHVlrc5J9rsRS7fNL29IFWb1hgu8GpAQW3If+5N5ZoWYnPOaTEywPd6FzZ5ncb9wVQe3d2BbScwo20LCgYea3rDJ1s8u4qCeE5liBlHpMMZm/tWDyQNd+tIP10W4UX5hlzmfxD8Lm8GJAQUW73UOOwjQvR17cjNqLBC2YdSOe1jOkUnamlxaZTz1C5cESgVpQ0F93SqlODSPFTBBjV0gvpBdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+GkzLGOBVMs8KDbl8H8Z43qm/HKu1KwvUT8VZgMZhW8=;
 b=RrlmwnJ55B6YdmSI/eA+jCdqQDRzpNmRUKYC0jL0mjVfd8WC7lSuP2p17mIwfgALhEXEVvT4iby4XUkYes8cGHV1Nl/S1z0U97rL7YoDQbG00RX60w7fHgDMKDdKGiQdTMaVB6SgLBZ1ZLG7u7TI0JZLsA018AdF+hPjDpHeEL7iFpowPKkopDc4+Qdr1EyNLcc8o3AJepjR1/Kr7VtuQgfaNzK4WGVOz0lvuno3l1/Tlpgic/A0yEdcyjuJrufiLTr+dlya1oheltkMJUt5yY09jxDsxWCQXwXGssZ3TZEiicBBgsqsm1uk4ugBOX0UyNaWspOC/4JrMo7rLebhuA==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SEZPR03MB7265.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 12:04:58 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Mon, 7 Dec 2026
 12:04:57 +0000
Message-ID: <29dbd070-4df7-4a4b-9623-93fb425256f4@amlogic.com>
Date: Mon, 7 Dec 2026 20:04:55 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v3 04/13] clk: meson: axg: Model the PLL
 pre-divider as a divider clock
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
 <179631186463.3767986.3442138496590879190.b4-review@b4>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <179631186463.3767986.3442138496590879190.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR06CA0015.apcprd06.prod.outlook.com
 (2603:1096:4:186::7) To KL1PR03MB7149.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SEZPR03MB7265:EE_
X-MS-PublicTrafficType: Email
client-request-id: 898059d3-074f-43ce-8e98-426b7fc9e6ce
request-id: b268adc5-6c19-40c4-a62c-08df545a4ff8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|261026140227099003|56012099006|10067099003|11063799006|261028144727099003|261021123027099003|261022105027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	LykFPgT3VapbcI6AxSuiznB2vAzSgI8yxlD5vqmi5jpxTojTpsIMAtGBAn73iRY2Lqai59xr6ClkkdW+yEFVGIRBVMkHXh1LL3x2xwoKbu24nR4lfOyOTzIIi0M8OC2JSG/1FCJyl9Elyzo0CttHs/7WSr6RCsscaRtwe1nXx5hx4Az9Lkqdi0dUvX2ryeAxWejcqPqtZqlM7ja00REHmMJDHhxMaEPMiDOjlLPyezaQ3eQF1CPgSt0iuuEX1+Inln/0aLm3N3a6mqRIHdTBH3yjU9CwmeWHASGfua/3PshgRAHOwA8VgavZQqpgVLB84KrTLZqEFD/HFnIPcltFRotugAWn871bv92clTQqXW4vQNb44j2W8D4/jGUmTsefVhonQr/DxsWB1ktb1f3MM4xzZdaJxVm0Sxk3t2n5BkEwWueeDEldlIlwCsbBz1jIf5ZMaJVTFHqO/tS81THGN5xOjxO0s0QsWDnr22BE/J/KK4iU5enkdnhnQz1QVPYvf4PwK4mUDFpICHgaQfKZTjZsJQuq7TOwxWhX628Brflv/JT89bwF92ce6T2mQZEZtHygpY5vF49grfJ9JM74moU7eeo1cYcdZDoNxJ8oZLQ0QNdFn9YGOPLYMfKtV718IToE5vfi9pWU/l5t5G5/2bDB4j3U3Xk4yTjz0g0S1Hc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(261026140227099003)(56012099006)(10067099003)(11063799006)(261028144727099003)(261021123027099003)(261022105027099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VVZZYkhUZzRja1ArdllYNjFxdWNYUGhwY0xIanU4S1VZdEhOeGVNYXloUmZk?=
 =?utf-8?B?VnVvSGF0Uk56NW5icnNVaFdtVVNVZEl6MlVNMkIwM21YbzY4VlVNdWVva2V5?=
 =?utf-8?B?UkI5NUV1Q0EyakFDM3lScUlsSjg2MXhCYU01LzF3V21DemFnVGhVQ1NzTFNY?=
 =?utf-8?B?RzRpQy8xT21ZT2cxb2JaZ0VPR05LNE5weGdSRnY2b0oxVGFMeTZ0RFhuWGlZ?=
 =?utf-8?B?OS9MVmI5VWZxZTJzY3NYdHN0Q2FCRXUzWTNlR1pqSlFIYU5wWnQ4WTRXd1M4?=
 =?utf-8?B?SGVHNDExb2lpbEFzbTRQb2RxZzIrRnZJQkphRDBFeDAwOFdRWDdreGFjS1VT?=
 =?utf-8?B?Q2dnT2RNSU1zZUYrMzNNQnFhWWNlT2pWUnowS1NMNEdwYmovUjFXQXhYV2k0?=
 =?utf-8?B?N2VHMEp1YmxCQjMzSnltTnE3Nlo4SGJIQ09iNzRrMHl4MU1aaVI4enFUcnFi?=
 =?utf-8?B?L3FOeTI3M1VoMjB1VjFxeGkxcVcxWmFnbXFKRWpjUnU1aDVWMDVPWk1uYnNz?=
 =?utf-8?B?SXp6aFdPdWxLWmVHR3hlKzRDdDRwM3lPdTVqcnpudkxtbEZxanhZb1N6QzAz?=
 =?utf-8?B?bjNEK3RkemN4SWg5VEcydTZsQ2dNcVl5SEJsRVJGcGNVNlZjME8yekFOWTBs?=
 =?utf-8?B?WGl5ekc5UzlpLzRzRHFWRWdOaytTOWVaUUREUy9lVGVML1NqVXN5cUJ2bTNn?=
 =?utf-8?B?dmd4V045THkwVjJuQVdpZzdIQW5nMm9uTE5BQ0t3WkVwVEdORDFpR3lJanBk?=
 =?utf-8?B?YjJrWHRkOE9MbnIzTGNaRWU0VWtzeVFkOW9PMkJ3WmtQSXNQNXpPbGtlWjlH?=
 =?utf-8?B?bW9SN3BpRlBaVmQvWU16RE9nbjNwSElDbFNSWU00Y0RCaW9TY0haUGNGK0ZU?=
 =?utf-8?B?dWE3TWZ0WklrQzhzaDZQZUNLejBxRjRHbkI4Mmg0TmROdzIyUzdkSzFmYnhO?=
 =?utf-8?B?RSszNjJHRFdwZk5JY0ZSQ2s4V2RsTEtvT3FaZkpWZCthOGV6VUhpMXRFRzRQ?=
 =?utf-8?B?TWxuSlVsbUFwVk1oemxxcU1GdmtobndLRDNNdUUvNEpjV2NCWVhocnZnL1hF?=
 =?utf-8?B?MVBkUUp2R2hScGh1bVV4SGx0a0kyRjE4bEtGZFZEanVBN2hBRWhkYWFQZllh?=
 =?utf-8?B?K203RmxIOVhKQVE0TiszRVlYcHdyWUM2OGRtS3R6djM2bWYvemxOVktrYXpB?=
 =?utf-8?B?UnFMZUQzM0xSemZ3QU9DbzNBWlEvUVFjZDRrdUtWVlVsVUtSd0hqVTFKc1A0?=
 =?utf-8?B?Y1g4N2pMYktOSmlRb2FBc3VYSnQweEFFT2U0SnpyTTE2TDlpUVBuL0x4aFdU?=
 =?utf-8?B?K1pDazNyS1hKazJoVWttV3lhekRsTDlHSGV1Zko3UzNhZXQxUUxZV3UxT2FP?=
 =?utf-8?B?UitjUTU2aTRxeHFTQThrRXM1S294YmdGelZhcXlDVXM5UXpSSlNmcmd6SGU0?=
 =?utf-8?B?bFZTZ1lOZXhBa0FpQTg4TXZ2WEtrYmk2aVFpcjVrU1NobGYwS0prYk1pdjJn?=
 =?utf-8?B?RDhHV0NDUmpHNFlTdXBncVpPS1BqeVRNR0xDYlpseUZiRHpNNThtaWY5MmpT?=
 =?utf-8?B?Z2NQcjJuK3JmVUZnK0orZHRWOVhONXZNVFU4UmNrUmVvZXpKZnM0Q2ZaOWZi?=
 =?utf-8?B?KzRuMWNxN3RtTDRyZGtlZHE1SmlaMmo1SjhDYUs1QnhXNUFmc013K2JyTnZu?=
 =?utf-8?B?MVpLYy9qUTFNR0Vhck1OV3VPNGVyR05zbDN5RDlKUngxdTRHOHFSRVdUcU9F?=
 =?utf-8?B?cWJWNjVnQU50bkRaQ3dsRytHb0dUTjl3NU9pNGxXdlh6UnNja0FXTzJFcWlh?=
 =?utf-8?B?eVVzVEVrUFY2TjlpQlAvQlB2OHpSUkc4RmZYR3crR0hiTVJ0VHVtMXlTczF2?=
 =?utf-8?B?eGNtcDU3SWtLaFNxZExUUDlndVpkWXBULzVmWVR3VFF3bUlVSzBQSjRwbTZH?=
 =?utf-8?B?T0RIRi9vcGhkSXdLNE9GbjU3Z0dkTDZYZU1SNjRBVDloN3FYRUxaYVc3cGhw?=
 =?utf-8?B?YjZaZmNOb1lwQ3lZL1ZYblNsOEdvT21JVHc4azZaUUt0Rkl2Rlg4R2kyc2Fo?=
 =?utf-8?B?WGlxWmowS0hrdXN1WVAvREo1b2puYUI0Q0JvVWlZZGRKTnR0clkrZnBzZjYy?=
 =?utf-8?B?bmN4YUEvWlpNTnA5ZW9TTEt1aFFBb3dBVXFQQ3hOdFhQYjM1aXlubWp4TWpR?=
 =?utf-8?B?UGl2WUgrbEhuVXNsUXpROFRGSk9iandxcFpFZmxmdVZsa1RhbUxGRXN0YWRU?=
 =?utf-8?B?VC9MTkFURUdyUjRlNzFJOEJjOTNrWENTUkFnMWhtMUJwMENWcWdqYlZrNFVq?=
 =?utf-8?B?RVNaVld2eHB3dmR6R1B4aHU3M2J6bndkZkRSZ3BBQUE1TjBKY2cwZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b268adc5-6c19-40c4-a62c-08df545a4ff8
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:04:57.6534
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m92zvi4m1zkeswRvCt/BvI2aorQRFh94EpTdYTFpYjDa9fZJ5Xs977Tov1tzQ7mgoVJNI+Br6VHxxp+6CP8wGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB7265


On 12/3/2026 11:31 PM, Jerome Brunet wrote:
>> The pre-divider is currently described by a dedicated n parameter,
>> although it is a plain divider between the input clock and the DCO.
>>
>> Model it as a regular divider clock and make it the parent of the DCO.
>>
>> The GP1 PLL table lists contiguous multipliers, describe it with a
>> pll_mult_range instead of a table.
> Fix the description


Ok, I will fix GP1 to GP0 in v4.

>
> Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
>
> --
> Jerome

--

Jian


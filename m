Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.113
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798702637;
	b=EOT2KS9zsxwwxWMUvKDICH/gRgR3LEWDlPeOIOdJsC7M9zilHAqLTodwpDh0lUDRcvuw
	 1ri9FfjjK1CKtAvd2PWdp9kePsw0fC9rB4tfx+YLC0lxiqpF4afsCJnLQRKwas3tgxfD5
	 LCJNH1ofhzUJwOibEI13zQNsrgEJ/zH5t4bbn6EdVIiEjhrTiWdnH22C02yVVXEZPtH+d
	 CC8gn1/YpwJ3XiwS58aVB6GaMStB2LHT9gJZBeoUjmYTjzaryY15lRRf+gCOazHhv2DOZ
	 hGhQs/5jpJfv5itlRtuRwYmCkNM4NyJ+zBRKoJSaAHm8ELP+WN8X2sfky0BbflZFyKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702637;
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
	bh=wo5Giqfswi6+PMlqSj6WF9gTpRVBY8kpld6mlE7Dt5k=;
	b=iNLdnfDYqwdRK6EzwnHaKrOd8BwQGV9pu5lyzLzcAkAxZHsjgdGzfPkubCMAzS+Tz+mg
	 I7gwdCzYjQS8fnmGKOpISup9pW9LqwByg/wDIuv6FInGqDTicKWAaryOq8DTI7XlL0bl6
	 BUGxF7+Gi590obpQfy+h/zqR3JfZKACqbSoC4Fyqc7CjdH4lRBsXr4wXn6IuaBacNzHeS
	 C8ig7lNCuKY5yCxfAyc2W+a9xv4qmV935/jWijXvPHyvB5fbsh6YeEUTuH7X5QGuPSmA1
	 o2Ded3Mr/jkDTf6qADR16fvjTH66vEQPOksa68LrSR8soUfSfMlAEhp+MuMcokPjfAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=pktJYk7h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.113
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023113.outbound.protection.outlook.com [52.101.127.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AB9606A31F;
	Thu, 31 Dec 2026 07:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1AB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=pktJYk7h
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v8eMnFAdYGjRdFmq76mJuO0hd4h2OvdBothGAdS7Sp+Hrp0yPvq20dQRPy1aSpEe3nk8wo5XzmaGavb02WUYC2G7MqiUalvFCn3lXJ5AhDVOaZJsQfW6/uTE3Kcr6UoXLb6WVh1w24+LFoFV8p54Xwg1DhxP+W4yF6TyFcJvRWQvYgq2brTbfF3EkYdPL2lpu7MHKENQ2x3kA+DXtQKngulgAoDHIQjJVxdypk58cQ5jSbnwgEy8wv6gQFwEXa4YWewxoJPvDJZK0ObC+PETw1jso5bD7QQrizl4qgu7hj9q5cKxzpuYX5K6rmQ7LeIbCSsT3OVH6MKgCKzXZHtybw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wo5Giqfswi6+PMlqSj6WF9gTpRVBY8kpld6mlE7Dt5k=;
 b=Ho4HGY9xnsMo3Kcs15d/QJX0lb7Sh6MGJlwXRv0FTcHb9MR8B00Y40GjBXX+mH9074kswJsT8hxcb2R8qrfd3FgUB73nQ1AvyBiYpj/XRfAATFsUqqPRi7dnHFQx3KqTZ/pgCgsYq+33aD1GvlSzW7RRUSt/5ggOENI/P0ArS1eXiKGC3CYXNqZlp0KIbAtS30PZBhTAk8iZzglQAMZSFWZSpn2aKGAHTe4+1jYY+DbLcPESC/9Xrs9CRxV7ujpPzDQid1p4vgZqCdatGeVp3uHc4JhIX8KOeInSgQHtPZI9Bn1vo0Lq+D8E8NkLbxqM0nXOElnlnDNKkkibfndTzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wo5Giqfswi6+PMlqSj6WF9gTpRVBY8kpld6mlE7Dt5k=;
 b=pktJYk7hC5QmCT4rp0Yp0zS1PMy/43VBZDzXsRRutPnHPwQ4DbYvkDbi3t6I29fmVctGMpnW8nuYTEaOAnRu5uq5/A5+FuaJLIMem17YCXaSgN6ikxQz/2N1UN9SqoJxH2JV949Di/ZaPH0h2zj+3NBsrFhy1hLsZr+OxebbQTg/Iofltncld6e4yeawcEitIiVeiPPkE9AqiyBVH+STu7AebsqoD5vHZY3MoP+UJ07WeBKnautcj6pcN0ixsxIYVHf2l2Jid8+5hGq6MgF71uiozBSkfZtXyL+ERc9m3iNxi0HMYNEle0CQShDZhdFJVis5rlHQimJ4oyQL6FmRww==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SI3PR03MB9933.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 07:37:13 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 07:37:13 +0000
Message-ID: <506a98be-791e-4c2e-9728-aea7b4598db2@amlogic.com>
Date: Thu, 31 Dec 2026 15:37:10 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT v5 02/16] clk: divider: Reject a zero rate in
 divider_get_val()
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com>
 <20261230-meson_refactor_n-v5-2-d2400c9284d9@amlogic.com>
 <sashiko-outbox-292795@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-292795@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SE2P216CA0146.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c8::6) To KL1PR03MB7149.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SI3PR03MB9933:EE_
X-MS-PublicTrafficType: Email
client-request-id: ea3175c9-264f-4e79-a543-b5299d541cea
request-id: cde37fed-f50a-45de-c664-08df6710e29c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|366016|1800799024|11063799006|56012099006|4143699003|261009223027099003|22082099003|18002099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	A2qk/Fy0RNEC75hrR6f9qG/j3r5W1J1Hi8EKnbkiYZAN3kFPw0WZSsnBKQ2zRmyKqcWfrAZfeuFFaJG1VeCj5fSbHXRyUVAuCDPjsGDWmijPevtgESO9Cwmv8ah8TmQYZXQnxdveenlqxPEmPXf2ikt6p8MM2qjLsLknjVNu8122iNbmrRIBwqFp9w1nq/X88k7wGCalzD3ETSwsW1Em1Slhh0Pe/gcARKCuhk322mB/xJfGKrT7V6Hgl5wfSyQrpQ5+a1vqvYA5gUZaWVaXpcwBk5ROWUZ7G57dwoP74P5GbKOBNZDSLeeb3l6zpQBnAJmW+Ymq+4CbcvUhEEbqESX/XI10OPBIv/KfQMzh94qdEHY8Zaq3YzPGW20MPQMYqzBzNTLgmBwitEwfWyCl2aESYw5O50Kz1z0L5RDdfoJvoahd3enrvSlPVYCFKOQC4G11UESBs5Z8ifetKMkiUZOyMZic5uj0pZMBEkP6NykyAYl/yi6l9QOd91HD8JgUs1/vDKEC6ic/vOQ2BmVJCmaWvVR45HxymgKninf+foPb3Y63gdG5cofyHfhRuJcF5MtF8kDgbmjoEmXE1yrFUXKMXALAmq4r/qcw8pMYDdY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(366016)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?REdTeWkzSTIrV2NVY09tWjIzM0NEdUVpdGJ0Nlk4NEowdjl1VUlxd1hiMUpL?=
 =?utf-8?B?RytnMVZ3andpaUNBY0NFQU5uR2VqZWRuUVQzMGZObWJRVmxpRkZpbzFzd1Mw?=
 =?utf-8?B?SDRVZFRhaXFJd0NwdDlLM0JLMHBwSjlTR3NlM3J6Zit4OVg0SExaUjVUNlFi?=
 =?utf-8?B?MkcrN3d4Q0hiWGR5SEE1NlFmUmJ2ZVBkYmlzY3NGUkZZalBkeStybE50aklq?=
 =?utf-8?B?Vm1WTEl4bWZRcWdsUGJPeEN0UUhtaTNzUjlSRnF0RHhxQWVFLytFbXlRNmRY?=
 =?utf-8?B?YUxGY2NYYkRlbGQyL2N2ZmRMZDkzbEdwK0V6N3dDTHdHNDVOL1l3Y2x5THFI?=
 =?utf-8?B?TGZLcXBQamFZRXZUL3hDTGdUZk9aRGVaOUpUaWsvQk1ZWUNIN1RqMjV4aGd2?=
 =?utf-8?B?YVMxQjNtSkxCZjhHY0tyUkRrQzUrTXZvSDdrdnRWWmhRcFNHTSsxTGM3RXJo?=
 =?utf-8?B?R3JzZ2pJcitPelo3T0RXdXIxUHBYYVcwV1pUSkh0YWdnWmFkNVJNVEY0YjVz?=
 =?utf-8?B?TkZydVdEU2VlUDFLcmZnejhCWlFqZ01zVHpPZ0RjaVZQQktOS1RhUmRFRVQw?=
 =?utf-8?B?RDg5Y25Jam9sTk85Z0Z6RU5OQWZOOThzMDROVVZzQ1VZWU40ZVpYOS8yeHBL?=
 =?utf-8?B?WEpxa3NiendBUVRZV2tXTGlDdHNNOEI1RExkb0tnaVJIOFhFbGI3VDNEL29y?=
 =?utf-8?B?dWMxbzdiVmRNY3N0TjdPeUZyalN6UzZKdFJzK3pJZGladTBhMTYzZndZM1l6?=
 =?utf-8?B?aU1nM2VCM25QRUVuQWxTeHNkSStiS3ovMDdTOHN1M2RUQUhZcXdhQjF3Znc3?=
 =?utf-8?B?RytZWmNuSHkxUElIZjhsVW5WUW5MdzQyWUVzTmRVd0ZJdjZ2dmlkZ1h5Tjhi?=
 =?utf-8?B?cktTb28vUGI2WWZIclpJWWlYT2Fwc091RTRCUHFSK3BMc05tdTdIYXI4YmR4?=
 =?utf-8?B?b2tORzhraStpb2lySjIvbDJ3ZWJVYTVCVE9WMVJaaXd4YkpLeU93SDF2Tk5y?=
 =?utf-8?B?RlRHSmhNdW43TkdncktQZmQxc0tZWitKdm00RUJxMmY3ZGxFaDlyenNBeXIv?=
 =?utf-8?B?NlowNzBUTnlzNDc0ZExmcEpQc0twV2ViMU0rbjZDMHh1U3JsMVRGY3ZlYWR5?=
 =?utf-8?B?UjJNNVkwdkp0UkpFWk1vRnNza1hsRzl3ZWRqTGxTSWdaQjNWQ0M2QTFxUnhQ?=
 =?utf-8?B?b0c0Q3JGQzhYWmZER1RwV016ME5rMzZtb215WEt4MkI1dElMQm9uNnNOQ0FN?=
 =?utf-8?B?SzhEWWlQM0RheExkb0VoK0d3UW1mTThxVS8rZ0t6bnozeUp5V1N2YUNoRU5O?=
 =?utf-8?B?ZzdiYmtocFFIVEJkVldLK0hkQUwyWnBaSmt2RnpaUHhHd2lIZGFyekFOU3Bo?=
 =?utf-8?B?QUJCN2Ewa1dVYjNEeGdCcmdzWTg0aW10dFdsT2hRVXVuNnowaWVMNWFmd1Jx?=
 =?utf-8?B?UW9jRXNCcTQ3dzQ5enRGRUZmY1VKMXlveE9TWjVGdWlSbjhNYlR0OGJndUVH?=
 =?utf-8?B?WVRTS09pcVFCaCtqSzVJWlk3ZWtoMnpvVUhjaU1wZnpzVDdCNHJHZTJpVVZH?=
 =?utf-8?B?akE1UzBPZzZoZDA1QWt0YytyNUcwRnk0YTNhcmNwS2F3OTUrTFAyNURScWNq?=
 =?utf-8?B?R3Flbi91WUN2eUVienZjVmJlMkVZNWQzSC90eVMvalFOc1F6dGQvNFNDOTdE?=
 =?utf-8?B?dDNZVmFsVVhrcTZ1d3IrZnJpbktERmF1NDgvRjFqQ3NhTVI3ZGNQTkxOVmxD?=
 =?utf-8?B?UDBnNWdVL1o1S25nVWdIS1hnNEZCTjFnQ3FweGg4MndLcTdNSUdQb1hVQjBU?=
 =?utf-8?B?cVdrUWdrSnc4SGxYRkd5MEhQM0RzUWMwbnNzT1oxbFNzK0gzU3FVM05mVmxB?=
 =?utf-8?B?YmZ0NTJlaVE0QlczeDF6c0M3a3JrZ0pxSmVmWnpqT1NXY3pUZDNxRXVRT0xZ?=
 =?utf-8?B?Q0V2R1htQllHbkxmU2txZzhOaFRUMlNKSzZiYklHRXUvQjRQOU1IZ0VGRys5?=
 =?utf-8?B?UitWc3NadklQRk43bVZrTmpySXpwU1JhZG1POXlMNmo5aVltMW5OUkx0T1oz?=
 =?utf-8?B?UFJSQWFkbjFneVVSYkg4dEd6M3Z3U254UnNQYjYvc2g5aXBMemZ4NndrbkZ4?=
 =?utf-8?B?U1EwV0Ivc0hGeE8wRnFDWHl6eFphR2tDQi9lMzZKbjlBbnBMQ2daMEFxdDFP?=
 =?utf-8?B?OGJqQ0ZyTEdOV0xQeXlSaTZPbzg2ZmVrS3BQUVZ2TEFrcVdvbHlLZDIvOE9N?=
 =?utf-8?B?YlRhdXZFdkk1WGQvd0NDRFpHdFhTYW5Ed3hzWGZ6YkV4ZWJnbGdjZ2ZXcDBO?=
 =?utf-8?B?a2NZMmppUWk1UXJzSSs4OGhxaHY2RW9pV2UwQXRsR0M5cjBuYmlnQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cde37fed-f50a-45de-c664-08df6710e29c
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:37:13.0619
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xvoiq1i12DldMpy/HLp2qy04WeiOqDSmgTwyzXjelELXhVm+GHy0MxSeSVhWofX3YwrOocu1j6cEnQfe4iT7hg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI3PR03MB9933


On 12/30/2026 8:31 PM, sashiko-bot@kernel.org wrote:


[ ... ]

> [Severity: Medium]
> Can returning -EINVAL here corrupt clock registers in callers that do not
> check divider_get_val() for negative errors?
>
> Previously, when table is NULL and CLK_DIVIDER_POWER_OF_TWO is unset,
> _is_valid_div() always returned true and the result was masked to width
> bits.  Now a zero rate from clk_change_rate() returns -EINVAL (0xffffffea
> as u32) to callers that store it unsigned and write it unmasked:
>
> drivers/clk/sprd/div.c:sprd_div_helper_set_rate() {
>      ...
>          val = divider_get_val(rate, parent_rate, NULL,
>                                div->width, 0);
>
>          regmap_read(common->regmap, common->reg + div->offset, &reg);
>          reg &= ~GENMASK(div->width + div->shift - 1, div->shift);
>
>          regmap_write(common->regmap, common->reg + div->offset,
>                            reg | (val << div->shift));
>      ...
> }
>
> Writing an unmasked -EINVAL << shift into shared clock registers clobbers
> adjacent gates, mux selectors, or sibling dividers.  Several other drivers
> (including dsi_pll_14nm_postdiv_set_rate(), sg2042_clk_divider_set_rate(),
> rzg3s_div_clk_set_rate(), and ccu_div_set_rate()) have the same issue.
>
> Callers of divider_get_val() should store the result in a signed int and
> return early on negative values before modifying hardware registers.


I agree that callers of divider_get_val() must check for negative return 
values before modifying hardware registers.

This is a pre-existing issue in upstream callers. divider_get_val() can 
return a negative error, but some callers store

the result in an unsigned variable and use it without checking.

I have submitted a separate series to fix the affected callers in the 
clock drivers and the MSM DSI PHY driver:

https://lore.kernel.org/all/20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com/

This series needs to be applied before the N refactoring series to 
ensure all affected callers handle the error correctly.

The fixes are kept in a separate series so they can be reviewed and 
merged independently.

> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261230-meson_refactor_n-v5-0-d2400c9284d9@amlogic.com?part=2

--

Jian


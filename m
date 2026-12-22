Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797914128;
	b=gixSdB0EnbjfupG/N6YhdD1NhtNyk2QQQ8+TI318PQ+l1pSAq34TXmoVhLbfUHX+ukTO
	 mCdjkzSXWwbeoQjqEhrHqmSDlK9oxbtO1sfPr88NYcgjhfibvsCIVvQog0ECpVmKwuNM+
	 OVd75QVuiqziogV9rp8VpthQSTnLmW1u2VsLruX0WwM4Jbcsnl920T5K24vxXB49pXBgP
	 kahmMy0HcZcOip4zFI33GjbBR33B5lw6tGDlhlgz4SYGHmVOWBTDq1jGj9wry8jQM/RDf
	 hx+P942l9WrQVfL10kuk3ieKApCiI6CxvP5F0lsWkUG12QkNWB6pWRyOHsQ4WCZ/ghw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914128;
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
	bh=ZfRiYlpAQcs808kaZ0JjNtldEjOvSuv4IMpkyW3zb+o=;
	b=YiOreLlQ7Pae389ePGcT6XoQGsOFdZcgVqfm3x7aKqArD9lvUNoBjDIyW0kTCmWMZlsf
	 APkqJyQ5ZkRDWdTs1CIuclHEEuATaMuV/XoifSYDiXT+mBxExaROP0ih28B++QLdedbaM
	 pjeCqYGOcKDmEIaEjHd90UGynOWWfVLirvtQdtszPlPN+InBOYbc9RrciVP4sMV37bc1A
	 6J9/VXi6GULaARZztbdVAUXl8fpXC1Ts8E/EbTZwD2qexu4PpvJreqku+ZnurTbfRK0sE
	 AVfJtkHpegZUm++hXaS2QGySyABomNQ2XH6V/3rSOTifT9O9MflPyx5/D9gm9ZFyBlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=ogifIP6M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.83
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023083.outbound.protection.outlook.com [52.101.127.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D7F606A31A;
	Tue, 22 Dec 2026 04:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=ogifIP6M
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eawXC5hdFRouUc0fbohOAwgXBFyz8Ex0qn2xjGkGgGT0JrgCp/x76JViXmUyR6TePCpSUJIps3uYfy5bdIl9RCV6FFFqSK6BjhsNTte68CRrU/XOisr5pHfmmZGufQfCQPoIVUhmz+s9sBw+JXcfvYFrna3jEVrIUlmA1TKgdri9WY59/WjT2VQslHay4S3RsFyBERAyg5SXYKNjE+rxNF6wOtBgpij+9lQBMGAZ/lin5glVPe9Xm0J2AG86efCYI5gGUv6ZMvdoruXh23bjksaYbJ8gAFt7RPW1jHRr5x53hII5dO4ooNL5b22FJ4v6q32DMtYDWuVTC/940DDW4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZfRiYlpAQcs808kaZ0JjNtldEjOvSuv4IMpkyW3zb+o=;
 b=a5Vl+ZS/7allKhvds7zUGuvWZsbwrdmcLI0u5wsu9WTHogzkI1PvZxq/A0A3Uddj4Qla/6o3clPhK+LoCJtbrhdDaW6N/E4r5oNh0SiBGSDCPlR891Xi5vXbHleDYE0bj5ALV12exlbc8x79oSJRwGS7nanAm661eXCaTf6hFNlU1v5Y0m2b6/qnm1c1B6E7e27ygMnoyf9NcKBCun3uBFDhnq7CvjkX9NiUE8B29wpq5gYBAJ1ZE9lIR4dzXyAuWlPgHEmbQBBuAjyGOoE9eZDOmu7p8id5Etg1ddN/Mwk39EmlCACnMvpt2JLfyyr3peTYFytBtXqCfxGGgk+2aQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZfRiYlpAQcs808kaZ0JjNtldEjOvSuv4IMpkyW3zb+o=;
 b=ogifIP6MQTTOeHrDkMc9d4gdQWlb8aEatYGZyeUx8SXFr8+xt0N2YmCi8VW5s3fqesUY/g/BuPaVFgcWYt4e62St/+ykGIB7w13VQrutDBbPRZTkv9smLPTLmZZepdq8GO26ipwp+IfM7gjUbNPZpdc+2MdIVJdKcyvCUwUfUHZW72dAPtUYOSkRRAHe4Xe6DuMfEfS2/xzCI0qfqU58Q5irJkljhfXjXDdECokD0nDzSkXf2LUTJnZcj1ZK2aNg+MlaFbo4hZTcymrNkxUxpGmwzVxAXOhZFjDKY9X1Md2PooiPGZqi0Km0+rRl/ECKex8UjDC9bbWhH1o0xfnrAg==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by KUXPR03MB9931.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 04:35:23 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0731.010; Tue, 22 Dec 2026
 04:35:23 +0000
Message-ID: <25249fa0-cb0c-4102-be2c-9e37f225ef1b@amlogic.com>
Date: Tue, 22 Dec 2026 12:35:20 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
To: Mayank Raut <msingh2127@gmail.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Yu Tu <yu.tu@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com>
 <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
 <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com>
 <e6eac847-05cb-4488-af21-0c9c62e297bf@amlogic.com>
 <CAEsGsFnzw3VU_bUnrABpxLD3zD8zVYiPEz8YSh-TyP-jb4EafQ@mail.gmail.com>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <CAEsGsFnzw3VU_bUnrABpxLD3zD8zVYiPEz8YSh-TyP-jb4EafQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI3PR01CA0004.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::15) To KL1PR03MB7149.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|KUXPR03MB9931:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3fb3686a-7b18-4238-8713-e580f4534086
request-id: 1982b91c-9090-46f2-8461-08df5fe4fe57
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|18002099003|22082099003|10067099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|6133799003|56012099006|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	DX0wppRZ21xf4xCM1TejOiTAcEmGwYRJnXH3Qm5lyW+rqWx/Ma0RB9hYzku3EB9WVdR77AXJiZK325wjSu5VrpebFdryNAwClmYex6Um+zJjIvnGjRJYkN09q9QIefKZSCwALQrlMXMmaTFDgyf55TZLgifxA81hkTWZoc1IPKVYkXPxUcdrlVaFp+dHGssGV+Ny5qWQqL7mqNxuoQGKi9KHBs0X/6rcHZl/B6J60KOKL4hZEOe9ejxjiZYwI669VIIngPTqfooJRlTwcH/mIPW4bIH9WqeOGE7bfdaWFNMpJ76JZz6wEr8q9LlmkLB/aCt/qMCmV6s2g7N7/XYBNkVe8umA8QTN2mrimpCKSkDgg76LlwpD6zV4zpKeMoTvcxJqRE2HOEi1v7MfOb7MzWA/eIYsvGZKMK/6iVjY+qrxTcu3sJgoFMip2WA8S9ICpnG2PFEGOJK83tjERWktZCbnjAIRMZlD7KP7hpOASwTHBgtN3BGMScjkqTivPsc5FDwakeQHm55ZSpcFvVFOIQT64UVEYkwPxGpWP/2yDPKvDsfIOKubjJHSGkyGnIFfykxb/YhYHK3f6+dbc6nGfw8IvYWvfkB4J0NH6iLWI/beclDBVJnynQ96OcnYuG1Y
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(6133799003)(56012099006)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VmlwYWRnWlFEekRYZm51Vm1UejUwaU1CeWVvSVUxeFhpMlRqaGtxNk82eCtS?=
 =?utf-8?B?MS94RlBIV3NMNmhsTXVBd0dOYWtXNUpPY2IvK2ZId1ZKNk95UVczT1F2OXBM?=
 =?utf-8?B?SkhFaVdYUjc3M0F1alRSV0R3ZkEvcG0zcUI4eXZzR0p2U1l1aUFLcFJIMStR?=
 =?utf-8?B?UDBISEk2V1NtNUlPME9qNmllaStxVlJ5WHdGYTkyTUNZOVNaTS9PRG14Nldx?=
 =?utf-8?B?OXRpQk4yM1J2S3Z1SWVZcW5HZHh3SGJhMmMrMVZqMHBGRUphMlRBNE1pZWJ1?=
 =?utf-8?B?dXFoeHlCM2ZwY0lzaEtGT2ROVEEyMjR2elVRaWpMMTFFNUtjb2M1cDhzOWRk?=
 =?utf-8?B?SHAzcFB6VUdxK0o1cU5XSXNPaktYZDBpYWhDUTN3RndxMVo3NE9NRDBJNFBS?=
 =?utf-8?B?cFJMdWlwTXFLWGZ5SlpQcUpraWYwVmI4ZkNTT3hLZGpUaGVub0hpVU1QUWdt?=
 =?utf-8?B?Z3FnTnNjLzhES1Uyci96bHpkSWwrVU00UERFU2ZvdFpCdE9wSHFNZG1yRnRz?=
 =?utf-8?B?N0VaWHBwR2Q2cjUrREd1KzlwdzNnV2dSN1FLNnhLNllSS1ZPNmNJWFJmNExV?=
 =?utf-8?B?UnFZdk9aTHhVT0d0S0xKVWd0bTNqaVlrZ2UwVlNCREdSbXVQeDIrWU1EbjdB?=
 =?utf-8?B?ZHY1VmQ4bzZsTi9OdjJ5Q09IaUZIeEE2UEZqd0RCREZaM3Z3djU0TFd3MmJy?=
 =?utf-8?B?QjZsMjZSS1Y2QnI5K2luMjdIdXdmT2Z5MlVxQ2tIOURrV1AxS1pvQlQvdHFM?=
 =?utf-8?B?MldkYzJhMmRWa3BnSzZ2ZHphZlFLMisyNnZPUzBsUXFCbnArV2w1K0l4VEtL?=
 =?utf-8?B?b0tybk5PQ0R2alp4SHFJNnNrSHVmTDZ2eWI1WVMvVFFwZm4rOCt0OEUyOEZk?=
 =?utf-8?B?ZDVRYWdxQjRmSm9TTmNkMzY0UldwNERyaURpY1VQdStLVlRXM2tKREdRYU1Y?=
 =?utf-8?B?VWk0cXBtTk9CUC9CUU8zRGJaNDRmNklUWXIrUk9ReHk5L1hwU0VmWS93QU1k?=
 =?utf-8?B?aHRvMU5QRVV6VFhRbXNVOTJzZUxNWGFqcmVOc2NyTlovbUk4Z0V5NUFzM1Bi?=
 =?utf-8?B?bkZBUDBCYWd4ci9kZUpxcSszM0VKWkFrVmhBS1FXUG5RaXc1cngxeWp0bTVU?=
 =?utf-8?B?SVlZSkJNZUUrL3J1VHZRNE1QVFYzdHNrSDVYaGpFc0NlRkxRYXVkcENDcC8y?=
 =?utf-8?B?WDdEZ2d6TFNaV01uRVg3MUdQWVNFUVQ2VU01a3M4RGNidTBEUnc4NnZHRXpM?=
 =?utf-8?B?aDBmYTYxUmJwak1YWTU4dWd3UVhIaGNpOHB1TWhFd3MySjdSSFJmUHVBZlJE?=
 =?utf-8?B?V3ZvQlZrS1Jxb1FJU3k3em42TWxrbnIyWmk2UiswMmNvU3NqejdmZlVrYTRB?=
 =?utf-8?B?emFxRjhnWEQvQUorUi96aUhNRXIvQ3I0OWZReHFpYS9GMjlLdlFqM2tlNk5D?=
 =?utf-8?B?OWVxRE1WY1QrYkh4YWRKODdSazE5M2g2bGYycnk4MmhSRW5ZaFlJbk9sSkJ0?=
 =?utf-8?B?TENuZG5uZVJRRUp3RWR0ZWtjRHVUb29WcXNJS0lnQnMvNmZHdW15cHg2UU16?=
 =?utf-8?B?ZUo5RTlVTVNEU1BWMUlqMW1peHhCR3UrWmZLbGpKQkdtVEgyd2xYOEhJL3Qv?=
 =?utf-8?B?ckE2dVEwbzB2b3N3QUhtclMxZjVvQkcyTW1TMWk3QjhxT2t5ekVyVkwra280?=
 =?utf-8?B?U2Z5ZEdkR2N3WU82U0dyQlozbmxNb0JVNlV0WjBqVUh1TGg3dVNkcmxtQlVx?=
 =?utf-8?B?bFdHditKcUxId1lzaWMrQzljaDIxNy9QTTJMdlUvSXJ0TER5emJKZ21GMVVQ?=
 =?utf-8?B?bW9pdnU5Z21pYjE5dGRtOHZ1Nk12UVhhalBzYkZGMEFoaXhTY2Y0c3V0dGRR?=
 =?utf-8?B?NENNcGpwQytlZlBwRFZvL0t6Zmo5RWFtS1JuemRkSVkyNTNNbFA1a1FmUEFH?=
 =?utf-8?B?YzdXNWdZMEE1TmptaDBnamhSUVNpK1AzWXFxRzZUQm80OEg3QWV0bUU0WkMy?=
 =?utf-8?B?MkhPSTRjTUdIQzVGWVdVbmNSOHN1RjFMSWdFNDcxdWpNQ2l6UEhaeTlsUE81?=
 =?utf-8?B?TS9LWVAxM3ZEYU1TN0NqWGRyNUlEOG5OU3ZmbU1TNkM5dlJwUTd6S1h0WGNl?=
 =?utf-8?B?VitxL1g5cDFxVnl2d3Ntd2ZvczQ1VzVyaTB4d3VCK0lYUlpJV2JjckZHMTJW?=
 =?utf-8?B?Z0Nia2NGUFpGYlhDS2lXY0pjckcvaTFlZE9lL1BlTk8wV29za2NYL2dOU3M1?=
 =?utf-8?B?a0Zkd1ZtcVpveDZQZFluTDNRZDVSakx1OUgzMWdjT3J3QU5CQ3pZVjJzUHM2?=
 =?utf-8?B?UU9UdVZ4ZlFONWNxYk1VQUJXcDBGV1pZVDZ0YTErK09qWUtlQ3NoQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1982b91c-9090-46f2-8461-08df5fe4fe57
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 04:35:23.6031
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iF+NHOyMalE5HvwC8dK87Un4+tbkDuLm8yEj8AcF0FTc5sCSQsByMSdmyM1vc3UeUuEa3j437thy9z+rN92JCw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR03MB9931


On 12/21/2026 8:41 PM, Mayank Raut wrote:
> Hi Jian, Jerome,
>
>> So the two controllers cannot just share one set of clock data; sc2
>> needs its own data while reusing the common code
> Thanks, Jian, for comparing the two controllers. I'll keep separate
> SC2 match data for both controllers and reuse the common clock
> definitions where they match.
>
> In particular, v1 incorrectly reuses the S4 HiFi PLL fractional base
> of 100000. I'll use 2^17 for SC2 and check the system gates against
> your list. I'll also drop the HDCP clocks from the SC2 table.
>
> One detail I'd like to confirm: the SC2 vendor driver still lists an
> HDCP22 gate at CLKCTRL_SYS_CLK_EN0_REG2 bit 10 [1]. Is that bit
> unused on SC2, or does it gate a different block?


Hi Mayank,

About the HDCP22 gate question - I have to correct my earlier
statement. Saying "s4 has hdcp, sc2 does not" was imprecise.
I previously compared the SC2 and S4 vendor clock drivers.
Comparing them against the hardware documentation is the only
way to ensure accuracy.

The HDCP22 hardware exists on SC2 as well:

* SC2 has the same dedicated HDCP22_CTRL register block as s4
   (CLKCTRL_HDCP22_CTRL), which holds the cts_hdcp22_esmclk /
   cts_hdcp22_skpclk mux/div/gate. The vendor s4 driver models those
   clocks, but the SC2 vendor driver does not. On SC2 the HDCP22_CTRL
   register is written in HDCP/HDMI module. This is clearly not the
   most accurate approach, which is a result of historical reasons.

* The gate at CLKCTRL_SYS_CLK_EN0_REG2 bit 10 is not unused and does
   not gate a different block. It is the HDCP22 system-level gate,
   at the same bit position as on s4 (the s4 vendor driver defines
   the same gate, s4_hdcp22, at REG2 bit 10). The SC2 vendor driver
   exposes it as CLKID_HDCP22, though nothing in the vendor tree
   currently claims it.

So for the SC2: the REG2 bit-10 gate is real and worth keeping,
while the hdcp22_esm/skp mux/div/gate should be added in SC2 table.

> [1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/sc2.c#5432
>
> Thanks,
> Mayank

--

Jian


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796004022;
	b=jvffbgE64m+VHXAQJcVPo92I3oSabYdjJZ/TTrJ6dNM6KYgRMV7JD5YzcRl4eiwuf5Oa
	 NvbSJC+0CCVN4Pk0ZKtR8yoWdi1z7LltKIrK5ltLf3gc9yZtuOq5lo682XKyzU5wzVD3j
	 D9ReUxM5OfoEjfjAgVuuSx5vnkyOZ1u+9zyeAYeFToFz44bZr3mho/mgRsSVRLdD2zbaF
	 f+jPf8rBca8VBDnhBuz8vt1QNf6QVazEpTYjH/0Cl6DDDnS93NLF6dHsvqQy9BWFTO2lX
	 UPDe3Jxfk516N2VDuvJPctmeqTeOsSJk4i/u/+GW8IWH3ydjCeQrM2bxrx1Y27yp8Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004022;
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
	bh=2dhhtxJhBlQx8wE3c+YvQnKcApqwQbph3c61DCz64ak=;
	b=sLP7WbTrdEn0tjJqK3m7QBioyaZGpbo69ISUkW6rJa0Xtdj02v85IqS5HMXMj/2V1Ker
	 BMfghvQ4/Gkfjq0lhv2R7AtN6sSgfoNyd8buD6QyFoT0pJQa+oPB63132WBdjd/kC8HYG
	 mIYnaIiPPPOD8oJuw/Y7BxJyPOb4L4OzKu1vTjf12XokkMbWaUZa4bM7CjC4AWDZrfRwp
	 PSqCMq3qBNLvnpK+YiwlN6GyEVYhwCQxAuJ+uzFaB7IatqtQsJgBrX65D+jWm9oj7iXpk
	 XU2VGRwyHGCoKLvGpVm/Wv4OsZVsEUOBu3JzuVOFENLGGqRmG45cqaOVLoBDNPcN0ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=Bk9R1MJ6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.109
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023109.outbound.protection.outlook.com [52.101.127.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72649606A31C;
	Mon, 30 Nov 2026 02:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72649606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=Bk9R1MJ6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jyO8MZHq5qBskusBbwMsv8LMG89mAvOTGGK8Oplih25ncHeA+9liN3sEKAWgZ3tb2xG/coHer0fdvtBLXmwjNVPzC3dGjlghMqLWLWd/5XlRNAr8bUdnQ9mekfdxp2U32C8QIsSPcJqeNucfz5mVaClV3BLUfbtQah/Zh89VnUIsYa0iSiouQodUYhv4vvzIK0bANtSf5GkorPaUmf24TwqqIQP8BpB2spUsvSBeiuexsn7zHB7wp/G7ZdShaogVC0zTWODVL5BEpo7pP8GdZGnIX8rRd+FWbg+6CIJgIZTqSjqcO3Ve8oPHpFK4DSIXf2L0EpV79ka2wJ/6LttBKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2dhhtxJhBlQx8wE3c+YvQnKcApqwQbph3c61DCz64ak=;
 b=TwLCF3MjkoktuZElrGvu7JFuBpaeXQnOTqTacQWcHJ3mltjqXklRV/+uHp6CO8F0CFM6aLBJZ9u1zOwb9t7k2tSpNriqQk/JFdMOppz6eK6PqlWB0ZcUll8xB+5fQLmqgNQBz6Ogu2n5cxY4g5u1WpuuZAnO1h7uG6OKlxOwrePnbbmoLQoH+8SDw5LK+mG303CNAa3v1jzxDOOHiNjA4nCzte5erLrZ4BuHUSv7bvFZSGMbTfsHDlPDcdkKPgvuQaEpcupmcbhCCpjFKSOsXQYk8/3F4cdy2OsTA/o2loEQXNnFkJqi9XVkiPh4ipks5O2ixnya7kdtOTwskOyWlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2dhhtxJhBlQx8wE3c+YvQnKcApqwQbph3c61DCz64ak=;
 b=Bk9R1MJ6pVcMJ4IHBYJpRB2Pv7FxVEkPujJmU8QbEzY600f1bGgVSBQ4BxMWrxCZ8RW8kMBag/G8ToO+4hrszeSV6yC2Sx4Tpy8NrbQfgX+A2oRds63+DTBz/c7XlDnY0yw9jflMuEMadjvczJBpSnSZUKt+CVv52GmLJMusjejmXOwfD1+S24a83j04mrE9/av3yU15cJDyUS+yosiTvvvobntyCjOB/g6tcvbXifQeXseFp790d6sDFdasTXTfALJGaiyBs7cMiAge/e0VhXp8Jpnk3cQUwYC/v0A8xLPf9Pz974Ej4zlgEwWqn4JRLqqwtDkVD0dlVG9Nfa5J2w==
Received: from TYNPR03MB10226.apcprd03.prod.outlook.com
 (2603:1096:405:3c1::21) by SEYPR03MB6507.apcprd03.prod.outlook.com with HTTP
 via P2P; Mon, 30 Nov 2026 02:00:15 +0000
Received: from TYNPR03MB10226.apcprd03.prod.outlook.com
 ([fe80::ff5:e524:cf10:5d7]) by TYNPR03MB10226.apcprd03.prod.outlook.com
 ([fe80::ff5:e524:cf10:5d7%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:00:15 +0000
Message-ID: <427050aa-43f9-4113-8e84-cad6f3958300@amlogic.com>
Date: Mon, 30 Nov 2026 10:00:10 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] Add Amlogic S4 audio clock controller support.
To: Jerome Brunet <jbrunet@baylibre.com>,
 Jiebing Chen via B4 Relay <devnull+jiebing.chen.amlogic.com@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Michael Turquette <mturquette@baylibre.com>, Stephen Boyd
 <sboyd@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261127-clock_audio-v1-0-cf3ccf6b2bf0@amlogic.com>
 <1jmrquwrco.fsf@starbuckisacylon.baylibre.com>
From: Jiebing Chen <jiebing.chen@amlogic.com>
In-Reply-To: <1jmrquwrco.fsf@starbuckisacylon.baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TP0P295CA0032.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::20) To TYNPR03MB10226.apcprd03.prod.outlook.com
 (2603:1096:405:3c1::21)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYNPR03MB10226:EE_|SEYPR03MB6507:EE_
X-MS-PublicTrafficType: Email
client-request-id: a0bb0859-ea8c-43ea-8841-26746a81801f
request-id: eb2e16f9-3cfc-469a-d8a8-08df4e85ad17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|921020|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022113327099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	6t2HlUfbowJ+bmOnGLupKoJZb8Cj6Gkc6eKhjPJYVVfRGeJRwrY4T4nFxYGfe7DJMsFozKFaH27hkshDRToGdxD4L6BQqCvWnXFMyFfTTOEsj/+1qo5st2JAdvfyszizI/c3s7mB860ZPKU8JcUUCxvRKPX5lP8aE5QRP/UmBtgrclcCZuSwAEq4WjlahXJixoy87b4oJN/Z3CefRyM47uTsKq+S+7pZ/i2EV4HmnkxKuzoTfV3RHvAork7eghM6tFwJmByXOvFLg5FoN60fz382whgfejKQosvdUxADxjdDZH5u7LmGq97Vh52El/FQSnpMMd6Fn0oPTKLoRAkrJC6/dBrLNr4Inmxsj5iKEI19I4A10sG71ODSW2xpUWVErZ3Npy4VpitereCPCTUIg8x7xGCftYZd8bARzK6hYQedfXCFrjnwqwCppiEAzB4Z9zDD8QTxlCsoFoMv1tGGzkQsyjYeMBiSDMnQecnJ793gPip/vR/59im9ly/zcJ0yXvNvVghfXH61X08qgGqCAOCWDUFsU76HIxf09/Wm7Ssos2L7bgfXgYHkufLHG1jTZTuXA25snPvnvee6EkpuMtlxHwBgct41jIMUBG43djhX9fDnAQI4hoWr7TdHnpmvTfhgssWePD2mVFUE9Gp6sgAFatlaOCDLIBoHFl4fNk09cCpSUtKlT02OpDCHFGpPiejhREe31MWcoxPccdD5oA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aDdzZXR3Z1lDdk5ZOWUrK0ZUa0FRMDF4bERwL2RjNmlNajZWeXQ0aGo3UG9q?=
 =?utf-8?B?NFcrYUx1NVluMitCMVp6OWMyN2ttWmpaNXBlS0FUV09mdGp4Q0RCUlV4bEZu?=
 =?utf-8?B?Vk9OSEhTSTVJWlhIdzdoR2hPOThZZ3JsRk9IWkxFU3hyQ2tra3N5djdDUUlw?=
 =?utf-8?B?eDlJKzFpdU5Cc1NLbUM1a053SUVXZk1pc0hVQk5KdDNuelFkS3U3UGdNcWNM?=
 =?utf-8?B?VVU3bGI3T25YUnA1TC9qUStIeWthS1htQUJDTTJVRXFxMHBKWC9rSkkxV1Q3?=
 =?utf-8?B?eGN1VzUrZ25jdWJyL21yZkJzUmp6QkpkVmcxWmpiMHNqQVF2TGtGRHU2SlZ1?=
 =?utf-8?B?cWZyTHlKMkFjZ0w0VjcrVGdOcVR5d2R3TnZsYlU1VGRTeTgxcFpReTRPM2oy?=
 =?utf-8?B?bE5lWElJNlpGYXEzT0NRMktuMmh3dzhtYWJuSUlxTmdNTkxMQS9rOURYVFdp?=
 =?utf-8?B?MCtmVzBaaWRvM1BOWmY5cWt2S2Q1c2EranorS3ZHVzVzWFlmNzhNMVJyUlg2?=
 =?utf-8?B?S0xCM21DV1JzcE9MaCt3dGJDaS9kek1hYjZNT0VCUmNSdGNGUHVhckN0bUFO?=
 =?utf-8?B?QUExK0p3VE5sYXNrbjdoNHNVZG52V2pkeC8vaGJodWVoZUFmWTF4ZnZXaTNs?=
 =?utf-8?B?cFZLUUV2UGVHb3dEcW4wNytxc1hzTnhPSE9YazBpdGlHemEvU2VCWlVNbTRs?=
 =?utf-8?B?a0VHV0cxamFzZUdoUVZkQXhEMHQrWEpLRWJ4MWVPSXhmSDUvL2piWlAxMGJ2?=
 =?utf-8?B?eTlpZVNZZzRHNW1JbjcxQ1FhNU5KRWFzbTR3NFB0QzJERGhFbkE1c0hPeUhI?=
 =?utf-8?B?NVpWckVzR1RrZzA1ZHp0RWVKZkpGMzJnc1c2Y0s1R1J4dXI0eXpSTkNqRVBS?=
 =?utf-8?B?SlE4RnBpNUlRd3NIVFZSK2ViYzdISHJZYlVKRnhGV1VncTRuVHQrRDhBREJV?=
 =?utf-8?B?c2d3NGRuYk9tYUxUbWRrQWExajZObytUUlZnMnorc201TGRjSU9DbFh4Rk9p?=
 =?utf-8?B?Yy9EOXpPbmVRL1VxY0tkVmN3YldqampERURDV2p6Slk0a1lKUDF6VVI4eG5M?=
 =?utf-8?B?MUxUNnlSc05VblFGUGNsSk5HbUd1Q2JGaUsrSXhLMkg1ZlRjdFdvYWk0eGd2?=
 =?utf-8?B?LzBQZmxpSkhIT2J5SjExU0tuUVc4Zm96UC9OY3QyMVNxVkxpaDJScUhqZlBl?=
 =?utf-8?B?clB6TUpoYThLSWdNcy92S0xjYklOZDVNeGdOdmxOQlRmN0xDNisydkRDWXNB?=
 =?utf-8?B?S1luZGdYQllxbnYyMWF3bWVvMlMzbENyanJFRk5mcWoxUnYzVkdwMm0zVkta?=
 =?utf-8?B?MWNlbzBvNkE2aEJ1QStVOVkyVkxHRE5zN2IrRWNFRnR3OFkwaDFaRU9Fbk14?=
 =?utf-8?B?MmRoTmhLMTBUS3hyRHZOeEZlV1ppbDF6VkwrU00vYkwxa1QvaC9reS9XU0pC?=
 =?utf-8?B?Y283UXVSbzFFNXdrME56YUV0OHZFYVA1SG01dGR5bytOTlpWeFlJVW95ckNw?=
 =?utf-8?B?d3FsaXJuV3F3YzVjL2xFRzRDREIzQnAwN21uNTk3aS9WdFE5cDlsT051Vm5j?=
 =?utf-8?B?TnhMNDdmSUZmeGUwbmVWa0pFUzhwaEJxK0tUNGNnVnFiVVB5ZkU1RVY1aDAr?=
 =?utf-8?B?cEd2aE1sYkQ5MldVS2tsK09ITkxGdkdiVGhQYVhWYTRJdXRPTEYyc25ucUs0?=
 =?utf-8?B?ZHp2Vmk2QWlxUXFoZDNqMWNodDhoR3JYY2lSdnJLbC90NkpyTm1zelpodEp5?=
 =?utf-8?B?TzhxQW94RXVNRGtPSXNxeTlyUTFuVkFIVU1UL1J6T2RDQnVFUURsRzdibnk1?=
 =?utf-8?B?M0FuQnJNL09uNEU4R280bVJoWVc4UEdyVXNXYzVVZ1VXaG9NV2dYeVpaMi8w?=
 =?utf-8?B?L0E5bVNJWEFNR0FtOHlyZUFReksxNlVzVVMxc3ZTTHByVkxhQXN1QWphNytH?=
 =?utf-8?B?WG5ISEo3V3QzRzB4Zm80OGhLL2lpdk1RTjlxRzZJL3lNODlpekJrR0I3am1X?=
 =?utf-8?B?TnNlVkF0QUxuWnRBYU1UeVA4UzhLSFgvaXYrY2oyeVBRWDVWbWt6UFpVZTI0?=
 =?utf-8?B?ckJVcVYwNnAyU0VUazhEbERXVDVmUVVmYXFDdmlSOWZVVEphNERMQ2h4ZUZi?=
 =?utf-8?B?MitCNklsV1ZPSzlkd3MvSURLd3E2VUtsMzVHNXpWNUFIMTZiQ1dvNkFWVDhV?=
 =?utf-8?B?YVcybkZzd1RlSmF4NHcrUHZtUUloZWVSSWFFSW5ETkJROWtoL21KUElmdzYv?=
 =?utf-8?B?QnB2ckpLaHZTZjBtUW5ydVVONGRjNnRYNHZmL0hScW9CbnhkWmIxeUZoLy8r?=
 =?utf-8?B?V0kxOFpMRzdCemdUTzZuYUhwanJkcWd3RjY2N3lmVStRcmNyQk5BTHdOMFkr?=
 =?utf-8?Q?5o3B3q79b+xjTEyQ=3D?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb2e16f9-3cfc-469a-d8a8-08df4e85ad17
X-MS-Exchange-CrossTenant-AuthSource: TYNPR03MB10226.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:00:15.2999
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yhkwsuf0CLgiSZ1vF4Q2pfnQlFy8VPh/HRFZWGcycZ++IRj0SLvGwFyURUlv9CqG1eiq1XdAgqT0yLj4Q7BD54pM2GIFUSiwNBVRGUdO2OQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB6507


在 2026/11/27 17:33, Jerome Brunet 写道:
> [ EXTERNAL EMAIL ]
>
> On ven. 27 nov. 2026 at 17:11, Jiebing Chen via B4 Relay <devnull+jiebing.chen.amlogic.com@kernel.org> wrote:
>
>> S4 uses the existing AXG audio clock driver and reuses the SM1 and
>> G12A clock hardware. Pad clock and data selection is done by pinmux,
>> so those pad clocks are not registered. The controller has an internal
>> reset line, like G12A and SM1, and an audio power domain that must be
>> enabled before use. The new compatible is amlogic,s4-audio-clkc;
>> power-domains is required for S4 and forbidden for the other
>> compatibles.
>>
>> Signed-off-by: Jiebing Chen <jiebing.chen@amlogic.com>
>> ---
>> Jiebing Chen (2):
>>        clk: meson: axg_audio: add S4 support
>>        ASoC:dt-bindings:clock: Add audio power domain for S4 soc
> This title is messed up - Remove ASoC and proper spacing please.
> Also you did not collect the trailer given on the v8 by Krzysztof.
>
> Next time you send something like this, keep the series numbering
> please. This could either be a v8 RESEND or v9. Like this, it looks
> brand new, which it isn't.

oh， sorry， I understand. I will separate out the clk changes based on 
the branch used for the previous v8 submission and resend a standalone 
patch containing only the clk modifications.


>
>>   .../bindings/clock/amlogic,axg-audio-clkc.yaml     |  17 +++
>>   drivers/clk/meson/axg-audio.c                      | 165 +++++++++++++++++++++
>>   2 files changed, 182 insertions(+)
>> ---
>> base-commit: a0c666c25aeefd16f4b088c6549a6fb6b65a8a1d
>> change-id: 20261127-clock_audio-76eed7ee7ca2
>>
>> Best regards,
>> --
>> Jiebing Chen <jiebing.chen@amlogic.com>
>>
>>
>>
>> _______________________________________________
>> linux-amlogic mailing list
>> linux-amlogic@lists.infradead.org
>> http://lists.infradead.org/mailman/listinfo/linux-amlogic
> --
> Jerome

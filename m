Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447469;
	b=q5aQqQJisOzdflrwzOObfCFgsUg6rHli7MBRGlcsXdeJt1xo/JY1IOq3/DLyDZoadsQG
	 eR+t/dmmBD1gRspoy/XoLUcMjSHz9H0F7A4glUd8puCl1PPcHuI69BweXXGROOpwYHef7
	 Qu5qtalt4s3MfWaFbi7+RKO/zkuDc+K7ylJfJKGfBHqwdKWYOXJ0h11tTIIq5uiVwFO28
	 bvd+zszSewQz2n61zUoUmBI74DjnWP3xWVNppyp1exCQg67X0pjd+sfHXwdlWtNh/7NK4
	 qmBWS74TzUxechjK+1J6dgMnUMh16VA6XIhxtvapRvagZ8B+VpvvmQsaUEwE7O6d5rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447469;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=TKhA8hTZfeliT1td8UhMCgAPMpCZUYtvADa0BxCOt+A=;
	b=mQ/T9RiyX40aj2+id6fs9EO/yXNHg2Og2lyiulYB8x/M6en96XUpI+yGI1w08cpsRHbR
	 ljf/tDdfEYMOpG6LnKDtnpTxk1EaeekVVT+8oKDBoF+iDyHyceqTRhAnqbBOTrNv+Ai29
	 rm97hFyvUqqajmPWd37JN9x2J7hCFSvFONM9PoqZzQvpFfGKpSgX8CPdD8QNuOPjhzHCI
	 /yjaGfQZW9yeQj9XQE3evw4wSW1rwptz2ubEOjeOAmgbJyrZv60KeVM/T+64z491HZBe+
	 OI2C2boXNkGlpaFGNiltSM3ZqnmBbTcKTJGF4Z+GM38iUql2Cw1gbd02pRuH3Jc8Hdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=E2jKpp1S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.4
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011004.outbound.protection.outlook.com [52.101.125.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D20606A31D;
	Wed, 16 Dec 2026 18:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=E2jKpp1S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PdSllrcyvvuMJPybzfYqfHlPGU90KhKxxpnr2gzWCC3oEiSArbeAKYK4czpPLZYChIKhA6I0QTdk+lur2DKDP+B9SCeWnf48n5odlRkGsGJSbfZEaX8553bjMk+i0PuCjuYkC8UJhjAu1ld+JS2zsnYSBFrXfmXR0XPE6IKYOKcb7h9BhkZtltPtd0Icg7NSsTqah5nDWNg6+1rideA31jXLVPiNS2uzQYn6+oapkZ/6lFD679c3yu41tOkCXoNwTfL0UPR3k7D96vW8UnKXurjF7WbrDbkiUNL5TbCy+Rzq1aIv7kyQYOj/4eHdpspkBq8rM5plaEB2wAEUpSqnfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TKhA8hTZfeliT1td8UhMCgAPMpCZUYtvADa0BxCOt+A=;
 b=f8kWvViBfkVRXWkV4L2c61d1kGgsqOFL1ajecymncw/NB+Se4hEfX7nImUZk8j7sL9EzZDsab031ioTNVcah9uEOJHVW0ItEsC2jpydMlci3rBSfgiy/pKo7gj+q6d01OqizgBtZlytqr2yvzIsyI+mVSPUc6QscuYOJZB85EyIYuMZmMb03xNNtAXEm6u5UqMXcOz4R4Nta1hubguDBlQrRGh++V/KI5dLMAFN/QMQxURaga+x1b5nhpeGL44Y9dButQ8bwM/rfdsAZlDNDTyaXHtE4dIzukatnRnXlShERdaTUl2qXy/4lqn+y/e1G4oDLKUOYQRSIAA002jXXWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TKhA8hTZfeliT1td8UhMCgAPMpCZUYtvADa0BxCOt+A=;
 b=E2jKpp1SBCIMOlR8Z5hhwLmGI6iSwBllBN6cniJAyNyvDgqUYeu+SJyTomx+eNvqR5dK3cXZyLB5JBhcQfCwQVhEa+yluVEQWJUOATdq/HvtflvR0ZFFNRJ+tRt5h/RqOlLv90dMhbv0ipLuUlMHzUL7WSIN0aYOT/vRleiD6ik=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11) by OSCPR01MB16080.jpnprd01.prod.outlook.com
 (2603:1096:604:3e6::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 18:57:41 +0000
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4]) by TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:57:40 +0000
Message-ID: <f7fa175b-2056-4980-a4d3-7ecc56c2e823@renesas.com>
Date: Wed, 16 Dec 2026 18:57:30 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7/7] arm64: dts: renesas: r9a08g046: Add CSI-2 and CRU
 nodes
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-media@vger.kernel.org, devicetree@vger.kernel.org,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Magnus Damm <magnus.damm@gmail.com>,
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
 <20261216-divo-ssgrlpcsrc-2954-cru-v1-7-c86c73762e16@renesas.com>
 <5f236f25-4420-40a2-a007-69d6fbe6164f@app.fastmail.com>
Content-Language: en-US
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
In-Reply-To: <5f236f25-4420-40a2-a007-69d6fbe6164f@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MR1P264CA0041.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3e::33) To TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYYPR01MB15118:EE_|OSCPR01MB16080:EE_
X-MS-Office365-Filtering-Correlation-Id: 39770ae2-9755-416c-759e-08df5ba67576
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|22082099003|18002099003|10067099003|261022075727099003|261022105027099003|261021121427099003|261021135927099003|261026140227099003|261028144727099003|261026121527099003|261022115727099003|261102123227099003|261009223027099003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	NaLM6QiphCNbcDrljnHqNO1MvGAPpfQOxt7tIJ2Y5MSiyazH5mhSx2cGFYYaPTxaaXwXShL+Ae6VfcePO0HbFsNHjjpV0+AB8OoFWF71AXkqdzakVMr7GrhjcNGr0MT1uKsA9XLFAQwjrNlgDpT4nCxXGWhmeApWhsTSE9i6Nu+VLD5RaLNydRe7WdTxuLMCDb396aeI2BOTWlorpu6YtKl5h0d+r2XKBYDmqOO1QG2wgm6JDYNo5Q8kuPQGKjuVpqRqx8v7FR3wa+32W+zEJj54Up/Wo+r3O3ZrgUF++rEH7MJh39H5uIwuU1LAly/aLcKJ/uXjM56xlbpsGNRY72XJ+ef5OJmHEwfdQ50IDQKr4NPID8/FpT8+5YSn2bXiu+TLZM9hJO34kjpV7z025oOybGw3sbe2XFhO3hHrgI/7ozFxO3544PQ8TRflX/HvNbnATk6zne7f1xBy+ZMSRstuguPhAP6KguktLJ+WwUZgdx3M0GUJL0p0h95YP3u+oWib+vwzLh3gI1Q4OOWR1QlGj7HoA/mdiAXYj9FQQQFMB72ZS7726N7TJEHCMSLrGF0txwWBHuEGnlhlp4hrbySzcM8eb8F7n8yrX6BKOTNqkM3F89pmiZk8mWg6c2+FNCXNHnZdTIAG5dc2MqHTog00Sjcg5M426ouSAE4rdD0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB15118.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021135927099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022115727099003)(261102123227099003)(261009223027099003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OTRjaSsvK2VtZmNxMjBRWC9wTUU5M1NvNldGNFRORzlnWTFxNWI5VHQ5TGg2?=
 =?utf-8?B?QkxTdEVlTEE5VGF2T2JqZjFHOFY3TGdXSmRuV2dPMHdXbGJrMEtIdmNzS1R2?=
 =?utf-8?B?TmxjbWpneXN1OUw0amdKK0VUOTRHTG9ZNW1HTC9lVXBLeUJpTFFlQjl2TTNP?=
 =?utf-8?B?SDZNbE5WNzlqaVkyaGk3S2JiTXFyOWpwbXViTnB2WHBpK25uNkFWUjF4OXR2?=
 =?utf-8?B?eFdHbDEvVUpjVXBqWTNjNG94dFFpd2ZFclNTYlF1SjFSUzdDT080am03Y2Er?=
 =?utf-8?B?cmR1bG03M1FqVU9hbmlxbWcwSjNYNk8ycjF4bjVpaEpncGx6V2cyTnFvbXJR?=
 =?utf-8?B?TTBLMjNNQy9SOTYxODE4aEdYSTVpVldsaWRTbVBSQlNBdWpibzJKdUlRU3Zy?=
 =?utf-8?B?VEdJRzZ1MTlrZE5QSGhnbUcwYWZQSlY2eUdEUHUyY1FDQXoreXo4S2xkOGRB?=
 =?utf-8?B?VEVQYXNUMHkrYXZicnNGc0JxOFpuYmUwNlpYMVhTMU1EcmRHMXpLYzQvUU8v?=
 =?utf-8?B?Z1B3bjJlZWdYSU95OElKcmNWbDY5aGlmVGNqL1JIa0EwN3FHcVpIVlByb3cx?=
 =?utf-8?B?UXZqN28zUzRvRzY3azFlODZ2UExnMTZoMTdRUW5SWHpPaWNFTXdjMEVVQmIr?=
 =?utf-8?B?Y01GZ0N2ejdyTjZUQjRhMTJoSUV1M1hsd3d4em5DemFmeGZweVV2dzhzbWxJ?=
 =?utf-8?B?N0RHdklWK3FwTGF0NitBY0s3R2V5cnpZdHNtTURzVWdDOENSV0FDUk8xNmdJ?=
 =?utf-8?B?WmZxOC9sVFJaRXNJU3NUcE9ERDdwM3JCYmN2NGd2aDEwQjc0bkFqMlhUSjJh?=
 =?utf-8?B?VC84ZDQ4RFR0Z1BCa1dUVXhrSE1IdCswc21QZE1uNWw2N05YWnp3aXBNeTZS?=
 =?utf-8?B?Ny92NitYeENrUXpERThqaGd1NFRHaS9HYUE4a0dXVVU1UXMwOU8xSjd1NDdi?=
 =?utf-8?B?UXBzNWlYVy92NDdLRXdObFJjWHNBWDk5eTlOZTZyczRiVksyY0NWNDVjeG5G?=
 =?utf-8?B?RUNYWERvcm56aTR4d000S3JtUVZmYnFnRlZXK1VheWp6SFUrc1NLTmRreGsx?=
 =?utf-8?B?OCs4MEhYejNiWXJTK09kRGM2RjMzQzlGV09WU0FGSjJSdUNaYnhmVzh3U3hr?=
 =?utf-8?B?ZytVTTg0QmpMb3BBbnkzVDAyMTh5alN1NGk0NEFuREwwVzlCb0ViQ3hyMGow?=
 =?utf-8?B?YzV5MUdHcWpNZXNuZkYzaVZaTjVDUUNKdGhaRkVTVlBQZFZjYzBpTWZ2a04w?=
 =?utf-8?B?TUZpTWtFeko5L0ZUcXVmdlRmeTMvWTJ5QjBmbTZWUmVhSWZ1cUhRNm5RM0dB?=
 =?utf-8?B?R093cTVpSGpXT055dno2QmxwcVk1NjVCRlBJc3JCNDVhbXBwNytpNU80NWU4?=
 =?utf-8?B?d1NzMFpqOE1yUW04VlZZMDh1NTFHOGUyRUphMjRvMXlKNFB5cE01Y0luNEYw?=
 =?utf-8?B?ZVJRa0hLVlZJS1h1U0Zkc3J5UDdsVnRRNjh1Tk1ZM0h2dHJnQThLVkdUTDhX?=
 =?utf-8?B?MFJUT1RyVldJak5FOWJpTVhEbUV0Nzg5QVByYjBuZ21Ud3V1VEJTd0ZuaXpl?=
 =?utf-8?B?MWRZWkV2OVFZdXA2eTMxaEVGZW1OQTFrdVhUR0VCdWZhektKNzlaRVBIbnpP?=
 =?utf-8?B?cFNtL1crMWNmWjBqdVlMY0dpMmxGaktBWHJVeHdFS0hBVlh5RXMyTzE0UGNE?=
 =?utf-8?B?NUJzQ3FNME9Tb29SOHp3U3BPRk42WVNzN0VyM29QekFSdDFKdmxlSUM3ZDRB?=
 =?utf-8?B?UnFocWNYZ0hhaHVuaW9NVlJDdEMwSXo4TzRWdnBobXpUL3FleE5aOEJPUjIz?=
 =?utf-8?B?eW03R1U3RUp2Zm53ajExWnAxUUNPSUk1b0N6cGxWRGY4cXQ2ekpBUjZ5K25y?=
 =?utf-8?B?WmFoT0xNUzNsUk15eUpVRnN0Y2VXbVM1K0RoUDdCYytDdlB1akpQWTB2b1F0?=
 =?utf-8?B?ZzFKWTR0RmpNU0c3Q1ZWSzJ6ZTcwOEhMYVhISEdqdG5pY092ZFQwSTczckRY?=
 =?utf-8?B?aGZUWFpaY0JycXFNdVpES0YydHEzak45T2swRDl5R3BwMm9iUXFSS2lyWUxE?=
 =?utf-8?B?ckJGTXZ2ZEU4aXdJR1hxd3hDbGFsZ1RGeVY2eUZQVzhwOGRUenl3ZmJhYjdK?=
 =?utf-8?B?dzVWaEcwV2ZNeWJiUEUzMlhuVWpWbGtNWmwwWTZaWEVRQmpXZ0ZVcTczZnIr?=
 =?utf-8?B?L0gvcFltLzViNUE2c0VaTUlPalFmaytxVVovcS91UTJrMjR3Vy9OZnE1WXlG?=
 =?utf-8?B?ZFFNbEF1c0VEK2Z4aTd6VnlHaFlMd0svLzQycFljSVA2UjVHN2QwOG40RDda?=
 =?utf-8?B?c0g4aGl3allBcFdyY3paYkJjdzRPYStISTZiWmhPQ0dDU25XVVVGcGtUTU4y?=
 =?utf-8?Q?dAUJBljT2iGi4kGU=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 39770ae2-9755-416c-759e-08df5ba67576
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB15118.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:57:40.5706
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9JqjqJOcDi6gtcCEcCJwGMSN++sgvcc5Cx3VIOR5XXN2NIpeB2bFgh1c5vFTbINDGhxsT5+OOxVHG0iA1IYtD428ygGmnL55HwHl70y3dIA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB16080

Hi Geert,

On 12/16/2026 2:27 PM, Geert Uytterhoeven wrote:
> Hi Diogo,
> 
> On Wed, Dec 16, 2026, at 12:42, Diogo Ivo wrote:
>> Add the CSI-2 and CRU nodes for the RZ/G3L SoC.
>>
>> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> 
> Thanks for your patch!

Thanks for the review!

>> --- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
>> +++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
>> @@ -772,6 +772,76 @@ ssi3: ssi@100e4c00 {
>>   			status = "disabled";
>>   		};
>>
>> +		cru: video@10830000 {
>> +			compatible = "renesas,r9a08g046-cru", "renesas,r9a09g047-cru";
>> +			reg = <0 0x10830000 0 0x400>;
>> +			clocks = <&cpg CPG_MOD R9A08G046_CRU_VCLK>,
>> +				 <&cpg CPG_MOD R9A08G046_CRU_PCLK>,
>> +				 <&cpg CPG_MOD R9A08G046_CRU_ACLK>;
>> +			clock-names = "video", "apb", "axi";
>> +			interrupts = <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>,
>> +				     <GIC_SPI 197 IRQ_TYPE_LEVEL_HIGH>,
>> +				     <GIC_SPI 198 IRQ_TYPE_EDGE_RISING>,
>> +				     <GIC_SPI 199 IRQ_TYPE_EDGE_RISING>,
>> +				     <GIC_SPI 200 IRQ_TYPE_LEVEL_HIGH>;
>> +			interrupt-names = "image_conv", "axi_mst_err",
>> +					  "vd_addr_wend", "sd_addr_wend",
>> +					  "vsd_addr_wend";
>> +			resets = <&cpg R9A08G046_CRU_PRESETN>,
>> +				 <&cpg R9A08G046_CRU_ARESETN>;
>> +			reset-names = "presetn", "aresetn";
>> +			power-domains = <&cpg>;
>> +			status = "disabled";
> 
> The hardware parameters LGTM, so
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> 
>> +
>> +			ports {
>> +				#address-cells = <1>;
>> +				#size-cells = <0>;
>> +
>> +				port@1 {
>> +					reg = <1>;
> 
> No address/size-cells?
> 
>> +
>> +					crucsi2: endpoint {
> 
> No unit-address?

You are correct in both cases, thanks for noticing. I will pick up your 
R-b and add these corrections for v2.

>> +						remote-endpoint = <&csi2cru>;
>> +					};
>> +				};
>> +			};
>> +		};
>> +
>> +		csi2: csi2@10830400 {
>> +			compatible = "renesas,r9a08g046-csi2";
>> +			reg = <0 0x10830400 0 0xfc00>;
>> +			interrupts = <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>;
>> +			clocks = <&cpg CPG_MOD R9A08G046_CRU_SYSCLK>,
>> +				 <&cpg CPG_MOD R9A08G046_CRU_VCLK>,
>> +				 <&cpg CPG_MOD R9A08G046_CRU_PCLK>;
>> +			clock-names = "system", "video", "apb";
>> +			resets = <&cpg R9A08G046_CRU_PRESETN>,
>> +				 <&cpg R9A08G046_CRU_CMN_RSTB>;
>> +			reset-names = "presetn", "cmn-rstb";
>> +			power-domains = <&cpg>;
>> +			status = "disabled";
>> +
>> +			ports {
>> +				#address-cells = <1>;
>> +				#size-cells = <0>;
>> +
>> +				port@0 {
>> +					reg = <0>;
>> +				};
>> +
>> +				port@1 {
>> +					#address-cells = <1>;
>> +					#size-cells = <0>;
>> +					reg = <1>;
>> +
>> +					csi2cru: endpoint@0 {
> 
> ... while here you have all of them.
> 
>> +						reg = <0>;
>> +						remote-endpoint = <&crucsi2>;
>> +					};
>> +				};
>> +			};
>> +		};
>> +
>>   		dsi: dsi@10850000 {
>>   			compatible = "renesas,r9a08g046-mipi-dsi";
>>   			reg = <0 0x10850000 0 0x20000>;
>>

Best regards,
Diogo

> Gr{oetje,eeting}s,
> 
>                                                  Geert
> 
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org
> 
> In personal conversations with technical people, I call myself a hacker. But
> when I'm talking to journalists I just say "programmer" or something like that.
>                                                              -- Linus Torvalds


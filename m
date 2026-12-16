Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437469;
	b=KQAEsc7G0FE+XYBMluCq9cgWDCQ7Su+e3siYfMazPGSh1SyRiIk3plF+At/mNVGUzf+J
	 XOTAFGj+gQ4YiILw2H8QlzcQUthx6TDBC9L+vf4ATQA2K4On5r1ZHJ/XR5pfy5FAIBJj5
	 2apBMx7U8maE2eX7tEPtzrczckEFVIf1WoygK3vuNMRe6Ls+eU/8E9nV8a9vXmbLnnT63
	 8wtl03pPcTWXivntoHZGzrd7bFxoGKDdNkLp77ISxEDIr9bJNfhQ0qkCmq4GAj/BNBKfI
	 uiQSfLOSYatKTPrXjyd9EAh0FymsEhshPQ8tKmrtd3a9nvuEAlPEtmMdfBw1hs52rlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437469;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=Dokftn0mGmEQjfVw00RgDMfXAXZ/XZdJv02bSIZux60=;
	b=4+AkFjtWwLUI0LCOCR/ZOs6GcYoCag1K/eMGQTeXY8IrAUCg7VOUn9xb5uvWIS0zr0TT
	 jxUAak3Cq1SSfAGn1jlDaZ1zyGJPcmymJYmuQj4NoyWqTmgFqjgBQh2ZwDqoBrPQXYjVi
	 WEPnn7NYPPDdgWOxBmZf7aIy+dX7iPoYALv/68bRiLI6MgQ/XyAWitkclB3Yd5OqHhyqH
	 tDkoYVTKZlBgdA+rimAlsbU8n4rNDaiUT8gZRdQegWE2VvS90+ble2ny3yCqjY8x1dipB
	 Pb6wOh7BpgG6fZ3Uy1Znlwxq5RqgWv6v2c1ElKqpFkBMOThaU23uRbnPALeYMqLiw2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ss5RYZpo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.57
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013057.outbound.protection.outlook.com [40.107.162.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA86606A327;
	Wed, 16 Dec 2026 16:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA86606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ss5RYZpo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ATnWsswnILmTD5WYGjLHWhEnfSSGAid2sH2V1zZwHx6Ho1rSR318Y+AKDKZ3S7UDJJMZfuDDSw0+2K5BHK+OTrWsFz7IMHoy8/hDmjAVO/pzDQ4Tl4owQRrz0GAp+fjR/pwH/uYQkkSbp6wELJOcG9xAvFw1JgKmW/1QDguVH0jT+5qd+mYPa5B71mdk8d7+e06EQg6jWHjJx4P5EGUv6NJlHn1JkQm7uVcv0ynrYnbsB7T062WLxwnCtW5f/gpqm6OMiOB1EtMR1xue4SLLVLWFh0oQ+2Nidp7OOoznnnJnXjzmkljgA1WonyBm1fLt+gLcpSm8J5J7i8b5dPLTGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dokftn0mGmEQjfVw00RgDMfXAXZ/XZdJv02bSIZux60=;
 b=SHVpNBzGPi2D5GBa8AGS3GqLhnx7iNy6U9FBU69kOaFrAKJpP72LYAnlI4Scr6EbA04aKmGKPLD0ITR8LA/OJyt2aml5mBndUmn2x195iYMp8xJijAMFr6ZalF6gkVXiAIH/gj6UAcgxXe0J6C2ITb+Ah+L+RLCsqrJ+5c2PCPULYzjsASESgZYvZSkwta3mewP7j6dajmxarHqpEnB8urUfCGJPcb+YEiquuWs0kNmVPCEk89EfrYoP8rBXNuRCEqF+tnT/p2q8rBLqEXCZSEIrAVOS8Q2YIg4I2aI1TAPwa4vARPvslTmncfRPkUg1JYlHHeyMayWA1qQ6TbZQIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dokftn0mGmEQjfVw00RgDMfXAXZ/XZdJv02bSIZux60=;
 b=ss5RYZpotEntSsuQFR44KrbL0ZV1sMZBPpMoGuuiJMkMz6IPaEsKYN/35rf/D9l4O+cC+K15KKPn8gvu4aN7Z1RPje3cxE6l7Pm3YuR2rYNl/KuJb4T38EH25SxQrXtHLT/d5F8BWicgs/o2tN0mw2I41mzb5A7CT3s0m+fiZ97tyc95HFgaaHB7vqtgLDj6DvD70uT2ecpLyY3FGBag9EqKeOzzzjDUX6USKt96X1IL0p5R81/G9EqdKrPeIKimbJL64p9Q3DUS2UV/jzY0LrjYlgVxnDip/jYYEkPtZYVGcqq4tv659rXcgjaz6dBwF8lk5PX7uuyfTcH2C6r4uA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AM9PR04MB8339.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 16:11:05 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 16:11:05 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Thu, 17 Dec 2026 00:07:09 +0800
Subject: [PATCH v2 1/2] cleanup: Add a nullable conditional guard helper
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-clk-guard-v2-1-dc9da41ff2d6@nxp.com>
References: <20261217-clk-guard-v2-0-dc9da41ff2d6@nxp.com>
In-Reply-To: <20261217-clk-guard-v2-0-dc9da41ff2d6@nxp.com>
To: Russell King <linux@armlinux.org.uk>, 
 Peter Zijlstra <peterz@infradead.org>, Dmitry Ilvokhin <d@ilvokhin.com>, 
 Marco Elver <elver@google.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SG2PR01CA0187.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::12) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AM9PR04MB8339:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6a71568d-177a-4a85-b5fc-d3ba429d7024
request-id: d376737d-b13b-4e7c-27be-08df5b8f2fc6
X-MS-Office365-Filtering-Correlation-Id: d376737d-b13b-4e7c-27be-08df5b8f2fc6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|1800799024|11063799006|56012099006|261009223027099003|3023799007|18002099003|22082099003|261026140227099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261022113327099003|261102125427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	RyIO4Huasl9jnXlRw8urfFOuIqoAevZnUv3ior6wv5HpNySikPZq+5HvrQXpsiH8bYRgNCnP2S7RGvfPkg6eR1D9o32Hu+0zeSSesJyajSgIM3ygFBX2I7RKLDXTJsUr+bZb9mS0b0ASob9Lys4QS1aTo2bnYyjSvsT5RxYzM4z7LNtmeExtApemo6bjs05NwX/wGVLGdaYyfNXfz0TJGjfOgBrchWQaa2gpLUHySInd7jGtxbRaRmjeMYXW/7tENh28GWwjndOkajIjutE1cKYggmELoqanu5pzyQ/osuXgCB8CEcTB1EL4cYMtYcNZETnK0BcGeIkx2Jd1bqVXQHjxPwBFZqlrky1LglisDY0OZm295jIUZNQYew9AdyTxz/+dNlyzd8mCV31xmXF892TyY/7rSXyseL8q3V/nYKUqmT4OE3fXhcTiQo1MDxPAWvBcdqrkDGbm38DAO3mBuhtjLBiweGIM4kcc8vjbEamrUt6Yl4fQ75lEDI9HE/WAmYs1De+JaFWbEBJ8ABf2rL2o3OPHnE3+2xw+2l0SiAkeCPff1KNJCJSXFiqhqXYkAgKNvttdNQHq5VKEp6frtuq7DuCtqf6Xzx/82g2dWb5y92f7BMiaYSCrOC5b0+xlypKA2ektUh01gSsoF0kjl+m9pI7gwWTa0IA4apBk3EE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022113327099003)(261102125427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S01rWmloTTFZRWV2QzNmRitqTktFOHN3cEQrQU5hRnlRbDBjWVk1WVJqWGVm?=
 =?utf-8?B?ZWR4dWQ1cmNPL2pxVS9DK1lFUGpNQVpreS9wZXNSbWJnTjB3alcwTGFocjFM?=
 =?utf-8?B?SnlJbENCcEh3Z3RacXZOZCtwSWRnOUM5dDc5WlZ2TlFjTTBFbjlkRFViU3Qz?=
 =?utf-8?B?Z3ZnQ0hQN09aNUpsWkJSemF6OFNvbkQ4WGgwcm9GQXpWVXcySlBFeGM5ZjBN?=
 =?utf-8?B?S3puWlB0SEN1Y2Q2NVY0aERQb2VRNzFxdm5LeVdtczMvZW5maVZTNE11UHlE?=
 =?utf-8?B?SlVlUWZtNlJIRTRoWTAzNE9VNTZPNitUYk5ySUo4VllBMncrZGZweEs5czZC?=
 =?utf-8?B?UnBIN05BY2I1ZTlOSDZ2RnhZUFJ0NGJKMEdVelBHWUhYOWxwZmdIdlZkazdj?=
 =?utf-8?B?MXkrYmN0MHAzQjNINHRpQlk0MGVYeVlkbWwxQ3J3SC9lRVpXeVhLYzVHdTZ0?=
 =?utf-8?B?aDRmSkQwN1dtWGhOZ0RXVk9ZTG1VWkdYdHR6UWZqbmpYYnVlTUJtejRIOHBK?=
 =?utf-8?B?Rmk2dFFhWHhwQUtZclUyYmJjbk5yQnRvdEprMjdBS2tzMDNPUGwzdHBOS0xD?=
 =?utf-8?B?emxCNWM1QWNxTklHOFhCUlBpTE1FckxMUEcrVFh6TTgxVXdnUVRlc2ozSHgr?=
 =?utf-8?B?VlVDeXV6OUhoaDJOTkU4M1ROT1hRNlluT21nYldCVURUTzhLbkFPOUlCWE0r?=
 =?utf-8?B?WElyUWJZejU2U0dWR2pFbG5FS2ZkUWxBcnRUeGYvaG5MYk8xQXlRbHdLNVkx?=
 =?utf-8?B?SDFSNkYwUC9EbngweVlCUkUyQllwTWppQ1BDMjlmSGZwRmZxc0loWVpCTFJP?=
 =?utf-8?B?elRHdC9GY0RvTFY3YXJDdEE4TmpYa3ZmdVJCdkxnZjVQbUxsNTVBbis0TVor?=
 =?utf-8?B?TVUzODBSQ2NpMFNibEtZa0lCZjM3cmN6aHJaTDloZWlieERPK3NkYkFQL1Jk?=
 =?utf-8?B?QWFZMExab2xXVzhLQjVqMCtyMDZKOUNJLzVYS0ZSdStDTFlDZG1pYzFvVWdo?=
 =?utf-8?B?TjFGOGhNR0J3YVdQL3RNVkU0czBFTFlDREVEL2Vtb2UrNkxESU8xSGV2MHlI?=
 =?utf-8?B?UTZzdXBHUnpINzRkSy95YXpHWHVLWE85b21RU2htY2Rrck0rd1FQWGkwMnNB?=
 =?utf-8?B?bWhYMFluTzk2YXNTU3VrTzJGemV5TGlSMnV5V1YwbDNLZnNFWXRZUC9MeDdR?=
 =?utf-8?B?NTFMcUJYTFVidU5vK1I3dHJlOFhrZ0Q4UWhnU1ArQ0J4WEpPaGhxVTBDbE1S?=
 =?utf-8?B?N3hzNFh6UnZycDYwNUpEZXhLV1Fmei92ck80cGYvd1dETVZxVk8yd25tT1Nm?=
 =?utf-8?B?cFBFVENrMCtYY1ZYa3pJOXJQYmhyZWpDei9DcUtLYzZIZkU0QVk3ZXhZallN?=
 =?utf-8?B?NGtSRWlPWHBmR3Q5b1lSSmppUlE2UXVwcnlxYUtvU2lxUG5XSUQyYUJqRkJz?=
 =?utf-8?B?emZRUzdzaGUxSjVaTkozaFZmWnJkN0JyWlJ6K2RsNUZiWXk5ejRQYVhNTmsw?=
 =?utf-8?B?OXpQQ2NRakNuVGdCMFZ1ZnRyRHczUTBpNmtBc2Fla2dMT0Zra2I1aFI4UVha?=
 =?utf-8?B?WXdUczNCNzhpejVnYmlFZkZuQ3RybldTQlR4MUE0bE9La0hhcHd2WXp1MmF2?=
 =?utf-8?B?WVBkMGtjWmRwbldBL012a0c4a1Y5NGJQYjBYWmlQS2VCRzZiLzhRM0Y2OVhr?=
 =?utf-8?B?c1NMVGorVGRvUGV4TkhEVkVaTlJMNnA2Z2IyWFZwbEo2b09ra01xUkxuQ2V5?=
 =?utf-8?B?ME9lUEFjUmdYU3VadnVhVWZULzJnZkpOcUlGbkI1VkxybjZRb3U4SUhpS2ov?=
 =?utf-8?B?Z2RVQ2h1VUVONlJJVkszU2tUYmkzNWtYZ2did3lnU1ljWnNySmdlU24za1V2?=
 =?utf-8?B?OHFBcVc4UzhtWksxdkEvakNIQ2ZGbHpVYlYzbWZ3YmhaTlh1UWtmd0QyaDRj?=
 =?utf-8?B?L0lYUG5sNWJOZFMvVEFMOGZkOTlhOXBYN0M3cVpMVWw1UVB5MHVtUEJmR1NM?=
 =?utf-8?B?dUZJZ1Y0bDJ5T2JmQU1uUDJrbElzakhrUHFwTG83UlBYZWN1UmdRRkQrTmE4?=
 =?utf-8?B?eEEzYWlzZG8yRElkeUY5dU8weGZERnlnTkM0SW85czA0ZVAxQ0xqUXhydzlv?=
 =?utf-8?B?S2VFbm9FZDN2NmxiUWV1WXo3WXlBUC9tY2NaSS9meDdHYk8vK1cwZkRVTkgz?=
 =?utf-8?B?alV1TC9kK0NuSTkrZlQ5WXluWC9ZbE5LYnZ0U2JndHhmODdXcWtHb1pseG9o?=
 =?utf-8?B?a0oxVlhIUzBaSE4yb1pTOW5KckpienZoVUF5Z0hhUmpHTW8yVWpVU3NHUUVK?=
 =?utf-8?B?YTg5d3ZTWHh0VkhyUmZva1BTek1uWXh2c1I2ckxQOFJyeDVOc2V1bzRObWdn?=
 =?utf-8?Q?NdJ7aDTZhgrftMvQcqxIzR+hZw94dPXMX0esB?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d376737d-b13b-4e7c-27be-08df5b8f2fc6
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:11:05.1276
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0Rx9IU35YHXsJelGraz0YUUV86YL/Xl88YK7jF5rmkAEzQWyIctks4AxWTLIcV3wPkXlaGkmZ6MEiZTQgBLkFsoWhHXK8nTNiRV/Y3PBbHkQYxFGWs7vIxSFpjw022GY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8339

From: Peng Fan <peng.fan@nxp.com>

Ordinary conditional guards treat NULL as acquisition failure, which
prevents their use with pointer classes for optional resources, such as
clocks, where NULL is a successful no-op.

Add DEFINE_CLASS_IS_NULLABLE_COND_GUARD() to mark an existing pointer
class as conditional and define its status hooks. Treat valid pointers
and NULL as success, and preserve the original errno from ERR_PTR().
Leave the existing conditional guard protocol unchanged.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 include/linux/cleanup.h | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/include/linux/cleanup.h b/include/linux/cleanup.h
index 1e09aead4b08..a4aee8f893b7 100644
--- a/include/linux/cleanup.h
+++ b/include/linux/cleanup.h
@@ -391,6 +391,19 @@ static __maybe_unused const bool class_##_name##_is_conditional = _is_cond
 	__DEFINE_CLASS_IS_CONDITIONAL(_name, true); \
 	__DEFINE_GUARD_LOCK_PTR(_name, _T)
 
+/*
+ * For pointer classes which encode acquisition failure as ERR_PTR(). A NULL
+ * instance denotes successful acquisition of an optional resource, not -EBUSY.
+ */
+#define DEFINE_CLASS_IS_NULLABLE_COND_GUARD(_name)			\
+	__DEFINE_CLASS_IS_CONDITIONAL(_name, true);			\
+	static __always_inline void *					\
+	class_##_name##_lock_ptr(class_##_name##_t *_T)			\
+	{ return IS_ERR(*_T) ? NULL : (*_T ?: (void *)1); }			\
+	static __always_inline int					\
+	class_##_name##_lock_err(class_##_name##_t *_T)			\
+	{ return PTR_ERR_OR_ZERO(*_T); }
+
 #define DEFINE_GUARD(_name, _type, _lock, _unlock) \
 	static __always_inline __nonnull_args(1) _type class_##_name##_constructor(_type _T); \
 	DEFINE_CLASS(_name, _type, _unlock, ({ _lock; _T; }), _type _T); \

-- 
2.51.0


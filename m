Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.113
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797318163;
	b=rzT6+j97ZCYgICcVDZUwPZuBToYjUA4nDG2/WxTnd0Skfw7FDxhwtr74CNXtnSBGqqhL
	 TtfsxMWlVkQuW3XQbPMOhm+AfU8zuW0yWynJ5VgJLx+kXg5OPx1xDEcgNl0qqlwXP6kK8
	 BPuaDYPnojFvC/FoHooi3WO/mTuuQAGiLjbGRNC6JqkQx/o6Xk+75dvqaziAOPQwiRHNN
	 D9iCjuZl5rinMbkUr3/OielVLQM6XZ4tAwP3ByC2AfqJryBEHN4MqwfWqqAwFLJK3XQTM
	 nWirIutIKJ9RvLsSvCYfk8dkc1vAphHilcreJFKl5D9Q8DtLuLltZCQK34HPpn9uZgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318163;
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
	bh=YwupZ1FMg9ilCDmxbCtlYAPyUaP+xFIf3se0mvOPiYo=;
	b=Z2YSaEyI51YP2PHpXLb2ZjiZp5Eh2IjGcdn6WzqZo0nzqG0aDYewW74W8q0acqUpuysn
	 /WkhRLu3symGodh7L9cJpaUA8ZfXiog5KN9T3AuyEVvaNN4ESHAbPL2M7rnCNaLiciqex
	 dyN5fNYVxZFJpQZi9McCtOv2W+IvxoeKnnkLB8IrAWTJ6oW2qtFrprCnMN/GPtdabYUGw
	 c86A6aKpOPa+NwXowvEvFh/FsJhRah4p+iVaOHejWTYhqSd8rtuwiq2a50ALZQP4G6F9x
	 +QGBy2w5Ah0byMEHWpNDhSLq5mMogyresQa592iYVbeYB/oCd0Ud6IJtGzvEHuyFlZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b="StzRQU7/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.113
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022113.outbound.protection.outlook.com [52.101.126.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2C6606A33B;
	Tue, 15 Dec 2026 07:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC2C6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=StzRQU7/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DDfwQhg2Of12mfdS6LvhoPH8m7Tl9cwsF6B7On7TnVpLo7rJMOUu63Dki5Em24n1Zh3p1ZkKQgLrpN/q/Mw31vCOn4qdteFYILC4YFUBIwWiGMM5Kfe3EJRNVNY3ldj1A4qhqtKTU1LCTqs4JqSp0syGT/vmkl4hm3yrEV23KV6vPnUKhly7CiPvjYUQaZ6ikwNjnW02blaRUps163jHqhZW5FghOudiD1lSjknVYZ8mYhqr7iY69+jFUAK+bO4NN+3b5J6J4jxaF7mbmsOt4/YoAIM/lvg8xhvYh/BN0PbyykjFjEPSY9/584IPOoGjpxpZwL+7ISD18+Slo2TeMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YwupZ1FMg9ilCDmxbCtlYAPyUaP+xFIf3se0mvOPiYo=;
 b=t+L7n4sS3Jv52mCqtgEU/jIvOEJvLiGJ6FwOSfqDp/I15+gyHstWs+OCV+bULnmXq1DsATfQBDCHCMFQOHkB6avQzNvLQ/K+nqtY1JOhMdYTZqdZaH5SGKyjPh0jmin1kM7SsTFLGF8ORB+pbKBUPKEAgh/MnUHOF8o36XKWReL3AnKZKhmtMSMKKUz5nkQBU2dMRHPg903I/fBfYlJVt0YU1n8LJk7toRfla7NSQtT676n7NWs4G6IZeEWzCXwQk0QvmgSdfk0Bvon85oSH16DLq7Pc+TCQwG5dW0NVsIHwkF3tNQGe0mG0sKcF+OFoFgOKfq8RZG7q+cLweT1HHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YwupZ1FMg9ilCDmxbCtlYAPyUaP+xFIf3se0mvOPiYo=;
 b=StzRQU7/kMKTmkc0gdY6sWA2PQW5Kk8cxpQ1UsKdzLYsJEENPk/3crR5bIq7++98X1KTpkEeBaxjecVOUDfYI3q66mnlCpkc66NUIilDCJ8E6biaAzua44/8O/I4Ub6A08Cg3RcXn62f/RCzZnZ6A59In0yIKpbl33Q6SK7J/3Ic6cAOS8Mk8mlH3rmSmzCn/rIgJrO6gXRBasto4kvEg5MHjpkLuCduUjTPmYVLcCCheYJNi+zsrpUC3m2wU64KZ/cWh7Ejr+Ui9iPvqL8ClyI6aW28T8a0cAHVrhM+N1kkHROc6k84gRn46jUJSVsdfrCa+HKmoDPWzMMKJpW8lw==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by KU4PR03MB9855.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 07:02:39 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 07:02:38 +0000
Message-ID: <fde46c78-9ace-4ea1-ab36-7d8bf6396130@amlogic.com>
Date: Tue, 15 Dec 2026 15:02:37 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT v4 05/14] clk: meson: axg: Model the PLL pre-divider
 as a divider clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-5-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260941@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-260941@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI3PR03CA0014.apcprd03.prod.outlook.com
 (2603:1096:4:297::15) To KL1PR03MB7149.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|KU4PR03MB9855:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4eaf26ab-21cc-4791-a487-04b3fad89984
request-id: 36070eb5-e7a2-4ba6-489f-08df5a7967a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|10067099003|56012099006|261102123227099003|261028144727099003|261009223027099003|261022075727099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261026140227099003|261026121527099003|6133799003|22082099003|18002099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	ph+o19YcjBcgzmbIsTdeRPCfS+n0u/2228oq6MyaEUuG2DFBNsowhgUwpXhM8Yj0smpqWccbDA6saCn3/723pthda0Wf+7t8oGRShS00aL7UXNbrmMoR40PItc/hWKczz7HE1u/CDnRo4026p4VptmFHPLwQs5c6+0jzr7UNEhGqjc1cm9kH3MLNYBj1okAjZORnWWUAa9uEmiQhoBn9zBOwuiQm2nc/mQFTxGdR0mBzNBIkuQ95LqEyr6pUMuGV5Dw5GadHZB142fT+0jh2L8ty0Etghsjbqrl2zEY1UcF9uhrYREumhur7YdBN6VKxQSEMNBDtJgNMKS08gzpw6WhgDpCKIWaVRG1oyR4O0gJWhpydR0BCFEL+AVkZUJOVw5bp5aXkwc/J/JcVpnilIRUAMcv7JQTuAOPJ0x7JR/ue4p4k4PDwx1Ouh6lAFTEoRD/AJ/VLMXc/9gwj3PdAryKhXNoRRNnrZbTBpJc/UQrjTLgYIe71zDRI32pn2+TU2peoa26DlFB1oHqIXWAQIOWEdyzQbSbUGtQM+42KHvslHKqOgsE+WqCYbpQd5th7wOMOVGix5TFRsXWOcuuB8HcpAnBTwKlg2ZXE0GqpbXQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261026140227099003)(261026121527099003)(6133799003)(22082099003)(18002099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Tm1lOFBPS3hlWHNXYXVhaTUyUmVtM3hnOVN3bFZzMWNueWgrcm1pN2RrZU1F?=
 =?utf-8?B?bVM5M3pMTzF4MDNSeFlDSzZ1VlRhdDFXTGw4NnZDbS9hMFVlaEpnSnBvTC9o?=
 =?utf-8?B?VzlVa1B1RmdYVlZ1WE5MZk44V1pOVWx2QXJ4Y3R6VkJMUHB4WkNsTUdDQlRa?=
 =?utf-8?B?c0FwSHFmeUxoWjBNVHJHUEVPNVdYVXpuU3Q0bUtUQy9na0JldE80aFNIMGg5?=
 =?utf-8?B?eHNTMFpZUHpadmRvckMzQ1A4S3RLaXl5OExaYzAyWXNWd2RFTWpqeTByMDk3?=
 =?utf-8?B?b2JnMGxkRkpsYnV2MzNpb09XVlU0UkN6NzgyamVNenZ2SGVYTi85NUZyTGRj?=
 =?utf-8?B?UmRMWk1DRUdoa3RjM0wrTm15WnM2bDhSM1lNT0hVQWVmbng0M2Vha3JTdzg0?=
 =?utf-8?B?NVN1c0M3WGFTbGlPTktyOTRrcXo3akltdVE5RUZRakVia0VnL1JqNnRQM3dq?=
 =?utf-8?B?SlAvaEN0Z0IzL3oxbmZTbVY2eFdhNUhOeFNMM0dwUnVaR09ybU9aZ21rbEFH?=
 =?utf-8?B?UnVUMytiQVBJR2E2VHFUMUhYMGtkTURSclFZOGVsbnIyc3FjY2Y5cjVmS3ZB?=
 =?utf-8?B?dlFhWDhpb1ZLd3N2UFpSUHlGS0hRNjkvcUxSZEZsK25lak54WnRkTmJVcmJy?=
 =?utf-8?B?YlA4L2hwTjBRZVg0TFI0R3ZGMCsza1dUWWYrNDk0d1M1R3dqZWtNWW1nWGxU?=
 =?utf-8?B?b3k0S3VJR2pTRzJEdnlYa1VpVGt0aEkxLzl2SnIralNSbUlSbVltaWJnYTZj?=
 =?utf-8?B?d1Y0STd2UWRzNkQySitvZ2t2WHgweCtKd3djb3U1NzlrWGxvQmExMzNCRjg4?=
 =?utf-8?B?Y0JPQUtQbkprRzZQQ1JuZThFN0RwMDBSb0ZmUWlKbDlVR0RNMkp2d1g0WllK?=
 =?utf-8?B?eWE1bzNEV3h6SDJnMU96anlxWlp1cS9uZjE0YXZSSWJnNS8yNmcvTVFqV3lB?=
 =?utf-8?B?a24wYlFVT2xQSXNTM2YxcGxyTkUwMTN4ZTJJYmpqNTFZdmQwZU85Lzg2cTNB?=
 =?utf-8?B?WVFzeUpjOUtSWmhHbmNoQ3RIYnBtTkl0S244cmNET2t5bzZyYzFzVUZFWlNQ?=
 =?utf-8?B?R1k1SWR4UWZnNXdsem1McTZkS05uWGZLOENWZ1ZBN21nQWlYV3RjNlpZVVpT?=
 =?utf-8?B?ZTU3cUt5RFRjaG8rKzJyZjRsaWxUWjlEMmloeTZkSFlodkVVU0Q1d1N4ZG1Z?=
 =?utf-8?B?RFhxL1hIOFdtM1Y4WGc1OGhwSmxMQStmOUhOK051eVNQamo2Q3QvU0RDWHkw?=
 =?utf-8?B?NTM4S2dCZFZKOEMrT1pHZURqQWFDOTQ0dHVKbFBCVEppWXFEUW5TbTNKT3Nw?=
 =?utf-8?B?elZkeTRvWHp6NmNFVFdwSXVLZEJkdldIQ3FHWTE2VFJUOXFZMzU3WWNQYVhi?=
 =?utf-8?B?cWVlUU5vVGlQTmhhMVROdEo5OHpQTnhSZnp1elBSZzB3cjNJOTZOWHFvcmJk?=
 =?utf-8?B?OEhLZkxkR1h2MUN1dGxnZ3F1U25EWEVRNjUvZERCemZTS1NtQTZGZDczekFY?=
 =?utf-8?B?THFCRlBaT1luWWRsQkVERzlYWHBHR0dVSVBWMENVNGxCRFNlZXJUb3lPZ0gw?=
 =?utf-8?B?dUE3OG1FeXVoeTMxUGdHLzFsdm1vck8xY3dxNnpzK0pTZXpUSXRBOHhxYjR0?=
 =?utf-8?B?NFh3VC9FRkNkSERxMk43T2FZejdJNHdNZ3BqMDVySTFlYm1sZjg0eTJWK3pQ?=
 =?utf-8?B?VExoRTQxc0dPcnNEN2w4Y0E4Y2xlVjh1WXFjcnNYeTFaSmZuTW9PbzhVK0U1?=
 =?utf-8?B?bE1NcVg3ZXNRQ0FqeUI4TkpmMXZRVVBKU1ZDdG9xODJLRFBGMy9CTGVKNk1h?=
 =?utf-8?B?QU0xL04zdDdXa3RuQWNmZ0UrTFIxUVRZdU5nb2dMQU9OS1RIOFU4SmtQZDRu?=
 =?utf-8?B?NHN4d1pJcWxVdmVtSlk3SEZJNVhwT1JxdHN1elVoQmovdWRkRVFMZXZvdmRU?=
 =?utf-8?B?OHp6NXdtTFRhdkUweC9Eb0ZDU25OdDk5OFIzQ1NTdmo2UEdQRlZrRzlza0RK?=
 =?utf-8?B?aVRaY0ZsOHF0dkpUdjNoMmVnajFLRkQ4cThtL0dxVXpCTU5CZGZIZGtoa1Yr?=
 =?utf-8?B?WWFXU0dIWUdJeEZkLzZKZlpwTnZrSDJrTldldEgyVzJITHN2VHU2RkRBY1Rr?=
 =?utf-8?B?aUpmNE9kN0N0ckpEKzZYK0FJYWZWVnArbytoU0docXdGQ2lvUUhpd2NBSHZU?=
 =?utf-8?B?d3kzb3ZqUnEvZWxoaFliemdrcUJpa1VyV25DOFlhYVlEbkRkZjdmNjB2NkZ4?=
 =?utf-8?B?UU5WRzNldGhJRW9paWlnc0toZk5xNDZYTEkxMW05R0hxcmlsNHVWajF1dWY5?=
 =?utf-8?B?dDNSYXZTaWtoVXZPQlRYU1NsK1lDUmJsY3h6czl6dXdQYWg2cGcwZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36070eb5-e7a2-4ba6-489f-08df5a7967a8
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:02:38.8373
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HETpQ7HXFuATIOVf5/gt7IrLUyu5OSBjPsVkkTp5PIKQzMjD/eA3ph0I4xAOpIj3j8QNSw+q7/Z4f/CSISn8EQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU4PR03MB9855


On 12/10/2026 7:46 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] clk: meson: axg: meson_clk_pll_determine_rate() breaks prediv
>    propagation
> - [Medium] clk: meson: axg: prediv set_rate() writes N before PLL
>    disable/reset
> - [Low] clk: meson: axg: omit CLK_DIVIDER_INVALID_ZERO on fixed and sys
>    pre-dividers
> - [Low] clk: meson: axg: single-entry prediv table misreports non-1 N as
>    0 Hz
> --
>
> commit 2cf3160c63669c814f5d382146d35b22e06c1fad
> Author: Jian Hu <jian.hu@amlogic.com>
>
> clk: meson: axg: Model the PLL pre-divider as a divider clock
>
> This commit models the AXG PLL pre-dividers as standalone clk_regmap divider
> clocks and reparents the PLL DCO clocks to them instead of using the
> dedicated n parameter.  It also replaces the GP0 PLL parameter table with a
> multiplier range and sets n to 1 in the PCIe PLL table.
>
>> diff --git a/drivers/clk/meson/axg.c b/drivers/clk/meson/axg.c
>> index 280842e9cb371..9f916a86d3f74 100644
>> --- a/drivers/clk/meson/axg.c
>> +++ b/drivers/clk/meson/axg.c
>> @@ -107,6 +107,24 @@
>>   #define HHI_DPLL_TOP_I                       0x318
>>   #define HHI_DPLL_TOP2_I                      0x31C
>>
>> +static struct clk_regmap axg_fixed_prediv = {
>> +     .data = &(struct clk_regmap_div_data){
>> +             .offset = HHI_MPLL_CNTL,
>> +             .shift  = 9,
>> +             .width  = 5,
>> +             /* Fixed PLL pre-divider: divide by 1, 24 MHz input, 2 GHz PLL */
>> +             .flags  = CLK_DIVIDER_ONE_BASED,
>> +     },
> [Severity: Low]
> Should axg_fixed_prediv and axg_sys_prediv also set CLK_DIVIDER_INVALID_ZERO?
>
> If firmware leaves the 5-bit pre-divider field at 0 (for example in
> HHI_SYS_PLL_CNTL when SCP firmware manages CPU DVFS), divider_recalc_rate()
> emits a WARN(1) during clock registration and returns the undivided 24 MHz
> parent rate instead of 0 Hz.
>
> divider_ro_determine_rate() similarly warns and substitutes a divisor of 1
> instead of returning -EINVAL, whereas meson_clk_pll_recalc_rate() previously
> returned 0 cleanly for n == 0.
>
> [ ... ]


Agreed.

It is currently assumed that the firmware has already initialized the 
fixed PLL and the

sys PLL, adding CLK_DIVIDER_INVALID_ZERO is indeed a safer approach.


It also can reflect the meaning of `prediv` being equal to 0 or 1.

The same applies to the other prediv clocks.

>> +/* Force the pre-divider at 1 to minimize PLL jitter */
>> +static const struct clk_div_table axg_pll_prediv_div_table[] = {
>> +     { .val = 1, .div = 1 },
>> +     { /* sentinel */ }
>> +};
>> +
>> +static struct clk_regmap axg_gp0_prediv = {
>> +     .data = &(struct clk_regmap_div_data){
>> +             .offset = HHI_GP0_PLL_CNTL,
>> +             .shift  = 9,
>> +             .width  = 5,
>> +             .table  = axg_pll_prediv_div_table,
>> +             .flags  = CLK_DIVIDER_INVALID_ZERO,
>> +     },
> [Severity: Low]
> Will a single-entry divider table with CLK_DIVIDER_INVALID_ZERO cause
> axg_gp0_prediv and axg_hifi_prediv to misreport valid bootloader rates as
> 0 Hz?
>
> Neither axg_gp0_init_regs nor axg_hifi_pll_init_regs writes HHI_GP0_PLL_CNTL
> or HHI_HIFI_PLL_CNTL.  If firmware leaves bits [13:9] in 2..31, table lookup
> fails and divider_recalc_rate() reports 0 Hz until clk_set_rate() writes
> N = 1, whereas meson_clk_pll_recalc_rate() previously handled 1..31.


For most Amlogic PLLs, the parameter `n` can take the values ​​0 or 1:

0 corresponds to the reset state, while 1 corresponds to the operational 
state,

a state designed to minimize jitter in the phase-locked loop (PLL).


Here, `n` is intentionally fixed at 1.

The firmware will not set N to any other value.

>> +     .hw.init = &(struct clk_init_data){
>> +             .name = "gp0_prediv",
>> +             .ops = &clk_regmap_divider_ops,
>> +             .parent_data = &(const struct clk_parent_data) {
>> +                     .fw_name = "xtal",
>> +             },
>> +             .num_parents = 1,
>> +     },
>> +};
> [Severity: Medium]
> Can clk_regmap_div_set_rate() update the pre-divider in HHI_GP0_PLL_CNTL or
> HHI_HIFI_PLL_CNTL while the PLL is still enabled and out of reset?
>
> Previously meson_clk_pll_set_rate() called meson_clk_pll_disable() before
> writing pll->n.  With axg_gp0_prediv and axg_hifi_prediv as separate parents,
> clk_change_rate() runs clk_regmap_div_set_rate() top-down before descending
> to meson_clk_pll_set_rate().
>
> If firmware left the PLL enabled with N in 2..31, the first clk_set_rate()
> writes N = 1 into the live PLL before disabling and resetting it, transiently
> multiplying the PFD reference frequency and risking VCO overshoot or glitches
> to downstream consumers.
>
> [ ... ]


N is typically fixed. When the PLL is enabled, N is already configured 
as expected,

and rate changes only touch DCO and output divider without modifying N.

N is only programmed to its fixed value in set_rate when the PLL is  
disabled.


Since there is no path that writes N while the PLL is running.

So the situation you describe does not exist.


Also N is always fixed at 1, the firmware will not set N to any other value.

>> @@ -300,17 +317,18 @@ static struct clk_regmap axg_gp0_pll_dco = {
>>                        .shift   = 29,
>>                        .width   = 1,
>>                },
>> -             .table = axg_gp0_pll_params_table,
>> +             .range = &axg_gp0_pll_mult_range,
>>                .init_regs = axg_gp0_init_regs,
>>                .init_count = ARRAY_SIZE(axg_gp0_init_regs),
>>        },
>>        .hw.init = &(struct clk_init_data){
>>                .name = "gp0_pll_dco",
>>                .ops = &meson_clk_pll_ops,
>> -             .parent_data = &(const struct clk_parent_data) {
>> -                     .fw_name = "xtal",
>> +             .parent_hws = (const struct clk_hw *[]) {
>> +                     &axg_gp0_prediv.hw
>>                },
>>                .num_parents = 1,
>> +             .flags = CLK_SET_RATE_PARENT,
>>        },
>>   };
> [Severity: Medium]
> Does removing .n and relying on CLK_SET_RATE_PARENT here (and on
> axg_hifi_pll_dco and axg_pcie_pll_dco) break clk_set_rate() until
> meson_clk_pll_determine_rate() negotiates the parent rate?
>
> At this commit, meson_clk_pll_determine_rate() passes req->best_parent_rate
> unchanged to meson_clk_get_pll_settings() without querying
> req->best_parent_hw, so clk_calc_new_rates() never propagates rate changes to
> the pre-divider parent.
>
> When HHI_HIFI_PLL_CNTL[13:9] starts at 0 out of reset, divider_recalc_rate()
> returns 0 Hz.  On clk_set_rate() (e.g. assigned-clock-rates for
> CLKID_HIFI_PLL in meson-axg-s400.dts), rounding fails with -EINVAL and
> clk_core_set_rate_nolock() silently returns 0 without programming hardware.
>
> A subsequent clk_enable() then enables the PLL with N = 0 and busy-waits
> 100 ms with IRQs disabled in meson_clk_pll_wait_lock() before failing with
> -EIO.
>
> This regression is fixed later in the series by commit "clk: meson: pll:
> Remove the dedicated n parameter", so adding parent-rate negotiation in
> clk-pll.c before migrating the SoC drivers would preserve git bisect.


Ok, I will split the final patch into two: one for negotiating the 
parent and one

for removing N; I will also place the patch for negotiating the parent 
before the

SoC patch.

> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com?part=5

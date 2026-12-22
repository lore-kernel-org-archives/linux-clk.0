Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797943906;
	b=UHqM6PiXB9zlrtNtU8IrqcCLZyzAjy5DG/3reS8a4E97/qrRjlxBE2emUMN4bWSrLQSt
	 g0F++2t/2ZaNwCkqCeajshy+xiHFw41dbVZ8MdbbJMqjChNO3AinCutLPl/X9RdhJUoRN
	 8zUdZxn1NyKVEvbkR7vHbduOQolnirQcUEubTpLDpydNYdmHGBiaASCdbf7dzseshHqRS
	 80mObl7tgqNwEp0IEwRmGQHff9oDYrwPRl2ibXL11P4Ooz7LGSG4NRdhsTAIvEijE+7Qh
	 JeGGwbb1A0n9Z7gte8xNK+EGAm4QJVrFj0XtjllXhgcdjzGO7iAjroHbbVWLWKSd4BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943906;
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
	bh=aWMtqERQPDQhAxXz/Gdrkj5w/LU5i+ZL5WxsCcRnEO8=;
	b=EV1jG8fy8AvVtt16Qm44XfsnjdFrQmqEemANslVt2amLGNN5w/ONvVRd2PQr+qEXC1eP
	 lQb0r/Nblt8JU/eJsj8+G1aTRpx5NqXcs9E1XwCIsZszm4yg40m54HqNarQawQMgN5wZh
	 CHbuVp5BsUvi+0utCSlZGeMNiY68DYcktSvRp2rPryu681StSSdcIwUqdw47kz0sRxHK5
	 wWBabvbmpOeAGlOqOLyI0Md6wtSqyVT7M7rNFy4EFdhQGnksBVxKKsrvxvlOgAnYTI2Xy
	 cBmZBWNQDfj8fBB+RfUfBs7Gnyavez2BBMK/clsQyrItl160dKy+YZ8wBqzBx+vb7xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=QpxQBcjH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.69
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010069.outbound.protection.outlook.com [52.101.228.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2831606A31A;
	Tue, 22 Dec 2026 12:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2831606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=QpxQBcjH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vC0g7nacW6r02OtZYi9nVQxV5pnFwp7jSWfDpeVRTpjBHENPq1lSasNF7RXDKz4HbNPdRQbzYQiTcoNdBJjWNoE/CseruMogJRD1/Nzq0maCIYtF3eaXSVjyLFXhWiPaf5tvnKiqI/rqH6EXmplQ20KtSVOabNg+VHyjeuunG8qBFtmK2v2H+dkSDEDOwXlYPYr70hDXbHT5n/dtfpM1uykXoUmiTuPlaVP4GP31S2pZiHULnlGcr7vK3Cjxrc9iZOvqgB0nRqLkTjSA5xdZq0HtR45KNzhWzoMlc78iFSuD8hGXXHL8VrMquW3WsoLp3iPU2lqLyMUn3VoYEwerZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aWMtqERQPDQhAxXz/Gdrkj5w/LU5i+ZL5WxsCcRnEO8=;
 b=jLpIaSYv8F6E2yeyU8zLQPMgG0l9687Nhz2u0xhOTNBd7cuSpHSkPHLbWb6JW40LB8iTZJ5tW6DJr2jfqubGfb8eij+e+M0ZZKufXrenF111a5jFybXJj2p6/SPt/3jGn6J5+L5Z4Fbtk6zwWiiLoC7vG/UdwZxCcH3M/H6TQGbh5UYf3fwdrRVUHWfRndLFNlTMt9bIPrXkR39ON7G2iBmXkcPKzfUpMKt1cIRoZsYgc50ig4mQzmLX5TWfGPkfWq+IfB9xWX0pb9D6n9AJKKf8ssmo0O+uop5rYD5QtyjEu1JzDuFKyFM98+MimcVO2ETiqDnh9GBCFfI7Nu/KEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aWMtqERQPDQhAxXz/Gdrkj5w/LU5i+ZL5WxsCcRnEO8=;
 b=QpxQBcjHgRB6A3I5JKb4AbudlN23WyYYjJwOOVFXtglnSSAHXAYAO/69DlQfNP2CV3lCy6nTpMFiPCvNa33qOR8sV87FPkK+w4BZkKB2qKAwOrg8UkwesbkkVLb5MWJIrKfX36Re1xV2wkP3RKsGnp+XxRbYfjQTWX8YsxM5g4A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11) by TYCPR01MB9337.jpnprd01.prod.outlook.com
 (2603:1096:400:195::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:51:42 +0000
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4]) by TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:51:41 +0000
Message-ID: <66db19ea-429b-42c8-b52e-314349c27787@renesas.com>
Date: Tue, 22 Dec 2026 12:51:30 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/7] media: dt-bindings: renesas,rzg2l-cru: Document
 Renesas RZ/G3L CRU block
To: Biju Das <biju.das.jz@bp.renesas.com>,
 "Lad, Prabhakar" <prabhakar.csengg@gmail.com>,
 geert renesas <geert+renesas@glider.be>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, "magnus.damm" <magnus.damm@gmail.com>,
 Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 "jacopo.mondi" <jacopo.mondi@ideasonboard.com>,
 "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
 "linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>,
 "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
 <20261216-divo-ssgrlpcsrc-2954-cru-v1-3-c86c73762e16@renesas.com>
 <CA+V-a8vNEL1RoJ6FivRrxo2hgdciqET+mAQeeiB60KuLdbuY2w@mail.gmail.com>
 <TYYPR01MB66037BE79BE8E868EA3C33C28658A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <30671057-13d6-4891-8377-a3ee8b4e6d9e@renesas.com>
 <TYYPR01MB6603F23F29F08899978E96788658A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
In-Reply-To: <TYYPR01MB6603F23F29F08899978E96788658A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA3P292CA0063.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:49::10) To TYYPR01MB15118.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: TYYPR01MB15118:EE_|TYCPR01MB9337:EE_
X-MS-Office365-Filtering-Correlation-Id: cda38675-1010-4b28-63de-08df602a5224
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|261102123227099003|10067099003|261022105027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	HfjmgN10K0wij4qgZhDcdbjM+n8PlHaz/Je+dvYhuqC1+kyryWFWTr7vifPnBd5fvpbpq7JTcKZHMuEbAhw1ngcPyDGGMMG0Q+au8mJta2FT0LUr6ol7wnPA3NQVyMHs56sk3Xx/wxDMhQn9E/0QnWaC+960gU5vl8W+gWYdTZ410AQq7GwpcUexfunmy3VhWLe2TlEstzA9aoHL2udOGoBM9TOZG37zIudivkxzQFFIn1ShPdYlp4mJHxmwhuaR1SrKtibIACZ+zxNjPy/pOMESXbf2lTopTPJQB7UKpdA9kLbf0EUxUuloF6ocUvSkWwDEYe8gDk/tCn4ZLTLeEJrSRBr3DdIGmPH9VtQDGuB6QgdrniJyvpzSf8ILUkoNzGKaEXPF7usipKHvu+2F2tQZ1xl61syfS28xof0+6qD5zsEZIMOM527A1j3g3BiyICc0zIel/i0WH7zVuoSLL+ZGVCBNYFJ8v2d3+x77Eqh91iAI2wV3oLdbVneDe5NbOP7DknKXdTRN+UZeK4p0AHt+qELZJjTOJV1tbuh3ZElDvACkaiVZji5jfRHy8WPaTbolB6z8mshmQ9WicYubhy+XQ8c0hXsoUTFL0oYDcgV/GGBOiC9WxPKLKlc74CQqksygQZqRP4NXoUsS0F2g6JmgLg0FSSvSWw2zsqjkBLE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB15118.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(261102123227099003)(10067099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aDRQNm1VdWhVb0NNc3Y5UCtFWHFNSVRJeTVmWFVnZ1BwdzJiTWVLdTdSRUVj?=
 =?utf-8?B?T0pnZVdhUWdmcjZyUVNqemdvMGdlKzFiNmRsL01nQ3BnREJFci96bHM2Rlc0?=
 =?utf-8?B?a3lmQktiVUU1VDRWbzJXWENYWk13VVZyVTFRWHhDMlc3aXQ5d1F5TGNHaWRY?=
 =?utf-8?B?RHoyR2ErSjlhbXJ2Z1hHSHozdHloblJ3UjRoMk5FRVNoVlR5ZUMxeEdML1Fm?=
 =?utf-8?B?eDZDQlFWbjRDMGUyS2VMZUdTS0JKVVlDeFB2ejFYaXQ0ckFMb1pCRU5Yd2tW?=
 =?utf-8?B?RHZERlNkZzgveDRaVDljMVBmbmxsN3MzRUxONHl5MlJyRWtseGFxZU5RTGE3?=
 =?utf-8?B?bmdzMmhrelRCT1o4UHU1bTZyNjg4TUViU2ZZclNFaThqT2NrcUl0dSttTXcx?=
 =?utf-8?B?aVRFWGZMbTM4a2hZSUxFMUFnV1FkZ2JIek80WHNOUndEOU9Ua1FWMTByVzNM?=
 =?utf-8?B?QnhQVjkyc1V6WGprY2x0RlFrdVcrSDREM0VyMCtISjg1YUVlMC9SMzBhY1RP?=
 =?utf-8?B?eHc2aWQzSWdaZC9xeGthZXBCTWMvNmFYU0ViQWV1dFQyRDd6MEZ4OEx0MmlO?=
 =?utf-8?B?c2JkbjVyOWMvWG1iMUVFeGFjZll4ZmxQUys3dkc0dW95REwzUVhVRitoZDVY?=
 =?utf-8?B?SUE0NGtTcC9PQ3hwUnkybzNzTjFyZlYyTy94QXdTTUd3ck5CanZQY3RSZVRa?=
 =?utf-8?B?Zk9XTkRwK1JuNmhxTVhuQnFwZXBVV3djYk5uVnRWUFgvdDZZeDQ4SzVUSmhv?=
 =?utf-8?B?NEJnajlsVTBFdFcrMEowNGpFWGZRby9kTEV6dko5bzFJb1JQeDRVNFZmb0FG?=
 =?utf-8?B?NDdObFpqaEM1aEVaNzZkSzN4UFlBZW5lU2lieDFCTndFa2IzcXlaa3lSMDdz?=
 =?utf-8?B?RnhxWTVkZi9RNmhhRGt0c0l0UktFWW5pWTZ1UjRLS29KaXc5alFBZ1laUHoy?=
 =?utf-8?B?TnBncU4zMUFqVU5TWDRrRm5KTEhHSW1DVUVEdllDRUx1bVBQRllmaTFhTWRC?=
 =?utf-8?B?UFVWM09QVFNiUGJPMDBiVTlVR1IzY3Axa05vYUdOS1ZnMGFJSGE4eWxXeUxo?=
 =?utf-8?B?QmNDZHFVNCtsYmxoK3BObm9TUnZ6TnF0UEI3NDVERk1MQTJyRnlkVWRFQzRU?=
 =?utf-8?B?WXk1eUp3NlJISDl4cVNXejN2eTNwYitrN3Z3Qld1OGViamdkMnExaERrd2lw?=
 =?utf-8?B?ZGxzejVmQ01kOVE1NWZQOXYrVzVpbi9Kb0VxVFRjRjNPVlhFbDFwbnJpaE9w?=
 =?utf-8?B?RnpoenNzRTdzKzRmWHFtNkVpYkFuRXNJN1l3ckpvcVVlUlNZd3E0UE9kbUwr?=
 =?utf-8?B?dG1BQUladU8rQkNJdytkOW5PMFRIS3VzM1BLWTE3UGpGMDhtYksyY2p6V2x0?=
 =?utf-8?B?dEpMeTlJUVhYMUhISHVvMFd5SS93bjB2M016Y1B1Zy95TkZZTjRYa0kwazBF?=
 =?utf-8?B?VnRxQWRVV0h3VHNuREdKcmRLelRuRXJsLzBTNzlva3BDV1BaWEE0VlVSZm0r?=
 =?utf-8?B?T3pKMTl3TUdYeXJJOFVnMzBiUWpCQlN4TndyM1lVLzhWL0RoZTY1MExxSTVn?=
 =?utf-8?B?c3lHQktVQS9Kc1JCVEdJK2FxRmFoUXBMV28yWlZEcURNdHV1THk3VmgxVk0r?=
 =?utf-8?B?azg5ZW5aSHJVbjJzYTV0dnM0ajU4dnhob3ZYV2tmZUIxV1RiZHRGb204S0xs?=
 =?utf-8?B?NHpHNE9DQUcvNThPOTVtNHhxZ2M4Q1BoVnM3eVh6KzVnWFB6KzQrbjZiajRv?=
 =?utf-8?B?dnM1UjlNVm1ML2liL0psMCtzOVFlYWw0clpxZmZVL09FUTlKY0FjL0xRVjY2?=
 =?utf-8?B?MEZpWVZ3V2VPMFErREZqYklVSkJnMDNUODFQckNSOWFlc3VkdTJkQWgwcGdz?=
 =?utf-8?B?REhtaWhxbFBCcktyb0w5Q1FNSFhqWDVGUkxMSEpnV3pzRjJYU2ZrUmpaVmNV?=
 =?utf-8?B?eDFueEZ5UjVBcWRSVlQwdG4relpZYVRJUnpITDFjclgxVkFUVnFWaWdOODNU?=
 =?utf-8?B?d2RpOW9ldzdjYnFLTTNPbzdSaVpXOGx4a00wOXB2U1lXK0IxNXJjSy9UcjJ0?=
 =?utf-8?B?cWNLSEw2aTBLNmJDZm5DcU0xbkdUUkljUEZsVm5iR2RTQ1JHUW1KQTlUdU45?=
 =?utf-8?B?R0NlR2ErZ243MHVDdFFwYnIzSEIvVTNYUHlFd2krbXFBNEFTMWtmRkIzNXB1?=
 =?utf-8?B?RnBvZnR1Uk5mWGZuYnc0dVFDeEpGenY4MCtVY21YM1FkTDZZbFdnL3Z2T1FD?=
 =?utf-8?B?Q0pFRjBoS2lKYkIyZmNrWkx4Y011MjlBRC9PeTc5cWZqUW1LS2ZZTGdLdEFi?=
 =?utf-8?B?QkRxQUtMbDdocnAvRk4zVHY4Q3ZPTk9Kdm5Vb1p4UnZTeFdRVjB3UT09?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cda38675-1010-4b28-63de-08df602a5224
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB15118.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:51:41.7297
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V3AFSMNIFelQyRLuwdVwk2yN3nSbsLQVHLmMzk3mz49Lpp3IjZVElXjzO0EOXMTKiTA7nCy/oO1CPRHKKFu8C/ryv8EepsSPg3aJa6bBU6Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9337

Hi Biju,

On 12/22/2026 12:44 PM, Biju Das wrote:
> Hi Diogo,
> 
>> -----Original Message-----
>> From: Diogo Ivo <diogo.ivo.sx@renesas.com>
>> Sent: 22 December 2026 12:41
>> Subject: Re: [PATCH 3/7] media: dt-bindings: renesas,rzg2l-cru: Document Renesas RZ/G3L CRU block
>>
>> Hi Biju, Prabhakar,
>>
>> Thank you for the review!
>>
>> On 12/22/2026 12:18 PM, Biju Das wrote:
>>> Hi Prabhakar,
>>>
>>>> -----Original Message-----
>>>> From: Lad, Prabhakar <prabhakar.csengg@gmail.com>
>>>> Sent: 22 December 2026 12:07
>>>> Subject: Re: [PATCH 3/7] media: dt-bindings: renesas,rzg2l-cru:
>>>> Document Renesas RZ/G3L CRU block
>>>>
>>>> Hi Diogo,
>>>>
>>>> On Wed, Dec 16, 2026 at 11:43 AM Diogo Ivo <diogo.ivo.sx@renesas.com> wrote:
>>>>>
>>>>> Document the CRU IP found in Renesas RZ/G3L SoC.
>>>>>
>>>>> The CRU block found on the Renesas RZ/G3L is compatible with the one
>>>>> found on the RZ/G3E.
>>>>>
>>>>> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
>>>>> ---
>>>>>    Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml | 3
>>>>> +++
>>>>>    1 file changed, 3 insertions(+)
>>>>>
>>>>> diff --git
>>>>> a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
>>>>> b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
>>>>> index 47e18690fa57..8ad70cceb261 100644
>>>>> --- a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
>>>>> +++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
>>>>> @@ -24,6 +24,9 @@ properties:
>>>>>                  - renesas,r9a07g044-cru       # RZ/G2{L,LC}
>>>>>                  - renesas,r9a07g054-cru       # RZ/V2L
>>>>>              - const: renesas,rzg2l-cru
>>>>> +      - items:
>>>>> +          - const: renesas,r9a08g046-cru    # RZ/G3L
>>>>> +          - const: renesas,r9a09g047-cru
>>>> On the G3L there is an extra bit CRUm_ICnDTVP[420UVIS] which is not
>>>> present in G3E. This is fine as long as that is handled appropriately.
>>>
>>> Does it mean, it needs it's own device data to handle this difference?
>>> In this case Does fallback applies here?
>>
>> The CRUm_ICnDTVP[420UVIS] bit is a new feature in the RZ/G3L that allows us to control the stride
>> of the CbCr plane in separated YUV420 mode. If the bit is left at its reset value of 0 the
>> behaviour of the RZ/G3L is exactly the same as that of the RZ/G3E, which is a stride of
>> AMnIS.ISx2.
>>
>> What this bit adds is the option of having a stride of AMnIS.ISx1 if we set it to 1. This
>> effectively makes RZ/G3L a superset of RZ/G3E, and I believe a fallback is in order here. If in
>> the future we want to add support for this new feature we simply match against the specific
>> "renesas,r9a08g046-cru" compatible and add the support.
> 
> In future when you add your own device data in driver against RZ/G3L compatible,
> 
> Do you plan to remove fallback from binding/dts Or Plan to retain the same?

I believe the rule is that we leave the fallback there at all times, but 
please correct me if I am wrong.

Best regards,
Diogo

> Cheers,
> Biju


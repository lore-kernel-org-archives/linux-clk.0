Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265027;
	b=xq7eigSODWe50YAxtBLVmgio0zzE0RpKBcolIe0lH7N8UpplaMqch9JUve7ZOlF811+r
	 7MsrydH3yIOTeakYhaQnd3C2J0AXTdlE4aQF2GeZGrCxNxVAJFcErZO7S2jVIRf7I7jIT
	 M63OJuvAdgYodbIQBlwk6iCtqOdhxbA73yj8N0XOmYyQhURXImlQOya5k1czVUQ1qhCvZ
	 54iy7bmRlcLTjNKTEOUVuj1Tdc2qxoi/WSvuTCYWO6D3OvFhLHFGujHEXewV+OYd5OXYO
	 0qC8DsBC+olNt9uV4Jc90zIh6p1pBTzDB9ZoyNXJcf3GgXstOKS55Ddnrx/Rn+0kTVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265027;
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
	bh=wviQAlrhIoHSDm+UA2VMYgqS+gXS6PXraqIkLjKbRxs=;
	b=5JIUvzJvVgYZ7ijAmPJd4AXAhgcYkPrBfyBWCS6rbURKQiutYN71g9bim/YGgww1/vGZ
	 3h4w/JNw5xvv+vIZjkRXqpLYG3yf2MwcZNgHGD5Bq/ZxGl90BmmlJW9zCwEWwyLxvT3TA
	 +0XJrC1w5CRbQf2M6s1TWHbsV6YQKheverd3ZWnkUPWYaSPBE57zTSfIdsQqhvoKtG6Xp
	 zRvyZBprmnG7a2DixJOGTsekL57Y1tw9gTUEWnQP+qDnEZipoj8j0BwxPJNaVYb5Vyj7z
	 jwyE44uFBBGtSDquoAWZNpPnKq7chXVNI5xZRkPZB8M9+3CXXfuYIfo2nKyKftRvz7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=nQA2h2OU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.80
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022080.outbound.protection.outlook.com [40.107.75.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A15A606A32D;
	Thu,  3 Dec 2026 02:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A15A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=nQA2h2OU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N6BrtyfgNhHwJE3uVgD9XW7aTZ6aKm5VuPOtgVmGMnS7LpR85zDgz7FXIeb6Tm8c18R1f1Y4E393QOr2/XjuvEYtdWgAo7WmrmNn8G9QD8XdTbG6aFwrAtaO4P/eD06C2+tOP1W/I6msKWrOK5MekoupxyRL94f8HYsaociP6R5sms/8ZFuqM9xLfMIpCVP8tMHwxBR3/rtrfZByyGv7yNYruraWHgf7gN1mD2zbE7p4qgmlJ/CEn3jbuS5Pot6eXfISfTOaGaikp8hTpblS0Y03mkNWl9Vu+vmPpjwf3rkbExAYxMS1P/h3S2fjLI0P6qj4BCD3rXDCeuMxt63bZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wviQAlrhIoHSDm+UA2VMYgqS+gXS6PXraqIkLjKbRxs=;
 b=JZhFUHyMKi2+qQqAhuEVtZGlwuBbTnkEyKjPI7XtWfH4zgFPZMp639SoLCnqSkygxRS6l1ZKXLs35QRbFiDEO5XYFS+qyQ9EOElkavTczroiPrM33D+LlK/jVc0gJxm6LC48NNbLAwemM9l2PwSVU354r/3xeVcJoG6JEGbEJiIyWb9OoqSrZzvA7VSqHbAE+CuyWkTo8MbvjLVhmEC5KEoW8F7g31zkA3fRkR+8bHyDgujbD/JqXY8sJwAhuqpCv0gXvPK/R322fewAZpeeaJNGPN9CXq9j54/g37Yok3h60CMCIH5DUNvt7GlMJ3YW/5HkYYRQkvAd5BADyvUG5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wviQAlrhIoHSDm+UA2VMYgqS+gXS6PXraqIkLjKbRxs=;
 b=nQA2h2OUos8Ptv19Pa0nUE6i0eTmxor22wdDhKuzbmu8B2z0c96NY8/iIhT0YmxUPRMmBojWf9v4qcJ4RS7RMmvBxVy/+wHWO9aLDqh2JWozFWIneBNK2nx91lirUrk17BLHKJYKE+njIUps0j6k/CjOQieZcQQ2JWwoyV/Atllh3rrHGaDtDUFcSLyYFab8R4kFWHXa+t0t63GCvr7Id/JrJH1QHX8bUGZER0wiDOqPAYnK/i3w+urDjXZXZRuWH69x+j2qrOLl6EZs8QBfU1gWQb+ifRMdc7kupnJEas8wumXdH4izIaufnJpbp/iKGnhHQWz86psH5xqNWGBmKA==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by JH0PR03MB7595.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 3 Dec 2026
 02:30:23 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Thu, 3 Dec 2026
 02:30:21 +0000
Message-ID: <4ed58097-d557-46c1-a55c-6fcd4dcc1562@amlogic.com>
Date: Thu, 3 Dec 2026 10:30:17 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v3 08/13] clk: meson: g12a: Model the PLL
 pre-divider as a divider clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-8-f85a4460fd80@amlogic.com>
 <sashiko-outbox-242950@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-242950@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SEWP216CA0017.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2b6::14) To KL1PR03MB7149.apcprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|JH0PR03MB7595:EE_
X-MS-PublicTrafficType: Email
client-request-id: 71355764-3df5-41c2-b44e-a602c01fbc3d
request-id: ee9020bd-106e-41c3-c1bf-08df50e56068
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|56012099006|261021123027099003|261102123227099003|261022105027099003|261026140227099003|10067099003|261026121527099003|261022113327099003|261021121427099003|261028144727099003|261009223027099003|22082099003|18002099003|4143699003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	DnncSpSbLW5CyvBPRMsAjCxCT1Dzi4Q8MFat0Ir9TqP7Oo8UQGpCi9BiQlZ303ZPS60e7YnVAE01yD/2i7HmAeInoRuTOw8xixv//oiLMq9KuEFCEGELCX6iK6Y7lPMxBixFFeQ74eQ/6Bwur7pu8rjeJe6a6eZS2ZWrNdZPm2LDUvwcvK942b5V7xtRonXs+wZDsNzJwcSUU/vKeZvd/heq8ZGTqWAOE/S4uPKZhVgbH/sKdhADw+uWAcbuiyXudIZarYTBc3tJXEfYcvp0vWlh5PYj1tdbs23myTLiPMqe6PUaojhtd7tGHE3wxm5lBKeE95NHmkIxRLfDCPPz9iP3dj4Rl1A1JW7IdsncyvYfmX1uQv7Xt7ZqCDAygxWXthQN4H79qFDySk0fUInDde8gjXoqFX7T+evVdWSX8cwktmsoNQW9w1F8l5uvPA9C8VBM7XvSEzjbZcgGOvThuwRjoiRAsDiaOwa6IkYuNjegPYCnLw2mIMyhaNAJH8Bc4VDQyGYRS7SYbkNl/1xN4JQ59u8QhfWSJJ5MEXFyIM/vkS5voixJ5latwPIi6waO8off/mDmis94Qa6YK6RyOdr6WDt/Ud4sxTK2VcgwEWo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(56012099006)(261021123027099003)(261102123227099003)(261022105027099003)(261026140227099003)(10067099003)(261026121527099003)(261022113327099003)(261021121427099003)(261028144727099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cjNUdnRiU09XZHVob1hrU1FleVVsREZTb01vT1FjTWFiOWViWG0rSHdmUHJq?=
 =?utf-8?B?WThxeU5aSTNGNDRmYUVoOTlmdnNjNmZmMXpCekNoOWNjNmkxZmFlbUJ5eS9q?=
 =?utf-8?B?RnA0bG5tMWk5cldZTS82Mmt5THdCd0FyYkU3dk1oZG9PMHVqbVpWUUVKd29L?=
 =?utf-8?B?SDB2MytqRVYydTR2WTlEenRLK1NSN2dtanB5VHpiNk9naGMrWXJUM1lMK2ZE?=
 =?utf-8?B?dnFsay80T2t2UUlVdmRuUitTaGx4OS8rWGYvUmRiL2o4S25hOFFpSitFYThn?=
 =?utf-8?B?VWVwZ0F5QWhWdnMzS2R4NVl2NnZrK2tHUWhFZzl3NEV6UXhMWURhQksxVHpN?=
 =?utf-8?B?N04vaXdzVkMwVit4Zk1MZ2FOKzE1WU5saW5qTkhhaWJoN3RhTnA5UHZkREQ4?=
 =?utf-8?B?RUN1U016dFBaVXlvZTFSSCtWbWJjS0lTKzNna1lld0NyZ25zVENwNnZvMjU1?=
 =?utf-8?B?L2pUL2J4WnhQN0tiRlZTQkhCRXRZQmJyK1NERjVvSFl6T3lvb2xrM214MytD?=
 =?utf-8?B?YWpDWU8xWWVHbGhUR3Nsb2ZZY0hyZUtWNVhkNzAwWkZqMDR4VU9sQXJEL2xN?=
 =?utf-8?B?aTdoOER3cTU3VWtPNkp3MmpCTllsRU92S3VFUnAzVlRSZTZjVDZ2Qm00dXFG?=
 =?utf-8?B?blpEaGpQTHN2TXVrd0grV3MwZ1JtZ2lnRWc0RUp4aCttblFRYWs4dU1idEZl?=
 =?utf-8?B?dndHZnpPVGVrbVFqZEtjME83bmR1a2hiR0kwalJXNXZLdmVIQ0QyVXVabjB3?=
 =?utf-8?B?US9CTnZQQUwzQ0FyZENXR2RVYkdOU3hNUEw1THdSak1WL2JGZ1pQZkFISjBo?=
 =?utf-8?B?S3VCT1lMTE9VODZoenlrYk5BVGc4Syt2b2pDZEViT29aRlNvV0UrYkwyYjdp?=
 =?utf-8?B?ZTlITDJJbXE3bTBRMmNxVk9NUk43b0NyTjIzTFYyYUZqdVRzRHBOL0xieTFp?=
 =?utf-8?B?MjliSU5VRDFjeUtVSEliblpMRmFVSTc4bmxnYlZSdjVNWDNCUit5TUxJMk9x?=
 =?utf-8?B?a0FaZ1RuNEkxelNUc0xFNm5jRGl5TlFoSytmcDZVRkpjUFo4NXh3U1lDZG5D?=
 =?utf-8?B?YnpoN3ZZa3F0TnV2SkFlYzltYmNQazU1RnpQZm1lVlJiU20wc3B5WWNmdmlM?=
 =?utf-8?B?SnJjRkc0SVlYSGp2Mk0wSTAwNXVKdEh4VW9XUXlMaXZUdHBVM3JZZXQ5c0h1?=
 =?utf-8?B?amRtbTFhbDE1OTZPQzRPeFdHNWxXYWZlNkRxRldacVFhK0QyOWF3VzBpQkVk?=
 =?utf-8?B?bGlEYURDSzM2aTVURTFtVGVqa3NsMHhRUTE4bWZ2clR3WXAwejlKZytCT0Rx?=
 =?utf-8?B?MXphTzNaNHQzTytzWVJ2N1B1WldkSU1MdVBiNkc1blI3dHp2S1hKc2EybXBY?=
 =?utf-8?B?N3NrY3l6ZHFWVkZSVm9LSXNhM3A3cnFRUnFnMDRUSGE2L3FMVHJ6UWRkOSsr?=
 =?utf-8?B?ajgrMHFiZWtza0NnQUhGcGtCODk1TlY4UmlVcURobG9uanh6STBlbDNYRWRu?=
 =?utf-8?B?UEpweWVjWGg1Z0Jpb3pLVjVDemJyWlRMVHlaZ0djcDlDWmVteUNGOXFkK1Q4?=
 =?utf-8?B?SFJoVGt4cHdiUmtnaDJEWFl4cW9oc3dOb0ttSGNVeHJvdlNUR09CY3YyRmZU?=
 =?utf-8?B?eUhlSkdLL2lGaWticzNrN2pmZ2lFaExkTlpyYjZGUXhtRFFlb1VpQ1c0MjR2?=
 =?utf-8?B?RWc3UGJYNnErdU8wRjBFeTRRTmxFaDAwOU5oRXRjZ3JYMld1ZUgzRTZzRVMx?=
 =?utf-8?B?cFMzN2ZsTXZ6N3F2bVp3VHRVMzB5TW1rL2p1YlBlbVpoa1hhNUg2SW1PT1lC?=
 =?utf-8?B?a1MxUjloRmtDM0IycFo2YVVHS1AyTTFPRkN3d3ByV2VjdHNKZkxvNVdvYk9B?=
 =?utf-8?B?WGduSUtlcXJ5Vi9jOWtRS08wNGZkWURMZUhXbHM4NlJPQUhHMWdrbkMxMUlv?=
 =?utf-8?B?QTZqMVg3Q2JzZXdLQS81eVl5MklsWCthL0dxNFhkcjFGRVcyVk5QNkE0UlBu?=
 =?utf-8?B?dEF1ZEFSNEU5T3YzbUhReG1XTTUwNnd0ZHN6SnRzVytmQTFuODNRTWc1RTJq?=
 =?utf-8?B?YjVaamhGbGtPd21EemY1RjZYdktVSTE4c3BGci9KemM1QmYza3FaV1BCMGRa?=
 =?utf-8?B?Wi9oQ3lzeEZaVFk3MG9yV0hMZjdROUp2bnFjNjV5UVVNNFo1ZWd4RjBsVU1D?=
 =?utf-8?B?THY0eUNYeEw0Ty9jdXFkRnZNNjJYZGZuV0VURmV4cTFZNWtDUVFYK09tYk1r?=
 =?utf-8?B?N1BaMmlRbU1UYzV5Q3ZuQXAvcDg0VExrOGhSVGQ5YVh4bndIM3BpbVhjWEZV?=
 =?utf-8?B?UERUUDE3VXZQa3VSSTFxZ2VVR2NIZGR6bWNIMlgydEdZRDZCNGxrQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee9020bd-106e-41c3-c1bf-08df50e56068
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:30:20.7978
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v5QW0cpQ1LKHoD0UtC1umApLM4K2tRz/y+Nf35kSsv1JrQdQRJ789xlbVVg9T01KGstYX7s6QN/SDmDyZgbmZQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR03MB7595


On 12/1/2026 5:19 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: meson: g12a: CLK_GET_RATE_NOCACHE on prediv clocks does
>    not update children
> --
>
> commit 1cb730ae65d6d705f933c3659db77a276e9bbf91
> Author: Jian Hu <jian.hu@amlogic.com>
>
> clk: meson: g12a: Model the PLL pre-divider as a divider clock
>
> This commit replaces the embedded n pre-divider parameter on G12A/G12B/SM1
> PLL DCO clocks with standalone clk_regmap divider clocks wired as parents of
> each PLL DCO.
>
>> diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
>> index beed610e4a825..09eb842e0b1aa 100644
>> --- a/drivers/clk/meson/g12a.c
>> +++ b/drivers/clk/meson/g12a.c
> [ ... ]
>> @@ -609,6 +704,32 @@ static struct clk_regmap g12a_hifi_pll = {
>>        },
>>   };
>>
>> +static struct clk_regmap g12a_pcie_prediv = {
>> +     .data = &(struct clk_regmap_div_data){
>> +             .offset = HHI_PCIE_PLL_CNTL0,
>> +             .shift  = 10,
>> +             .width  = 5,
>> +             .table  = g12a_pll_prediv_div_table,
>> +             .flags  = CLK_DIVIDER_INVALID_ZERO,
>> +     },
>> +     .hw.init = &(struct clk_init_data){
>> +             .name = "pcie_prediv",
>> +             .ops = &clk_regmap_divider_ops,
>> +             .parent_data = &(const struct clk_parent_data) {
>> +                     .fw_name = "xtal",
>> +             },
>> +             .num_parents = 1,
>> +             /*
>> +              * The PCIe prediv register reads zero on power-on.
>> +              * CLK_DIVIDER_INVALID_ZERO makes the first rate return 0 Hz,
>> +              * which gets cached by CCF. The PCIe PLL enable callback
>> +              * later writes a valid non-zero divider value. Use
>> +              * CLK_GET_RATE_NOCACHE to avoid stale cached rate.
>> +              */
>> +             .flags  = CLK_GET_RATE_NOCACHE,
>> +     },
>> +};
> [ ... ]
>> @@ -674,10 +790,11 @@ static struct clk_regmap g12a_pcie_pll_dco = {
>>        .hw.init = &(struct clk_init_data){
>>                .name = "pcie_pll_dco",
>>                .ops = &meson_clk_pcie_pll_ops,
>> -             .parent_data = &(const struct clk_parent_data) {
>> -                     .fw_name = "xtal",
>> +             .parent_hws = (const struct clk_hw *[]) {
>> +                     &g12a_pcie_prediv.hw
>>                },
>>                .num_parents = 1,
>> +             .flags = CLK_SET_RATE_PARENT,
>>        },
>>   };
>>
>> @@ -729,6 +846,33 @@ static struct clk_fixed_factor g12a_pcie_pll = {
>>        },
>>   };
>>
>> +static struct clk_regmap g12a_hdmi_prediv = {
>> +     .data = &(struct clk_regmap_div_data){
>> +             .offset = HHI_HDMI_PLL_CNTL0,
>> +             .shift  = 10,
>> +             .width  = 5,
>> +             /*
>> +              * The pre-divider register reads zero until the display driver
>> +              * programs the HDMI PLL, so a zero divisor is not a fault here:
>> +              * treat it as a bypass instead of warning at registration.
>> +              */
>> +             .flags  = CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO,
>> +     },
>> +     .hw.init = &(struct clk_init_data){
>> +             .name = "hdmi_prediv",
>> +             .ops = &clk_regmap_divider_ro_ops,
>> +             .parent_data = &(const struct clk_parent_data) {
>> +                     .fw_name = "xtal",
>> +             },
>> +             .num_parents = 1,
>> +             /*
>> +              * Display directly handle hdmi pll registers ATM, we need
>> +              * NOCACHE to keep our view of the clock as accurate as possible
>> +              */
>> +             .flags = CLK_GET_RATE_NOCACHE,
>> +     },
>> +};
> [Severity: Medium]
> Does setting CLK_GET_RATE_NOCACHE on g12a_pcie_prediv and g12a_hdmi_prediv
> actually refresh their rates when clk_get_rate() is called on descendant
> clocks such as CLKID_PCIE_PLL or CLKID_HDMI_PLL?
>
> In clk_core_get_rate_recalc(), CCF only invokes __clk_recalc_rates() if
> CLK_GET_RATE_NOCACHE is set on the queried clock itself, and
> __clk_recalc_rates() walks downward using core->parent->rate from the parent's
> cache without walking upward to recalculate ancestors:
>
> drivers/clk/clk.c:clk_core_get_rate_recalc() {
>          if (core && (core->flags & CLK_GET_RATE_NOCACHE))
>                  __clk_recalc_rates(core, false, 0);
>
>          return clk_core_get_rate_nolock(core);
> }
>
> For PCIe, HHI_PCIE_PLL_CNTL0 reads 0 at boot, so g12a_pcie_prediv and its
> descendants register with a cached rate of 0 Hz.  Because meson_clk_pcie_pll_ops
> has no .set_rate callback and only writes g12a_pcie_pll_init_regs in .enable
> (meson_clk_pcie_pll_enable()), and none of g12a_pcie_pll_dco..g12a_pcie_pll
> carry CLK_GET_RATE_NOCACHE, CLKID_PCIE_PLL remains cached at 0 Hz even after
> clk_prepare_enable().  At this commit (prior to commit "clk: meson: pll:
> Remove the dedicated n parameter" adding parent rate negotiation to
> meson_clk_pll_determine_rate()), clk_set_rate(CLKID_PCIE_PLL, 100000000) from
> assigned-clock-rates on usb3_pcie_phy also fails with -EINVAL because
> req->best_parent_rate is 0.
>
> Similarly, for HDMI, calling clk_get_rate() on g12a_hdmi_pll_dco or
> g12a_hdmi_pll after the display driver directly updates HHI_HDMI_PLL_CNTL0
> recalculates from g12a_hdmi_prediv's cached rate rather than re-reading the
> pre-divider register.


The scenario you described indeed does not require 'CLK_GET_RATE_NOCACHE'.

Only debugfs reads this prediv clock, and it walks clocks top-down.

Without the `CLK_GET_RATE_NOCACHE` flag, the hdmi_prediv clock cached rate

will become stale when registers are written directly by DRM.

This leads to incorrect rate values when cat 
/sys/kernel/debug/clk/clk_summary.


The same applies to the g12a_pcie_prediv.

> --
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com?part=8

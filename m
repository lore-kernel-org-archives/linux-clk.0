Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796643160;
	b=SFbxDQLDuKKPxVFqxAYUsa899R14DZiWy0s3AjbFMpYFJv9vnCKTptMFg3qF+fvyoOJv
	 zObyoHiUY/hMRQQqXd2v9KqOg5xern4c9ixpflAPZC6OQvpkO4+CPCcwojL04jhaXWlFP
	 2uWzJz217gAOjeO/QwG1OpwtS0B165eFFM8QlD5FzIld/aTTlEuOzLxxJ7WhzYyetBbqk
	 UXjg+tUG+RaFT0ejO5UZ3+Ez7uB0gDhFZ+beAnd0DoD67Ftxl93emEaDCpQxLCHrafLj4
	 XdXKsYucv/k5dGA5wdblazaU+YIlLXJy/ICeDAyWfcPgSnXkhug3f6FVWTAkTmC0Gqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643160;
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
	bh=O7mQDfdwQH7B0Fo6SqmCvvAiRNeUwfsJhYlTsE5Suc4=;
	b=VamipYdKXDj9A2USKugpC7DxdHX968P2xWZQjql96a2Kl8CTbNQ39J1dhkECHEQ/8zRu
	 f0DWGrwZjOyPYTue6IMw6xhSLG3xAXqsh9xh1j0GVIreVqq/euVOPhC+xlWqdZDgsQ/8F
	 oWSiXTHLfFZGQRKsoE+0LTDq12PcfsYo2VCORcubpdu56M2OMffVXI1TBdKmi+YaCcZTW
	 HDWY88hPN+QeKZo9fCWQeSAQ/0Djpq3uYh9ltTiXXQFYGwIWakuwHHKgi03M4bG/NbiB4
	 rm28JYBpmBPavI6T7Ys8U5t81+y2traOwuMFndPeIEcTwv3YSMwWoAgvBBUzLhxZQ6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b="VH/4gt7H";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.75
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023075.outbound.protection.outlook.com [52.101.127.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0F6606A31D;
	Mon,  7 Dec 2026 11:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D0F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=VH/4gt7H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aPNGMZN3je/GwZbSKbbOTS/sNDR97Jg0Befd714xcsjVJGXgh2smUcxnLuUE1geaBBXg5En4xYniyMwfD5JGPoUSn1v9L/vUC4B5Be03bcIw5BpjZTC6VOgbiCOmfHLPmKa3F3klZsoC+Qxidr/8ZrAn2mYPXsAXOzIMjpSr/6Esq0ZmnI2j1tp3y72abZbrOvoKIN6ILiqBVw8vQLg9E/B3QWDl+y9Q5kAjcKHNACmsI9Mbkb3sf2JYjcRIsEI3FB9Yb1rSxRmr2xCkv5Rvf9EI2XTWbzzcCI+F5F162oHg287Hld3CnNOEVWLQmXitOgsBDX0GbMTUMnQSW3eNdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O7mQDfdwQH7B0Fo6SqmCvvAiRNeUwfsJhYlTsE5Suc4=;
 b=WWLqZVvqR1Cd87jHWXi9zb6GcsC7F8/ADKDHHMYggNMi8FFhzQWhSUPV9jXV685Lq4BxYyXsf0vc71+gKinx/UzKPS6bdXgQ2fDIl9CMXj4ekOwsZxOhRhyR8z8P5WpCrOmZPqaUffWJdLlWcLbC+LKlNjCSeE0s5Rk1utdBjtwGu0+1Qj2QUrcXFG2p0YgOKnCwvM0O59gmEtTE5GGRG2BhyyVoFn9GjDPxauUG89q5r2iikEQyR6LGttvqlmZu/Xc9fO+Zhvtycl3Zep6v0cyo21IoG5WdkYRYf8LLTIeJr8RJ+9G75PdfymN529vevrSyU1WNzdchZlHcpbhfIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O7mQDfdwQH7B0Fo6SqmCvvAiRNeUwfsJhYlTsE5Suc4=;
 b=VH/4gt7HJqc5yJbLr9MM0PXA4R1PXF5kmfmKV4PTaISdBPfLLO56vuYl1u2v/YBlA93Xiw5t7ZD3DN4aWjpGSBhF9VWXDsdH5epkitVE2O9a9qGTZQ6MxzXOxgCBN/oDZUxct3yF0Kr0LPKxtYOaEHzCctyLcgdKdIklTUWNay/xNjQeuk4zdyD69dQIRfW63GQ/SnwX/5aEO0F3DaJGwm/XOFwxu92UrEMtDLx45/rLZTnNCbjFJpcidNDo3efgXfSdcTDVAlT9PZv3RbyWNptkh14rcez8tC89aWlILS0b9m/Q/uY8+M439fXelkMFQQi2584QUNOUpgYC+hiBKw==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SEYPR03MB6796.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 11:32:33 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Mon, 7 Dec 2026
 11:32:32 +0000
Message-ID: <a119d542-11a7-485f-90f6-d23d2ee73380@amlogic.com>
Date: Mon, 7 Dec 2026 19:32:29 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v3 01/13] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
To: Jerome Brunet <jbrunet@baylibre.com>, sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
 <sashiko-outbox-242919@kernel.org>
 <179631205956.3767986.11907283935334249760.b4-reply@b4>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <179631205956.3767986.11907283935334249760.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SL2P216CA0126.KORP216.PROD.OUTLOOK.COM (2603:1096:101::23)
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SEYPR03MB6796:EE_
X-MS-PublicTrafficType: Email
client-request-id: ea109ba4-dd18-40ce-a1e5-ee7c75904bc9
request-id: 335f66b6-482f-40b7-dea6-08df5455c8ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261009221227099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	6J5gKj9YEHaz0/ePO1N6/ydcWecWIi3F6Z3dSr7sGnBT9PdHQCaDSVR5vy43gyJa87iWVjz9KY4wdBSMJrc9atucuyoaO+JJAFnQO6M4N2qRdFCLNewhGnFr/Ju7DXR6foRxakc7T7QTmtHuJV2y4Agw3IvYtuYySBF1WA06uLVadv97Md9KdXsaS3vczpvftyFM6/xvC6hCDCmgPJDyosqNkJN0UiGuPzsnT5Yo8ONzzmHgbLnHpeeEkmUwoMIdBggKWaKpTQNTIC1Bfhab0DXsWR+1whlZvYkgNwsvjbmn3322LPgudfHsCNW90H+Z5V3BXyNt/1KBbhBGmcTX1yF7XO1HhOJTjZXy90LaJ0xp6GvalXocaTDXNprYI4vZwAoCReVqKOmRyZV+1Z62xMJo7zOZMM9gY6x88uls7CA3CwNoTJ0IPwC6byH8JR6PPX1NDJrKviUNRKU1FnnRhnLmEgYSoBEBTp8ejYPS+GAWZBy8z3eWTmPSIasErtVenR+IdXpgRKA53sYJhMalfmDX64AeTAnO7yXap8E1Wu0ORaxgv2rzfa1pWFW+jLYj+CUtBz4cgmfbFidcw3yzTx4LXPbxgSBhzSwq6I92//QhJd3TJNU2eMthkKhBB1ezTP5T9t45viuoHsWMXTSJJBwu8AvNSgBqTsx3zzK3xjA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261009221227099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S3RtdVh1OUcvSkVGN0xLWHhIMUJZZnUreFV3MkNFL1hHelZpSklOdWdVOE9r?=
 =?utf-8?B?bnNhR2dXeTYydUNaZzRLaGdnR3BQOUlPQXFUVzNQOFp1UWxPT0ppZVYwajlE?=
 =?utf-8?B?SCtlYStvMXUyMnFxU3Z0RnU3dXJYd1lZSWgxVnpnbTZkMXVnQjJ0alY5RTQr?=
 =?utf-8?B?eGF2VzhpRGVmemhycmNKTDEzeFMxbTlwQndtOVFBdEJlNjRpR2tFeTNiUGJy?=
 =?utf-8?B?TEZZSHg0cHMwNXJ4ZWs0YlN2QzB1U3M3Z3pNUnR4NVN0VkVHT2l0MVNqbHp5?=
 =?utf-8?B?TFZtSGVYVWVGcnZLYlpzSk1wbU5KUS9Za3RCUTFHdWpsaGVjVkpFMmlrbjBI?=
 =?utf-8?B?Q3hBVlNQbHRKOWlYTmZpOXAzZUxqc0tzVVJaLzhxUVkxYUYxR1ZqNFJncmhU?=
 =?utf-8?B?QXlYNWxZbWtVVHhKT245N3BaeGZEREoyWUFCTjRET29teFRkSnNaMTlaOExT?=
 =?utf-8?B?NTRBOC8xRndkZHZVK1U2RVpKbVNuU0RIdURGOG5TZWE4dDJsSzZCNDFqSzlI?=
 =?utf-8?B?TlVWemo2MnYrWlRucnkrRHlrQWMya0pqUGVONTZCbStxbk82cXRuQldMZVhB?=
 =?utf-8?B?UlZieWpndkxQSVRGZGtZMEthYnFrTDZDUGYxU1M0Y1NGdHN0UUlWVW5PTnhF?=
 =?utf-8?B?czlrUndQUUM1d2treFRlNlRqTWV4c3ZOWHRqMFlxMFRKOU5GWUhtRURwQ1dY?=
 =?utf-8?B?cUQ5aWZkS1lHL3F2Y01hVFpjQWZEREJYclh5eUhMZFBlYWNmQ2k4SEVGZWdO?=
 =?utf-8?B?VFpUSmpXcE95TExmOHI2bDBxUVZIeHRoWGxjdW04eFROS0xtdVkxTXp6bUN2?=
 =?utf-8?B?ZmR2SjlHVkFOelczNGhWaWI2bE5qYjdBSm1lb3FLSlJVaTJ0cWxtUTVYcncr?=
 =?utf-8?B?WktRM0hPUkZhWFZkSVF6NDAvVjlpNUlVMVhuaDFTZEVqUEVDT0xXd3hjNG1w?=
 =?utf-8?B?ZFpYK3Z1K3pjOHNHSUx2VjJjZjhkN1RIUVZqVUF4dFRtMnF0TnlkcmZBM21w?=
 =?utf-8?B?MGdWUFR1OUJtSUkvenlJTzgyM0FiVkFsZDl6VXV1M3BxL05vOFk1cThIbERU?=
 =?utf-8?B?SExmdkNQRjNpcWlXMDFmTVVLTHdlV3daeDUyMkdyY1BHUmQ0SmY4YmZNaUhN?=
 =?utf-8?B?cC84THpPNCt5TXdya0VuUVR0aEtZd0VnVC9TUW12UnlFZDl2TWlINWx3TUkx?=
 =?utf-8?B?MlZDUDZHdHpZMVdYeksxVmU2algxYW9WdkNZc1JoT3NxZlp3aVRkWEhMWWdD?=
 =?utf-8?B?a2dKbHQvTGRBOWlXVDZlVWE0UzVTQjFTbjJkZnlZYmViZmdZTUh2UlJLMzdn?=
 =?utf-8?B?V0g1ZXZXNStGSWdlUkZ2UktkMFZTemo5c2Z1TXJDN2t4Zmhxc2JXT1ZHcnRh?=
 =?utf-8?B?c0hnbW1BcmdjNGVKbFVrRVFEM3ZoZStOeXYyNTJBR3NZVm5lSkVyZ3p1ZXkw?=
 =?utf-8?B?dkdjUWhnbzZiazdZVmhaV2wrNTVNQ2ExNXVoSW41T2Qrc3lYOFd0cWFnd05Z?=
 =?utf-8?B?d1Z2cndnOGhFM29tV2RqUmhGQmZVYnpIcy9hQXNkQ200RkMxbFBZN3FoWDhS?=
 =?utf-8?B?ZDgwRUUrM1RtTS9OVjRSSFFnSUViQnNpTC9JLzZHSkF3NnEzNUhqelQwQ2pR?=
 =?utf-8?B?T25KNGRHQ0FDYUNzc3hSbE5vV3dJV0VIWUNPTEgrMlBGOWxtZ2M0dVJ6UDAr?=
 =?utf-8?B?eFpybGh2TE9aUXdyWm05U2dGaEZ2RFRwVVpsQmhMK2VkRG9qaDdYOU9Ec0NK?=
 =?utf-8?B?b3JtYXZ4TkRPQU1NM05pUkp4cUhNTVZWMitqVHZPdzRtT0lvWEVWNDZCVEhW?=
 =?utf-8?B?SWJ5YlFOeHgyN3o1VXhBL1lvYTlkTGw3bytWUFNVcWQyT21hOTFPam1LRGRV?=
 =?utf-8?B?T2JDTzJUZmxEYUR3S2JBZUhUNktXcklrMjhKdk85UHlWVWpseTRuNUpvb0VX?=
 =?utf-8?B?VEhzOFFIZjY5dkkzQnhZZFZnRk9sb0lqMDdiVUdLUS8xdCtYQ3V3NU5jRmlr?=
 =?utf-8?B?R2w5dkFEOFpPNVIvMlRJYmYzaWFpaGlkVlVWVWlZNmMxUlBHL2dhbUlkNXM5?=
 =?utf-8?B?Q002Z25LUWFKS1Z3Q0ZLTkl4Mm9DbWpEa05qc3M4ZTRXSjBNc3NiRlNFTDdW?=
 =?utf-8?B?U0tnQ0RkaDVabFhTOFB2TkllUXhIYXJQNm1GbkxST0JVQVpraDNxODR5REts?=
 =?utf-8?B?cE9MQURpYmp0UGVWRlVXc2tWUlJlNDVCT1IzM2RTcnJxa2Q1RVg3U1lLTXho?=
 =?utf-8?B?YThxMW9MN0duS2FEWk8zNEQ5SjI3M20xUFg0cTY2TFF6dDBIb3RPQUlscStQ?=
 =?utf-8?B?UWRIS0dHcW1wdjBnSzl2cG1PQ0xTZ0xBRy9ZSlVvZGVuVFFTUUw4Zz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 335f66b6-482f-40b7-dea6-08df5455c8ad
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:32:32.8121
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lx11EV122a0mMkp6DlqL6wFLjIeaOG1tHnlvyefFvGVirkE6+fAxMGeXSKLIKbn2UBzOZjv4IJYCcO1J640ZRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB6796


On 12/3/2026 11:34 PM, Jerome Brunet wrote:
> [ EXTERNAL EMAIL ]
>
> On 2026-12-01 09:10:14+00:00, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] clk: divider: divider_ro_determine_rate() ignores
>>    CLK_DIVIDER_ALLOW_ZERO
>> --
>>
>> commit 4e759b85217f16d179883cd2a607d512a8a7c0a5
>> Author: Jian Hu <jian.hu@amlogic.com>
>>
>> clk: divider: Add CLK_DIVIDER_INVALID_ZERO flag
>>
>> This commit adds the CLK_DIVIDER_INVALID_ZERO flag so divider_recalc_rate()
>> returns 0 instead of parent_rate when the decoded divisor is zero, and
>> makes divider_ro_determine_rate() return -EINVAL on a zero divisor.
>>
>>> diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
>>> index f68216c65d3df..74ae203e5ff8a 100644
>>> --- a/drivers/clk/clk-divider.c
>>> +++ b/drivers/clk/clk-divider.c
>>> @@ -143,6 +143,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
>>>
>>>      div = _get_div(table, val, flags, width);
>>>      if (!div) {
>>> +           if (flags & CLK_DIVIDER_INVALID_ZERO)
>>> +                   return 0;
>>> +
>>>              WARN(!(flags & CLK_DIVIDER_ALLOW_ZERO),
>>>                      "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
>>>                      clk_hw_get_name(hw));
>>> @@ -380,6 +383,8 @@ int divider_ro_determine_rate(struct clk_hw *hw, struct clk_rate_request *req,
>>>      int div;
>>>
>>>      div = _get_div(table, val, flags, width);
>>> +   if (!div)
>>> +           return -EINVAL;
>> [Severity: Medium]
>> Does returning -EINVAL here unconditionally break read-only dividers where
>> a zero divisor is a valid divide-by-one bypass (such as those using
>> CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO, like DEFINE_SG2044_DIV_RO
>> in drivers/clk/sophgo/clk-sg2044.c)?
> Looks like a pre-existing issue (that needs fixing).
>
> It would have either ask the parent to round to zero is CLK_SET_PARENT_RATE is set
> or divided by zero. Probably need to check for ALLOW_ZERO is _get_div()


Thanks, you are right on both counts: this is a pre-existing issue, and the
ALLOW_ZERO case belongs in _get_div().

I split the change in two patches.

1) Fix for the pre-existing problem, independent of the new flag:

    - _get_div() reports a zero divisor as a divisor of one when
      CLK_DIVIDER_ALLOW_ZERO is set, so every caller gets the bypass
      semantics from a single place.

    - divider_ro_determine_rate() warns and uses a divisor of one when the
      decoded divisor is zero without CLK_DIVIDER_ALLOW_ZERO, instead of
      asking the parent to round a rate of zero (with CLK_SET_RATE_PARENT)
      or dividing by zero.

    - divider_recalc_rate() keeps returning the parent rate and warning.
      Since CLK_DIVIDER_ALLOW_ZERO is now handled in _get_div(), the
      condition of that WARN is always true, so it has been simplified to
      WARN(1, ...).

2) The new CLK_DIVIDER_INVALID_ZERO flag, where a zero divisor means no
    usable output: recalc_rate() returns 0 and divider_ro_determine_rate()
    returns -EINVAL. That case is handled before the warning above, so an
    expected "no output" state does not produce a WARN.

With this, the SG2044 dividers (CLK_DIVIDER_ONE_BASED |
CLK_DIVIDER_ALLOW_ZERO) keep working: their zero divisor is reported as a
bypass, not as an error, and no path divides by zero anymore.

I will send v4 with the two patches split this way. Please help to 
review them.


the pre-existing issue fixing patch:

+++ b/drivers/clk/clk-divider.c
@@ -94,17 +94,26 @@ static unsigned int _get_table_div(const struct 
clk_div_table *table,
  static unsigned int _get_div(const struct clk_div_table *table,
                              unsigned int val, unsigned long flags, u8 
width)
  {
+       unsigned int div;
+
         if (flags & CLK_DIVIDER_ONE_BASED)
-               return val;
-       if (flags & CLK_DIVIDER_POWER_OF_TWO)
-               return 1 << val;
-       if (flags & CLK_DIVIDER_MAX_AT_ZERO)
-               return val ? val : clk_div_mask(width) + 1;
-       if (flags & CLK_DIVIDER_EVEN_INTEGERS)
-               return 2 * (val + 1);
-       if (table)
-               return _get_table_div(table, val);
-       return val + 1;
+               div = val;
+       else if (flags & CLK_DIVIDER_POWER_OF_TWO)
+               div = 1 << val;
+       else if (flags & CLK_DIVIDER_MAX_AT_ZERO)
+               div = val ? val : clk_div_mask(width) + 1;
+       else if (flags & CLK_DIVIDER_EVEN_INTEGERS)
+               div = 2 * (val + 1);
+       else if (table)
+               div = _get_table_div(table, val);
+       else
+               div = val + 1;
+
+       /* A zero divisor is a bypass for the clocks which allow it */
+       if (!div && (flags & CLK_DIVIDER_ALLOW_ZERO))
+               div = 1;
+
+       return div;
  }

  static unsigned int _get_table_val(const struct clk_div_table *table,
@@ -143,9 +152,8 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, 
unsigned long parent_rate,

         div = _get_div(table, val, flags, width);
         if (!div) {
-               WARN(!(flags & CLK_DIVIDER_ALLOW_ZERO),
-                       "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not 
set\n",
-                       clk_hw_get_name(hw));
+               WARN(1, "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not 
set\n",
+                     clk_hw_get_name(hw));
                 return parent_rate;
         }

@@ -380,6 +388,11 @@ int divider_ro_determine_rate(struct clk_hw *hw, 
struct clk_rate_request *req,
         int div;

         div = _get_div(table, val, flags, width);
+       if (!div) {
+               WARN(1, "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not 
set\n",
+                     clk_hw_get_name(hw));
+               div = 1;
+       }


the new CLK_DIVIDER_INVALID_ZERO flag patch:

--- a/drivers/clk/clk-divider.c
+++ b/drivers/clk/clk-divider.c
@@ -152,6 +152,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, 
unsigned long parent_rate,

         div = _get_div(table, val, flags, width);
         if (!div) {
+               if (flags & CLK_DIVIDER_INVALID_ZERO)
+                       return 0;
+
                 WARN(1, "%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO 
not set\n",
                      clk_hw_get_name(hw));
                 return parent_rate;
@@ -389,6 +392,9 @@ int divider_ro_determine_rate(struct clk_hw *hw, 
struct clk_rate_request *req,

         div = _get_div(table, val, flags, width);
         if (!div) {
+               if (flags & CLK_DIVIDER_INVALID_ZERO)
+                       return -EINVAL;
+

> --
> Jerome

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796700895;
	b=4Ga9czPHUik2rzIIMon3kuEGDVDaByH73/3z2hjjN2yxpEQ3UOUHpKVETc1g656ezqBC
	 ztOeJbkf9//hlyVZwoYfDY91yIWVfFK00ZXZCcm/6J0vgDarKBNCQOqpJD0L38Sj5M0vZ
	 /ghuDgcR/o0R3t1mZXvB68GhGITVWBnQC8nXqNfkClnVMLmJYBCSqVh1CiFvCcc6VdI90
	 sZUnI3KI2atH/7tH0FZUuuiaYVpAL0j6d/vSJqyGSgoL/0yHeeqpz+CSnTbH6lGV+DCj4
	 xAEh4BTQ8pPJ1sdxPHpdvayjCHHXLbyKKnnqUgULYS/kIRRiBKO6er0ar1talQzioMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700895;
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
	bh=AOE6qtUg0j20u69QvDHCcG7wFGz+yU0wzwAcxNxwvb8=;
	b=lcW06A6w/xR0Zw4rjZXev6b/G1/4m58vPHASUBNkQyTcIzaCr4UXn5xdHrYmGCN43lYC
	 XMCbVKO6+ERONscQHkUgfST9eLmZ6s+aAauB5J+tNEJhozPV+1gaXo0SHOzDh5WD9Td2V
	 chg7r2NtTa1WpEdyAQcsZyN6aDUGrawK9gnWOZ9kjQ3N7etgcH0VlJVYIFP9mAS6pmLOz
	 XkIdsiMeDGMFdQEK9MUFExbuXd74Yo62q5lPcCtRAcNJhQMEyg90HFhDVj32aWRi1j9Zz
	 cshkgYWboBbUueO41dVak7AxAObNDm9yTSH7mcJ2Hhyg5aCCV0b5kKoDaINjTNfGjNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	dkim=pass header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=ZexN1bDA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.78
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022078.outbound.protection.outlook.com [40.107.75.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CCE1606A32D;
	Tue,  8 Dec 2026 03:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CCE1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=ZexN1bDA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IK//aZceNvzuW22NgYRXrVJA5C6EHv4lM0hePkJkNhNGnHyvt4hMWRoN8DsS2TAwpGNb9JwIncffZjf3GL1755/NFIeIwIOyHUTo9MFRMHI33W9PAXhWzdxM75yc6i5p+NtrxhBXEX71rBo4vB6cAS7IeL+t1tuS8tLW7KtUvqBpq6/BXa994JIas4k1xtN5wBsaSR0lWw97kWDrbO2JwJ31H28eOhl6iMifu6HUQTxHf1JWpDFiVlCkpftE8nEc3c5SgpambWEcWW63S23cxZiPuGO+14Yc9m1UHxps4CaM67zVrnJ1Q2fHZ6yyvZrE3jALsmR+BntjhYV8HOHLDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AOE6qtUg0j20u69QvDHCcG7wFGz+yU0wzwAcxNxwvb8=;
 b=f3KAPX6nnyX9dPAi21tnSlk7TF9tWgewwctlw8m9eldcl2rjoRkFY2/vz6VQ56bY2KuoWvWS8F8YKFYdF9yoyxkiYYwExm411iYNp/LHr7TWxJNrVyM0zCUtw4gPaopGVGMONiOptaMyxUsNTQnnlEU2nmjHk7j+8/pAxBUJwP5fbC54Pc4wk+/vti3PykEM/+R9qseepkriWaMK+nc/LkQ4ld3TkRCCBLWnQw+kR9Ix4gHL68prvMKnRYk/Sh58tRpJa1RR3w9go0eekfrMWQko7Np7XCtUyDTuJbvR172rEw556C3nZNGbP2meHnuN3HsAZSaQw7FvgOjPi5TNqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AOE6qtUg0j20u69QvDHCcG7wFGz+yU0wzwAcxNxwvb8=;
 b=ZexN1bDAb5AA5HUyFkiB2RqtYnJkY4bUXIUQnzNwM0x8aly62wCJNEG8D+9QAJTc3Ob6fDuNUCP0FHtaePH4lu+5/cri4SHyXc3vl9EZrlmuWzZQBNQg7jXgIfc5RBdCFDZ+YsPlhVtQsYf6l630wK94FDNah9NBO/+lV686VrvkXTcKtuSecU3Qn7pWn/BijD0dAQxwaIZUYSmeAYmdJDd5aicUNf7y6z0Qoev404j+WzrfzvV6igpLACYacu3pwMoFm65hLf3ite82fSF6KcYgK11EDwWohw3sU3EXBU8N4s62b/jhGZUx2odBn3bbRKB4j2gqOijf8lDVy9xACQ==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by TYZPR03MB7156.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 03:34:51 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Tue, 8 Dec 2026
 03:34:51 +0000
Message-ID: <0ff39ea2-bf5d-41ca-a2e9-709c25677695@amlogic.com>
Date: Tue, 8 Dec 2026 11:34:48 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v3 07/13] clk: meson: gxbb: Model the PLL
 pre-divider as a divider clock
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: sashiko-reviews@lists.linux.dev, linux-clk@vger.kernel.org,
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
 <sashiko-outbox-242942@kernel.org>
 <77c5295f-f5f9-4b43-b4ab-265300d0897a@amlogic.com>
 <179631060852.3767986.14591587256472203348.b4-reply@b4>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <179631060852.3767986.14591587256472203348.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SG2P153CA0036.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::23)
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
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|TYZPR03MB7156:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8b566978-2438-46bd-b267-e4a0ffc3fa09
request-id: 0946c6c6-feb8-41d2-b51f-08df54dc37b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|56012099006|261028144727099003|10067099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	xB2XjtKiGUALdcq5uqj1Mo3NeBhKJIP02IeM1CRLOVZT246lj3dTJaEiftqE3mzVn5dWirBX25pLG9t/kLGvAIvw1iiKTw1FJodgKK/ein0UAO6vtoYMGdH1Defj0/5e+8j0uLKTLkmuEUnWNqSd7hQ1kCbQidMT8nAATAjX8vWigb6374EuW+BgYADF6QBwY+YwxIs41PgkZmJbHTHPllq+CfFaKOldcWYl02jPHmTO8ieivX+jN7yWHhlm/X+3LIcu0UmpAwaBSFLp4Y4KCXCJrrufIhxGeWonE9U29BGXL+GDEABYUatAAkLrmz1tMW5Pl6kWvRtAw3690HKFsas97YG0uFxidCbTo5vVkcFetkRgqkrpa9DVdWnwtK29B+vJENEcVXx1qMzo+QFb1b8wEvFMmgziG7VDY8/6vG2sgSOMyF/nC4mZroc3G0vp+jasB1dDLoyT+20vCSOIrvi2M/A+0KVUlDYKkyoVgR7Io29P2GaJQGe5iZpJ4pbf3w40QDzjUADfcpma28UDe10HoCGA7aDeIgXoMfm09YIBAenRGYVnYzsppQI40Tq0xQHIz8wJ9wMY/RJza+B1c6ZDPCZHHxn8bTQ3hofDjOHWAqJDCLhL6AjUoibeZd0PrKKAXnrvjg4jhjGT4QzvrV3efkHVaGqRZO55uaFVXUM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aWtTSWJQM3d1WlNDYlQ1Z2QwU1I2aXpyZGFnUHNFVTJJS0gwZW1GeExNN0J4?=
 =?utf-8?B?SXc0YnhpaDJ5VVhQWGYxMUhwTW0wYUpiek03N3FCblJid3Fkd3d2Q1lRRDhB?=
 =?utf-8?B?S1lMTVcrWit4S1dQN3F0STRlY1pOU0NiSDdvUzdmTFM5TUFEY1JkZDdhOGtT?=
 =?utf-8?B?YWdxK096NVZHZmprNVRTOUFFNWZPNkxsNm1xeTZIb2JnZ0dKc2hKYkxzNlI5?=
 =?utf-8?B?bFZYTUxFeEJVZXVpKzU3YW50Rm5OYWFXTklBZ2djckp5VkNiaVl1cmN4Ymgv?=
 =?utf-8?B?OFNESVhJYUtKc3Z1OXNUTzVTcnV3VzFNNVJGem9SNFhQN1o3TlFLT3AzYU5S?=
 =?utf-8?B?c05yTkd1SEp2MWZTNnhOVzJ5blhGK3VrSWRrWTVLckhYQTdXelM2WkladVdz?=
 =?utf-8?B?ZllrK0greHJXTGIya1lRQUJicFdGWENtZkxrdm91djhuL0o5aXl0TjVlSEE3?=
 =?utf-8?B?V3VhT3JSbFIwMzROelpia3Z4ZjMrSHQwQlkrRjdXdGJPNnVtdjhXQ3ZtbXpq?=
 =?utf-8?B?cGsxd2g4eTZ4Z1lZNWJvYTJkSkNjSlRTR1I5MWZnVTRxeUppTkdldC9QVFJP?=
 =?utf-8?B?QkJhTUlPY1Y5bXJvbHVsT2lvTFRlM0RjTEl5SlAwTURsem1lM1hYaFA2U3lH?=
 =?utf-8?B?TzIzaGFmejU0NnVvcFJWcXZpb0JNY3JMSitIbktSUEdUenpCb2tUbFIvSitV?=
 =?utf-8?B?Y094SFZzYzhnTXBRd0NQY3BEMWV4ZFpMbytHdGRzZHF5YXhxVmJYNGNnSWt4?=
 =?utf-8?B?c2xoQ21kYXY3ZUR5ZUpEeE9xYWI5aUNZZ1RaK1RNOTkrMmdnSERRMjFhWVNG?=
 =?utf-8?B?cmFYUGsrOWNScFdKUUthVGdmeFUxU09mdDljNXk2ZWhVR3cwUEkzcGJ0S3Zk?=
 =?utf-8?B?OE5kWjREVnc3RnBGTVhldVFmOUorZGZuMFBjODJrOWNVNDROd2JQdnFtVXFu?=
 =?utf-8?B?QjhuejBiTDRrNmt4REoydWw2OXBhZVYvVUE0c3o4ZWl0L3ZNcGZyNTJndE1D?=
 =?utf-8?B?UkJyREh2aGtzbnl2VS85bmVBdk9abVc2QjlibllMOUI3NVpGYjJEdit2blA4?=
 =?utf-8?B?dEc5dlRsRzRnUk5TNXZWc3EwbVZWSXNCSXNmdmpuUUk5WGhlTjhGTFNNc0VO?=
 =?utf-8?B?Sm90bkRMUUs2ZXZwUzhoQUhhZ2dYQmdOTHVCem9UcWZMTFhvS0t2ZnZnaFJI?=
 =?utf-8?B?Yldqd2lZdGZiNUx4WmQwQldFaHJFR000K0x1TnhzRkFkSjVGY2M0Z1h5QW5r?=
 =?utf-8?B?TlRHbFdaT3NZMjFpWHJpTlV2N3A1aE05QUhMdnYyRlFqVHlqcVFjWkhUdHo0?=
 =?utf-8?B?UDA4elU0UVhoWG8raFhEVlRaVTlRb01NN2NaQ2gvcys2MVAyczNGR2lxQ1Zw?=
 =?utf-8?B?djU5VUQrdzBXam9TUUJxUmdZR0JsUjAyb3dJZmZFRXUra2swQlVXM0hsdWhW?=
 =?utf-8?B?ZEEzZ3NPbVJPWTNnT1ZlUGd5YkhERDhzalQ2SWtlcTY2czJiMDZKTEFBRFFt?=
 =?utf-8?B?MFNPUkU1UGZLLzFiWUUwRi9uNjhxdjJFd1N3L0RrbDVUNVZjQ3pROTdnVTVM?=
 =?utf-8?B?YnhZZ0lSUWVXcnVvOUhQWEtIMTJMdFN4ekNOTkVzVWVZUXBLMXp4Z29VWkNr?=
 =?utf-8?B?YkUrWEgyWCt1QWpWalkvTFRuQ2JsNUJJS1hydEo4WldLTlZONlJwcXFCZGdG?=
 =?utf-8?B?U2J4eHFxRnZOUENNS2ROaWtQaXlTbUQwSlNHenhqMkRVL2hlbFVseVVtNkNE?=
 =?utf-8?B?b3FyUTBzR2dZdWEwaG41c3pmSzFpTk40RmNRci9JTEl0am5JNGlPeWRpQXY0?=
 =?utf-8?B?aG5XdjRQb0J5WW8zNGRoSUFVcFRjb3NNUFdXaHB2UHRmanUzSVZqMFA0elQw?=
 =?utf-8?B?VVlEeEV0T2plK1lKQTZPTmpJNGVVSlhXZ1luRzdkalc5eEQvcXM0M1o5b0Y1?=
 =?utf-8?B?b0Y2Mm1LQ1NTM2ZSTDRjUGZLUjVrbURuNmJRaXdHVVE1WUNJU052RHFOYXRB?=
 =?utf-8?B?alZ1NkllbjhRa2xsQkRhME1obG9NVFlzaWlOc3d1a2tORnM4bmdnTmNCZDI0?=
 =?utf-8?B?dVRGYWNZT0xXd0FINTBFeUloWU1NZHZQRSt1ak5JYm9DUndEeHJoSldPZTJo?=
 =?utf-8?B?ZTdNQmIzcG9VLzBVSm9qYmRjT09iazRmNDdSeU9MZDJMNVowV2doa3c3N2cr?=
 =?utf-8?B?QmFQcnBtUVZGVUk2bGhnUGdTWUFNRml6U3Uxb1RNRy9DNGkwd0ZudU44a24w?=
 =?utf-8?B?SGl6RDJocFFRQ3FNbHRGV3o2Q1FUbTlMQlhmSUt2NU5oclROSnNsOVBoeXBP?=
 =?utf-8?B?d1M3N1JBYUE3VU9rZ2hhSUhRT2tWcVlUbXJ5L0IrK3cvV1ZrNXdUZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0946c6c6-feb8-41d2-b51f-08df54dc37b7
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 03:34:51.5320
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hKV9nuLnt7TZ26xNd6fRkSqPOK7tDIPXzjlym6kr3BBivJ6PpMgdVVA+QwMwcbSkrXDx65CUUgRCEFqnUU9Bag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR03MB7156


On 12/3/2026 11:10 PM, Jerome Brunet wrote:
> On 2026-12-02 17:19:31+08:00, Jian Hu wrote:
>> On 12/1/2026 5:16 PM, sashiko-bot@kernel.org wrote:
>>
>>> Thank you for your contribution! Sashiko AI review found 2 potential
>>> issues to consider:
>>> - [High] clk: meson: gxbb: accidental revert of gxbb_cts_encp_sel mux
>>>     shift to 20
>>> - [Medium] clk: meson: gxbb: missing zero-divisor flag on gxbb and gxl
>>>     hdmi_prediv
>>> --
>>>
>>> commit 3ea24038e4185d59261a086515637e35e0fcb1ea
>>> Author: Jian Hu <jian.hu@amlogic.com>
>>>
>>> clk: meson: gxbb: Model the PLL pre-divider as a divider clock
>>>
>>> This commit models the GXBB and GXL PLL pre-dividers as separate divider
>>> clocks parenting the DCOs and replaces the GP0 PLL parameter tables with
>>> multiplier ranges.
>>>
>>> [ ... ]
>>> [ ... ]
>>> [Severity: Medium]
>>> Should gxbb_hdmi_prediv and gxl_hdmi_prediv also set
>>> CLK_DIVIDER_INVALID_ZERO?
>>>
>>> Previously, meson_clk_pll_recalc_rate() returned 0 when the pre-divider n
>>> field read 0.  With only CLK_DIVIDER_ONE_BASED, if HHI_HDMI_PLL_CNTL[13:9]
>>> is 0 at boot before the display driver initializes the HDMI PLL,
>>> divider_recalc_rate() triggers a WARN() during clock registration and
>>> returns the parent rate instead of 0 Hz.
>> Unlike G12A, the HDMI PLL on GXL and GXBB is pre-initialized by firmware.
>> The divider register reads back as 1 rather than 0 at clock registration
>> time,
>> so we do not need `CLK_DIVIDER_INVALID_ZERO` and no WARN will be triggered.
>>
>>
>> I will add comment for hdmi_prediv in v3.
> I think it is safer to follow sashiko advice on this


Ok, I will add 'CLK_DIVIDER_ALLOW_ZERO' flag for GXBB/GXL hdmi_prediv 
clocks.

> --
> Jerome

--

Jian


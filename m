Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914895;
	b=EAz9Qqu1KG8mOG7nC0MB61iLzbMTlZ5XjKYt3MMSHJ5gvUQyltVqSYEMuTdx0OJHzZ6J
	 82N37fzZ8LDHdLFpVbgEFqw/mfUhQWlhyF1HHcum5756rL8DiqW37LlQDcJk66pmp0C2M
	 Pag0GtTKMh7mpf+o6ywea16HuOtyNzwZo4Pp0kSCePPDxhExhCP9ipcF16kDxCOBom6ca
	 MG1+SPT0AOXtnteE0Lbjg/sCwfVqwaUwRTlGdYw0ssudqYchTMWLtjzBO84GthvvODAA6
	 gnLQrTaTIFrHwUD5q01lMjuY9oTW38gVJd0BerqAgXmUBT0RPabxwxhXMhweGvLQ9fA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914895;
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
	bh=Ukm8AEklhtTC5OUyx48fs89IxqqsC9E2hERV11g9jWo=;
	b=SJe2IgZmNn9ieJPYHTZYdYjQrsZ24UV74wToxpEqpXLs4hwsyxZIG0hw3ZYnhFX/hTBo
	 MxACG0hSal9GJOaZ3JHQTCf5c2ewGL2GzWBH9RelLOP+n0QFk3xdkxbu1N4McTDgBJd5M
	 N3kcKsL9fXDOk6VQZmknOK4XrhbzekQFZrAI1SYLTwa+/BY9cixoP1t+yHOmENUSvmfER
	 JYr2rU/4DrNG5kVKUmH6OfU290nPQmvoJhv6QvXyfNK8uFLxos49LKLqkZ1UFgEeMoxvo
	 GGfS9AXYUlAdRlDZAJkg+XRMw8KpTjGawA5GmEwtegB50UxGziiZjncb5WFwJGbeIUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="OMm/nKma";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.31
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011031.outbound.protection.outlook.com [52.101.125.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DCF606A334;
	Thu, 10 Dec 2026 15:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1DCF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=OMm/nKma
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dYVl7oeYvN/4uvMFbql1V2U4HoIrOxP6A2UzN4sT/A3D8SQkv4SRZwMTtCyE+LGdk2ShdTV/mxhY7KP/KaQqok59H8UKUpO2/2NL2affPVIUmdDo3dltnRyH5sgoJwfyrh7Bf+sbl6kXze/MYyEYxxnraqqVEcYckktcxPVaSqGiaeuzY8YDO0BY43CljX4P2P6ufcGR+so9NuDbqV0Y7C/zKP6KmcNpZXgXm2UcQZm2g4B2sZJTWm2Bvb1Dku/uxHK63s8Qy+lNLZVH95FDeNAM8Y9a9UpUfAEwzuWDhrC1XgYd/ge/J3snqVJW+uWAE6BkeuH4iz7euUNgQWkALQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ukm8AEklhtTC5OUyx48fs89IxqqsC9E2hERV11g9jWo=;
 b=cYQ1zdAV4t+IR+9PZxBk7aZYz/9Y6wkiplJ03hfy8aXMOeoexiyrGqG6YXWtkGD9u7vn7tDy/F/jNLodL+i4wYe2tBO5fksODwDTwqQjYHbIka+fWka/mjqYFUs7LHemrlxyVPO3Ytf2OQ/whOAWvu7Fz2W6BN6IeW2UVQM5YzEO4ALY/0pU/tBA7Q23yQfu1u/7QwPMsjedrzUdCsediKKh00e2Y49G4pjwzdgJR3X6XnbSwZSqbwEkPvvS2TqCnfok1JDXzcLGwqd9MxCTIrn/K3BuxsfXNhU3bfnirixe9Gsjg+ks/p1LoLS2pkX7xNaScWA1I45kyOfmKnnWfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ukm8AEklhtTC5OUyx48fs89IxqqsC9E2hERV11g9jWo=;
 b=OMm/nKmaEFkwYDEA6A+SnVihHqm7AA8Dv0cRkEkt23JRYlAcmmi5plaaY30GlwoKk5zJFTTohWpyYn1aysY0kzRtUp2Zsqv+LTVfr1j5u3pBMohgSvVMu+bUDMm6iJSAj7yqwfiM4S+z8e0o7oGHI7oPcwMLRrHkEoDKDiiJyn4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11) by TY4PR01MB591329.jpnprd01.prod.outlook.com
 (2603:1096:403:72e::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 15:01:32 +0000
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4]) by TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 15:01:32 +0000
Message-ID: <c44bcf3a-ae42-4f78-87e0-ad9124d01c2a@renesas.com>
Date: Thu, 10 Dec 2026 15:01:18 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 6/7] pinctrl: renesas: rzg2l: Add RZ/G3L support for
 selecting I3C power source
To: Linus Walleij <linusw@kernel.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-i3c@lists.infradead.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com>
 <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
 <CAD++jLkKUitToh5x2aiWL=JHZVfdHDJ10XzDDw0bVKd=acER+w@mail.gmail.com>
Content-Language: en-US
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
In-Reply-To: <CAD++jLkKUitToh5x2aiWL=JHZVfdHDJ10XzDDw0bVKd=acER+w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4P191CA0027.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d9::10) To TYYPR01MB15118.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: TYYPR01MB15118:EE_|TY4PR01MB591329:EE_
X-MS-Office365-Filtering-Correlation-Id: b23b0096-9742-4e36-0aae-08df56ce79c2
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|366016|23010399003|10067099003|56012099006|261026121527099003|261009223027099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	L8bS7Tx3lPb9BHvmA3Bx2F5qZL8DIl2Ny8y948HBaUeXkxP3u7WGMesdm50zYxwBjH932IrzhOADueapErFRg2sikK+rOJN8o+lwCWKUsCPR/5gaOkpIlDqmyTN1JK5LYLT5jGq2IPNEsA/vb8a4o/sNO8xF75rjtE32C508D8OqtWxCTfnkmMPTyUASR0s/IS9UcH1y3lzzsd4d9LTuyB904kF/SR9THgj95teyfdJYxtR37UozO7QNG+Ji2Hjc896u29iE3fQUPAyvkdExrHlh2tertl0ZIwS5tan+ebxulrwCv3TIxV7L/pGu9shAvBmDeZB05SwIWsTCVqLX6J2eZWz6/A7kwTQUGtGciZDf/iU46XD7xwK55HZc0jZjCcL7ZIu6AAvX3sHXkVL2OeZ6KcOoerPpuUB9xi755uysxQC4DCL+jjgJ5KKTN36KYUWJAlmcVVqNeGUzfmmGa1SCA3yI4vLDRnrN0SmTdGc3MjswcgVlq37H/bWwRUazyA71Yyfst6TkBWS3u+KMiCYbnzoYHo3SMgw5dcu+FLDpRALPce94hTejX5z5v3oaA/GKFHeteSVQyF6Tejv1wjQ4GhvqgRMmw/pxXzbl0rE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB15118.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(10067099003)(56012099006)(261026121527099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YzNkSjZNTmtHS2gzWjVQdWcybWp1T3VKQnZSUWhnU2xFbjB1NENqNDYwa0Z1?=
 =?utf-8?B?RVB1alhYUVVYUzJHT2QwaXltYUFLVXRDRHNPRmE4anRxYWE4WVhJNUY2Q0Qr?=
 =?utf-8?B?dVlVQVdnd3A4RlE2NmZyUU5lY2FmQlZwSmVvVEdBb3Y1ZXBoTlRNUzR3bTdM?=
 =?utf-8?B?elo4K0swUDJDVDVldkx3Q3IxTTlvVkxBWUF4eDg1Qi9uYVNCVXlNTXRjMW1z?=
 =?utf-8?B?TGdzalI5cVFCaEk4MXJJZ3VZcUVQT0JXc3BnZXZ5VHk1STRsVjRtS2QrZzdY?=
 =?utf-8?B?WTF2WTdmVEtkK0JoOFN0M0dkQmtmNERTa1NtTFZwZ1hVdkprSjUrdnBUMU1n?=
 =?utf-8?B?SFJYK0NVbGJQSzRQNlAwTFZiM1ArdUs2QnhFTElNQVNsM3g2SjVMZnVEZzVq?=
 =?utf-8?B?alhZcXVMMnNLaGhLU1p1U2xCRy9pQXJkVThWcjhVR0U3Vmc5VDV3VjA0UjlN?=
 =?utf-8?B?SFdLTE1hOGF4TVV2b3lsbEpjYStJVGhEaU14cVlhbmhUMkdYUjAwWmtBeVAz?=
 =?utf-8?B?ejZMWW5nTmdCQUZ0V0RLUXBwV3ErTk9FSHBmS09pcGwwM0tyKzArSGprYUw3?=
 =?utf-8?B?NGE4Y3VNL0NDbzYwdEJCQ1cvQmdDeVVYcG5VamJFQW1QSHE5WHRIZ2lwaS9h?=
 =?utf-8?B?Q1NCVTBZNGw4WVlaL2NkRm1JaXA4RlFnVm1Vbjk1Yk5XUmN1aEJXOTZjdi9E?=
 =?utf-8?B?LzRteHBlbFBwL3pZMVpPWkZYa2UzQmhKZm9lQ3BodFM3ZXVXeCtDeWRrMlVN?=
 =?utf-8?B?bzZvaTFGcDNnL0tYQlFrTStNUkU3WkhZYWVId20xZVBGYjduamNKUHhpUXVt?=
 =?utf-8?B?dUMwRUtiVkhLdGVRclNpa2pIYjkyakdXMi93VllIbC8wK2w3Vk1KYlVBcXY3?=
 =?utf-8?B?ajR4by9qSVQ5MWQxMytVMkIxZWE4RnkvVnNsby9wdHROdWMxaWllRlQrSlBK?=
 =?utf-8?B?ZE85S0JmeGF5UE1ieThhdnBYN2V2WHhSYnZ2dG1CS1UxWWdqU3MxdndRVmw1?=
 =?utf-8?B?aERoSS90Wm1qaXhST3luaFYvcS9ieDlvQUtHUDZPZmRTMzIwV3JCa1VwZGwx?=
 =?utf-8?B?N2E0UGp6c29HcW1kYVM1OExmbllUQ1VNenlPUk0yMmNEOSswa3ZibmZZTnhF?=
 =?utf-8?B?NjltWjJsWE9EZGFiUWRZUDRUdmF2ODFCVVljb1JWYVFONmlhVERXaWFWVUcy?=
 =?utf-8?B?L09WdndsU0hIUjBQWDlDM3AxVHNsQkdCSlRWMkNXeXhxWFcydUg2L0xVam9s?=
 =?utf-8?B?VDcrci8yMjd0Y2V0LzdicEE1bUwyNVM4bVhQV0t5TEh2VUVXNW5MZ0VsaTFU?=
 =?utf-8?B?Zzdwa3RaSDhGL1N4clEreG9IVWV2U010WHlYZ005VFlRdXRMenBEUVVobTV0?=
 =?utf-8?B?cmR4SVFwckMyNHIxSWZUVEl3K1lHMkxDZTRLblk2UVpHYjZZa2FBcTRkZysv?=
 =?utf-8?B?L1BXVzZHZ1FDWVlLanplalVEWU9SdlJYV3RXTzRBT0FJVGl0bkpSajhONzdR?=
 =?utf-8?B?bjNsNVczK1ltazdnZlQ0N20yTHdEdlJ3cG80djA3aGtZbUtQN0hOTXl1cjVF?=
 =?utf-8?B?bnQybWxtWUdzRGczODIwNWw4cVRtaFF2d2dsOVFISDd3WHgxRzVWZEhSTTVu?=
 =?utf-8?B?SlJJd1pUem9pa1FhMzJGNjFFMGVXRk9Xd0JwZm1UOTdUZ0VFT01LeXVaQnBX?=
 =?utf-8?B?RUM2czdtNlBqanFIckxXQTFZUGhjUGhncy81emJ0MEl0S011a2s4YlJYSHpu?=
 =?utf-8?B?c0EzNHFaZmU2dVhiSnJWMC8rWjNmOXpuS3lmUkJVZHZvbFhneWRnWDR3QXQy?=
 =?utf-8?B?dk1lVm90V09LeVFNeG1YVkdUSmM3Ti9sWEdiTzBSUFppcWNHUTEvRmZpUWwy?=
 =?utf-8?B?QXlGZDRoK1pYZS9mTnFlbUtpNTVXQkY1Yk81c3JhdHhZVWJRZTJWUEhnWnZL?=
 =?utf-8?B?OW00c1ZDTlExU0kzbm9yRlIxQ2ZYNWVHdkpBMStINWljQmFFREYvK2tRclJY?=
 =?utf-8?B?ZFFrajZqWGs2WVVYcHFQdjhrZnp5aStBa3RqbUM2eSsxcStWeWMyUXJTdVdJ?=
 =?utf-8?B?ai94Z2cwb1BBZGFKcnVvdmcrM2hrTStxeGNTQ3pxOHNwZUVyZmlobm01TE9a?=
 =?utf-8?B?NWl6cHgwYzk4cGF5OGZtZkttYW5Hc1RENG9oUlE2QWdtTWF5aE02RDBmRzJY?=
 =?utf-8?B?UnF1MXo5MXlwcDJjR0Q1VVBuNXVZV0hYVVpqeXphR3JNbE5CemxBdWprTHAv?=
 =?utf-8?B?b21vYjVnd2Nxd1E4T1pJLzVWMEU2OS91Qkg4Zkc5aWw5bzNyRTdWa0QyN2Nu?=
 =?utf-8?B?UHFEU05raGJLaVJya3NmYmU3ZWJqd3JNWHpwYzRFcnRzNFhFR2xBUEgvd2lJ?=
 =?utf-8?Q?RxOetUQPejA8Ic5E=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b23b0096-9742-4e36-0aae-08df56ce79c2
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB15118.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:01:32.0027
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LXUiER+ZGxDFyQBSgNHjYtEv0Hlf5UVQcRFD86RtLDAbHfg57zE7l1iuEEBSfG0TILMB8G7Em0uQkVAeGePg4grdfamNZHNrPI+VzyuQ0H8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB591329

Hi Linus,

On 12/10/2026 2:02 PM, Linus Walleij wrote:
> On Mon, Oct 26, 2026 at 12:36 PM Diogo Ivo <diogo.ivo.sx@renesas.com> wrote:
> 
>> The Renesas RZ/G3L I3C pins can be powered at either 1.8V or 1.2V.  The
>> pin controller provides a register to select between these two options.
>> On RZ/G3L the I3C signals are multiplexed on the P2 port pins.  Update
>> the Renesas RZ/G2L pin controller driver to allow selecting the I3C
>> power source on RZ/G3L SoC.
>>
>> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> 
> I suppose Geert will merge this?

Normally Geert will send a pull request to the pinctrl subsystem along 
with other pinctrl patches.

> Or does it need to absolutely go in with the rest of the series?

This patch needs to be picked up alongside the one that precedes it in 
this series, which also targets pinctrl. That is the only dependency for 
this patch.

I believe that the clk, pinctrl and dts changes will be taken care of by 
Geert and he will send pull requests to the respective subsystems.

In any case I have already sent out v4 of this series [1].

Thanks,
Diogo

> Yours,
> Linus Walleij

[1]: 
https://lore.kernel.org/linux-i3c/20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com/

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437474;
	b=U3IXyBsqjjeOcorvfCJQJmZl7LqMmGJXX7lQXUcZb4Xfw4Y8E1FFDkpuyMH2Uo2sakYL
	 C3LGtjTG7kgCMsojiBjYOsrL6X0Y3Oo1wrVXqa8yfIw5YFMYgeKglwBNlqk4Y0NgToZP5
	 jmb/UEOGTFe4q6YR01I40pyP4L5PFDO1rC+jb+muMTUYeHRceF3jAOZ7WlkizrHEFdThR
	 nBQUHM+1f910I5ZZ/7xoNYNHsE+dfIyKj1co/fAhcC/v+UXCQhNetShi6/feL9YR5ECDu
	 LfkCeX48y0dXcoBCqzYCx9DsV5NVjQ/M4g16FPjSP/iZVw9oRkl5QJK+A48B1WcI5PA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437474;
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
	bh=CWuTWgq2/K5JUZK+eLqTXOVwmlq/19JhWt1VhIQygB8=;
	b=NSP7Uv9rjVb9p4VRBkT66PqUCxNcxJy74CPpWJ5F4tOOgUvfbHcgnwI7iC4Lgmhc8YV1
	 B+xJvV8yDRZUbs51kNyzUrUEaLCfVz8wURS+9MWi2V1JN8tRgtKDbWalzsSxHJpsduXDd
	 g1PST/lPqPKSdRD6FQ5LEAIjfjUKqz4ifjCL/dy7bRE4ZT7gjkO/6fA3+P5BH3PULyjHV
	 27ihDgoFDBa4mnLEFB9RSp0DikQE5q3q7PkBmYR/EO6Gv95gURKC877A5nuycPfieMvOW
	 fyRsSmGH7lHaXdWVnVCZCWivSVtUj3QyIlkLaeoRUWS3DWso328rqlp+Q2Gw7uE2x7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aUoYsKWf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.46
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011046.outbound.protection.outlook.com [52.101.70.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4672C606A324;
	Wed, 16 Dec 2026 16:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4672C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aUoYsKWf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PmIlQxmbgbHBrIyhpOiAsyHkljdaizWhJ3hQekbo25mSTkRCneCOQ1ZZ752rJ6YOfaJIhu0bPLDEu4ooXwdicu7Al1bYyOr9o+wonPfOlq8/7+qJGzWyt2Ur7alv4j+KL2xYoD3EfCBUBFNvF/R4whbXJKp0Aqg3JMSiktfTTzHJE71ZdHCAhOGKslKPlXgD0iNv0439lP7wjmhjHxRg+qRJTyDxaZOlPoO8BrkfyHkD3IxOFB+jOJnR0KfJqaAMSASDwUUC0bBHMF6rNGvctU7lD/tKuaFS0/j8V8x0VLfIgEOfBrpss0vHfaTAKewKB07wZLncz9N2KnTrmTxJPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CWuTWgq2/K5JUZK+eLqTXOVwmlq/19JhWt1VhIQygB8=;
 b=XaXFCHxg/OFhUtCxjMXziWgYkXf1pvD0+aqKqV5agVurih0SKnj0Wcygaor5NmaVnhtg1V3PxDoC+g90Pwo4+EZafXKQPggN2TuHOFsZ6XQcdqBI5+wZ4aQUx/cDIE4eWRbsIB2HndbPMtEjM55Hn/ZQYa7GsUtM7GC+WA0J2BKg7BQN2jhGvQGjhZjr4g73F4AqnAdd3Db+QIJ5m642YPU760wuHS/0L0i4QsKIa14I0NywV5+nVcfN0fGulGreWxxxKPL7IoQm0iClIfBsBrdqIINjxPlnCz/59EBwel7+QnTM0GVxnQW+B8avBuwPmUj++NwGlnYhBTRIf7HA+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CWuTWgq2/K5JUZK+eLqTXOVwmlq/19JhWt1VhIQygB8=;
 b=aUoYsKWfWO3hfJOviWljEj1AR1FRybcQ2tNXEvNwbMiKM77BnG3mdZLd+Ui8XtMOm7ASWUUUMwSsom9CjyBQV59SMmWfP7QKLHtZf0eR9PfQ3747GAmmMs4aMi8PBU24V0VKTyKPvP0d/3mYiE9iqY+TC4xIIw6D7y51YHup1Yz9aNxmMbhwGU4obkf+aKjagq4isd70lQmJwfel/HIxO6c3bP02KuM7MIJ5aVuAZ7OziK75UtoWcpiycNqkav+ke/fbfBn9OPQy/qPUjSgkOr26M/9NdT3/aqHM+F6dLOd8KXDEYAx+WW4B24Jr0SwtPXLqh//rlP+Bce99IwwC6Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by PA1PR04MB572196.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 16:11:11 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 16:11:11 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Thu, 17 Dec 2026 00:07:10 +0800
Subject: [PATCH v2 2/2] clk: Add scope-based enable and prepare-enable
 guards
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-clk-guard-v2-2-dc9da41ff2d6@nxp.com>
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
X-ClientProxiedBy: SGAP274CA0018.SGPP274.PROD.OUTLOOK.COM (2603:1096:4:b6::30)
 To AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|PA1PR04MB572196:EE_
X-MS-PublicTrafficType: Email
client-request-id: 730134ca-d738-40e5-9ea3-3552e473636e
request-id: 5d4adec0-8506-4c54-2f42-08df5b8f3381
X-MS-Office365-Filtering-Correlation-Id: 5d4adec0-8506-4c54-2f42-08df5b8f3381
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|19092799006|18002099003|22082099003|10067099003|261028144727099003|261021121427099003|261026140227099003|261009223027099003|261022113327099003|261022105027099003|261026121527099003|261102125427099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	UOlAAi7Z+fmXMFX6vYkr4iud5ndwytRJT4tmptfFZ4JwzXzlVPMZIlUcsrCZzVzm2kf2PDTnkhlfXQWCbORCGU6poCrxuMtGyvqh257CPrwFbAZZsR4IIGt1S9UeaBhCSEzpM7mKXtpNvpeG2Vve2vY+lFoYSQ1xLi0WIdcN/pa6E0Ml667frMlf4fc9eS1R0JkMD+ctofuudwyt8yA1AWjCvTWJaUjBs4VgbHJ/itPit7I5v8gQVZGDCly3+CziE11pL8DqvMj0mHPETHS2Oxk2x16wazksYeP8GaFNEn0sKHTcfpfG9/Ww3Ax3DbiXY+UvwqCnOO6MeQoLKMz+aSOezCbSUcr/g2ORgnZnANBvHqcyBv5srbYLMwLKOiliGnQnA/9olnDrjEp7+M+1JEQLTQmHxh0/Dzeyq6KIfskrWxSBRNEHg/l5M5h1N8q+z48fUtKRV+QVqh1R7ZLTLmJewXpETFJVPP0GP+zhAIVHD4o7dqltm1KyC0I617Y2TV1ifSSf7+JFsosPJebln0/rZ3TnNqQpzk0dbUpKtnL0L9jWO9FLs3AJeNbs23w5o+mzNTMDPbSzmtV5e2qEB+XEjONVlkdNXW7oKgm8LJqKBvCQMYjzt8bajBNNSj/9v/z5eCpWT0ezDN1RXJ5zQEIFRpfG+BY8Y9ZpKncRyYI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(19092799006)(18002099003)(22082099003)(10067099003)(261028144727099003)(261021121427099003)(261026140227099003)(261009223027099003)(261022113327099003)(261022105027099003)(261026121527099003)(261102125427099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d3ZMWU41ZTBwaHVWdFk4czV1T0tuRVd5Wk1udVFKSCt3NXk3WTJHSEQwUlc3?=
 =?utf-8?B?LzVBY0VFZGorZ2dPRlZLZTJia21ub2thV0padHdCdlpSbldEcXdjdWlxN3U5?=
 =?utf-8?B?YnBOOGlLWGQwM1hBQThLVEtTQWhSY3lobGowSmVnSnFrK3VOK2xxTUFGeWRn?=
 =?utf-8?B?blBJTDFQbWNUZGI4K29KZFo3VWVlaHpqMDFsMnBybEM1c1hjdXp1MTlRTHFU?=
 =?utf-8?B?bHRScjZYdXFpOUJWLzdDOFF1Q1JKaUhHR1Fud2UwWkVydEs0MXBsUVBPVnhj?=
 =?utf-8?B?TFgzR0QzQ1E5alIrN2h2ZzRQRVdnQTF0WmhDamtDNmx1cUppcHVBRGE4ZUo0?=
 =?utf-8?B?elMzU05KeTF5bkR3RDJkdi9EOVhYTjJqTFhwK2ZpRDI3WTRmcDI5b3BOUmxB?=
 =?utf-8?B?S2lXMHVIbDNnMTlXRE5FeE42aGxGaEdGZkI1OUtMR1Vxdy9ENXo0REdjMS8v?=
 =?utf-8?B?WHFYWVdRbkN5Q1B2SkNJYlg2YU0wVmt1ajBJSGVIMXgyYjN2QWlzQVQreG8r?=
 =?utf-8?B?QW5LaXZYN3hpNDBpUGpQYmc1alE5NEdpdmRLVXlFQ2JwSElpS3IrMUI5V0ZD?=
 =?utf-8?B?WEs3U0hJbzdETCtCUkg5TDU3UGRYOVg0YVNpSlNOaGpxYUF6NG1ZREdWZkFh?=
 =?utf-8?B?MzhzaTlKTWx3YVR5SUM3dktiRnVOd3JMekRvOGgwMGJGNHEvSzlsUWFnSEJ1?=
 =?utf-8?B?ZUE4dHdsa0RDcG1kRy94WC9MT1lNM1duSVdsMzZySGtCdU1zeFFVSWpMY29l?=
 =?utf-8?B?dWZJQjVBU0JIcWlUY3pUa1ErR09YbWJpdGR2MXY2QnZvNkVSSE1ONGhHTGo0?=
 =?utf-8?B?YzFDQkR1M1FYVHVHbFpyQjRUVXdtZmZ5R0pVcDdXSkVHdGNIQVlmS0FwM1lK?=
 =?utf-8?B?RVloaUw0cEtraGs0YnlFWjJ6bXZEY01sUzY1eHdUb0xON1JrWEVqV3psTTM2?=
 =?utf-8?B?NVlVMkY0ZEt1dTZmalgzcTFpcjVIVlNnQUdsYnI0ZW9OZHJvMEVxR2Y5dTZI?=
 =?utf-8?B?dE5oSkYzYWcvWlFkNElGMi9meG5IZUIrWitkMzRmUGVTNnlJZW9QZ0lxallp?=
 =?utf-8?B?RWR2RndTdGwrakxnUXVXNC9nYWR2TTdmL2lZUWVPYlhhcXhjMERVTXFIVXA1?=
 =?utf-8?B?MzU3Ti9IWWFxTkJFSEh1ODBTMW1tY0QyalFmc0RyNXNUejlLT0hqdXZ4Vnp6?=
 =?utf-8?B?b2JQaWorOE9vTlcvWDBiZjVqT2lsQnZlV0c4V0M4RzYxdWFBaW9VNGpFL1lO?=
 =?utf-8?B?cDBIT0NtZWI3anJUb2crVGZJNVlXQkxicnRzY2ROZWhKTmZ4WHZlcll5RHUw?=
 =?utf-8?B?TTZ1enFvL0ZRS1hjQXNUbnhHZVJOWlNhUGxhY1JYYXl2Vzhka0h4UGlKYmxz?=
 =?utf-8?B?MEsxMDFPSlRFeGhFbERZa0FpK2ZIM3JuNE1pU1VoVUZDdWpib3N2bE1UUUF1?=
 =?utf-8?B?VktMdTBtV1psMUVmdExYNTFpcXdFS0lDRTdqcDZSRkxLL1RaU2lwZ0RuVlRT?=
 =?utf-8?B?KzZWZHNKdFVNOVIvWk4wQnFVcUgxZmlRcTB6d3dMa0xBSHhkOHM1UnVONXVq?=
 =?utf-8?B?T2xKSzZ3T0NtYzg0Rnl2U1hCdTFjS1BGZng4enFSVnVuM0xSclZIRElEdUFt?=
 =?utf-8?B?Q0FCcU9VellBNEtpK0dwcnFodDFsMVpxZUFoWjNna05nUkhXNUhieCtWSWxQ?=
 =?utf-8?B?QXJScDA2TWdLU3c4QmVjZ0dpR3czTGs5N0kvWmdOY2IyT2k4bVVQY2U2cXY0?=
 =?utf-8?B?NGZ4bUZ1RUR5Tm4wZklEYi9QVTA5dzY0MFg2L1lhY2NhN0UvL3dBVGZ2R2Mw?=
 =?utf-8?B?N0VvMmtYVjhIUVBMZTRCQTF6UGIwUUNtT051TXBaZWVWby83UHBPeG1jYnVj?=
 =?utf-8?B?RG1uMlovSVVQZlRVcnIyK3ozMTZHbjhVNEZMQlJUTm1OS25uYTF4OXJkeUhE?=
 =?utf-8?B?TTVVaGV0UjZpK1BhNzI2dS9VRWxpQndMU05pbnhFa050MWY5UXNjcFp5OGtm?=
 =?utf-8?B?bVkvZHZGTkNRQUhsZTdoVjIyc2hSbHpBTHJWQlBTZGZ4QXprMEVZWXBjbnlr?=
 =?utf-8?B?L2lGblEvdm50OFA4YzZZcmZRTjY4cSt5bnl3TEh2TmRvUHBkb09PVTNYZ29X?=
 =?utf-8?B?a056VjNsOEYrc09CN2tHTWtXQUV5bEQzVmJkRkhHMW9YWmJlSXZ1eklMK08y?=
 =?utf-8?B?Z0ZZbFV6MUhsQmRudkh3V3d5cnVoMHlPV0Y1U0JOVzVET1FkV01ESDM3L2ZJ?=
 =?utf-8?B?Njl1SStsSlZkZjdvbkdUc3EwWVRLRndlL1pvb3N6RVdRbW9yc1NCYjEvbmpN?=
 =?utf-8?B?RWdSOVAwTFoveDBydkh2M0laOFVaNkhBdnpsZlA0YitnOC9qQkdHN1ByOGJi?=
 =?utf-8?Q?Q3Ll9Sj6rZeZ5DGxYITjmvyhSwWwiT5NdgGDK?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d4adec0-8506-4c54-2f42-08df5b8f3381
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:11:11.4180
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JEYX5UJhQXnJVAXhE8LXAe3/ZBPliZLRP4L0WM883Kx0IvzDXKy2N+URUABb9Zatm1Ndq7ev+6lmpWWHdUMyXYcHjRpEur27uDkVeJ0E3zF9pDZ+XhoRejhdqn6DR535
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB572196

From: Peng Fan <peng.fan@nxp.com>

Release clock references automatically when a scope exits. Require
callers to handle acquisition errors with ACQUIRE()/ACQUIRE_ERR() or
scoped_cond_guard() so the code does not proceed without the clock.
Do not provide separate unchecked clock guards.

Use the nullable conditional guard helper so optional NULL clocks remain
successful no-ops. Release only successfully acquired non-NULL clocks
so a failed acquisition cannot release another user's reference.

Name the two classes after their acquisition operations and document
where each can be used, including the preparation requirement for the
enable-only class.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 include/linux/clk.h | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/include/linux/clk.h b/include/linux/clk.h
index c4c55c91cb83..839bc880ccd1 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -9,6 +9,7 @@
 #ifndef __LINUX_CLK_H
 #define __LINUX_CLK_H
 
+#include <linux/cleanup.h>
 #include <linux/err.h>
 #include <linux/kernel.h>
 #include <linux/notifier.h>
@@ -1284,4 +1285,45 @@ static inline struct clk *of_clk_get_from_provider(struct of_phandle_args *clksp
 	return of_dev_clk_get_from_provider(NULL, clkspec);
 }
 
+/*
+ * Checked, scope-based clock acquisition helpers.
+ *
+ * The clk_enable class pairs clk_enable() with clk_disable(). The clock must
+ * already be prepared, and remain prepared until the scope exits. This class
+ * may be used from atomic context.
+ *
+ * The clk_prepare_enable class pairs clk_prepare_enable() with
+ * clk_disable_unprepare(). Its constructor and destructor may sleep; use only
+ * from sleepable context.
+ *
+ * A valid clock or NULL may be supplied. NULL is a successful no-op. Cleanup
+ * runs only for a non-NULL clock after successful acquisition.
+ *
+ * Both classes are conditional. Do not use guard(), which does not check
+ * acquisition failures, or rely on scoped_guard() to propagate an errno.
+ * Use ACQUIRE()/ACQUIRE_ERR() or scoped_cond_guard() with a failure handler:
+ *
+ *	int ret;
+ *
+ *	ACQUIRE(clk_enable, c)(clk);
+ *	ret = ACQUIRE_ERR(clk_enable, &c);
+ *	if (ret)
+ *		return ret;
+ */
+#define DEFINE_CLK_GUARD(_name, _enable, _disable)				\
+	DEFINE_CLASS(_name, struct clk *,				\
+		if (!IS_ERR_OR_NULL(_T))					\
+			_disable(_T),					\
+		({							\
+			int ret = _enable(clk);				\
+									\
+			ret ? ERR_PTR(ret) : clk;				\
+		}), struct clk *clk)					\
+	DEFINE_CLASS_IS_NULLABLE_COND_GUARD(_name)
+
+DEFINE_CLK_GUARD(clk_enable, clk_enable, clk_disable)
+DEFINE_CLK_GUARD(clk_prepare_enable, clk_prepare_enable, clk_disable_unprepare)
+
+#undef DEFINE_CLK_GUARD
+
 #endif

-- 
2.51.0


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437467;
	b=Ke/vB2maQ+RyV+9hkpJW+J6bmFmnxiwN6UXQIbVc4BGVBY3Y4itSs5CMC/emhhKopp48
	 ni0dLOyAKcM4rIw1vsjqr4O1a9Eqqbq2U0Bd+hRJP3opciOJz/KPr7rg8JtwbsmvyRXN2
	 Q267djUyLu+Ocpy7a6qHHPdxRbfydnN8W85QEJWNKzkmeyIjp5k5NuCxF4mmMMksQRoMW
	 VPSI3QNmJlOgQkbruG8xEpwDpb+0EU5juJm2TTMLdWHqUi2Ckcc5+HiZUSAYxVzVZ7oI3
	 aNYPVF00lZqqQ1g/0nV7rXy22TakWjwUE96hjt42GNIHVx84gVQAr4MMnSFDWOlzzmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437467;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=wHTXHpn6YhygnPauJwZSrrhHlO6SbZZNrXK+09Jt4+E=;
	b=dkbSfSCb3v0S58hJUy1O2LvQsUribpYdNs4zoBGo+sGmAEjI68GApAM/W1jvyLTuoY0B
	 fJkzC19a+gJ/e940sgP89w7Jp8tsMbVf8MgslO6SqlDopbafcQY8LarARZ/pWD3cYv9NW
	 b2Z1oO2KsSKaiSdKl8lCwQboC2spwJ8nojJyIYJf2V4LG2IsoTfhGG8rLqFSe8RCL0FNP
	 wQFlpd9p9O7Ng/+yVvsPph4LQGZsJYBmM0LHJ904yIPdMad7JgL5ndwZ8j4+cCKus/++c
	 ETAuXz/upzRnugQvFGhmx8qEqyoFdic7MxShgxWDGNGLRHXbn5HIU6ao4IeNIrRovuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UE2NQdE8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.49
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013049.outbound.protection.outlook.com [40.107.159.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E242F606A31D;
	Wed, 16 Dec 2026 16:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E242F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UE2NQdE8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VmYyVialbCdnOogDbCZY0s1lEBCRyKgieHknXX3rn+JQKKAf9ab0pIwI6jJco12q9cEr5vw8IuCsXeKWruMylM5MwDRGXWyfEE9ImJFe5rXVq2F7peMn4HKeddpa3x+4tPx/7ml+QNMSg3D954nlJ5KzJf1XmvuUykKn2yXFCsxyyd38JYNWexiqTw/vzNTmTNGhExpK9VCWCDpQF6bMzYZY1zbb0GQIcSzfG19L67n+6VGAJrbiZe97XhQszml4jfoMCWiMLdYeVrdGi0vE8vzXrJon36g1qAin47ytUqjYsdFS257whvmoU/pmA3+fqEgeZG4iRXvsq2lE6SL+Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wHTXHpn6YhygnPauJwZSrrhHlO6SbZZNrXK+09Jt4+E=;
 b=BixN3tboG4o0O+NomOD4Xhr+le3NBv5Ok+Cn5x8nDAdjXg3EiN9TlbV3bbe/VepsQFH8B5ljvAxBRN0q9Iu2tmGsLl7AblPYQFPcV2fPnqOlQVCG3e6Z0DqF/D2goKrPZo1XmGQNEKy3J/Gtw1c/Wfew0c1pvJiBrjgSsAc8o6lQ7e8v229/axardAb2xYc2OpAEmuZUHauRaCobMA57YakwxaV5L0UfMjf6CdajuYn96EdDwPfaZFWtjj1K5/+KLT9gy95n5YUgWieVMVXNW6BfQY79eSRUw08TM0hRcnhyywqsfk84TfhirOpcNnl5LxwPEbYx+3x18vJYGJJvNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wHTXHpn6YhygnPauJwZSrrhHlO6SbZZNrXK+09Jt4+E=;
 b=UE2NQdE8BrVxoFO6rxXfs/928urefDCUOWepG4R2xQbGkKwZaDjjcnEl8uTooLx6cF0AJhtC2CdlZe+bBAU536mml4HBPi4W872tVtksNoqBOGtLLGM4o8SRFbHgklXN/5n2yEHVXVvutK0XYc/N5KPkFMFDNI5nZR3pVOwILsdJAmfi3Ad/0gNBPA8kPVoMyFbQ783UeqwtMXc1H5zjeAfE8UqXWSMvmlzwjenwSP7bRXCI18v9JhSg+E0fzscoIrOFhQcgjJRuRPWIRn7WOjC3AXATHTekTvf6c5ki/WEg4Vpw1cBilR9HPEj+lManKNifY0OqANdfJ7A0ZRkdxQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GVXPR04MB10406.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 16:11:03 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 16:10:58 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Subject: [PATCH v2 0/2] clk: Add scoped clock acquisition helpers
Date: Thu, 17 Dec 2026 00:07:08 +0800
Message-Id: <20261217-clk-guard-v2-0-dc9da41ff2d6@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACy3ImsC/yXM0QpAQBBA0V/RPNtak4b8ijywBoPQrpWSf7d4P
 HW7Fzi2wg6K6ALLhzhZlwCMIzBDvfSspA0G1EgJJlqZeVK9r22riFLKs04zZgSh3yx3cn6vsvr
 tfDOy2d8B3PcDKtBh/m0AAAA=
X-Change-ID: 20261210-clk-guard-664687f0e276
To: Russell King <linux@armlinux.org.uk>, 
 Peter Zijlstra <peterz@infradead.org>, Dmitry Ilvokhin <d@ilvokhin.com>, 
 Marco Elver <elver@google.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SG2P153CA0016.APCP153.PROD.OUTLOOK.COM (2603:1096::26) To
 AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GVXPR04MB10406:EE_
X-MS-PublicTrafficType: Email
client-request-id: dbdcb067-b004-4e56-9243-a4feea2687da
request-id: cb695ec9-4f68-4927-b3e7-08df5b8f2c0d
X-MS-Office365-Filtering-Correlation-Id: cb695ec9-4f68-4927-b3e7-08df5b8f2c0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|376014|18002099003|261022113327099003|10067099003|261028144727099003|56012099006|261102123227099003|261021121427099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261102125427099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	c2ZvNeNhkyOb1159rjXXrbGVcIsUoqJYUoTG4y4fESOeaNH5xAnqCTgq608iJ2GdWuCiewMJMe7OWkYMNPYOLp9G0oa+PIBhHSly9RgQwa+8x7u3uoVicIH+eIgtNiNNIIi5uuTnRtSV1RmwZGmDrxSF+MhlyYS8G+8UXSPRihlIRjdqU7wUfiKoffNzd2x0ZHadbGdPdd4uedFU+zXiDVl49bktU1oIEFSiCmSZKSZcWmwpNmxPvJ9JhN0EFqS36zuakk36HyymhIPAJmur3fsS8qoYYFBC6FtzhsgvsqMR+VyI1LmWhDKwHJCq9B/JdPRW1BNi3SWXJoS9WwZw3R2pjcoHMELAuGraPIsjvi12+uICvFLnDIkSP1XDQlpmEYOitlcnpjfZtvRYGjQCg5AvVpOIJwh9299NIyG5YlXudSUpOtg3L5SZyDqIPd3h/QkrhIxBsLS6Xm8FzySg1fzhpV+KN8scMOCh/IWw2JihCfBK1a1gnSBf9LiqXUh23cti7c8j73ijmG4ZjmBrIFiTountxyN10+OeSA/9brYUCsM53cSiCaJt4+YPSbfjnysuXzM/ZfhU8rlRqbBGvBQ2sFxqlAGLOTWIlj1oGvSipNJoKJVWS/RADsHm0xG7
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(376014)(18002099003)(261022113327099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261102125427099003)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UGpaNzNidnhHb3NlZGFIQVZncnZ6Z3daUUtVbGQ5OXJ1aHlabEJwYlc2U29Y?=
 =?utf-8?B?Wi9FQ1JBakE4R2ptaWRkRndsL0RqVzdRK1JNc09yNkJyNWJXSTVEM2p2aStC?=
 =?utf-8?B?OWU3NHowNW04UWpuYm9RNFBXOTNhZk9mVGxjSld0aUV4Z1hVZFlVS1Z3eVBy?=
 =?utf-8?B?WFdCaU1ZNEI1WlhHMWozbm1teUx4Vmo0cVN4RFNyS0xNMENYS2RweWRnZmtI?=
 =?utf-8?B?ZDUrVWUwOG9WckN5S2t2cXg4NUQ1dTlpR2ptR1lKdDltUUdqY0ZPNWhYN0ds?=
 =?utf-8?B?R3NxNXdKVHBjSGYwVmhiWVVlWVpqNVNRcnZudTJVZzBaZDJaZ05ycktFS3Qy?=
 =?utf-8?B?ZGFHemxFSjk4TkJCUHpUNVQwZ2VUWVFuUTdYQlNpd1RhMVlDS1Q5R2pzeUp2?=
 =?utf-8?B?M054aEhUWFpwTEYrRTRnaTFYc3FMS0gxK0lVTnFCQmpLeHF3cHc0TmVray9x?=
 =?utf-8?B?TmowQjlRUzFpZlhMMmZFTm1HcnJZanJTVUFKV1o0TEMrTm9MajNpbWRkdGFX?=
 =?utf-8?B?VUVzdTlhUUF2cDdUUU8wQXlkNHpqQ2w4ZGJldHBEUUdnN2xnTmVSRHkycDh3?=
 =?utf-8?B?aTNSVHh0Z3FHTjBvdjlVWEhaWjkvMktzQ1A1TkMxSkRIV2tQQlZaMmJRczR0?=
 =?utf-8?B?cUh3S2s2ZEIxRG9GNlpWZ2UwSVJtb3RyYlpNZnYzM1djRUozaUo3cUhGczBi?=
 =?utf-8?B?bjNxd1N5TWRDZmp1bTFXMFBEY3RYNEFjYmoyNEYvTDRwQkNvRmc4Z0Y4ei9m?=
 =?utf-8?B?bzM4NUd1czNCYlpjak1ZNzI1ZUJpcHBKYlZyZm5hT2RhL1U2K2psTkh3TXFT?=
 =?utf-8?B?L3ZPZHVWVnZsNkN3SlUzVkduQ2NzSWoxZkZZUmsvUlRiS1kzRm4vejZBWjhx?=
 =?utf-8?B?bDhPczNld3hPazRNYzROZEpsRmZsNHpTbmY0Z2pGRjBKcGxxZ0Yza1NIOFAz?=
 =?utf-8?B?RDZrNWI1Y29BV0M4WmZoUHQ1bCsxcWJYL0VQQnNGQmRxaHU2NzZiVXRmaDNj?=
 =?utf-8?B?YTBDakhPS0N2WlJGbjlQZWRGOS9Tc0tEWXJKWnAzckJIamc4Z1I1SDlYckI3?=
 =?utf-8?B?Q3p6RmE0clM4MmczQ2pUckpsdzRnYVZMdVVxSzEzY3hBdHlPWTNRdy9Zbkhj?=
 =?utf-8?B?djRZNGMyVDZEYmtjWWRJbGpNOTBaVWJtUWdSVGRkcll4UmdTejY4eDMzL2s0?=
 =?utf-8?B?c3YxK2Q0MjZFSVRLbklSMlAwL3JxWEZGa0IxcXdOcCtpZHRrcUQzRXBmcER1?=
 =?utf-8?B?QWV1ZjhOU1N6NTNzYkNzT0dwZFBLZXN5WlZCT2E0ZHBKZVVVMVY1Y1BSK0Fy?=
 =?utf-8?B?RHBsQUhBckxpMk1IMC91Vk5QRmkyWVZrem5ZSXNHVk1SQkVISlpuZTM2aTF6?=
 =?utf-8?B?UzdpRFpQVTBFQ0JXTDZ1cFBVak94aTQ3dkdLQjgxM3dMdE1RYTBKT1FRd2Y0?=
 =?utf-8?B?ZjN6UkRSR3NVVkZHdVM5aG5YT0VyZ2dBV3Y4emRMTjM5ckx0dm5xVDJXb1h4?=
 =?utf-8?B?WUZOcmFZaDRHZXgwRDlONVcrdTRqaGN6TSs4L09mMEg5ZTJnd3dpMy9McnRy?=
 =?utf-8?B?bUlpS0NBS1FQOS9PNGJBVElIejN3V29aRDVETlB5NmM1M2dXRlVMUzkxeVF6?=
 =?utf-8?B?WmdQOHVOVEozRU1temtjZTBRMjFqU296MTdncmxLbnhWRU0vOG9CL0JPdVRS?=
 =?utf-8?B?eWV6Mms4WGNEeHZvdW9hR2YxWTEzTU1sVEVHN0RFeFRFSEMrQUJkNVJ6UkU0?=
 =?utf-8?B?UEFPek1JWWJoRUZpdHVoTHdWSlp5dkZScytFM2RNVnRwUWYreWdFbm9GaFhX?=
 =?utf-8?B?Q0E2UUhBWXFqS3J1cFlFNTQyN2d0MHRacTVieVp5RXN0T1JDTlJrcXlqMU1z?=
 =?utf-8?B?eGlvcjY5aUkzRmJ4aS9RNktiUS96ei9HbnB5WjdUS3NxVk83MHJsVzQrb1h2?=
 =?utf-8?B?Q3doRjhpaTZvSU9odnVyNUQrTENzMnEwdGNCQ1dJTlpUMENJNFhUQjVRdlE4?=
 =?utf-8?B?NzN1MUthTXpEVEttN3FxVmNzRFhpQk1hU1RDSDFYamVJYWZQdC9vdURLdTBR?=
 =?utf-8?B?dkZXc2thTXlmZU54K0RuRldJZlQ4cGlZbW9BeFo4bmNNUGRsRVdmRGZpRXdO?=
 =?utf-8?B?NWhUcTNZeUNRa1A2azMyM0J2NnB2S0RNUnhVbXdEWUwxaTdBZU8wT2poTzc4?=
 =?utf-8?B?Qnd3NGp3NDBvK1VPbXhkMWdJN1pJQUF6NktMTGhGdkd5SUZyK1hhSlhGbjVI?=
 =?utf-8?B?RVhKZnBJVzBtcUwrdkliaEVsYXdyRTl6cjdxUG82N3FKT1dzTC82RmtRajFI?=
 =?utf-8?B?ODl6TGpnVXR0a1FraTZLMnR6UFJyQVpSZ1k2dVlDK1dQdnZ2bVhsVUo5WFZI?=
 =?utf-8?Q?iqH2SsWck5jOZFBFvzfAPs4cmrbLW8C3jX7D7?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb695ec9-4f68-4927-b3e7-08df5b8f2c0d
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:10:58.8958
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: svkbup978u2CrX1QQsWZAtzB5oY2NNEQ25DXiIlHG4z3/Sj88WpO+cDijUXp7/E/I4zT/mjcYizbAwEzls3FN//qzS/ihaN2LD16wjEhISYrGXeZobTJBEvWQ4qXVoJL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10406

This series adds scope-based helpers for clk_enable()/clk_disable()
and clk_prepare_enable()/clk_disable_unprepare(). A successful
acquisition is paired with the corresponding release on scope exit.
Callers must handle acquisition errors with ACQUIRE()/ACQUIRE_ERR()
or scoped_cond_guard() with a failure handler.

The first patch adds a cleanup helper for conditional pointer classes
where NULL means success. The second uses it for the clock guards so
optional NULL clocks remain successful no-ops and acquisition errors
retain their original errno. Existing guard semantics are unchanged,
and no clock consumers are converted in this series.

The CCF locking refactor from v1 is being posted separately so it can
be reviewed and applied independently.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
Changes in v2:
- Post the CCF locking refactor (patch 1 from v1) separately.
- Drop the unconditional guards and name the two remaining classes
  clk_enable and clk_prepare_enable.
- Introduce the nullable conditional guard helper as a prerequisite,
  preserving successful NULL clocks and propagating acquisition errors.
- Document the calling-context and preparation requirements.
- Link to v1: https://lore.kernel.org/all/20261213-clk-guard-v1-0-acd60d1ce09f@nxp.com/

---
Peng Fan (2):
      cleanup: Add a nullable conditional guard helper
      clk: Add scope-based enable and prepare-enable guards

 include/linux/cleanup.h | 13 +++++++++++++
 include/linux/clk.h     | 42 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 55 insertions(+)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261210-clk-guard-664687f0e276

Best regards,
--  
Peng Fan <peng.fan@nxp.com>


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435812;
	b=jnTDcePnU+bi983HyvflxWmI0Ce/ovlYPtjMGdhXRq0hxUiDskS2RmX8l5Hu68WARCAd
	 0bh8VrRCDdyuf6f149z96VN9RA2tFMWj9BjL720WJ/t7sJAF+a2V2MD2RzHhRJgqC2NSY
	 SQklKYMMivLP0RXnPtb6Eel42KnM9jH7GohCqLLczdqoh737K06dhEsOtHSL+TPXD4R4F
	 hFZFoTWm62C2MlyfiQI4JnP4DfDN+5vVvowOW6d5oROXXWmIecoA+wjJUBf4mVdEig27I
	 XpBEWu/M5Y3xvt/egXpvkdXzurT3wkDss1WLFvqyAGy33iNq2p1I31PboSu2L99Re7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435812;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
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
	bh=YXVEVFRbB7Lp5jP+mcGCqKVNciS8pL4HKlpHn5pWxqg=;
	b=o6/B4q/y+Mmo8ntwlVyxbzraRnFHL1LiGih/fXPl+f69+h8KyXT/dXdSUv0UkcOQGhPS
	 63K/3nRJPYNqtO4u6oeIUXvSermMDmZhXqLTROWI8dFfaQz6skV9gd4CN7z73lpcG/UxT
	 5pkDyEoA8/vaewbyrFKUTsDvc23RMsC9Z2pqntnY4cRJkAI7a1jlSniGRA+qCnmG3kBvs
	 qPA4emjXG870njh+0BTVc4Kub2vxppKaIvKUu54Sr+zbNk5AD5owIBW81apowJMxbfFru
	 uIUk7pYn7DpoFsF0QPpIgN26M1fmyWBn5kNLhHOgc6nZZ07EEowc2a+NBLGuqGY1FWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DKwflw6t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.69
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010069.outbound.protection.outlook.com [52.101.69.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF56606A31D
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 15:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DKwflw6t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GEjDMgbO2rElSPf9Z8uEgT1bPWa2aJmOHbsYxxfft95KA/xHH29Pp9q6i6O4lIhG9iADibwsiJrRTRt/rbX9u9Rnyunr9fLL/lJSLPXrGgHPYm5/qxRC9KJ50vZYoMesxoHRQPLPpx/KT8qvMGtLchyYT5LOYIJxCi77XBHEsh8MHnL/9eFUmcGoAEHx/FlDprrn4llK9Qw5uj/mXreVEKg3q8rdgxStFeYtHlKYXksRct4Gaag+ajjjRMKLxW4lS0h6FhKInxWzmTcU6K6mQIJe1LfIgMPZzzpnsAIgBkqq8qb05dTCknwIjISsxpYIsd+NpPmsb/MBSE5ww4KBlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YXVEVFRbB7Lp5jP+mcGCqKVNciS8pL4HKlpHn5pWxqg=;
 b=PjkfUDlVsGYUy1beCKwbeFbDQba39EmHR+ZpJHiqDpaoWQqSvS+VpoeuBmkECDXyqZZ//jC+AA/aF8q3ASXZ5uT27ATQGjXMSHjpwSUN/HtrQn34kkz8JhyORbchEtnqcd8Fw2TVbCAVQ/+OHVhDWuexWUSRHHhT6PwGFKiiSjoptNRiqc5I9awUZwXH9kYJcz7Ntknla4Nyxihwf1VqjFo5An7vTVY25NGlJf+arp3y0w/ASJvipTGW5bsNIrKmNN3CcIiuSkL1stoy0S6nz7mMkhedn9T+QIbBEwo/Uv+roHNL2WAz1Js95/2Bp4yy+3r7Kc8ds1i5uiLgwFojxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YXVEVFRbB7Lp5jP+mcGCqKVNciS8pL4HKlpHn5pWxqg=;
 b=DKwflw6tkEHubZxtiil5EEjf07aLaMSw2FdUWhsXbtWOxmYNqek966jPnB80Jm0qd5N3eUJXySLIsoxvwMpExh508bVRLpOca/7RiQVJNzgEHkU7gemmBPGdnqTGSUYRikgPLmNG6IG47IPXGbdZ0e+QsOn32dxB11ElUxDQ+XdozU0iiCcmHReP2spBU/R12Tuqx3A1JFqcUTmYUrVgjDElx3VBv7xjKL01QurTcCzbe3V6+DCWdM8yMW5qgyB0SehQl3dEov/26jq2L3ISm+JODS9j0Z7PKgzBCpRwMushRqDkE/tS+rL6mUCD4qEYO2aNsf6QjRzQIiHCMLcq0A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DU2PR04MB9049.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 15:43:23 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 15:43:23 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Date: Wed, 16 Dec 2026 23:39:33 +0800
Subject: [PATCH v2] clk: Use guards for prepare and enable locking
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-clk-guard-v2-n-v2-1-62f8475c2129@nxp.com>
X-B4-Tracking: v=1; b=H4sIALSwImsC/yXMQQ5AMBBA0avIrE2iI5FwFbGgnTJISYtIxN0Vy
 7f4/4LAXjhAlVzg+ZAgi4ugNAE9tK5nFBMNlFGhSBWo5wn7vfUGD0KHubLaGpOrMusgRqtnK+c
 3rJvfYe9G1tt7gft+AD91IGpyAAAA
X-Change-ID: 20261216-clk-guard-v2-n-31fcfdd3190b
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: SG2PR02CA0121.apcprd02.prod.outlook.com
 (2603:1096:4:188::21) To AM8PR04MB7874.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DU2PR04MB9049:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6dce3382-fcdb-4156-90ac-7945db0880f7
request-id: f7cc6bc7-1bf8-40d3-d65e-08df5b8b5140
X-MS-Office365-Filtering-Correlation-Id: f7cc6bc7-1bf8-40d3-d65e-08df5b8b5140
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|19092799006|18002099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261026140227099003|261026121527099003|261021123027099003|261022105027099003|261028144727099003|261021121427099003|261022075727099003|261102130727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	AXCAfD7KV86L8AzrgZRDmI0UNcAE2gfv/Od4W+cYBMICZ6WXyTt1hXbH8niMdcGA8Xhl5zPbngAjMiKzJaa3a2MnC3f9VmnyxokbgP1PYvWGX3OaINxl2PerAL9+4vssJ5Sfmr3/7nVO4j28gxDCD3Nlmu/2EIupngg5vRlKg4X4tYGO0If4sRHG/a+qQAAgtPKIcKrNJRZJkDHCT5FmHBEpKoUUVzZy1omouDxKMiEHRV30w2tYKqUKGFlTED/soWxjIMDc6DKHF2z6hj7+pya21BiUIK7TaztJXRBsljdme/NU+U3UR4NEIWfHXzTe43V4CzMjfBzt4j9LicwZQWTFrlWtOa7d7iiaSJ3Cy5VLYVqXsvHUfhV5MqZcwuJbXEOcMtCMBM0rl2MGAj+LAU/YNpo6qfz6VijNEXJgQPnVNyDqkP6pqAZbgQa+Gq6dtRbel/k5NHl90hoQTTyhTM4CDhWTJy4pWz1Yr7HRVImuH02ikve8M3G/Ykj//Y+2k9Ljau5HpDSct2KULSCf8NCZk07D81j9puIg62FE9ErCtOPfGCOSeQpzkhqHmAIFxAOlyAZVFo7HuSS7WS/2QOe7Gu4NSZTA/ZNSvS4Y1z7yUd0ZL/IuHixaVtNeGrJS
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(19092799006)(18002099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026140227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261028144727099003)(261021121427099003)(261022075727099003)(261102130727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SjZySWVOY1pzZHVlOVV5MFJCaGhiVVRKUlRsTWZ5cVd0SG1lK2w0Z2ZzNDdB?=
 =?utf-8?B?QkZCOTJMWWhBNEJyeDZRdkpHbnpCdFl0SlRSME5KeGcySzdYbzdwVGlXSUtO?=
 =?utf-8?B?cGVxVUdmRW9xUGJxT0liUWZ3ZkdYR0x0ZWdVeHlSNXFhRVlQaThocXNUcGdp?=
 =?utf-8?B?dnlwOGpmb2hSZGwxU3NpdUJEVDVoUjFLZzBnSFFtbzNzWVQra2RJeG12MlZv?=
 =?utf-8?B?cE1DdjlKci9zM0p6VldocUJDc3c4b1oyRERBMFV3aUk2aVFzQ0VPbVIxYWk2?=
 =?utf-8?B?ejIxN0dGY3VoaVZUb3dIdnQrOTEreGphNVRaT2gwS2tZQlBIWWZTZ2ZTT3Np?=
 =?utf-8?B?UzVDRzlpeStDZk5HckRma2NFVFRRaFNiL1VjKy9yU1VNN04ya0l0Yk5aQ3FI?=
 =?utf-8?B?RlJGZVhZYmYycTl5ZXVhcVdlSDF4UVdXTEc2MlR6b0pBWUxMcjBXOWVMRmpk?=
 =?utf-8?B?dE9TWFduTTNTS29uNXVRWCtJbE1nU3d4U1NKMXd4WGsvWjU5b09XTFNnSURs?=
 =?utf-8?B?bk5TU2FBa1J1bVBSakNnUExVZE9vTzFGTFRId21CUlZHcnVsZFgwTHowZUoz?=
 =?utf-8?B?SVVCSGorako3T2t3NE43YmttZG9GUzNRa1NScVozcTNrT1lOelZ4RkdMNFEx?=
 =?utf-8?B?blRrRmVmRVZrdDVUMU9VV01UNlU1bGpNcGwyNU5LRjFSZ0JLLzltYnp2bndC?=
 =?utf-8?B?bGZ6RndPRll0M1JvT2J6TzJUb29SNFN0MzUrOElteExDYURCYTRoamZhZ2Qw?=
 =?utf-8?B?NzdRa3lSY2hGUlBmVUZGc0JXbW9RQTU4aGJtM2hJUTB5RHF3czZSOEN1Vk40?=
 =?utf-8?B?ZFdNY0JSTy9nR1VTYXp0T0ZNb3Fvb0Y5TGJzSjRBWUoxWmZ5ZURvcWlKR0Zx?=
 =?utf-8?B?Q3lSeGs2ekdDV1ZBeVowZCtsOE90VlpyaFN3YWFycmlibWxrazRSa002cHo0?=
 =?utf-8?B?Y3dDOHRiV0ozWUV4VHduZmNXRjRaN0Q3MWlZMzBxYzdqclFYdFFBM0N3YitX?=
 =?utf-8?B?eVBzL3F4RXN4T1hpMHkxVEdRS25CRU4wZ1Y0ekN3YzF6WThmc0pCKytwZ1Mz?=
 =?utf-8?B?U1JUQXJQS00xTitsMFo5cjl6STFicFpOY3phNlFOVkJ6b1VSdU8vdDhiakZB?=
 =?utf-8?B?OHMvaFk4OGpZaWZ4bmZHaTRsNHhNOVBoa01GdU9Sd1lRd2QzbHR6ell4MWRB?=
 =?utf-8?B?Qi9iclk1U0VnalVNQnZ0d2xQRVZoNVBtUVNRVVBQbldadTJPSk1ZYzloQmht?=
 =?utf-8?B?dDJ2RUdkSHZzNVBpcHhpeUNRaUtRMGpTRHphanBoYjA4cjdaVlZUZmpGRTJJ?=
 =?utf-8?B?c0pPWTdENndDK0dyWjAzOWNPOXdOeWt3eTIzY1daZERHWENoK2h0WXJEZUZP?=
 =?utf-8?B?SFhsS2NkSXN3ckJ3UEUyUFM0L2lIU0FkdEdiWlYweUtxZ05iVVN0aWd5eWIr?=
 =?utf-8?B?eE1NbVFkbVJsUWM4eWVOWVVmRWVyNmpDYXVsdFdRaVRMWldqNERkRXIzbkl0?=
 =?utf-8?B?ZHpPTVhabHdiTkUxMnR4dGJIOG1zYWc0cVJMSHlndnpqOVBCL3JFSUg5MWtz?=
 =?utf-8?B?UURaT09rZE5sdENtNlNsZzJmMjNlcHEwUjFsMytQclhUbWQ2cVozUDQwQTRV?=
 =?utf-8?B?WTUxYU82QTVqeWhpcFpsOFVLdVZ4ZWkySUNlNVQ4dkZBdXNOUHlXMEltYlk0?=
 =?utf-8?B?U21BU2JNKzBBLzlaeHhQVlFVSUhxSnRRSXAyWGdzUklyUkR5dFFyc1VXZ21Y?=
 =?utf-8?B?T0dJQk9tdnY2K0dSSjdSMmdHQmN2NEF5aGFqWWZBYkxTVXpzTUNibWxXNlMx?=
 =?utf-8?B?OGFVTGZJZmo5L0F5MVlJcDlMZkV1TmdKUUZLVTBBbzZQVG1SV0lERnVDUjky?=
 =?utf-8?B?dEJJNDVvTjREN0pmYllieXdDOWd2TDFwWnlObVZqbTdNVEtNOW1SWm01ZXpO?=
 =?utf-8?B?K2QrTzBFZ3htT0ZtSmY1Kzh4RFRjSlBnYVVpSU1RWEZuaEYvRC9SU1A2Mjlz?=
 =?utf-8?B?ZkpZVlp0K05lM1pIUEtXUE9zc0RmS0lvQ256VHFVdk00ZlBKMG5ZeTlqaUFr?=
 =?utf-8?B?aUw3K1l1YVJ6MmxKOXl4Njl0dFh6UFFLSTNBUGlPd3JSdXdxcms1UTA4YndF?=
 =?utf-8?B?ZDhNanBoMXRNbWxXZ2hDZ24rSElzYkJEWnFWaXVPbHFmV09sN1Rwa2xlQk1l?=
 =?utf-8?B?ZVB2NFFjckdJTnNqZmN5OFpxbUM3RlV5eE85UU1MTnRyOWZxRnd5OVpBN0tp?=
 =?utf-8?B?YmNqeGhSUnY4S29hV2F5VFlURlpGb1JBU1A0cFYxQ0FQclJ2KzVVa3dVMWV5?=
 =?utf-8?B?bW9FNDFOWk0yaWFVbDFCUFY1TkIybG5udHhzU2xkYW9Kc05wbFUzLytBNC9Q?=
 =?utf-8?Q?ukVoethXihX/xrPas5EeXMPxBjtE6jMgCeoiC?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f7cc6bc7-1bf8-40d3-d65e-08df5b8b5140
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:43:23.5234
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yMQEO5DSGexKdGeflb8XWr0BOG605EvBDi5Y6nteKyXSX1mREmbsL857l5gJx3V1z0vvmKr5y9Jnmsd2S6lJe8j14DPokPgVPg23H7yLaEw6CcOJsBirdmsZybKzMByK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB9049

From: Peng Fan <peng.fan@nxp.com>

Introduce private guards for the prepare and enable locks to simplify
locking and error handling in the clock core while preserving recursive
locking semantics.

Store IRQ flags per enable guard instance and preserve lockdep
annotations. Use scoped_guard() where early unlocking is required.
Keep explicit locking in __clk_core_init() and __clk_register() for
complex error unwinding.

No functional changes.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
Changes in v2:
- Post patch 1 from v1 on its own so the CCF locking refactor can be
  reviewed and applied independently of the scoped clock API.
- No changes to the patch itself.
- Link to v1: https://lore.kernel.org/all/20261213-clk-guard-v1-0-acd60d1ce09f@nxp.com/
---
 drivers/clk/clk.c | 390 +++++++++++++++++++++---------------------------------
 1 file changed, 153 insertions(+), 237 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725057..c724e01ee5e9 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -6,6 +6,7 @@
  * Standard functionality for the common clock API.  See Documentation/driver-api/clk.rst
  */
 
+#include <linux/cleanup.h>
 #include <linux/clk/clk-conf.h>
 #include <linux/clkdev.h>
 #include <linux/clk.h>
@@ -296,6 +297,8 @@ static void clk_prepare_unlock(void)
 	mutex_unlock(&prepare_lock);
 }
 
+DEFINE_LOCK_GUARD_0(clk_prepare_lock, clk_prepare_lock(), clk_prepare_unlock())
+
 static unsigned long clk_enable_lock(void)
 	__acquires(enable_lock)
 {
@@ -338,6 +341,13 @@ static void clk_enable_unlock(unsigned long flags)
 	spin_unlock_irqrestore(&enable_lock, flags);
 }
 
+DEFINE_LOCK_GUARD_0(clk_enable_lock,
+		    _T->flags = clk_enable_lock(),
+		    clk_enable_unlock(_T->flags),
+		    unsigned long flags)
+DECLARE_LOCK_GUARD_0_ATTRS(clk_enable_lock,
+			   __acquires(enable_lock), __releases(enable_lock))
+
 static bool clk_core_rate_is_protected(struct clk_core *core)
 {
 	return core->protect_count;
@@ -1013,19 +1023,17 @@ void clk_rate_exclusive_put(struct clk *clk)
 	if (!clk)
 		return;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	/*
 	 * if there is something wrong with this consumer protect count, stop
 	 * here before messing with the provider
 	 */
 	if (WARN_ON(clk->exclusive_count <= 0))
-		goto out;
+		return;
 
 	clk_core_rate_unprotect(clk->core);
 	clk->exclusive_count--;
-out:
-	clk_prepare_unlock();
 }
 EXPORT_SYMBOL_GPL(clk_rate_exclusive_put);
 
@@ -1079,10 +1087,9 @@ int clk_rate_exclusive_get(struct clk *clk)
 	if (!clk)
 		return 0;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 	clk_core_rate_protect(clk->core);
 	clk->exclusive_count++;
-	clk_prepare_unlock();
 
 	return 0;
 }
@@ -1142,9 +1149,8 @@ static void clk_core_unprepare(struct clk_core *core)
 
 static void clk_core_unprepare_lock(struct clk_core *core)
 {
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 	clk_core_unprepare(core);
-	clk_prepare_unlock();
 }
 
 /**
@@ -1218,13 +1224,9 @@ static int clk_core_prepare(struct clk_core *core)
 
 static int clk_core_prepare_lock(struct clk_core *core)
 {
-	int ret;
-
-	clk_prepare_lock();
-	ret = clk_core_prepare(core);
-	clk_prepare_unlock();
+	guard(clk_prepare_lock)();
 
-	return ret;
+	return clk_core_prepare(core);
 }
 
 /**
@@ -1277,11 +1279,8 @@ static void clk_core_disable(struct clk_core *core)
 
 static void clk_core_disable_lock(struct clk_core *core)
 {
-	unsigned long flags;
-
-	flags = clk_enable_lock();
+	guard(clk_enable_lock)();
 	clk_core_disable(core);
-	clk_enable_unlock(flags);
 }
 
 /**
@@ -1343,14 +1342,9 @@ static int clk_core_enable(struct clk_core *core)
 
 static int clk_core_enable_lock(struct clk_core *core)
 {
-	unsigned long flags;
-	int ret;
+	guard(clk_enable_lock)();
 
-	flags = clk_enable_lock();
-	ret = clk_core_enable(core);
-	clk_enable_unlock(flags);
-
-	return ret;
+	return clk_core_enable(core);
 }
 
 /**
@@ -1540,7 +1534,6 @@ static void __init clk_unprepare_unused_subtree(struct clk_core *core)
 static void __init clk_disable_unused_subtree(struct clk_core *core)
 {
 	struct clk_core *child;
-	unsigned long flags;
 
 	lockdep_assert_held(&prepare_lock);
 
@@ -1550,30 +1543,23 @@ static void __init clk_disable_unused_subtree(struct clk_core *core)
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
 		clk_core_prepare_enable(core->parent);
 
-	flags = clk_enable_lock();
-
-	if (core->enable_count)
-		goto unlock_out;
-
-	if (core->flags & CLK_IGNORE_UNUSED)
-		goto unlock_out;
-
-	/*
-	 * some gate clocks have special needs during the disable-unused
-	 * sequence.  call .disable_unused if available, otherwise fall
-	 * back to .disable
-	 */
-	if (clk_core_is_enabled(core)) {
-		trace_clk_disable(core);
-		if (core->ops->disable_unused)
-			core->ops->disable_unused(core->hw);
-		else if (core->ops->disable)
-			core->ops->disable(core->hw);
-		trace_clk_disable_complete(core);
+	scoped_guard(clk_enable_lock) {
+		/*
+		 * some gate clocks have special needs during the disable-unused
+		 * sequence.  call .disable_unused if available, otherwise fall
+		 * back to .disable
+		 */
+		if (!core->enable_count && !(core->flags & CLK_IGNORE_UNUSED) &&
+		    clk_core_is_enabled(core)) {
+			trace_clk_disable(core);
+			if (core->ops->disable_unused)
+				core->ops->disable_unused(core->hw);
+			else if (core->ops->disable)
+				core->ops->disable(core->hw);
+			trace_clk_disable_complete(core);
+		}
 	}
 
-unlock_out:
-	clk_enable_unlock(flags);
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
 		clk_core_disable_unprepare(core->parent);
 }
@@ -1605,21 +1591,19 @@ static int __init clk_disable_unused(void)
 	 * Grab the prepare lock to keep the clk topology stable while iterating
 	 * over clks.
 	 */
-	clk_prepare_lock();
-
-	hlist_for_each_entry(core, &clk_root_list, child_node)
-		clk_disable_unused_subtree(core);
+	scoped_guard(clk_prepare_lock) {
+		hlist_for_each_entry(core, &clk_root_list, child_node)
+			clk_disable_unused_subtree(core);
 
-	hlist_for_each_entry(core, &clk_orphan_list, child_node)
-		clk_disable_unused_subtree(core);
+		hlist_for_each_entry(core, &clk_orphan_list, child_node)
+			clk_disable_unused_subtree(core);
 
-	hlist_for_each_entry(core, &clk_root_list, child_node)
-		clk_unprepare_unused_subtree(core);
-
-	hlist_for_each_entry(core, &clk_orphan_list, child_node)
-		clk_unprepare_unused_subtree(core);
+		hlist_for_each_entry(core, &clk_root_list, child_node)
+			clk_unprepare_unused_subtree(core);
 
-	clk_prepare_unlock();
+		hlist_for_each_entry(core, &clk_orphan_list, child_node)
+			clk_unprepare_unused_subtree(core);
+	}
 
 	clk_pm_runtime_put_all();
 
@@ -1853,7 +1837,7 @@ long clk_round_rate(struct clk *clk, unsigned long rate)
 	if (!clk)
 		return 0;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	if (clk->exclusive_count)
 		clk_core_rate_unprotect(clk->core);
@@ -1869,8 +1853,6 @@ long clk_round_rate(struct clk *clk, unsigned long rate)
 	if (clk->exclusive_count)
 		clk_core_rate_protect(clk->core);
 
-	clk_prepare_unlock();
-
 	if (ret)
 		return ret;
 
@@ -1963,16 +1945,12 @@ static long clk_core_get_accuracy_recalc(struct clk_core *core)
  */
 long clk_get_accuracy(struct clk *clk)
 {
-	long accuracy;
-
 	if (!clk)
 		return 0;
 
-	clk_prepare_lock();
-	accuracy = clk_core_get_accuracy_recalc(clk->core);
-	clk_prepare_unlock();
+	guard(clk_prepare_lock)();
 
-	return accuracy;
+	return clk_core_get_accuracy_recalc(clk->core);
 }
 EXPORT_SYMBOL_GPL(clk_get_accuracy);
 
@@ -2049,16 +2027,12 @@ static unsigned long clk_core_get_rate_recalc(struct clk_core *core)
  */
 unsigned long clk_get_rate(struct clk *clk)
 {
-	unsigned long rate;
-
 	if (!clk)
 		return 0;
 
-	clk_prepare_lock();
-	rate = clk_core_get_rate_recalc(clk->core);
-	clk_prepare_unlock();
+	guard(clk_prepare_lock)();
 
-	return rate;
+	return clk_core_get_rate_recalc(clk->core);
 }
 EXPORT_SYMBOL_GPL(clk_get_rate);
 
@@ -2165,7 +2139,6 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
 static struct clk_core *__clk_set_parent_before(struct clk_core *core,
 					   struct clk_core *parent)
 {
-	unsigned long flags;
 	struct clk_core *old_parent = core->parent;
 
 	/*
@@ -2201,9 +2174,8 @@ static struct clk_core *__clk_set_parent_before(struct clk_core *core,
 	}
 
 	/* update the clk tree topology */
-	flags = clk_enable_lock();
+	guard(clk_enable_lock)();
 	clk_reparent(core, parent);
-	clk_enable_unlock(flags);
 
 	return old_parent;
 }
@@ -2231,7 +2203,6 @@ static void __clk_set_parent_after(struct clk_core *core,
 static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 			    u8 p_index)
 {
-	unsigned long flags;
 	int ret = 0;
 	struct clk_core *old_parent;
 
@@ -2246,9 +2217,8 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 	trace_clk_set_parent_complete(core, parent);
 
 	if (ret) {
-		flags = clk_enable_lock();
-		clk_reparent(core, old_parent);
-		clk_enable_unlock(flags);
+		scoped_guard(clk_enable_lock)
+			clk_reparent(core, old_parent);
 
 		__clk_set_parent_after(core, old_parent, parent);
 
@@ -2651,7 +2621,7 @@ int clk_set_rate(struct clk *clk, unsigned long rate)
 		return 0;
 
 	/* prevent racing with updates to the clock topology */
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	if (clk->exclusive_count)
 		clk_core_rate_unprotect(clk->core);
@@ -2661,8 +2631,6 @@ int clk_set_rate(struct clk *clk, unsigned long rate)
 	if (clk->exclusive_count)
 		clk_core_rate_protect(clk->core);
 
-	clk_prepare_unlock();
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_set_rate);
@@ -2694,7 +2662,7 @@ int clk_set_rate_exclusive(struct clk *clk, unsigned long rate)
 		return 0;
 
 	/* prevent racing with updates to the clock topology */
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	/*
 	 * The temporary protection removal is not here, on purpose
@@ -2708,8 +2676,6 @@ int clk_set_rate_exclusive(struct clk *clk, unsigned long rate)
 		clk->exclusive_count++;
 	}
 
-	clk_prepare_unlock();
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_set_rate_exclusive);
@@ -2793,18 +2759,12 @@ static int clk_set_rate_range_nolock(struct clk *clk,
  */
 int clk_set_rate_range(struct clk *clk, unsigned long min, unsigned long max)
 {
-	int ret;
-
 	if (!clk)
 		return 0;
 
-	clk_prepare_lock();
-
-	ret = clk_set_rate_range_nolock(clk, min, max);
+	guard(clk_prepare_lock)();
 
-	clk_prepare_unlock();
-
-	return ret;
+	return clk_set_rate_range_nolock(clk, min, max);
 }
 EXPORT_SYMBOL_GPL(clk_set_rate_range);
 
@@ -2868,19 +2828,17 @@ int clk_hw_set_spread_spectrum(struct clk_hw *hw, const struct clk_spread_spectr
 
 	core = hw->core;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	ret = clk_pm_runtime_get(core);
 	if (ret)
-		goto fail;
+		return ret;
 
 	if (core->ops->set_spread_spectrum)
 		ret = core->ops->set_spread_spectrum(hw, ss_conf);
 
 	clk_pm_runtime_put(core);
 
-fail:
-	clk_prepare_unlock();
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_hw_set_spread_spectrum);
@@ -2893,17 +2851,12 @@ EXPORT_SYMBOL_GPL(clk_hw_set_spread_spectrum);
  */
 struct clk *clk_get_parent(struct clk *clk)
 {
-	struct clk *parent;
-
 	if (!clk)
 		return NULL;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 	/* TODO: Create a per-user clk and change callers to call clk_put */
-	parent = !clk->core->parent ? NULL : clk->core->parent->hw->clk;
-	clk_prepare_unlock();
-
-	return parent;
+	return !clk->core->parent ? NULL : clk->core->parent->hw->clk;
 }
 EXPORT_SYMBOL_GPL(clk_get_parent);
 
@@ -3048,7 +3001,7 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 	if (!clk)
 		return 0;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	if (clk->exclusive_count)
 		clk_core_rate_unprotect(clk->core);
@@ -3059,8 +3012,6 @@ int clk_set_parent(struct clk *clk, struct clk *parent)
 	if (clk->exclusive_count)
 		clk_core_rate_protect(clk->core);
 
-	clk_prepare_unlock();
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_set_parent);
@@ -3122,7 +3073,7 @@ int clk_set_phase(struct clk *clk, int degrees)
 	if (degrees < 0)
 		degrees += 360;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	if (clk->exclusive_count)
 		clk_core_rate_unprotect(clk->core);
@@ -3132,8 +3083,6 @@ int clk_set_phase(struct clk *clk, int degrees)
 	if (clk->exclusive_count)
 		clk_core_rate_protect(clk->core);
 
-	clk_prepare_unlock();
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_set_phase);
@@ -3163,16 +3112,12 @@ static int clk_core_get_phase(struct clk_core *core)
  */
 int clk_get_phase(struct clk *clk)
 {
-	int ret;
-
 	if (!clk)
 		return 0;
 
-	clk_prepare_lock();
-	ret = clk_core_get_phase(clk->core);
-	clk_prepare_unlock();
+	guard(clk_prepare_lock)();
 
-	return ret;
+	return clk_core_get_phase(clk->core);
 }
 EXPORT_SYMBOL_GPL(clk_get_phase);
 
@@ -3292,7 +3237,7 @@ int clk_set_duty_cycle(struct clk *clk, unsigned int num, unsigned int den)
 	duty.num = num;
 	duty.den = den;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	if (clk->exclusive_count)
 		clk_core_rate_unprotect(clk->core);
@@ -3302,8 +3247,6 @@ int clk_set_duty_cycle(struct clk *clk, unsigned int num, unsigned int den)
 	if (clk->exclusive_count)
 		clk_core_rate_protect(clk->core);
 
-	clk_prepare_unlock();
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_set_duty_cycle);
@@ -3314,14 +3257,12 @@ static int clk_core_get_scaled_duty_cycle(struct clk_core *core,
 	struct clk_duty *duty = &core->duty;
 	int ret;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	ret = clk_core_update_duty_cycle_nolock(core);
 	if (!ret)
 		ret = mult_frac(scale, duty->num, duty->den);
 
-	clk_prepare_unlock();
-
 	return ret;
 }
 
@@ -3448,13 +3389,12 @@ static int clk_summary_show(struct seq_file *s, void *data)
 	if (ret)
 		return ret;
 
-	clk_prepare_lock();
-
-	for (; *lists; lists++)
-		hlist_for_each_entry(c, *lists, child_node)
-			clk_summary_show_subtree(s, c, 0);
+	scoped_guard(clk_prepare_lock) {
+		for (; *lists; lists++)
+			hlist_for_each_entry(c, *lists, child_node)
+				clk_summary_show_subtree(s, c, 0);
+	}
 
-	clk_prepare_unlock();
 	clk_pm_runtime_put_all();
 
 	return 0;
@@ -3511,18 +3451,17 @@ static int clk_dump_show(struct seq_file *s, void *data)
 
 	seq_putc(s, '{');
 
-	clk_prepare_lock();
-
-	for (; *lists; lists++) {
-		hlist_for_each_entry(c, *lists, child_node) {
-			if (!first_node)
-				seq_putc(s, ',');
-			first_node = false;
-			clk_dump_subtree(s, c, 0);
+	scoped_guard(clk_prepare_lock) {
+		for (; *lists; lists++) {
+			hlist_for_each_entry(c, *lists, child_node) {
+				if (!first_node)
+					seq_putc(s, ',');
+				first_node = false;
+				clk_dump_subtree(s, c, 0);
+			}
 		}
 	}
 
-	clk_prepare_unlock();
 	clk_pm_runtime_put_all();
 
 	seq_puts(s, "}\n");
@@ -3540,13 +3479,10 @@ DEFINE_SHOW_ATTRIBUTE(clk_dump);
 static int clk_rate_set(void *data, u64 val)
 {
 	struct clk_core *core = data;
-	int ret;
 
-	clk_prepare_lock();
-	ret = clk_core_set_rate_nolock(core, val);
-	clk_prepare_unlock();
+	guard(clk_prepare_lock)();
 
-	return ret;
+	return clk_core_set_rate_nolock(core, val);
 }
 
 #define clk_rate_mode	0644
@@ -3555,13 +3491,10 @@ static int clk_phase_set(void *data, u64 val)
 {
 	struct clk_core *core = data;
 	int degrees = do_div(val, 360);
-	int ret;
 
-	clk_prepare_lock();
-	ret = clk_core_set_phase_nolock(core, degrees);
-	clk_prepare_unlock();
+	guard(clk_prepare_lock)();
 
-	return ret;
+	return clk_core_set_phase_nolock(core, degrees);
 }
 
 #define clk_phase_mode	0644
@@ -3602,9 +3535,8 @@ static int clk_rate_get(void *data, u64 *val)
 {
 	struct clk_core *core = data;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 	*val = clk_core_get_rate_recalc(core);
-	clk_prepare_unlock();
 
 	return 0;
 }
@@ -3742,9 +3674,8 @@ static ssize_t current_parent_write(struct file *file, const char __user *ubuf,
 	if (!parent)
 		return -ENOENT;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 	err = clk_core_set_parent_nolock(core, parent);
-	clk_prepare_unlock();
 	if (err)
 		return err;
 
@@ -3776,9 +3707,8 @@ static int clk_min_rate_show(struct seq_file *s, void *data)
 	struct clk_core *core = s->private;
 	unsigned long min_rate, max_rate;
 
-	clk_prepare_lock();
-	clk_core_get_boundaries(core, &min_rate, &max_rate);
-	clk_prepare_unlock();
+	scoped_guard(clk_prepare_lock)
+		clk_core_get_boundaries(core, &min_rate, &max_rate);
 	seq_printf(s, "%lu\n", min_rate);
 
 	return 0;
@@ -3790,9 +3720,8 @@ static int clk_max_rate_show(struct seq_file *s, void *data)
 	struct clk_core *core = s->private;
 	unsigned long min_rate, max_rate;
 
-	clk_prepare_lock();
-	clk_core_get_boundaries(core, &min_rate, &max_rate);
-	clk_prepare_unlock();
+	scoped_guard(clk_prepare_lock)
+		clk_core_get_boundaries(core, &min_rate, &max_rate);
 	seq_printf(s, "%lu\n", max_rate);
 
 	return 0;
@@ -4192,9 +4121,8 @@ static int __clk_core_init(struct clk_core *core)
  */
 static void clk_core_link_consumer(struct clk_core *core, struct clk *clk)
 {
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 	hlist_add_head(&clk->clks_node, &core->clks);
-	clk_prepare_unlock();
 }
 
 /**
@@ -4648,57 +4576,52 @@ static void clk_core_evict_parent_cache(struct clk_core *core)
  */
 void clk_unregister(struct clk *clk)
 {
-	unsigned long flags;
-	const struct clk_ops *ops;
-
 	if (!clk || WARN_ON_ONCE(IS_ERR(clk)))
 		return;
 
 	clk_debug_unregister(clk->core);
 
-	clk_prepare_lock();
+	scoped_guard(clk_prepare_lock) {
+		const struct clk_ops *ops = clk->core->ops;
 
-	ops = clk->core->ops;
-	if (ops == &clk_nodrv_ops) {
-		pr_err("%s: unregistered clock: %s\n", __func__,
-		       clk->core->name);
-		clk_prepare_unlock();
-		return;
-	}
-	/*
-	 * Assign empty clock ops for consumers that might still hold
-	 * a reference to this clock.
-	 */
-	flags = clk_enable_lock();
-	clk->core->ops = &clk_nodrv_ops;
-	clk_enable_unlock(flags);
+		if (ops == &clk_nodrv_ops) {
+			pr_err("%s: unregistered clock: %s\n", __func__,
+			       clk->core->name);
+			return;
+		}
+		/*
+		 * Assign empty clock ops for consumers that might still hold
+		 * a reference to this clock.
+		 */
+		scoped_guard(clk_enable_lock)
+			clk->core->ops = &clk_nodrv_ops;
 
-	if (ops->terminate)
-		ops->terminate(clk->core->hw);
+		if (ops->terminate)
+			ops->terminate(clk->core->hw);
 
-	if (!hlist_empty(&clk->core->children)) {
-		struct clk_core *child;
-		struct hlist_node *t;
+		if (!hlist_empty(&clk->core->children)) {
+			struct clk_core *child;
+			struct hlist_node *t;
 
-		/* Reparent all children to the orphan list. */
-		hlist_for_each_entry_safe(child, t, &clk->core->children,
-					  child_node)
-			clk_core_set_parent_nolock(child, NULL);
-	}
+			/* Reparent all children to the orphan list. */
+			hlist_for_each_entry_safe(child, t, &clk->core->children,
+						  child_node)
+				clk_core_set_parent_nolock(child, NULL);
+		}
 
-	clk_core_evict_parent_cache(clk->core);
+		clk_core_evict_parent_cache(clk->core);
 
-	hash_del(&clk->core->hashtable_node);
-	hlist_del_init(&clk->core->child_node);
+		hash_del(&clk->core->hashtable_node);
+		hlist_del_init(&clk->core->child_node);
 
-	if (clk->core->prepare_count)
-		pr_warn("%s: unregistering prepared clock: %s\n",
-					__func__, clk->core->name);
+		if (clk->core->prepare_count)
+			pr_warn("%s: unregistering prepared clock: %s\n",
+				__func__, clk->core->name);
 
-	if (clk->core->protect_count)
-		pr_warn("%s: unregistering protected clock: %s\n",
-					__func__, clk->core->name);
-	clk_prepare_unlock();
+		if (clk->core->protect_count)
+			pr_warn("%s: unregistering protected clock: %s\n",
+				__func__, clk->core->name);
+	}
 
 	kref_put(&clk->core->ref, __clk_release);
 	free_clk(clk);
@@ -4840,27 +4763,25 @@ void __clk_put(struct clk *clk)
 	if (!clk || WARN_ON_ONCE(IS_ERR(clk)))
 		return;
 
-	clk_prepare_lock();
-
-	/*
-	 * Before calling clk_put, all calls to clk_rate_exclusive_get() from a
-	 * given user should be balanced with calls to clk_rate_exclusive_put()
-	 * and by that same consumer
-	 */
-	if (WARN_ON(clk->exclusive_count)) {
-		/* We voiced our concern, let's sanitize the situation */
-		clk->core->protect_count -= (clk->exclusive_count - 1);
-		clk_core_rate_unprotect(clk->core);
-		clk->exclusive_count = 0;
-	}
-
-	clk_core_unlink_consumer(clk);
+	scoped_guard(clk_prepare_lock) {
+		/*
+		 * Before calling clk_put, all calls to clk_rate_exclusive_get() from a
+		 * given user should be balanced with calls to clk_rate_exclusive_put()
+		 * and by that same consumer
+		 */
+		if (WARN_ON(clk->exclusive_count)) {
+			/* We voiced our concern, let's sanitize the situation */
+			clk->core->protect_count -= (clk->exclusive_count - 1);
+			clk_core_rate_unprotect(clk->core);
+			clk->exclusive_count = 0;
+		}
 
-	/* If we had any boundaries on that clock, let's drop them. */
-	if (clk->min_rate > 0 || clk->max_rate < ULONG_MAX)
-		clk_set_rate_range_nolock(clk, 0, ULONG_MAX);
+		clk_core_unlink_consumer(clk);
 
-	clk_prepare_unlock();
+		/* If we had any boundaries on that clock, let's drop them. */
+		if (clk->min_rate > 0 || clk->max_rate < ULONG_MAX)
+			clk_set_rate_range_nolock(clk, 0, ULONG_MAX);
+	}
 
 	owner = clk->core->owner;
 	kref_put(&clk->core->ref, __clk_release);
@@ -4894,36 +4815,34 @@ void __clk_put(struct clk *clk)
 int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 {
 	struct clk_notifier *cn;
-	int ret = -ENOMEM;
+	int ret;
 
 	if (!clk || !nb)
 		return -EINVAL;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	/* search the list of notifiers for this clk */
 	list_for_each_entry(cn, &clk_notifier_list, node)
 		if (cn->clk == clk)
-			goto found;
+			break;
 
 	/* if clk wasn't in the notifier list, allocate new clk_notifier */
-	cn = kzalloc_obj(*cn);
-	if (!cn)
-		goto out;
+	if (list_entry_is_head(cn, &clk_notifier_list, node)) {
+		cn = kzalloc_obj(*cn);
+		if (!cn)
+			return -ENOMEM;
 
-	cn->clk = clk;
-	srcu_init_notifier_head(&cn->notifier_head);
+		cn->clk = clk;
+		srcu_init_notifier_head(&cn->notifier_head);
 
-	list_add(&cn->node, &clk_notifier_list);
+		list_add(&cn->node, &clk_notifier_list);
+	}
 
-found:
 	ret = srcu_notifier_chain_register(&cn->notifier_head, nb);
 
 	clk->core->notifier_count++;
 
-out:
-	clk_prepare_unlock();
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_notifier_register);
@@ -4947,7 +4866,7 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
 	if (!clk || !nb)
 		return -EINVAL;
 
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 
 	list_for_each_entry(cn, &clk_notifier_list, node) {
 		if (cn->clk == clk) {
@@ -4965,8 +4884,6 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
 		}
 	}
 
-	clk_prepare_unlock();
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(clk_notifier_unregister);
@@ -5011,9 +4928,8 @@ EXPORT_SYMBOL_GPL(devm_clk_notifier_register);
 #ifdef CONFIG_OF
 static void clk_core_reparent_orphans(void)
 {
-	clk_prepare_lock();
+	guard(clk_prepare_lock)();
 	clk_core_reparent_orphans_nolock();
-	clk_prepare_unlock();
 }
 
 /**

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261216-clk-guard-v2-n-31fcfdd3190b

Best regards,
--  
Peng Fan <peng.fan@nxp.com>


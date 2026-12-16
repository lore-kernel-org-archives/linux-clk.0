Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413030;
	b=KRI1fL99yNx3L93PI7G+ICWhVVA1WxpJ8M9CTNTtglofkuzdKJzyIldr8kx0L3dF+IH9
	 PxeB3/xj5CjlGTIk3f9O3ZOQqcTkVSMN+YVFV8jNhGB5xYr3eGq5AEEuh6/FXGdTYKCT7
	 mo1Ddsv8BGAsUyHilx5MxNyW2i8Va34k6N8Pf/IwQbqh9pcrFNCG3lOMQcfx13ad2YvoW
	 NFd82XMNwvbgQKsnd1A85GxepcBhpnGEreRQt1Hs97ZX870Bbyb2/NdvaV2K81EkA+WQE
	 jr7vKES8AjVsvKFAs+URoqnfm3Q0kqeL4L15GStavsqDyHeCmsK/UwI7mWZe+0eJcXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413030;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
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
	bh=8HaIGtWo/0IQraiswQFlFo8vpMUMzNje4+k8C19Lqxc=;
	b=gydB7aoq/ukdNhedBkH7ZUqgfNhQD5xuoxuYKjXczCFFZxunklXI2Oo0PYoYcW7TP2Z6
	 GBSjr/Wt0xNcEK2/HP9GU+655vRLsbZLRFXY3rE36a43cZnbImBeBeUbFV/3k/Y+QGSRf
	 Ew9l9n6rtgeX9GtXx46OzKp0BjwjnO9hK7caVhoOoyLzyH6BK2477y5Dc5NdE8ewQpMuu
	 O90T+6+hVR/ZmnZKbxOTFgF2535H0VdkxNUACeCaN7TW0Xx+FoRLC/vf/Pf/P7WYMH1b0
	 18kSNB8nD/KWCNumQcGwLnrngp3PCiCE9Dt7nhqnf0XZ02HUtFm3Npwt7kh0O+JlsAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Kj8iS8l7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.50
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013050.outbound.protection.outlook.com [40.107.162.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C7E2606A321
	for <linux-clk@vger.kernel.org>; Wed, 16 Dec 2026 09:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C7E2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Kj8iS8l7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MPu0TfE96Pa2KIjA2uNDAVHFa7/tXcMvO/DTiG9PurCoM5RjzxcGiJWU9KZYLL8Ig5LOhdKV7hSETRY52WG5A7f9reACmNEaaOEZYOiN52j9sBToMKK2Ky1s44CVdnPsrAd4lkL2aiogM4lg89LBqrCFJP81bxx71JvPTBipd2QmJQiSCpuNo/puseCMK6DAhJxLRrz5brmbRmH7LlBGd4VybJ38j2TPdtt9kAD9zP4xJGHA+ha1gs4PA4gbNHm9Yqdjpb+rKEnjxXSjJhX5c1kb5nmOPPX5aO83mVnj0/D9b7u6BUyMIVWzk3YC+kOIc4q+bi1i1RYAx1tHCeGvew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8HaIGtWo/0IQraiswQFlFo8vpMUMzNje4+k8C19Lqxc=;
 b=q9nG1k1IeEySNOz3HlZSgKie65AusKh/drfbNBgOUHS26pYXfLtlFeEiA0kVaxSbAiYY+Diu0lmVxUQlKtTBF4Atz6KEhZahQVKOfSN+9s9WlT7cw7vAGW0lRcuVdqkB0MwwshkNZLADPZ7VTMwo9m5Vfhe11zaaR9/IBiLPO6r5dlmEcgX0FifzSAXIK1PxxLS5HS1RKWkcoVlLWm5Cm0WqS5cp1skYQ2ML1R/zCjrx5bKZLsN3p0bspmm/fLAcCtNLwtmPSDyOgvxjxV1uXLj65c1JskUkA+35NPH1vESNK1AT9Pq7Cr5sMGERf0sAJQkE4kQmWrLKpHcun2QYvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8HaIGtWo/0IQraiswQFlFo8vpMUMzNje4+k8C19Lqxc=;
 b=Kj8iS8l7WvItmd9TGKlpFw1K4FBn8doQTh988ppvlw0CWdrQ8elXw5NM4hdPorCtXe6d5PCstcAa9vAzOEAL/p08tjXpwJVWrP9vyOye+RMDgBz6vpDa0Ak40/6fnuCsY6GTnmDWP7fJY7kRfdammC6LAQrs+ilY0suJr32jW1YiK4XQKUIBCbMLzsH74u651wY27N4RJpsEfEgU1It0agQUaBLXOsyt69yxHPuyQHkM6HxC94csLHINb6RqOaEMTv+6xBHuaiGRVqD49mHBegQidJAbdOo6B/LbTF/bY4XUhZ83wWmYSU/iMMiELu6poq+XL7ajT2Bc/7wVWALogw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 (2603:10a6:150:32b::19) by CPHPR04MB050331.eurprd04.prod.outlook.com with
 HTTP via P2P; Wed, 16 Dec 2026 09:23:46 +0000
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa]) by GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa%3]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 09:23:46 +0000
From: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
To: Abel Vesa <abelvesa@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 3/3] clk: imx95-blk-ctl: Use pm_ptr() instead of #ifdef CONFIG_PM
Date: Wed, 16 Dec 2026 09:23:29 +0000
Message-ID: <20261216-imx95-blk-ctl-fixes-v2-3-18223aefa39f@oss.nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216-imx95-blk-ctl-fixes-v2-0-18223aefa39f@oss.nxp.com>
References: <20261216-imx95-blk-ctl-fixes-v2-0-18223aefa39f@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AM9P195CA0008.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:21f::13) To GV2PR04MB12318.eurprd04.prod.outlook.com
 (2603:10a6:150:32b::19)
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GV2PR04MB12318:EE_|CPHPR04MB050331:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9bc60ed3-1b02-4298-a822-55011214cd92
request-id: c9d7810d-72e0-49ff-e203-08df5b5648fb
X-MS-Office365-Filtering-Correlation-Id: c9d7810d-72e0-49ff-e203-08df5b5648fb
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|23010399003|1800799024|366016|11063799006|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xApoodVi3MffCUAlXK/uuncFuWgV8VonrQC68+cXRAfnBVn2XuDm375MqB7X3epXBgxqsiNEqi3GyJe3TBpSkiQjtHmO8wzRrW9dNCI6dsSz8ytENzsizfAZ7nOg9JkHGdZtSq1peL5YTxpvqVXFUi11kCnjMmgeCFK/cE2iN7FoRZIUp1aYoWeak6dOJ4q892rvKv5wizHpKPaFNap3GEQ+heM2ymUXKYFSHsH/zWfFOG201tx6bwpWtuLPDxCRieyoKIko3SsVjp+mSD1P6/Oqxrl+s0toxil8APIPq5ucJD2YAMzUO+8KooVShiqOSC+k5C+xdZGN9FZT5WFUPdUcWT0uHiXIIMb3BlV/Ui7bj/HGk5eO4fyjYxeFRSAvme5k9OvNyV5NCkGe8w3oasw93ZOZlT7A1FsnabSc2bLwlVzYM8k9MD7mqEK7ls5eQqtapKLTv1H7KQaiUP5PIOq+zacNQp2uCf0fH5vvuvH3dMNOeCQ/jStlJlUd8S45o7jUfRDhFXk7mYvm8FhYSKH982am8vrMv/Isx+gIrT/9Q6dkEGrxH1RjZsrw/ap4ycsnt3UEXV4xpIkjYZ67LZWbZwr4zdcWW+xrBhsWmwyLXUEO+yShVJ8mzCyxvFuwaJnc4EUV5e29tcrnwF6FFAG3vRnyNgaTrTsunrj3ENE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dG0rUFVnN0k3MkNqT2RLM1pBdU80ZEFLK2hBZDNaT1pLei80Zmd0VEttMTl4?=
 =?utf-8?B?S0lVQW0xYkxUTDNXS1dCZDNHc1lEVy9EZnNZbnl0SzZhVlp6VmExQm43R2pr?=
 =?utf-8?B?M1BsaThLUHVPQmh1cTE1ZVZ1QUNDNE5UWHBEZnJKaW9oSXFkVEdVS1o4d1RY?=
 =?utf-8?B?R3h3dHlYUjFUVzAyVUM0WmhTRDJkcDhDTjZ5UFFNd1luS1JwbTJJVWVDcTVa?=
 =?utf-8?B?ald4M3hCREtUMWJwVWFqaWRDZUgxT2JvaThJMVVvZExqOUNFU1YzUWdYRDVr?=
 =?utf-8?B?VmdFQjZmaTlmWFMwaUoxcFZFa3BEWExUUDVsei9oZmhmakhidnAxQ0ltL1lN?=
 =?utf-8?B?aUozSWxoWnFVazVWMHdHbDZHTTBTRGRKMHNNZ1l2ZnQwbFhjeFM3cTVzSjMr?=
 =?utf-8?B?d1o3R2cweFNrMWJYQXQ2NS8rK3lLdWJBWGg3aDVBRk5kVDZZL3Y4V0pSY3Fm?=
 =?utf-8?B?dEhWV2FHbkVvWUFmRDhSMHh6ek9WTG5xL2g1WFFNTlBNMVRpcUVyTEZvYkF3?=
 =?utf-8?B?UWJ2bmkrT29sVWJ6VTRqTUVFbzZuWlVnSi8rM0pxSkVBUmlacS9IdjB4QTRU?=
 =?utf-8?B?cWtubXpMbEViMmNNdlc4czRqR0tWUmtSd2tFSkZLL295SDNJczczZ1lSVXZ1?=
 =?utf-8?B?ZXA5NS9XbGQxb0d6M3hYQkUyaTg2dzZNaUV2WVV6dHpaRUJjeXJuT21JSm9x?=
 =?utf-8?B?djFDMG41Um5odG80eGJTeWJuQzN4RmZVempiZndQUUV1d2F4V2Yxc082dEpI?=
 =?utf-8?B?VjVwRzAvOWtmVlFYaS80WXNpUUVCQVd5VHVoNnhEcHYySGpYUGhtY3VONlhP?=
 =?utf-8?B?bHU0NFNxSE5aenZMNysyc0w2dFRlYUYvcjY5bmE5L2tYdmFpdmIxbE1jVitB?=
 =?utf-8?B?QkFNQzJJcUxJbEszZzdDc0M0YTJ3dnVSamVUb3B1ZkQwVTNIaW1pcWRxMC8y?=
 =?utf-8?B?b2hidnRqQzduNThKVHNNSE0vRmI4RWdZTTNxcGwyNWpPWlAyM3dqRTBxQlJU?=
 =?utf-8?B?NzBDb3NrVDUrSTVITHd6STlPaEtxVUJBU3ZreWhUWmtjZk53QzRkQngvblRm?=
 =?utf-8?B?Wkd0Mk1KSGY5aFRva2FOaTZUdjAxeTFRbjFVTGIxbFladHp0QWE2MTVOTGpW?=
 =?utf-8?B?eEJnai9qNmEzN0ZFZEY5eWJWSGRTVFRPeDJCTXZRbWtPcE5rMmZIdGlXM2N6?=
 =?utf-8?B?cXZyZVowL0dmZDcxUGg2ZUNUZUp1cjNLN1JRTFZhQTJQS3JHQmlBMVk3UlpB?=
 =?utf-8?B?YkdpWFo5WEg5TTBPdXp6UCtWM2Uxd1VTaFlSTVNxdWFNRUlBQmZMV2tDVmJO?=
 =?utf-8?B?M01aQmpiV3A3c3NRMjRGcllQUUg3VHZEOWl2Qkpmc3IweFZkMmFTem9Fcnl0?=
 =?utf-8?B?eHVrRGlDSUFlQ0ZCWlJIZ29TNkUvSVQwMCtmT3V3N0x3c1NQSFIyeEZUcGNk?=
 =?utf-8?B?ZGFZOVdxTVZ3dUVaRFU0U0ptS2dDc25nekQ0WUtLQ0JlMkRLZ1BocENyWGlO?=
 =?utf-8?B?bXBTNURtZ0ptY0hMTVo0SDkvQXpyTmQyb2o1N3pVcW5lL1lmdFlZZUdYVGoz?=
 =?utf-8?B?WEU3TENNbDVkRnA5NTFLczVBRTF1blRZaDJ3VmpwRm9GVWdqclZtNS8vc2V3?=
 =?utf-8?B?STdwbklrTUMwOExSRkcyVkdpNUQxRzV2NDdZazhkanhwVnVKdG1Mczg3bXRZ?=
 =?utf-8?B?cHdCakU0dmdMQTgyMG1hSnNwblFpTEY2bG5Kc1ZjSFdLV2h4c1NGZklYMUlB?=
 =?utf-8?B?NWkrTWF2RWo3RHBlVi9uR2xORkJZVlRVeXlPbDFYa3dEZnhLenFyS3FxcGFK?=
 =?utf-8?B?bkpCallmK1lBVGN3d1VHSE5CVk9zU0hsMTJ6emlIR0NONlhEY3BSdFdhZE0r?=
 =?utf-8?B?WmY1U1BDYzlSZ3BWNnQxd0poWUlRVUIxRHFmZTRBRHhodDhPa3Y4SlJKbEJ2?=
 =?utf-8?B?b1VkWEpmQXVmNVdmK1dQUU8xeTVuMUhOZnhlTFBhNHZ4SUxUK28zZDR2NUZQ?=
 =?utf-8?B?akFtK29TNVYzcHMrN3R5OHZVSVg3aGc4c1lublhZTUFqYnBRQVVrNXBpMDJa?=
 =?utf-8?B?NDd0b2RFRjVDbzdTMG5IanJzRFF0T0l6cVYzY09aYUk5cTVuOXlrWUsrL1Nu?=
 =?utf-8?B?QWNGdXdNbkowY0x1YWZTTmN4bm1INXV3MkFBOU5LSzVZVG5DTlZVWktwWCtU?=
 =?utf-8?B?YmlVWUpwZERHSGpaQ2QrU1RZTzZ4OVdmL1FrR205Nml5WSt0MG1vVUJBMGZv?=
 =?utf-8?B?UmF0ZkhFU2tjdWJicngwTkdjUzcvL1Z3VzlNQ1pyREozRU1hK0J5WjlJWmIy?=
 =?utf-8?B?aVdUbkorcnVacTE3Y0dZRWpId1ljRytNNnFaZGo2NE5wUDMrNHJBNEQzMzVV?=
 =?utf-8?Q?AR8kusHm4M1iIRNg=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9d7810d-72e0-49ff-e203-08df5b5648fb
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12318.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:23:46.0710
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l1gWTSEZ1a6CXEc4VzaKZ75aorHRS3M8lWYFifvdHQio0F9Zi/U6KT4OlPm7OcqZjQW0JWhcF5pbpJPQnADkUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPHPR04MB050331

The PM callbacks are guarded by #ifdef CONFIG_PM and CONFIG_PM_SLEEP, so
they are not even compile-tested when power management is disabled.

Remove the #ifdefs, switch to RUNTIME_PM_OPS(), SYSTEM_SLEEP_PM_OPS()
and LATE_SYSTEM_SLEEP_PM_OPS() and reference the PM ops with pm_ptr(),
so that the compiler drops the unused callbacks instead.

No functional change.

Signed-off-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
---
 drivers/clk/imx/clk-imx95-blk-ctl.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/imx/clk-imx95-blk-ctl.c b/drivers/clk/imx/clk-imx95-blk-ctl.c
index fec65ca86576d..cea5f23765661 100644
--- a/drivers/clk/imx/clk-imx95-blk-ctl.c
+++ b/drivers/clk/imx/clk-imx95-blk-ctl.c
@@ -486,7 +486,6 @@ static int imx95_bc_probe(struct platform_device *pdev)
 	return ret;
 }
 
-#ifdef CONFIG_PM
 /*
  * Don't take prepare_lock here: the clk core waits for runtime PM transitions
  * of this device with prepare_lock held. The APB clock is prepared at probe and
@@ -518,9 +517,7 @@ static int imx95_bc_runtime_resume(struct device *dev)
 
 	return 0;
 }
-#endif
 
-#ifdef CONFIG_PM_SLEEP
 static bool imx95_bc_rpm_enabled(struct imx95_blk_ctl *bc)
 {
 	return bc->pdata && bc->pdata->rpm_enabled;
@@ -596,12 +593,11 @@ static int imx95_bc_resume_early(struct device *dev)
 
 	return ret ? ret : rpm_ret;
 }
-#endif
 
 static const struct dev_pm_ops imx95_bc_pm_ops = {
-	SET_RUNTIME_PM_OPS(imx95_bc_runtime_suspend, imx95_bc_runtime_resume, NULL)
-	SET_SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend, imx95_bc_resume)
-	SET_LATE_SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend_late, imx95_bc_resume_early)
+	RUNTIME_PM_OPS(imx95_bc_runtime_suspend, imx95_bc_runtime_resume, NULL)
+	SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend, imx95_bc_resume)
+	LATE_SYSTEM_SLEEP_PM_OPS(imx95_bc_suspend_late, imx95_bc_resume_early)
 };
 
 static const struct of_device_id imx95_bc_of_match[] = {
@@ -623,7 +619,7 @@ static struct platform_driver imx95_bc_driver = {
 	.driver = {
 		.name = "imx95-blk-ctl",
 		.of_match_table = imx95_bc_of_match,
-		.pm = &imx95_bc_pm_ops,
+		.pm = pm_ptr(&imx95_bc_pm_ops),
 	},
 };
 module_platform_driver(imx95_bc_driver);

-- 
2.53.0

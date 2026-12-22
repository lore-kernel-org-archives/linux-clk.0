Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797943298;
	b=cYfUNvwTQZlM/ZNbZaXVeyV0YeAeo2rdMzS04YPzn2GcZyZcJ68vGw44aOO/FOGSt6EY
	 nR61Fo2cQOCp1pMyGZpuEQ3D0ya9sEDULCnPZpmJRXFUwmusBrg2nWzQfyXLQ/BeF4TOd
	 6pXAL89gF63dqj+7O1BKe5uK16VImUbY6J/0SIRz2GgNNPqU24dHn9Pw0Di5Hzls3BbxS
	 mWP27a9ElzqkbB0X8MojnYvygWQLIIO2N+GgPzUsyB2ZFyzvtHXwqHDX8nfb0mTgzhzt5
	 YKlmDNUFJJX1diBE3wQkAeUu63W2jiIEzhT62kEvAOJ6xuIVULDVzVF+PmL+ZZ6P5Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943298;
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
	bh=UW3LXCRi9H15PWN31DyzTF/pSqCX4OD634eveub+rnw=;
	b=W0yK5Xm1oyUGdOffudw8ucTaD0Pf68TfVblSV3DminiXq4TXkwBcSRRhQGq04JvbleGM
	 z69Zpvc86dJCuBXzoR4NtTqmJ9NUzCqAr46HFyQleTKB+APeOJ4pqr0FCy1ysPVs3tght
	 CHA6prUTdXd3Lex7Wq8XNifHaZtbkX3TzDDH2/8mU6AcQpJI16zZ96RiQ06jvQZQfBTdn
	 FFf34v8Z/hor9pV+pnVAkRuiELZAcrrM0ORTIpALfM2XpsMUNGSzNZN2QoW9DeGsDIItw
	 dEFfmhgwoR1oV8AOBgguajjN9d5aEh2IlTZYnSoa5UQGezUC9AOtTQTgis2yFN8rhGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=oxzkX3bP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.28
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011028.outbound.protection.outlook.com [40.107.74.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFC9606A31A;
	Tue, 22 Dec 2026 12:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=oxzkX3bP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xOnZ041IA2NeUXsJQbz1OnJi0aJPpyTGyjV8+T6vWvdaqwLwuCRs3jBZKfwn+ean/4Y+47a6zEgrIQE24WRCTZiZgWbQmOustUp6VWQjxBlN4LMRMbfCn7gDhtpYVByVWgtJjKn4DRcRamqqPD+NY/E77EjwLu2DA+MQCdapYAvtJ6EteFHjDHtcTg0qPXz4/uU21xmQQuLUjJgaTRRu/eiky1khGlCC5l5Re5xfNiddI6BAssdwFXAxjEw1vMd74hgvFhBLZgp2rodw1hbROISHEya6KtXX74JqzVAqxIPdKCOxU+0Ni+DmcKA8wX7+rjlynaHUgJ1kgYemCOsBxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UW3LXCRi9H15PWN31DyzTF/pSqCX4OD634eveub+rnw=;
 b=wqvgs6LHtr5xyRyuNnPceEuGairKEA6AC/r4o7m5ekyT4OQlyiayAMUo0GWOn1n7gpIb65goTEqPvM4JKr1Nx2cnLvvP+K5pC22Q0gwqHfFntFHs8ZhTIG8a7jFWKG+MB1shyCz2exo75TiYMfGSxHVmKWgDfBNZb6bhsKF8v2ulzEdEnQqJbizqO+JbxQAGVM4LZ5fakhoMf2790dIkByBNrF5V6HFfMpwpYrE5PtaArTM49ywLvrzr1nDuI1Scrafpei8huOyiJjy0GjEAqxYyLTb6p3/SJxGnEKJ0pX4g2CWf33/ihEjvHj3co/Y+y538LVrDowO6taiFpi4ejg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UW3LXCRi9H15PWN31DyzTF/pSqCX4OD634eveub+rnw=;
 b=oxzkX3bPc5/FXSMv9dWRxTq7Yxr3HmZ4gKPWYlDki1uApSfdnXMX6oir2Msf2LxZcVGlIHA+c7zfJBfsBg5C7OSotr5R/dCNXXop2WPQvCC6GnN+HiAS2GIbhgqTe+QJ8SClVNv7TC4AKTbnr/aGyRoVcyaf4kQyWU6W8OSZ8OI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 (2603:1096:405:1a1::11) by OSCPR01MB16478.jpnprd01.prod.outlook.com
 (2603:1096:604:434::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:41:35 +0000
Received: from TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4]) by TYYPR01MB15118.jpnprd01.prod.outlook.com
 ([fe80::1116:d56:8164:63b4%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:41:35 +0000
Message-ID: <30671057-13d6-4891-8377-a3ee8b4e6d9e@renesas.com>
Date: Tue, 22 Dec 2026 12:41:25 +0000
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
Content-Language: en-US
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
In-Reply-To: <TYYPR01MB66037BE79BE8E868EA3C33C28658A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA3P292CA0021.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:47::14) To TYYPR01MB15118.jpnprd01.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: TYYPR01MB15118:EE_|OSCPR01MB16478:EE_
X-MS-Office365-Filtering-Correlation-Id: fe11a597-3ffe-4453-6c1c-08df6028e9d9
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261009223027099003|261022105027099003|261021121427099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	An87rUj3AGLPrWaYZpO1fHHZ1QjLufLBDFDmENi6KmmLWKFoNVXsaVjEVMVCddoMVhssWA8nltYwlNA5IzkKsn4WbxOZ5H19LuMerxcgrI/0uKR4P+zl+mIOVsRv4iFK+6T3g23zHLutTBxtZ97mPM7WS2+8KUwvUZfYrNyAeiRI46916fRBYCHLrSJk7sPzQ0THo3iJag3WdNudgW8vIQpIU3QdE7qgYGYOF3VVoVadeR0gWVzDe2aDZ/KqAJjLDqyrdnH6ytRjEkw4JmGWo57vW3uPxK50+YCnjVWGT29JRJT0sitOIu8W89JIGg2hygRE3L2vHyrtQ3fcT4JM3v9JxQFM/yAcIxOYcHLD/PUynBhuacSVwoDhyyY5DzOegQY1zlGRTZnEW6ZFN35yGuWgAzADV9Hj1fA1PjF+SjiioC2WG5jCcVficGZUkUXBclrKHt0R2q83xaLsWL+TJUkkmjtQlak72vMt0+iLjGCN8WJiJJaPTPQbcyp9uUhOZC6qEvDRNN96a+7rkQfDr3CznJclJg6RURNyPRrpnJlNRVCtL5IQDn8HnbMsmAVHPqbejD0aNU/wdXtiMFO+INrgb2BTqVrBuIzHeY0V4jHKhWM0oGXstHVaLGu31e6bGqdSdA3ePsRilvE9BCAtpywlmTp0P5Uoyp49nEBk+Yc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB15118.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261022105027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cXlYSnpva2l0WVMxeklCakMrRHZEWndIYmx3ZVBnYUVjK0xkN0U5R0phMFBF?=
 =?utf-8?B?SHk0bG41V2FwVkdjc2UrN082TVVvbUJQQTR6ejRPaVI4V1YwMFVIcEU0TVJY?=
 =?utf-8?B?b2hySHpOQlI2WHlKZ3lKZEZrTkcwUHZDeHRmWHZBNFF3VmlsQnU3M0YvRlVD?=
 =?utf-8?B?M1ZWU205Mm9DKythNkJUSm5mWERiZmVrSGROSDJKc1pVc3lCQkcraGZOZjdx?=
 =?utf-8?B?YjJEWWtrTndrdmdINW1DdmtjUUN2QzIrbHhialN2WlFyVG93RGNGMmRiMVBN?=
 =?utf-8?B?aG5tMXJ6T0Y4R0daS2FTQ2N2bEF1cUpyY2dPS0R2b0JaZFRIYVZMYmxmZnFp?=
 =?utf-8?B?czdEL0sxdHpMSjFMYUdxeWl4clVLN0FONDNPd0JPNkRMMElsSTFIRnRjQ0xS?=
 =?utf-8?B?L01zV2s1TWJJT0hoYXdicjljQy9PZFArQmR6T1h5bHhrY3BuanRza2FaVUJG?=
 =?utf-8?B?M2dQOWV0QnB0SEN0dHcySkhqdHpkalVEOEtZMkN5S3JHSlhaMzZ1RmtyanVv?=
 =?utf-8?B?U3lKUU83d1RvcGNPa09mbzVocWxOV2w1Nk1TWUJCcXBCWkR5eFZKa05sSk1x?=
 =?utf-8?B?VTFaRWk4MkhuVFpaM2U4SUVZZ25RemNoZ2ZGRGZsTVhhcCtFaDlBbE4rYnVT?=
 =?utf-8?B?YzY2ZW5hWUlPZTlvenNYSDFHM3lCUytaNEtHNnA0U2xIY2Nua1Q2M2NMTmJK?=
 =?utf-8?B?RGN5c0xraHFhNWR3aDRoN2Y2Z3dpVjVBN1dBMEVYaGhNbldqMzN2WUpyRkdM?=
 =?utf-8?B?MTlLOElkZTA1bmpFYzdPVWtPd25XNlhzNXN4ajVkNDFkWGozRlQxaEppYS9K?=
 =?utf-8?B?QS9DYkZ1dm1pN2lyVUJxTGZHN3Q1cTZMRGttMGdtRmVmMXlObzQ0RFBNRU42?=
 =?utf-8?B?Ym0zSVRwZldJWkpGQkg0MUN3azBqcUlmZGQ5c2g3MFdBSitVODN1QVpuSURX?=
 =?utf-8?B?U3RhdCtleFpJeHFaUDh4cFlEZEs3TnEyeXBERSs0U1IwWWp3anV5MXgzWll6?=
 =?utf-8?B?R0llekMvSFFHdDB1TXhzdk1Yb0RZemdoQ01ocVZVTVRidU8rc1BmbE9BU0x5?=
 =?utf-8?B?Z25nR2lIMmg1WUU3S2ZQSmQzdVRwWlVBYWRFbmZyRkE3bzR6WWRTTmg1T3Vi?=
 =?utf-8?B?Z3I1RDhRVkk0Nk4wODFJQnE4VWl3Yi9JMklZSjMydjVsOFVlZEo3NU5FdzdU?=
 =?utf-8?B?OFg3cVZTeTE1akN5eUhUbDVHdm9weTlrN1JoMzhVUVlDSThoYU05Qm9OZzNx?=
 =?utf-8?B?dWtNQSs0ZmI5VGprNEs2ZDllempjUjR4YWlUeDZubEExUG9TdVp3NStqWmtm?=
 =?utf-8?B?ZXlVS2Vza0FBWUdBRzBCRWJ5a1hYa3lwZWVLclBzSUVJRWxzT1dGNjIxa3FT?=
 =?utf-8?B?UUE5TUh1RG5NTExIVlpmd1hmY1JjMjc5WW5WRVI0VW5vSzNaUlhaR2tEUmVE?=
 =?utf-8?B?QllCWkRvZmNiNzR0S29yWlNJR09GQ1dXQWtQK3p1SHVCdGRiVkp2ZVFnandY?=
 =?utf-8?B?L2lSa0cyMlUxd1Nnc09ieGlrZG9FdHhxcDIzYTQwZWQ5U0MvWWNPckVzbFFw?=
 =?utf-8?B?ME1yNEZtSnl3ZmhlVlJuYnRPdHovbWVtMjRLMDk3VlJ5dWZlUTBWQmU4cmk0?=
 =?utf-8?B?cDlWV0xkUWVRRTROWFA5WEIwOWUyYnFVT01ENEZCb0hNekVJWmJVY2FFYWRP?=
 =?utf-8?B?ZWYvRmt2a2JBUU52U0R2eXJlbXhxaS9Ed0lrK0MwdUtERlRIU2RDYXpnV2Jo?=
 =?utf-8?B?S0RVMm1NQ0tmNG44UXZHRE50YlJUeGNka2IvVU5YTDA4aU1hTWZ6ekRuY2Mz?=
 =?utf-8?B?eWxKWE43eEgzdmhadW5ZVitYckt4b2xPWmZ5WCtpWEJHS0RWRVZraXdONlpi?=
 =?utf-8?B?ZVFUcVg1ZHVMa2RYR2lYZVZhSUlDYWR1c1Z4aGtIbXYybWluUFc0K3dPN0RT?=
 =?utf-8?B?eXQzM0Zpd2pRUUIvU2QvRnZYUEJZMGYrb1YzWG1kcHBNcnNkMDUyakxoelpH?=
 =?utf-8?B?QjdKc1VTWUE4QmxiRzNQMkhKKzZsSTJCUGJYdC84Y2FsLzMzRlNscnR3N3BE?=
 =?utf-8?B?VDE4K240anZRNUk1d0svQ0l5NFlsQ1dwbmZrUzA4QkFJdkIrcyszcGFWTUFK?=
 =?utf-8?B?UmY3ZFcyZVhnYUsvTytwYkVOWHkxZjJWYm1tSUlCRVdlYVE5YkI4RHNkTW8z?=
 =?utf-8?B?TVJ4d2pvWFBKeFliUzRJUFo0VExacStvQVVYTm9OM2U0UkloRWZPNm8zUlJh?=
 =?utf-8?B?d2E0NmN2UU83dzN3WVBvK2F1Q0pUandlMjhiVU55Rm1sSEVCTkJzbUVwRHN1?=
 =?utf-8?B?cjdwYVJvUEF3dTVwQ2FWTkpyditkUHBLd0pwODNVZEdXVDRtZTlBdmhaY1hX?=
 =?utf-8?Q?4O+avzpPRrj4v1a0=3D?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe11a597-3ffe-4453-6c1c-08df6028e9d9
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB15118.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:41:35.2206
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2XesgBXeNEQeZl7bs/bhExP9UkxtmN60Uv8hXdk/Ufi7XhTW6ppngortIfV3Gw2oCx1Aj9tsiNLxHJuVsDesZi7RpK8HgF5U+oacm+21KLQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB16478

Hi Biju, Prabhakar,

Thank you for the review!

On 12/22/2026 12:18 PM, Biju Das wrote:
> Hi Prabhakar,
> 
>> -----Original Message-----
>> From: Lad, Prabhakar <prabhakar.csengg@gmail.com>
>> Sent: 22 December 2026 12:07
>> Subject: Re: [PATCH 3/7] media: dt-bindings: renesas,rzg2l-cru: Document Renesas RZ/G3L CRU block
>>
>> Hi Diogo,
>>
>> On Wed, Dec 16, 2026 at 11:43 AM Diogo Ivo <diogo.ivo.sx@renesas.com> wrote:
>>>
>>> Document the CRU IP found in Renesas RZ/G3L SoC.
>>>
>>> The CRU block found on the Renesas RZ/G3L is compatible with the one
>>> found on the RZ/G3E.
>>>
>>> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
>>> ---
>>>   Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml | 3
>>> +++
>>>   1 file changed, 3 insertions(+)
>>>
>>> diff --git
>>> a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
>>> b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
>>> index 47e18690fa57..8ad70cceb261 100644
>>> --- a/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
>>> +++ b/Documentation/devicetree/bindings/media/renesas,rzg2l-cru.yaml
>>> @@ -24,6 +24,9 @@ properties:
>>>                 - renesas,r9a07g044-cru       # RZ/G2{L,LC}
>>>                 - renesas,r9a07g054-cru       # RZ/V2L
>>>             - const: renesas,rzg2l-cru
>>> +      - items:
>>> +          - const: renesas,r9a08g046-cru    # RZ/G3L
>>> +          - const: renesas,r9a09g047-cru
>> On the G3L there is an extra bit CRUm_ICnDTVP[420UVIS] which is not present in G3E. This is fine
>> as long as that is handled appropriately.
> 
> Does it mean, it needs it's own device data to handle this difference? In this case
> Does fallback applies here?

The CRUm_ICnDTVP[420UVIS] bit is a new feature in the RZ/G3L that allows 
us to control the stride of the CbCr plane in separated YUV420 mode. If 
the bit is left at its reset value of 0 the behaviour of the RZ/G3L is 
exactly the same as that of the RZ/G3E, which is a stride of AMnIS.ISx2.

What this bit adds is the option of having a stride of AMnIS.ISx1 if we
set it to 1. This effectively makes RZ/G3L a superset of RZ/G3E, and
I believe a fallback is in order here. If in the future we want to add 
support for this new feature we simply match against the specific 
"renesas,r9a08g046-cru" compatible and add the support.

Best regards,
Diogo

> Cheers,
> Biju


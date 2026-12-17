Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797474589;
	b=rokhV7DvKdOBxPoEPl/2t7XNWYJ2RKRVgBFiRG8RHTTPK3auoEm4PMUA79sK9S6xFY15
	 URnRSfGeMHH5Jsbg1R8W0uvIThtwm9ANYni8kgYjcdrf0h8SMLAWla4tsO7KEMpFFCmXC
	 PZk8zGwgklP4s+NKS0wEVwo3ArjJetiheJcSy3OPVyqrNwc6kpqCwQ9UJy9LNRmOilzck
	 RdF0RUMdPjAd49+RVOB7hgXyvwMOdNwATtAnAO6bplHLrPMMDmLreXdf1iJkJDtaemk+P
	 GAeknLQTTNPiyFuwNjetQPLm6Kon3iro7Q4jGAJF5FCIGSBuy6zJRa69sZwcnCDAs5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474589;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-CACHE:X-CID-P-RULE:
	 X-CID-O-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:
	 X-UUID:Received:Received:Received:DKIM-Signature:Received:Received:
	 From:To:CC:Subject:Thread-Topic:Thread-Index:
	 Disposition-Notification-To:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=hnQtRhBVRID+XGd26F7tCL9qKOH1XE7ZFksKdllJ83A=;
	b=yQSq67dl3JQs9dxIHeEQgA5qRgXSVFrHZ6BMmhA6MzSFrvn/EAhdehrRtVosqYxJFi6n
	 W0M+RSOSpkDThyJwO3bJNpdwOxNOnoMcUgJaL6hKJkeSUrILjQFA1bvsLArTBqg+XIWWj
	 41qTPmJhbnXcHgLoR7FToeAwdB/3zcJRepSiPwPsotpg2o1hHSCTGN0/j3ZvjTaagr/HR
	 AOQ0B5GMkvRfHCE7W2Wt+2lbuovHL4mRuHUJhvYVz7awPNPzRYD9tmxrBPtb5KEbR9sv5
	 ebcel+wpwYWneLgMSHVC2xorapwp5h9/JZQnglZUZUTdG/AlgfTrB86QIR+H67YuzdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="s/gpt9jc";
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=FDxQ3Kpx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF66A606A31D;
	Thu, 17 Dec 2026 02:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF66A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=s/gpt9jc;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=FDxQ3Kpx
X-UUID: b74d0b1ef9c111f1b9cf3d4034dccee2-20261217
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=hnQtRhBVRID+XGd26F7tCL9qKOH1XE7ZFksKdllJ83A=;
	b=s/gpt9jcglO9Xf6URYo0L2SgAmMoxmH0GmOii6fH4ojO13wOLbz/NJhCZxsqI9wpN7G4utt6Yc4oIM15Q237Dxfhn0alvBVwECI1szREfySR5wDSZTGR8604vraxH4InA9dwix1V4eH8IJqGP9w7VKTJZmHJKIt9klhr2A/3MHE=;
X-CID-CACHE: Type:Local,Time:202612171024+08,HitQuantity:1
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:21784ab7-6d7f-4c5a-ba57-709d6d23d0b9,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:04327acd-73b8-42b5-88b4-f4c4c6e980de,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b74d0b1ef9c111f1b9cf3d4034dccee2-20261217
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw01.mediatek.com
	(envelope-from <echo.zhang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1500679570; Thu, 17 Dec 2026 10:29:42 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 10:29:41 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 17 Dec 2026 10:29:41 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aCXDkKXhd9E44zgIAy0BoNIYEfkIivD6ogUkbNDgxCK070eSMLJAY91iUuUhaLzWUC8+jEwp2Ao2Rx0NZuYuyHjq6/q8nmoAP5P0tDZg7I+eCw2ia0+ohMOinyd2c5Mi3u+eYkvWN14mESRMu/R1dxj3GWLD6FIrnqlNIMURj+22nbXp2O2HVcBJIsyNcce2vigf05tGbMaYzt2/9+hUV0D54bH291Qb8vAgwVwiJWJQqSexEH7ByG0b4nTTMK65NVDmjZzfSVY1+/7MfPlXcFYyJXvAprfrWkT6UdW2vNqytaGgHaZgNc1MDGYKyYhwRRT2AfDbIa55hoo1P82u3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hnQtRhBVRID+XGd26F7tCL9qKOH1XE7ZFksKdllJ83A=;
 b=qhL/QywvNJ7KSSi06vofGJqFWR7tl88InfPlA7y+Ai/NQSTmIVwZkK9WwZGSv9NoSz4e9+gEWr8Mc1rb8pZnekyMZFDr/YwOPkopwm8+qO2baOzfHXZixfFdRgEjh8hp2IZXoUG691X5VRnUvcMiUeZ5NHSC8rykXkAjB7L4i8flrsPgDSKp294UzSsf8ZXUG+wrKYZZfxq0gLif07UpkCp22AvQIyziqwaFDgUkQ1w+ZKyGO/YHAvV4X/n24HUniAsYlYIcAJhUBd4rnh6BE1UMVKY0XZprFw2zV4SA5rpBzgNtD4fl1Y9eOPS8xtm6zaA57mO8jDjv58G7BdFvPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hnQtRhBVRID+XGd26F7tCL9qKOH1XE7ZFksKdllJ83A=;
 b=FDxQ3Kpx4CQ9QojfNCbhb2ZoyTZA80dxffPJYicJlVY+ZArSPLchYHkT17OihT7etWHD/W4Seu+LWVBq8x3KLcDFqIFCmk51KL3neuCiz/O3J95uTxtjCG8uj44OAPv3hHktv3JBxwWf10oyBeJtwPo/Rdm9uQxwSMxf7UXLEmk=
Received: from TYSPR03MB7823.apcprd03.prod.outlook.com (2603:1096:400:480::6)
 by KL1PR03MB7368.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 02:29:36 +0000
Received: from TYSPR03MB7823.apcprd03.prod.outlook.com
 ([fe80::d47e:c3ef:770b:7bd7]) by TYSPR03MB7823.apcprd03.prod.outlook.com
 ([fe80::d47e:c3ef:770b:7bd7%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 02:29:36 +0000
From: =?utf-8?B?RWNobyBaaGFuZyAo5byg546JKQ==?= <Echo.Zhang@mediatek.com>
To: "rva333@protonmail.com" <rva333@protonmail.com>
CC: "robh@kernel.org" <robh@kernel.org>, "justinstitt@google.com"
	<justinstitt@google.com>, "llvm@lists.linux.dev" <llvm@lists.linux.dev>,
	=?utf-8?B?TWluZy1GYW4gQ2hlbiAo6Zmz5piO5rGOKQ==?=
	<Ming-Fan.Chen@mediatek.com>, =?utf-8?B?S3lyaWUgV3UgKOWQtOaZlyk=?=
	<Kyrie.Wu@mediatek.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "nathan@kernel.org" <nathan@kernel.org>,
	"bmasney+clk@redhat.com" <bmasney+clk@redhat.com>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"jbrunet+clk@baylibre.com" <jbrunet+clk@baylibre.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, "ndesaulniers@google.com"
	<ndesaulniers@google.com>, "morbo@google.com" <morbo@google.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "sboyd@kernel.org" <sboyd@kernel.org>,
	"linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>
Subject: Re: [PATCH 4/7] soc: mediatek: mmdvfs: add VCP backend
Thread-Topic: [PATCH 4/7] soc: mediatek: mmdvfs: add VCP backend
Thread-Index: AQHdfKJj9hR096u0pEC2G0gi+0l2Lrc+d3WAgCIsL4A=
Date: Thu, 17 Dec 2026 02:29:36 +0000
Message-ID: <e5821bbb3c1ce0f2f863407e86d967950b9151f5.camel@mediatek.com>
References: <20261125060037.649659-1-echo.zhang@mediatek.com>
	 <20261125060037.649659-5-echo.zhang@mediatek.com>
	 <qeucziSyhF2pTX6WmMWtCC6hbkD8BswMX4f-7Z5uWErS2OSaeHCBs9zq4xay6j24-RAdQuYERZCgItKMSJLwmbFxY_LslGm3K3mvjdqiKRI=@protonmail.com>
In-Reply-To: <qeucziSyhF2pTX6WmMWtCC6hbkD8BswMX4f-7Z5uWErS2OSaeHCBs9zq4xay6j24-RAdQuYERZCgItKMSJLwmbFxY_LslGm3K3mvjdqiKRI=@protonmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: TYSPR03MB7823:EE_|KL1PR03MB7368:EE_
x-ms-publictraffictype: Email
client-request-id: 0ef16f05-7479-4fe4-a4bc-37d708cea164
request-id: 674d726c-cac3-4817-b9c3-08df5be597f1
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|7416014|376014|18092099006|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261102123227099003|261102130727099003|261009223327099003|261009220027099003|261009223027099003|261009221727099003|261009221227099003|56012099006|11063799006|4143699003|3023799007;
x-microsoft-antispam-message-info: G77mEj1FL78hRFk9nlF9Toj2eYoxe4TI3+eWbrTWbBYdOavpaZ3Zy002xRA7C7m+4RMiiQkqaR+FAkmhQhqNQxwX9cPUukZWBYM6uXq95vQ65EM67QVqofVV8+J/J2zJ3RyXgJKQG+3Vn1Tw6J9Fmy+LAqkT68dkzHesDX477UHZJ0AhoFMsu/lUk/G+iLhVMm+/++t4TA7wfDR5Uu571OfbQuDBFBrXZbdZ5ujqtzCzWMKImWHDIWkz+ApqoiSEJtB2+OQhXyzvencviq7DxF4GjpeQ77Z1eVHc26XjBRvw1EaLRbQPPBNhRcpR5rVhGHbF2CykCfbUDxYgutmTq5PKDgeJKcHdLDUOrc18ECjiaiPHM/4okpLVxloME4lroGs9s/5dpRU7sQ5PRRPNNn9rhJgT/B/Urer9HLDQiVfcvdaMrCXgxk9NHFEHxxVLfhhbrsz4N56pCxB7GTYB4JJhEKrpw+XQD3nbkzs2rSgNAQMF11SYZ8AlL8tfOITXZgnDbR+fBGzZ2yLsir1shXgcknnXUXRaXOhobmkbuaFvXy/mMphuGaQCpcx481mgewWKH4/maWYyoh7ix2Z20DeWwNh4h5knqVimd7qQQXBuXY3eyEQ3+Fd/wv1jsC86Gp5MBePbiHwqIHV3alx4T/TQDnLJgvm7N87HUIbG5eI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(376014)(18092099006)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261102123227099003)(261102130727099003)(261009223327099003)(261009220027099003)(261009223027099003)(261009221727099003)(261009221227099003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?THpqK3pVZUNCTFBhV240VTJ4VXAyRTZBNWk5bVE3SXpWaWRubEJzNDB2NzhQ?=
 =?utf-8?B?bno4U1ZtbFRLZHY4aGZmYm1CUE5qVm5TYUtXVWQzNVBKOEpseTdSREN6Q1c5?=
 =?utf-8?B?MkttK21kYWxqcTh2VjVHVzNHSnh6YVFib1UyRTBIS0JuVFBoNnZHTjdrNjFo?=
 =?utf-8?B?U1hGenNjK0xYcnhEb1lzT3gxcGVHTVFkVEw3cEFXUzNNM3A1SzJ4NXlkNmg2?=
 =?utf-8?B?K1dYUTJjdDlMRk9USkg5ZmdEazNsVGplY2JPT0RDQW9qZFU4T0NaM2Zia2NF?=
 =?utf-8?B?TVZQZFJzR211QW0rMzEvZDR3N2ZnaS9kbnZGT0JoMElVUVlvTHR4dG9Ca2l3?=
 =?utf-8?B?bE94a1A0dloycys5d0t4ZGRKa2IvanFhVnV1ekFadDJ1SFRYdTN2MGZKU1RV?=
 =?utf-8?B?QndwQkt1a3JEU2pJcHFRTzA3RHJoYVU2SDVTS3BsUzdVVWc4dG5IOEJtSW9P?=
 =?utf-8?B?Q1p2TjFhZ29yU0ViTEpmNU5PK0FMMTBEbW9oSkxJa1p2dU5LU3p6OHkraDhP?=
 =?utf-8?B?RzI0aUptYTVEOFYySFNwa3BBeGxRVlo0MGFzdGliT2EzeEpZWWRDemc5L0ZQ?=
 =?utf-8?B?c3NJajNEZ1BoY1dGMHFISmd2aE1kUnlQRnArdkRNZ3pyV3oxeVltWSswbVN5?=
 =?utf-8?B?UTdkY3l4RmI4d2RhcEhBdTB1MDlwR0J3elJtN0hRazlvd3VWZmNIOHJDOUM1?=
 =?utf-8?B?N1BSZWFaQXBES1lPTnRucy9wOHZkNENnMGMydmJiRGhLL1dZOHFiNkM5TEJ3?=
 =?utf-8?B?enBQbUVuY2JCU0RpR3ZFc0ZKTUtxZFpsK0w2VjM2RVhqZm1Ic1dmVGpFSU9q?=
 =?utf-8?B?cHNXTDZCTXd3OHNSMHk3cXRmRVR2VDQ2ZzdtTUFCaXZXbVo4dEFlU3RKRWgw?=
 =?utf-8?B?VmdjbmVPR3FPcnUwaEZPN1RXSWpUUk5mOXFPMTh1QWpFVng5ZitLZ2ZXc2pO?=
 =?utf-8?B?Ny80eDl0YzFUNGk2RVB4WDJrcDZtYUtvRngzajkwQlE1MUpLNFdUVlNpZ3I0?=
 =?utf-8?B?SElxS3N6c1VDd2prKzVCV2crS1dwcTZySE1IRTYzaHlsVjFWQWwxZmRJd2tF?=
 =?utf-8?B?TWY3WXpjdjQ3NTJCOXZ3SUluaHpoYWs4MHBFaURUUnRqR3hINmRzVzFWZVp2?=
 =?utf-8?B?T2tuWGtxdlJlY3g0YkY3SlVWSUlTN2tPRi8zeXNEMlNLekt5R1VrcmVKZ2R0?=
 =?utf-8?B?cXFTUFhWRkErRENoTWZLTnZreXYvNnIrRUNnWWErK24zWlovcHV6ZzRkT0Jo?=
 =?utf-8?B?dk1ybDl0UWhtbDRpTlFYazFrYVRpbkRiL1RjQjRNRjRFVHZDQXEyU3dpLzZZ?=
 =?utf-8?B?eG9OTkR3clhlYlRWbkw3M3BMcVZjZUtVRU5hQkVjWGFqbEw0dmhSa2dMMFNE?=
 =?utf-8?B?UU1DYXp0VHgvRjByWS9qNHd0ZEM0cExYaklvSXFUdlV4ZnorM1RzRUtsbC9m?=
 =?utf-8?B?cWNDNXJkd3c2VlBxbXkvZEo1dlVHWFlvM1NVaEkwQTdUWFdyZmw4M1hGSXNa?=
 =?utf-8?B?eUsrejZqQmhmNzFzZ3YwdW9iNU9GaUk1UmVRb3B6QmRwMy9ldUtidTJBcG5x?=
 =?utf-8?B?TmNaNG1pTWp5NWZ2MzNOKzczMGgyQUVnOU9DUm52S2p3eDVIN0lIQlhpTHVX?=
 =?utf-8?B?bk5obnFQaUlNQktrV1dyKzVsZmxGS0ZDV2RYUHZPbWg0alZWOW5wNUZhNHFE?=
 =?utf-8?B?Z3A4djMrUk16MFlUYXBpWElVV0lXcmtxcTBqcFV2aFQ1Y0htWnNXM3Z4TnZx?=
 =?utf-8?B?b0NZWmNLZngxYTVoYi9aT2ZQT3NoaDRUL2VadFB1MzFpeExGZXdlczQ5YzlQ?=
 =?utf-8?B?clZVVm1xaU85ZmVxcVh2UHNuRWlXN0dHbzhDZ0prSWFiZWtBUnVuWDlUTUMz?=
 =?utf-8?B?L0xxMlk0ZzliQm5qVDNjS3ZMSG5hb0ZDZmFaWDRpcUVodGx1RnhEcFJ5TGZ2?=
 =?utf-8?B?WWhzMjF5SnJKdnJoOEhNS3N2cDBaaWQ2VTl3UndoU1F6c1FONUo1OHIxSWFv?=
 =?utf-8?B?Uy9XT0w0R21YWWh6Mk0xUEQ4VmtidHVyZjZiTjZCL1J3a3cvbmI2ODI1VVd4?=
 =?utf-8?B?NW9CM0RoRU5GQzNrajJSNitQZnFEMlJ2aDVZWUZ6RG9vR2szL2N6MERhb1dr?=
 =?utf-8?B?NHU3S3U3LzlsK1h5NkZXWTdnTWIwVGNJa3JEVC9BSTFYV0l6WFRmWlBQKzBQ?=
 =?utf-8?B?cnBGRWV0c3pwR2tnRGxodUxkSWFZelBNVEZkNCtuNCtBcXZ2VEZ6OW5MWGs3?=
 =?utf-8?B?bTZ2S3BhNjc1Y0xFVnVTbkxVandudDk0THNPYUtrRkZCdTB0Sk5XMEV6UnFO?=
 =?utf-8?B?cGkzNkx5WnNHM1pEVU0yREdsR3RlKzUreWlPcFVYWFVHOTEvTEVhZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B6AE6ECB0DD22F499A8C760C5072E323@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: SUFE36j+cKAc8JCIfWn5eBrhEy3yQnn9zIQynCmcaFEYETEojT2HKKjhqgwzhDgD/yoWMHlNCUE/gC8zGSVAn0EqtH/Fd5sCrywlxbTIR7T21PCfsxybu8dVW974KBcyMfsXbHBitDJ+CrUb6E6+5ptY7BJpB29ftnWgFb1gn2L5f7hyWLoMImO4IUNLNTi6g1ik1OISilxS50MtHa+hbuMVkGQmkPO0tPoLj7DkucYg0LoG9Ruu5BDBGrLEhH2UQElbRG7I2ao/jshnwK9T0FpR/FkoQpesEpIQFXJ2j1Kti4ckjWHnhFrrwo4OYZncZrBi9tWynqmHPezxx7wmDw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYSPR03MB7823.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 674d726c-cac3-4817-b9c3-08df5be597f1
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 02:29:36.3831
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tb2Mfv5WJR09NxOUQbMAopjbAMTUHCx37eSZ9FBL/duqFpBl8Zd0X7wtVMa+mYp/oW7A7pJkOZROFkQGleD76Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR03MB7368

T24g5LiJLCAyMDI2LTExLTI1IGF0IDA4OjM4ICswMDAwLCBSb21hbiBWaXZjaGFyIHdyb3RlOgo+
IAo+IEV4dGVybmFsIGVtYWlsIDogUGxlYXNlIGRvIG5vdCBjbGljayBsaW5rcyBvciBvcGVuIGF0
dGFjaG1lbnRzIHVudGlsCj4geW91IGhhdmUgdmVyaWZpZWQgdGhlIHNlbmRlciBvciB0aGUgY29u
dGVudC4KPiAKPiAKPiBPbiBXZWRuZXNkYXksIE5vdmVtYmVyIDI1dGgsIDIwMjYgYXQgODowMSBB
TSwgRWNobyBaaGFuZwo+IDxlY2hvLnpoYW5nQG1lZGlhdGVrLmNvbT4gd3JvdGU6Cj4gCj4gPiBB
ZGQgdGhlIFZDUCB0cmFuc3BvcnQgdXNlZCBieSBNTURWRlMgdG8gbWFwIEFQIGFuZCBmaXJtd2Fy
ZSBzaGFyZWQKPiA+IG1lbW9yeSwgbWFuYWdlIGZlYXR1cmUgcG93ZXIgcmVmZXJlbmNlcyBhbmQg
c2VuZCBJUEkgY29tbWFuZHMuCj4gPiAKPiA+IFdhaXQgZm9yIFZDUCByZWFkaW5lc3MgYW5kIGhh
bmRsZSB0aGUgc2VsZWN0ZWQgTU1VUCBvciBWQ1AgUkVBRFkKPiA+IG5vdGlmaWNhdGlvbiB0byBp
bml0aWFsaXplIGZpcm13YXJlIGFmdGVyIGJvb3QgYW5kIHJlc3VtZS4KPiA+IFNlcmlhbGl6ZQo+
ID4gSVBJIHRyYW5zYWN0aW9ucyB3aGlsZSBzaGFyZWQgbWVtb3J5IGFuZCBhY2tub3dsZWRnbWVu
dCBzdGF0ZSBhcmUKPiA+IGluCj4gPiB1c2UuCj4gPiAKPiA+IFNpZ25lZC1vZmYtYnk6IEVjaG8g
WmhhbmcgPGVjaG8uemhhbmdAbWVkaWF0ZWsuY29tPgo+ID4gLS0tCj4gCj4gLi4uCj4gCj4gPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9zb2MvbWVkaWF0ZWsvbW1kdmZzL21tZHZmcy1jb3JlLmMKPiA+
IGIvZHJpdmVycy9zb2MvbWVkaWF0ZWsvbW1kdmZzL21tZHZmcy1jb3JlLmMKPiA+IGluZGV4IGMz
MmZhMTE1NTdhZi4uMzM4OGE1YTNhMTQ1IDEwMDY0NAo+ID4gLS0tIGEvZHJpdmVycy9zb2MvbWVk
aWF0ZWsvbW1kdmZzL21tZHZmcy1jb3JlLmMKPiA+ICsrKyBiL2RyaXZlcnMvc29jL21lZGlhdGVr
L21tZHZmcy9tbWR2ZnMtY29yZS5jCj4gPiBAQCAtNywyMiArNywyMyBAQAo+ID4gCj4gPiDCoCNp
bmNsdWRlIDxsaW51eC9hdG9taWMuaD4KPiA+IMKgI2luY2x1ZGUgPGxpbnV4L2Nsay1wcm92aWRl
ci5oPgo+ID4gKyNpbmNsdWRlIDxsaW51eC9kZWxheS5oPgo+ID4gwqAjaW5jbHVkZSA8bGludXgv
ZGV2aWNlLmg+Cj4gPiDCoCNpbmNsdWRlIDxsaW51eC9lcnIuaD4KPiA+IMKgI2luY2x1ZGUgPGxp
bnV4L2lvLmg+Cj4gPiArI2luY2x1ZGUgPGxpbnV4L2t0aHJlYWQuaD4KPiA+IMKgI2luY2x1ZGUg
PGxpbnV4L21vZHVsZS5oPgo+ID4gwqAjaW5jbHVkZSA8bGludXgvbXV0ZXguaD4KPiA+IC0jaW5j
bHVkZSA8bGludXgvbm90aWZpZXIuaD4KPiA+IMKgI2luY2x1ZGUgPGxpbnV4L29mLmg+Cj4gPiDC
oCNpbmNsdWRlIDxsaW51eC9vZl9hZGRyZXNzLmg+Cj4gPiDCoCNpbmNsdWRlIDxsaW51eC9wbGF0
Zm9ybV9kZXZpY2UuaD4KPiA+ICsjaW5jbHVkZSA8bGludXgvcmVtb3RlcHJvYy9tdGtfdmNwX3B1
YmxpYy5oPgo+ID4gwqAjaW5jbHVkZSA8bGludXgvc2NoZWQvY2xvY2suaD4KPiA+IMKgI2luY2x1
ZGUgPGxpbnV4L3NsYWIuaD4KPiA+IMKgI2luY2x1ZGUgPGxpbnV4L3N0cmluZy5oPgo+ID4gLSNp
bmNsdWRlIDxsaW51eC9zdXNwZW5kLmg+Cj4gPiAtI2luY2x1ZGUgPGxpbnV4L3dvcmtxdWV1ZS5o
Pgo+ID4gCj4gPiDCoCNpbmNsdWRlICJtbWR2ZnMtaW50ZXJuYWwuaCIKPiA+ICsjaW5jbHVkZSAi
bW1kdmZzLXVwLXByaXYuaCIKPiA+IAo+ID4gwqBzdGF0aWMgaW50IG1tZHZmc19yZWdpc3Rlcl9k
ZXZpY2Uoc3RydWN0IG1tZHZmc19kZXZpY2UgKm1tZHZmcyk7Cj4gPiDCoHN0YXRpYyB2b2lkIG1t
ZHZmc191bnJlZ2lzdGVyX2RldmljZShzdHJ1Y3QgbW1kdmZzX2RldmljZQo+ID4gKm1tZHZmcyk7
Cj4gPiBAQCAtMzQsMTQgKzM1LDEzIEBAIHN0cnVjdCBtbWR2ZnNfZGV2aWNlCj4gPiAqbW1kdmZz
X2ZpbmRfZGV2aWNlX2FueSh2b2lkKQo+ID4gwqB7Cj4gPiDCoMKgwqDCoMKgIHJldHVybgo+ID4g
bW1kdmZzX2ZpbmRfZGV2aWNlX2J5X3ZlcnNpb24oTU1EVkZTX1ZFUlNJT05fSFdDQ0ZfRFZGU19W
T1RFUik7Cj4gPiDCoH0KPiA+IC1FWFBPUlRfU1lNQk9MX0dQTChtbWR2ZnNfZmluZF9kZXZpY2Vf
YW55KTsKPiA+IAo+ID4gwqAvKioKPiA+IMKgICogbW1kdmZzX2dldF92ZXJzaW9uIC0gR2V0IE1N
RFZGUyB2b3RpbmcgbWVjaGFuaXNtIHR5cGUKPiA+IMKgICoKPiA+IMKgICogUmV0dXJuOgo+ID4g
wqAgKsKgwqAgMCAtIE5vIGhhcmR3YXJlIHZvdGVyCj4gPiAtICrCoMKgIDEgLSBIV0NDRiBEVkZT
IHZvdGVyCj4gPiArICrCoMKgIDEgLSBIV0NDRiBEVkZTIHZvdGVyIChWQ1AgSVBJIHdpdGggTU1V
UCBTUkFNKQo+ID4gwqAgKi8KPiA+IMKgdTMyIG1tZHZmc19nZXRfdmVyc2lvbih2b2lkKQo+ID4g
wqB7Cj4gPiBAQCAtOTYsNyArOTYsOCBAQCBzdGF0aWMgaW50IG1tZHZmc192YWxpZGF0ZV90b3Bv
bG9neShzdHJ1Y3QKPiA+IG1tZHZmc19kZXZpY2UgKm1tZHZmcykKPiA+IMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCByZXR1cm4gLUVJTlZBTDsKPiA+IMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgIH0KPiA+IAo+ID4gLcKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBp
ZiAobXV4LT5mcmVxX251bSA9PSAwIHx8IG11eC0+ZnJlcV9udW0gPgo+ID4gTU1EVkZTX01BWF9M
RVZFTFMpIHsKPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgaWYgKG11eC0+ZnJlcV9udW0g
PT0gMCB8fCBtdXgtPmZyZXFfbnVtID4gcmMtCj4gPiA+bGV2ZWxfbnVtIHx8Cj4gPiArwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgbXV4LT5mcmVxX251bSA+IE1NRFZGU19NQVhfTEVW
RUxTKSB7Cj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgbW1k
dmZzX2VycihtbWR2ZnMtPmRldiwKPiA+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgIk1VWCAlZCAoJXMpOiBpbnZhbGlkIGZy
ZXFfbnVtOgo+ID4gJWRcbiIsCj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGksIG11eC0+bmFtZSwgbXV4LT5mcmVxX251
bSk7Cj4gPiBAQCAtMTEyLDEwICsxMTMsMTEgQEAgc3RhdGljIGludCBtbWR2ZnNfdmFsaWRhdGVf
dG9wb2xvZ3koc3RydWN0Cj4gPiBtbWR2ZnNfZGV2aWNlICptbWR2ZnMpCj4gPiDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfQo+ID4gCj4gPiDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgaWYgKGogPiAwICYmIG11eC0+ZnJlcVtqXSA8
PSBtdXgtPmZyZXFbaiAtCj4gPiAxXSkgewo+ID4gLcKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIG1tZHZmc193YXJuKG1tZHZmcy0+ZGV2LAo+
ID4gLcKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICJNVVggJWQgKCVzKTogZnJlcSBub3QKPiA+IGFz
Y2VuZGluZzogZnJlcVslZF09JWxsdSA8PSBmcmVxWyVkXT0lbGx1XG4iLAo+ID4gLcKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgIGksIG11eC0+bmFtZSwgaiwgbXV4LQo+ID4gPmZyZXFbal0sCj4gPiAt
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgaiAtIDEsIG11eC0+ZnJlcVtqIC0gMV0pOwo+ID4gK8Kg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIG1t
ZHZmc19lcnIobW1kdmZzLT5kZXYsCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICJNVVggJWQg
KCVzKTogZnJlcSBub3QKPiA+IGFzY2VuZGluZzogZnJlcVslZF09JWxsdSA8PSBmcmVxWyVkXT0l
bGx1XG4iLAo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBpLCBtdXgtPm5hbWUsIGosIG11eC0K
PiA+ID5mcmVxW2pdLAo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBqIC0gMSwgbXV4LT5mcmVx
W2ogLSAxXSk7Cj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqAgcmV0dXJuIC1FSU5WQUw7Cj4gCj4gV2h5IHRoaXMgY2FuJ3QgYmUgaW4g
dGhlIHByZXZpb3VzIHBhdGNoPwo+IAo+IC4uLgo+IAo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMv
c29jL21lZGlhdGVrL21tZHZmcy9tbWR2ZnMtdmNwLmMKPiA+IGIvZHJpdmVycy9zb2MvbWVkaWF0
ZWsvbW1kdmZzL21tZHZmcy12Y3AuYwo+ID4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiA+IGluZGV4
IDAwMDAwMDAwMDAwMC4uZmM2ZGIxYzg5Mjk0Cj4gPiAtLS0gL2Rldi9udWxsCj4gPiArKysgYi9k
cml2ZXJzL3NvYy9tZWRpYXRlay9tbWR2ZnMvbW1kdmZzLXZjcC5jCj4gCj4gLi4uCj4gCj4gPiAr
LyoKPiA+ICsgKiBtbWR2ZnNfZ2V0X2Jvb3Rtb2RlIC0gR2V0IHN5c3RlbSBib290IG1vZGUKPiA+
ICsgKgo+ID4gKyAqIFF1ZXJ5IGJvb3QgbW9kZSBmcm9tIGRldmljZSB0cmVlIC9jaG9zZW4gbm9k
ZQo+ID4gKyAqLwo+ID4gK3N0YXRpYyB2b2lkIG1tZHZmc19nZXRfYm9vdG1vZGUodm9pZCkKPiA+
ICt7Cj4gPiArwqDCoMKgwqAgc3RydWN0IGRldmljZV9ub2RlICpucF9jaG9zZW47Cj4gPiArwqDC
oMKgwqAgc3RydWN0IHRhZ19ib290bW9kZSB7Cj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
IHUzMiBzaXplOwo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB1MzIgdGFnOwo+ID4gK8Kg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB1MzIgYm9vdG1vZGU7Cj4gPiArwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgIHUzMiBib290dHlwZTsKPiA+ICvCoMKgwqDCoCB9ICp0YWc7Cj4gPiArCj4gPiAr
wqDCoMKgwqAgaWYgKGJvb3Rtb2RlIDwgVU5LTk9XTl9CT09UKQo+ID4gK8KgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCByZXR1cm47Cj4gPiArCj4gPiArwqDCoMKgwqAgbnBfY2hvc2VuID0gb2ZfZmlu
ZF9ub2RlX2J5X3BhdGgoIi9jaG9zZW4iKTsKPiA+ICvCoMKgwqDCoCBpZiAoIW5wX2Nob3Nlbikg
ewo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBib290bW9kZSA9IE5PUk1BTF9CT09UOwo+
ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCByZXR1cm47Cj4gPiArwqDCoMKgwqAgfQo+ID4g
Kwo+ID4gK8KgwqDCoMKgIHRhZyA9IChzdHJ1Y3QgdGFnX2Jvb3Rtb2RlICopb2ZfZ2V0X3Byb3Bl
cnR5KG5wX2Nob3NlbiwKPiA+ICJhdGFnLGJvb3QiLCBOVUxMKTsKPiA+ICvCoMKgwqDCoCBvZl9u
b2RlX3B1dChucF9jaG9zZW4pOwo+ID4gKwo+ID4gK8KgwqDCoMKgIGlmICh0YWcpCj4gPiArwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgIGJvb3Rtb2RlID0gdGFnLT5ib290bW9kZTsKPiA+ICvCoMKg
wqDCoCBlbHNlCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGJvb3Rtb2RlID0gTk9STUFM
X0JPT1Q7Cj4gPiArfQo+IAo+IE5vLiBQbGVhc2UgZG9uJ3QgYWRkIHlvdXIgZG93bnN0cmVhbSBj
b2RlLgo+IAo+IEknbGwgc3RvcCBoZXJlLiBUaGlzIHBhdGNoIG1vZGlmaWVzIHRvbyBtYW55IHRo
aW5ncyBmcm9tIHRoZSBwcmV2aW91cwo+IG9uZSwgYW5kIHRoZSBzZXJpZXMgb3ZlcmFsbCBuZWVk
cyBtb3JlIGNsZWFudXAuCj4gCj4gQmVzdCByZWdhcmRzLAo+IFJvbWFuCgpIaSBSb21hbiwKCkFn
cmVlZC4gVGhlIHRvcG9sb2d5IHZhbGlkYXRpb24gY29ycmVjdGlvbiBiZWxvbmdzIGluIHRoZSBw
YXRjaCB0aGF0CmZpcnN0IGFkZHMgdGhlIHZhbGlkYXRpb24gY29kZS4gSSB3aWxsIG1vdmUgaXQg
dGhlcmUgaW4gdjIgaW5zdGVhZCBvZgphZGRpbmcgY29kZSBpbiBvbmUgcGF0Y2ggYW5kIGZpeGlu
ZyBpdCBpbiB0aGUgbmV4dC4KCkkgd2lsbCBhbHNvIHJlbW92ZSB0aGUgZG93bnN0cmVhbSBib290
bW9kZSBoYW5kbGluZywgaW5jbHVkaW5nIHRoZQphdGFnLGJvb3QgbG9va3VwIGFuZCB0aGUgcmVj
b3ZlcnktbW9kZSBJUEkgc2hvcnRjdXQuIFRoZSBWQ1AgYmFja2VuZApwYXRjaCBjaGFuZ2VzIHRv
byBtdWNoIG9mIHRoZSBwcmVjZWRpbmcgY29yZSBwYXRjaDsgSSB3aWxsIHJld29yayB0aGUKc3Bs
aXQgYW5kIHJlbW92ZSBkb3duc3RyZWFtLXNwZWNpZmljIGNvZGUgYmVmb3JlIHJlc3VibWl0dGlu
Zy4KClRoYW5rcywKRWNobwo=

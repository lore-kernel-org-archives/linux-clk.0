Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797473616;
	b=NUlCq12iEdjOOBeQrkfgUJnE1ZbYE56ZVSiDy1MSE8mGBqMhvSv89TZm5C+Rn3Az1aPJ
	 ZeJlhoyxNcrBwLFtPmMoQ0Axcv0prhgozvn9hM8RAfZWeZWuK9sxKu75z303yv7BtMefn
	 iD2sZ1HpntfZcJXafe5e6ysPPXex48LaVBrP+JnVAHtrlPD6AghvCuxLObj2ipyo/De74
	 biVsUn4GbjRUx8yNa7KmyQil6xUpqd6KDyStcoeIAZuqBZBkI/yDNEKbe5CAsbo4uaS+U
	 9PVsXbHhzAdBILQr7VV/D2gOV8brDWmzov6rvDU9TSH7JAIF0fs7tg+FcGxkfLu9jwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473616;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Disposition-Notification-To:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-traffictypediagnostic:
	 x-ms-publictraffictype:client-request-id:request-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=QwYOiVTcR+auhgh7ZJfbkjZ7VkoNwtWHQK7KtBMU/HA=;
	b=E+37DbU6hzk4Cin52lyBmoqDq55J1hLvUplOTSh0O1viUmx6Dazl298RNsNPXur9+AMN
	 T1NjDJtYPAfaV/3pztivLuPn7NIkAj3K0RKYp0wjvCYnvQy+z4S4xc9GKSQoZFZagtqsT
	 0Hq0F5Myx74Q90tPJPgtdH/FwASPzJeq0L23ZhcifAHNOZzPVB5qX1GTBxxw/1XCJ0S8r
	 8Xsg8A9jG/ABYoCGfV8mJ317/863KNyNgWQgk7wJX3spVoNOq8T0mlk4p/Z+bt0nxCdjH
	 0EMlAwR6k4LspIOB7pPLtZuNtgUrjWnhBUFrAxGJKm3ZyS3/cRdBCqR0586sohEm59g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=MHOu9ZX8;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=G2AyhI5K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF39606A320;
	Thu, 17 Dec 2026 02:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF39606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=MHOu9ZX8;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=G2AyhI5K
X-UUID: 73cd8e42f9bf11f1b9cf3d4034dccee2-20261217
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=QwYOiVTcR+auhgh7ZJfbkjZ7VkoNwtWHQK7KtBMU/HA=;
	b=MHOu9ZX8XhqOWMbk2+Y56lEqZ0j+DropPi3PtXgK6RrAEdlaZIB41nMf6Um7Orx4CZgdHxEh5RWga0zOPw03FUMe/EyUai98aRpPKE/0f08gxBC6zg6xyxUvoyhW9fGGWr30uWYgpx6Nsn+xJkfrhDuFN1TseISG+zVJXnDeqpc=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:9a6bdba4-33b6-4150-9cd8-c04da0da62c3,IP:0,U
	RL:12,TC:0,Content:2,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:14
X-CID-META: VersionHash:d36851b,CLOUDID:3435e5cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:4|15|51|99,EDM:-3,IP:nil,URL:99|11|97|83|106|80|1,File:130|132
	|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:
	0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 73cd8e42f9bf11f1b9cf3d4034dccee2-20261217
Received: from mtkmbs10n2.mediatek.inc [(172.21.101.183)] by mailgw01.mediatek.com
	(envelope-from <echo.zhang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 543719684; Thu, 17 Dec 2026 10:13:30 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 10:13:29 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 17 Dec 2026 10:13:29 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gHmS3TjSVWoX17sf7IxksPZ/gw43GLISqvPmV4m268Oe/I8UkFv8zXJy/vksTTsxJo80IW915EnQQWxGBtrzxzIjrr+DEWN+7z0e7f2VYYc2uL6FVJgaggfL4xbt+IsMPGOHHDtcqjvQTxhuL0F8HMqoDN8spvJ0Dno6J+4O7Dsku3iz6Vf4yAH1CZIZOT/yk5+Juh6WsNMMypWtFjFiOP3C8aA2dCo3qcOID6WjxNfgrbjYWROX1WfXhOGYYJM/ocMcWMp//uX1cAPfOCHic/pA63xs3XTVSCSDfQqJV2/6NqNB7uxkbLXSCsr07g4Ca6p38kh+lDplcUq6OBOu9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QwYOiVTcR+auhgh7ZJfbkjZ7VkoNwtWHQK7KtBMU/HA=;
 b=PbZ/a/DldtO3QAhw4PlwzIUorfNzfmbdRzvCdmsgNIHxYCzSGToGhGrSuDhp/mjoJ/JwVfWAweLJ5DJuGcw8IVGccwB7DJbk9q5bqwrzdG8Lpy/Q/hToVslfBM5KUQchptsolCm2qgco24IIMeHe+w7D+bMPYPJHFL1Lf3piJmEyVLPElAttoRaTU0uuBYtyLNz9dbFiOylPS/UyHg71fH6m6Lu3fj9Y1ACaQ9TQ9csgqIR8YM1IZ3iPu/qfHl36hpL+lxa8VvU2OcHNG5xkQcF//WcwYGsGpniIJbaZzWQErzhytIzyuMDAINmNZZhL4HTAVyY6ejdAbsSlmz4YKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QwYOiVTcR+auhgh7ZJfbkjZ7VkoNwtWHQK7KtBMU/HA=;
 b=G2AyhI5KAMWU/eNOiRG+ijtwUfAR5El+w8fBmTFEyxvDQSsibjGK12V7YhOZioxZbM5FO1f+soF/jo45RXPyFbqP9mspOoKRq80eJatLcszwwJj/Lg97PiTlrHldBB04fWKV4ztNfr/gcZEYroDmbJgYrde2EFNdZ5Ej6TtP3PI=
Received: from TYSPR03MB7823.apcprd03.prod.outlook.com (2603:1096:400:480::6)
 by OSNPR03MB9552.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 02:13:25 +0000
Received: from TYSPR03MB7823.apcprd03.prod.outlook.com
 ([fe80::d47e:c3ef:770b:7bd7]) by TYSPR03MB7823.apcprd03.prod.outlook.com
 ([fe80::d47e:c3ef:770b:7bd7%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 02:13:24 +0000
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
Subject: Re: [PATCH 2/7] dt-bindings: soc: mediatek: add MMDVFS binding
Thread-Topic: [PATCH 2/7] dt-bindings: soc: mediatek: add MMDVFS binding
Thread-Index: AQHdfKJqPFZkfnViLkaX4k0Cf8JQdLc+dbsAgCIpYoA=
Date: Thu, 17 Dec 2026 02:13:24 +0000
Message-ID: <035d66e6cf2d6b1f8b51ebaa8e9b74a27bb47b78.camel@mediatek.com>
References: <20261125060037.649659-1-echo.zhang@mediatek.com>
	 <20261125060037.649659-3-echo.zhang@mediatek.com>
	 <hbfQpNQOlAFzs0tUkhDLyxa2evgCuK2TA6HLtNPnASJ-0neKDSdo9kvldUCCVCvv9OwjNQxx7WToK4nwSKfKGX7Yyj37PgPe1tpVuhBTWeQ=@protonmail.com>
In-Reply-To: <hbfQpNQOlAFzs0tUkhDLyxa2evgCuK2TA6HLtNPnASJ-0neKDSdo9kvldUCCVCvv9OwjNQxx7WToK4nwSKfKGX7Yyj37PgPe1tpVuhBTWeQ=@protonmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: TYSPR03MB7823:EE_|OSNPR03MB9552:EE_
x-ms-publictraffictype: Email
client-request-id: 4fa19cc0-d212-4c90-8552-58dc97bc27aa
request-id: fa24cefa-a34b-454b-e70b-08df5be354ca
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|7416014|11063799006|56012099006|4143699003|6133799003|3023799007|4133799003|13003099007|261009223027099003|22082099003|18002099003|261026135527099003|261028144727099003|261026140227099003|261026121527099003|261022115727099003|261022105027099003|261026130827099003|261021135927099003|261021130227099003|261022113327099003|261022075727099003|10067099003|261021133027099003|261021123027099003|261102123227099003|261021121427099003;
x-microsoft-antispam-message-info: trWe9n+7t+mRx/F3UA6oOZeiomRAK91hMIcXZuLrIdyJa8R74X4qkjdJShOhr5SxBOBeaCIu43eTG2BVQd/hK3eKX5LgHprBuwuR0ZqXEsr8xsgZWAm8Wpr8Du4biJuZ9tsGv0IqbMOF3g5NE3uRRlb/9fmlXXLQfgmwjTW5ifyFRfp1S7ZB3diCZ3CkoJMjj4y7S4SzYMcqw0SHI94ilMA3UcGCN4RsSkj+7R7LddYm48+U+pJ/W0+PtmMVAM6/mZoSoqa7pLJr/xcOyUgqwNmFyxbniQa1R+W4P5JpOQ50HO4TWlfgOcubx0m4+dolDDqBdt/8atumLlwEPPZSMr6MtnNIY+6EI6PYKKOFIreBOlNOu0X80uzba1bshZ1Z01qMZIUg8/XRYpaMyUGDtk0LcKABk6884898oQI+RuucpqdGsgPvMeoCqWoLuGYTnijjPVw1uP4u3W0E8y031CEpz00FHG6eAQGIztqmKczrPuI1A/odGNfGd2l1xNBTJDTCHrLOEvCppJW2RBrDwZCsd0qcZcty72N003qGGGvWJg2vj7bD/3E/od5Nmbzpr7X1zVu78B4nCkBnu8LllxKh9rnQSV1DEjorbD8XBVzcWcG19JLSZsnVgSJNTeiw
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(7416014)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(4133799003)(13003099007)(261009223027099003)(22082099003)(18002099003)(261026135527099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022115727099003)(261022105027099003)(261026130827099003)(261021135927099003)(261021130227099003)(261022113327099003)(261022075727099003)(10067099003)(261021133027099003)(261021123027099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VDZMRmN5aUx2ZnVzc3dEMC85b0w4ekJJRGF1TlUzVnFuWU5SbDE0UmF0Tkxv?=
 =?utf-8?B?cWxKTXcxWUpmc2JFQVFmSVU5THUrWTVrTngyS2FuNDRKNWtDMFV2WEN4Wmdm?=
 =?utf-8?B?UmUyajZqbGRobG8zVVlYYi9ZYms2d2FDYVVKVjY4SUlBeGU4UVF3RmlTVSsz?=
 =?utf-8?B?WUR0QzBDZGZYM1BpYlZUc1JjZURmOSs0WXR2SFl5MFg0YzJMTjg3Qlg4bFRQ?=
 =?utf-8?B?UHNIaURkOVZhN1p6bXdWa3JVNHU0TjM4emRML1M0Um12UGNFcGthM0J1dW1D?=
 =?utf-8?B?clJvNlJkdmU4MW95VjVXcVhTTnlTQlowU2tDT0F5MTBCNnVKUjJXbHVxSmEw?=
 =?utf-8?B?cDV2dGtBRmJ0ekV3YXpQR0FHazQ0aUc2L1JIZlY1YUp0QjZMclIyR1NKQkh1?=
 =?utf-8?B?aVNSWEJyQjlpajk5VkhyM0crSjdPQ3BvUFN1RzdGK29QRkFSbzAxSlFINDl3?=
 =?utf-8?B?QXlESkhpMURuWE1hSHgxT3BJUGZKbnlKSHErVHVWcXVDQ3B1NGMxUTh4QlFH?=
 =?utf-8?B?a3hobG4xRmVaOUI3UFVKNkxkMkRvZDl6N2R5aGFpaVYyWXhVanJhd3Z3OUp2?=
 =?utf-8?B?MDFUdXNXc3FRTWg4N1BPaTFOc0ZKWndkZzZoUjNld0F5WmF1N3Y2MkhCNWVz?=
 =?utf-8?B?Q3NVb0I5WElYdkFwdDZUdERpRHAvdkh1clFPK01WeXRzS215YTFyZFc0dWpN?=
 =?utf-8?B?ZHdFMllLQjlNdE1RaStNRWNLN0JMMUNCUUVxSzQ2czRBSVBFTk81MjBWb2tB?=
 =?utf-8?B?dFVEV0kyejNOT0lZYUNXVVdTc1FGL1RZeit3ckNtelliVUZCcWxDMjNRMzlJ?=
 =?utf-8?B?NWg3cUp4bXdtL2xlc3dsM2FPb0dYVllieHdyUlZZQldBRlpmcktySjM0ZDJs?=
 =?utf-8?B?MGdaMUNXZzRBTVJTMzJaMU5OVkVzRVVqL1B0Zzg2L3huODA5dmlseHA5UmJB?=
 =?utf-8?B?cVBneFRYSWNYUC93d0M4dDViYitkVFJHSGVTbUlmQ05xRHRFdnh2a0ZxTjQw?=
 =?utf-8?B?SzRRRFdVVGhFZ2tPVTE3UExCeGY0YmNOZ1dSb20yd041d3FTTUR0bUd4eUJu?=
 =?utf-8?B?cXp4d2dZc29ZRkZlVFpta2Z1TE1XSFpMbS84Uk5qTGx2bU1PWk5kZUJZNk9r?=
 =?utf-8?B?bTRhc21nOEF1U3YzYkNCa29kemxxQW80L1VROVBDSTc5cUh3dHh5aHFHRDg1?=
 =?utf-8?B?LzhyU1NyeU9qeklMa2RBUnZtUStnSWtLSVF6S21RSUdCbXI2bmMwNE9IeEVn?=
 =?utf-8?B?Q282SnorZTc5dzVma2ptTVo0WW1Yc1dHR09kdFdaaVZLdnVTaUhpMndTS3M0?=
 =?utf-8?B?cjN3dWY2MHNSbmxMRmYwVEIvaGlqZUJSUmd1SEpndTIzQ3V3SVFaMWx1allZ?=
 =?utf-8?B?Q3VTcEV5L052cXpLT2VFcTJVMjVKYUt2TW01QysveCtRU0ZweUxIS3phYjE5?=
 =?utf-8?B?bHhjSEpoams4eHNtZDhueStDaWQzb3BQcStwd1NVRnd2blpBazF2V2hpejBu?=
 =?utf-8?B?UkdRU1N0YnZvblp1b2FDelFrKzdXYjAvZ1VWTVhIcFdFRHdLZDFsSU9PWTNl?=
 =?utf-8?B?VXlBUXNsNjY5S3ZNV3UxUjZaWDNGQUloZlBUZVMramIyQjFxR2x1bTVWSndE?=
 =?utf-8?B?Q3diUE1NUy9OSERtL1FqY1BERTBMZGlOZjRMR2hYRXdWVHBaMmdhVHdMK0ow?=
 =?utf-8?B?aGcvSkxxazV4dVA3aDR2V1F2NGRpNmlUVjNmcTdEc2tWMGNFQytaWEluaU5p?=
 =?utf-8?B?QlpCZnprT09mK1dWZmxRdmhOTGdLYzQvVFlxNzVRd1pVa3NwYVFHa0xrN3V3?=
 =?utf-8?B?Yk1ORFFPSjhUUThoRlBZWEZwSlk4UzlyUTdGM0dZbEFTeHBNb0sxcEdGNGU2?=
 =?utf-8?B?QWVqN2w3YjdRYU9xZGZ6TkJERjZzRkJVditPQ3lQS1JheGZLTHMwWHY3ell0?=
 =?utf-8?B?N3J1d3V6S1ZlOU5CZjVEYjV6SXJoZy9TNjAzYVBNb3Njd01pVDRjTEZOWFZu?=
 =?utf-8?B?YWJNRklwK1FQa2FBcnhuUGUrRENpYXB3L1hORUh5RUpXZVZQU0lIZUFKeHI3?=
 =?utf-8?B?c2JXWXkveFpQcDRubE1PcWxkWmgyV1F1T0xsZzVDNlBJdmNiaGZaNnNWOHha?=
 =?utf-8?B?NjE0U04yc3Y2Q01CSElpRUhRQWRISmd4L1l0OVNHdXVRN2sxRjJVMUQzVTdZ?=
 =?utf-8?B?UXUrVTduRjc0eHpHcU02Tkh3STIxMmpSUmJBS2I3dUF2VTFPTk9vcDFmV1JU?=
 =?utf-8?B?eUtPMlp0V3FJYTM4Q1dFdy9PNmViMnFZQXBmTXR4ekE4dkI5K3ZjekJUa2xK?=
 =?utf-8?B?SnJFZFpvRDhsa3JEVHM0MUN1d2RCb1FZRnNmQ3ZrUFlaaVJTdW5tQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <87038CA27654954191DC7C56F1070DA1@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: PWIbKcDsji5jwZ+OSNzkotJG8AfsDM2OtLhD+46DhzEkELRMJlMFY23JFzWdHeQQE8liJeYkIcL2e3grM/eESrw1dRDAMufvNTaYJWVIki8Y43X1qtq8g+cVTm9sF8kZKAIyXRw5xBzeV0pEHbGkz9wo40EwvNNaA4hNq7dUSi+2uHwqjYZxhw8W3zpK4aWSh6rBH6L70Or6p9ve71267GIAmihjlLcnPWDsX8kGWzr4tmNoUAnM9mYeXfVqq+k8y32YSUPq18VBES72HeMP+K/c7N2CP1siLek8SUbLXYiSE85a1Ykes65c/QIkBiLI1EIkjauf1uSWLLiogplmEA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYSPR03MB7823.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa24cefa-a34b-454b-e70b-08df5be354ca
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 02:13:24.7055
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2e1ryd0N5gkkgf9y3KiaCsfvnFO/rfo/SmkZMDGW8kDaZEyogt5bBtak/UaQSFHiipCEqd5ewBDVjmR023Ah6g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR03MB9552

T24g5LiJLCAyMDI2LTExLTI1IGF0IDA4OjMyICswMDAwLCBSb21hbiBWaXZjaGFyIHdyb3RlOg0K
PiANCj4gRXh0ZXJuYWwgZW1haWwgOiBQbGVhc2UgZG8gbm90IGNsaWNrIGxpbmtzIG9yIG9wZW4g
YXR0YWNobWVudHMgdW50aWwNCj4geW91IGhhdmUgdmVyaWZpZWQgdGhlIHNlbmRlciBvciB0aGUg
Y29udGVudC4NCj4gDQo+IA0KPiBIaSwNCj4gDQo+IE9uIFdlZG5lc2RheSwgTm92ZW1iZXIgMjV0
aCwgMjAyNiBhdCA4OjAxIEFNLCBFY2hvIFpoYW5nDQo+IDxlY2hvLnpoYW5nQG1lZGlhdGVrLmNv
bT4gd3JvdGU6DQo+IA0KPiA+IERlc2NyaWJlIHRoZSBNTURWRlMgY2xvY2sgcHJvdmlkZXIgYW5k
IGl0cyBjb25uZWN0aW9uIHRvIFZDUA0KPiA+IGZpcm13YXJlDQo+ID4gaW4gYSBjb21tb24gYmlu
ZGluZy4gRG9jdW1lbnQgdGhlIG9wdGlvbmFsIE1NVVAgc2hhcmVkIG1lbW9yeSBhbmQNCj4gPiBJ
UEkNCj4gPiBzZXR0aW5ncyB1c2VkIGJ5IHRoZSBmaXJtd2FyZSBiYWNrZW5kLg0KPiA+IA0KPiA+
IEFkZCBhbiBNVDgxOTYgYmluZGluZyBmb3IgdGhlIEhXQ0NGIHN5c2NvbiBhbmQgc2V2ZW4gbXV4
IE9QUCB0YWJsZXMNCj4gPiBzbw0KPiA+IHRoZSBkcml2ZXIgY2FuIG1hcCBjbG9jayByYXRlIHJl
cXVlc3RzIHRvIGhhcmR3YXJlIHZvdGVzLg0KPiA+IA0KPiA+IFNpZ25lZC1vZmYtYnk6IEVjaG8g
WmhhbmcgPGVjaG8uemhhbmdAbWVkaWF0ZWsuY29tPg0KPiA+IC0tLQ0KPiA+IMKgLi4uL3NvYy9t
ZWRpYXRlay9tZWRpYXRlayxtbWR2ZnMueWFtbMKgwqDCoMKgwqDCoMKgwqAgfCA2MCArKysrKysr
KysrKysrDQo+ID4gwqAuLi4vc29jL21lZGlhdGVrL21lZGlhdGVrLG10ODE5Ni1tbWR2ZnMueWFt
bMKgIHwgODcNCj4gPiArKysrKysrKysrKysrKysrKysrDQo+ID4gwqAyIGZpbGVzIGNoYW5nZWQs
IDE0NyBpbnNlcnRpb25zKCspDQo+ID4gwqBjcmVhdGUgbW9kZSAxMDA2NDQNCj4gPiBEb2N1bWVu
dGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mvc29jL21lZGlhdGVrL21lZGlhdGVrLG1tZHZmcy55
YW1sDQo+ID4gwqBjcmVhdGUgbW9kZSAxMDA2NDQNCj4gPiBEb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3Mvc29jL21lZGlhdGVrL21lZGlhdGVrLG10ODE5Ni0NCj4gPiBtbWR2ZnMueWFt
bA0KPiA+IA0KPiA+IGRpZmYgLS1naXQNCj4gPiBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9i
aW5kaW5ncy9zb2MvbWVkaWF0ZWsvbWVkaWF0ZWssbW1kdmZzLnlhDQo+ID4gbWwNCj4gPiBiL0Rv
Y3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9zb2MvbWVkaWF0ZWsvbWVkaWF0ZWssbW1k
dmZzLnlhDQo+ID4gbWwNCj4gPiBuZXcgZmlsZSBtb2RlIDEwMDY0NA0KPiA+IGluZGV4IDAwMDAw
MDAwMDAwMC4uZDY1ZjRjOTA4NGNjDQo+ID4gLS0tIC9kZXYvbnVsbA0KPiA+ICsrKw0KPiA+IGIv
RG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3NvYy9tZWRpYXRlay9tZWRpYXRlayxt
bWR2ZnMueWENCj4gPiBtbA0KPiA+IEBAIC0wLDAgKzEsNjAgQEANCj4gPiArIyBTUERYLUxpY2Vu
c2UtSWRlbnRpZmllcjogKEdQTC0yLjAtb25seSBPUiBCU0QtMi1DbGF1c2UpDQo+ID4gKyVZQU1M
IDEuMg0KPiA+ICstLS0NCj4gPiArJGlkOg0KPiA+IGh0dHBzOi8vdXJsZGVmZW5zZS5jb20vdjMv
X19odHRwOi8vZGV2aWNldHJlZS5vcmcvc2NoZW1hcy9zb2MvbWVkaWF0ZWsvbWVkaWF0ZWssbW1k
dmZzLnlhbWwqX187SXchIUNUUk5LQTl3TWcwQVJidyFuN2xXSXpsT0Q1UEdyd0JWNFptd1hsWWJE
Z0k3UlFJMUJIXzkxOFZZX3VLYUZCQjlkN3lXMy1pU2ZPYnVUbWdtSlpNQUJSQVduMXR4SHYycC1p
bTkkDQo+ID4gKyRzY2hlbWE6DQo+ID4gaHR0cHM6Ly91cmxkZWZlbnNlLmNvbS92My9fX2h0dHA6
Ly9kZXZpY2V0cmVlLm9yZy9tZXRhLXNjaGVtYXMvY29yZS55YW1sKl9fO0l3ISFDVFJOS0E5d01n
MEFSYnchbjdsV0l6bE9ENVBHcndCVjRabXdYbFliRGdJN1JRSTFCSF85MThWWV91S2FGQkI5ZDd5
VzMtaVNmT2J1VG1nbUpaTUFCUkFXbjF0eEhtLWdqcFBUJA0KPiA+ICsNCj4gPiArdGl0bGU6IE1l
ZGlhVGVrIE11bHRpbWVkaWEgRHluYW1pYyBWb2x0YWdlIGFuZCBGcmVxdWVuY3kgU2NhbGluZw0K
PiA+IChNTURWRlMpDQo+ID4gKw0KPiA+ICttYWludGFpbmVyczoNCj4gPiArwqAgLSBNZWRpYVRl
ayBNTURWRlMgVGVhbSA8bGludXgtbWVkaWF0ZWtAbGlzdHMuaW5mcmFkZWFkLm9yZz4NCj4gDQo+
IE1haW50YWluZXJzIHNob3VsZCBiZSByZWFsIHBlb3BsZSwgbm90IGEgbWFpbGluZyBsaXN0Lg0K
PiANCj4gPiArDQo+ID4gK2Rlc2NyaXB0aW9uOg0KPiA+ICvCoCBNZWRpYVRlayBNTURWRlMgcHJv
dmlkZXMgZHluYW1pYyB2b2x0YWdlIGFuZCBmcmVxdWVuY3kgc2NhbGluZw0KPiA+IGZvciBtdWx0
aW1lZGlhDQo+ID4gK8KgIGhhcmR3YXJlIGFjY2VsZXJhdG9ycy4gVGhlIGNvbnRyb2xsZXIgZXhw
b3NlcyB2aXJ0dWFsIGNsb2Nrcw0KPiA+IHRoYXQgbXVsdGltZWRpYQ0KPiA+ICvCoCBjb25zdW1l
cnMgdXNlIHRocm91Z2ggdGhlIGNvbW1vbiBjbG9jayBmcmFtZXdvcmsuIFRoZSBkcml2ZXINCj4g
PiBhZ2dyZWdhdGVzDQo+ID4gK8KgIGNvbnN1bWVyIHJhdGUgcmVxdWVzdHMgYW5kIHNlbmRzIHRo
ZSByZXN1bHRpbmcgRFZGUyB2b3RlcyB0byB0aGUNCj4gPiBtdWx0aW1lZGlhDQo+ID4gK8KgIGhh
cmR3YXJlIHZvdGVyIGFuZCBWQ1AgZmlybXdhcmUuDQo+ID4gKw0KPiA+ICtzZWxlY3Q6IGZhbHNl
DQo+ID4gKw0KPiA+ICtwcm9wZXJ0aWVzOg0KPiA+ICvCoCBtZWRpYXRlayx2Y3A6DQo+ID4gK8Kg
wqDCoCAkcmVmOiAvc2NoZW1hcy90eXBlcy55YW1sIy9kZWZpbml0aW9ucy9waGFuZGxlDQo+ID4g
K8KgwqDCoCBkZXNjcmlwdGlvbjoNCj4gPiArwqDCoMKgwqDCoCBQaGFuZGxlIHRvIHRoZSBNZWRp
YVRlayBWQ1AgcmVtb3RlIHByb2Nlc3NvciB1c2VkIGZvciBNTURWRlMNCj4gPiBzaGFyZWQNCj4g
PiArwqDCoMKgwqDCoCBtZW1vcnksIGZlYXR1cmUgcmVnaXN0cmF0aW9uLCBub3RpZmllciwgYW5k
IElQSSBvcGVyYXRpb25zLg0KPiA+ICsNCj4gPiArwqAgbWVkaWF0ZWssbW11cC1zcmFtOg0KPiA+
ICvCoMKgwqAgdHlwZTogYm9vbGVhbg0KPiA+ICvCoMKgwqAgZGVzY3JpcHRpb246DQo+ID4gK8Kg
wqDCoMKgwqAgVXNlIHRoZSBNTVVQIFNSQU0gd2luZG93IGZvciBNTURWRlMgY2FsbGJhY2sgcmVj
b3JkcyBhbmQNCj4gPiBzdGF0dXMgZGF0YS4NCj4gPiArDQo+ID4gK8KgIG1lZGlhdGVrLG1tdXAt
ZW5hYmxlOg0KPiA+ICvCoMKgwqAgdHlwZTogYm9vbGVhbg0KPiA+ICvCoMKgwqAgZGVzY3JpcHRp
b246DQo+ID4gK8KgwqDCoMKgwqAgRW5hYmxlIHRoZSBNTVVQIHBhdGggZm9yIE1NRFZGUyBzaGFy
ZWQgbWVtb3J5IGFuZCBJUEkNCj4gPiBoYW5kbGluZy4NCj4gPiArDQo+ID4gK8KgIG1lZGlhdGVr
LHZjcC1pcGktaWQ6DQo+ID4gK8KgwqDCoCAkcmVmOiAvc2NoZW1hcy90eXBlcy55YW1sIy9kZWZp
bml0aW9ucy91aW50MzINCj4gPiArwqDCoMKgIGRlc2NyaXB0aW9uOg0KPiA+ICvCoMKgwqDCoMKg
IFZDUCBJUEkgY2hhbm5lbCBpZCBmb3IgTU1EVkZTLiBJZiBvbWl0dGVkLCB0aGUgZHJpdmVyIHVz
ZXMNCj4gPiB0aGUgcGxhdGZvcm0NCj4gPiArwqDCoMKgwqDCoCBkZWZhdWx0Lg0KPiA+ICsNCj4g
PiArwqAgbWVkaWF0ZWssbW11cC1pcGktaWQ6DQo+ID4gK8KgwqDCoCAkcmVmOiAvc2NoZW1hcy90
eXBlcy55YW1sIy9kZWZpbml0aW9ucy91aW50MzINCj4gPiArwqDCoMKgIGRlc2NyaXB0aW9uOg0K
PiA+ICvCoMKgwqDCoMKgIE1NVVAgSVBJIGNoYW5uZWwgaWQgZm9yIE1NRFZGUy4gSWYgb21pdHRl
ZCwgdGhlIGRyaXZlciB1c2VzDQo+ID4gdGhlIHBsYXRmb3JtDQo+ID4gK8KgwqDCoMKgwqAgZGVm
YXVsdC4NCj4gPiArDQo+ID4gK8KgICIjY2xvY2stY2VsbHMiOg0KPiA+ICvCoMKgwqAgY29uc3Q6
IDENCj4gPiArwqDCoMKgIGRlc2NyaXB0aW9uOg0KPiA+ICvCoMKgwqDCoMKgIE1NRFZGUyBjbG9j
ayBzcGVjaWZpZXIuIENvbnN1bWVycyBwYXNzIGFuIFNvQy1zcGVjaWZpYw0KPiA+IE1NRFZGUyBj
bG9jaw0KPiA+ICvCoMKgwqDCoMKgIGluZGV4Lg0KPiA+ICsNCj4gPiArcmVxdWlyZWQ6DQo+ID4g
K8KgIC0gbWVkaWF0ZWssdmNwDQo+ID4gK8KgIC0gIiNjbG9jay1jZWxscyINCj4gPiArDQo+ID4g
K2FkZGl0aW9uYWxQcm9wZXJ0aWVzOiB0cnVlDQo+ID4gZGlmZiAtLWdpdA0KPiA+IGEvRG9jdW1l
bnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3NvYy9tZWRpYXRlay9tZWRpYXRlayxtdDgxOTYt
DQo+ID4gbW1kdmZzLnlhbWwNCj4gPiBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5n
cy9zb2MvbWVkaWF0ZWsvbWVkaWF0ZWssbXQ4MTk2LQ0KPiA+IG1tZHZmcy55YW1sDQo+ID4gbmV3
IGZpbGUgbW9kZSAxMDA2NDQNCj4gPiBpbmRleCAwMDAwMDAwMDAwMDAuLjEzMzgxYzc4ZGJkMQ0K
PiA+IC0tLSAvZGV2L251bGwNCj4gPiArKysNCj4gPiBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJl
ZS9iaW5kaW5ncy9zb2MvbWVkaWF0ZWsvbWVkaWF0ZWssbXQ4MTk2LQ0KPiA+IG1tZHZmcy55YW1s
DQo+ID4gQEAgLTAsMCArMSw4NyBAQA0KPiA+ICsjIFNQRFgtTGljZW5zZS1JZGVudGlmaWVyOiAo
R1BMLTIuMC1vbmx5IE9SIEJTRC0yLUNsYXVzZSkNCj4gPiArJVlBTUwgMS4yDQo+ID4gKy0tLQ0K
PiA+ICskaWQ6DQo+ID4gaHR0cHM6Ly91cmxkZWZlbnNlLmNvbS92My9fX2h0dHA6Ly9kZXZpY2V0
cmVlLm9yZy9zY2hlbWFzL3NvYy9tZWRpYXRlay9tZWRpYXRlayxtdDgxOTYtbW1kdmZzLnlhbWwq
X187SXchIUNUUk5LQTl3TWcwQVJidyFuN2xXSXpsT0Q1UEdyd0JWNFptd1hsWWJEZ0k3UlFJMUJI
XzkxOFZZX3VLYUZCQjlkN3lXMy1pU2ZPYnVUbWdtSlpNQUJSQVduMXR4SHZzSHJYLTEkDQo+ID4g
KyRzY2hlbWE6DQo+ID4gaHR0cHM6Ly91cmxkZWZlbnNlLmNvbS92My9fX2h0dHA6Ly9kZXZpY2V0
cmVlLm9yZy9tZXRhLXNjaGVtYXMvY29yZS55YW1sKl9fO0l3ISFDVFJOS0E5d01nMEFSYnchbjds
V0l6bE9ENVBHcndCVjRabXdYbFliRGdJN1JRSTFCSF85MThWWV91S2FGQkI5ZDd5VzMtaVNmT2J1
VG1nbUpaTUFCUkFXbjF0eEhtLWdqcFBUJA0KPiA+ICsNCj4gPiArdGl0bGU6IE1lZGlhVGVrIE1U
ODE5NiBNdWx0aW1lZGlhIER5bmFtaWMgVm9sdGFnZSBhbmQgRnJlcXVlbmN5DQo+ID4gU2NhbGlu
Zw0KPiANCj4gV2h5IHRoZXJlJ3MgbWVkaWF0ZWssbW1kdmZzLnlhbWwgZmlsZSBpZiB0aGlzIGV4
aXN0cz8NCj4gDQo+ID4gKw0KPiA+ICttYWludGFpbmVyczoNCj4gPiArwqAgLSBNZWRpYVRlayBN
TURWRlMgVGVhbSA8bGludXgtbWVkaWF0ZWtAbGlzdHMuaW5mcmFkZWFkLm9yZz4NCj4gPiArDQo+
ID4gK2FsbE9mOg0KPiA+ICvCoCAtICRyZWY6IG1lZGlhdGVrLG1tZHZmcy55YW1sIw0KPiA+ICsN
Cj4gPiArc2VsZWN0Og0KPiA+ICvCoCBwcm9wZXJ0aWVzOg0KPiA+ICvCoMKgwqAgY29tcGF0aWJs
ZToNCj4gPiArwqDCoMKgwqDCoCBjb250YWluczoNCj4gPiArwqDCoMKgwqDCoMKgwqAgZW51bToN
Cj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgIC0gbWVkaWF0ZWssbXQ4MTk2LW1tZHZmcw0KPiA+ICvC
oCByZXF1aXJlZDoNCj4gPiArwqDCoMKgIC0gY29tcGF0aWJsZQ0KPiANCj4gRHJvcC4gc2VsZWN0
IGlzIGF1dG9tYXRpY2FsbHkgaW5mZXJyZWQgZnJvbSB0aGUgY29tcGF0aWJsZS4NCj4gDQo+IEJl
c3QgcmVnYXJkcywNCj4gUm9tYW4NCg0KSGkgUm9tYW4sDQoNClRoYW5rIHlvdSBmb3IgdGhlIHJl
dmlldy4gSSB3aWxsIHJlcGxhY2UgdGhlIG1haWxpbmcgbGlzdCBpbiB0aGUNCm1haW50YWluZXJz
IGZpZWxkcyB3aXRoIGFuIGluZGl2aWR1YWwgbWFpbnRhaW5lciBpbiB2Mi4NCg0KSSBhZGRlZCB0
aGUgY29tbW9uIHNjaGVtYSBmb3IgcHJvcGVydGllcyB0aGF0IG1pZ2h0IGJlIHNoYXJlZCBieSBm
dXR1cmUNClNvQ3MsIGJ1dCB0aGlzIHNlcmllcyBvbmx5IHN1cHBvcnRzIE1UODE5Ni4gVGhhdCBz
cGxpdCBpcyBwcmVtYXR1cmUuIEkNCndpbGwgcmV2aXNpdCB0aGUgRFQgcmVwcmVzZW50YXRpb24g
aW4gbGlnaHQgb2YgdGhlIG90aGVyIGJpbmRpbmcNCmZlZWRiYWNrIGFuZCwgaWYgYSBzZXBhcmF0
ZSBiaW5kaW5nIHJlbWFpbnMganVzdGlmaWVkLCB1c2UgYSBzaW5nbGUNCnNjaGVtYSBmb3IgdGhp
cyBzZXJpZXMuIEkgd2lsbCBhbHNvIGRyb3AgdGhlIGV4cGxpY2l0IHNlbGVjdCBibG9jazsNCnRo
ZSBjb21wYXRpYmxlIGFscmVhZHkgcHJvdmlkZXMgaXQuDQoNClRoYW5rcywNCkVjaG8NCg==

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797477446;
	b=leLdle0RwIAnu4pGJCazhYbBLxPckiUgIxYigOb1eID5fUNIpyVS3YERdzfz/ILFu+H5
	 dygfonZlB1vUKzarDnYo7y1cLaBdwhRPNh+E11VVpXXozM9deu7ALBpCL2WYowojorbJt
	 PwHSjmIgWns5SmXssajdm9KgXxrQ5xMjYk3BJnPaZNNT7IYikyDCBxLEKSvf96/yqQcw0
	 EGSLfWe4oHKC/z57sCTsOZ2cPbBAL+A8IVCulcOGfxwBPkXmYi7gJX59G7PZfVzePiSFc
	 HuLjHHI4pjst7yjIb4QiM1mO5QmMLR/gqCyYy3XtL3dvOTDvbzbOpUi2+W+/7Bxhs+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477446;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-CACHE:X-CID-P-RULE:
	 X-CID-O-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:
	 X-UUID:Received:Received:Received:DKIM-Signature:Received:Received:
	 From:To:Subject:Thread-Topic:Thread-Index:Disposition-Notification-To:
	 Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=3lHPiPpkLPxXf8k54qHTISP7zsLVH7hMv/UWFN/Ck4Q=;
	b=TYvx989A24LZ+kiKxrsKelFzOQvX8XLgQQa/sb05OxMpPKzRbwGQwu3tirrMpH5SnrmU
	 B2i5X87YRPPrhQXvUePKdz136oImVWQJHHhduNjr3y5TYIE42hQQfG/pSQJ1dJWHO/2qe
	 vhQcBPBpWgCUQaXmJoD1klTTrxzcNCSP6kadV7vm5/hociX55POql7CTXh/kuF43czXoA
	 md4GO9kvFSc3Bkb8XUypnuT3hMnaxaIO7HyRtQP40esmPYuuliU85YtEsELvIIgAzgefj
	 xDNQTwXQ2UqzbbzOwcSwKgCIll++T1gvktST5lR+h44H98j9+RFR1QC2kliY+bxkgzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=IGR8APe2;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=QFut3lOc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EEA606A31D;
	Thu, 17 Dec 2026 03:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4EEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=IGR8APe2;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=QFut3lOc
X-UUID: 5e87de80f9c811f1a7aecdb2598be72c-20261217
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:To:From; bh=3lHPiPpkLPxXf8k54qHTISP7zsLVH7hMv/UWFN/Ck4Q=;
	b=IGR8APe2zUCyf10ukY+EIfz3uEDkSmbaOqH3MTno1PZegGOdtKyKP7rNQufDAekHec1PPQroOPMKuBbfkd/LUgP6K99dzOYxVOny33cNQxJxZ3TJjTgkwA8JuU0F1NMuGAVdvllw6pETUrsEDfCiba3+ZY6w4poDSIZm27L6hw4=;
X-CID-CACHE: Type:Local,Time:202612171021+08,HitQuantity:5
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:dbeba4d4-c917-4c58-9e42-ad67b9080dc6,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:c045e5cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 5e87de80f9c811f1a7aecdb2598be72c-20261217
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <echo.zhang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 35961548; Thu, 17 Dec 2026 11:17:19 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 11:17:18 +0800
Received: from SG2PR04CU010.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 17 Dec 2026 11:17:18 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bUWnrf0PBCFNIPLSxHPPW01+TZxZdEJPD98xBckjNROkwfK4hFW2MHuiasHFqJFAJnNA25kPFlYYdYPwO4Q5/oUmuHCybakLIJDPp2MxTNFdgIPySAKdpK4su7P3tUSe/JoV6By09kjKR08SUKz6R/uu0gvWSP2h9NQUDILK++Eu+8vjyMICucK+GL6KCKKMXdhtexBS6GlxOwlVLqkdR+zizhx9D2AOlHQLzHOvQaGfs0GbG0t321IINxJFkEgLymeXQtWaKBCQsCP6GI3Ep9lrIT5J3m/7nMAsFLZC4K8VYLbmy0eFHNzaHjbiEAFpYa7SZ7x+pOxrEhuf+wvoaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3lHPiPpkLPxXf8k54qHTISP7zsLVH7hMv/UWFN/Ck4Q=;
 b=gXQ7q2N66N7o1UDgVjJ6b2QbXnmpiZM1sCQWOZeCBq5eOS1MHxgk/5sr3ivggxsLJj8NfVtVjdTWa7mf/NzN52aIHNuzFvgA/nBUGzYDZsDCMjxWaVwLhNmipJrjkqhIjkjOpdEGE94TQf+8Fj7BN6Wmj3+JmXpqkP8jmbf/cIZ6OVHOoHJ0q2jwzkJ6VcdUVneJPBaibOLOUNY5DpOF4BPFUQdw+BoFh87uVcWbfX8Mg4luu9qnnd/3g5VB7jfVxkl3CzVqUy6CMhv08wvHEr9R7I+s0vbt+oSlwJGYaAIhVtrlLC9f6c7yOv9I2CbW2dDnxSLHzGIvasitzo4MEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3lHPiPpkLPxXf8k54qHTISP7zsLVH7hMv/UWFN/Ck4Q=;
 b=QFut3lOcqTrSP232FVRaqJSB1fqeEHJ+X4VwKeh05Viftvh0I8tZcVg7l1gPd1JUtPFVkmp/hUABQOsF279guFrUOrlPaBMaAILyKMhzV/PrZ47yrKc5f+4BAnTP6NrcMp6jKhVhmTQb2J8S2UHfZXw4vp7ZUNexcL0+ojF4Y8g=
Received: from TYSPR03MB7823.apcprd03.prod.outlook.com (2603:1096:400:480::6)
 by SEZPR03MB7960.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 03:17:14 +0000
Received: from TYSPR03MB7823.apcprd03.prod.outlook.com
 ([fe80::d47e:c3ef:770b:7bd7]) by TYSPR03MB7823.apcprd03.prod.outlook.com
 ([fe80::d47e:c3ef:770b:7bd7%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 03:17:13 +0000
From: =?utf-8?B?RWNobyBaaGFuZyAo5byg546JKQ==?= <Echo.Zhang@mediatek.com>
To: "robh@kernel.org" <robh@kernel.org>, "justinstitt@google.com"
	<justinstitt@google.com>, "llvm@lists.linux.dev" <llvm@lists.linux.dev>,
	=?utf-8?B?TWluZy1GYW4gQ2hlbiAo6Zmz5piO5rGOKQ==?=
	<Ming-Fan.Chen@mediatek.com>, =?utf-8?B?S3lyaWUgV3UgKOWQtOaZlyk=?=
	<Kyrie.Wu@mediatek.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "nathan@kernel.org" <nathan@kernel.org>,
	"bmasney+clk@redhat.com" <bmasney+clk@redhat.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, "jbrunet+clk@baylibre.com"
	<jbrunet+clk@baylibre.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
	"morbo@google.com" <morbo@google.com>, "ndesaulniers@google.com"
	<ndesaulniers@google.com>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "krzk@kernel.org" <krzk@kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "sboyd@kernel.org" <sboyd@kernel.org>,
	"linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>
Subject: Re: [PATCH 3/7] soc: mediatek: add MMDVFS core driver
Thread-Topic: [PATCH 3/7] soc: mediatek: add MMDVFS core driver
Thread-Index: AQHdfKJkhOmgRRZ+UUakL+DoW+9m/7c+nY4AgCITZAA=
Date: Thu, 17 Dec 2026 03:17:13 +0000
Message-ID: <06bb12ece2d81f72607db9dc4a83f1fad988e606.camel@mediatek.com>
References: <20261125060037.649659-1-echo.zhang@mediatek.com>
	 <20261125060037.649659-4-echo.zhang@mediatek.com>
	 <647d4527-dd99-4f1e-98ff-a6a5317560e6@kernel.org>
In-Reply-To: <647d4527-dd99-4f1e-98ff-a6a5317560e6@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: TYSPR03MB7823:EE_|SEZPR03MB7960:EE_
x-ms-publictraffictype: Email
client-request-id: 70264e4b-11a1-48fb-bf1f-5c9c38b016af
request-id: 16022145-da18-489e-4b8d-08df5bec3f19
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|1800799024|7416014|11063799006|56012099006|4143699003|261009223027099003|6133799003|921020|18002099003|22082099003|261026121527099003|261022075727099003|261026140227099003|261021123027099003|261021135927099003|261022115727099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261022113327099003|261026130827099003|10067099003|261021130227099003;
x-microsoft-antispam-message-info: Y1MnQzpuNLiRaa6k4LZrzZch1rZ7iqPv5HYAjhaeaPouBVAi5gEuJSyT9Lpoj9iq/vAaNUDf9LlPP6bWpJfjMbtM/sx+m5kh+FpqGky5H32FHLTtDB9aCGadt5Hok4EGFAt6dfBTvcTU4IYm/elIlRL3h21bkVE0YwEXk5gCCUz7mbfDCMttkA0onv98W/mu4rNWfqIQNTumZ+eH35tIr0V5bRkxxv7x3W2b1Vr1e4a4kzmOeUmmtTsBvt77PdvU8jbdOu2pEiNrEcUOXaZu/7Wzf8bJt3d4hXsE0zE+rr5xwOzcjwZaVn7m26D0hon1GBkqFGSAIyJIXXmmRytudPSwykEmt+e9ieC9RFH+QV6MYdXNtiwwoHzPsLJKH6AdKfzu4/IsECKlRj2WqMCPU9RcxVecsZ+D9DNEH3fcComhpuDPr5zmxDrU8bEw7B1O8GXuPOx5XBGeKPCcJIXCr9bmq31ViajqUmWXXYkKK1vMj8RHoYE+m9SydSl54EFHgDKqOEsi37tWaYnIgFe8VokkSQ6DALVa4pdB8Lz8IUtpxc8fWrq4rzhY8G7TsyEDKLpV7a10b+K3JyFmTJ1+IZ/KJlCdJtVRMlKAiO3Cr9809mVunxDyxdoZef1MP87afClJkraZ8kCQtB3eIGDzRIc77W8VkXxUTj2pm68x1ziFtpagTHr7RrBVZJBz9erWjoayfyQ5yv1I4i/lkcnUTQ==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(7416014)(11063799006)(56012099006)(4143699003)(261009223027099003)(6133799003)(921020)(18002099003)(22082099003)(261026121527099003)(261022075727099003)(261026140227099003)(261021123027099003)(261021135927099003)(261022115727099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022113327099003)(261026130827099003)(10067099003)(261021130227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dFlYYktsMndDbUNOc29NSE9jck9zaGpjZFpNdUd0VVR6VUo3enY5NTlnTHlS?=
 =?utf-8?B?V3JueHRmZGVCNHFKVE9nMjVtSnhyVWZveitaaUs4MGNzNFJyWTVYMFQyb0dR?=
 =?utf-8?B?WE1GNUpMWDlxVlRSWFJOWHFnVnJ5ZW9HazlXNWUyRUlQams3QUNjL3VHMnNu?=
 =?utf-8?B?Z01sYlVBNHNPZUsyL01YaHJhM2MxNFFWWVhYL25zV2RMRUcxRWFqeFk5Q3A3?=
 =?utf-8?B?VlQyd2V3QWlRR3ZwcER0KzF5TDdkdGpGZ3Z1aFJxMnNYSVpJZWdEbk5aZ3JS?=
 =?utf-8?B?bVdOOXh2eVcxaGNRQ0IzbzBXV3pqM1VOVWJ1Y3IzWWc0ajJQbUV5cWh2UWNQ?=
 =?utf-8?B?cW1CZHJLN3JlZUNjVmoybDgxZDVSQXc1SkU5citHYVRhaWFkcTA5YVBUSWVv?=
 =?utf-8?B?aStLNVp3RUoxZFpKQ2d1MmtaUVppRzQ1cEx6TTltNTVIbk9VaERQTkNtM25z?=
 =?utf-8?B?N3ZmM2hqdWZsYTVQcG5KQ0NwMHFQQzlmNCtmUHlOb1ZFQmFCMW5IMUVrU3hD?=
 =?utf-8?B?UGdDNEJiK05YaFNmTlphc3JtTFRZYk4vRzBFa3RBc2RvSTBUK3d0OGZSZ1B2?=
 =?utf-8?B?Y0kzZkJNWU1SdHNNdEJRK2JnUDlZMlBnZVgrV1ZicmQ5cktoRENXTERPbEpo?=
 =?utf-8?B?c2FyOVBlNlo4bGEwRkFIZWltNlJwenNGUksvNFM0eFdWT21kMWhZMTk5aXEy?=
 =?utf-8?B?eUtMTi9LUElTNjFBVXQ3aGtrUU9VL2hmeEpsNUtQWW8xc2REVFcxRis5TkJv?=
 =?utf-8?B?b2xPSXl1cE8xeDNlUzA2SDJ0bXlPb1h2Yytub0EwdEkzYmxiblVUVmZJNHF1?=
 =?utf-8?B?dFNBS0N5bUwxMTQ5dFJQTTUwZ1A4bithYXpRUW12aEY3cW5BN2d4N2U1Z2VM?=
 =?utf-8?B?MUU2QnBTaEZDOFNJbXV3YnIxYWMzZGQ2alpOSS9NYlpwWXRiVXlWR2sxb3hF?=
 =?utf-8?B?bC9Mb1N2ckhrRXh6UmVrSEIyMm1iVnhnUGxhOHlhRHlUUW1wbEdlbDFJTU5G?=
 =?utf-8?B?aVIxRFhOQjd2UDluY0tMOEE5Qk01cWNjUVZjMUxxTzk5WjFtK2xRTFVzZDNk?=
 =?utf-8?B?N3VaaXBRYXpndDJqVW9oT0VwTzFLSHV3OWM2dC9nejV5Mm1kbWgxblN1MCt5?=
 =?utf-8?B?bVpBMnFjOE13ZlVYM2N6UzVsMFN2clVFSThOZTJ0S3NBNnNXYzRHNEtta3pJ?=
 =?utf-8?B?S2UxK214OS8yekoxUldWL1BpS251K2dXUXNVRkkwcER0YmYxbHFsMFFMWDlt?=
 =?utf-8?B?ZUNsMVIvY0s2ZG5WRzdsVnpVWUNUN081MGlCblUzd0JlRGY1eDRhckxZS3oz?=
 =?utf-8?B?RFJPRklVK2N3cC81MzhzNHg2aCtyelNxOUNteWQwTlcvcWlBRS9pa2pFSGx1?=
 =?utf-8?B?Z3BEZDFvZk83YzhkSEVMUGJqMkd0dmdNMVZPNUZPTG5FbHJxVzd1Rkpyemdi?=
 =?utf-8?B?L2FUVGExSXJScHhxMXZUcGt5azA1OXp3dHNlamd4WGsyMWRRT25ISWlZNzdo?=
 =?utf-8?B?WEordkhMckhzYjd2NTlmSEFhYkl0ZGpvNXcwbW9TU3YxSmtnd1ZMUnUwWksr?=
 =?utf-8?B?Y25JMVhGTjZsT20zOFZ2a0dKaDZ1RDlwL0twalVrTkxGVUV5UUo5aDRBWWVj?=
 =?utf-8?B?dS9SSkhhaTE5Q2tWdmFiZUpxVHQ4YTNKMWovNE82Rml3d2hzNkxHWGR2WTkz?=
 =?utf-8?B?QndBRnFCdTU1aWZub3pnTjh6VkVJeW9SeExuaUNFNXRiNlA4RkU2S2lxUHpZ?=
 =?utf-8?B?ZXltWHBJNzdtNEt6VGtHUHNpZnNvd1hlOFpFdjZIeXVxUjFHSUZRMW1UVHh3?=
 =?utf-8?B?a3M4NkdqUDkyRG95MnVRZ1lUV29FMXQ4c2FrZW9FOTBCazhFTmdJQzFiVVBU?=
 =?utf-8?B?TDhrQnJQdnRGaSttNi9vYmU2U2x5M0VXL1dnR0w3bXAvUmlHREZIMHN0TjNx?=
 =?utf-8?B?MmhpdTJVb0VnYnhZOUcxRHFBWnV1clIzWWx0cHMvU2dBOXlYclBBck1UWlFk?=
 =?utf-8?B?Q3UwaTBFYUYzUXNnajBEeDNOY3hjdG5ZTVF6clpCU0lZbnZRZ1VJRFB1SERM?=
 =?utf-8?B?UVVCRzF0emo3cENHNk5Yck9EWDZwV3I2Q3JieklxVFdOZFB2QUNWZ3Z5WHhD?=
 =?utf-8?B?aTdDT3BCUVlrRFlRUGdJNG42azB0RXoxYUU5OWZjUkhPS0ZGVnZ0c3JVN2kr?=
 =?utf-8?B?Z3Q3cVJNM3B1azdGc0ZKaTN0b0FzSWh5QW1WNVdWL0FMd3FacCs1S2NsempN?=
 =?utf-8?B?aldEZEEwdkxrMytsUkJjazduMHRnakFxVGozdTU0RU9Rc1RaTDhJOG1NbHFt?=
 =?utf-8?B?aEZKeUFrbVM3LzZWemVCV2hMRVExNXZjdys4MXg4Ulo2RHNOVlcxUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <929250ACBF022746AB011F2DBC502A0B@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: HJN8DSauFlHzkkzFlYtPhThefW2OBUZfXndnh2tJbl2M7h8i0OIdc3gVL127VMFg9U88VSDFRwVomPo+mI+WEaUx6oRXb9/MzVe+uPXvgl96PbOpftFQP71g6HXSDgesrlzVhG5Uy0J83TOERZafv+IDTATik45a23VO9iXc64dLAfGezFZ52V7QEaV7ypovStAjUJYyt8ThGkom0+1iCCh8iZNdq/HvhaydyGEc06XCDKhO2UiNhi2P6lstKfkutOWierDlE/7JG6fNNemwaYSLlePCUJU/1B8eqJuK3VlcVvB1mFLU7rIZPGCQor4mxKX+ctBILTv75ad+67h23w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYSPR03MB7823.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16022145-da18-489e-4b8d-08df5bec3f19
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 03:17:13.8719
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rgNmsIBPBijcFqUo+VVOb/qhGNnz7boLIrlVSJ7ljaiXp1d1FBeFvpNdpkOG9Bo5ScIhQysnCR01EY3BIAOIHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB7960

T24g5LiJLCAyMDI2LTExLTI1IGF0IDExOjU0ICswMTAwLCBLcnp5c3p0b2YgS296bG93c2tpIHdy
b3RlOg0KPiBPbiAyNS8xMS8yMDI2IDA3OjAwLCBFY2hvIFpoYW5nIHdyb3RlOg0KPiA+IEFkZCB0
aGUgY29tbW9uIE1lZGlhVGVrIE1NRFZGUyBkcml2ZXIgZnJhbWV3b3JrLg0KPiA+IA0KPiA+IFRo
ZSBjb3JlIGRyaXZlciBoYW5kbGVzIGRldmljZSBwcm9iaW5nLCBTb0MgZGF0YSBzZWxlY3Rpb24s
IGNsb2NrDQo+ID4gcHJvdmlkZXINCj4gPiByZWdpc3RyYXRpb24sIHBvd2VyLW1hbmFnZW1lbnQg
bm90aWZpY2F0aW9uLCBhbmQgZGlzcGF0Y2ggdG8gdGhlDQo+ID4gbWljcm9wcm9jZXNzb3IgdHJh
bnNwb3J0IHVzZWQgZm9yIHJ1bnRpbWUgcGVyZm9ybWFuY2Ugdm90aW5nLg0KPiANCj4gSSBkb24n
dCBnZXQgd2h5IERWRlMgZHJpdmVyIGlzIGEgc29jIGRyaXZlci4gVGhpcyBzaG91bGQgdXNlIHBy
b3Blcg0KPiBMaW51eCBzdWJzeXN0ZW1zIGFuZCBiZSBwbGFjZWQgdGhlcmUuDQo+IA0KPiA+IA0K
PiA+IFNpZ25lZC1vZmYtYnk6IEVjaG8gWmhhbmcgPGVjaG8uemhhbmdAbWVkaWF0ZWsuY29tPg0K
PiA+IC0tLQ0KPiA+IMKgZHJpdmVycy9zb2MvbWVkaWF0ZWsvS2NvbmZpZ8KgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqAgfMKgIDE5ICsNCj4gPiDCoGRyaXZlcnMvc29jL21lZGlhdGVr
L01ha2VmaWxlwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfMKgwqAgMSArDQo+ID4g
wqBkcml2ZXJzL3NvYy9tZWRpYXRlay9tbWR2ZnMvTWFrZWZpbGXCoMKgwqDCoMKgwqDCoMKgwqAg
fMKgwqAgNiArDQo+ID4gwqBkcml2ZXJzL3NvYy9tZWRpYXRlay9tbWR2ZnMvbW1kdmZzLWNsay5j
wqDCoMKgwqDCoCB8IDQ2MiArKysrKysrKysrKysrKw0KPiA+IMKgZHJpdmVycy9zb2MvbWVkaWF0
ZWsvbW1kdmZzL21tZHZmcy1jb3JlLmPCoMKgwqDCoCB8IDU4MQ0KPiA+ICsrKysrKysrKysrKysr
KysrKw0KPiA+IMKgZHJpdmVycy9zb2MvbWVkaWF0ZWsvbW1kdmZzL21tZHZmcy1pbnRlcm5hbC5o
IHwgMzA1ICsrKysrKysrKw0KPiA+IMKgaW5jbHVkZS9zb2MvbWVkaWF0ZWsvbW1kdmZzLmjCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8wqAgNzIgKysrDQo+ID4gwqA3IGZpbGVzIGNo
YW5nZWQsIDE0NDYgaW5zZXJ0aW9ucygrKQ0KPiA+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IGRyaXZl
cnMvc29jL21lZGlhdGVrL21tZHZmcy9NYWtlZmlsZQ0KPiA+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0
IGRyaXZlcnMvc29jL21lZGlhdGVrL21tZHZmcy9tbWR2ZnMtY2xrLmMNCj4gPiDCoGNyZWF0ZSBt
b2RlIDEwMDY0NCBkcml2ZXJzL3NvYy9tZWRpYXRlay9tbWR2ZnMvbW1kdmZzLWNvcmUuYw0KPiA+
IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IGRyaXZlcnMvc29jL21lZGlhdGVrL21tZHZmcy9tbWR2ZnMt
aW50ZXJuYWwuaA0KPiA+IMKgY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvc29jL21lZGlhdGVr
L21tZHZmcy5oDQo+ID4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvc29jL21lZGlhdGVrL0tj
b25maWcNCj4gPiBiL2RyaXZlcnMvc29jL21lZGlhdGVrL0tjb25maWcNCj4gPiBpbmRleCBkNzI5
Mzk3N2YwNmUuLmJiMjczYTQ0NjFmMCAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL3NvYy9tZWRp
YXRlay9LY29uZmlnDQo+ID4gKysrIGIvZHJpdmVycy9zb2MvbWVkaWF0ZWsvS2NvbmZpZw0KPiA+
IEBAIC02MCw2ICs2MCwyNSBAQCBjb25maWcgTVRLX1JFR1VMQVRPUl9DT1VQTEVSDQo+ID4gwqAJ
ZGVmYXVsdCBBUkNIX01FRElBVEVLDQo+ID4gwqAJZGVwZW5kcyBvbiBSRUdVTEFUT1INCj4gPiDC
oA0KPiA+ICtjb25maWcgTVRLX01NRFZGUw0KPiA+ICsJdHJpc3RhdGUgIk1lZGlhVGVrIE1NRFZG
UyBzdXBwb3J0Ig0KPiA+ICsJZGVwZW5kcyBvbiBBUkNIX01FRElBVEVLIHx8IENPTVBJTEVfVEVT
VA0KPiA+ICsJZGVwZW5kcyBvbiBNVEtfVkNQX1JQUk9DDQo+IA0KPiBEb2VzIG5vdCBleGlzdC4N
Cj4gDQo+ID4gKwloZWxwDQo+ID4gKwnCoCBTYXkgeWVzIGhlcmUgdG8gYWRkIHN1cHBvcnQgZm9y
IHRoZSBNZWRpYVRlayBNdWx0aW1lZGlhDQo+ID4gRHluYW1pYw0KPiA+ICsJwqAgVm9sdGFnZSBh
bmQgRnJlcXVlbmN5IFNjYWxpbmcgY29udHJvbGxlci4gVGhlIGNvbnRyb2xsZXINCj4gPiBwcm92
aWRlcw0KPiA+ICsJwqAgdmlydHVhbCBjbG9ja3MgZm9yIG11bHRpbWVkaWEgaGFyZHdhcmUgYmxv
Y2tzIGFuZA0KPiA+IGNvb3JkaW5hdGVzDQo+ID4gKwnCoCBwZXJmb3JtYW5jZSB2b3RlcyB3aXRo
IHBsYXRmb3JtIHZvbHRhZ2UgcmVzb3VyY2VzLg0KPiA+ICsNCj4gDQo+IC4uLg0KPiANCj4gPiAr
LyogTG9nZ2luZyBtYWNyb3MgKi8NCj4gPiArI2RlZmluZSBtbWR2ZnNfZGJnKGRldiwgZm10LCBh
cmdzLi4uKSBcDQo+ID4gKwlkZXZfZGJnKGRldiwgIlttbWR2ZnNdICIgZm10LCAjI2FyZ3MpDQo+
ID4gKyNkZWZpbmUgbW1kdmZzX2luZm8oZGV2LCBmbXQsIGFyZ3MuLi4pIFwNCj4gPiArCWRldl9p
bmZvKGRldiwgIlttbWR2ZnNdICIgZm10LCAjI2FyZ3MpDQo+ID4gKyNkZWZpbmUgbW1kdmZzX3dh
cm4oZGV2LCBmbXQsIGFyZ3MuLi4pIFwNCj4gPiArCWRldl93YXJuKGRldiwgIlttbWR2ZnNdICIg
Zm10LCAjI2FyZ3MpDQo+ID4gKyNkZWZpbmUgbW1kdmZzX2VycihkZXYsIGZtdCwgYXJncy4uLikg
XA0KPiA+ICsJZGV2X2VycihkZXYsICJbbW1kdmZzXSAiIGZtdCwgIyNhcmdzKQ0KPiA+ICsNCj4g
DQo+IE5vLCBkbyBub3QgcmVpbXBsZW1lbnQgc3RhbmRhcmQgTGludXgga2VybmVsIEFQSXMvZnJh
bWV3b3Jrcy4NCj4gDQo+IFRoaXMgYXBwbGllcyBFVkVSWVdIRVJFIGhlcmUuDQo+IA0KPiANCj4g
DQo+IEJlc3QgcmVnYXJkcywNCj4gS3J6eXN6dG9mDQoNCkhpIEtyenlzenRvZiwNCg0KVG8gY2xh
cmlmeSBvdXIgcHJldmlvdXMgcmVwbHksIHdlIHdvdWxkIHByZWZlciB0byBrZWVwIE1NRFZGUyB1
bmRlcg0KZHJpdmVycy9zb2MvbWVkaWF0ZWsvLg0KDQpNTURWRlMgbWFuYWdlcyB0aGUgbXVsdGlt
ZWRpYSBEVkZTIHZvdGluZyBmdW5jdGlvbiwgaW5jbHVkaW5nIHRoZQ0KRFZGU1JDIHZvdGVyIGlu
IHRoZSBzaGFyZWQgTU0gSFdWIGJsb2NrIGFuZCB0aGUgYXNzb2NpYXRlZCBWQ1AvTU1VUA0KZmly
bXdhcmUgY29vcmRpbmF0aW9uLiBDQ0YgcHJvdmlkZXMgdGhlIGNvbnN1bWVyLWZhY2luZyByZXF1
ZXN0DQppbnRlcmZhY2UsIHdoaWxlIHBoeXNpY2FsIG11eCBhbmQgZ2F0ZSBjb25maWd1cmF0aW9u
IHJlbWFpbnMgd2l0aA0KdGhlIGV4aXN0aW5nIGNsb2NrLWNvbnRyb2xsZXIgZHJpdmVycy4NCiAg
DQpXZSBhcmUgY29uc2lkZXJpbmcgZHJpdmVycy9zb2MvbWVkaWF0ZWsvbXRrLWR2ZnNyYy5jIGFu
ZA0KZHJpdmVycy9zb2MvcWNvbS9xY29tX2Fvc3MuYyBhcyByZWxldmFudCB1cHN0cmVhbSByZWZl
cmVuY2VzLiBUaGUNCmxhdHRlciBhbHNvIHJlZ2lzdGVycyBhIENDRiBjbG9jayBwcm92aWRlciB3
aXRoaW4gYSBTb0MgZmlybXdhcmUNCmNvbW11bmljYXRpb24gZHJpdmVyLg0KDQpGb3IgdjIsIHdl
IHdpbGwgY2xhcmlmeSB0aGVzZSByZXNwb25zaWJpbGl0aWVzIGFuZCBpbnRlcmZhY2UNCmJvdW5k
YXJpZXMuIFdvdWxkIHJldGFpbmluZyBNTURWRlMgdW5kZXIgZHJpdmVycy9zb2MvbWVkaWF0ZWsv
DQpiZSBhY2NlcHRhYmxlIHdpdGggdGhpcyBvcmdhbml6YXRpb24/DQoNCkJlc3QgcmVnYXJkcywN
CkVjaG8NCg==

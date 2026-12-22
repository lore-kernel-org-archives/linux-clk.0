Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797943452;
	b=0FtIVca1cMHTiXoR80aCB6z84L4podvM37TJ3AQr7MEP7hJLeZLGLNOpUm5kRhJR/oiS
	 5JdOOQwekne99VyWA6YfpeMZGq82z3ErxjYIFfxfwG1+Z4bVIUq6ps5I5uEMxwuMdITQO
	 Ob9VMXTo7lCZDpzP9GJHJWPNpZpuazqROo+nU3Ox4JSjLlODk8nuzjFpRrkDxdEImB62K
	 HUbQNG/5LaP5/IXiuPAOjc96GZVDWsLt6XN+H+ieDi5Qk6EHKzM7muSuvls+gNyGGLAl3
	 BOp7TbkfvoddW0xOxjo30SizR13+ku5zF4m31o/LJPEFdfjCTfoB2zYapLQBBME8IDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943452;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0lifnzpSoICNBnRATQJPJFMCm0c1FELjgwBU8kZz1Rs=;
	b=ebiBvbjcLnNaaKd7Ee5pGPUoY28vmuNLPMEuI5iWTXG79+33xn3XML4yNQDYeLoz0Uf2
	 FBAXTYjv9NYTQFqHRIauZOWMpqpERXqtSTBw2EUgwx9ndqeq7tC6m8SG5PbBxpgi51Qzn
	 j1kQWvRFVyuyrvzu1FvqsPJBFGDeJlx3aHS8d0ycRC/K0EpGoYlqm4WvBJIxC5QoqcPo/
	 BcFuND6FK1o09jnkBlhB2OdWKgJpKpUbg/oKWYteHONIiMsxBkobi97k/MDlths8h27/D
	 K2wu7jJq1ZuHd3T7FbYePD0fxdSxEmDaCVT6aLxFO+XPXyuLZSAIlMUM8QRM2xaCdiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fzSykiud;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.61
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010061.outbound.protection.outlook.com [52.101.228.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2860606A31A;
	Tue, 22 Dec 2026 12:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2860606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fzSykiud
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XINPl8Sx9h1Lezz37TvUNfbrXmcvSI6roP87IEdMwgRKmTMFZF6nSn3/N0NKDu2CG1rRSHWefHgAl7NwqpltYpK7HG5eJaj3dx29VHWwUTzMEa7rU6fk84ESaNThYOTdq7JRVxtU+mwP4VEIakkCH73JV3hi9tkKM094AcnwzRyF288Ke+wjRtok4IHv1Wcgjfw42tgXNANC0yOBMkzdzdiZJomVkf8WC5YcYvnD+VBvYfOA5wBQGFFoJWdH6dTrOLyXNOBYqbunTZ+SkzSWTy9mdeb+Kq9LqT3m0WStTBDwHgvLEW7Yolx72stUX/YVnAW02eQzbal5XuKs9MadPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0lifnzpSoICNBnRATQJPJFMCm0c1FELjgwBU8kZz1Rs=;
 b=UEef6ifK2mnqeMAXIiURYBttNVJY8mESnZFVtQiVgkpYDbejx9KTQANDu3wQ9IO9ZOUFR/WBe4E7PX13EG1VcTl1wxi46cjQqBWwpi8PpuHkiMoNr9zQF+vEFWmMERsO55MyjSQaw7xxqpIjpCropnvxnsTSNAMlcnzzU/zPa5g4JrtfM5GyEFEP1mGmAJBRpmsmbiuJNVwdzR9PfQJiLfvF4EJpR9GcquMJ1qgHpZdJq9pf4H8bXofHzv+L1s2m44ccjpwultNjrN4ALZ1IhaGaQuIXMM7mpN3VP4SU0hIsrIZdp/iN78WHYuDvzYs8yhmhunoFZcchMzPb/m3NkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0lifnzpSoICNBnRATQJPJFMCm0c1FELjgwBU8kZz1Rs=;
 b=fzSykiudWzHdoNvzEkoEwiMzdj7KvP0VM6FNJOYrvEO1vHvV4SfoXSg0aJEmhG5JND2FA8/ry//KcYfIaLOyOsq/Rulo288mKUWypQrWjVwP4WZqiDY5BPqZfh7R3v9n9jpffaVZ2LkTXhZ2DKzu+2HR9ssQ6GzlXb3kMES8v9o=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS7PR01MB16924.jpnprd01.prod.outlook.com (2603:1096:604:420::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 12:44:08 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:44:08 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Diogo Ivo <diogo.ivo.sx@renesas.com>, "Lad, Prabhakar"
	<prabhakar.csengg@gmail.com>, geert renesas <geert+renesas@glider.be>
CC: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "magnus.damm"
	<magnus.damm@gmail.com>, Prabhakar Mahadev Lad
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "jacopo.mondi"
	<jacopo.mondi@ideasonboard.com>, "linux-renesas-soc@vger.kernel.org"
	<linux-renesas-soc@vger.kernel.org>, "linux-clk@vger.kernel.org"
	<linux-clk@vger.kernel.org>, "linux-media@vger.kernel.org"
	<linux-media@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>
Subject: RE: [PATCH 3/7] media: dt-bindings: renesas,rzg2l-cru: Document
 Renesas RZ/G3L CRU block
Thread-Topic: [PATCH 3/7] media: dt-bindings: renesas,rzg2l-cru: Document
 Renesas RZ/G3L CRU block
Thread-Index: AQHdkg0OngyN04U4dE+nnuUw2l92Vrdo+KVQgAAGw4CAAABPIA==
Date: Tue, 22 Dec 2026 12:44:08 +0000
Message-ID:
 <TYYPR01MB6603F23F29F08899978E96788658A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
 <20261216-divo-ssgrlpcsrc-2954-cru-v1-3-c86c73762e16@renesas.com>
 <CA+V-a8vNEL1RoJ6FivRrxo2hgdciqET+mAQeeiB60KuLdbuY2w@mail.gmail.com>
 <TYYPR01MB66037BE79BE8E868EA3C33C28658A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <30671057-13d6-4891-8377-a3ee8b4e6d9e@renesas.com>
In-Reply-To: <30671057-13d6-4891-8377-a3ee8b4e6d9e@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS7PR01MB16924:EE_
x-ms-office365-filtering-correlation-id: 52b14601-b103-41b2-3479-08df60294559
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|56012099006|11063799006|4143699003|22082099003|18002099003|261026121527099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261009223027099003|10067099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 +NichFr/XOvqFlDNrQAQFLbwZsJzsDe5S4UG6UBOhiyCxritQaWBTiifvNIqYP5uMM59Q9f3Wk1QWAMGvUjEDLuVHMskzylcy4zJmJJHKZr/rl+GyseX6cLcq8jAUxodzD3L14v2hwMeJTqe1YhS5B4cW1aFNoKKSjsFJGCDvLQvEv37TM5LPhY2cLdGlAkG1qJOX+gJUIQ3qCaNTETYPizf51Fnw8EYbQfJ9m/RDnfMFIw3zpQIsqBJnZhjvtbZU/uLiS1PmatL1vNE3XUTVKfWKZNVBQ88IhBxE5EFM6jJtcta+kSbmX+9Z7fTkNMFAnqxXG6KFbOwyqPGleF0dnQ92zjwjyl61Yyh+NvxDzQDxJSOcwdA8I6XvNyEEYkR/8/w8Cs3Zssa8D6NJ/4DA2/rE+l616LWYYT/dryOV9WuDh4xamd7jlxQ583OYhdukLUGTBAil9tvFhMHK5hKlGLHnjt08rfUaITHIJ/dg0Ul2pThDrlNEsnI2XokoauVx9huQ0k9NMOu4GuwEhV68SJcht7l090NOZ30WoYnYpwCmEBeES2K1EL8ucC3RM9Iu9kVuvVQaAv4bJT8dSM0VMzuXU0Z646itE/P7YtlvccLNkB5dBnVp5ubZFwoCeo9wYCyzk8/nL6zSp6AQt94gK7uP+UjNWQAETpVq95GyICs19QGYVYS7udEFKWTczGMBYwzMllo052A2w5LRtRDcqz4fjFB1nj2TSNWYL9x5qs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261009223027099003)(10067099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NmE0by9sQTg4eVJUeWl0eE42NXdRMTFyUEZPeEJlaWhRNjFLUmRyczhlSVl0?=
 =?utf-8?B?VGpNOHBSZmtqYnJYM0YvaTkya21sQklBUDY0WlNFQklFL1JuN3BLblJQSGdD?=
 =?utf-8?B?N1JGR1F1YkNoT2hhT2RlcVZtNVluRjJXOVc4SGczK29ObFJ6MHdTUXVHby9r?=
 =?utf-8?B?ZnhHWE5XTE4xSGhIRmlYSW9QSXlVZUtQYWlmUUE3eXZRTzFpTG94WUNHZlhG?=
 =?utf-8?B?bnBhOEVYSzRqaFdVZVRYYmxlZXk0WXp3YmxUYkFzNi9kK2YrV2ViM1V0YUhO?=
 =?utf-8?B?bFBtbUxDamxmK0s2dWJlK01hR2pXa1VuRnl1M2Ruc21DUmgyUzdQM3hZcWlr?=
 =?utf-8?B?S1FOZlphS1ltSkNMR1pNRTRLWlE5anJabWlnMVVNYjFzVHVxci9WUlpyOGgw?=
 =?utf-8?B?ZU1jMHVwT05nd2wrU01sTEUwMmNtMWNMV0ZyQ0djdVBJM1BMUTMzRTFiMW1P?=
 =?utf-8?B?TEUyR1p3ajREVTNvbWNLSmRTRy8rUkY2ZVA2a1BlR0pScWJsQkhxdTBRZkNQ?=
 =?utf-8?B?VkJwQTdxTFlZMkRUOERqNFV1bDUrTGNhMzJ2cDZLRlYveStpVkVLTmxxajdR?=
 =?utf-8?B?QjdmTkNQZ2ptRjRUbUNGNmc1NkMwTW9nV1VUQ1J0OUM1Y3dqU1B3a0VPbS9l?=
 =?utf-8?B?dEhUTUlick15TVFWWDZMVHkvRTBSclZCa2l3ZUJIWnZjcmNta04wYkhpS2w5?=
 =?utf-8?B?STU1WHJyUWJPYlB1YnI1ekF6TUJNd1VXS2NWMG5aaEg2cVU3ZUorMzkxZnVu?=
 =?utf-8?B?N3VNSzZUKzJtckFvcXpqdEdscXZNN3kxcDV0c1pkd0ZRT1RvOUNjNWhWQklS?=
 =?utf-8?B?MUFlaFlleGRta09kazlMYlgxVSs0ZDhyZHNjTHZoUUYvNnBmVlV2NisyMVdP?=
 =?utf-8?B?aG5hSW4zaHVXcFluWGVCMEVlL0MrNi9yZ1FQZWEwVkkvQVNqUVRITXdGd0RQ?=
 =?utf-8?B?dUVTUHJPOUFibGxPT09zL0dQM2VjMGJkUVNvaHhqL1B5V3RTZDUvQnBxZXZM?=
 =?utf-8?B?R0hSbExPM1Z6RU9SNkZYdEE3M2dwbWFBVi91UnVtdTNscU1ndVEzY1BjUnli?=
 =?utf-8?B?bjZyWXRyVExURXZXTEg4U3F3ZjFVTmt4aEY1dE5kalNDRnM3c1g5YzZUbk1L?=
 =?utf-8?B?VmZTOXp6WC91QXRidWJKOGt5SUNtTWpVN1E2WStkWkhRbGpDbWNCYUIxVDZ5?=
 =?utf-8?B?aGxkem1wbXF5NUpBZVB3R0VIVEY2K3g1TCtKRDlpYVhNQmVxbjBxVXd0Q2FO?=
 =?utf-8?B?OWxVTkRJYXZ6K1J5TGQxRVdVSGdpajJlZHpXQ3lEUW5sVmlzeUdEY1ZTV2lY?=
 =?utf-8?B?dlhPcFZCUWNQTldINENyS1FiQ2FFSiswelFPbjdxczUraVNjZVFkT2ZSTXh1?=
 =?utf-8?B?QmpubkZ2VWxPQzBMSWdaRUZQNVorYlFpUkZqWUNYTit2cVVaREJYSUdqUWVD?=
 =?utf-8?B?NnBUbTA3emlCNWNSMHpTV3ZLMkY1L0IveXN0Q0hJeVZDR3d2RDZtbS9NczV6?=
 =?utf-8?B?YmpWZ1ZKWmUwVmhLbWZSNk51bWt3MmNhZWFIVjY2cGNBV0FZS2svdmo5OEdp?=
 =?utf-8?B?TStEc2sxT2hUT0pZZnh2QVJhT0t1NktjNUowZjZ6MXdWZExJOVcyWUFJaDBH?=
 =?utf-8?B?a2llYzlEazRxenJCZS8rVEh6NjNFYzZiK01IcTN2SjRIL3ZXRXBrM0I3SndI?=
 =?utf-8?B?UkhuTjZtMUlYN1VDejBGblFZQ2RrWlBCZlBtdFVZVnlzclJETzBLUlVPdUxr?=
 =?utf-8?B?bW5TTTRlY0hsWTh6VnhKYmpWOUQzVTIxTjFPT3BFVXQ1SVpQQ09vdUU2NDEy?=
 =?utf-8?B?Z0VhZ21wdi9HWDZzUHdLZjUyd0d0UmFNa0VyNldjd2NFemVwRlZwRUNtb2Vz?=
 =?utf-8?B?cTVzT01VMng3NzF3Wk1RNGlWSTNNSFM3dU5ta3ZLQnRqblYvQ2E3L2FxbFBu?=
 =?utf-8?B?dW9qQ3k1bDVCV2tnQUsvQ2ZtTDhQZ1lHRkxmQThFbmZTMFQzWTdNc3FaN2lF?=
 =?utf-8?B?MmlWWVhTYUlLMHptMS93TjMySDVXTWFTOU5ndGV4eUJZd2QxMHpVTGxWU0cz?=
 =?utf-8?B?S0dHSjlya01JNC90RnRXNXhhWDRIakhkTmY5RUJLRXNJais2Ry9HTi9KT2ZE?=
 =?utf-8?B?MDhDa2t3Yi9rZm4xYXZvLzFsT1diZ0NBcjVveTcrSG9PbEg2OHJHcVJPV09R?=
 =?utf-8?B?YUh4d0h1TDdZelltK1JVZGk4MWlZMEVNN1V6a3p0MUk5SENMVkkrMkZ4Y05O?=
 =?utf-8?B?RmkvTDNtbVJ5NExRZGR6S0dSak90MkY0YlpnencwNzhic3cxdnE4eHRBcEVz?=
 =?utf-8?B?L2U3VlJpM3RDZGcwMUNZdXFLOG5mRjUyRndvblo3dkovN0x3S3Jndz09?=
Content-Type: text/plain; charset="utf-8"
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
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 52b14601-b103-41b2-3479-08df60294559
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 12:44:08.2890
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8BcufbhKeJRg1pkq4pYfT1Jjq+kBe8nRLBs68LVmXj+1nPuGz/FbS9W4id6vx/WfGz5K0F8bGqJt8wVJF3K6+2QVvbdzbS4McQlysr6urgw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB16924

SGkgRGlvZ28sDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogRGlvZ28g
SXZvIDxkaW9nby5pdm8uc3hAcmVuZXNhcy5jb20+DQo+IFNlbnQ6IDIyIERlY2VtYmVyIDIwMjYg
MTI6NDENCj4gU3ViamVjdDogUmU6IFtQQVRDSCAzLzddIG1lZGlhOiBkdC1iaW5kaW5nczogcmVu
ZXNhcyxyemcybC1jcnU6IERvY3VtZW50IFJlbmVzYXMgUlovRzNMIENSVSBibG9jaw0KPiANCj4g
SGkgQmlqdSwgUHJhYmhha2FyLA0KPiANCj4gVGhhbmsgeW91IGZvciB0aGUgcmV2aWV3IQ0KPiAN
Cj4gT24gMTIvMjIvMjAyNiAxMjoxOCBQTSwgQmlqdSBEYXMgd3JvdGU6DQo+ID4gSGkgUHJhYmhh
a2FyLA0KPiA+DQo+ID4+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+ID4+IEZyb206IExh
ZCwgUHJhYmhha2FyIDxwcmFiaGFrYXIuY3NlbmdnQGdtYWlsLmNvbT4NCj4gPj4gU2VudDogMjIg
RGVjZW1iZXIgMjAyNiAxMjowNw0KPiA+PiBTdWJqZWN0OiBSZTogW1BBVENIIDMvN10gbWVkaWE6
IGR0LWJpbmRpbmdzOiByZW5lc2FzLHJ6ZzJsLWNydToNCj4gPj4gRG9jdW1lbnQgUmVuZXNhcyBS
Wi9HM0wgQ1JVIGJsb2NrDQo+ID4+DQo+ID4+IEhpIERpb2dvLA0KPiA+Pg0KPiA+PiBPbiBXZWQs
IERlYyAxNiwgMjAyNiBhdCAxMTo0M+KAr0FNIERpb2dvIEl2byA8ZGlvZ28uaXZvLnN4QHJlbmVz
YXMuY29tPiB3cm90ZToNCj4gPj4+DQo+ID4+PiBEb2N1bWVudCB0aGUgQ1JVIElQIGZvdW5kIGlu
IFJlbmVzYXMgUlovRzNMIFNvQy4NCj4gPj4+DQo+ID4+PiBUaGUgQ1JVIGJsb2NrIGZvdW5kIG9u
IHRoZSBSZW5lc2FzIFJaL0czTCBpcyBjb21wYXRpYmxlIHdpdGggdGhlIG9uZQ0KPiA+Pj4gZm91
bmQgb24gdGhlIFJaL0czRS4NCj4gPj4+DQo+ID4+PiBTaWduZWQtb2ZmLWJ5OiBEaW9nbyBJdm8g
PGRpb2dvLml2by5zeEByZW5lc2FzLmNvbT4NCj4gPj4+IC0tLQ0KPiA+Pj4gICBEb2N1bWVudGF0
aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbWVkaWEvcmVuZXNhcyxyemcybC1jcnUueWFtbCB8IDMN
Cj4gPj4+ICsrKw0KPiA+Pj4gICAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspDQo+ID4+
Pg0KPiA+Pj4gZGlmZiAtLWdpdA0KPiA+Pj4gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmlu
ZGluZ3MvbWVkaWEvcmVuZXNhcyxyemcybC1jcnUueWFtbA0KPiA+Pj4gYi9Eb2N1bWVudGF0aW9u
L2RldmljZXRyZWUvYmluZGluZ3MvbWVkaWEvcmVuZXNhcyxyemcybC1jcnUueWFtbA0KPiA+Pj4g
aW5kZXggNDdlMTg2OTBmYTU3Li44YWQ3MGNjZWIyNjEgMTAwNjQ0DQo+ID4+PiAtLS0gYS9Eb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbWVkaWEvcmVuZXNhcyxyemcybC1jcnUueWFt
bA0KPiA+Pj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL21lZGlhL3Jl
bmVzYXMscnpnMmwtY3J1LnlhbWwNCj4gPj4+IEBAIC0yNCw2ICsyNCw5IEBAIHByb3BlcnRpZXM6
DQo+ID4+PiAgICAgICAgICAgICAgICAgLSByZW5lc2FzLHI5YTA3ZzA0NC1jcnUgICAgICAgIyBS
Wi9HMntMLExDfQ0KPiA+Pj4gICAgICAgICAgICAgICAgIC0gcmVuZXNhcyxyOWEwN2cwNTQtY3J1
ICAgICAgICMgUlovVjJMDQo+ID4+PiAgICAgICAgICAgICAtIGNvbnN0OiByZW5lc2FzLHJ6ZzJs
LWNydQ0KPiA+Pj4gKyAgICAgIC0gaXRlbXM6DQo+ID4+PiArICAgICAgICAgIC0gY29uc3Q6IHJl
bmVzYXMscjlhMDhnMDQ2LWNydSAgICAjIFJaL0czTA0KPiA+Pj4gKyAgICAgICAgICAtIGNvbnN0
OiByZW5lc2FzLHI5YTA5ZzA0Ny1jcnUNCj4gPj4gT24gdGhlIEczTCB0aGVyZSBpcyBhbiBleHRy
YSBiaXQgQ1JVbV9JQ25EVFZQWzQyMFVWSVNdIHdoaWNoIGlzIG5vdA0KPiA+PiBwcmVzZW50IGlu
IEczRS4gVGhpcyBpcyBmaW5lIGFzIGxvbmcgYXMgdGhhdCBpcyBoYW5kbGVkIGFwcHJvcHJpYXRl
bHkuDQo+ID4NCj4gPiBEb2VzIGl0IG1lYW4sIGl0IG5lZWRzIGl0J3Mgb3duIGRldmljZSBkYXRh
IHRvIGhhbmRsZSB0aGlzIGRpZmZlcmVuY2U/DQo+ID4gSW4gdGhpcyBjYXNlIERvZXMgZmFsbGJh
Y2sgYXBwbGllcyBoZXJlPw0KPiANCj4gVGhlIENSVW1fSUNuRFRWUFs0MjBVVklTXSBiaXQgaXMg
YSBuZXcgZmVhdHVyZSBpbiB0aGUgUlovRzNMIHRoYXQgYWxsb3dzIHVzIHRvIGNvbnRyb2wgdGhl
IHN0cmlkZQ0KPiBvZiB0aGUgQ2JDciBwbGFuZSBpbiBzZXBhcmF0ZWQgWVVWNDIwIG1vZGUuIElm
IHRoZSBiaXQgaXMgbGVmdCBhdCBpdHMgcmVzZXQgdmFsdWUgb2YgMCB0aGUNCj4gYmVoYXZpb3Vy
IG9mIHRoZSBSWi9HM0wgaXMgZXhhY3RseSB0aGUgc2FtZSBhcyB0aGF0IG9mIHRoZSBSWi9HM0Us
IHdoaWNoIGlzIGEgc3RyaWRlIG9mDQo+IEFNbklTLklTeDIuDQo+IA0KPiBXaGF0IHRoaXMgYml0
IGFkZHMgaXMgdGhlIG9wdGlvbiBvZiBoYXZpbmcgYSBzdHJpZGUgb2YgQU1uSVMuSVN4MSBpZiB3
ZSBzZXQgaXQgdG8gMS4gVGhpcw0KPiBlZmZlY3RpdmVseSBtYWtlcyBSWi9HM0wgYSBzdXBlcnNl
dCBvZiBSWi9HM0UsIGFuZCBJIGJlbGlldmUgYSBmYWxsYmFjayBpcyBpbiBvcmRlciBoZXJlLiBJ
ZiBpbg0KPiB0aGUgZnV0dXJlIHdlIHdhbnQgdG8gYWRkIHN1cHBvcnQgZm9yIHRoaXMgbmV3IGZl
YXR1cmUgd2Ugc2ltcGx5IG1hdGNoIGFnYWluc3QgdGhlIHNwZWNpZmljDQo+ICJyZW5lc2FzLHI5
YTA4ZzA0Ni1jcnUiIGNvbXBhdGlibGUgYW5kIGFkZCB0aGUgc3VwcG9ydC4NCg0KSW4gZnV0dXJl
IHdoZW4geW91IGFkZCB5b3VyIG93biBkZXZpY2UgZGF0YSBpbiBkcml2ZXIgYWdhaW5zdCBSWi9H
M0wgY29tcGF0aWJsZSwNCg0KRG8geW91IHBsYW4gdG8gcmVtb3ZlIGZhbGxiYWNrIGZyb20gYmlu
ZGluZy9kdHMgT3IgUGxhbiB0byByZXRhaW4gdGhlIHNhbWU/DQoNCkNoZWVycywNCkJpanUNCg==

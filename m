Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797941909;
	b=v2O22KwPlqallcyqsXfZDJFggyNoTKu2d7pWMYjxNdBppxpGOFyBYHGSWYfDEH2HXiXo
	 +P1Jb1rqoC40HxMGsG23jg8+/beoCmMpz1pKyLrsHlPuNlYd4Ab+PkL24RcfStPriz5ch
	 /7bDaVwGcUxoWgHQUp2tY686rzLWVNsNYDGiVnbzZdwJnhzoZDB+9ku2HU5sYKGhZGU4r
	 iKbhJGPEiVABWeBcUbrzH9DH/emBig4QqwvgLTvXIXgwlj96YzARCSkH5KhcywIVBxQze
	 vpoKLg7rw3WCS5uHT8yhW34RUFFShlfmqdEBCF8HDKfNrkJgWnICNLxSMl4xWef6rAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941909;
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
	bh=lAfwWOyPZT/Xy6Kfrk7nD/E3ds3RA2VOrAN8l6ew6do=;
	b=zOMDD1ULhGK8ZCTWqxtX9F5Jqzhv1XD/7a6Z6XcxjGN9odlhHCPf3ajOnPI9eV9sIzeG
	 kWjBx2NCr3WcRROYn3MV/BKW7u+S8MGm1jhAqVPEEBOkBWybv9kNaLKbbJOrKvsABplMC
	 oWlvP9hMhNlPeT6XMi0dLL8k8jyUMZdfCNl84ATyJtd5aJFBdDwUWJoQ2vmLMe9zlcOat
	 s9e6KF8Ps1qSxKvHDZ7TTKHUYRnD/6A+2watnFPOTcmhslnMHKRIwBgN9tVjdo0ulgydv
	 udjcTQk1rqhPSaiySQHmaw9zBAi6oan0FK0yRP2EW6/4qRJSOJNOq2WVKxkESZAGRQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=JVcW3rkE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.63
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010063.outbound.protection.outlook.com [52.101.228.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EF8606A31A;
	Tue, 22 Dec 2026 12:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69EF8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=JVcW3rkE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FEjoFBcGZYadiMxdy4DONkqYrIZomVo2mPRsxSIeFTxna7MkSOYyy2AgEYw6dqb5gVhb/DmjBszOMwr/Q21FmsWdebli+FM/6Fx0n6JMqWYwsdvothV42+mtCDvbeZHxtcqSw0kmt/vYh2XNOTEPaRiGVv4dUjeKcWnEwLxCxDF92MbstrXOwPXNAkVTXQbv11s+fSYLhj5F5YYHWLSFxvaG17B8Pa7481lECQbGBaweo9b0dWADpxowr8UePpRmLxBO+tVfyW/HD+6N8WA4v7z5FdA/MvsRTUjF3Zmir8GUth8V+GLzG3poGX3pLVmGv/NmnXWr5HTOfwkSzMxeNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lAfwWOyPZT/Xy6Kfrk7nD/E3ds3RA2VOrAN8l6ew6do=;
 b=CzKLwYr+4TW0PY35lZyRRVElyHZyB9nR6MACtRHHQMi26P3lPYOUPEX2xA30duH9C8Ud3ivnSAq1v+HkGb277nqXDuviir3MUu/H0kQy/fZsGSw5i+FpYUtp36OTHKpgMKjJIWmqEutP/sjY5mWU8ropfpahMHNHpGiVCs93SNI9au/hYrnWXJUSQG5TAGXe3p2ljrWE7Za2u3nFbwiLVpo63ahpDJcuWFlZGTT+FLkRqt2BaucxOeJtnmxsl8rxwYrA7tO45Mhy72ZtguVdguNyLdT++pUlHQUSo8s6YnaenBNAYbMH6rTD9jwjRn7Rjmu70t5A8Tbyd2TW4DvPjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lAfwWOyPZT/Xy6Kfrk7nD/E3ds3RA2VOrAN8l6ew6do=;
 b=JVcW3rkEVckjuW3qU9Z/3AXnqK9vDyh9g7Sujila4s6/9ivgzrbM+NYOWbeSsIm9VYR0MrIqiPPwH9e2TgK5VetHHpmIhfWpbdZ3Y+pDc/ygN5PyM5AFNs0ddwMQudWXLCB/MuP7///QvIrY6Fbl/wYrUcxco6hZgtr+38zKsd8=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TY7PR01MB534583.jpnprd01.prod.outlook.com (2603:1096:403:409::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 12:18:24 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:18:24 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>, Diogo Ivo
	<diogo.ivo.sx@renesas.com>, geert renesas <geert+renesas@glider.be>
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
Thread-Index: AQHdkg0OngyN04U4dE+nnuUw2l92Vrdo+KVQ
Date: Tue, 22 Dec 2026 12:18:23 +0000
Message-ID:
 <TYYPR01MB66037BE79BE8E868EA3C33C28658A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
 <20261216-divo-ssgrlpcsrc-2954-cru-v1-3-c86c73762e16@renesas.com>
 <CA+V-a8vNEL1RoJ6FivRrxo2hgdciqET+mAQeeiB60KuLdbuY2w@mail.gmail.com>
In-Reply-To:
 <CA+V-a8vNEL1RoJ6FivRrxo2hgdciqET+mAQeeiB60KuLdbuY2w@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TY7PR01MB534583:EE_
x-ms-office365-filtering-correlation-id: 32fde5b0-930c-45d5-0428-08df6025acd8
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|22082099003|18002099003|38070700021|10067099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 Cw+eemSr6bF5FB0CBfO0OeoV9nQE3wc4x+Nkm5fPv1a9MR3EJEytBwT26l9jNv1/rg5j1CyhuNvzzNRVadQ/+GAKItQa7i06grgtjySJR7O55Flo8jlnmfeNbnxyeit0bj8XlsSV7L4ufB+KyDCa4cqPVR1kJ5Byj3LpDHADyxRo0uRYCS7jEoKUsKI/jb+9oa4ALbBRghFj6NLUpE4yVnbVk8MWM3oToLMaH2afZ2Q93Xc+0QByQGKBPZcyznX603sxNMF9g+d6UsLug+fzsRRBcz+qlFlgR913l9342Q0+OYAy668MB05WsN8CKnZPZ/CKKsLVRDrIAbiAnpaOcL7mMBM5luTWchIrwv6XcT4QExXidkhBEfSFeIchKuMkaNDyW6qIByj0mZN59dnlXGUpcsNATGiF7dos/mCsw6ROcktK0XRIsbJzoViwdJZaHzOqj/LGZxey/vxA3ldVCP0cDjowz7y7SZW4n10RBgjyGEfyyiOR4sQZKn8iAGPTesDMSBdzlLwkdEFQx/3+mk9QFRGQa75Ro7Zu46AaOwbueBnttf0ZvhilKBlYkqfzeGGLUEReykfiKsdi1b4SLrWtH2qe43kWBlR8ZduZ4HVh0Ms4+FgJLElRHmMq7S4c1rLRoujWxbtiy3yevKrlO4bMR24KvsruiYWS0wz9yOgvO+4WHNPLdJWdkdlLKsmoac8/VAVwjl5KvqXNP3YlpZ3IzH6TcQQhSG+BAJcwMKk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?M2VvaU9FSlVaM3lKWUR4UlVleUQ2Mm1RT3BlWnczaTF0RUczN2VMZW4wSlNY?=
 =?utf-8?B?VGtPeFdQSjNHR2xZdjNqVmpJS2lvQW1ZRXR3RUJsNXpaRy8zMFFhWkZFb0g4?=
 =?utf-8?B?RmE1NE9ESnFhcTAvU29Ta3VUOEh0NlRVSXZsSitpNWtMQVlrdFNBdEtSd3Uz?=
 =?utf-8?B?ZmIzNjExOCtUMGNINlpNN1BDdGFWOXNjM2xmbkd6M0hxVE0wWTJtbVdVaEZr?=
 =?utf-8?B?VGdta1FabDVCdjBVUGpwRlBNbE5rSnBpSUdMd21ML1B6UzB2NFo2b3hrZUZO?=
 =?utf-8?B?a0d5MmttalR4WHFRN3ZPMjZucDNDYlhOaGo0cFJRSEdwNW85RXMxWHZNYUpu?=
 =?utf-8?B?TW45TWpyTm1GWnAxRGJEdnRTYTAxQjFBbmZIQjR1Vk56Rkxoc0J3Z0tVRkt1?=
 =?utf-8?B?WEM0RnpTQ1I1KzJjZFZsTGhwcEMxVHVyUGRRRkU0ZUFteG1hZXUyZ2s5T2lm?=
 =?utf-8?B?ZWozNWd3YnVFU2hXMUJzYjVIRFp1RDNBWG4zRjB6b2N6ZGdCZW54TjUvTHBL?=
 =?utf-8?B?Z2JSMFNvREN5bWZjOFBkMmpoMjJjdjJrbmpJanhxMHVSSkUzT0pYVHVCMzRO?=
 =?utf-8?B?Rmw2aEtYOHEwZ2Fvd0xGU1RtaG9sVCs2Q1ZNT1JERXdQVGQ1UG1Fc1Rpakp4?=
 =?utf-8?B?SUhIR0lHQWtGbStueS9OT3N4MHJuRzNCaVROZzFoMTJQWlR4Y1FkNmpqQkJF?=
 =?utf-8?B?WFkrcVRUOUlDV0p1TG90Z1ZmWlcvUG4xd2REWVZuOGNpbUkwWjl6NmVnaTh1?=
 =?utf-8?B?T3JkU2hoSlNWK1hYaWZJZlpqMmxHbEtLNzJqOUVQWHg3ejJyQm5YL2lDNWgw?=
 =?utf-8?B?WDdPdk5MMFkzekd6VWFYeDhmWnpzZE9Sd2IvcERsOC95OE5vekpmTE91Rk5U?=
 =?utf-8?B?RE9kL25ZenEzazhZNlcxNVVwcVB3ZjhDSm9VaEEzaUdVaTJOc2F6dlE2NDF4?=
 =?utf-8?B?ZThWbHgvaE9nWG82b3MvcWRsN21LR3BieXJxRWE1NlBDcGpqb2liYWV0Q2dP?=
 =?utf-8?B?QUZSdFFEbUVsaGxmcjNGYjM4c0pWYWIrTWNzanh3S2Q2cG1lZ243YlNQZGdT?=
 =?utf-8?B?aE5zZWEwSDI1REJqZU1LdGU0QSttTVZ0OEpabVpYUVUwRld4TFhaVXN2Szdi?=
 =?utf-8?B?dEMvRXBja2duMnB3VEFLVHlZc1EvMXlBMmpFWnNNZ3BxbUt0VmZXam01eXl3?=
 =?utf-8?B?aU0vRHdPRkJmeUJqMHRnaGNFNVFvZjV5UVFVazFoaW54QzVROGYvVHlJeXpH?=
 =?utf-8?B?ZEgrTm9uUkVsa01ZcHdsUk1GczFBbGVPa0dPdHQ1Ymk1SzJCdzdJWGhWdXFY?=
 =?utf-8?B?K29ObC9WWDYwRERCQ0c2U0pqSkVaWEtyazliWnUxa0p3bWZpZnZpd1hpRk9Y?=
 =?utf-8?B?WDQyQjlYWlZUR3phUDZpaktNcSs1ZmhnTmw5QzJoRFpBa09ldUcrcGM5QnVC?=
 =?utf-8?B?azVjanhFRzZ2UlNGN01pY3BTQ1JPYWFzUDFVbXVyZ0ppRVhFWWU0cXhUQnBt?=
 =?utf-8?B?eGZabnJ5dmFlYjJIVnRXbVJkQ21iRWt3QzBMSUcyTEdWNWZlN3kwTTR6c2Fp?=
 =?utf-8?B?SkxXZVlyQ2hueCtxYndaNGxwOXA2NXhuZDgzMEJyMlVYNStvTEthVHpCZlE3?=
 =?utf-8?B?YlNsb3I0aWI4ak8xMWNGdTd3K0xQZTNJeDZQRDB5eDBLOGtYb0IvbXpIMC82?=
 =?utf-8?B?TU9BSXE5emtxRk92ZkpDMVpqMTdDL0V3SmY1UFJLQWFLbUhZTWZKeWlnSUVR?=
 =?utf-8?B?S0NselJocUEvVHFCUW9CME4vVU9Edll4Z09RMGJyT2ZZLzg4dW5oTTIwUmtm?=
 =?utf-8?B?QXZqRFIrYzkrWTVHUXZ3VkFKRzBCZ1lET1lFMkVreVJZMTR1U1JWRkhCK3U2?=
 =?utf-8?B?ZytkSzk1NVpWL0pEbGxabnRoZkVPamlsWXJjeHB2SHNDODUzOUg3aWM4MTlq?=
 =?utf-8?B?UnVYZ1NUaDZWdXBZcjFyUklndlEwc2FybTVNbDIxamZGT3JTSVhCSEd6VDdr?=
 =?utf-8?B?a3BkaW1oOG54SGI5TE82aGY2Z0liTXFBUmQ1SWN2SDN2SmQ2NkNXb1ZIVzZW?=
 =?utf-8?B?VE05enJaMHBlV0J0cjM2QTV3NVhWTkdyTHNpdHNJNFVEeU1HeWl3YmNaWnVI?=
 =?utf-8?B?YURTRi9EcGNwK2xvbVMySmZZZzIrbnUwcnJxNU9oOHBEbGZlSWZlMUZFZTBn?=
 =?utf-8?B?QWdjSWFiUzZ1YWRNcE52ZjR6Y1FKK2s3S1QxSEkvU29yVHI5dmRPVGZQcGY3?=
 =?utf-8?B?T2x4Q0poREgxSXBqVDZXWUROWjEzL1ZOUkZyV3FrTmxVRzQvSktSV2NNMkFS?=
 =?utf-8?B?SWRSRGhPeE8vTEhiVTk5dTF3akJyakVzdTlqd0dxelpCbGlsRzFRQT09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 32fde5b0-930c-45d5-0428-08df6025acd8
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 12:18:23.9532
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sPR67gojZltjQmJlNR/cLv+BzqXJJMwwG/K5ziS+8f3Nno7QEQe4j1EX9BHQcQfqRhqpQS43rOyeS44nkVEK4Xvj6EezH6NS1Ccr7uV9qug=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB534583

SGkgUHJhYmhha2FyLA0KDQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IExh
ZCwgUHJhYmhha2FyIDxwcmFiaGFrYXIuY3NlbmdnQGdtYWlsLmNvbT4NCj4gU2VudDogMjIgRGVj
ZW1iZXIgMjAyNiAxMjowNw0KPiBTdWJqZWN0OiBSZTogW1BBVENIIDMvN10gbWVkaWE6IGR0LWJp
bmRpbmdzOiByZW5lc2FzLHJ6ZzJsLWNydTogRG9jdW1lbnQgUmVuZXNhcyBSWi9HM0wgQ1JVIGJs
b2NrDQo+IA0KPiBIaSBEaW9nbywNCj4gDQo+IE9uIFdlZCwgRGVjIDE2LCAyMDI2IGF0IDExOjQz
4oCvQU0gRGlvZ28gSXZvIDxkaW9nby5pdm8uc3hAcmVuZXNhcy5jb20+IHdyb3RlOg0KPiA+DQo+
ID4gRG9jdW1lbnQgdGhlIENSVSBJUCBmb3VuZCBpbiBSZW5lc2FzIFJaL0czTCBTb0MuDQo+ID4N
Cj4gPiBUaGUgQ1JVIGJsb2NrIGZvdW5kIG9uIHRoZSBSZW5lc2FzIFJaL0czTCBpcyBjb21wYXRp
YmxlIHdpdGggdGhlIG9uZQ0KPiA+IGZvdW5kIG9uIHRoZSBSWi9HM0UuDQo+ID4NCj4gPiBTaWdu
ZWQtb2ZmLWJ5OiBEaW9nbyBJdm8gPGRpb2dvLml2by5zeEByZW5lc2FzLmNvbT4NCj4gPiAtLS0N
Cj4gPiAgRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL21lZGlhL3JlbmVzYXMscnpn
MmwtY3J1LnlhbWwgfCAzDQo+ID4gKysrDQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlv
bnMoKykNCj4gPg0KPiA+IGRpZmYgLS1naXQNCj4gPiBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJl
ZS9iaW5kaW5ncy9tZWRpYS9yZW5lc2FzLHJ6ZzJsLWNydS55YW1sDQo+ID4gYi9Eb2N1bWVudGF0
aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbWVkaWEvcmVuZXNhcyxyemcybC1jcnUueWFtbA0KPiA+
IGluZGV4IDQ3ZTE4NjkwZmE1Ny4uOGFkNzBjY2ViMjYxIDEwMDY0NA0KPiA+IC0tLSBhL0RvY3Vt
ZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9tZWRpYS9yZW5lc2FzLHJ6ZzJsLWNydS55YW1s
DQo+ID4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL21lZGlhL3JlbmVz
YXMscnpnMmwtY3J1LnlhbWwNCj4gPiBAQCAtMjQsNiArMjQsOSBAQCBwcm9wZXJ0aWVzOg0KPiA+
ICAgICAgICAgICAgICAgIC0gcmVuZXNhcyxyOWEwN2cwNDQtY3J1ICAgICAgICMgUlovRzJ7TCxM
Q30NCj4gPiAgICAgICAgICAgICAgICAtIHJlbmVzYXMscjlhMDdnMDU0LWNydSAgICAgICAjIFJa
L1YyTA0KPiA+ICAgICAgICAgICAgLSBjb25zdDogcmVuZXNhcyxyemcybC1jcnUNCj4gPiArICAg
ICAgLSBpdGVtczoNCj4gPiArICAgICAgICAgIC0gY29uc3Q6IHJlbmVzYXMscjlhMDhnMDQ2LWNy
dSAgICAjIFJaL0czTA0KPiA+ICsgICAgICAgICAgLSBjb25zdDogcmVuZXNhcyxyOWEwOWcwNDct
Y3J1DQo+IE9uIHRoZSBHM0wgdGhlcmUgaXMgYW4gZXh0cmEgYml0IENSVW1fSUNuRFRWUFs0MjBV
VklTXSB3aGljaCBpcyBub3QgcHJlc2VudCBpbiBHM0UuIFRoaXMgaXMgZmluZQ0KPiBhcyBsb25n
IGFzIHRoYXQgaXMgaGFuZGxlZCBhcHByb3ByaWF0ZWx5Lg0KDQpEb2VzIGl0IG1lYW4sIGl0IG5l
ZWRzIGl0J3Mgb3duIGRldmljZSBkYXRhIHRvIGhhbmRsZSB0aGlzIGRpZmZlcmVuY2U/IEluIHRo
aXMgY2FzZQ0KRG9lcyBmYWxsYmFjayBhcHBsaWVzIGhlcmU/DQoNCkNoZWVycywNCkJpanUNCg==

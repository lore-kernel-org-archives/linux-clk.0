Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944222;
	b=jkGWYFZlieu0BwTfk6VqPrPankOztZ9DSsSjw4CeBGjKHt4sl5mfVeRTi16n6xlfrq8K
	 1iU3xTionGXaELTU504TvnPO8UQiS2GIg4eiuZL7ge5gUSruSlRYpodv48nXxaZxNKRh8
	 Qndf9b2/3v2x8QAPzPwD8Eu6TSJp7DMlOqH5k+HWQYW3pZJAiZ4bohFd0Qm8/KxmsKcFA
	 Ajstz3szgeTwcuaOuMb3kaA//r5CmC6ihUsUgI+gluKS0d7kUhzI5V18Jpx3FJ4W2RgL1
	 pMNjjuMmN+ERI2p3vWq/LBZLqnSflJrZ5YcSAmAFt4LRudwi4XEi4hmh6Bfj25KwYlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944222;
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
	bh=uiZKLNkyzVokk/D8GJG1zhVj+JpGaOxapwCjVzwCV8I=;
	b=jdNO5fvwRzGyW9pmVbnjHmeaDBie91RImhvSw5d8yq7vLYOx8Tfv5S7haIeJI7Wkbryf
	 77XI5vob22dp4auGG+oeQD0X3sJGfko6mF/ZgG3B522ieU3wEH1rnpaBoTuPaYWSv/AJk
	 U1D4JR9ifkV2UyHE93yeXXGD9RYkZDjqvOg7EHhIc3ONUoqMbMsLbGAgZO3SkU70rZAYJ
	 b3vIVFIIg8IWUgmVMblGTHw1u29QpGYopb9emKgHffM85c/rwgWm19FTcTJvoe4IVhoFZ
	 Bv77ep1cS63u1TOwbE0KaMZ+dTzViGESzkLDCql15wodroikpUfZniwtwTVeiBdd46A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CaZpZaFM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.53
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010053.outbound.protection.outlook.com [52.101.228.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CAB606A31A;
	Tue, 22 Dec 2026 12:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4CAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=CaZpZaFM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wSbwkZaZlJKCx4wG5t+f2eG0Y45X8IvBOn0RdQLPIjVprkun0wO7FjupHLh5AUwnOoGPDsknaXjyEZEJ0SymLrgDLCo2VQtzrQ81Drli49x+6/6omy4rjghaehqcLCrR0HOqNSBZATTedFcK6IdE8EOkO/KcuGCnNkW5pd9sf2BawKGu6kSZupI5RepP2nOyZIadoSN81zoawgNRHDiLPCkhZAr64I/EH/Hyr/jeMczM8aY2/rgvvOaDtrgJUppiTOwCLPFGdT8ubWtsVtfBUJH0J9dw0z3RcgDsX8V8NCyTDj3kF67F86PKjR9eJHIz4qW72DfaIdbz6OHEuB7AVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uiZKLNkyzVokk/D8GJG1zhVj+JpGaOxapwCjVzwCV8I=;
 b=rDg1XyEACz1vGKPl0PmdN85KHrzXvvXBdyeEi34Karl/eQBmdJVEsXNux3WR1QPVig07iNkcHy9+P/0wzShhhNVFY8NSsEZtZDXwM9vbAnpswMQI+Q944jj0YbUeWfLQv9ESi1Dgv5m4cSaARe2W9R96CSP9vknv9FAL9aK9Td3x++HECDiM1SVG9BbseBLNp0w1m/BPSI73vSIcKJI1mkkBCrVtmnfZhPsRUN4JWtSF86Iv6T0LthmDqNCPe29GUk96BYkA7IdR+Gk9UgImicvD/Rctpt4GUTijx855q8aNcZMVBap3zcNb8N9PVXORk5UZbGb4f5GO8QQJPHA5xA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uiZKLNkyzVokk/D8GJG1zhVj+JpGaOxapwCjVzwCV8I=;
 b=CaZpZaFMKrY+ZVe7+IvWViyEAq8RZL32akuxfOKOQEvT3Fg2qRk9qXiGQLBoDuCM15P+Lr+TtXNVi7Y32Q07iHRFmDh8dExCyHhD8cSJFXIHQAMo6FrkgZZg69HOGpGP+r50qqlrcOyFEI0oDi7VacGErywkxX9sLc9mpaGoHFg=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYYPR01MB12861.jpnprd01.prod.outlook.com (2603:1096:405:15a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:56:59 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:56:59 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Diogo Ivo <diogo.ivo.sx@renesas.com>, "Lad, Prabhakar"
	<prabhakar.csengg@gmail.com>, geert renesas <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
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
Thread-Index: AQHdkg0OngyN04U4dE+nnuUw2l92Vrdo+KVQgAAGw4CAAABPIIAAAoMAgAAAcOA=
Date: Tue, 22 Dec 2026 12:56:59 +0000
Message-ID:
 <TYYPR01MB6603E3F646F7B2B0B1396D588658A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
 <20261216-divo-ssgrlpcsrc-2954-cru-v1-3-c86c73762e16@renesas.com>
 <CA+V-a8vNEL1RoJ6FivRrxo2hgdciqET+mAQeeiB60KuLdbuY2w@mail.gmail.com>
 <TYYPR01MB66037BE79BE8E868EA3C33C28658A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <30671057-13d6-4891-8377-a3ee8b4e6d9e@renesas.com>
 <TYYPR01MB6603F23F29F08899978E96788658A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <66db19ea-429b-42c8-b52e-314349c27787@renesas.com>
In-Reply-To: <66db19ea-429b-42c8-b52e-314349c27787@renesas.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYYPR01MB12861:EE_
x-ms-office365-filtering-correlation-id: de3e7bb3-ae2e-4f0b-4046-08df602b10d6
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|7416014|366016|1800799024|261021121427099003|261009223027099003|10067099003|261028144727099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|11063799006|56012099006|4143699003|38070700021|22082099003|18002099003;
x-microsoft-antispam-message-info:
 VgdL/YRWtYmmB6mICfkVRzdYRY44WFt0ynsAVviAVQfBHSsfxbn1spnwi1KXjrtUT0Bys6KJ9qUw7HSLvXCb71DKhBww/Tlb+Hhkt99mLFt0LZPhkoGkfMqAScZohGWWoZYfouvuykL/aAMjv6aUzp1Geiob8qvLB9TbPPv4yoWPSh7pDL09H2zfqBU1VLXtW3lMpJBh3ln2Eu7sKhHDvRDikxdytaoyqx1nZyHj3WAvCsFuXeZbgydVHAydNNdGbfC/1PItOBsOS6uUTI0h+j44DeWXK2PybrDgks9smUxyVpwkX31mz/Ixq2UCxt8UXL2UHBh/zRVhV2rlPp/xzc17m5EY/qJeS18foy98vC9YhR72vAk0eEQStts8F1Ld98r710zzXtSIdHXO4FJ5D/GCdC8jPcqfdeUl82bG6gugwacUgrtDINu9mWJeRZuems4r3JBQ4vznet0VgSgVwjXrdElZJwiUi7mG4Wu8/f6keAYXSCRLFJ8WZ7BC7i3HsLX/qDUS16pbTvMEH7TEx5jIXsrU7mp/lhoj6KkoshcwVVE51gepoCd51/Hagl9mzsT5PSDsxC7Hkrgql7sRKIjHSOObb0e7RAr1HzEIQYNw66bWKuV6+9x06gLo8Ptpph3ML7NvUMOmgq3cegWdbwlbhchJg4V83989Z3IAJvM7mb2uK25/0RkBMIV8MH/4dNKPqXh2sSkmeP3rWJVWq/zpzyy48VqBYOaBqCdcVUI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(261021121427099003)(261009223027099003)(10067099003)(261028144727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(11063799006)(56012099006)(4143699003)(38070700021)(22082099003)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WVpCSm0wR2gzYXhSV0ErYy9RcjNGZG9tc2RPRlc1VFBoem5FbjY2WGRWL21T?=
 =?utf-8?B?eVgvS3FoenFqSXE2Um9KK0tNaVZSMGdXWkxHbTRGdUlTV3F3b0d5STVrK0w0?=
 =?utf-8?B?MjF0NGk1aU11WGtFeTFEdWpHaHpvZUJwOXZpaWRtbDBEUUVqZm5JNnVuN2RC?=
 =?utf-8?B?RWU1WU0zZXhzS2N3SWhPQUtJaUtJMEpQOFJVdGt5aGpMOEw0bzU2UzZURk4z?=
 =?utf-8?B?KzdQaGJhRG9KelBMakxuVDZlcC9ieGprSG1tZlhnMWwwTHUvV0prMzU5QS9V?=
 =?utf-8?B?WW8rWDlzZFRzeFNYdmM3QURQby9teDMrVTVQYjdRZU5WMjUxOTNncXJRYTZZ?=
 =?utf-8?B?YmtLaTQ2UlFmZVI3S3FxUk91LzE4VThBczB3NWZJaGdVMEdsRTJsVFdqUk1Y?=
 =?utf-8?B?VEp0NFNSQ3hsaTE0OEJ6VFlGNk1KQWRLdU9pcDRMaUhESml2K2FLSUF0Qyt2?=
 =?utf-8?B?Z1lCMkpSTDZUM0JSSms5UU5RdkFOMkhucGJBOXFObmQrUnljRHlZN2JBKy9Q?=
 =?utf-8?B?TnVnV3k4SjNwZGU3cHc4RVhGQ3ZIMDBNeWJSVXBLcTNFT1M5VG5hTEJteXNJ?=
 =?utf-8?B?M2VsSnZzeDVOYUk4OXZXQVB4RVZxcWZZQnhiZFZyWmdvTVk5YTh1cktGRHFP?=
 =?utf-8?B?QUYwL2g1UnZwRGRKYk1naENFSjVmM0ErZUZGUGxUR2NEalFWWmhRRER3dGQy?=
 =?utf-8?B?VmQ3cFZqYzY5cXpWZnZWeHVHU2U3N0tXbUp5cFZLVDdIT1I4YUd6WW1ZL1Qw?=
 =?utf-8?B?ajVEeVRhUGxJbm5LOGdJZkFqLy9DSkh1c1RXbk9Zdm41K1p4b1lvMDNGL3Rz?=
 =?utf-8?B?Ym5kcndHa1hiZmFqQkovTTExdEpLMXhSMjE0STR6bkVIeVZKTnZOY2VpS1NI?=
 =?utf-8?B?cnY3OHBxb3pmMGVVRExwdzNocHd2eEd4bjFFUi9YbGhjcTFPRWlDeWgvUm41?=
 =?utf-8?B?cmlnREpOUkpVcS9uMDYxdEVRc3JRZGpqbUYvMitTOCt3UzMzYUJJTW9UVGcw?=
 =?utf-8?B?UXRDeENUUE9yd2ZBU1ErUXVoZjBsUnkvRElkUzF3eVhMWlBvdk5PS2s3TXdt?=
 =?utf-8?B?aFU0b3I4bDdJaXlSU1h3SFdBRGxIUlJWVjNST2Z2SDN3eUNKdUdpdmVaY2Np?=
 =?utf-8?B?QVFIVFpHOWFrUGtTQ3JObGlHdWh2WUFZcHVnaC80VGhEdytRamVvZVBBT05D?=
 =?utf-8?B?ZkZFRmJDT3Q4bEhNYTZMd1lUcE1SS3hqQzNsdk5MZTZidHRyZTZRaXVKYmxG?=
 =?utf-8?B?bjVrd0JsQTlhU1RhbXNadlprQWlEYm9VVmhiaTV1TkFXRHkraE51WktmUTFL?=
 =?utf-8?B?ZlN6eFl5RnpGS1NuMkRTcFhNL3AwbEIxQ3dpcnU3VFhqT291aHF5My96STYv?=
 =?utf-8?B?T2IybE43cldUMEpaVU1TY0R6UUowemYrVzREU0drSjBXcmVjOEs1SWg2cFUw?=
 =?utf-8?B?d2thQUlSdUR4L0sxNWUycCtTWjVKekZlU3JkQWYyWUJUUlpaWUUzMU5PNVFx?=
 =?utf-8?B?cHpUYnExc2s5cUFoMlliK24zL3pSSk9OMGxOOE14aEdkdy9BVFpXQW15cFpI?=
 =?utf-8?B?WFR1dE8zRG1zQmNiOXo0ckZmV2xUT0NQTWJOeDNtMDdjZTJhUzhSMDFtdk4y?=
 =?utf-8?B?MDV3d1FWeGJSbGVGaC9EM0R4QitHMzllQkpkRHZhTDJaanFwNEQ0ZmFzS29X?=
 =?utf-8?B?ekN2WWt0MEJxUjNFMllYVDJPSWd4Y2dvc1hVSlFmR2NkS2pjajQzUzgrMUJI?=
 =?utf-8?B?WDFRRWJEY0JuRkJ2cUxLQkdhMFpqTVJwNTlidG5GKzVHNHZyckI4cFhXdllX?=
 =?utf-8?B?dFFqZXRneE15SHQvR0ZyQVBUK1R5VmJoaUlQTmdhYUtTeVdkeXVqS2szS3pZ?=
 =?utf-8?B?cWlhMHNXY0ZyNFRHdHlKMUFaQ2Z1aWRWcEtVSUFCaVdadElsMWhPR1RsbHlh?=
 =?utf-8?B?MEJYd2J0eHk0OW9iWjlFMDlKaXFGMDArWjkzQiszaGgvRXRlMURuSmg3eElo?=
 =?utf-8?B?akZaOXlCYWhMang1QXdiVWtwRis0QnUxZEpaSzJJV1orVVJYMlgvZlNsMFpW?=
 =?utf-8?B?aGpVRVEzK05WUUdQL3lRYkljK1VBUUVWT05QcmRISThkNGtJU1BnUzg1THk2?=
 =?utf-8?B?ZzEwM3JDaGhOc1hwbzZDZk5uS05iMjZhcmIvUXMyVnZwRENyekMrYTgvQnBN?=
 =?utf-8?B?Z2Z2OXIrNkMrcGRnOXQwNzk4ZGZUdTNPUTVVeXR4WUd6MTRkeDZDMjhKbVBS?=
 =?utf-8?B?L213YWQ5VWFoSC9GRnB6SnJvMEdXNjFNNzRqWHloNW42TU81bi85U2piSVJ4?=
 =?utf-8?B?L1V1WUh4c3BvcThxNFhqM1dTVWhKZE15ZVdqZzZITGJObHlFVUZvdz09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: de3e7bb3-ae2e-4f0b-4046-08df602b10d6
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 12:56:59.1150
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UCV5MiF5gejogdRxlai5GHdeAbWJAddoL3UYA3oT8upgNu9x0URKOxyzG/lveBPxEncOMwejdccDWuXEjyv7VjCgwm1JTaePzO5U4rTW7rY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB12861

SGkgRGlvZ28sDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogRGlvZ28g
SXZvIDxkaW9nby5pdm8uc3hAcmVuZXNhcy5jb20+DQo+IFNlbnQ6IDIyIERlY2VtYmVyIDIwMjYg
MTI6NTINCj4gU3ViamVjdDogUmU6IFtQQVRDSCAzLzddIG1lZGlhOiBkdC1iaW5kaW5nczogcmVu
ZXNhcyxyemcybC1jcnU6IERvY3VtZW50IFJlbmVzYXMgUlovRzNMIENSVSBibG9jaw0KPiANCj4g
SGkgQmlqdSwNCj4gDQo+IE9uIDEyLzIyLzIwMjYgMTI6NDQgUE0sIEJpanUgRGFzIHdyb3RlOg0K
PiA+IEhpIERpb2dvLA0KPiA+DQo+ID4+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+ID4+
IEZyb206IERpb2dvIEl2byA8ZGlvZ28uaXZvLnN4QHJlbmVzYXMuY29tPg0KPiA+PiBTZW50OiAy
MiBEZWNlbWJlciAyMDI2IDEyOjQxDQo+ID4+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggMy83XSBtZWRp
YTogZHQtYmluZGluZ3M6IHJlbmVzYXMscnpnMmwtY3J1Og0KPiA+PiBEb2N1bWVudCBSZW5lc2Fz
IFJaL0czTCBDUlUgYmxvY2sNCj4gPj4NCj4gPj4gSGkgQmlqdSwgUHJhYmhha2FyLA0KPiA+Pg0K
PiA+PiBUaGFuayB5b3UgZm9yIHRoZSByZXZpZXchDQo+ID4+DQo+ID4+IE9uIDEyLzIyLzIwMjYg
MTI6MTggUE0sIEJpanUgRGFzIHdyb3RlOg0KPiA+Pj4gSGkgUHJhYmhha2FyLA0KPiA+Pj4NCj4g
Pj4+PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiA+Pj4+IEZyb206IExhZCwgUHJhYmhh
a2FyIDxwcmFiaGFrYXIuY3NlbmdnQGdtYWlsLmNvbT4NCj4gPj4+PiBTZW50OiAyMiBEZWNlbWJl
ciAyMDI2IDEyOjA3DQo+ID4+Pj4gU3ViamVjdDogUmU6IFtQQVRDSCAzLzddIG1lZGlhOiBkdC1i
aW5kaW5nczogcmVuZXNhcyxyemcybC1jcnU6DQo+ID4+Pj4gRG9jdW1lbnQgUmVuZXNhcyBSWi9H
M0wgQ1JVIGJsb2NrDQo+ID4+Pj4NCj4gPj4+PiBIaSBEaW9nbywNCj4gPj4+Pg0KPiA+Pj4+IE9u
IFdlZCwgRGVjIDE2LCAyMDI2IGF0IDExOjQz4oCvQU0gRGlvZ28gSXZvIDxkaW9nby5pdm8uc3hA
cmVuZXNhcy5jb20+IHdyb3RlOg0KPiA+Pj4+Pg0KPiA+Pj4+PiBEb2N1bWVudCB0aGUgQ1JVIElQ
IGZvdW5kIGluIFJlbmVzYXMgUlovRzNMIFNvQy4NCj4gPj4+Pj4NCj4gPj4+Pj4gVGhlIENSVSBi
bG9jayBmb3VuZCBvbiB0aGUgUmVuZXNhcyBSWi9HM0wgaXMgY29tcGF0aWJsZSB3aXRoIHRoZQ0K
PiA+Pj4+PiBvbmUgZm91bmQgb24gdGhlIFJaL0czRS4NCj4gPj4+Pj4NCj4gPj4+Pj4gU2lnbmVk
LW9mZi1ieTogRGlvZ28gSXZvIDxkaW9nby5pdm8uc3hAcmVuZXNhcy5jb20+DQo+ID4+Pj4+IC0t
LQ0KPiA+Pj4+PiAgICBEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvbWVkaWEvcmVu
ZXNhcyxyemcybC1jcnUueWFtbA0KPiA+Pj4+PiB8IDMNCj4gPj4+Pj4gKysrDQo+ID4+Pj4+ICAg
IDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykNCj4gPj4+Pj4NCj4gPj4+Pj4gZGlmZiAt
LWdpdA0KPiA+Pj4+PiBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9tZWRpYS9y
ZW5lc2FzLHJ6ZzJsLWNydS55YW1sDQo+ID4+Pj4+IGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL21lZGlhL3JlbmVzYXMscnpnMmwtY3J1LnlhbWwNCj4gPj4+Pj4gaW5kZXggNDdl
MTg2OTBmYTU3Li44YWQ3MGNjZWIyNjEgMTAwNjQ0DQo+ID4+Pj4+IC0tLQ0KPiA+Pj4+PiBhL0Rv
Y3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9tZWRpYS9yZW5lc2FzLHJ6ZzJsLWNydS55
YW1sDQo+ID4+Pj4+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9tZWRp
YS9yZW5lc2FzLHJ6ZzJsLWNydS55YQ0KPiA+Pj4+PiArKysgbWwNCj4gPj4+Pj4gQEAgLTI0LDYg
KzI0LDkgQEAgcHJvcGVydGllczoNCj4gPj4+Pj4gICAgICAgICAgICAgICAgICAtIHJlbmVzYXMs
cjlhMDdnMDQ0LWNydSAgICAgICAjIFJaL0cye0wsTEN9DQo+ID4+Pj4+ICAgICAgICAgICAgICAg
ICAgLSByZW5lc2FzLHI5YTA3ZzA1NC1jcnUgICAgICAgIyBSWi9WMkwNCj4gPj4+Pj4gICAgICAg
ICAgICAgIC0gY29uc3Q6IHJlbmVzYXMscnpnMmwtY3J1DQo+ID4+Pj4+ICsgICAgICAtIGl0ZW1z
Og0KPiA+Pj4+PiArICAgICAgICAgIC0gY29uc3Q6IHJlbmVzYXMscjlhMDhnMDQ2LWNydSAgICAj
IFJaL0czTA0KPiA+Pj4+PiArICAgICAgICAgIC0gY29uc3Q6IHJlbmVzYXMscjlhMDlnMDQ3LWNy
dQ0KPiA+Pj4+IE9uIHRoZSBHM0wgdGhlcmUgaXMgYW4gZXh0cmEgYml0IENSVW1fSUNuRFRWUFs0
MjBVVklTXSB3aGljaCBpcyBub3QNCj4gPj4+PiBwcmVzZW50IGluIEczRS4gVGhpcyBpcyBmaW5l
IGFzIGxvbmcgYXMgdGhhdCBpcyBoYW5kbGVkIGFwcHJvcHJpYXRlbHkuDQo+ID4+Pg0KPiA+Pj4g
RG9lcyBpdCBtZWFuLCBpdCBuZWVkcyBpdCdzIG93biBkZXZpY2UgZGF0YSB0byBoYW5kbGUgdGhp
cyBkaWZmZXJlbmNlPw0KPiA+Pj4gSW4gdGhpcyBjYXNlIERvZXMgZmFsbGJhY2sgYXBwbGllcyBo
ZXJlPw0KPiA+Pg0KPiA+PiBUaGUgQ1JVbV9JQ25EVFZQWzQyMFVWSVNdIGJpdCBpcyBhIG5ldyBm
ZWF0dXJlIGluIHRoZSBSWi9HM0wgdGhhdA0KPiA+PiBhbGxvd3MgdXMgdG8gY29udHJvbCB0aGUg
c3RyaWRlIG9mIHRoZSBDYkNyIHBsYW5lIGluIHNlcGFyYXRlZCBZVVY0MjANCj4gPj4gbW9kZS4g
SWYgdGhlIGJpdCBpcyBsZWZ0IGF0IGl0cyByZXNldCB2YWx1ZSBvZiAwIHRoZSBiZWhhdmlvdXIg
b2YgdGhlDQo+ID4+IFJaL0czTCBpcyBleGFjdGx5IHRoZSBzYW1lIGFzIHRoYXQgb2YgdGhlIFJa
L0czRSwgd2hpY2ggaXMgYSBzdHJpZGUgb2YgQU1uSVMuSVN4Mi4NCj4gPj4NCj4gPj4gV2hhdCB0
aGlzIGJpdCBhZGRzIGlzIHRoZSBvcHRpb24gb2YgaGF2aW5nIGEgc3RyaWRlIG9mIEFNbklTLklT
eDEgaWYNCj4gPj4gd2Ugc2V0IGl0IHRvIDEuIFRoaXMgZWZmZWN0aXZlbHkgbWFrZXMgUlovRzNM
IGEgc3VwZXJzZXQgb2YgUlovRzNFLA0KPiA+PiBhbmQgSSBiZWxpZXZlIGEgZmFsbGJhY2sgaXMg
aW4gb3JkZXIgaGVyZS4gSWYgaW4gdGhlIGZ1dHVyZSB3ZSB3YW50DQo+ID4+IHRvIGFkZCBzdXBw
b3J0IGZvciB0aGlzIG5ldyBmZWF0dXJlIHdlIHNpbXBseSBtYXRjaCBhZ2FpbnN0IHRoZSBzcGVj
aWZpYyAicmVuZXNhcyxyOWEwOGcwNDYtDQo+IGNydSIgY29tcGF0aWJsZSBhbmQgYWRkIHRoZSBz
dXBwb3J0Lg0KPiA+DQo+ID4gSW4gZnV0dXJlIHdoZW4geW91IGFkZCB5b3VyIG93biBkZXZpY2Ug
ZGF0YSBpbiBkcml2ZXIgYWdhaW5zdCBSWi9HM0wNCj4gPiBjb21wYXRpYmxlLA0KPiA+DQo+ID4g
RG8geW91IHBsYW4gdG8gcmVtb3ZlIGZhbGxiYWNrIGZyb20gYmluZGluZy9kdHMgT3IgUGxhbiB0
byByZXRhaW4gdGhlIHNhbWU/DQo+IA0KPiBJIGJlbGlldmUgdGhlIHJ1bGUgaXMgdGhhdCB3ZSBs
ZWF2ZSB0aGUgZmFsbGJhY2sgdGhlcmUgYXQgYWxsIHRpbWVzLCBidXQgcGxlYXNlIGNvcnJlY3Qg
bWUgaWYgSQ0KPiBhbSB3cm9uZy4NCg0KSSB3YXMgdW5kZXIgdGhlIGltcHJlc3Npb24sIHNpbmNl
IHRoZXJlIGlzIHJlZ2lzdGVyIGRpZmZlcmVuY2UsIHRoZSBJUCdzIGFyZSBub3QgaWRlbnRpY2Fs
Lg0KVGhhdCBpcyB0aGUgcmVhc29uIHlvdSBhcmUgZ29pbmcgdG8gdXNlIHNlcGFyYXRlIGRldmlj
ZSBkYXRhIGZvciBSWi9HM0wgaW4gZnV0dXJlLg0KDQpJZiBpdCBpcyBzYW1lLCB5b3Ugd2lsbCBi
ZSB1c2luZyB0aGUgZGV2aWNlIGRhdGEgYXNzb2NpYXRlZCB3aXRoIGZhbGxiYWNrIGFsbCB0aGUg
dGltZS4NCg0KSSBhbSBub3QgRFQgZXhwZXJ0LCBtYXkgYmUgR2VlcnQvRFQgTWFpbnRhaW5lcidz
IGNhbiBjb21tZW50IG9uIHRoaXMuDQoNCkNoZWVycywNCkJpanUNCg==

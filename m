Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797475003;
	b=5NQAzFgx9Y+jGydcq5cgLhFGZVEZJvrbFo1cPaCpvlg5IBRNJPzyeYqCERnxAdSrUvCs
	 YKdkWzipaVsmeXnM27ftSP63rYaJCWWwrs8DmBqSdABsqrZsfFmGUdxH6EfFSmiHt+1jJ
	 h6fqUYYSK2ORFat/BgMaU8jdxNfGOFlDVtaCo5UcVlhdxhTPJY7dcNSg5OiyV1hH4Hl8e
	 8UnTJb7VF4DdphhZ470csQeChKnAPY7VCAkwSH2om/zTGI32TyjqjH+ZHCw3xjFEg3lGh
	 tdJmpxEfAVkRatfUkmQolGw88694i8EDri6E6JFqAaZBEYA43cfErHS22+s+8FMdCww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475003;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:Subject:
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
	bh=+KcYEmKq3jidb4v1ecZxyUdX4WfJ04eetY17J5LvOP0=;
	b=ohkGAX6ZXMb6ul3q6kn2QXxm31XimBIacRfdVYrx7bojgJ16ut7EEf+R6IXrVYkd8FrL
	 mKFK39+9tByUNX7eHjMatkWAG6uXNnzuuBtHjJtIZHBTEHryyNdpg0lGBvi6rh4Tbey4V
	 17NDctrNXPHCNbqWRaSr1jYnTziwaVGsNvoSM0aa6O+4bA/vbWZtlVK3He36FHf98Djsv
	 LJLCgLfCuRrY+1FLeSjgfmqSVe6z4ovxKUPAeNdWoyPsaeC5s/2ACmWQi7zUD7u6aPNQG
	 4ghgBFsFomhVP/SkwHYdfP1kbA0tJO/AAvLeEadODGPL9+UmRDHI1F2qzM8nnQmxW+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=jmZszEZ1;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=BlCIDFPi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A15606A320;
	Thu, 17 Dec 2026 02:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A15606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=jmZszEZ1;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=BlCIDFPi
X-UUID: abb68c5cf9c211f1b9cf3d4034dccee2-20261217
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:To:From; bh=+KcYEmKq3jidb4v1ecZxyUdX4WfJ04eetY17J5LvOP0=;
	b=jmZszEZ1Jfp9MqGgrcYbYRooY6QJbIcc1TJ6/4phtwYKbuY/XruwJoZ3Pv7rZSq/CGqBaRUJ2G+r6jB7FlFYvKCbouH9PxWe465vEXWfvFntLxyDPUgrAE3HeL5eNicjR0ukq/2UgUzPINhVhQYvS1YV2RA4IqDVTGpVamKtPvA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:198a5883-78e5-472a-82c1-e1ca2e647cbf,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:084e7acd-73b8-42b5-88b4-f4c4c6e980de,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:nil,RT:0,Bulk:nil,QS:nil,B
	EC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: abb68c5cf9c211f1b9cf3d4034dccee2-20261217
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <echo.zhang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1182700879; Thu, 17 Dec 2026 10:36:32 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 10:36:31 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 17 Dec 2026 10:36:31 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D6GY3wO6WPYz+YzjPb9T50UY1TofS798soyP+kwdJ4h/kJg71XLsAuoHyEUrrp4lfDA5WPf7go+GM/LJWaDBjXErHrjz2Hte2nnEHCg8yMwmBqDI7YZrhIyGMtj19LXU6k+jozyQNfYZ6lzxfZizG4qBJXz4lHeKASXKIWDIAhSXoifPpX0rZI+uUewvZ0nf3pCPgUVZefnJGcQXQr2ShGfgn6t8CULHd+LAsFx6uKZrtSRBFIiFr2ayoZadLn4YN3FEDojDkRZ8dKsqBRPPuibEKtFyC8UVdQ6PIlSopcMrgfdYKVftRTQDJ9esP4OmNVCsFGj2Stt/oXPeHpycag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+KcYEmKq3jidb4v1ecZxyUdX4WfJ04eetY17J5LvOP0=;
 b=BXhE+7hzsI6Ofg/7eE9xPqlJiv8oZinbh/fpqf7SbvfCQvY/MBB5ish3elIy3y05tFa5iaAGrXxq44Hll9/Az2eWtTazhuNPNWgPbaMR4KET5sW5tHwFPKWiwxVM9AfBiM2woPmI4uQdvOmDxtDvXJidEoANGITHO1dyu/w3QFtMhhu+zNbjPhSSHsiXHikKUDxT5qQatMT/UrbuNluHl9wWyiHPgELBzNR6Te8/5efRo0S6lEtri30nutLnrJliSlfkm3LxRV7bIZXop71VB84B72w1kfDd6f8G1WjUr+Z00geRwayc1vMABl+FLLHTskCDwTiT7V5sQbnAoJX6cQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+KcYEmKq3jidb4v1ecZxyUdX4WfJ04eetY17J5LvOP0=;
 b=BlCIDFPik5vx4takjZC5uLRtzbJuX1HVUAL2NfK5R6vwIPw93V1J8eM4VJ2QoBWmGaaTwN58ufMkG7b1Pwu1zJBS6deiMD/c0pPs6Ds0kUuZaDsuEPcVu5zfwbPE9604aeeZHNDxAW2f2sHwJxBse/p31jQqudg1ckqoxxOjxck=
Received: from TYSPR03MB7823.apcprd03.prod.outlook.com (2603:1096:400:480::6)
 by SEYPR03MB8453.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 02:36:26 +0000
Received: from TYSPR03MB7823.apcprd03.prod.outlook.com
 ([fe80::d47e:c3ef:770b:7bd7]) by TYSPR03MB7823.apcprd03.prod.outlook.com
 ([fe80::d47e:c3ef:770b:7bd7%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 02:36:26 +0000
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
Subject: Re: [PATCH 1/7] dt-bindings: clock: mediatek: add MT8196 MMDVFS clock
 IDs
Thread-Topic: [PATCH 1/7] dt-bindings: clock: mediatek: add MT8196 MMDVFS
 clock IDs
Thread-Index: AQHdfKJTKU137mlODUmpLXquxtdPlrc+ndKAgCIHu4A=
Date: Thu, 17 Dec 2026 02:36:26 +0000
Message-ID: <ca2af020e6001a85c6d5624729b88f42c792df28.camel@mediatek.com>
References: <20261125060037.649659-1-echo.zhang@mediatek.com>
	 <20261125060037.649659-2-echo.zhang@mediatek.com>
	 <77569628-a251-4086-a148-7673453854e8@kernel.org>
In-Reply-To: <77569628-a251-4086-a148-7673453854e8@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: TYSPR03MB7823:EE_|SEYPR03MB8453:EE_
x-ms-publictraffictype: Email
client-request-id: 0bfabd81-32cb-4033-8dec-a1c6099e484d
request-id: 3d0bc010-f164-462a-7801-08df5be68c48
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|1800799024|7416014|22082099003|18002099003|921020|10067099003|261026121527099003|261021123027099003|261022113327099003|261021121427099003|261102123227099003|261022075727099003|261009223027099003|6133799003|11063799006|56012099006|4143699003|3023799007;
x-microsoft-antispam-message-info: 5fmnKeSWR4dH3CcEC+EybC1iegVSXDTrWJb+rTGfaLN9OzFojpAv53Fxi+IDCPnQhUpAUUDFneruiJ8IoaIb9q44tdQTpG5PPEl2rKl4PLWbzHeF1QLPsIW/ShiVo98fpL/H/zwYCkqxCCedHBpb+sBvC46kWt1RNMOUPkcFQqKHkUgwn5S8VrW+7APFPrQV98B55bN/5miRDFw+HLqKXSVPOMMw7FA5UgJEM4tROl7irV5FMXMkCNY1A791h/SaVRAW6SrtmUy7gH3wg+V7jSXCRiS3Cg8GUF5ij0PLj5baD7Y46PJXmPzY8YeTarW9NUVs9epqhrbhiFbndEG6O9GpD5Z9MGTYyNUAlJJKTdYEnvzLQem2rsFs4VlzVSphVL6ZCG6s1ydAEwoZR1t+skZAIqsU1mRxeQgWISHqVlr9nsDEuAEbeBO/NUcalIgb3s3e/DQ2TI73A8SJbRWC9JJ5EguCoRYD3mai5y7OSs2prBHi/rf+XyBRcGCF8bx0BVKdj6WhE+CY4u6eTVWFCZJ+oa4qq+y9twxrDi5kNFNv1m4ElCJF1PlGcxpppoGp8PcCXVwG7kO2ei29gvWOxWM0MxZqV41syuYJOS7az7FpzRMB16qyTOAQv5gta3fVdQR3wDh7ieAPjvb1sbs/4sZJh1a4lch09vBEiiWF7XrLsHRPNdHT2sScSkdwe66Cg2THGKs97aJGJqLJBm3lSA==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(7416014)(22082099003)(18002099003)(921020)(10067099003)(261026121527099003)(261021123027099003)(261022113327099003)(261021121427099003)(261102123227099003)(261022075727099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MzNRY0hMSUZoUHFLSFNXZ2VuTUxabzBZVC9CRnJYdnZZUnFZQkt0RlRGMnJn?=
 =?utf-8?B?RDdKTU4va1RSYUtidVFGOUpEOGY5eHBsRzhuU1BTZkQ1VGx1cTNPRDhMWVVH?=
 =?utf-8?B?emRMRy9DMFp0b0U2blVDeldsNS9kVG5Va3BpZjFJVTd3ZE1IdnZKaXlGYkhL?=
 =?utf-8?B?VzdGaHlJS0JLYkN2eWJWdEdUbStOU0xuUVRORExLSEhMTWVsVHpoSlFyU01w?=
 =?utf-8?B?S25RZjZuU0V2bGszdHVURHFtL2dKWHRXRXFUOGJMZ2ZiYUs1UHUwM2FaMGdp?=
 =?utf-8?B?ZUdCVEgyTmpLaXZUZGd6TzIxa1JscWpnUldhUmJoOEgzNlBuZVhMYVA4RHR3?=
 =?utf-8?B?Z1NwTlNLZGZXaDZDYTVhc2Fsd2x2UjNXNEZBUW9PcE1kVmpUNVVzSThPUzAy?=
 =?utf-8?B?SVhZZnVlQjhRMjJFejJyQjdzSjRRWDlPdGdPU0drS1dldU5CMXBxOEtoeFVM?=
 =?utf-8?B?SCtMaXVpZEJpbno0dFpGT1ljT2c4bVpiNkN1aGUrcGUrT3lmRm5LN3huUEh5?=
 =?utf-8?B?RGQwNDhJckw5WE13cHZXbEk5SGNjUXprSENiS1d4L1UraE0rS3kxMDVXNzhL?=
 =?utf-8?B?Q1EyZTlFMmVhSkVETm0rZVJ6L0d6NlExdGJvaGxadXFiN3JzemU2VC9lVUdp?=
 =?utf-8?B?MFZpVXFpalpCc1ZNRThXVXVvSk8zRE9nNzUvZkQ4amZDWEd1dnArekk3Wmk3?=
 =?utf-8?B?N3YyaUUxanpibisxY25OQnN0REprNWJnQk15c2tDUHBEREtpOFczZDRnZ01s?=
 =?utf-8?B?VDJEOEIzWDQ0Y1phci9HdVpEcVJIOWVwOXEzb0pmSS9xYlVSZTQ0czlMbGIw?=
 =?utf-8?B?cGVVb1ZicWUwemJzVm9WSFF0Wnliald1L0RYbjRzWmJkc2E3cldrNVJ5MmY5?=
 =?utf-8?B?WnB1TUplaUlLdkN2VEY5UEVJUXU4WndhbUVQYm9vYUhSV1B3b2ZqMDJPaExY?=
 =?utf-8?B?aFFvVHkyZnlSVkcySjR4b3htWm4wcmtsaXIyTEZDTlJDVG1Dby9KcUdSOXVj?=
 =?utf-8?B?NXlpM01BTUxORTk4OS9GdTZWUTdXVzBFYTBtczIzWVhFYis4NG02bXU1eVEy?=
 =?utf-8?B?cWk4YzljV2NhNU94bXR0cytSK01NMGlLWGxCYUtYZ1BaTzg3MktZekZNdko5?=
 =?utf-8?B?b1htT0xZOGQ3cXVwbkk3dnlGNzNpemZlTGFIdDdBdHRGRW1CU040bmhOZXZ3?=
 =?utf-8?B?N1kzUEdmcW0vUHBYbXhjT3dDYnZOZ1o0RUQxZ081Y3pKd3czVTNKOUNpKzg5?=
 =?utf-8?B?NVByd3ZnbUhTamp4aGFTL1MyZlFoeVQ3QWQ4bUlZWGJPbjYvUGNkTTluTjMy?=
 =?utf-8?B?dm5yY3RCOXIrdUdHVlNtQ2VpelNvOTVZVXMzWUtrbDA5ZDIzUVR6SGRiNm13?=
 =?utf-8?B?V1pYUG5Mc1ZCNFM3Umk5M1l5N1RtRkV3ODRQNXVmWEhWaDJ5V3l5VFRuMDQ1?=
 =?utf-8?B?TjQ2WG9zb2VnM3JxUDlndHBqdmdka0d6bEVCNUxYU0VncVk3Zy9ubTIrb0FP?=
 =?utf-8?B?R0FRZjRua3NOTC85T1hiaXFSajJwNkIzMUZ1SUVrdEZiMmJqY3B2MzJ6MTJ4?=
 =?utf-8?B?dnJPTlZzd3ZhRnhCZWM4aGExMGhIQTBDSlhjODRaYUkxZTQ3dGVQWmpBaTdq?=
 =?utf-8?B?SmIzcFBWMmZDcHRvZGw5TmRJdlNNdW1NWHJjQzZLTnYyb1VRN2ZIUkxUejFK?=
 =?utf-8?B?UE1vQjhWZkQyeFFPVmV0QVRkY1docFhBbzVRakxUWHEzTE8yWW8wYUh2TVZx?=
 =?utf-8?B?OS8wRklJNFBiRGpqOTNEZlNHUnBxL1BMcjhKT2RQRUdQcWVJa1dpb1k0UkY0?=
 =?utf-8?B?OWU1Z3VoaDlvK2VUWTg3cTdCbWc0MjI4aVlRQU5WWUpITmhFOGZ4U3ZEMVBz?=
 =?utf-8?B?TUhCdkpNK2JmcUZCMHkyMStaY3RiMmVTeTVCaHcyYmxwVyszRFlTaUdZbzJP?=
 =?utf-8?B?UCtWMnV0cjJYMVc2T2x4ZDF6ZzBLcWJOcWZibHBRenJSb1ZJUDR3TmVUcG1R?=
 =?utf-8?B?VVVxd0JZRGZuNi96L1NqbDF6VGJDMWo0cGRkeVVaOTNhK21POVFFTkxyMGti?=
 =?utf-8?B?L1lTeDk0ZDNWQ2hjS1c1U3phVWw1ckNUZEpYTHV0QkN0NEtiR0xQYU9uOGtH?=
 =?utf-8?B?MDhObW1pck1vc3JyRThoakpEeXhaVDFmMkZlWTlBQmNvZVJZcXVBcjlzekgy?=
 =?utf-8?B?RVZsUHpUSWJqS0d1ODNDa0hUbzVZYTRDY0FOMjRRRno3RU1MMnIrR3BvWEta?=
 =?utf-8?B?eXF3enFHSGZkTHZlQVUyT3BHYmpWR3IrUEhrSk51YzRVZ1lPcmVKQVcyb1hM?=
 =?utf-8?B?cUhEeHB4ZE9QMmQ4SGYxcERLb2lpQ0lYY2o2S3J5M2Z3TjV0R3NjQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <6F443947F8DFDF4180A62D27E614228D@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: HfWAmSfoM/nURDHpudQgVP14kXdWwlckrjJpuPknzOASlYzbuuaNmwlO1MvgR8k8bgtYJPqe3ix3Icpx5KHd7cd8zX9OXCIsomH+S9LOON0X/8aSxQHLuKKcpiEOXfeoRjEytuex9GKHkkeGED8WgpRrIqgKczJ74N6rDsUV0XcNhuKvy8hV1Nf21KLaq1N4AcanNGz2tEtZyAh5LKUCxJYYgrKcSol4KLxZBBTLP2Gb5NcsZLgbI6KXMrx1rqm8U7MfA6ktHjU91yf6xqA5+TaV+pLnV+6XADOTX5tn4YRiuRp7wXAczwRrsIj5ZDgIJP5+YDaLahXfRaCIk72i9w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYSPR03MB7823.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d0bc010-f164-462a-7801-08df5be68c48
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 02:36:26.3531
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: L1q9g8CXiyojMt5bmp6BoAv9CCpJUYfaIOJnca15CxL+RYvId8+8j2ZmmRnM0JZS/Mvidgz22GSvHL6F7+yTgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB8453

T24g5LiJLCAyMDI2LTExLTI1IGF0IDExOjU1ICswMTAwLCBLcnp5c3p0b2YgS296bG93c2tpIHdy
b3RlOg0KPiBPbiAyNS8xMS8yMDI2IDA3OjAwLCBFY2hvIFpoYW5nIHdyb3RlOg0KPiA+IEFkZCBj
bG9jayBJRHMgZm9yIHRoZSBNVDgxOTYgTU1EVkZTIGNsb2NrIHByb3ZpZGVyLg0KPiA+IA0KPiA+
IFRoZXNlIElEcyBkZXNjcmliZSB0aGUgY2xvY2tzIGV4cG9zZWQgYnkgdGhlIE1NRFZGUyBibG9j
ayBhbmQgYXJlDQo+ID4gdXNlZCBieQ0KPiA+IGRldmljZSB0cmVlIGNvbnN1bWVycyB0byByZXF1
ZXN0IG11bHRpbWVkaWEgcGVyZm9ybWFuY2UgbGV2ZWxzDQo+ID4gdGhyb3VnaCB0aGUNCj4gPiBz
dGFuZGFyZCBjbG9jayBmcmFtZXdvcmsuDQo+ID4gDQo+ID4gU2lnbmVkLW9mZi1ieTogRWNobyBa
aGFuZyA8ZWNoby56aGFuZ0BtZWRpYXRlay5jb20+DQo+ID4gLS0tDQo+ID4gwqAuLi4vY2xvY2sv
bWVkaWF0ZWssbXQ4MTk2LW1tZHZmcy5owqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8IDc0DQo+ID4g
KysrKysrKysrKysrKysrKysrKw0KPiANCj4gVGhpcyBpcyBub3QgYSBzZXBhcmF0ZSBjb21taXQu
DQo+IA0KPiANCj4gPiDCoDEgZmlsZSBjaGFuZ2VkLCA3NCBpbnNlcnRpb25zKCspDQo+ID4gwqBj
cmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9kdC1iaW5kaW5ncy9jbG9jay9tZWRpYXRlayxtdDgx
OTYtDQo+ID4gbW1kdmZzLmgNCj4gPiANCj4gPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9kdC1iaW5k
aW5ncy9jbG9jay9tZWRpYXRlayxtdDgxOTYtbW1kdmZzLmgNCj4gPiBiL2luY2x1ZGUvZHQtYmlu
ZGluZ3MvY2xvY2svbWVkaWF0ZWssbXQ4MTk2LW1tZHZmcy5oDQo+ID4gbmV3IGZpbGUgbW9kZSAx
MDA2NDQNCj4gPiBpbmRleCAwMDAwMDAwMDAwMDAuLjQyOGQ4YTM1YWJkYg0KPiA+IC0tLSAvZGV2
L251bGwNCj4gPiArKysgYi9pbmNsdWRlL2R0LWJpbmRpbmdzL2Nsb2NrL21lZGlhdGVrLG10ODE5
Ni1tbWR2ZnMuaA0KPiA+IEBAIC0wLDAgKzEsNzQgQEANCj4gPiArLyogU1BEWC1MaWNlbnNlLUlk
ZW50aWZpZXI6IChHUEwtMi4wLW9ubHkgT1IgQlNELTItQ2xhdXNlKSAqLw0KPiA+ICsvKg0KPiA+
ICsgKiBDb3B5cmlnaHQgKGMpIDIwMjQgTWVkaWFUZWsgSW5jLg0KPiA+ICsgKiBBdXRob3I6IE1l
ZGlhVGVrIE1NRFZGUyBUZWFtDQo+ID4gKyAqLw0KPiA+ICsNCj4gPiArI2lmbmRlZiBfRFRfQklO
RElOR1NfTU1EVkZTX0NMS19NVDgxOTZfSA0KPiA+ICsjZGVmaW5lIF9EVF9CSU5ESU5HU19NTURW
RlNfQ0xLX01UODE5Nl9IDQo+ID4gKw0KPiA+ICsvKg0KPiA+ICsgKiBNTURWRlMgQ2xvY2sgSURz
IGZvciBNVDgxOTYNCj4gPiArICoNCj4gPiArICogVGhlc2UgSURzIGFyZSB1c2VkIGJ5IG11bHRp
bWVkaWEgY2xpZW50cyBpbiBkZXZpY2UgdHJlZSB0bw0KPiA+IHJlZmVyZW5jZQ0KPiA+ICsgKiBN
TURWRlMgdmlydHVhbCBjbG9ja3MgZm9yIERWRlMgdm90aW5nLg0KPiA+ICsgKg0KPiA+ICsgKiBN
VDgxOTYgdXNlcyBIV0NDRiAoSGFyZHdhcmUgQ2xvY2sgQ29udHJvbCBGYWJyaWMpIGFyY2hpdGVj
dHVyZS4NCj4gPiArICoNCj4gPiArICogVXNhZ2UgaW4gZGV2aWNlIHRyZWU6DQo+ID4gKyAqwqDC
oCBjbG9ja3MgPSA8Jm1tZHZmcyBNTURWRlNfVVNFUl9WREVDPjsNCj4gPiArICrCoMKgIGNsb2Nr
LW5hbWVzID0gIm1tZHZmcyI7DQo+ID4gKyAqLw0KPiA+ICsNCj4gPiArLyogQ29yZSB1c2VyIGNs
b2NrcyB1c2VkIGJ5IG11bHRpbWVkaWEgaGFyZHdhcmUgZHJpdmVycyAqLw0KPiA+ICsjZGVmaW5l
IE1NRFZGU19VU0VSX0RJU1AJMAkvKiB1c2VyLWRpc3AgKi8NCj4gPiArI2RlZmluZSBNTURWRlNf
VVNFUl9NRFAJCTEJLyogdXNlci1tZHAgKi8NCj4gPiArI2RlZmluZSBNTURWRlNfVVNFUl9NTUwJ
CTIJLyogdXNlci1tbWwgKi8NCj4gPiArI2RlZmluZSBNTURWRlNfVVNFUl9TTUkJCTMJLyogdXNl
ci1zbWkgKi8NCj4gPiArI2RlZmluZSBNTURWRlNfVVNFUl9KUEVHREVDCTQJLyogdXNlci1qcGVn
ZGVjICovDQo+ID4gKyNkZWZpbmUgTU1EVkZTX1VTRVJfSlBFR0VOQwk1CS8qIHVzZXItanBlZ2Vu
YyAqLw0KPiA+ICsjZGVmaW5lIE1NRFZGU19VU0VSX1ZFTkMJNgkvKiB1c2VyLXZlbmMgKi8NCj4g
PiArI2RlZmluZSBNTURWRlNfVVNFUl9WRk1UCTcJLyogdXNlci12Zm10ICovDQo+ID4gKyNkZWZp
bmUgTU1EVkZTX1VTRVJfSU1HCQk4CS8qIHVzZXItaW1nICovDQo+ID4gKyNkZWZpbmUgTU1EVkZT
X1VTRVJfQ0FNCQk5CS8qIHVzZXItY2FtICovDQo+ID4gKyNkZWZpbmUgTU1EVkZTX1VTRVJfVkNP
UkUJMTAJLyogdXNlci12Y29yZSAqLw0KPiA+ICsjZGVmaW5lIE1NRFZGU19VU0VSX1ZNTQkJMTEJ
LyogdXNlci12bW0gKi8NCj4gPiArI2RlZmluZSBNTURWRlNfVVNFUl9WRElTUAkxMgkvKiB1c2Vy
LXZkaXNwICovDQo+ID4gKyNkZWZpbmUgTU1EVkZTX1VTRVJfVkRFQwkxMwkvKiB1c2VyLXZkZWMg
Ki8NCj4gPiArI2RlZmluZSBEVU1NWV9VU0VSX0RJUwkJMTQJLyogZHVtbXktZGlzICovDQo+ID4g
KyNkZWZpbmUgRFVNTVlfVVNFUl9NRFAJCTE1CS8qIGR1bW15LW1kcCAqLw0KPiA+ICsjZGVmaW5l
IERVTU1ZX1VTRVJfTU1MCQkxNgkvKiBkdW1teS1tbWwgKi8NCj4gPiArI2RlZmluZSBEVU1NWV9V
U0VSX1NNSQkJMTcJLyogZHVtbXktc21pICovDQo+ID4gKyNkZWZpbmUgRFVNTVlfVVNFUl9WRU4J
CTE4CS8qIGR1bW15LXZlbiAqLw0KPiA+ICsjZGVmaW5lIERVTU1ZX1VTRVJfVkRFCQkxOQkvKiBk
dW1teS12ZGUgKi8NCj4gPiArI2RlZmluZSBEVU1NWV9VU0VSX0lNRwkJMjAJLyogZHVtbXktaW1n
ICovDQo+ID4gKyNkZWZpbmUgRFVNTVlfVVNFUl9DQU0JCTIxCS8qIGR1bW15LWNhbSAqLw0KPiA+
ICsjZGVmaW5lIE1NRFZGU19VU0VSX0NBTV9TTUkJMjIJLyogdXNlci1jYW0tc21pICovDQo+ID4g
KyNkZWZpbmUgTU1EVkZTX1VTRVJfVkNQX1NNSQkyMwkvKiB1c2VyLXZjcC1zbWkgKi8NCj4gPiAr
DQo+ID4gKy8qIEFQIHZvdGVyIGNsb2NrcyAoMjQtMzMpIC0gU3lzdGVtIGxldmVsIGNvbnRyb2wg
Ki8NCj4gPiArI2RlZmluZSBNTURWRlNfQVBfQ0FNCQkyNA0KPiA+ICsjZGVmaW5lIE1NRFZGU19B
UF9DQU1UTQkJMjUNCj4gPiArI2RlZmluZSBNTURWRlNfQVBfVkRFCQkyNg0KPiA+ICsjZGVmaW5l
IE1NRFZGU19BUF9JTUcJCTI3DQo+ID4gKyNkZWZpbmUgTU1EVkZTX0FQX0lQRQkJMjgNCj4gPiAr
I2RlZmluZSBNTURWRlNfQVBfRElTCQkyOQ0KPiA+ICsjZGVmaW5lIE1NRFZGU19BUF9NTUwJCTMw
DQo+ID4gKyNkZWZpbmUgTU1EVkZTX0FQX1NNSQkJMzENCj4gPiArI2RlZmluZSBNTURWRlNfQVBf
VkVOCQkzMg0KPiA+ICsjZGVmaW5lIE1NRFZGU19BUF9NRFAJCTMzDQo+ID4gKw0KPiA+ICsvKiBW
Q1Agdm90ZXIgY2xvY2tzICgzNC00MykgLSBWQ1AgZmlybXdhcmUgY29udHJvbCAqLw0KPiA+ICsj
ZGVmaW5lIE1NRFZGU19WQ1BfQ0FNCQkzNA0KPiA+ICsjZGVmaW5lIE1NRFZGU19WQ1BfQ0FNVE0J
MzUNCj4gPiArI2RlZmluZSBNTURWRlNfVkNQX1ZERQkJMzYNCj4gPiArI2RlZmluZSBNTURWRlNf
VkNQX0lNRwkJMzcNCj4gPiArI2RlZmluZSBNTURWRlNfVkNQX0lQRQkJMzgNCj4gPiArI2RlZmlu
ZSBNTURWRlNfVkNQX0RJUwkJMzkNCj4gPiArI2RlZmluZSBNTURWRlNfVkNQX01NTAkJNDANCj4g
PiArI2RlZmluZSBNTURWRlNfVkNQX1NNSQkJNDENCj4gPiArI2RlZmluZSBNTURWRlNfVkNQX1ZF
TgkJNDINCj4gPiArI2RlZmluZSBNTURWRlNfVkNQX01EUAkJNDMNCj4gPiArDQo+ID4gKyNkZWZp
bmUgTU1EVkZTX1VTRVJfTlVNCQk0NA0KPiANCj4gTm90IGEgYmluZGluZywgZHJvcC4NCj4gDQo+
IEFyZSB5b3Ugc2VuZGluZyB1cyBzb21lIGRvd25zdHJlYW0gb2xkIGRyaXZlcj8gV2hpY2ggdXBz
dHJlYW0gY29kZQ0KPiB3YXMNCj4gdXNlZCBhcyBhIGJhc2UvZXhhbXBsZSBmb3IgdGhpcyB3b3Jr
Pw0KPiANCj4gQmVzdCByZWdhcmRzLA0KPiBLcnp5c3p0b2YNCg0KSGkgS3J6eXN6dG9mLA0KDQpU
aGFuayB5b3UgZm9yIHRoZSByZXZpZXcuIFdlIHdpbGwgZHJvcCB0aGUgc3RhbmRhbG9uZSBJRC1v
bmx5IHBhdGNoDQphbmQgaW50cm9kdWNlIHRoZSByZXF1aXJlZCBJRHMgdG9nZXRoZXIgd2l0aCB0
aGUgY29ycmVzcG9uZGluZw0KRFQgYmluZGluZyBpbiB2Mi4NCg0KVGhlIE1UODE5NiBoYXJkd2Fy
ZSB0b3BvbG9neSBhbmQgZmlybXdhcmUgcHJvdG9jb2wgY29tZSBmcm9tIHRoZQ0KZG93bnN0cmVh
bSBpbXBsZW1lbnRhdGlvbi4gV2UgYWdyZWUgdGhhdCBkb3duc3RyZWFtLXNwZWNpZmljIGNvZGUN
CmFuZCB0aGUgcGF0Y2ggb3JnYW5pemF0aW9uIG5lZWQgZnVydGhlciBjbGVhbnVwLg0KDQpGb3Ig
djIsIHdlIGFyZSByZXZpZXdpbmcgZHJpdmVycy9jbGsvcWNvbS9jbGstc21kLXJwbS5jIGFzIGEg
cmVmZXJlbmNlDQpmb3Igc3VibWl0dGluZyBhbmQgYWdncmVnYXRpbmcgcmF0ZSB2b3RlcyB0aHJv
dWdoIENDRiwgYW5kDQpkcml2ZXJzL2Nsay9jbGstc2NwaS5jIGZvciBtYXBwaW5nIGZyZXF1ZW5j
eSByZXF1ZXN0cyB0byBmaXJtd2FyZQ0KRFZGUyBpbmRpY2VzLg0KDQpUaGVzZSBhcmUgcmVmZXJl
bmNlcyBmb3IgdGhlIGNvbnN1bWVyIGludGVyZmFjZSBhbmQgcmVxdWVzdCBoYW5kbGluZzsNCnRo
ZSBNVDgxOTYgaGFyZHdhcmUgbW9kZWwgYW5kIGJpbmRpbmcgc3RpbGwgbmVlZCB0aGVpciBvd24N
Cmp1c3RpZmljYXRpb24uDQoNCkJlc3QgcmVnYXJkcywNCkVjaG8NCg==

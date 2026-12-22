Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797942635;
	b=ACAZulnTbxrSD03p7QjFsndl2mUJjq20fWOgrDCrpcBh0prXVd+gT9jCv9BECBSnif+y
	 Rn+V4HKMW+JLwiELTqQ2DC8FOH0iN46hst98zwht7PBJisxX5PRiiMJsbyW84NM8Nr84w
	 kN2Q/CM1IaL6Xet3KJ0hh+cNyG6SqZZdgkQu7qeyUYgO/eR5rroM4Cr9pS9Q1Z0EpqoIU
	 uk37GKK2KowzWeUjAF1cNTzjijLxYcvcM+njMDLP6pWFkxm072piv4b9dwOKM+2CR3gCs
	 uEy4XsTU3TsJVjqADYXJSFbaCyarlu6H8gAp8F0PXmDLcpRI+orUu84GKaa7yZNNcoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942635;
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
	bh=kFvsE+5yctDuVtEXIp1gHVwtVUESpBajjXxQwO9PWW0=;
	b=dRPYdg/SnLYQ9SF3XKpvVFhS5RkKYQ0R+t6yMK5amhx6x7bSjo1Mm4HpHLFeA4mJE08Y
	 ygy9OAhMFaCYtODTDRZ2JM2kjJvG4rR3Ttl1mTHpvTnH3TaVJ1NkxEBuCmt9r8NPvvsE8
	 C8sBeVAsQmhgc/GdWpwqvEW3cE5/gJ2SmlQS8CYuWe0p93mR/u1XCQhCLfRA1Ica/LhKo
	 ndPOh1mQx1IoE4mTSUZ4d3Pu9vfEY625rMJUhK2uP7jZIdwxukfgD5bEdmvQQDznw5jle
	 wH0wXdjlrx94v7G5B4bz9qig+Opqk9A/4lg2QlC787R+WbPxXN/I+rK9jfDSdeFwG4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EJGjSqhM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.7
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010007.outbound.protection.outlook.com [52.101.228.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DF4606A31A;
	Tue, 22 Dec 2026 12:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30DF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EJGjSqhM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GQpwHb4+p1YIobV5LGs/2eZ9Uq1JbzC2BalKg7RliiUssgZkm6c9FDCAV13qMTnHP9Ans74N7EyaUTci+8S0k57F/dGao0xk0276vcrcA0wQE1WFuCX96b8WXQkTAANV9L9ll5fGU9wIfX0GkXPnuqCddkEALUQ8qWcd8NYKuCBgohowe93Fv3JDvh1+Wp26lZQLBuSHVQ2fAr3Ig33NufYd9rhp5AJTYa3f99xjNsCbuvqCteacSsjJluQUlhp59KzoJ42dQcsjUE4e0BRkNn7Zps9e8u0vx3qpQCWUM5xhkVCF0fQmas9gD/vegNMAC3zU1rIdrp/iKncDR9ugYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kFvsE+5yctDuVtEXIp1gHVwtVUESpBajjXxQwO9PWW0=;
 b=MrRH+/pVE6vUYla6DutKUH5S9RcLf7JQO6ZzEvPOjxIe1oII7JQ2tlm1DzHpLaB5D4WGn/Hfg51+FEfg0oC5x1VtJQImqbtYHbp5zVMWUbYkRPgoUPSRSz4p9puauCyzRVb9huRIsmdWPTrzg/CGbNbHP8VfAHzRwLt2kT5Lqb6VfyMmdmC8imDFt/OIy9BXnGtCgUgf9BUSg8hmFHG9goOyCPF7LcMjqBnc3twalzaZWkuhT4Vpd52XPbfwW5zG4p9+sZoMLdqEZoXiZkAMuNFAC+3jhu7IY7gj/Y4xN9TfowFzAT72aVmxNQ5fN9Gb7j0t4za2dw1UTy/bGSUSrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kFvsE+5yctDuVtEXIp1gHVwtVUESpBajjXxQwO9PWW0=;
 b=EJGjSqhMGdTYZxwr+n5yLqUTrWKyqAvht3cvuDvE3AzrehCvmkpMzOk2m6fGrudIl4kx3plOaXwjyTY9OKWjvnYuiOgBw/+RWXLJlyPQOflT2pMx7yKtGNPQ/nVXu92D5GZZCWbuPP1sTXbIJ9TtVMGrl/6jauC7ii7t0hDdN4c=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYCPR01MB18358.jpnprd01.prod.outlook.com (2603:1096:405:3ef::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:30:31 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:30:31 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Markus Elfring <Markus.Elfring@web.de>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>,
	"linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, Brian Masney
	<bmasney+clk@redhat.com>, Conor Dooley <conor+dt@kernel.org>, geert renesas
	<geert+renesas@glider.be>, Jerome Brunet <jbrunet+clk@baylibre.com>,
	Krzysztof Kozlowski <krzk@kernel.org>, Linus Walleij <linusw@kernel.org>,
	"magnus.damm" <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, Stephen
 Boyd <sboyd@kernel.org>
CC: "biju.das.au" <biju.das.au@gmail.com>, LKML <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH 4/6] pinctrl: renesas: rzg2l: Add XSPI output enable
 control for RZ/G3L
Thread-Topic: [PATCH 4/6] pinctrl: renesas: rzg2l: Add XSPI output enable
 control for RZ/G3L
Thread-Index: AQHdkgenQTblz8UTOUCr2lYtq31PpLdo8I+AgAACynA=
Date: Tue, 22 Dec 2026 12:30:31 +0000
Message-ID:
 <TYYPR01MB6603541F49AA5D401D0CE2C18658A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261222-xspi_rzg3l-v1-4-0dce0df2eb7d@bp.renesas.com>
 <ecd4323e-3dce-4f60-82aa-49ba50302086@web.de>
In-Reply-To: <ecd4323e-3dce-4f60-82aa-49ba50302086@web.de>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYCPR01MB18358:EE_
x-ms-office365-filtering-correlation-id: 08a4b8d6-e2d8-4750-3271-08df60275ea3
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|10067099003|3023799007|261009223027099003|261021121427099003|261102123227099003|921020|4143699003|56012099006|11063799006|38070700021|18002099003|22082099003;
x-microsoft-antispam-message-info:
 GmR0WaC3+t2+tXA4vE6fFE554fJlrqBPmiKZt3z6kOOzmV4Lu9URLE7yR04ddhPmotG3q9XmR+FGfzLk/TDuELeCvAMLNqveaLG4GAv+9m3Fw7yyapI8g6k6FzDlcZ60SAyp8bm9KtRi1+HQI5n0q/QOHWzCQ8mNXpFWjJYN/UxFv/kkppaxkGb22NlFBGMJPtWglQqI9CUrQrknXyYO7ZZv96nVb6YZHxoZ0vrQyczjyg2PhGR+A41spDvFdj8Xy2vSDgizwXagQ0p8A0iVhYmdiDoebcluxh1GyBuumcCgHrOD/lJ2pHUEro/Qi1fgUGqN2F9eJSQHIlzOIDPEpCQu+RTUwUMaaofmnq5u6YhlQyVtvLkjY/ckeeRbCUT9Wnr4+5lRapaG3e4pNKXtR3DQ1JBRDQnB04oPsK9LYFDaGilDsaNA9G5NnKBY5FvoijwS8g4osYeUUQz7WavjMklbFiiR5d/yTpDi3N7Oo+63s6JLsNHKepXHCZSVyLKl28MRY0ZFNDXtwioBA6DfIIJji1/3On3WYIZXGh+BEtoKrka2oqG0bKNJmgW+EQw1oPamznmm98FLH1L6Q2drfssnsuu2NtUSo+0YEMJhxvMEFB8qJEgZVzXYQ4v9NH7+a8k1hYm0eQjCi2Mys7aeYIjrNqp5AGtYADGyNTW8abVrpIVivHf/HsIEuzUq7KBp
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(10067099003)(3023799007)(261009223027099003)(261021121427099003)(261102123227099003)(921020)(4143699003)(56012099006)(11063799006)(38070700021)(18002099003)(22082099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VWM2ditxTSs1a1FEV3JsYTducE5ESU1xQlZjTFpRMmZOakVrMkc2Z2RYUWNY?=
 =?utf-8?B?ZC9JZEZ0YWFZOEdQOHlveTUxUTFMOEM5dEsrNFVOOVVsTHpZZlBEYXNnUU1w?=
 =?utf-8?B?VHByMDdWZytlY0pBbDZaRVB4N0F5QTBGd1VPV3FjNnBPTWdaaFVFcWdtUjlr?=
 =?utf-8?B?WlRTY0NPYUt6RWIvNWtJWDczUnpIMkErOFpYNnpUd1dNMWJUNnc1R2tCK3dU?=
 =?utf-8?B?dXo1Vmx2VUhISXd6bUtDZ1p0Z0txZCtjaGI3TUdYQ3lqeWdYN25TbklESm44?=
 =?utf-8?B?MkNtMVh5RHowMTVlM09NSnFyQWQrWld6d1ZlN3JOZEJQUzBtK002WlJHOFQv?=
 =?utf-8?B?WWsySjB5VXIrYk5BWFFaZXdXZlhQaytGR0o2WDB2R0F1MERGR2I3MVVxQWNw?=
 =?utf-8?B?TFFqMFgxVHZBakxmVXRRM2E0NmJEdXBQbFFVODVNbjRSTko0Vm5Ed095M0Nx?=
 =?utf-8?B?cGMzUGpoUDRHUUdrM0lDNGFoREF5T1FNN2dQWEoxc2NTYVZ1ZWhnQ3BWc1o3?=
 =?utf-8?B?UUtiQVc5VUlMTmVmK1EwZXZwNzhZeDFaNlV3UkFyU2Iva1ZsSVQ0cXZsNzVy?=
 =?utf-8?B?ZXduNWhtMDFjQlhieHEzNGc1ZmlUV3d4ZURPMkRQK0dBQjNraEtZa3hnZ1Jh?=
 =?utf-8?B?VjVIV0VpUXZzVit3RDA0Nkd1dXMwSTlsZGFmQkxRc2p0N1pmZnVMV3NOQ1d4?=
 =?utf-8?B?Z0h3NWdIcDFLNldXVVZYNUdBUnNFQVdqY0JzWFNaaUFxaVFQdnJHMzN0ajZJ?=
 =?utf-8?B?eHlmWXdzQVZsNnp4QkhXcHV0cGJCMzFpTTlZYnlSc3AxZ3VIWFU5MTBCelY2?=
 =?utf-8?B?LzhRNHBxQmd2MWYzQXJ3WVpMeGkyV25hRGdSVjcwYUFzaTB2NUQ2dkZhQ3JX?=
 =?utf-8?B?SlRjN3o1Zy9teEd0QjIySlFIQVNVR0FkbXowMFJJdnV1YUhIK09tRFBUY1hj?=
 =?utf-8?B?R2xQdU9jbnB3QUZwV0tRcUM3M3V2YjVlYjVMdFRHeEo0c0NXMVVvd0pQWHF1?=
 =?utf-8?B?NFY2SXY3Yjc0SXkybFp0c2RZRm9xRjNPM1dmZVpseWFJS1F2NU5RMFVseU1k?=
 =?utf-8?B?anBqR3JXUkRxdUo3Q3A4Ym1UZ08wQ3B1emxyNjJWdzJvZWJiYis4RURRNXY3?=
 =?utf-8?B?Z0VZYkVFN1dMaVNpamoyVkdrTkpYMnV3Umh0SUZyRmdyL00xU2hnYS9DOUkw?=
 =?utf-8?B?aEhDTEo3WlZORExKSVdzWDRjNWNZVWZtaTZnUUxSTU5Pa0lNbEdwQ3N5Q0hu?=
 =?utf-8?B?QkptWXlKTktZY2Jkc0NVWndLRFZ4NFRxTjNZUXJyQlFoc29jdVFGcXhNc01Z?=
 =?utf-8?B?Qkg0ZDQ5dFFXYjVwZWZKazkrNGZEZ2FaOWtRcVhRVlZ1WUlkUFJlb2ZZMHpE?=
 =?utf-8?B?aWw0WS9PdVliaEU1WTdmS04weEU0Y2c2ZFpDK0hQYjVRSGwzbWdyNGRXTDdy?=
 =?utf-8?B?eFJsRW1OTVNVazBidUZUdEgxa25GY01PZkFUQmwzSU5tZjRwckk2ejBZSml3?=
 =?utf-8?B?OUFDVEoxZTkraVFDUTdhclVxVFZNMzcrYTkrQVdjME5JbmMzbGhJeDRFdTB6?=
 =?utf-8?B?RFVyc2h4amR2WURCb3NFNFJ4L0prb0JHcngwZWxneHoxWWJEbnd4NHdvOTM0?=
 =?utf-8?B?aUpVd0xuMDdVOEdmWUpNQ1ZLRUhRbElWVE0yTEc5bFR5c0QzL2YrZEhqaFJx?=
 =?utf-8?B?eDk0S2RNOEdCNFVVdXJjTyt0T2J5b0tGTmFBYWVUZXhRaHFScjlCT1ppS2dw?=
 =?utf-8?B?eFlwRENIaEJ1NXB4ZXE4cDN4Und5VE52WW5nNjhLS2ZaZWVaOTNSODFqRUtM?=
 =?utf-8?B?S3NpUDhoYis0TE1kRUhHOTdTQjhncndoWDVsOVc2Slg5TFd4VlF5a3dLZEY0?=
 =?utf-8?B?RnRRY0MvR2NkZDI3Z0dHYjJzYlNDREdGelVaVUswZGh3NnZrZGxzNHVNdGcz?=
 =?utf-8?B?QkV0MWgyV090QmI3WDE5MTdUTmc0L2M4aEpBOGpFMzRUY1dzSWxJOHh1cy96?=
 =?utf-8?B?Y2pvNnNuK0duUnloQ0tJNGpidENpSldJM0Y3d3ZrRlJQaDFkbUVycFdWNzhO?=
 =?utf-8?B?ZGl0SmEzM3FtelptWFg0NlBaMXpKMldCL2w2Syt2RGJxR3Y4cDR5YzdUNmxO?=
 =?utf-8?B?eWozQXF1c1BQVmxuQTRTSVc0cmE2YXI5ZHU1bjB2VWdkaWwrak52NWNkbWcv?=
 =?utf-8?B?VjIyWktRWDdCQ0JXeW9jSU1OL1dLTHVMYzhvMUJ0aWl3dEppbkJlaThKczFG?=
 =?utf-8?B?NGNBZmYzeWNlODQ1R2RqY0ZjRUI3eTlJQ2tlZlF2dU1idXI5b0RwUG1LdSsw?=
 =?utf-8?B?TGZ0ZUJVeENQcVAxbXljUDF4TlFJeHRjY0xmUHJZdnRMVGJ4elVGUT09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 08a4b8d6-e2d8-4750-3271-08df60275ea3
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 12:30:31.7517
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MK+2BdI708iRniAL1VqlVR3F1saDiTrEkj+yATSup6w6EOg8k9uvoJHekNZLv3yBiZ1MYIBVKdcffd+cBLINDUJImJL3XNoprrGVpU9misU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB18358

SGkgTWFya3VzLA0KDQpUaGFua3MgZm9yIGZlZWRiYWNrLg0KDQo+IC0tLS0tT3JpZ2luYWwgTWVz
c2FnZS0tLS0tDQo+IEZyb206IE1hcmt1cyBFbGZyaW5nIDxNYXJrdXMuRWxmcmluZ0B3ZWIuZGU+
DQo+IFNlbnQ6IDIyIERlY2VtYmVyIDIwMjYgMTE6NDgNCj4gU3ViamVjdDogUmU6IFtQQVRDSCA0
LzZdIHBpbmN0cmw6IHJlbmVzYXM6IHJ6ZzJsOiBBZGQgWFNQSSBvdXRwdXQgZW5hYmxlIGNvbnRy
b2wgZm9yIFJaL0czTA0KPiANCj4g4oCmDQo+ID4gKysrIGIvZHJpdmVycy9waW5jdHJsL3JlbmVz
YXMvcGluY3RybC1yemcybC5jDQo+IOKApg0KPiA+IEBAIC0xNDQ5LDkgKzE1NTUsMjkgQEAgc3Rh
dGljIGludCByemcybF93cml0ZV9vZW4oc3RydWN0IHJ6ZzJsX3BpbmN0cmwNCj4gPiAqcGN0cmws
IHVuc2lnbmVkIGludCBfcGluLCB1OCBvZQ0KPiDigKYNCj4gPiArCQlyYXdfc3Bpbl9sb2NrX2ly
cXNhdmUoJnBjdHJsLT5sb2NrLCBmbGFncyk7DQo+ID4gKwkJdmFsID0gcmVhZGIocGN0cmwtPmJh
c2UgKyB4c3BpX29lbik7DQo+IOKApg0KPiA+ICsJCXdyaXRlYih2YWwsIHBjdHJsLT5iYXNlICsg
eHNwaV9vZW4pOw0KPiA+ICsJCXJhd19zcGluX3VubG9ja19pcnFyZXN0b3JlKCZwY3RybC0+bG9j
aywgZmxhZ3MpOw0KPiDigKYNCj4gDQo+IFVuZGVyIHdoaWNoIGNpcmN1bXN0YW5jZXMgd291bGQg
eW91IGJlY29tZSBpbnRlcmVzdGVkIHRvIGFwcGx5IGEgbWFjcm8gY2FsbCBsaWtlDQo+IOKAnHNj
b3BlZF9ndWFyZChyYXdfc3BpbmxvY2tfaXJxc2F2ZSwgJnBjdHJsLT5sb2NrKeKAnT8NCj4gaHR0
cHM6Ly9lbGl4aXIuYm9vdGxpbi5jb20vbGludXgvdjcuNC1yYzQvc291cmNlL2luY2x1ZGUvbGlu
dXgvc3BpbmxvY2suaCNMNTk0LUw1OTcNCg0KDQpJIHdpbGwgYWRkcmVzcyB0aGlzIGluIG5leHQg
dmVyc2lvbi4NCg0KQ2hlZXJzLA0KQmlqdQ0K

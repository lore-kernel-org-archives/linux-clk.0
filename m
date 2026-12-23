Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.85
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012880;
	b=wCxjDr9N+OhraKriDD81iz/CGw8K4YDfyiuG69pwumKWL2XShkO01WuC5B/1nP2kX7L/
	 +J+mRfKt3vMEfxZTKwCS41gPmf2ofX87sWx8trqEpI9GdUBlacmQ6Gzw8jboAlnGMrWNN
	 BBXBhm4+p3u0gtvERgxq6daCkMGuLrBTqBryCeqiQCBWMRvhchK+nr7GiBv9w75Nx5VzA
	 Uqy7TSYqmvWOtFj6QirkRHtgXeFyHKkCby8z+l/wUNvBi32HRfRtLAGHhZNMTfH5C5Mq3
	 wUAsOWJ700XN2x2FAN2O++764aCadxX11XhDtYFsW4ZoKSoy6NPV1LFHETo2aqEYCkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012880;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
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
	bh=H5UHH0ATpjM/RzjqnRFBdivrVxSJ2ZLM1CVTfKprD2c=;
	b=HIqZ6XCbp0SZKcFi4rJatExCCiXD/tyRXD48zzFkWyPqt21Poi+M+eRllQauTwLETRUj
	 3c+Gbzf5mF3OZm6HDs+OMfwyqGCd1kNveap2DnmKJ5otVsR52qfOm7Hh9ajOaQ+DeD5Rp
	 6Ptsltfq10k9QNA00m3qP7UpaWz9FSjn9XiqircdgRa5+Q+SbhcoCDufWSyanm5W//467
	 Mapdg3gATUL83W1cKhoD0wrNU5+s5udApWiqDrbJIXAdheM41iXG4Aq6uFLJdaLqSjGP/
	 LQ0pQ9zKiPxI3OwXHP38SoWXvUqMcfWxhCXgHwGCiBnoFvlQ2C8FnPZY5S1iFrNT9IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	dkim=pass header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=YRqLhqtb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.85
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022085.outbound.protection.outlook.com [52.101.126.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D23606A31A;
	Wed, 23 Dec 2026 08:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=YRqLhqtb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kRCEXVlguVlzlxGU9j/wOwq2VLfOJWLydSHyAc5NUqN4IryphDp1iEYGVUjk9fqFiNjvCSFQJY2j3/3hAHhhBXwVPAeYyMwl03Bv3gT6pyNDaYkZJ9F0u7p/H29MAViMwgZ0K3PJWAjg6mDIBwrn8cfijf9GgM86KIEm8O572w1hpLSF+j7O+ssk1HOM/b2Ye81m+HjuNmLjWB8AA6lPayXpZPL2kXOUjIhHgiBvLTegLL/0IClRUd3O2aKEi4uFnXssgCqghOcRkiVyKPO8gjkCSzX2a4+RvhMTB8kuTmQOTEYlReQ8JYBMY2ZtFO915JlX/2BA4gj+qG4nts07BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H5UHH0ATpjM/RzjqnRFBdivrVxSJ2ZLM1CVTfKprD2c=;
 b=rtnP8gm+DY9NXwoXlTKyV0Jn6N/mwOPmFGaEHyY6A9DzFjzCvWs68ecL5Va9fyrXdIuZ135o9Z9jJBXROzu8xknek5CVwS38OmVfnfy4EHJ+6rXJ0q6uotWd2sepfSN8gglXbGbuwicbV/m4AQAXGGNfcqoPdueYcSBkCcxGbKP2O9yV7j7G3AsbBR68iXJJrnyX0bhxKhHg9l1JBU9aYFY2W8v+mi9loMHt7SBhILuTK3MOj2J+f9fLFplaFMnyh2YcDxHNFVzlJSU5AbjO7ui93McxbMSmiGvMnUjRkh/Tc1mUe87DLYW1kJRfT0zsWZCO3BbWHlIx1di4jAig0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H5UHH0ATpjM/RzjqnRFBdivrVxSJ2ZLM1CVTfKprD2c=;
 b=YRqLhqtbOg/jANF3rS5jxLw7prz1c6vHP2A/OIE9FSpoY5bJXiPXtQunw8qTRaPQVdxG2qDZqkK/3MuxWB2SebS2uuBG/CTJDc8lsmlHTSLwXiVthT0FDvv+fUmXNVcmiqe17wkps0zKhqfL/O9MlFFvwU8sq0Urct5D7yBZsQvQitdLpkQOKTfi91lZl5iHSa5p3H/77kN5Ix6305J8NKKB8rO8AGk1zjC2GNhtEkqTZFDqMesAy+/kQBqlLs5pjfEOBfa7IImSU7gnRIZwe3uFBNlv0yiR02cwPQPfHg2gF5t5qd+RM0jxGH/f3Jf18Vs+kzv0ATsLrRRXmgYDOQ==
Received: from PUZPR06MB787491.apcprd06.prod.outlook.com
 (2603:1096:301:ca::11) by KL1PR06MB6578.apcprd06.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 08:01:14 +0000
Received: from PUZPR06MB787491.apcprd06.prod.outlook.com
 ([fe80::cb54:55d9:42a2:acac]) by PUZPR06MB787491.apcprd06.prod.outlook.com
 ([fe80::cb54:55d9:42a2:acac%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 08:01:14 +0000
From: Ryan Chen <ryan_chen@aspeedtech.com>
To: "William A. Kennington III" <william@wkennington.com>, Stephen Boyd
	<sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
	<jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
CC: Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, Jacky
 Chou <jacky_chou@aspeedtech.com>, "linux-clk@vger.kernel.org"
	<linux-clk@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-aspeed@lists.ozlabs.org"
	<linux-aspeed@lists.ozlabs.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] dt-bindings: clock: ast2600: Fix PCIe reset definitions
Thread-Topic: [PATCH] dt-bindings: clock: ast2600: Fix PCIe reset definitions
Thread-Index: AQHdkprIIIWAzUks00yox/suTgOpnrdqQWJQ
Date: Wed, 23 Dec 2026 08:01:14 +0000
Message-ID:
 <PUZPR06MB7874916151217A70314D570D9BF227A@PUZPR06MB787491.apcprd06.prod.outlook.com>
References: <20261222205600.1-1-william@wkennington.com>
In-Reply-To: <20261222205600.1-1-william@wkennington.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: PUZPR06MB787491:EE_|KL1PR06MB6578:EE_
x-ms-publictraffictype: Email
client-request-id: 09c58239-cf3c-4e60-8a31-08b3aa814ba5
request-id: 2d197f17-8801-475b-f123-08df60caeaa5
x-ms-office365-filtering-correlation-id: 2d197f17-8801-475b-f123-08df60caeaa5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|1800799024|366016|376014|23010399003|38070700021|22082099003|18002099003|10067099003|56012099006|261026140227099003|261102123227099003|261028144727099003|261026121527099003|261022105027099003|261009223027099003|261021121427099003|261021135927099003|261009221227099003|261021123027099003|3023799007;
x-microsoft-antispam-message-info:
 J4OKE4W1JLS9k1IuO+obxS5Qsdp0tnjGEy1AgEJsirYBRRj9uj7y5fl8NYSNv7B8h7XJfyqfjvm6KhT5QWt3x/t982lwaNWlrzkBikgbywhQtj+lFqn18FklB60Z1PUJ8/aDSQyObX3W4thSj/MJa5HAA59o6ExPFZcsgClACR9idoOzHdt7KUKXnW101qzwg0SVSO6psrN1CWZiwc+K43BssCJ8AL2HGZJSbMLpWHLp260qU0acGloj85SXzaCe4a7vz16HkieCIfPKD9ZBX/PkaBXXfBo8LqK79MNODfasxC2H1xK3HFRIeCjEeNTQNpcUkNEY9r1KWk41AE5mj7Aggbx10HBsuuqzIz7mgDkBFlWc1J7UoO2MYX+FPjRSfmodYiRiNAJ3urfjodrj5Z28aJ2cDRqp2esRDBAyCRaIyHwtCm2gficE+Sr4oshwrxR1TNGVNZO7OEUqRVZsItQkUiX5kAwmsYXTo1gshTp7+RMPTayPtOZECM5dlIeguc0JcgjkEseeHVh6VomJiVpWrbyKCrsijW1WKzuSSSb+s0UP7lYd5BC9KQzm6JnhXSqTLzU9V/a4nhsAZWPv1aKqk0UWw81bqv6AahfkNZ0G7mcE3CSIXU2vesY1gCJdFuXXBSIdX1Cl/SZ9CNHfN/GMSHfXEjOjX6o8j0gBDQNVGZ/NgIAjqYmo8mp7apicC8krAWn0CcRmGTmDDOklemviApHR/OIT6dbVKYrHXOw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(366016)(376014)(23010399003)(38070700021)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021135927099003)(261009221227099003)(261021123027099003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VTJFdUE1b3NzQmo4NFFNOFRvRUJxUHcvUHRJa01iRUxBUWh3dmFvcWhmcGhW?=
 =?utf-8?B?K29haHFXNlVubzVoaHNmZ1NLdlUyV3VsVS9ydjRVMUpmWHQ2VURweHgyQnpv?=
 =?utf-8?B?YXl6NXJTcFNMMVRRT000Z2lKWHQ0ek81RUtsRHdpbkMwTmd2aG1ma25nQ0xL?=
 =?utf-8?B?bFhTM3hickJqRmZzVDRId2l5U3FEWGtETkZOZk92anVPaXRsWHJ3MnNoaGVK?=
 =?utf-8?B?S1BXUmxPNXp2Qm9TU2tjeWE4a0ZWdzFoS3pNSDE1dURLaUx2eStBeWZqWE1r?=
 =?utf-8?B?MGZlZTlrZGc4bkN2N2dHU3R3RjFYaDdHdVNydHhCdHluemc3WmEzRXNEL2xw?=
 =?utf-8?B?Q3QrRWtJeEl2NEpiN29sblhMbmNHY05KdWhvdDZJZFVteThURUxDM2FxczNu?=
 =?utf-8?B?ajdqVDdYalI0UDBUeXhMN1ZxR0ZNQ2FIUTcyTzRYNERXWDVDOWc2anp0TUlK?=
 =?utf-8?B?WVFSSmtBT3czWmtsVDVVRWs0YXRoYlROVnZRSVJNRzYwRGtBaHcwSGd2bzJv?=
 =?utf-8?B?WFBsdlR5R25jbzNSc2tIa1dWWkJyK1h6dHkrNDBlQXlqOXdiUUVoaWphMU03?=
 =?utf-8?B?TTBRLzd1WTdjT3BhWGVlVXpxcnpQZVB4eEJvdTk2SUhFVExxaDVZTHdYYUFE?=
 =?utf-8?B?RWp0RkloWXN6UzJQK1A2OEkzZjY5bGtldjRlU01IeVlaS3BCaXY4TTM3dG9x?=
 =?utf-8?B?MHQ1NHk4eUhLVHJ5UzBldmkxeW9LUUlhSjNGTXo3SE5sdGk1cFpVRElhcU9Y?=
 =?utf-8?B?WXdnMnd0SllpSG0xSHcvU0NZOGNSdnNueUYrMXpURkk2ckdXNllUc0dBdFVv?=
 =?utf-8?B?OUx5ZTRmOHlMOHZhbW45SEhPcUt2UDBFWXRZeEhwRThwbDNDTDZmaU54Uktv?=
 =?utf-8?B?cVVqSXFIQ1g2Z0ZmZ2h5SDBDMG9Velo3SGlzaVFqeW9rZVhnTWRsSldSeEQv?=
 =?utf-8?B?RHBhTGNXK1BqdEFNTjBHVkkyd3ozU1p1V25NUTBKU1gyeVUreW1rMFBKZ2tX?=
 =?utf-8?B?WVJRWlFGdlVKOU14dWo4bFdDQjZ1b1lOTy9yd3JRWXlpQlU5d3pzVG4wTUt3?=
 =?utf-8?B?Wm1MWEVWNHpVTmp6M1ROYkhrVXd2V0hQZU5mSEpFWHgzSDBmclBzYXQwQng1?=
 =?utf-8?B?NkVvaVV1cjJWQ0xhOERnTDFMRGJzMW9KQkZlUU5tQUF0b0JMRVRmOCsvR2xG?=
 =?utf-8?B?N0xWTGJiSktuM1pFczVRVC96aE1ObXExbER5Uy9zOFg5Tm5GMFVvOEpUYWhx?=
 =?utf-8?B?ZFlIZWhBR0s4MXJWVElTd2RLREpUWmE1R2dxVmFkSUptN0FHbi9iVkd6aGVx?=
 =?utf-8?B?QldpY3NwUmFjU2VvU0Z2b1dnZUpuS3o2Y2Nxb084VUVTcWJJcE1HelJIa2lS?=
 =?utf-8?B?V3lhYVV0bFlxRXZyblM3NFdoWU5wRmtoVXY4eWRDSFFlMTU1eTY1ODNlbE95?=
 =?utf-8?B?Nk9TWm9IQ0F5VE0zU2M1dUVYcng2dm5MYlViQmxIRkdOdWk3VHNkWi95cDIw?=
 =?utf-8?B?STEwNVdlWGgyOFVlRTRJOUd5S0dtNEEzSUFmME4xTFlpb2xybDMwNXh3REZJ?=
 =?utf-8?B?RUFWMUZGcnJIVWlVVE9WR2d3YkFYMDRrQ2dlajZkdGZZdDY3a01DVUVvVi8y?=
 =?utf-8?B?cVBzdGkraFJOcVNyb1Z4SHc2UXE2OHBDMGNuZFJLL29VSkJPTDJPMWpUMk0y?=
 =?utf-8?B?YkRZTXp4YlR2aGc4anY2amNzT2dOSGRkRG5mZTF6c3RiQmNxdlBYZmVPSmxM?=
 =?utf-8?B?cVpKZ2M4bmNKaHlOakFqeTJ4N2o3UXllcmdoam5GTXVpR0Z3eFNkWHpJa05V?=
 =?utf-8?B?ZjN5VlNVZHlRM3plaiswNGRkTklLdmJTREZnY2dKS0hVV1d3QmdwejBjYXhL?=
 =?utf-8?B?VndZTGRlQ0V3M3gwYU1zVTd3OGF4N2l1UjhGeUNCdzg0K3dDYk9GblFYRVVi?=
 =?utf-8?B?RmcvVUdYcGxrbkI0MjNBOHV3bTNaeDBHSVFGZnhtSFlyNG9xY3pUbXJmcldZ?=
 =?utf-8?B?aGNkYURBdkM0TlFRbG9RVGY5NWJmdCtnVlNvSjE1M3RVYVFxdFIwR0N3OUhM?=
 =?utf-8?B?UkFvclFlYlNLdU1IaHVINmZwMDZEdGdGT093ejF5dzBDSDR6SFBndmZIVUw3?=
 =?utf-8?B?TmlEWWVrMEFPbDNud1RWZ2t2aFlxalJRMGJBWXpQOUtpU2E5TnhYNStMS0dD?=
 =?utf-8?B?Q3NqU3hNU05YczZyd0N3ajh3OXhtbnNyRzRYaTNFL0djdllvcUMyWFJQeSts?=
 =?utf-8?B?TnVCTXY3ZVUzOS9Ha21nc0RxeFVGVEd6YjJ6N0xQQkJDU2dYUndDK3hnODhE?=
 =?utf-8?B?OG8yOWdmSnF6bzJobkMybEc4ZStoVnJlb0M1cnhjT2ZIeExiNWpnQT09?=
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
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PUZPR06MB787491.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d197f17-8801-475b-f123-08df60caeaa5
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 08:01:14.6122
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FGPwNuRNVLWguIkpxdyS0sn97xNX8bMMOtlRK+dfJ6/5KeAn5xYOvKfbu1h05Mc/yM2mhV5VLtkUXCVd7qJGTS3xefnYYg+nxlhtIfJcU4A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR06MB6578

PiBTdWJqZWN0OiBbUEFUQ0hdIGR0LWJpbmRpbmdzOiBjbG9jazogYXN0MjYwMDogRml4IFBDSWUg
cmVzZXQgZGVmaW5pdGlvbnMNCj4gDQo+IEFjY29yZGluZyB0byB0aGUgQVNUMjYwMCBkYXRhc2hl
ZXQgKFNDVTA0MCBSZXNldCBDb250cm9sIFNldCBSZWdpc3RlciAjMSksDQo+IHRoZSBQQ0llIHJl
c2V0IG91dHB1dCBhbmQgb3V0cHV0LWVuYWJsZSBiaXQgYXNzaWdubWVudHMgYXJlOg0KPiAgIC0g
Yml0IDIxOiBQQ0llIGRldmljZSBQRVJTVCMgb3V0cHV0IGVuYWJsZSAoYWN0aXZlLWhpZ2ggT0Up
DQo+ICAgLSBiaXQgMjA6IFBDSWUgZGV2aWNlIFBFUlNUIyBvdXRwdXQgY29udHJvbA0KPiAgIC0g
Yml0IDE5OiBQQ0llIFJDIFNTUFJTVCMgb3V0cHV0IGVuYWJsZSAoYWN0aXZlLWhpZ2ggT0UpDQo+
ICAgLSBiaXQgMTg6IFBDSWUgUkMgU1NQUlNUIyBvdXRwdXQgY29udHJvbA0KPiANCj4gQ29tbWl0
IGQzZDA0ZjZjMzMwYSAoImNsazogQWRkIHN1cHBvcnQgZm9yIEFTVDI2MDAgU29DIikgc3dhcHBl
ZCB0aGUNCj4gb3V0cHV0LWNvbnRyb2wgKCpfTykgYW5kIG91dHB1dC1lbmFibGUgKCpfT0VOKSBi
aXQgbnVtYmVycyBhbmQgbmFtZWQgdGhlDQo+IGFjdGl2ZS1oaWdoIG91dHB1dC1lbmFibGUgYml0
cyAqX09FTi4NCj4gZHJpdmVycy9waW5jdHJsL2FzcGVlZC9waW5jdHJsLWFzcGVlZC1nNi5jIGFs
cmVhZHkgcHJvZ3JhbXMgU0NVMDQwIGJpdCAxOSBhcw0KPiB0aGUgUENJRVJDMSBvdXRwdXQtZW5h
YmxlIGJpdCwgd2hpbGUNCj4gRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BjaS9h
c3BlZWQsYXN0MjYwMC1wY2llLnlhbWwgdXNlcw0KPiBBU1BFRURfUkVTRVRfUENJRV9SQ19PIGZv
ciBQRVJTVCMgcmVzZXQgY29udHJvbC4gV2l0aCB0aGUgc3dhcHBlZCB2YWx1ZXMsDQo+IGFueSBE
VFMgcmVmZXJlbmNpbmcgQVNQRUVEX1JFU0VUX1BDSUVfUkNfTyAoMTkpIHRvZ2dsZXMgdGhlIHBp
bm11eA0KPiBvdXRwdXQtZW5hYmxlIGJpdCBpbnN0ZWFkIG9mIHRoZSByZXNldCBvdXRwdXQgYml0
ICgxOCksIGJyZWFraW5nIFBDSWUgUkMgcmVzZXQgb24NCj4gaGFyZHdhcmUuDQo+IA0KPiBGaXgg
dGhlIGJpdCBudW1iZXJzIGZvciBBU1BFRURfUkVTRVRfUENJRV9ERVZfTyAoMjApIGFuZA0KPiBB
U1BFRURfUkVTRVRfUENJRV9SQ19PICgxOCksIGFuZCByZXBsYWNlIHRoZSBtaXNuYW1lZCAqX09F
TiBtYWNyb3MNCj4gd2l0aCBhY3RpdmUtaGlnaCBBU1BFRURfUkVTRVRfUENJRV9ERVZfT0UgKDIx
KSBhbmQNCj4gQVNQRUVEX1JFU0VUX1BDSUVfUkNfT0UgKDE5KS4NCj4gDQo+IEFCSSBpbXBhY3Qg
cmF0aW9uYWxlOg0KPiAtIFByZS1jb21waWxlZCBiaW5hcnkgRFRCcyBhcmUgdW5hZmZlY3RlZCBi
ZWNhdXNlDQo+ICAgZHJpdmVycy9jbGsvYXNwZWVkL2Nsay1hc3QyNjAwLmMgbWFwcyBudW1lcmlj
IHJlc2V0IElEcyBkaXJlY3RseSAxOjENCj4gICB0byBTQ1UwNDAgYml0cyB3aXRob3V0IHJlZmVy
ZW5jaW5nIHRoZXNlIG1hY3Jvcy4NCj4gLSBObyBpbi10cmVlIERUUyBvciBDIGRyaXZlciBjdXJy
ZW50bHkgcmVmZXJlbmNlcyB0aGVzZSBmb3VyIG1hY3Jvcy4NCj4gLSBFeHRlcm5hbCBvciBvdXQt
b2YtdHJlZSBEVFMgZmlsZXMgcmVidWlsZGluZyBhZ2FpbnN0IHRoaXMgaGVhZGVyIHRoYXQNCj4g
ICByZWZlcmVuY2VkICpfTyBmb3IgUEVSU1QjIHByZXZpb3VzbHkgY29tcGlsZWQgdGhlIHdyb25n
IGhhcmR3YXJlIGJpdA0KPiAgIChPRSBpbnN0ZWFkIG9mIHJlc2V0IG91dHB1dCkgYW5kIGFyZSBm
aXhlZCBieSB0aGUgY29ycmVjdGVkIG51bWJlcmluZy4NCj4gLSBUaGUgKl9PRU4gbmFtZXMgYXJl
IGludGVudGlvbmFsbHkgcmVtb3ZlZCByYXRoZXIgdGhhbiByZXRhaW5lZCBhcw0KPiAgIGFsaWFz
ZXMgZm9yIGJpdHMgMjEvMTk6IGFsaWFzaW5nICpfT0VOIHRvIGZsaXBwZWQgbnVtZXJpYyB2YWx1
ZXMgd291bGQNCj4gICBzaWxlbnRseSBicmVhayBhbnkgb3V0LW9mLXRyZWUgRFRTIHRoYXQgd29y
a2VkIGFyb3VuZCB0aGUgc3dhcHBlZCAyMDE5DQo+ICAgaGVhZGVyIHZpYSAqX09FTiAoMjAvMTgp
LCB3aGVyZWFzIHJlbW92YWwgZm9yY2VzIGEgbG91ZCBjb21waWxlLXRpbWUNCj4gICBlcnJvciBz
byBhZmZlY3RlZCBjb25zdW1lcnMgYXJlIGF1ZGl0ZWQuDQo+IA0KPiBUZXN0ZWQgb24gcmVhbCBB
c3BlZWQgQVNUMjYwMCBoYXJkd2FyZSB3aXRoIFBDSWUgcm9vdCBjb21wbGV4IGVuYWJsZWQ6DQo+
IHZlcmlmaWVkIGxpdmUgRFQgcmVzZXQgY2VsbHMgKDE4LzIwKSwgUENJZSBSQyBsaW5rIHVwLCBh
bmQgZG93bnN0cmVhbSBOSUMgdHJhZmZpYw0KPiBwYXNzaW5nIHdpdGggMCBlcnJvcnMuDQo+IA0K
PiBGaXhlczogZDNkMDRmNmMzMzBhICgiY2xrOiBBZGQgc3VwcG9ydCBmb3IgQVNUMjYwMCBTb0Mi
KQ0KPiBTaWduZWQtb2ZmLWJ5OiBXaWxsaWFtIEEuIEtlbm5pbmd0b24gSUlJIDx3aWxsaWFtQHdr
ZW5uaW5ndG9uLmNvbT4NCg0KUmV2aWV3ZWQtYnk6IFJ5YW4gQ2hlbiA8cnlhbl9jaGVuQGFzcGVl
ZHRlY2guY29tPg0KDQo+IC0tLQ0KPiAgaW5jbHVkZS9kdC1iaW5kaW5ncy9jbG9jay9hc3QyNjAw
LWNsb2NrLmggfCA4ICsrKystLS0tDQo+ICAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCsp
LCA0IGRlbGV0aW9ucygtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZHQtYmluZGluZ3Mv
Y2xvY2svYXN0MjYwMC1jbG9jay5oDQo+IGIvaW5jbHVkZS9kdC1iaW5kaW5ncy9jbG9jay9hc3Qy
NjAwLWNsb2NrLmgNCj4gaW5kZXggZjYwZmZmMjYxMTMwZS4uMjYyYjk4YTVhODY5ZSAxMDA2NDQN
Cj4gLS0tIGEvaW5jbHVkZS9kdC1iaW5kaW5ncy9jbG9jay9hc3QyNjAwLWNsb2NrLmgNCj4gKysr
IGIvaW5jbHVkZS9kdC1iaW5kaW5ncy9jbG9jay9hc3QyNjAwLWNsb2NrLmgNCj4gQEAgLTExOCwx
MCArMTE4LDEwIEBADQo+ICAjZGVmaW5lIEFTUEVFRF9SRVNFVF9ERVZfTUNUUAkJMjQNCj4gICNk
ZWZpbmUgQVNQRUVEX1JFU0VUX1JDX01DVFAJCTIzDQo+ICAjZGVmaW5lIEFTUEVFRF9SRVNFVF9K
VEFHX01BU1RFUgkyMg0KPiAtI2RlZmluZSBBU1BFRURfUkVTRVRfUENJRV9ERVZfTwkJMjENCj4g
LSNkZWZpbmUgQVNQRUVEX1JFU0VUX1BDSUVfREVWX09FTgkyMA0KPiAtI2RlZmluZSBBU1BFRURf
UkVTRVRfUENJRV9SQ19PCQkxOQ0KPiAtI2RlZmluZSBBU1BFRURfUkVTRVRfUENJRV9SQ19PRU4J
MTgNCj4gKyNkZWZpbmUgQVNQRUVEX1JFU0VUX1BDSUVfREVWX09FCTIxDQo+ICsjZGVmaW5lIEFT
UEVFRF9SRVNFVF9QQ0lFX0RFVl9PCQkyMA0KPiArI2RlZmluZSBBU1BFRURfUkVTRVRfUENJRV9S
Q19PRQkJMTkNCj4gKyNkZWZpbmUgQVNQRUVEX1JFU0VUX1BDSUVfUkNfTwkJMTgNCj4gICNkZWZp
bmUgQVNQRUVEX1JFU0VUX01BQzIJCTEyDQo+ICAjZGVmaW5lIEFTUEVFRF9SRVNFVF9NQUMxCQkx
MQ0KPiAgI2RlZmluZSBBU1BFRURfUkVTRVRfUENJX0RQCQk1DQo+IA0KPiBiYXNlLWNvbW1pdDog
YzkxMmMwYzk2M2RlOGNmZDU2MWRlMmY3NzExYTA2ZWIzYTYyM2Y2Yw0KPiAtLQ0KPiAyLjQ3LjAN
Cg==

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798527014;
	b=ZIxThY1EsDDUTz9unPGMzeVLTQbgmFCLY3cvrau4Inj5dXtEDT0k8o87eLvP2+M+ox8d
	 fIyXonM/cURfJ3ZjrkvtAhRjwQgdG5uNzNq3qlMJrgOrOD8TmvbDF9bYtjkB8k7ojUcgY
	 1NXtRFmToYxf1mO8ldNABTokNBren7XtCYy+2Z/ADydbsLgoFE6Ydq2qHcemQkEQHwh13
	 1SIZsqlFWiAqEqnYX/HbgDeBCOecY6IKIqdmJVcPYocxzHjHAg7OfOat6EYNcg5G+KFhC
	 gksLL1JRO3VZ1hS0BUn3jqlZYePggD/gwTEjcXKVotnHp6e+fS6WZH4f6EvFWkC2MSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527014;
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
	bh=ZQWczLLQp3jwI/VcbG7KtMmR6hbUV8LaIgvQUg80y50=;
	b=dx/+mKWgiGNoZsHSxFde8w2CWwO7fytunye/96di+SQ/FmUxHEILe2n4+BzINZCTh6iJ
	 UhFL7X7Bwg6AZp6X9zHhRw8hbNaRBHx1pvn/8Ttz66g71Aw4HSeVGGFT2n2Nrx4DX1er2
	 VXUGj5vtlySRq5MLD+Wo4mPB8kTUVw5XsHcsYlHZUVgcn8BOG+G9D4LEsBLHdpVF87LvV
	 /HrRqpvl6TLrAzXrO+Ip59+S5eJgPY+LLbcutINNyy00p7YjClojmmAJXHTUnuLSWBlmV
	 XlKylI5CFDGcLrahG6Qqo4MyN3DOOaBr/6J8CrPvgKv/s1CbblCx+XuX4LxIQkax8XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	dkim=pass header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=GxPQoSH9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.138
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023138.outbound.protection.outlook.com [52.101.127.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0E9606A31F;
	Tue, 29 Dec 2026 06:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA0E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=GxPQoSH9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NQ+1gpXUM2/h4sKbK/Nm5vlYmu/axQa4ZQ6Fk6BVfH2r2Gsq+QAWgllYw1MkD46L3EcUoiLr7Tjmg3nRQSeVGAaD4SZNOmV8qeZerD7CYXzX4ylwRZrfa8B/B5xFOGgQIjTmtEJjg2lTVo5QXOAlMxmT9KVQOiaMRFIBMSehE3LlCA4ZvgDxTaL1HWc05TID+fG6dADW7+skLb3KdtoC3VrN2X5uS+gXafTSX2B04FBq1sthmfyebZQMMu5+tztUjYaDKjhkpWD4Ku64tJASK4JUZzW2UJWWs9ZhwWvgRxcZFaUPnto14Xz5+EnSfoNvqFY8DiNXyN+UIPXvuaR+GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZQWczLLQp3jwI/VcbG7KtMmR6hbUV8LaIgvQUg80y50=;
 b=HHfPeYYOntOGcTovZTi0GscKrulqAvaav5cZet3UslQLM/68e3WqSk9FC7w0vzzF5vT/HmD8izksNTI49YB30/N44PzZZK5fanTAXzTwP3/JYMWimOM4iM3+E/A3fubsHKW6VaymDGRSxJoAg0qBlha/oJxwCpEqAJ+kGGwqwXiQcX2zDnjTIkGsXmwLu+HrZsC9JOdKuwcBTIISGT3/zeNWM05JQEQ98dE2xtFKDrZVyuNufJ6orp6awXwbUdEmsNar23SZk4P9lKAi5Vtt7sMvsSDNvv7UTfsiAqMr3j1YuxXA35bac1sm140x8zn6Nb87XLFmQkDOEivNIgVo/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZQWczLLQp3jwI/VcbG7KtMmR6hbUV8LaIgvQUg80y50=;
 b=GxPQoSH9PwXGI2QXQY9PSNvcd3ZLXWOtEuCtd8gnXZfQgoAafIlhVpRxSiA1/r77UKc4ao8wAJ9GyF4VO82++KOkZVf3U8244fet2HB0Pk9tPDz9uH+kp6VQVa7SoVGuObdIB3x9jbjbEd3u2Tg6Mjj0nxslVErQ4vPzmE3G6XH1l56NTbB9w7jOjlw0XXuI1OX50816Hu3elbDVkDKjBC3CQKzxGbqF29Dg7rwjMCZqQSxxgm1aSbEKV+RrstEddiIkAillp5sZL4NN0dc5M+HLhfYGfHKrau5HmC/WKXKMs8x+prypj25VbIflW31P572WBjlhYgAjblJ84bAelA==
Received: from SEZPR06MB709648.apcprd06.prod.outlook.com (2603:1096:101:27::7)
 by TYZPR06MB7316.apcprd06.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 06:50:09 +0000
Received: from SEZPR06MB709648.apcprd06.prod.outlook.com
 ([fe80::f66c:3cf9:99f4:57f8]) by SEZPR06MB709648.apcprd06.prod.outlook.com
 ([fe80::f66c:3cf9:99f4:57f8%5]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 06:50:09 +0000
From: Ryan Chen <ryan_chen@aspeedtech.com>
To: "William A. Kennington III" <william@wkennington.com>, Stephen Boyd
	<sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
	<jbrunet+clk@baylibre.com>
CC: Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, Tan
 Siewert <tan.siewert@9elements.com>, Jacky Chou <jacky_chou@aspeedtech.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, "linux-clk@vger.kernel.org"
	<linux-clk@vger.kernel.org>, "linux-aspeed@lists.ozlabs.org"
	<linux-aspeed@lists.ozlabs.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2] clk: aspeed: ast2600: Fix swapped PCIe reset bit
 mapping
Thread-Topic: [PATCH v2] clk: aspeed: ast2600: Fix swapped PCIe reset bit
 mapping
Thread-Index: AQHdl0hwcwQDhTeHjEW+u3U+mreoZrdzksNQ
Date: Tue, 29 Dec 2026 06:50:09 +0000
Message-ID:
 <SEZPR06MB709648478AAEF5F20DECB982E0F221A@SEZPR06MB709648.apcprd06.prod.outlook.com>
References: <20261229035523.2429806-1-william@wkennington.com>
In-Reply-To: <20261229035523.2429806-1-william@wkennington.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEZPR06MB709648:EE_|TYZPR06MB7316:EE_
x-ms-publictraffictype: Email
client-request-id: 4258db72-0cd8-4bf9-8047-75af147894c1
request-id: d5f1aa68-e93d-4615-3d97-08df6577fac9
x-ms-office365-filtering-correlation-id: d5f1aa68-e93d-4615-3d97-08df6577fac9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|261223233116899003|366016|1800799024|23010399003|56012099006|3023799007|38070700021|22082099003|18002099003|261022075727099003|261021123027099003|261028144727099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|261021121427099003|261009221227099003|261021135927099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 n//e42SoDQBy54gpW7JmdUQSBkgz78Gpma6xDjlVFLCF6umkNMyH5od8GIMMmMJV8HdP/1ai2VH+rF7O/66Nbm6BsYYbuCaOwmCKSVjh+q/dnhKUc6RaRD6F0c17yt86rhxoBupL0u6tuWPoAfsgDJ7nahkwS0PCRvOvK9zx6ys0bMI+yqhB9P31wG/cx34c22VCkPgdLJD8tlPxMbuQxcrv6sFA/YXnnSkZV8Yo7mWKQiSqgvKVs7Lr5gJsMYnyo3AFHM2xoG69eyF/f3qLk9tpOggrb5VNUcqKSTNs1NsP7EY4U7Dvx9Qbp+Yg7RUv+FEerh0oCldTFf4XlAJ34Kk1LrMpMzdER78ksITbLvGE2lvaLjRX9szEt3pBWkFuLgaN2bRQeUKDBjMF4O/APxRxYuRIq1SLtp9AJOwfTD2fFXK4pV/f6gNzPwazvALQkOZrY9ZlmMFMCpNVu5mSZUp1u478xpq+6tIBWgw3euhdQnBVLCiQFlg9pALk2rPHrice6ed1ZSBlrThLlmx/ZVkIPojpeFVpWiS9aCkQqMXFTdwsHvGLgA6bWFQ4jaVCl9Rnt9oXgyphgGO2pWMh461K6D9sXzLx74nUz53AdzHvv7DcZSPw6bIWEJmnh7mhJ//MWuRqs271m+rzgSU5Nl+ZQh0Sx98AdkTCUSeI3VM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(261223233116899003)(366016)(1800799024)(23010399003)(56012099006)(3023799007)(38070700021)(22082099003)(18002099003)(261022075727099003)(261021123027099003)(261028144727099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(261021121427099003)(261009221227099003)(261021135927099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?7cFaIhapq59H7iIg+9pIRSMDqeuOJso0Hf8DJCvd2smbzcTvfaH5kEuxzbMH?=
 =?us-ascii?Q?RrV4bEP0Hw9b6l1/d7PhETW6wukQYhMOk0U7EuIF6e2tPTYHpQXK0EKbT0Et?=
 =?us-ascii?Q?3JzA473SSU1s2tMO8cS9vNU6rPOe/XC6qvZ+xGvT7uqMpqbcjczB6icHcWS2?=
 =?us-ascii?Q?d/Ik0bHf11Jm/gemBmSWRdAqkMFfx5Rxe3QHfOG8wjEBneJsomTlcbj7Ey+U?=
 =?us-ascii?Q?3L9o5hqtimTxuL0ESM5YBETNRzGxrsSm/obixxRgk8VcW8rf4tqoaNA9CCG7?=
 =?us-ascii?Q?pbGjggGoO8TxNCT6IydW6mRCOFkm1Vmytb/Q3mvl4sBEYad+QzYT0ABCarzK?=
 =?us-ascii?Q?rnwbafeytF2VTL/des9YRbPqq3uSBxsgDUksbtemUp2B5mPJLDdkxWiy6G2V?=
 =?us-ascii?Q?fKvkoKuTP90TT306KoBpt/B2fc8F9CHjcRllkmW8D8U5X1QVV30IljpVsrpl?=
 =?us-ascii?Q?1OXwEqrdd1FwsIX/8MdT283LLD8jtY33p3u9MNSNdwnPjo3XJLtBnp9wgy/x?=
 =?us-ascii?Q?MnV6Nc//i4/X8JmraxgOtN8ZpN03NKKAbbBvefKIDiPQ8k4X3U+ujn7LkSS5?=
 =?us-ascii?Q?rKmhpOYY7Ct4gfAzORJD8EsXvbUYmnoXktE2etr/E+xaQZ+xKRs3ZtdRc+Ps?=
 =?us-ascii?Q?5lgnVlw3zXAWIb/5H4uzKoWNlw0u0ipEOMbYiEMs9k1dNIGa2h4r2ASBEP6H?=
 =?us-ascii?Q?mTsOyruFMrpoKtMGIwcDzI3ayMX6sIQsTWaV2eQxDeIovCpKhl4Ama2Wbzxm?=
 =?us-ascii?Q?ey3bFDbejmXk6FLxquvyBmKsBR+USsDxFUyh/LGATPhDkJsbJFiN1P8gdbNJ?=
 =?us-ascii?Q?XqhscSjs+zt58JLmdELVGhlXFFiWH9EkHRUjnad3mrn8Th0rzMOrLFvsfwhe?=
 =?us-ascii?Q?56t6p3orskP3w4rjrRMYeHdlhdbBpB3WE2O0ACdxIvPnVHGg6Na7ddTI0tNI?=
 =?us-ascii?Q?2QagbmO77HKWLFLc/Bf5QvF+F5cWDbfVyLMPDkPFchcIxIDJA3GrCfgbRRNF?=
 =?us-ascii?Q?pqbtX/0n3Z8ZzI+3NDU1CWvBjG3yQ9sUbyoBzUTXZORHlvQj6vXlFnFhKRCE?=
 =?us-ascii?Q?s6L5N8J1Myi3IQEjnLfombcoHWOKgYWsDFP8HH1QVjUuhB8HQFZ2kP3h/Zi+?=
 =?us-ascii?Q?oCbIIHjFHTCna52Pl+jL6BJU6yALR7idfO/DNOwSTJE+imnA//stuLt2iRRN?=
 =?us-ascii?Q?m3j3OktRD6wiUVB8Qv4ZOTuYVV8enBwo3qXIzscQFrmSvzMlhbs3pN1Ze6SW?=
 =?us-ascii?Q?S5kobL/HyQnsmi+v2x2JWzm1wwfj1hMxzG/zZ1w3YRButGvmQFtOHuBrZMTU?=
 =?us-ascii?Q?b/R3N1ISPvUwm1Ny1n45OcDoatfvbI1+HOvn0okUWpJ5edMFUJp1IXH4ABAy?=
 =?us-ascii?Q?hIMBYM82T1fLi2GavKUOm6cYxZYAu1Hps8hDo4DV4srMPMQFuNfWNLSU95EM?=
 =?us-ascii?Q?VWnexlaV7qqx4eB2MVkRnFHmIz2eLRpS63IK+UDs9l5uNNbWArcG8zzytlB5?=
 =?us-ascii?Q?3sgi2Ze6cEOs/Ck+7xJshbgycnnZKa0iq4kIr1ciAuUHFmJB7nTDN6z3gPQg?=
 =?us-ascii?Q?r/5YpHetP4q+iljjWJ9bf7Mow65xZ/146Gg4Dba0vK2Hr0SYJ9c5vaN5uYIs?=
 =?us-ascii?Q?5aJVvGKIBlxv0xZLNB0+twElL+B+FpXg+CCgLxLYjK6M2HRq4k7J1dls5UhK?=
 =?us-ascii?Q?jspoXdnXh8TeSa9vue0CC3MeYHjJp8N+A+lAbzJiPKmq/MKg/7NdCYaoibET?=
 =?us-ascii?Q?FsXQAu4yew=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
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
X-MS-Exchange-CrossTenant-AuthSource: SEZPR06MB709648.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5f1aa68-e93d-4615-3d97-08df6577fac9
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 06:50:09.2643
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: y6/CZZZyxOe839E+GNvAbdRBAQvuXM7YQn7MMyff6RT5CUGLMmMoUuiGNJcSBaOkFG8DyOl3f/YZIgb4bDVAoQ09JKToR/VbnctW98stVqw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR06MB7316

> Subject: [PATCH v2] clk: aspeed: ast2600: Fix swapped PCIe reset bit mapp=
ing
>=20
> In the AST2600 SCU040 Reset Control Set Register #1, the PCIe reset outpu=
t
> and output-enable bits are:
>   - bit 21: PCIe device PERST# output enable (active-high)
>   - bit 20: PCIe device PERST# output control
>   - bit 19: PCIe RC SSPRST# output enable (active-high)
>   - bit 18: PCIe RC SSPRST# output control
>=20
> Commit d3d04f6c330a ("clk: Add support for AST2600 SoC") swapped the
> output-control (*_O) and output-enable (*_OEN) IDs in
> include/dt-bindings/clock/ast2600-clock.h (21/20 and 19/18) while
> clk-ast2600.c mapped reset IDs directly 1:1 to SCU040 bits. As a result, =
a DT
> referencing ASPEED_RESET_PCIE_RC_O (19) as documented in
> Documentation/devicetree/bindings/pci/aspeed,ast2600-pcie.yaml toggles bi=
t
> 19, which drivers/pinctrl/aspeed/pinctrl-aspeed-g6.c already uses as the
> PCIERC1 output-enable bit, instead of the reset output bit 18.
>=20
> Translate the four swapped PCIe reset IDs in clk-ast2600.c so the existin=
g
> ast2600-clock.h values remain intact as DT binding ABI, matching clk-aspe=
ed.c
> and reset-aspeed.c where reset IDs are mapped to hardware bits in the dri=
ver.
> Keep the existing *_OEN macro names unchanged for ABI compatibility even
> though SCU040 bits 19 and 21 are active-high output-enable bits, and tran=
slate
> both pairs so no two IDs alias the same register bit.
>=20
> Tooling disclosure: Analysis, patch drafting, and changelog text were ass=
isted
> by Gemini and reviewed by the submitter.
>=20
> Fixes: d3d04f6c330a ("clk: Add support for AST2600 SoC")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
> Changes in v2:
> - Leave include/dt-bindings/clock/ast2600-clock.h untouched (preserving
>   DT binding ABI and dropping the *_OEN -> *_OE rename) and remap the
>   four PCIe reset IDs in drivers/clk/aspeed/clk-ast2600.c instead, per
>   Krzysztof Kozlowski.
> - Dropped Ryan Chen's Reviewed-by from v1 since the fix moved from the
>   binding header to the driver.
> - Added tooling disclosure per Documentation/process/generated-content.rs=
t.
> - Note for downstream trees (and stable backports): Aspeed's SDK tree
>   carries a downstream header swap (commit 77459a9770ff); trees with that
>   change must drop it and rebuild DTBs against mainline ast2600-clock.h
>   to avoid double-swapping.
> - Note on merge context: this shares one adjacent context line in
>   aspeed_g6_reset_deassert() with the pending patch "[PATCH v2] clk:
>   aspeed: Add dummy read after reset deassert and clock ungate" (merges
>   cleanly with git am -3).
>=20
> v1: https://lore.kernel.org/r/20261222205600.1-1-william@wkennington.com
>=20
> Testing:
> - Compiled drivers/clk/aspeed/clk-ast2600.o with W=3D1 KCFLAGS=3D-Werror =
on
>   ARCH=3Dx86_64 and ARCH=3Di386 (GCC 15.2.0) and ARCH=3Darm and
> ARCH=3Darm64
>   (GCC 15.1.0), 0 warnings.
> - The SCU040 bit 18/20 mapping itself was verified on AST2600 hardware
>   with v1 (PCIe RC link up, downstream NIC traffic with 0 errors); this
>   v2 driver-side remap has been build-tested only so far.
>=20
>  drivers/clk/aspeed/clk-ast2600.c | 26 +++++++++++++++++++++++---
>  1 file changed, 23 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/clk/aspeed/clk-ast2600.c b/drivers/clk/aspeed/clk-as=
t2600.c
> index 5ae7b775812f5..218343291c738 100644
> --- a/drivers/clk/aspeed/clk-ast2600.c
> +++ b/drivers/clk/aspeed/clk-ast2600.c
> @@ -377,11 +377,31 @@ static const struct clk_ops aspeed_g6_clk_gate_ops
> =3D {
>  	.is_enabled =3D aspeed_g6_clk_is_enabled,  };
>=20
> +/*
> + * ast2600-clock.h swapped the PCIe reset output and output-enable IDs
> +relative
> + * to SCU040 bits 18..21; translate them here to preserve the DT binding=
 ABI.
> + */
> +static u32 aspeed_g6_reset_bit(unsigned long id) {
> +	switch (id) {
> +	case ASPEED_RESET_PCIE_DEV_O:
> +		return BIT(20);
> +	case ASPEED_RESET_PCIE_DEV_OEN:
> +		return BIT(21);
> +	case ASPEED_RESET_PCIE_RC_O:
> +		return BIT(18);
> +	case ASPEED_RESET_PCIE_RC_OEN:
> +		return BIT(19);
> +	default:
> +		return get_bit(id);
> +	}
> +}
> +
I suggest a mapping table array for all reset id.
That may good for all reset ID.

>  static int aspeed_g6_reset_deassert(struct reset_controller_dev *rcdev,
>  				    unsigned long id)
>  {
>  	struct aspeed_reset *ar =3D to_aspeed_reset(rcdev);
> -	u32 rst =3D get_bit(id);
> +	u32 rst =3D aspeed_g6_reset_bit(id);
>  	u32 reg =3D id >=3D 32 ? ASPEED_G6_RESET_CTRL2 :
> ASPEED_G6_RESET_CTRL;
>=20
>  	/* Use set to clear register */
> @@ -392,7 +412,7 @@ static int aspeed_g6_reset_assert(struct
> reset_controller_dev *rcdev,
>  				  unsigned long id)
>  {
>  	struct aspeed_reset *ar =3D to_aspeed_reset(rcdev);
> -	u32 rst =3D get_bit(id);
> +	u32 rst =3D aspeed_g6_reset_bit(id);
>  	u32 reg =3D id >=3D 32 ? ASPEED_G6_RESET_CTRL2 :
> ASPEED_G6_RESET_CTRL;
>=20
>  	return regmap_write(ar->map, reg, rst); @@ -404,7 +424,7 @@ static int
> aspeed_g6_reset_status(struct reset_controller_dev *rcdev,
>  	struct aspeed_reset *ar =3D to_aspeed_reset(rcdev);
>  	int ret;
>  	u32 val;
> -	u32 rst =3D get_bit(id);
> +	u32 rst =3D aspeed_g6_reset_bit(id);
>  	u32 reg =3D id >=3D 32 ? ASPEED_G6_RESET_CTRL2 :
> ASPEED_G6_RESET_CTRL;
>=20
>  	ret =3D regmap_read(ar->map, reg, &val);
>=20
> base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e

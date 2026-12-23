Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012641;
	b=qUNkLwq+Lu21xGAYDzSNiF8v+bUpXnyPCCE1VGIOg7mrDZTI9OGVndg9rehnsXwk3lpG
	 1FMfwF2X5PN6+uqEOdnXbBzjQBr8aQo0j8E+l06NSGKAfPFytt2eytkkOcs8IWVhCPoCD
	 qRqb47V6n37d3UVmCMhqzbC0Y/X1FvcbpiT7ksrwtbtWw+c55D2XZj1LOdI6AT4pKPLy2
	 GtaSxYQ8DYdYImMP8NQHJpkWh8qy6UQZtPTIgKYzJdyg+O9Ls6J+WueB/5yer+XabzNql
	 NX5Jh85cbchpfhQ7jU0gspAkKL00kgJGEuFDaWC29+rCs5Fn4O04ui3iw2+MMELb9Jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012641;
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
	bh=Ijs3YOTNwjo3lCjwlLZ6C2tGTJIOwBdnpVP8ANl9w/Y=;
	b=shFmOqUvzBbHtoO4GiWptMmJFe3rP1Q8P43JJ97oqmsoVKU77JcFsCkB4l6k1fK4WqfV
	 x24H8Rk/DdlobMZcUBQcfb9/Q3B7TIQqhP0AFXlVPrqprNarplV0ZmkTf5agW+ISi1Utj
	 WXXpHjB5y3NU1g8f4PprO/UrrEwXDQo1T9ESOxetTJbp6xTuxBwVlJz0YSD7aF3EGqJ3D
	 NqHK5sTJN7yH8ymQvVKCtY8JMDGFZKEyB4sF6g97hEA3uZO4wvixYi4UuTNMPAaa/8xq5
	 +eEOIMUrtjuXqEfZndzrMR0zPWpWwKsXZrE5TOkXbQs90XF0NxAaejvi3fJM1F9XIag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b="PjmOG/jz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.44
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011044.outbound.protection.outlook.com [40.107.74.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B9C606A31A;
	Wed, 23 Dec 2026 07:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=PjmOG/jz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BGCO/r9MldEMhppGV7N/UH9iQJjEc5q6pgyo33mPGpVPiTj1nJUv5uEpYoGwyuu2OLxq+vHh7Q4yAL5Occ+nT7PCBM/pmUAFF38LyN96CXWSHAL+l2/va9WAqO7xmnvRnRPIZwkXY3a6vuf1m0RSxiK7tDofkvQ/LuHi5odCp/HDOczNv1BqYqIBzRQ5bPz7xkW635DjRIOpVlGvRoWExJmRgW5dlZhfQR8B2Y4xfzltJDF7MWeOMWF8rZcmQv2wx07EFRpPwRgpDkZR8d72xu0y6ctYHLEESPjTV+aFFFHFAineZO+ALfPDKatAW4DTH4p6FqS9n+QahRFMDPhzDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ijs3YOTNwjo3lCjwlLZ6C2tGTJIOwBdnpVP8ANl9w/Y=;
 b=X3e9sWVZgUdSkyA7offoPoIrx3o7932s7JD7TQm6JY+zorJUJ/aQoI7WqSptdjDqn22EUFRu1eXCaiDlnd2OJwHUXeJbAj9hf9K3MDHSst24j5it4t+wk2Yr4aaP5PBvFeRvNp8tG+XOgu9/BKXIKm7aDo3b6IFTxN0aPUAg5D/I1HcPdTiUo6bDzhpTHCIh3yA89M4XrEfbMWofXAJ7nhCzcBNt11WVQ9necq1wTDyjwLLcGvXaZYcDgEk+stycjjHqncU6XHRcr3WlOZAKN89T/kUCrBONsPHmRRB1xLxCXdqOXLzvt1FYxa6KMhasTDlrMDUh7yZsMayIbMea7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ijs3YOTNwjo3lCjwlLZ6C2tGTJIOwBdnpVP8ANl9w/Y=;
 b=PjmOG/jzOye2YKt0FSoOS9lh8pAwD3ai/NGlGIYgbDmVZki7MRWcYssbNBVWx/pAjb73fC88QfBvVOUpM/J0ScFI0bzMWJo7e6WfEkbXVvmKFvQT1cVXgQbudTYNdy6Q07qyYNb7l9CJ1Ufigxc3uSjdpzuzX8SY2TrDzSkZ93U=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS9PR01MB241767.jpnprd01.prod.outlook.com (2603:1096:604:549::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 23 Dec
 2026 07:57:17 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 07:57:17 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
CC: geert renesas <geert+renesas@glider.be>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
	<jbrunet+clk@baylibre.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, "magnus.damm" <magnus.damm@gmail.com>,
	Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	"jacopo.mondi" <jacopo.mondi@ideasonboard.com>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>,
	"linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>
Subject: RE: [PATCH 6/7] media: rzg2l-cru: csi-2: Add RZ/G3L support
Thread-Topic: [PATCH 6/7] media: rzg2l-cru: csi-2: Add RZ/G3L support
Thread-Index: AQHdkhEaivPGqx6E7EyXXNQRS5kGjLdqQSQQ
Date: Wed, 23 Dec 2026 07:57:17 +0000
Message-ID:
 <TYYPR01MB66030E88DE883139F3BC106F8627A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
 <20261216-divo-ssgrlpcsrc-2954-cru-v1-6-c86c73762e16@renesas.com>
 <CA+V-a8tNF+Ezem_KTh6W2OxD3EJCWvm09Xmry1ZANuBksm-vWA@mail.gmail.com>
In-Reply-To:
 <CA+V-a8tNF+Ezem_KTh6W2OxD3EJCWvm09Xmry1ZANuBksm-vWA@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS9PR01MB241767:EE_
x-ms-office365-filtering-correlation-id: f51660e0-5e13-46fa-3a8d-08df60ca5d4f
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|11063799006|56012099006|4143699003|38070700021|22082099003|18002099003|10067099003|261022075727099003|261009223027099003|261021121427099003|261026121527099003|261102123227099003;
x-microsoft-antispam-message-info:
 Vc6yyY4O6wRmSizFBNMLEOBE224k4gg3GTBEU2kso0uBjQncdsPtyj2kY9T5sN2o8TwG2zKElGj+0QBAidOqmRsC+BKZT7mgV1GDl9Y+EZok6kX4QCrWxJq3f3q+o1zsogCc3gEGq6TAEqdnAUVuXbvPG3Ci0p1f3EEEAM0L3BHh1t/lsMc/BLYFabRbDh18ZDAOmPjkUCicRiIWH2jNlywV9nM95U8/CK3h8YceSFZag3xk8ULJdK1DZqooMtV9bKdM7Uh+NQ0QpT/BAzG8lxUaZBZA66/chYw0HV/rjp3Xwo8X4lfgFHeKtYXD9ilqWOFXOqKrw2P+0StSZlOsVbGfTjr+vnFZkncVKX5QKhr1g6HniyTsWYwE9wISUznkoszEBrtT3y/bMjw4D2enpXHmt+cdJeq3vIf+P2koF8OI0VEVytRhSQWZWpyE5KbCYW928AcYg6Gnmv866yRWaAItEXeycI2atBzuJHttJJAw0Igmz7LFZqb2ElZP1t/lGv4eEa5+xuUuQ/JJEnrStSsg1ydsReyhgcdXj+InO0FogOtOJT9cbGMX6Z+g7KklmZQokniwnPGdx9mDIyIouHRtbMuOyXWlmgGwgSGz+XG6ptMRTKUy/5K/tHE2rL9vKVDeBLIej7CGtUpFLk6tTTXrrpIR9pSKa7Cr+gHqjOGWr/Wwkpr1mEJB/OexZ8Be
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(56012099006)(4143699003)(38070700021)(22082099003)(18002099003)(10067099003)(261022075727099003)(261009223027099003)(261021121427099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WmNoQitvMlA4SzhrYmFhdHhOZDhxaDJnM0VYRXhqV25qZWxUdXhnZFd1WFJI?=
 =?utf-8?B?Y09GMW1rMEF3WFZaOEptbW5PR1ZXVnorTVJyeXBlYlNzUlltNXFCaUFRRE9V?=
 =?utf-8?B?WnJUb2RpK2YyaTluMHFZdDZIMmMyZ3dGTkRhYllpMDVnZ3d1blk3ZVRRREsv?=
 =?utf-8?B?TkQybTEwR3lqaCtnUHFNa1Y4OW5kbmdDTGQ2M3BzOGZ1N3FMRWdZWmNoUTZ3?=
 =?utf-8?B?T2ZaaXhvQmJpeFN0WHBwYVY1Y1c3eUZsSHR2Um9BMmcwaFp0M0V5TlY4Ym9Q?=
 =?utf-8?B?YlNrbkxhcTgvVDhsYmdkVGdReWFBSER4LzhDdUhLV1gwVk5NT2MwbEZ2bGRX?=
 =?utf-8?B?UUpmYkJCaHByQktZZFo2SnNNRjdBVXFaeVEvRVNNQ1JST2Z6WWs2dGlJVmxM?=
 =?utf-8?B?YUJ5ZkhQYy8zWW1weWZ4bmcwSWlJaDcvdGJEMURjc3dESEdOVnNiNVNCQXBu?=
 =?utf-8?B?b2ttamwzUTNFOE9RYkkrYnlqL05JVUV6WGtaVDZhNkVsVVE5aEFiNGd1dW1X?=
 =?utf-8?B?WUorWm5XTTE4bVhUMkRMODg4YWcrOVh0ZmErQk91UFBWWkswZ3RZMjVJcGMw?=
 =?utf-8?B?ZkNjUWk5Ykw2N0tLTzJ1VHo2bUJxNWVBNXpmSklaaGVtc3RGYk9LbjJPQUtv?=
 =?utf-8?B?RFRqV3JNMlRJZVpMQjNZeG1ZcDhOYytCeWRnbHlpUC9KR1B3MlJ2eGZCd3FB?=
 =?utf-8?B?UG5oUXFxMS9venlxQjFjTnFacmcveVZHWjBOOW8xL210Y09LcXc0bUZNeTJw?=
 =?utf-8?B?M1hkNEFBYXljVXVZSVdYekVHVTl4dm90ckxCQUk3MFVEK1lRQnEvczE1RERN?=
 =?utf-8?B?WVd5a2ZKbE9GZklwNTBTSHR6QytTUmRxVklpdjB2dGwwUEF6d2U1RTJDOXNk?=
 =?utf-8?B?SElnSkc5YzVOUkpwTW8zMmxkUnJuMlJGc3pVUkZUS1pnNTV0cjZxcVZ3ZUFa?=
 =?utf-8?B?TGpwbm1jcXRrV0NoZms1TUZObEh1ZTcwMVlhck5TVkhVOU50bUIrRFpFUE5V?=
 =?utf-8?B?OStYZ29JdWlvZzZJeUIySmIzZU5IU2lIQ3h1UURGZlkzdHZ2WGlqVmlzdzdJ?=
 =?utf-8?B?c3hXUkJqYmhHSU5JUVN2OEJaVnlBU0dpU243N2c2Ym0raU9BdHRmeStUcFVl?=
 =?utf-8?B?T1lRWlNXZEcxRWN3TisrL2xJclQvQ3F3dUUzYWNoTEZUb0c0SzhVR1VuOEFw?=
 =?utf-8?B?aTRVbEJldHFlZW56Uzc1Um9abXl0OGEvR1lrOFRlbWJBWFhhS1V2Zk11aXFZ?=
 =?utf-8?B?M1JxQlhONGhhbHViVlg3SDBWeUZwR2xXRm83N09vVDVPU253NnRDdjhvaEpJ?=
 =?utf-8?B?dEJZMWVzckRJL0Q3cWtiaXZmWWg2WWdONkM4S0xEQmNId2psMnFEODZlUit6?=
 =?utf-8?B?aGIrOGlyVUtyOGFwcTJsdUtJK0ZMM20yUThHSThEblJxTFkwUEtQdXZNczJZ?=
 =?utf-8?B?Rnc1b2JXUTlaM2NLb1I0eUFBbCtkSmYxUUF6amlXMTM2NVdERHRxRWZTRUd1?=
 =?utf-8?B?RVI2NnhzMFNVdC82VlQ3aWoxWFAzVDFqdXNVZmQwYkg2MmR4UmRXNDB4SGRC?=
 =?utf-8?B?NFZiQTdtZk52S2JRSkdnd255b1oyQ0loeU51UHZxdnpTTHRYbkVadVV1Mzk0?=
 =?utf-8?B?bDRDaWpQSm9UWk0xQzdob2VxcjR1cVhiR0w5K0J5Z0NFSjRwNjNoUk9qSUpI?=
 =?utf-8?B?K3J0Ymc0RURCSmdCQnVLSmp5dHZMeGQ5VzZuSDJNaG5meXp1aGkxTVVlaFIr?=
 =?utf-8?B?RTB4Vit2c1hqTDlOMEpqSk5Oa1VXNFBIM0NYUTRiU0RsVDNvM0todFdlbnRy?=
 =?utf-8?B?NHU2b2JjTnlQRXBZWStGd2k5MWgxZEFiQ2tObDQwSVBUVVN3a3pMT21jeGo3?=
 =?utf-8?B?UUMvRWZ0WEdBVmtYdHNEUWtFY0U0YlZ4WVVleXhscjRVNmNpeGNPOWIxcmVP?=
 =?utf-8?B?c01nMEl0RlhJYTRCME9oV2dyUWtTZ2FkenNCMG81NXpTbkhpUWIrRGVHRW1E?=
 =?utf-8?B?N0VSRCtZd3pyVmFraWlhSi9YNHZxRmNiOWhjcXpBNGxTVnFzWWpVYjhxaHdK?=
 =?utf-8?B?WnJSQnZ2VlIzTEVpZGp2M285dGY2WjN4U0lWRUhXaVR5MGxLSFRmL3oxeHRi?=
 =?utf-8?B?Zmc5U01vLzZRRWs1MnZTa1dpWXF1V21xZXRITGRuSXVoeUxDek40ME1RK0lG?=
 =?utf-8?B?czZZK1IzdkRGYWUzNlpKMXc3b3hyOFQrRXlteUVJYU1FUGViNVJYdWRZZTNw?=
 =?utf-8?B?blh6QUJIanBsM2owMUVzcXFuQURFN3V2V1JJMXJWc1FybDNMWHBoVHoveU1C?=
 =?utf-8?B?Q2YvYW9yNmxkTVk3eldDZjhKTldzbHNmZXIyNWVrNTBPay9yQklBUT09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: f51660e0-5e13-46fa-3a8d-08df60ca5d4f
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 07:57:17.4869
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ygUAY4MGI9kt+GyeikJC8uxQz2hojuC4hxmAX6AT9oYLulNIZ325ZVK0++bOI06GvGTzembtdSSRKJgIYzx4bZ0ds5Wb661np3BjxHz5DVM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB241767

SGkgRGlvZ28sDQoNCj4gU3ViamVjdDogUmU6IFtQQVRDSCA2LzddIG1lZGlhOiByemcybC1jcnU6
IGNzaS0yOiBBZGQgUlovRzNMIHN1cHBvcnQNCj4gDQo+IE9uIFdlZCwgRGVjIDE2LCAyMDI2IGF0
IDExOjQz4oCvQU0gRGlvZ28gSXZvIDxkaW9nby5pdm8uc3hAcmVuZXNhcy5jb20+IHdyb3RlOg0K
PiA+DQo+ID4gQWRkIHN1cHBvcnQgZm9yIHRoZSBSWi9HM0wgU29DIHRvIHRoZSBDU0ktMiBkcml2
ZXIuIFRoZSBDU0ktMiBJUCBibG9jaw0KPiA+IG9uIHRoZSBSWi9HM0wgaXMgc2ltaWxhciB0byB0
aGUgb25lIGZvdW5kIGluIFJaL0cyTCBwbGF0Zm9ybXMgYnV0DQo+ID4gZGlmZmVycyBpbiB0aGUg
Q1NJLTIgRC1QSFkgdGltaW5nIHZhbHVlcywgbWF4aW11bSBwaWN0dXJlIHdpZHRoIGFuZA0KPiA+
IGhlaWdodCBzdXBwb3J0ZWQgYW5kIGRvZXMgbm90IGhhdmUgdGhlIENTSURQSFlTS1cwIHJlZ2lz
dGVyLg0KPiA+DQo+ID4gU2lnbmVkLW9mZi1ieTogRGlvZ28gSXZvIDxkaW9nby5pdm8uc3hAcmVu
ZXNhcy5jb20+DQo+ID4gLS0tDQo+ID4gIC4uLi9tZWRpYS9wbGF0Zm9ybS9yZW5lc2FzL3J6ZzJs
LWNydS9yemcybC1jc2kyLmMgIHwgOTINCj4gPiArKysrKysrKysrKysrKysrKysrKysrDQo+ID4g
IDEgZmlsZSBjaGFuZ2VkLCA5MiBpbnNlcnRpb25zKCspDQo+ID4NCg0KSSBkb24ndCBzZWUgYW55
IFBXUlJEWSBSZWdpc3RlciAoU1lTX1BXUlJEWV9OKSBoYW5kbGluZyBmb3IgUlovRzNMIENTSSBk
cml2ZXIuDQoNCllvdSBuZWVkIHRvIGFkZCB0aGlzIHN1cHBvcnQgaW4gWzFdIGFuZCBoYW5kbGUg
aXQgaW4gdGhpcyBkcml2ZXIgbGlrZSBbMl0NCg0KDQpbMV0gaHR0cHM6Ly9naXQua2VybmVsLm9y
Zy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvbmV4dC9saW51eC1uZXh0LmdpdC90cmVlL2RyaXZl
cnMvcG93ZXIvc2VxdWVuY2luZy9wd3JzZXEtcmVuZXNhcy1wd3JyZHkuYz9oPW5leHQtMjAyNjEy
MjEjbjE1OQ0KWzJdIGh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvcHViL3NjbS9saW51eC9rZXJuZWwv
Z2l0L25leHQvbGludXgtbmV4dC5naXQvdHJlZS9kcml2ZXJzL2dwdS9kcm0vcmVuZXNhcy9yei1k
dS9yemcybF9taXBpX2RzaS5jP2g9bmV4dC0yMDI2MTIyMSNuMTUwNA0KDQpDaGVlcnMsDQpCaWp1
DQoNCg==

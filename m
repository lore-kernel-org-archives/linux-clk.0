Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797474281;
	b=eiAPh7ERYKwxaZvppCIApkRZYSXSA6ZAbxRFlvCtFQhCG3mgWgZI+iL9RWxj7VlLqv4s
	 qR8vZAcnnxmexSbcJMWxCftWGsWwHSaAqpx6BUnFuTyh/QO7qBSJb8GCM/E6oXAdVxeZP
	 dNSSA6EYUVkj7DTvSK4xcA5UwWjj1fEYNtByv3qTd+F5HdR8sC3Ds7BMQZAws8vgXvkCk
	 uBVgo414x56VQ3H1Xb+XC9XPxrv/2FEHcNpVRsbFJKZ4Tfu2E93v9PK3XFiNR/2/YPV6r
	 +TwdZg4n+GIAOe6nEzbaooNozVGAgxusjByaUZVhrBk4zV/R/kFekkyc185jX/VueEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474281;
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
	bh=KKSj9yUkTF4OZKXbRfHC/zVr9vwenzX0NVlKIFVosAg=;
	b=5CHVN5V6PoPp5Y6wOfARqrhYYefnnWu9OHBLtqWGfYDrLwgX2dm9FQKtxdy9JmvG+/ct
	 BmGDtDcaEPBfAgGV0W2cY1rK0FFQo4/3jfjD7XsWRdnx7JsapsdV4QgdKb6bG2oX9El3/
	 7mp7IvwxJqb8k4Jbx946ZZKumVGxkUFlKyOB/+4yP5ymXPf6AWorUCP1wlBerUzzI/kpG
	 kNOtCUvje5urtcisOjdzyeARo/qIuo0FIn2FpOOcaCYIV4tCwnDVKzabmivKT8SV9yY6H
	 mjrn5Mm2i9Z3UnUYNvgin9YGikq0cBtfv109IkLlI411X4IyAl5+KUw+ycnVVe1uHRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=enXli5gX;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=ALwWRNM3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF34D606A320;
	Thu, 17 Dec 2026 02:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF34D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=enXli5gX;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=ALwWRNM3
X-UUID: 011c142af9c111f1a7aecdb2598be72c-20261217
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:To:From; bh=KKSj9yUkTF4OZKXbRfHC/zVr9vwenzX0NVlKIFVosAg=;
	b=enXli5gXDvhicxJTpPsRIOypPwMdDIdYujKiHuoHFFTQxg6rrb+IWG9IWkhplwVoKJAMPuGjYCgbAY8l/1Zyv6JD5IcpPDPuxJFPPryU7wB3/jF/06XVcpA+Vw1f5AR5+EAcYoP6VnCIGVFQDtlvN3eyQ3T96ceMDbDZxSvRib4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:e0d0c87b-9741-4d56-b62d-ecc2ca8b2f62,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:0e327acd-73b8-42b5-88b4-f4c4c6e980de,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 011c142af9c111f1a7aecdb2598be72c-20261217
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <echo.zhang@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1023815593; Thu, 17 Dec 2026 10:24:36 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 10:24:35 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 17 Dec 2026 10:24:35 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c+M23V1no4dVtcpzuRTSN2vUcv4L/LedjKo+EAO/Fuy4EhN6/r08MhLhRvCccTncM3zsmWWK32TB7Lv07nphOBrXG3iOD4ap1/kFTFhOxTKVABZAH6CkSXgmJhZgaGSKPHdbgplKW0vBw18YeBqaWX7v5XQw2w6KwkWF4OjEw9mtGgkS5jo/EbZDVqMVZXO+haxsdGYxP2tPxeKYpQ297l6f+jIWPhyYxTsi9q/1WBiRRbUUzpkweObXJDdvDIrR74QPwwwiMbiwfig5ru5dVLK7m0RVCiWrqfdGo6YVKGJJrQiQx/keN7BiFFuG+uMYupFaAWbyHAmQLcoUiGtRGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KKSj9yUkTF4OZKXbRfHC/zVr9vwenzX0NVlKIFVosAg=;
 b=GBbcgxKgi4ZCqOQUL+NztgENxo8QFTPnCd6Hus353q87uyeSZnFepaCqgWr1YKsEkHYE3p6uCKIDUlvgG/Ifamdw/RZBFkPHauX6KmRSvaL84C/JlVNUOP+EVwNqHao/TuuRdT1eeOrJUPO5Kmx7s4aZpwdS6PZ6NVY1jDVeTJturbzuFXnKo0ytomEm8lNK1X/6kr5sUE7U1HO4d8wO41GCnKfVP3oSmNu+5BHmGQBnUC/3oLtgGOaNoKZ0o3C0MCGS4uDN32JIt60xUPtprnG+9FTnACkAG5SO7KxceXMUvi8vViWEMqgJPh/znYiEK1ihachrdBL5j5TpsKlTdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KKSj9yUkTF4OZKXbRfHC/zVr9vwenzX0NVlKIFVosAg=;
 b=ALwWRNM3b+D5keo1KbtBC4TMOqJpOCbnRQkXt6j0nBEIqFNseexIFp2VIRL8KWvUUvUofebzP37QvnXvFeaU1cjcdFV1hZTyhcKwC9JjsYj2SZnTynuxoiPtk153gfy7qny26g3Go5I/GOwDsE07zjGbYmcPnv4rCA0bUvlApDg=
Received: from TYSPR03MB7823.apcprd03.prod.outlook.com (2603:1096:400:480::6)
 by KL1PR03MB8800.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 02:24:31 +0000
Received: from TYSPR03MB7823.apcprd03.prod.outlook.com
 ([fe80::d47e:c3ef:770b:7bd7]) by TYSPR03MB7823.apcprd03.prod.outlook.com
 ([fe80::d47e:c3ef:770b:7bd7%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 02:24:31 +0000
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
Subject: Re: [PATCH 4/7] soc: mediatek: mmdvfs: add VCP backend
Thread-Topic: [PATCH 4/7] soc: mediatek: mmdvfs: add VCP backend
Thread-Index: AQHdfKJj9hR096u0pEC2G0gi+0l2Lrc+nwqAgCIDLYA=
Date: Thu, 17 Dec 2026 02:24:31 +0000
Message-ID: <2678f5c2c9375dc226c4eb6882e13377b8caeb38.camel@mediatek.com>
References: <20261125060037.649659-1-echo.zhang@mediatek.com>
	 <20261125060037.649659-5-echo.zhang@mediatek.com>
	 <249e203c-7163-49d2-b893-af742b189eba@kernel.org>
In-Reply-To: <249e203c-7163-49d2-b893-af742b189eba@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: TYSPR03MB7823:EE_|KL1PR03MB8800:EE_
x-ms-publictraffictype: Email
client-request-id: 7f0fdb08-b062-423d-b2bc-2f4b78cdde89
request-id: 3d4717a7-8767-4044-2a2b-08df5be4e207
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|366016|1800799024|921020|22082099003|18002099003|10067099003|261026121527099003|261022075727099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: OSpRcEkuL75qlBDfqpMaRGgdnmgTcUeH6XaDdPvpyCBcw2Wqj5O+YbgtzBORLOP4dz/NzfKcdoAREbh7VHtPkAsj5WW9M8SylkiAiXCl/TbWbz8JdEJB3QNaft7R0fH7sLxkV0zbNxDPFu1qPtfMlCL0O1ezcwbc+eFaVwRMynscH7o9sfwKJZdvvExQEUguYCxid0N4oY5nIcGQHM7dNqw/0MyIdJE++jYa3fbnm1xdXWZx/WdVaeQziDUJhZqEUnNetxMt2lsh0UaZFE4G64n0sAkzEpB35ZFaHGNlTBOaDoPVD5e4jKixjYJZfz2JVQcoixOeLxjIHaP0t5AuHN6N0CxE6E1Q5Umc0iOEEBFBVSyDbYwqXBZ7hUCN7Zu0VgrPtwTwAC56BMco+GRxayHBHyOp/AsrnP+YaHYH6qIo9MIb3pjhFxv5+HLT0oj/EyqvSxbccKU6ZyKjBbBMuJNsh99vwHkPjZFfWakW7RrsTNFCpQ9LnQk7vPBZ9t6SCdDbhKChv7ANYB48K/pJ/JwBli87f0RQ2KxR61/yn4JdNSt3lM0ILZ15vRRvUfdD8xPehxS3IdygwvX5Bm/bMHBzNQyNX0UKXKZMDmQ78A0HlWM+bIlQsSwDTBR5/5Ac0+KbrvQk9RupO+gkIM1P0P3tPe6w2YpQQm4VYQtEHJGwsNx0o55XEdct7zsB476i/7N5SdnGcpG9F+ELFFrpCw==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(921020)(22082099003)(18002099003)(10067099003)(261026121527099003)(261022075727099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Yk83QXpTREFVZDlwSnpVZ09aVmNDUVpndDFnWWhOMjJTSEhBbE5BVVFFVzJD?=
 =?utf-8?B?YlJpMU5TN2pJZVcrbUZNZlZNRTNvT3FOUEJMSVhZRTg5Q3ZwNjF4eTFRYnVs?=
 =?utf-8?B?UlFXTkxFaGtBOFF4UE9acGRyRXNYeGtLZEV0WkFzRENPV0RudVh0ZFZ3WXQy?=
 =?utf-8?B?OVFBZlNjY1VaOFd6bTMwblJzS1ltV2xPNzQvajNld3ZxT1VWTkxOSkxNK1FC?=
 =?utf-8?B?SDF0R3laUnNIMysvYU10ZTkzOXU3K3FoUVhmZVJKTm5KWXViVGRFRVV4bnN5?=
 =?utf-8?B?UDVRejNFemRJazVFTGZZdWlmaW03bVpkMW5idkRZSHZrSENTSFpnWnNnYlZm?=
 =?utf-8?B?MUhIMFR1N29VSlJUajUvU2drUjZBOW90QlQyTnVub3VqbXluandYQ3AwZkhs?=
 =?utf-8?B?SUE2dWo3bWRqbTdpMFNkUTAzcFQ4aFFmdDlpRTJ3MnVDWG1CS1hsTGF1RXo0?=
 =?utf-8?B?TWp5UXZpTVZRa2tpT01yY2JSTG9kRS85V016T0VJSGppNTlZY0YxTjRZaStk?=
 =?utf-8?B?MU5IVzVVeW9SaWUrSzM5UUY4UUxxczUyOVJLRGZGVUswYVQzYmtpTTRlV3F4?=
 =?utf-8?B?SlRXRkxYS2tLeTFOS0prZWVjcHVWVmhTUFd5UGpkQkJabVpuSndFelVxTmcz?=
 =?utf-8?B?eXhmT3I0cWVreTE5ZWdsMU1HVUNsOHF0aFE3Y1ByTjY0WjFVamc1TXBkNFJi?=
 =?utf-8?B?UWdEMDRaQXNDUDBnOVBYMXdmL2hKSmkxYTJJd21OSEk1Y2hKWW5XN2xIT095?=
 =?utf-8?B?WVUybTFLbTBkZlQzQVI1Ly94dFc2VkNQL242VHNBRlF2S0U0Zk5KT2hSUUlr?=
 =?utf-8?B?QjlESGVSVVljZWFsdmxoK0EyS0g5eUo3NHUrMnN1ZGxPM2xodWZWdlJTZ1NQ?=
 =?utf-8?B?V2ZEa1JzKzVuLzdmeXhISHFtNUsrSHRyaE5uMDBkaGw3azFsb1hHd1YwY3hB?=
 =?utf-8?B?aktDT0EwUjdNSkZxeXZXbkZyaVdQcldiNzl0d3pLbUs4QlV2elZZU1ZrOHNZ?=
 =?utf-8?B?cnFMdXc2MXZpNEZnOGF2NkkveXFib0tLSktPRHAyM2xGNmRxM25SbURxRDJV?=
 =?utf-8?B?bm5yR1hpcXNyT1M5MnJFdnlWZk5JNkdBMW1YNWxBUEhxOWdGRVJFcnVDTHBy?=
 =?utf-8?B?cFdhOSs0ckx2RzhpNHByayt0Qm5pSzV4cDYwcnlBYnFyT0thM0l3djVzYXdD?=
 =?utf-8?B?c3ZPZ3JKOWtEZmpiYW1SVWd1ZEk3cEszNklxUVhtV2JiNVd4ZExlYWNERnFE?=
 =?utf-8?B?NHIrZml1TVZvbWRHWVBMcUdldnRMQTU5eVBick82eVdhd0tFSmlOTWYzOEpp?=
 =?utf-8?B?M3VXbkgyZWxqTlF0NGwyTm1aL0RIRlBnUDdrN2pMUGVHUy9ibm9oN2dhNStX?=
 =?utf-8?B?dzNwNWI1a2VudUdSYTk3RmIvWCtpakd5c2dOclZIREV2S0dqdDZXeG5pbFli?=
 =?utf-8?B?V2FMTHg1QWVPNVdoWUxTaGRibHN4U3ZacmlFTFFoWENCdngrU0M4VDBtZGNG?=
 =?utf-8?B?b1g5cTdoeUM0M0JyWEtqaG96WXdCQzJ0TEhjM2Z5bWpKT01oS0dZdkRad1NZ?=
 =?utf-8?B?Z2ZWT0lDVzA1bStIdm84dFVRdi9aRmZrNjJWUUo1SHdtQVlKakpBM2UxMVFC?=
 =?utf-8?B?WUV1K3lqZ2lwbVpQOGxrL3hybEZ2NXRqS2FOWWpLRjRCV2Jld2dZeE5zczhp?=
 =?utf-8?B?bGF1MjhMakJucGliSUNxSGxFRisyRFlkVTNBTkQ2OEhES2JNeVhmS0tLcjda?=
 =?utf-8?B?ckpxV1ZMZUM5WGVnZHZiR1Q2SnJQdmlYRlVUT0VIWkUweFZLS2wwYUsxWmlY?=
 =?utf-8?B?UTNrS0daLzFsZ2dBZzlVOTQ1dWFDcmFtMEJiSnRqTVBod1l3QzVXcnEzY285?=
 =?utf-8?B?NmkvaUovVWIvVVVQVSszMlJpT0VyQThOanR3N25WQ013YllvQnJ3Q0h6VkJF?=
 =?utf-8?B?Qk40SE9reDhrejdMdmMwQlZTTGhVTDlDU1M4Mk45UUV3Mk9WUGlrRzM4S0dS?=
 =?utf-8?B?d1VyOFJvckpKL2dXTVdvV2FOSkx0WnNWTm5odTA2RENKS0NlVllZbkJ6dkdD?=
 =?utf-8?B?RUhBOGZ5QjVBdUU5ZGMrRmJ5dGFHVUVaYXhLQUJmaW1NeWVsTEUxN0hMMEEr?=
 =?utf-8?B?ZW9jTWNHL3E4OFN6di84dlhVYnorNGNKckx6SHgybW1namtjU05jbDAwYkxK?=
 =?utf-8?B?eUh0K29mVmtDL0dUL09kblRKOVFHMkNuUTNFUnNnb1JGQzl1MTBLK2FxdjdL?=
 =?utf-8?B?SWFrTElCR2tjemZqamExMXN0T0xKeVpMUDg2UnpIbGVEQVFzUWpsdUxMUzVU?=
 =?utf-8?B?MU00bjVXRE5Qc0ovQ0VGTi80L29zNVl6amkzbytNNk9vRzlTZWU4Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <46B80C83414079459FDAB0FE5C282447@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: L3agAg3V6MX3D+44C6JJE0tOa8Y9szj9hLbwARzk5WlnmIfPw2tEqEgke8ghvUI6QlOasa4gV/oCVBuatw7Hhy+zyqFv4Lezp15TztzTISDhrvzlGpvEqdoBZIxLYx/57AScMzxy1NL0cGwip/P69SgYUK5FdvN+43KE6PfelF0quqDtZlrnJRfWWLhMsuqj19cPj7Rqhbwe0lPYSNNEH9i3+L//ckiG0bD8c7wFO/QFEq+apcUolPGS5YQdaRymolm9ClHYPeuoLmA/42PX8fTtmtaqAg6ic5drz73CmMEF76AdX4bcWXYZyzzXn9o2DJlWOAfDZ3UicJOcIqDjoA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYSPR03MB7823.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d4717a7-8767-4044-2a2b-08df5be4e207
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 02:24:31.2225
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: h/g79A9ub+4Y64Lh/+wV8rER79yg1gnntHS0araoFw+xEUnxvY9S8gjcTSHV7PxuuF8AwULaQakGh38O9Sbp5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR03MB8800

T24g5LiJLCAyMDI2LTExLTI1IGF0IDEyOjAwICswMTAwLCBLcnp5c3p0b2YgS296bG93c2tpIHdy
b3RlOg0KPiBPbiAyNS8xMS8yMDI2IDA3OjAwLCBFY2hvIFpoYW5nIHdyb3RlOg0KPiA+ICsNCj4g
PiArCWlmIChib290bW9kZSA8IFVOS05PV05fQk9PVCkNCj4gPiArCQlyZXR1cm47DQo+ID4gKw0K
PiA+ICsJbnBfY2hvc2VuID0gb2ZfZmluZF9ub2RlX2J5X3BhdGgoIi9jaG9zZW4iKTsNCj4gPiAr
CWlmICghbnBfY2hvc2VuKSB7DQo+ID4gKwkJYm9vdG1vZGUgPSBOT1JNQUxfQk9PVDsNCj4gPiAr
CQlyZXR1cm47DQo+ID4gKwl9DQo+ID4gKw0KPiA+ICsJdGFnID0gKHN0cnVjdCB0YWdfYm9vdG1v
ZGUgKilvZl9nZXRfcHJvcGVydHkobnBfY2hvc2VuLA0KPiA+ICJhdGFnLGJvb3QiLCBOVUxMKTsN
Cj4gDQo+IE5BSywgc3RvcCBzZW5kaW5nIHVzIGRvd25zdHJlYW0uDQo+IA0KPiA+IMKgDQo+IA0K
PiANCj4gQmVzdCByZWdhcmRzLA0KPiBLcnp5c3p0b2YNCg0KSGkgS3J6eXN6dG9mLA0KDQpUaGFu
ayB5b3UgZm9yIHBvaW50aW5nIHRoaXMgb3V0LiBXZSB3aWxsIHJld29yayB0aGUgcGF0Y2ggc3Bs
aXQgaW4NCnYyIHNvIHRoYXQgY29kZSBpcyBpbnRyb2R1Y2VkIGluIGl0cyBpbnRlbmRlZCBmb3Jt
LCBhbmQgZGVmaW5lIHRoZQ0KemVyby1yYXRlIGJlaGF2aW9yIGNvbnNpc3RlbnRseS4NCg0KV2Ug
d2lsbCBhbHNvIGFkZHJlc3MgeW91ciBzZXBhcmF0ZSBib290bW9kZSBjb21tZW50IGJ5IHJlbW92
aW5nDQp0aGUgZG93bnN0cmVhbSBoYW5kbGluZywgaW5jbHVkaW5nIHRoZSBhdGFnLGJvb3QgbG9v
a3VwIGFuZA0KcmVjb3ZlcnktbW9kZSBJUEkgY2hlY2suDQoNCkJlc3QgcmVnYXJkcywNCkVjaG8N
Cg0K

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435396;
	b=hjI44BYswAYfJMGzhp04srdlQSjeJJzSx9ZkSMptP6/3ruav2Pwf6S4tdJRUBesfpc2G
	 ahfaI0b1YvrtL6FTnhS6nOgHZYbrRNj1FK7Ort9TEc12dyWLnxf/2jOHouutaaERSZOvM
	 P4r6TGtGOr6fnn+gGx6GOqi8xEon0wcqY0IhyAgBJ4MTPk6GIGdcnMCuOY7iIrEYWmVsO
	 0Ao0vQq4H1jJe/ptV2MH7K8t3xloS6xUZjY0Ay8blxzMPf2R2JT4gcWWZR7tE7KOnz5FJ
	 VzdmhVlKf//BIR/2gGzmybhck7xpqemYsOF1n3/dDsxtmVUYhCCLD0qKfRu+K+XMbRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435396;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4VxoDQKcdi9WULincLYoJw4cey0ETC55MuSeHfJzuk8=;
	b=TRJ9F/tbShwb8Oc+g1ZeyGQQdHhaahCKCBRIzd0ELY2yEfLRTWeX1/c+HwC4+XZcRf1M
	 cvewTIzIolLjjELMssFg5ezQ6YD7vaoRHIB59yL/Y18f4YloLfcpbcWNos78kmXdYq3Qc
	 xNO/zQahMyQcNLRR3OBmXwIutgd4VD7hYYXdw6DpMeA7+z+TAep+ZTr7amh+c6icul8oi
	 tWIJT12EnnTsi4XV1GbWweRcQ/spDI509MmzgFV8tb6+Hvn7figaGTL4uNi5sxr2Ne4mW
	 BYz7gsounBKzSLVpUqLzZlUXuR+JYR07R+C5AFUL3yum2nX4+6T/J3RQ7Z2qtSQEUYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=pEaqtK+s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.0
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010000.outbound.protection.outlook.com [52.101.228.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AF6606A321;
	Wed, 16 Dec 2026 15:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64AF6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=pEaqtK+s
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O8HQrVkbsLh23vxXp3j59duy61KM4KvTNDYXnVry9j4vzyBD06aC9EOC3MnhZBxjfSjcAS60BeOEAcw9UbMawy+NwwfPr2Ew1blCHoRGiVwg7VQGa1Mjt7/VNT3HfKkYIM8xQIIeTyC3iIn9oyMG5pkBjtjtkfuDW08G+crOpcqKEkYBx/aFHlaPcqqPMB4PPt67FFQJ9KgWk5CSaJO3IODUpOPX5c8sgjlOMoGhDG80zlNBZGeiQbnh6/W8NzDM2WrqguMhJqPE4jUfX5IxE765aNAvZPP6UjWtb9hBxD8TS4139ZAm6juvOjBwbocbVy/shsfhQOm2RqUB58zbUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4VxoDQKcdi9WULincLYoJw4cey0ETC55MuSeHfJzuk8=;
 b=oqKvPsgo7SG7kuCvpevFcv4joxOTbSFyXTaF2QlTIMouS8jMevzXEXyb2RE7+FE9UaczB/pylAXldb3URKid9b8Yqivg/XIGyE+HgkoMkmIW8cmZTxQGqCkNHNYNP79kGpl2HwSxuglLqGy1VRhqKEjFBAQ76PSgkm208Tr834n563u5iOUYLsBHkbuEBy+8Y+0jwDKj55Z3cS+tb607kBtBHX2I2JiAs5Ptee6q905aLWagKCWbOBaI5t7O8YxODqDgKlvggnJDjS0x/7pkblfkZBSRN3RyGtKH+W5AHzxBQHaVHvEMSDxVTttLny8OXzCIphgD6r1MhYw+EckT/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4VxoDQKcdi9WULincLYoJw4cey0ETC55MuSeHfJzuk8=;
 b=pEaqtK+sP473kGpcOAdvvMcMoCnlHdXwtBKt7llodakYC72/Dst0ocptXoNCX4oo9gmg99rsbXAHXMtlcRs7genM1WS9UBOa+ExYiWSz2lQxjWdglOeMDtIOs1cTs7Aqal6sIJ8yivTOOgL/ZC8KWj4rs4VwCFYnISJ5iZSVAws=
Received: from TYCPR01CA0178.jpnprd01.prod.outlook.com (2603:1096:400:2b2::19)
 by TYCPR01MB8440.jpnprd01.prod.outlook.com (2603:1096:400:15d::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 16 Dec
 2026 15:36:32 +0000
Received: from TY1PEPF0000BAD7.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b2:cafe::74) by TYCPR01CA0178.outlook.office365.com
 (2603:1096:400:2b2::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 15:36:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF0000BAD7.mail.protection.outlook.com (10.167.240.36) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 15:36:31 +0000
Received: from ramesh-linux-pc.Home (unknown [10.24.8.51])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 9DB223000264;
	Thu, 17 Dec 2026 00:36:28 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: sashiko-reviews@lists.linux.dev
Cc: biju.das.jz@bp.renesas.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	geert+renesas@glider.be,
	magnus.damm@gmail.com,
	wsa+renesas@sang-engineering.com,
	cosmin-gabriel.tanislav.xa@renesas.com,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: renesas: r9a08g046l48-smarc: Enable MTU3a on PMOD
Date: Wed, 16 Dec 2026 15:36:27 +0000
Message-ID: <20261216153627.151976-1-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-273241@kernel.org>
References: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com> <20261216143034.135345-5-ramesh.shanmugasundaram.vt@renesas.com> <sashiko-outbox-273241@kernel.org>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY1PEPF0000BAD7:EE_|TYCPR01MB8440:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: b68ff401-49c8-48d2-e1e1-08df5b8a5c28
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|7416014|376014|4143699003|11063799006|261026121527099003|261022105027099003|261026140227099003|18002099003|22082099003|56012099006|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rYwcMMMJUkEGuyZ0FTEqWeEmHw2eD9g8m68UzfvHpBhMubg4gzCOLR+u0skrkUzMb9A2XiLEMCRBBnZVpM9ZyOAQU2OSWHRZBKYnoA+A+JokiOyvH8/201DrLp7mhbA2cuyq3K+chGZhkPksZ8iRR3YKmOU6suy/+JrExL08MIVf5+yCkzveVHoKze6nj3l2K+QDtCUEHhVqqcY99tG3RQK7MQcHhRljx02FAGycYOxsJ2acFw+l5XaFVMU87YAzdpv42C5tVQHMaeptwyluOtrABRjh6sgUjMxOtWVf1YBm9d8BsYRDAWd3VA6d/nRBSr+YVvy9VvspPS7WRcAnYYwcLfgt2SRG/zW89BvUCIzNDRaK7lsQbFwMSkFhH1U1KFcmnv0TfEgQeVbPtE0pQFBT3YRUEl3DRuNeaEmqjUXmzTZ4NBqFx8UTvQ2TG3zSv5+59AsZrZYIST8K7SUVl+fm1zNeC+ndBQtNouimKpzNXlFC/AV2b+679TywGnQ8Y4VMkogoEjWI0yIns1vpvdFEmEcwWFwbAjImYXc+RoPGqTVgh/7RsnKhVkEIxfM5X09ZMU96PYyS5kO68NbbkjSUDFfPIog6gNCpFpzLhlvZ8xn+IFsQvNTpu9Vc15WL/skEwBdEGNYJoy8mfRKy7sTvw9joCk/x9/xbD3vVrvOG9p8mOMIOMnmx9sKYEWV/RezIHDgkLY26jMr23HKq5Q==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(7416014)(376014)(4143699003)(11063799006)(261026121527099003)(261022105027099003)(261026140227099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Z4WK9/VQ0Cs8RLZsWh/f/RUTdiSXodISH14ac7YnHHC5Gms4lSZrWdnx5MLtSUm1odKA2KSwIlnVEo3c5jtT9Ev6LiXSe4kUnBMx7vvnodI/ovRdX55Uc5Y6trybgkIRnSj5Qp9U9HMI51yVtzogpyGOwVw8FltSjrTitrafmJPw1N36oYg589gRwClF+5DxzCKChHwBUiQ/MoWiU3Gx+3XzRqFBuCwXGaORtmsx4eZqxdXKHV5X9MVDMmqv6h3V8psiWOaaVeZDrryMKEj3ToS3mXPu8rtFR1NgvihVKNu7FT6S7Td9W1vGX/Dd/e1PeY5PukiIJJbe6Fh1zPfY2mnz/Guga9w+EBWVaRdI7TAE62OPVubXYrFsnujMwFQkFIsLySUhZ2A7JdNIgQO2zt3g6IcEfmH4R6TlU4tIX4xJPSUdwqzzAN3tWLKZpvHu
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:36:31.9194
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b68ff401-49c8-48d2-e1e1-08df5b8a5c28
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF0000BAD7.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB8440

Hi,

On Wed, Dec 16, 2026 at 02:43:00PM +0000, sashiko-bot@kernel.org wrote:
>> +	mtu3_pins: mtu3 {
>> +		mtu3-ext-clk-input-pin {
>> +			pinmux = <RZG3L_PORT_PINMUX(8, 4, 14)>, /* MTU_CLK_C */
>> +				 <RZG3L_PORT_PINMUX(8, 5, 14)>; /* MTU_CLK_D */
>> +		};
>> +
>> +		mtu3-pwm {
>> +			pinmux = <RZG3L_PORT_PINMUX(K, 0, 14)>; /* MTU4_IOC_A */
>> +		};
>> +	};
>
> Should both subnodes of mtu3_pins set power-source = <1800>?

Yes. P84, P85 and PK0 belong to the PVDD1833_OTH_ISO domain, which is
supplied at 1.8 V on the SMARC SoM.

The MTU3a pins should not rely on the RSCI or RSPI pin groups to set
the shared POC bit. I will add power-source = <1800> to both subnodes
in v2.

Thanks,
Ramesh

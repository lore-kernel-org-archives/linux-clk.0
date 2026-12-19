Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797691298;
	b=BmFstDlniADLdlWCNSXnzVPIpiVbDAnti+ebt//edjJarVYM0z7ztTS/VLOuuoK19wR+
	 GCX/H4ylWoItL7PKAFvBugID3VlwhegEMAkhpHfc59pbibGZ8TmVlynA5rN7CjPG2vwuM
	 4NkTrMf7CI7i1kQ5PCiKVeD9Pxk5OnEe8Pacovy9wUeXZNRryQKafo563RrvSX1FiSK3O
	 28FB6nrFW1xDpY2sSct2CvgLSrnW0FiS+qjaIyoaNZb3htNTAZhtbHVBQYgB953e0x1uG
	 adWFkwDyx0yvc7HYhQbEP2fp4xKm/E/JKqMqxj8CIiiRbIkOL6grV6REupMrbXMuJYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691298;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nx8Zjk6etgT8Ws+dsLwd8V/X+wwMgD4hbYubHOxtx4U=;
	b=gJ1m2F1CmPBDPnWQ2yqJ1DoL6ubGsMuImc4qOpzliQZ3SuyGZGNWDyHziUSpBwI8mBa5
	 3JmVeJNU1EoK9U/H6jdPHU6tDKEp8a6jxbXwFFkIJoCD3Gkj0Oa2Og/H9jwmUf4rEp8oF
	 VO6QC0+YNKPsFiJhpPKOtocHdcZCx/jD3j4aCZULvRQEljCqLWKP3WcrJlzFqvry6/qXf
	 rJSFrHusWDyGycHUeuohKrFXKgA0yxtW2UjQQCNM9A1QAF3p3cQCjHLdv1Kmp8FMN762s
	 mFkW4MJkC+JqDz7l5V/6aZvyRwNhv74VZ6rH1lAv7XwbaFRsKCbqYb8K9HkL1i3Riyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=mIgHR7U7;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=E7BwgmF3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D40606A336;
	Sat, 19 Dec 2026 14:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61D40606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=mIgHR7U7;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=E7BwgmF3
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJCFx5M3454415;
	Sat, 19 Dec 2026 08:41:20 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=nx8Zjk6etgT8Ws+dsLwd8V/X+wwMgD4hbYubHOxtx
	4U=; b=mIgHR7U7KdY0nOX0GjT7p1zwsdoc5lR4aDcRXAmEzx79ulv3OGeY2wtOM
	CFIhKn/4i7ZLB1BymjRgNhlN8Vlr7K236gt9jjaO8WseF72o1N67mnHlxQqIKxiG
	//zejCvAZunGwKJMxyTk/0OaQASUpE1nqbPLdwKZikeeoRWzPTV+e3Ziv2KXWALy
	AoCGxqGN3pmp3Jc6WVX+hkEMOYuzmMHS+0bMOMQ2NRzCcx4kl/w6kYAat82loaGp
	tpMKKBlymltzuVlUlaXCttC5u98ytGbrO1UjMcImVep4THgoUqgNLW4CZaFZ/YJn
	St/V3NAMS7TNUQL3ttEgFRdT/jcAg==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013060.outbound.protection.outlook.com [40.107.201.60])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jnngkgyvk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 19 Dec 2026 08:41:19 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pbx+9s2eBqAkrVtl45lOupODlUkijxf29wN+mhbqA9YQF89s4lEmLX+5vcTazRe3Q8fTyMyC7fuIcoyBLPrGCDyGu6Pz309JJ3lNSli00fg+Nz7+RVBwc2uk/4VK3HEJTrOYn5Q6U168TlF41ou+rgAU9ca9PglnWeaVjFbieQgV06KbJ0tBwGzncMk5KT0SneYM8MCFMPufotCB5VV2yxqqio9t1zLrXRWThyfe2a8WN5KGd70rtV3ogjyYvWJZXoEPZqd1ObPnOY9qCLCTItwpPWki0h+306fk+Ej8xzb7GODdBmoABKy6kHj8zKabQN5Sf1bvZY6ll/Fo60yQBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nx8Zjk6etgT8Ws+dsLwd8V/X+wwMgD4hbYubHOxtx4U=;
 b=bXEl27LPLtKXlGibu5sWwj+vMZYrZXfTIT1hvDZwplt6qKiIM6or7DZTZo37FVNfBvNYsOGluyc7v5Ln2ko+ZPhVApK957ireZMk7firvbjanoaZKol443dI8fCyyAdaTlpJptP7OLhqjyPlrn/b1ZZnkRGDDqQGsTbAfFy3ccmgHH2n8u5q9c1CCK88U5olO6Pq19/S/NAAR2czxCCuU4gWhkwn4IQrEYZ7KgKtHU2SsV1uqabtxEVY7z+lHasRWidDoQ0kufAlOF1aKjvqIVYnUeEXLhfjmTG+3T5HWQztqic98NKkpuGggrjAUXy/hGgzurWludB2u4nb2oQmVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=bang-olufsen.dk smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nx8Zjk6etgT8Ws+dsLwd8V/X+wwMgD4hbYubHOxtx4U=;
 b=E7BwgmF3jW+wxJN8SFXQihBhbgQPwKUMEfYp9DJkrNQPkDeb+0CV6+cdks6hhAnyDd5vyGRaROpjO8Ls/o/m6cANpuuK9TJycgzqYzbM2HrKZI/ZjI9aK4cw/sjDCQlvY7ejwBzdQ93ufJU8OqCkb8ySpy46G/lHEPzwS05o5nw=
Received: from CH0PR03CA0250.namprd03.prod.outlook.com (2603:10b6:610:e5::15)
 by IA3PR10MB8185.namprd10.prod.outlook.com (2603:10b6:208:509::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Sat, 19 Dec
 2026 14:41:11 +0000
Received: from CH7PEPF0000001B.namprd21.prod.outlook.com
 (2603:10b6:610:e5:cafe::44) by CH0PR03CA0250.outlook.office365.com
 (2603:10b6:610:e5::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sat,
 19 Dec 2026 14:41:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CH7PEPF0000001B.mail.protection.outlook.com (10.167.244.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Sat, 19 Dec 2026 14:41:09 +0000
Received: from DFLE210.ent.ti.com (10.64.6.68) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 19 Dec
 2026 08:40:45 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 19 Dec
 2026 08:40:45 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sat, 19 Dec 2026 08:40:45 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BJEejHj2353615;
	Sat, 19 Dec 2026 08:40:45 -0600
From: Sen Wang <sen@ti.com>
To: Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney
	<bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        "Linus
 Walleij" <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
CC: Sen Wang <sen@ti.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        =?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
        <mfd@lists.linux.dev>, <linux-clk@vger.kernel.org>,
        <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Devarsh Thakkar <devarsht@ti.com>,
        =?UTF-8?q?Alvin=20=C5=A0ipraga?= <alsi@bang-olufsen.dk>
Subject: [PATCH v10 3/4] clk: Add TI CDCE6214 clock driver
Date: Sat, 19 Dec 2026 08:40:22 -0600
Message-ID: <20261219144030.1613133-4-sen@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219144030.1613133-1-sen@ti.com>
References: <20261219144030.1613133-1-sen@ti.com>
X-Mailing-List: linux-clk@vger.kernel.org
List-Id: <linux-clk.vger.kernel.org>
List-Post: <mailto:linux-clk@vger.kernel.org>
List-Help: <mailto:linux-clk+help@vger.kernel.org>
List-Subscribe: <mailto:linux-clk+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-clk+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-clk+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001B:EE_|IA3PR10MB8185:EE_
X-MS-Office365-Filtering-Correlation-Id: 390e5f97-2e79-4c87-6cd4-08df5dde1f53
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|7416014|376014|82310400026|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261102123227099003|261021121427099003|261009223027099003|6133799003|56012099006|5023799004|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	a2wu0FoiW5R2ULjC05uwsM6oAOG6iHdpo48ZH8vP6JTKI9etS25OHGZzsM57CZtqaGVB6blISJvXGKuOneprgtxwffEhg7GOUJOK+TQZHZIauNycnBG4JyzIW6UqFSU4Mqx0SNaNNyTWDSkTsthUWT5UeAe0fBy3WazgR9HMk1A1ipie1ujbYkUQPh3VMNndBDmVpD7e77VFywkeI7/xjHC/rMXs2ODFfjnJhMl10CGLQbZOK+c7kzRC5+pUqSs+kaLhXytyXoamQ0VpTZHZ2aZigcoxJorl6BHYNq0ruUn++qQqym9wFAxLJuZAgvxh2XMuMSCuTUdLHtUrIxqugcqdk297zv+lzYDf3/VjK6EnEKGpQplJdvTLHDmkPiBzTX4IlXB3oN1s23dHNEk7kvM8EQsmaL2lSZai+zhZeOzIg6uK4JiqL+hhvwtes2/4XimOA+H+1jj7r905ah7KzwVd6Qx6nkxfM4UZ5P5eisl/CLC80wGd99Z6Su7ly2gt+whX7JVgpjsrpPLRas5+gJ9mceqt4h5hcaUfbswW4Gxc4xe3yTKKliqZwOpAmg1lsXwQwLihQtcvcyHxPaJrXKXWGOKzUb9eCKegN9dp46blJP0q2P/1BLuqSBwluIL+hWKk4Bq8t/Juj6fohBiRo39p54hhBefYF+iQr3kuI18=
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(7416014)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rrVpj+sjQGjy2xls/3q1lwBLgd4a5zGJrKvawX/GCfUtj5dt2ZasJ9Y7MI9pHcRTgaX9EXwm5o/XsI7U9EdQ2vhfJxlkSOKAy9dRVKzCxuBlN0Xzdk1uFAprZjpNY8E1FpnWlC+jbSxZRj8TCyNKbKIX8phqivmhG9EB4ZJj5bFHXvgL/lH34DSWSSnTCsSC2meunsj0/QL0j1/YCi2xZhNFaOSzn3bMhrXAd3xDbE4PNgL6AnbXSMKMbZQkU8lpxx3iatvUxRl9giK9KZtlCV6MZ9A9trBczVV54Znw1BMYw5SQWKM0LvvGjbMGA+O274razKeN9my0Jdpxr8u3t40bpFpsbzSq18F76gRyJQtGAXg+kaQ3OCuWAc8psIQlngt03/xTe1Juu54+OhwF27UEEJNxZXTe7DhJBArnJI8lVA3O8pBUY5LYtB3AQDGW
X-Exchange-RoutingPolicyChecked:
	YOwBko5zNVh5wxGoD48Nw7C4b/mTylFjHKOE6IhJoAaiyBTtWuMrDwNqluYIVnSEN03l65zVv8pS5gZH6f8NrhHso6E+O/mUJXRCn8nkhgr4PtnQ03iGbo8JRONB2hq6VC6EGEHEkHu6Amgs0cmfGFkuonBKTpaUqpjwbLVLHvmheGZQkHF9UrJVzCOTXAAY87JUWdYN6WbpkqJOp9tem4d3rUW8cwTenMuQH6L8C+sRj6wiVlJG/cdRLVnCVn329iozT9RrkM3T/EtMX/dcKzbxXWZbV4PKAUmjUloEQiQUnBWRGdsDDJUJfG1MCJW+NFEYML6E3zT7eEZh0CgsNg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 14:41:09.8540
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 390e5f97-2e79-4c87-6cd4-08df5dde1f53
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF0000001B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB8185
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA1OCBTYWx0ZWRfX7jprno6bL6aN
 iHE6SUI8pPICwxSRPeit03uTbCTsB90wiuYLnfjM38hEDXiFNC2akU5N6nZgEXwEfh66F2J+VS5
 5IEH7mBQiMrODkPptYlmmaUUxzOvbz5/VjFMuy6++DnXEWICTS2U6XuP6lkiA61KG3Lhp0sulQJ
 MTqlmsPPQnbxM38H6goR5BORWSUH2P7kjO28YULbRgApTz4jpXCr/2Y6cZD987/qZFZtuA+euEw
 m93UE6x02r3b0C8EFIhxELxrt61ER0QU8zNpp1T9IEN8PH3JKv/ejUw3sfAjxifpOR0jdLp4PQ7
 DR7wkJBc3DVbriFVf9OftHDXlF52ihD8m97u9VGj+bdyMzt52ac2HhZWaXwMVtWfwfOzkQHno4K
 2VQYYGAlV1XDqMC3lRut3fFdbSfW7TvgYu7ygWXDXb73k8vbEegNtYK4RzPgDyd1o48xFr3/c66
 ntXF9fOwqz7ok/NqLtQ==
X-Authority-Analysis: v=2.4 cv=XvRvqlF9 c=1 sm=1 tr=0 ts=6b26978f cx=c_pps
 a=qSo88s0AsKk38onbse8luQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=0g99WZeLnZzLEDK2F0oA:9
 a=v67emzUJltopBOcI:21 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: lHODnGKmCiJDhqPi8Oj7niN4gqoTCGZo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA1OCBTYWx0ZWRfXyfMgSaH3rpcR
 1Csj+tdd8Qfeplnu1h0A6JHKRwFmxLjNMgg8JX4U141SSS10KqZ3ZXcWk52lfqXAgWjAfw08A2k
 X/j2bRStUqGF2+rUknn0vWSxU21TqUM=
X-Proofpoint-ORIG-GUID: lHODnGKmCiJDhqPi8Oj7niN4gqoTCGZo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 impostorscore=0 priorityscore=1501 phishscore=0
 clxscore=1011 bulkscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190058

From: Sascha Hauer <s.hauer@pengutronix.de>

The CDCE6214 is a Ultra-Low Power Clock Generator With One PLL, Four
Differential Outputs, Two Inputs, and Internal EEPROM. This patch adds
a common clk framework driver for this chip.

- Two inputs (PRIREF and SECREF)
- Programmable 8bit divider or x2 multiplier between input and PLL
- 16b integer / 24bit fractional PLL
- Two programmable /4, /5, /6 dividers after PLL (PSA/PSB)
- Four outputs (OUT1-OUT4) with programmable 14b dividers,
  muxable between PSA, PSB and PLL input
- One output (OUT0) fed from PLL input

All clocks are registered without parent rate propagation, so each of
the clocks must be configured separately via device tree or consumer.

The driver binds to the clock child of the CDCE6214 MFD core. It waits
for the pin controller of the same device so the inputs and outputs are
configured before the clocks are set up.

Signed-off-by: Alvin Šipraga <alsi@bang-olufsen.dk>
Signed-off-by: Sascha Hauer <s.hauer@pengutronix.de>
[sen: moved to a platform driver below the MFD core, clock indices from
 the binding without driver-local reference input indices, per-clock
 register table instead of per-output switch statements, generic divider
 helpers and a regular gate for PSA/PSB, select SECREF only when a secref
 clock is described, an internal reference clock as input clock as the
 parent of OUT0 and of the input clock of OUT1-OUT4, REF_CH_MUX cleared
 so the outputs get the reference input, the IP_REF_TO_OUTn_EN enable set
 while an output selects the input clock, and an internal PFD clock
 with the reference divider and doubler as the PLL parent, so OUT0 reports
 the reference input rate]
Co-developed-by: Sen Wang <sen@ti.com>
Signed-off-by: Sen Wang <sen@ti.com>
---
 drivers/clk/Kconfig        |  10 +
 drivers/clk/Makefile       |   1 +
 drivers/clk/clk-cdce6214.c | 771 +++++++++++++++++++++++++++++++++++++
 3 files changed, 782 insertions(+)
 create mode 100644 drivers/clk/clk-cdce6214.c

diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
index 97db129f184e..d20c613474b5 100644
--- a/drivers/clk/Kconfig
+++ b/drivers/clk/Kconfig
@@ -179,6 +179,16 @@ config COMMON_CLK_BM1880
 	help
 	  This driver supports the clocks on Bitmain BM1880 SoC.
 
+config COMMON_CLK_CDCE6214
+	tristate "Clock driver for TI CDCE6214 clock synthesizer"
+	depends on MFD_CDCE6214
+	help
+	  This driver supports TI CDCE6214 programmable 1-PLL clock synthesizer.
+	  It registers the PLL, the PSA and PSB post dividers and the OUT0 to
+	  OUT4 outputs as clocks.
+	  Input and output signal types are set by the CDCE6214 pin
+	  configuration driver.
+
 config COMMON_CLK_CDCE706
 	tristate "Clock driver for TI CDCE706 clock synthesizer"
 	depends on I2C
diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
index 99377a13ebc5..d5057482ef10 100644
--- a/drivers/clk/Makefile
+++ b/drivers/clk/Makefile
@@ -62,6 +62,7 @@ obj-$(CONFIG_COMMON_CLK_AXI_CLKGEN)	+= clk-axi-clkgen.o
 obj-$(CONFIG_ARCH_AXXIA)		+= clk-axm5516.o
 obj-$(CONFIG_COMMON_CLK_BD718XX)	+= clk-bd718x7.o
 obj-$(CONFIG_COMMON_CLK_BM1880)		+= clk-bm1880.o
+obj-$(CONFIG_COMMON_CLK_CDCE6214)	+= clk-cdce6214.o
 obj-$(CONFIG_COMMON_CLK_CDCE706)	+= clk-cdce706.o
 obj-$(CONFIG_COMMON_CLK_CDCE925)	+= clk-cdce925.o
 obj-$(CONFIG_ARCH_CLPS711X)		+= clk-clps711x.o
diff --git a/drivers/clk/clk-cdce6214.c b/drivers/clk/clk-cdce6214.c
new file mode 100644
index 000000000000..2537daa981aa
--- /dev/null
+++ b/drivers/clk/clk-cdce6214.c
@@ -0,0 +1,771 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Driver for the TI CDCE6214 clock generator
+ *
+ * datasheet available at https://www.ti.com/lit/gpn/cdce6214
+ *
+ * Copyright (c) 2023 Alvin Šipraga <alsi@bang-olufsen.dk>
+ * Copyright (c) 2025 Sascha Hauer <s.hauer@pengutronix.de>
+ * Copyright (c) 2026 Sen Wang <sen@ti.com>
+ */
+
+#include <linux/of.h>
+#include <linux/clk-provider.h>
+#include <linux/gpio/consumer.h>
+#include <linux/mfd/cdce6214.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/bitfield.h>
+#include <linux/pinctrl/pinctrl.h>
+#include <dt-bindings/clock/ti,cdce6214.h>
+
+#define CDCE6214_VCO_MIN 2335000000
+#define CDCE6214_VCO_MAX 2625000000
+#define CDCE6214_PLL_NDIV_MIN 24
+#define CDCE6214_DENOM_DEFAULT 0x1000000
+
+/* Internal reference input mux and PLL reference, without a binding index */
+#define CDCE6214_CLK_REF	(CDCE6214_CLK_PSB + 1)
+#define CDCE6214_CLK_PFD	(CDCE6214_CLK_PSB + 2)
+
+static const char * const clk_names[] = {
+	[CDCE6214_CLK_OUT0] = "out0",
+	[CDCE6214_CLK_OUT1] = "out1",
+	[CDCE6214_CLK_OUT2] = "out2",
+	[CDCE6214_CLK_OUT3] = "out3",
+	[CDCE6214_CLK_OUT4] = "out4",
+	[CDCE6214_CLK_PLL] = "pll",
+	[CDCE6214_CLK_PSA] = "psa",
+	[CDCE6214_CLK_PSB] = "psb",
+	[CDCE6214_CLK_REF] = "ref",
+	[CDCE6214_CLK_PFD] = "pfd",
+};
+
+#define CDCE6214_NUM_CLOCKS	ARRAY_SIZE(clk_names)
+
+struct cdce6214;
+
+struct cdce6214_clock {
+	struct clk_hw hw;
+	struct cdce6214 *priv;
+	unsigned int index;
+};
+
+struct cdce6214 {
+	struct device *dev;
+	struct regmap *regmap;
+	struct gpio_desc *reset_gpio;
+	struct cdce6214_clock clk[CDCE6214_NUM_CLOCKS];
+};
+
+static inline struct cdce6214_clock *hw_to_cdce6214_clk(struct clk_hw *hw)
+{
+	return container_of(hw, struct cdce6214_clock, hw);
+}
+
+static struct clk_hw *cdce6214_of_clk_get(struct of_phandle_args *clkspec,
+					  void *data)
+{
+	struct cdce6214 *priv = data;
+	unsigned int idx = clkspec->args[0];
+
+	if (idx > CDCE6214_CLK_PSB)
+		return ERR_PTR(-EINVAL);
+
+	return &priv->clk[idx].hw;
+}
+
+static int cdce6214_configure(struct cdce6214 *priv)
+{
+	unsigned int refsel = R2_REFSEL_SW_PRIREF;
+
+	if (of_property_match_string(priv->dev->of_node, "clock-names", "secref") >= 0)
+		refsel = R2_REFSEL_SW_SECREF;
+
+	regmap_update_bits(priv->regmap, R2, R2_REFSEL_SW,
+			   FIELD_PREP(R2_REFSEL_SW, refsel));
+	regmap_clear_bits(priv->regmap, R25, R25_REF_CH_MUX);
+
+	return 0;
+}
+
+static unsigned long cdce6214_clk_pfd_recalc_rate(struct clk_hw *hw,
+						  unsigned long parent_rate)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	struct cdce6214 *priv = clock->priv;
+	unsigned int val, div;
+
+	regmap_read(priv->regmap, R25, &val);
+
+	div = FIELD_GET(R25_IP_RDIV, val);
+
+	if (!div)
+		return parent_rate * 2;
+
+	return DIV_ROUND_UP_ULL((u64)parent_rate, div);
+}
+
+static int cdce6214_clk_pfd_determine_rate(struct clk_hw *hw,
+					   struct clk_rate_request *req)
+{
+	unsigned long parent_rate = req->best_parent_rate;
+	unsigned int div;
+
+	if (!parent_rate)
+		return -EINVAL;
+
+	/* Use the doubler when it is closer than a divider of 1 */
+	if (req->rate > parent_rate + parent_rate / 2) {
+		req->rate = parent_rate * 2;
+		return 0;
+	}
+
+	div = DIV_ROUND_CLOSEST(parent_rate, max(req->rate, 1UL));
+	div = clamp_t(unsigned int, div, 1, R25_IP_RDIV);
+
+	req->rate = DIV_ROUND_UP_ULL((u64)parent_rate, div);
+
+	return 0;
+}
+
+static int cdce6214_clk_pfd_set_rate(struct clk_hw *hw, unsigned long rate,
+				     unsigned long parent_rate)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	struct cdce6214 *priv = clock->priv;
+	unsigned int div;
+
+	if (rate > parent_rate) {
+		regmap_update_bits(priv->regmap, R25, R25_IP_RDIV, FIELD_PREP(R25_IP_RDIV, 0));
+		return 0;
+	}
+
+	div = DIV_ROUND_CLOSEST(parent_rate, rate);
+	if (div > R25_IP_RDIV)
+		div = R25_IP_RDIV;
+
+	regmap_update_bits(priv->regmap, R25, R25_IP_RDIV, FIELD_PREP(R25_IP_RDIV, div));
+
+	return 0;
+}
+
+static u8 cdce6214_clk_ref_get_parent(struct clk_hw *hw)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	struct cdce6214 *priv = clock->priv;
+	unsigned int val;
+
+	regmap_read(priv->regmap, R2, &val);
+
+	/*
+	 * REFSEL_SW values 0 and 1 leave the selection to the REFSEL pin, which
+	 * we cannot read back. cdce6214_configure() switches to register
+	 * control, so this is not expected here.
+	 */
+	if (FIELD_GET(R2_REFSEL_SW, val) == R2_REFSEL_SW_SECREF)
+		return 1;
+
+	return 0;
+}
+
+static int cdce6214_clk_ref_set_parent(struct clk_hw *hw, u8 index)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	struct cdce6214 *priv = clock->priv;
+	unsigned int sel = index ? R2_REFSEL_SW_SECREF : R2_REFSEL_SW_PRIREF;
+
+	return regmap_update_bits(priv->regmap, R2, R2_REFSEL_SW,
+				  FIELD_PREP(R2_REFSEL_SW, sel));
+}
+
+static const struct clk_ops cdce6214_clk_ref_ops = {
+	.determine_rate = clk_hw_determine_rate_no_reparent,
+	.get_parent = cdce6214_clk_ref_get_parent,
+	.set_parent = cdce6214_clk_ref_set_parent,
+};
+
+static const struct clk_ops cdce6214_clk_pfd_ops = {
+	.recalc_rate = cdce6214_clk_pfd_recalc_rate,
+	.determine_rate = cdce6214_clk_pfd_determine_rate,
+	.set_rate = cdce6214_clk_pfd_set_rate,
+};
+
+static const struct clk_ops cdce6214_clk_out0_ops = {};
+
+struct cdce6214_clk_data {
+	unsigned int reg;
+	u32 mux_mask;
+	u32 div_mask;
+	u32 pd_mask;
+	u32 ref_en_mask;
+};
+
+#define CDCE6214_CH_MUX_INPUT_CLK	3
+
+static const struct cdce6214_clk_data cdce6214_clk_data[CDCE6214_NUM_CLOCKS] = {
+	[CDCE6214_CLK_OUT1] = {
+		.reg = R56,
+		.mux_mask = R56_CH1_MUX,
+		.div_mask = R56_CH1_DIV,
+		.pd_mask = R4_CH1_PD,
+		.ref_en_mask = R25_IP_REF_TO_OUT1_EN,
+	},
+	[CDCE6214_CLK_OUT2] = {
+		.reg = R62,
+		.mux_mask = R62_CH2_MUX,
+		.div_mask = R62_CH2_DIV,
+		.pd_mask = R4_CH2_PD,
+		.ref_en_mask = R25_IP_REF_TO_OUT2_EN,
+	},
+	[CDCE6214_CLK_OUT3] = {
+		.reg = R67,
+		.mux_mask = R67_CH3_MUX,
+		.div_mask = R67_CH3_DIV,
+		.pd_mask = R4_CH3_PD,
+		.ref_en_mask = R25_IP_REF_TO_OUT3_EN,
+	},
+	[CDCE6214_CLK_OUT4] = {
+		.reg = R72,
+		.mux_mask = R72_CH4_MUX,
+		.div_mask = R72_CH4_DIV,
+		.pd_mask = R4_CH4_PD,
+		.ref_en_mask = R25_IP_REF_TO_OUT4_EN,
+	},
+	[CDCE6214_CLK_PSA] = {
+		.reg = R47,
+		.div_mask = R47_PLL_PSA,
+		.pd_mask = R5_PLL_PSA_PD,
+	},
+	[CDCE6214_CLK_PSB] = {
+		.reg = R47,
+		.div_mask = R47_PLL_PSB,
+		.pd_mask = R5_PLL_PSB_PD,
+	},
+};
+
+static unsigned int cdce6214_clk_out_mask(unsigned int index)
+{
+	return cdce6214_clk_data[index].pd_mask;
+}
+
+static int cdce6214_clk_out_prepare(struct clk_hw *hw)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	struct cdce6214 *priv = clock->priv;
+	unsigned int mask = cdce6214_clk_out_mask(clock->index);
+
+	if (!mask)
+		return -EINVAL;
+
+	return regmap_clear_bits(priv->regmap, R4, mask);
+}
+
+static void cdce6214_clk_out_unprepare(struct clk_hw *hw)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	struct cdce6214 *priv = clock->priv;
+	unsigned int mask = cdce6214_clk_out_mask(clock->index);
+
+	if (!mask)
+		return;
+
+	regmap_set_bits(priv->regmap, R4, mask);
+}
+
+static int cdce6214_clk_out_is_prepared(struct clk_hw *hw)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	struct cdce6214 *priv = clock->priv;
+	unsigned int mask = cdce6214_clk_out_mask(clock->index);
+	unsigned int val;
+
+	if (!mask)
+		return -EINVAL;
+
+	regmap_read(priv->regmap, R4, &val);
+
+	return !(val & mask);
+}
+
+static unsigned long cdce6214_clk_out_recalc_rate(struct clk_hw *hw,
+						  unsigned long parent_rate)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	const struct cdce6214_clk_data *data = &cdce6214_clk_data[clock->index];
+	struct cdce6214 *priv = clock->priv;
+	unsigned int val, div;
+	unsigned long r;
+
+	regmap_read(priv->regmap, data->reg, &val);
+	div = field_get(data->div_mask, val);
+
+	if (!div)
+		div = 1;
+
+	r = DIV_ROUND_UP_ULL((u64)parent_rate, div);
+
+	return r;
+}
+
+static unsigned int cdce6214_get_out_div(unsigned long rate, unsigned long parent_rate)
+{
+	unsigned int div;
+
+	div = divider_get_val(max(rate, 1UL), parent_rate, NULL, 14, CLK_DIVIDER_ONE_BASED);
+
+	if (div < 1)
+		div = 1;
+
+	return div;
+}
+
+static int cdce6214_clk_out_determine_rate(struct clk_hw *hw,
+					   struct clk_rate_request *req)
+{
+	unsigned int div = cdce6214_get_out_div(req->rate, req->best_parent_rate);
+
+	req->rate = DIV_ROUND_UP_ULL((u64)req->best_parent_rate, div);
+
+	return 0;
+}
+
+static int cdce6214_clk_out_set_rate(struct clk_hw *hw, unsigned long rate,
+				     unsigned long parent_rate)
+{
+	unsigned int div = cdce6214_get_out_div(rate, parent_rate);
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	const struct cdce6214_clk_data *data = &cdce6214_clk_data[clock->index];
+	struct cdce6214 *priv = clock->priv;
+
+	regmap_update_bits(priv->regmap, data->reg, data->div_mask,
+			   field_prep(data->div_mask, div));
+
+	return 0;
+}
+
+static u8 cdce6214_clk_out_get_parent(struct clk_hw *hw)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	const struct cdce6214_clk_data *data = &cdce6214_clk_data[clock->index];
+	struct cdce6214 *priv = clock->priv;
+	unsigned int val, idx;
+
+	regmap_read(priv->regmap, data->reg, &val);
+	idx = field_get(data->mux_mask, val);
+
+	return idx;
+}
+
+static int cdce6214_clk_out_set_parent(struct clk_hw *hw, u8 index)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	const struct cdce6214_clk_data *data = &cdce6214_clk_data[clock->index];
+	struct cdce6214 *priv = clock->priv;
+
+	regmap_update_bits(priv->regmap, R25, data->ref_en_mask,
+			   index == CDCE6214_CH_MUX_INPUT_CLK ? data->ref_en_mask : 0);
+	regmap_update_bits(priv->regmap, data->reg, data->mux_mask,
+			   field_prep(data->mux_mask, index));
+
+	return 0;
+}
+
+static const struct clk_ops cdce6214_clk_out_ops = {
+	.prepare = cdce6214_clk_out_prepare,
+	.unprepare = cdce6214_clk_out_unprepare,
+	.is_prepared = cdce6214_clk_out_is_prepared,
+	.recalc_rate = cdce6214_clk_out_recalc_rate,
+	.determine_rate = cdce6214_clk_out_determine_rate,
+	.set_rate = cdce6214_clk_out_set_rate,
+	.get_parent = cdce6214_clk_out_get_parent,
+	.set_parent = cdce6214_clk_out_set_parent,
+};
+
+static int pll_calc_values(unsigned long parent_rate, unsigned long out,
+			   unsigned long *ndiv, unsigned long *num, unsigned long *den)
+{
+	u64 a;
+
+	if (!parent_rate || out < CDCE6214_VCO_MIN || out > CDCE6214_VCO_MAX)
+		return -EINVAL;
+
+	*den = 10000000;
+	*ndiv = out / parent_rate;
+	a = out % parent_rate;
+	a *= *den;
+	do_div(a, parent_rate);
+	*num = a;
+
+	return 0;
+}
+
+static unsigned long cdce6214_clk_pll_recalc_rate(struct clk_hw *hw,
+						  unsigned long parent_rate)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	struct cdce6214 *priv = clock->priv;
+	unsigned long ndiv, num, den;
+	unsigned int val;
+
+	regmap_read(priv->regmap, R30, &val);
+	ndiv = FIELD_GET(R30_PLL_NDIV, val);
+
+	regmap_read(priv->regmap, R31, &val);
+	num = FIELD_GET(R31_PLL_NUM_15_0, val);
+
+	regmap_read(priv->regmap, R32, &val);
+	num |= FIELD_GET(R32_PLL_NUM_23_16, val) << 16;
+
+	regmap_read(priv->regmap, R33, &val);
+	den = FIELD_GET(R33_PLL_DEN_15_0, val);
+
+	regmap_read(priv->regmap, R34, &val);
+	den |= FIELD_GET(R34_PLL_DEN_23_16, val) << 16;
+
+	if (!den)
+		den = CDCE6214_DENOM_DEFAULT;
+
+	return parent_rate * ndiv + DIV_ROUND_CLOSEST_ULL((u64)parent_rate * num, den);
+}
+
+static int cdce6214_clk_pll_determine_rate(struct clk_hw *hw,
+					   struct clk_rate_request *req)
+{
+	if (!req->best_parent_rate)
+		return -EINVAL;
+
+	req->rate = clamp(req->rate, CDCE6214_VCO_MIN, CDCE6214_VCO_MAX);
+
+	if (req->rate < req->best_parent_rate * CDCE6214_PLL_NDIV_MIN)
+		return -EINVAL;
+
+	req->min_rate = CDCE6214_VCO_MIN;
+	req->max_rate = CDCE6214_VCO_MAX;
+
+	return 0;
+}
+
+static bool cdce6214_pll_locked(struct cdce6214 *priv)
+{
+	unsigned int val;
+
+	regmap_read(priv->regmap, R7, &val);
+
+	return val & R7_LOCK_DET;
+}
+
+static int cdce6214_wait_pll_lock(struct cdce6214 *priv)
+{
+	unsigned int val;
+	int ret;
+
+	ret = regmap_read_poll_timeout(priv->regmap, R7, val,
+				       val & R7_LOCK_DET, 1000, 20000);
+	if (ret)
+		dev_err(priv->dev, "Timeout waiting for PLL lock\n");
+
+	return ret;
+}
+
+#define R5_PLL_POWER_BITS (R5_PLL_VCOBUFF_LDO_PD | \
+			   R5_PLL_VCO_LDO_PD | \
+			   R5_PLL_VCO_BUFF_PD)
+
+static int cdce6214_clk_pll_prepare(struct clk_hw *hw)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	struct cdce6214 *priv = clock->priv;
+
+	regmap_clear_bits(priv->regmap, R5, R5_PLL_POWER_BITS);
+
+	regmap_set_bits(priv->regmap, R0, RO_RECAL);
+
+	return cdce6214_wait_pll_lock(priv);
+}
+
+static void cdce6214_clk_pll_unprepare(struct clk_hw *hw)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	struct cdce6214 *priv = clock->priv;
+
+	regmap_set_bits(priv->regmap, R5, R5_PLL_POWER_BITS);
+}
+
+static bool cdce6214_clk_pll_powered(struct cdce6214 *priv)
+{
+	unsigned int val;
+
+	regmap_read(priv->regmap, R5, &val);
+
+	return (val & R5_PLL_POWER_BITS) == 0;
+}
+
+static int cdce6214_clk_pll_is_prepared(struct clk_hw *hw)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	struct cdce6214 *priv = clock->priv;
+
+	return cdce6214_pll_locked(priv);
+}
+
+static int cdce6214_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
+				     unsigned long parent_rate)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	struct cdce6214 *priv = clock->priv;
+	unsigned long ndiv, num, den;
+	int ret;
+
+	ret = pll_calc_values(parent_rate, rate, &ndiv, &num, &den);
+	if (ret < 0)
+		return ret;
+
+	regmap_update_bits(priv->regmap, R34, R34_PLL_DEN_23_16,
+			   FIELD_PREP(R34_PLL_DEN_23_16, den >> 16));
+	regmap_update_bits(priv->regmap, R33, R33_PLL_DEN_15_0,
+			   FIELD_PREP(R33_PLL_DEN_15_0, den & 0xffff));
+	regmap_update_bits(priv->regmap, R32, R32_PLL_NUM_23_16,
+			   FIELD_PREP(R32_PLL_NUM_23_16, num >> 16));
+	regmap_update_bits(priv->regmap, R31, R31_PLL_NUM_15_0,
+			   FIELD_PREP(R31_PLL_NUM_15_0, num & 0xffff));
+	regmap_update_bits(priv->regmap, R30, R30_PLL_NDIV,
+			   FIELD_PREP(R30_PLL_NDIV, ndiv));
+
+	regmap_update_bits(priv->regmap, R3, R3_FREQ_INC_DEC_REG_MODE | R3_FREQ_INC_DEC_EN,
+			   R3_FREQ_INC_DEC_REG_MODE | R3_FREQ_INC_DEC_EN);
+
+	if (cdce6214_clk_pll_powered(priv)) {
+		regmap_set_bits(priv->regmap, R0, RO_RECAL);
+		ret = cdce6214_wait_pll_lock(priv);
+	}
+
+	return ret;
+}
+
+static const struct clk_ops cdce6214_clk_pll_ops = {
+	.prepare = cdce6214_clk_pll_prepare,
+	.unprepare = cdce6214_clk_pll_unprepare,
+	.is_prepared = cdce6214_clk_pll_is_prepared,
+	.recalc_rate = cdce6214_clk_pll_recalc_rate,
+	.determine_rate = cdce6214_clk_pll_determine_rate,
+	.set_rate = cdce6214_clk_pll_set_rate,
+};
+
+static const struct clk_div_table cdce6214_psx_div_table[] = {
+	{ .val = 0, .div = 4 },
+	{ .val = 1, .div = 5 },
+	{ .val = 2, .div = 6 },
+	{ .val = 3, .div = 6 },
+	{ /* sentinel */ }
+};
+
+static int cdce6214_clk_psx_prepare(struct clk_hw *hw)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	struct cdce6214 *priv = clock->priv;
+	unsigned int mask = cdce6214_clk_data[clock->index].pd_mask;
+
+	return regmap_clear_bits(priv->regmap, R5, mask);
+}
+
+static void cdce6214_clk_psx_unprepare(struct clk_hw *hw)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	struct cdce6214 *priv = clock->priv;
+	unsigned int mask = cdce6214_clk_data[clock->index].pd_mask;
+
+	regmap_set_bits(priv->regmap, R5, mask);
+}
+
+static int cdce6214_clk_psx_is_prepared(struct clk_hw *hw)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	struct cdce6214 *priv = clock->priv;
+	unsigned int mask = cdce6214_clk_data[clock->index].pd_mask;
+	unsigned int val;
+
+	regmap_read(priv->regmap, R5, &val);
+
+	return !(val & mask);
+}
+
+static unsigned long cdce6214_clk_psx_recalc_rate(struct clk_hw *hw,
+						  unsigned long parent_rate)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	const struct cdce6214_clk_data *data = &cdce6214_clk_data[clock->index];
+	struct cdce6214 *priv = clock->priv;
+	unsigned int val;
+
+	regmap_read(priv->regmap, data->reg, &val);
+
+	return divider_recalc_rate(hw, parent_rate, field_get(data->div_mask, val),
+				   cdce6214_psx_div_table, 0, hweight32(data->div_mask));
+}
+
+static int cdce6214_clk_psx_determine_rate(struct clk_hw *hw,
+					   struct clk_rate_request *req)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	const struct cdce6214_clk_data *data = &cdce6214_clk_data[clock->index];
+
+	return divider_determine_rate(hw, req, cdce6214_psx_div_table,
+				      hweight32(data->div_mask), CLK_DIVIDER_ROUND_CLOSEST);
+}
+
+static int cdce6214_clk_psx_set_rate(struct clk_hw *hw, unsigned long rate,
+				     unsigned long parent_rate)
+{
+	struct cdce6214_clock *clock = hw_to_cdce6214_clk(hw);
+	const struct cdce6214_clk_data *data = &cdce6214_clk_data[clock->index];
+	struct cdce6214 *priv = clock->priv;
+	int div;
+
+	div = divider_get_val(rate, parent_rate, cdce6214_psx_div_table,
+			      hweight32(data->div_mask), CLK_DIVIDER_ROUND_CLOSEST);
+	if (div < 0)
+		return div;
+
+	return regmap_update_bits(priv->regmap, data->reg, data->div_mask,
+				  field_prep(data->div_mask, div));
+}
+
+static const struct clk_ops cdce6214_clk_psx_ops = {
+	.prepare = cdce6214_clk_psx_prepare,
+	.unprepare = cdce6214_clk_psx_unprepare,
+	.is_prepared = cdce6214_clk_psx_is_prepared,
+	.recalc_rate = cdce6214_clk_psx_recalc_rate,
+	.determine_rate = cdce6214_clk_psx_determine_rate,
+	.set_rate = cdce6214_clk_psx_set_rate,
+};
+
+static int cdce6214_clk_register(struct cdce6214 *priv)
+{
+	struct clk_init_data init[CDCE6214_NUM_CLOCKS] = { 0 };
+	struct clk_parent_data pdata_ref[2] = {};
+	struct clk_parent_data pdata_pfd = {};
+	struct clk_parent_data pdata_out0 = {};
+	struct clk_parent_data pdata_out[4] = {};
+	struct clk_parent_data pdata_pll = {};
+	struct clk_parent_data pdata_psx = {};
+	int i, ret;
+
+	pdata_ref[0].fw_name = "priref";
+	pdata_ref[1].fw_name = "secref";
+
+	init[CDCE6214_CLK_REF].ops = &cdce6214_clk_ref_ops;
+	init[CDCE6214_CLK_REF].num_parents = ARRAY_SIZE(pdata_ref);
+	init[CDCE6214_CLK_REF].parent_data = pdata_ref;
+
+	pdata_pfd.hw = &priv->clk[CDCE6214_CLK_REF].hw;
+	init[CDCE6214_CLK_PFD].ops = &cdce6214_clk_pfd_ops;
+	init[CDCE6214_CLK_PFD].num_parents = 1;
+	init[CDCE6214_CLK_PFD].parent_data = &pdata_pfd;
+
+	pdata_out0.hw = &priv->clk[CDCE6214_CLK_REF].hw;
+	init[CDCE6214_CLK_OUT0].ops = &cdce6214_clk_out0_ops;
+	init[CDCE6214_CLK_OUT0].num_parents = 1;
+	init[CDCE6214_CLK_OUT0].parent_data = &pdata_out0;
+	init[CDCE6214_CLK_OUT0].flags = CLK_SET_RATE_NO_REPARENT;
+
+	pdata_out[0].hw = &priv->clk[CDCE6214_CLK_PSA].hw;
+	pdata_out[1].hw = &priv->clk[CDCE6214_CLK_PSB].hw;
+	pdata_out[2].index = -1;
+	pdata_out[3].hw = &priv->clk[CDCE6214_CLK_REF].hw;
+
+	for (i = CDCE6214_CLK_OUT1; i <= CDCE6214_CLK_OUT4; i++) {
+		init[i].ops = &cdce6214_clk_out_ops;
+		init[i].num_parents = ARRAY_SIZE(pdata_out);
+		init[i].parent_data = pdata_out;
+		init[i].flags = CLK_SET_RATE_NO_REPARENT;
+	}
+
+	init[CDCE6214_CLK_PLL].ops = &cdce6214_clk_pll_ops;
+	init[CDCE6214_CLK_PLL].num_parents = 1;
+	pdata_pll.hw = &priv->clk[CDCE6214_CLK_PFD].hw;
+	init[CDCE6214_CLK_PLL].parent_data = &pdata_pll;
+
+	pdata_psx.hw = &priv->clk[CDCE6214_CLK_PLL].hw;
+	for (i = CDCE6214_CLK_PSA; i <= CDCE6214_CLK_PSB; i++) {
+		init[i].ops = &cdce6214_clk_psx_ops;
+		init[i].num_parents = 1;
+		init[i].parent_data = &pdata_psx;
+	}
+
+	for (i = 0; i < CDCE6214_NUM_CLOCKS; i++) {
+		struct cdce6214_clock *clk = &priv->clk[i];
+		char name[128];
+
+		if (!init[i].ops)
+			continue;
+
+		snprintf(name, sizeof(name), "%s_%s", dev_name(priv->dev), clk_names[i]);
+		init[i].name = name;
+		clk->hw.init = &init[i];
+		clk->priv = priv;
+		clk->index = i;
+		ret = devm_clk_hw_register(priv->dev, &clk->hw);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int cdce6214_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct cdce6214 *priv;
+	int ret;
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->dev = dev;
+	dev_set_drvdata(dev, priv);
+
+	if (IS_ENABLED(CONFIG_PINCTRL_CDCE6214) && !of_pinctrl_get(dev->parent->of_node))
+		return dev_err_probe(dev, -EPROBE_DEFER, "pin controller not ready\n");
+
+	device_set_of_node_from_dev(dev, dev->parent);
+
+	priv->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LOW);
+	if (IS_ERR(priv->reset_gpio)) {
+		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio),
+				     "failed to get reset gpio\n");
+	}
+
+	priv->regmap = dev_get_regmap(dev->parent, NULL);
+	if (!priv->regmap)
+		return dev_err_probe(dev, -ENODEV, "failed to get regmap\n");
+
+	ret = cdce6214_configure(priv);
+	if (ret)
+		return ret;
+
+	ret = cdce6214_clk_register(priv);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to register clocks\n");
+
+	return devm_of_clk_add_hw_provider(dev, cdce6214_of_clk_get, priv);
+}
+
+static struct platform_driver cdce6214_driver = {
+	.driver = {
+		.name = "cdce6214-clk",
+		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
+	},
+	.probe = cdce6214_probe,
+};
+module_platform_driver(cdce6214_driver);
+
+MODULE_AUTHOR("Alvin Šipraga <alsi@bang-olufsen.dk>");
+MODULE_AUTHOR("Sascha Hauer <s.hauer@pengutronix.de>");
+MODULE_AUTHOR("Sen Wang <sen@ti.com>");
+MODULE_DESCRIPTION("TI CDCE6214 driver");
+MODULE_LICENSE("GPL");
+MODULE_ALIAS("platform:cdce6214-clk");
-- 
2.56.1


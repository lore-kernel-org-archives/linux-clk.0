Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797691296;
	b=eDPiZexB5nXsBdqy9gakMXin0NaImF18hihj8HJqqMMfO58wx+t55WopjlfJGgy4LojB
	 I7mg1qcU/Wyd5S4alal4ubmM9aS7dupgcAvj/0cD1IoAU2KjmNvSULGP6iIFhDcIZALZ5
	 OrpAIiXR1g7RSw3rycZ8nVAYxG8ZEs/rAW9yjYOawsmZqFhvVEqNLkzn634y7GSYWz3G3
	 YKIIWRxPYGt7AJvvgEsMnBlPFYynkbIH7y31GVBTR8eWalPcDpnsITZx+GpIzZzjsjfJa
	 IBfoEmzISa72ZBQpbKbRIlFuTKv9mSG9bgdqSDXzYcB+ZBOhGtADC+AJEhRNql9xeqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691296;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=257YH+2Trx1jDHcovYcA5xAI4z2Nee0yN6bkvdmKx/w=;
	b=bcwFGu+sfZEVj1eePoEF2aNnBE70LWjqDwhnis5p1mZ6KM0nyQk7tQ47tfKRvw6oKWTY
	 tAaizkLfaqPP++n6DatUETyUgwvEZbY/mJpFQt5SCEBMusZ456y7RnVhoZLy3cX54sLne
	 7lae93c82ceCoxaubXIN2x/lMBgI+qNaO8HT8b123lVlOPyywLWA7fJCIIiF2UZwxjWW5
	 N+muW7Ed5JddZoY/s68VpZEauulKfAz5mkElyB/VmC6hOXC/DPWEac0xroMxnjQaL+0qp
	 EOo3vS46VNK4PUKTvKDSIiyv19nhBZ6e5PO05rH7GYMuazIeGoemiwuHh84xD9Ndg9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=RoeTw7d2;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=oO680em8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75248606A32F;
	Sat, 19 Dec 2026 14:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75248606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=RoeTw7d2;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=oO680em8
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJCFpgj046721;
	Sat, 19 Dec 2026 08:41:15 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=257YH+2Trx1jDHcovYcA5xAI4z2Nee0yN6bkvdmKx
	/w=; b=RoeTw7d2phm+OYzpvzy91t7PpEV/OHzzeGDTLzbsR9TVpAYYJ6/aNJB0H
	P1H0qKAS57xIhW/S4R7UsegtTiLZJ6eGD0jhWA8V/AdFl/A0v32eVeLEe2zvwbqC
	IrCctmk6CZz3KFaPDKFvC4yT4n15wtjWZtBaoAm0A7DqE6o3BpgIfyNswJa1UbAS
	qKbAWzR+AM44u/Vmxa/gZGYArj5btAb6Mf6f32gStrrmZdV9Zi4dJHKw+L+/uehM
	vDrJHKpVELUrDcZQuaexR9EzgejqDJqc6Ru0J/CzrDb+XYzX4MHDpmK0fM85AG70
	JibnxkCZxVYyegRMyzMrHrTAe3hYw==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011021.outbound.protection.outlook.com [52.101.57.21])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jnncws030-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 19 Dec 2026 08:41:15 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZNmI31ieX9LNstTxH4DszJ3SdcXf96ZMRGYPq6WlBC/rYQFNutIteYv51oFJOaZRhiuGPc+i8OmvkP2Quf5wu947WoOrX14QqgOLIEtxIA8/iAUpPNVTDQ/+SHjWd27pB0QiTbsjUV0b2lj1kkEpZ8e8Gn+usqJTQM1Vb67Nowv+Cm56jI/51y2mUTaylzAOlYoUAXoWCRZDL/QovR+b7QfIisLvXbY3K3sy/o72Kl06sEvybYcTPrqE9huHPE1KKIYS6WkGDEC9G11xsMdhSKH0cNwY0G1WlS/fcgGz05kg+UiJsw16CfJnA2GH4Hkqg2pJ1jsY2K6XaQjlxtBTZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=257YH+2Trx1jDHcovYcA5xAI4z2Nee0yN6bkvdmKx/w=;
 b=AqdCP/e1ssjMQE2AXs4G4dh430C1wUguSF4hKO4e4wzfi+zNs8b6K3JWIm0YZVFh4pvQpt6g1LLLUkTXD96IpaSo7AHYJGkQsoA06dny47J13S3cAmoVoKBJpb32bH9ax9EalKInaLQjmZaAkS6r+5HdGCZy2EkHGmhSTQUiJM+5ovbVrxkkFWAMN3pRHif8ZtrjHZ27Ig7TC2NAMD5MX6ojJW04kLaYJF8AHYT5SPfwHMZR1sZ1pxrPqJ2RNBpBSjlZ6RjemRMnO8mLR3tfAfc0Px8qD4b1mGOi2ai+KwG9WXpjBHvaNQYkntLkD4fEwHGA/jZkPAqHCm4Sx5eCOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=redhat.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=257YH+2Trx1jDHcovYcA5xAI4z2Nee0yN6bkvdmKx/w=;
 b=oO680em8AqKZrZr7T3lUYpHr18YbeLflG1FLhJ9rJl124ghehXGnoJnJRmXVhxEoMzTaqk59FEJBQ4ZgWiHFMToebAHuEb1PZZB/iuLbMudrKPrTSVgsYa9DeqLd7vMHfnW0iek432ngel11J0OOcpy23pn8lf2kUfw1QoX0VAE=
Received: from MN2PR08CA0007.namprd08.prod.outlook.com (2603:10b6:208:239::12)
 by DM4PR10MB7389.namprd10.prod.outlook.com (2603:10b6:8:10f::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Sat, 19 Dec
 2026 14:41:10 +0000
Received: from BL4PEPF000003F3.namprd04.prod.outlook.com
 (2603:10b6:208:239:cafe::53) by MN2PR08CA0007.outlook.office365.com
 (2603:10b6:208:239::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sat,
 19 Dec 2026 14:41:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BL4PEPF000003F3.mail.protection.outlook.com (10.167.249.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sat, 19 Dec 2026 14:41:08 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 19 Dec
 2026 08:40:45 -0600
Received: from DFLE206.ent.ti.com (10.64.6.64) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 19 Dec
 2026 08:40:45 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sat, 19 Dec 2026 08:40:45 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BJEeiQY2353608;
	Sat, 19 Dec 2026 08:40:44 -0600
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
        <linux-kernel@vger.kernel.org>, Devarsh Thakkar <devarsht@ti.com>
Subject: [PATCH v10 2/4] mfd: simple-mfd-i2c: Add TI CDCE6214 support
Date: Sat, 19 Dec 2026 08:40:21 -0600
Message-ID: <20261219144030.1613133-3-sen@ti.com>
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
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F3:EE_|DM4PR10MB7389:EE_
X-MS-Office365-Filtering-Correlation-Id: c7d9b80b-3242-4b8e-c03d-08df5dde1ebc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261026121527099003|261021123027099003|261022075727099003|261102123227099003|261009223027099003|6133799003|5023799004|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	uyPaoglaJT/Ihh/gjitOvDGaAZq7DLEodrFBrpjkkmKz+gzSrUp90FqhI1Xl0wOWF3BEiADFC9+EeDW/iAnSg4mwCGb41QmdTwKhiCHYUQRjowpalItPJ8eWTMv2xA9rQMkiOeLe+DgaZIVi/Qsf2P5HL6NSnHsJyBe/BbFOJB61lk1UB3u3Q7JmuMr0WfVV5Bwy/6IZLuc9pmNFmosk7RVeR0md8bNbYQSP/gwckrfnpqoO9Ii3s33D2qFUosoK9ldrbTZ8lvHCB5bdwwC1siiHd3Ij8G9CLPB1J5MR3JH8yuFY3lYD3kU6elu9mMxvblTz0DteJAGUow67RN/YmJG/18ZM1f1QTewcxpvUICEV1KTEq9tBltbZEnU/nZngf1I7DmbZlfVDMU+fDy4SFHtihulK619AMqAyFYL9I+UklGswLzxVtViJUPNLRaWuDKfUIgC6aH468QK82cZ/jch9ETfr7KTt2IIDBo/IXAN0mbJzygfsXSbR62OBwCTNym1P0d4c5+evTjlUrhGbGfBrz5WW2Tt6xtd77hovExT7IQAqnBlqHU/N9/22vKSlUMVrwpg3G4rhSaZD1zslwHzJixcR/8P64nYpgl7z9bhK213LTgDvglbUmABCDDp56zngK8dwYUKScfGmlwvvRdSPDgfH1JD8GlaQgmhTQO0BPZQF1jpPwBFiF0782HkCAqOfi0ic/CMMSigNOVe+AA==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261021123027099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(5023799004)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	f4lDwWEQ5Pa2oZMgXw21DrC0cWu+0FJ0KIYiYSiiNYtic+dKf5524ob2FsICh7Ta9qTrWBr8wgez975q8ep7tyelwiNCJthTTN8z1NZpz+o/hGw0aZeZdSs74bHudgVa3szKM+J98cblYbrOPJtaGNGUU4gyFMp+t4WxbnuHQ8z0Cdv4FlsZI0d4XS35vSpqkib0hlKXNp+7s8JOTEIWmYu+Lo3P/GxvtRbsDeyYXBap95gxfGyZC+vdMMqKF4Vzku/hvh1Hy6kjbqn2JChuaCaQUFNRM6HuoeCMKb44A9mWD5kFJc5dlVVUUXyo+92K1D4Mvoy0q+dWerWOXmKnpFiSZDo8lICyzFQcQqZV/cag6keDtSbBOJqxpZiA+c6LZMkPpE8Gn7ZPhaSQ4/WaA3lqRYLly3uyK8rxasPXoJKGfwD/tC30sm5I/MDwJORb
X-Exchange-RoutingPolicyChecked:
	MxGZ6ClcXVWmzjAKMcxr2G0gr0h3WHnscoCY5LiR59Ye3I9ddh3LnGPI667mUQO0D7OUZQE02MlytOh5aCyzZa/AakfIRDZmERALYf0fio/Ol15isJfFLSimqhOfBt7V48vU00i+s6y4SWPGBBJvP0EhDkkiUBtc853nXg7AUnNMf8yKeZn869qyb7awBpJrOPoDNOSoSNITPWi7c99dC+p91pD6H+8PxWLhXAmTjRUxDiIV6pRzUGz8i+7Cbzpzj9qUN1UKuZIsTK7ih0iYvRL7PfmJvoMHTNa4F6Q8vatwNlijD3t1CikV1UoJ2HfnlNLFHGMQt3X6k41XRumpkQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 14:41:08.8515
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c7d9b80b-3242-4b8e-c03d-08df5dde1ebc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F3.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB7389
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA1OCBTYWx0ZWRfXy1DWf4yLrrCo
 pLO2FhqxS7gHqeTjux40H7aS6HyrIxxgylvFnvyYw0hwGAM5XUah1wd/cpV+l5tS4jCBWr0hbtz
 il4CLTgchMQ+ylQkGJe0h5PyVuHN6Is=
X-Proofpoint-ORIG-GUID: TCM_RU1MU7ccIS5vMhSLeHsZ-6iXL5pE
X-Proofpoint-GUID: TCM_RU1MU7ccIS5vMhSLeHsZ-6iXL5pE
X-Authority-Analysis: v=2.4 cv=L8CI0OT8 c=1 sm=1 tr=0 ts=6b26978b cx=c_pps
 a=UGDxSQ6JIm3CXF+tY3HRSA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=_ktPYmyf_FQuoRhn_IwA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA1OCBTYWx0ZWRfX2dt7bTrtoNVN
 2sRImAovrgyJo6pE9PBkZhTOx2OLl+M66N0fEL+BG2YQ2aPjUIrnxASecn0+g439GEYSIqV4sLC
 lA9VjVupz1PZ2NqnKnJ+PIOFuydFVvglNBdCz89Ji6wjOy3PRyNZctAhgUFXk2X452/NLbtxmRm
 myugKEdDCRyPIfHKWWq/BGoTyQa4mTsntTf+f+14vOfZNCuMQ6UtC0kPHkRBQrJkvwGjmGrbstZ
 fOp80e2Z/XuOeEjRj+kyAKBEC8xvJHaq1MH046mLWfqyNDaQMEju1GDN5jDOU3ubw7Sc8kHyWLR
 CjG3I/vn3o0yIQzcYzrBJBTLMnO6nWpSe9SHZg136Dp26sEctFGLzZ4ilR6Cbr21wXwoPKBu8pP
 kQaYbn+iWL/5iJOxhRUb3jA7HlRHc3kqr18Eo04mablglHexUwrDmhtQnRacr1rV40TI41cZYla
 QQmZ92tRKe7yOxOTKlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 priorityscore=1501 phishscore=0 malwarescore=0 bulkscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190058

The CDCE6214 is a clock generator with one PLL, four differential outputs,
two inputs and internal EEPROM. Its reference inputs and clock outputs need
their electrical standard configured, which is a pin configuration function
alongside the clock function.

Add the CDCE6214 to the simple I2C MFD driver, which sets up the regmap and
registers the clock and pin configuration functions as child devices. The
children use the device tree bindings of the parent device.

The register definitions are shared by the clock and pinctrl drivers. They
are taken from Sascha Hauer's v9 clk driver patch, based on code by Alvin
Šipraga.

Signed-off-by: Sen Wang <sen@ti.com>
---
 drivers/mfd/Kconfig          |  11 ++
 drivers/mfd/simple-mfd-i2c.c |  19 +++
 include/linux/mfd/cdce6214.h | 275 +++++++++++++++++++++++++++++++++++
 3 files changed, 305 insertions(+)
 create mode 100644 include/linux/mfd/cdce6214.h

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 86da51203dc1..d9a2a3168a09 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -292,6 +292,17 @@ config MFD_AXP20X_RSB
 	  components like regulators or the PEK (Power Enable Key) under the
 	  corresponding menus.
 
+config MFD_CDCE6214
+	tristate "TI CDCE6214 clock generator"
+	depends on I2C
+	select MFD_SIMPLE_MFD_I2C
+	help
+	  Say yes here to add support for the TI CDCE6214 clock generator.
+
+	  This driver provides common support for accessing the device.
+	  The clock driver (COMMON_CLK_CDCE6214) and the pin configuration
+	  driver (PINCTRL_CDCE6214) must be enabled to use the clocks and pins.
+
 config MFD_CGBC
 	tristate "Congatec Board Controller"
 	select MFD_CORE
diff --git a/drivers/mfd/simple-mfd-i2c.c b/drivers/mfd/simple-mfd-i2c.c
index 1bd63f33df40..00d54ecd68a9 100644
--- a/drivers/mfd/simple-mfd-i2c.c
+++ b/drivers/mfd/simple-mfd-i2c.c
@@ -105,6 +105,24 @@ static const struct simple_mfd_data spacemit_p1 = {
 	.mfd_cell_size = ARRAY_SIZE(spacemit_p1_cells),
 };
 
+static const struct regmap_config cdce6214_regmap_config = {
+	.reg_bits = 16,
+	.val_bits = 16,
+	.reg_stride = 1,
+	.max_register = 0x0055,
+};
+
+static const struct mfd_cell cdce6214_cells[] = {
+	{ .name = "cdce6214-pinctrl", },
+	{ .name = "cdce6214-clk", },
+};
+
+static const struct simple_mfd_data ti_cdce6214 = {
+	.regmap_config = &cdce6214_regmap_config,
+	.mfd_cell = cdce6214_cells,
+	.mfd_cell_size = ARRAY_SIZE(cdce6214_cells),
+};
+
 static const struct of_device_id simple_mfd_i2c_of_match[] = {
 	{ .compatible = "delta,tn48m-cpld" },
 	{ .compatible = "fsl,ls1028aqds-fpga" },
@@ -115,6 +133,7 @@ static const struct of_device_id simple_mfd_i2c_of_match[] = {
 	{ .compatible = "maxim,max5978", .data = &maxim_max5970 },
 	{ .compatible = "maxim,max77705-battery", .data = &maxim_mon_max77705 },
 	{ .compatible = "spacemit,p1", .data = &spacemit_p1 },
+	{ .compatible = "ti,cdce6214", .data = &ti_cdce6214 },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, simple_mfd_i2c_of_match);
diff --git a/include/linux/mfd/cdce6214.h b/include/linux/mfd/cdce6214.h
new file mode 100644
index 000000000000..712a5bd6ff17
--- /dev/null
+++ b/include/linux/mfd/cdce6214.h
@@ -0,0 +1,275 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Register definitions for the TI CDCE6214 clock generator
+ *
+ * Copyright (c) 2023 Alvin Šipraga <alsi@bang-olufsen.dk>
+ * Copyright (c) 2025 Sascha Hauer <s.hauer@pengutronix.de>
+ */
+
+#ifndef __LINUX_MFD_CDCE6214_H
+#define __LINUX_MFD_CDCE6214_H
+
+#include <linux/bits.h>
+
+#define R0	0
+#define RO_I2C_A0			BIT(15)
+#define RO_PDN_INPUT_SEL		BIT(14)
+#define RO_GPIO4_DIR_SEL		BIT(13)
+#define RO_GPIO1_DIR_SEL		BIT(12)
+#define RO_ZDM_CLOCKSEL			BIT(10)
+#define RO_ZDM_EN			BIT(8)
+#define RO_SYNC				BIT(5)
+#define RO_RECAL			BIT(4)
+#define RO_RESETN_SOFT			BIT(3)
+#define RO_SWRST			BIT(2)
+#define RO_POWERDOWN			BIT(1)
+#define RO_MODE				BIT(0)
+
+#define R1	1
+#define R1_GPIO4_INPUT_SEL		GENMASK(15, 12)
+#define R1_GPIO3_INPUT_SEL		GENMASK(11, 8)
+#define R1_GPIO2_INPUT_SEL		GENMASK(7, 4)
+#define R1_GPIO1_INPUT_SEL		GENMASK(3, 0)
+
+#define R2	2
+#define R2_GPIO4_OUTPUT_SEL		GENMASK(9, 6)
+#define R2_GPIO1_OUTPUT_SEL		GENMASK(5, 2)
+#define R2_REFSEL_SW			GENMASK(1, 0)
+#define R2_REFSEL_SW_SECREF		2
+#define R2_REFSEL_SW_PRIREF		3
+
+#define R3	3
+#define R3_DISABLE_CRC			BIT(13)
+#define R3_UPDATE_CRC			BIT(12)
+#define R3_NVMCOMMIT			BIT(11)
+#define R3_REGCOMMIT			BIT(10)
+#define R3_REGCOMMIT_PAGE		BIT(9)
+#define R3_FREQ_DEC_REG			BIT(6)
+#define R3_FREQ_INC_REG			BIT(5)
+#define R3_FREQ_INC_DEC_REG_MODE	BIT(4)
+#define R3_FREQ_INC_DEC_EN		BIT(3)
+
+#define R4	4
+#define R4_CH4_PD			BIT(7)
+#define R4_CH3_PD			BIT(6)
+#define R4_CH2_PD			BIT(5)
+#define R4_CH1_PD			BIT(4)
+#define R4_POST_EE_DLY			GENMASK(3, 0)
+
+#define R5	5
+#define R5_PLL_VCOBUFF_LDO_PD		BIT(8)
+#define R5_PLL_VCO_LDO_PD		BIT(7)
+#define R5_PLL_VCO_BUFF_PD		BIT(6)
+#define R5_PLL_CP_LDO_PD		BIT(5)
+#define R5_PLL_LOCKDET_PD		BIT(4)
+#define R5_PLL_PSB_PD			BIT(3)
+#define R5_PLL_PSA_PD			BIT(2)
+#define R5_PLL_PFD_PD			BIT(1)
+
+#define R7	7
+#define R7_NVMCRCERR			BIT(5)
+#define R7_LOCK_DET_S			BIT(1)
+#define R7_LOCK_DET			BIT(0)
+
+#define R9	9
+#define R9_NVMLCRC			GENMASK(15, 0)
+
+#define R10	10
+#define R10_NVMSCRC			GENMASK(15, 0)
+
+#define R11	11
+#define R11_NVM_RD_ADDR			GENMASK(5, 0)
+
+#define R12	12
+#define R12_NVM_RD_DATA			GENMASK(15, 0)
+
+#define R13	13
+#define R13_NVM_WR_ADDR			GENMASK(5, 0)
+
+#define R14	14
+#define R14_NVM_WR_DATA			GENMASK(15, 0)
+
+#define R15	15
+#define R15_EE_LOCK			GENMASK(15, 12)
+#define R15_CAL_MUTE			BIT(5)
+
+#define R24	24
+#define R24_IP_PRIREF_BUF_SEL		BIT(15)
+#define R24_IP_XO_CLOAD			GENMASK(12, 8)
+#define R24_IP_BIAS_SEL_XO		GENMASK(5, 2)
+#define R24_IP_SECREF_BUF_SEL		GENMASK(1, 0)
+#define R24_IP_SECREF_BUF_SEL_XTAL	0
+#define R24_IP_SECREF_BUF_SEL_LVCMOS	1
+#define R24_IP_SECREF_BUF_SEL_DIFF	2
+
+#define R25	25
+#define R25_IP_REF_TO_OUT4_EN		BIT(14)
+#define R25_IP_REF_TO_OUT3_EN		BIT(13)
+#define R25_IP_REF_TO_OUT2_EN		BIT(12)
+#define R25_IP_REF_TO_OUT1_EN		BIT(11)
+#define R25_IP_BYP_OUT0_EN		BIT(10)
+#define R25_REF_CH_MUX			BIT(9)
+#define R25_IP_RDIV			GENMASK(7, 0)
+
+#define R27	27
+#define R27_MASH_ORDER			GENMASK(1, 0)
+
+#define R30	30
+#define R30_PLL_NDIV			GENMASK(14, 0)
+
+#define R31	31
+#define R31_PLL_NUM_15_0		GENMASK(15, 0)
+
+#define R32	32
+#define R32_PLL_NUM_23_16		GENMASK(7, 0)
+
+#define R33	33
+#define R33_PLL_DEN_15_0		GENMASK(15, 0)
+
+#define R34	34
+#define R34_PLL_DEN_23_16		GENMASK(7, 0)
+
+#define R41	41
+#define R41_SSC_EN			BIT(15)
+
+#define R42	42
+#define R42_SSC_TYPE			BIT(5)
+#define R42_SSC_SEL			GENMASK(3, 1)
+
+#define R43	43
+#define R43_FREQ_INC_DEC_DELTA		GENMASK(15, 0)
+
+#define R47	47
+#define R47_PLL_CP_DN			GENMASK(12, 7)
+#define R47_PLL_PSB			GENMASK(6, 5)
+#define R47_PLL_PSA			GENMASK(4, 3)
+
+#define R48	48
+#define R48_PLL_LF_RES			GENMASK(14, 11)
+#define R48_PLL_CP_UP			GENMASK(5, 0)
+
+#define R49	49
+#define R49_PLL_LF_ZCAP			GENMASK(4, 0)
+
+#define R50	50
+#define R50_PLL_LOCKDET_WINDOW		GENMASK(10, 8)
+
+#define R51	51
+#define R51_PLL_PFD_DLY_EN		BIT(10)
+#define R51_PLL_PFD_CTRL		BIT(6)
+
+#define R52	52
+#define R52_PLL_NCTRL_EN		BIT(6)
+#define R52_PLL_CP_EN			BIT(3)
+
+#define R55	55
+#define R55_PLL_LF_3_PCTRIM		GENMASK(9, 8)
+#define R55_PLL_LF_3_PRTRIM		GENMASK(7, 6)
+
+#define R56	56
+#define R56_CH1_MUX			GENMASK(15, 14)
+#define R56_CH1_DIV			GENMASK(13, 0)
+
+#define R57	57
+#define R57_CH1_LPHCSL_EN		BIT(14)
+#define R57_CH1_1P8VDET			BIT(12)
+#define R57_CH1_GLITCHLESS_EN		BIT(9)
+#define R57_CH1_SYNC_DELAY		GENMASK(8, 4)
+#define R57_CH1_SYNC_EN			BIT(3)
+#define R57_CH1_MUTE_SEL		BIT(1)
+#define R57_CH1_MUTE			BIT(0)
+
+#define R59	59
+#define R59_CH1_LVDS_EN			BIT(15)
+#define R59_CH1_CMOSN_EN		BIT(14)
+#define R59_CH1_CMOSP_EN		BIT(13)
+#define R59_CH1_CMOSN_POL		BIT(12)
+#define R59_CH1_CMOSP_POL		BIT(11)
+
+#define R60	60
+#define R60_CH1_DIFFBUF_IBIAS_TRIM	GENMASK(15, 12)
+#define R60_CH1_LVDS_CMTRIM_INC		GENMASK(11, 10)
+#define R60_CH1_LVDS_CMTRIM_DEC		GENMASK(5, 4)
+#define R60_CH1_CMOS_SLEW_RATE_CTRL	GENMASK(3, 0)
+
+#define R62	62
+#define R62_CH2_MUX			GENMASK(15, 14)
+#define R62_CH2_DIV			GENMASK(13, 0)
+
+#define R63	63
+#define R63_CH2_LPHCSL_EN		BIT(13)
+#define R63_CH2_1P8VDET			BIT(12)
+#define R63_CH2_GLITCHLESS_EN		BIT(9)
+#define R63_CH2_SYNC_DELAY		GENMASK(8, 4)
+#define R63_CH2_SYNC_EN			BIT(3)
+#define R63_CH2_MUTE_SEL		BIT(1)
+#define R63_CH2_MUTE			BIT(0)
+
+#define R65	65
+#define R65_CH2_LVDS_CMTRIM_DEC		GENMASK(14, 13)
+#define R65_CH2_LVDS_EN			BIT(11)
+
+#define R66	66
+#define R66_CH2_LVDS_CMTRIM_IN		GENMASK(5, 4)
+#define R66_CH2_DIFFBUF_IBIAS_TRIM	GENMASK(3, 0)
+
+#define R67	67
+#define R67_CH3_MUX			GENMASK(15, 14)
+#define R67_CH3_DIV			GENMASK(13, 0)
+
+#define R68	68
+#define R68_CH3_LPHCSL_EN		BIT(13)
+#define R68_CH3_1P8VDET			BIT(12)
+#define R68_CH3_GLITCHLESS_EN		BIT(9)
+#define R68_CH3_SYNC_DELAY		GENMASK(8, 4)
+#define R68_CH3_SYNC_EN			BIT(3)
+#define R68_CH3_MUTE_SEL		BIT(1)
+#define R68_CH3_MUTE			BIT(0)
+
+#define R70	70
+#define R70_CH3_LVDS_EN			BIT(11)
+
+#define R71	71
+#define R71_CH3_LVDS_CMTRIM_DEC		GENMASK(10, 9)
+#define R71_CH3_LVDS_CMTRIM_INC		GENMASK(5, 4)
+#define R71_CH3_DIFFBUF_IBIAS_TR	GENMASK(3, 0)
+
+#define R72	72
+#define R72_CH4_MUX			GENMASK(15, 14)
+#define R72_CH4_DIV			GENMASK(13, 0)
+
+#define R73	73
+#define R73_CH4_LPHCSL_EN		BIT(13)
+#define R73_CH4_1P8VDET			BIT(12)
+#define R73_CH4_GLITCHLESS_EN		BIT(9)
+#define R73_CH4_SYNC_DELAY		GENMASK(8, 4)
+#define R73_CH4_SYNC_EN			BIT(3)
+#define R73_CH4_MUTE_SEL		BIT(1)
+#define R73_CH4_MUTE			BIT(0)
+
+#define R75	75
+#define R75_CH4_LVDS_EN			BIT(15)
+#define R75_CH4_CMOSP_EN		BIT(14)
+#define R75_CH4_CMOSN_EN		BIT(13)
+#define R75_CH4_CMOSP_POL		BIT(12)
+#define R75_CH4_CMOSN_POL		BIT(11)
+
+#define R76	76
+#define R76_CH4_DIFFBUF_IBIAS_TRIM	GENMASK(9, 6)
+#define R76_CH4_LVDS_CMTRIM_IN		GENMASK(5, 4)
+#define R76_CH4_CMOS_SLEW_RATE_CTRL	GENMASK(3, 0)
+
+#define R77	77
+#define R77_CH4_LVDS_CMTRIM_DEC		GENMASK(1, 0)
+
+#define R78	78
+#define R78_CH0_EN			BIT(12)
+
+#define R79	79
+#define R79_SAFETY_1P8V_MODE		BIT(9)
+#define R79_CH0_CMOS_SLEW_RATE_CTRL	GENMASK(3, 0)
+
+#define R81	81
+#define R81_PLL_LOCK_MASK		BIT(3)
+
+#endif /* __LINUX_MFD_CDCE6214_H */
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796107458;
	b=3hYJMhmmBnabIXH3J02z0OixmsQf7YNn2Dt96SdH322HWxNmwJQ22SyswyFHXUYI9o3Q
	 rT/8f7OBYEFiJWWYicrrU5A1GOR1VFv8I+WeP6VU47vANzHD9Aksr467m3R4OUHYICBdw
	 Hiil50rvvSLlupWaNb0VJ5E1V9BlxIlF4YoXfaxLh46gVOocGM8+Yow7R4VbTi5rAVe22
	 ZRHoqAxWzQCO9ozsV9d+OXYgG1uOHf95zS4iVxXEOgDcyH+64VFmWn/nCIpb8I4P9I4zJ
	 f5WJ0+MSdSoEWD3DHDJvs8iYmvUNY2+eHZSuz7bEvis1PwMMb6RsUKTMfRw91MqMdKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107458;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=LwV3vXk4WiZ97MbY8e2ffpKiKCdbmsGkoPg62p53/wo=;
	b=aS8QfAJYmm3DHI1hRHPkvNJ4rVzKdWncwngU836RayVN5crn3bgUhI2RMi4k+VevSaks
	 OduKeIeptqrxDxLEHJcZ/p5WLyhr7GBfny44RwN7dezrY3pX4rY7vtt32NG3z0qBQIRiB
	 x4K6wycCFsJ4+8+zfPSb6Kt9DNaV79ep0gNnP9N4CLlHp/kJadrNeURnJMgLjsuYmx9oF
	 4z/sXI6YVfJ7SqOq9yCMwEhxjjTfBNutcL8QXo1q94Rcjeo22poQySPwmBiwAbKFsBzEq
	 gdng8ps7yC6y6xC2tRQgK4i1gAErVxPppfudxabTWY0n69CC/Ry03TvW4+9MBDoveCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aSCH5NBs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.33
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010033.outbound.protection.outlook.com [52.101.193.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3B5606A31A
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 06:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A3B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aSCH5NBs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YjPFBr0HFThxzs30WRrRPIm5mlxpw72cDSi+bXrq9JxyzWeXqnC4Wo1hokWb3bTTNRKlZNfIZkJQNmofbFckjBHcgExuMz0b6Pw9rqolIt8c/Xy5hhzvjN94fIcbjdtPCZ6bjhtyiG6V7Jdy3BqgnH9wCLBhQkxVFxkuPs96mucTIYvu/r4HNVpbo4k03X0roA6cFy/SlAiuIcoHVUG4KrHGsPeExXf6UrD43De7N4UzGGT9PMSZwg54OvoI7jpXDf06Hs/NlWgEWVkL53rERAyEAB1VIMCGNJVo0fgGDKQbj5c1r1u6ACATiowXsAdlNraeto9Q/+0P7Zk332hPyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LwV3vXk4WiZ97MbY8e2ffpKiKCdbmsGkoPg62p53/wo=;
 b=Lm1uPyLLvOnXbo943RwisI6PBQ7nqH4hqGmFPoSoyIr07T7qLUAO/BosyvdmQFW3E+dTJYKR5wvq+E8XX6OnJKIzoRJ19WSVVyeAlPbaW00kM2OsRWL8uOv79B8gknGat+BS5gEEsZAVCt58y9rvY3pUyXFldTRHJY0kL28IOgvpx3rt1YZumuTy8zfke4v/FITLH6lxWfgk2dWtTizN/lVe8HuE0HGIQiQJKUOWAoMgCIKQHdx9aHwWiARREqtCbfuC6BUvSdtPIasN+K7e9jPb4OrW3muSSI60w0Tg2qVnKub8X9PpUOaZef3xi0rrldDVT9qoPMwxD2pOfgZ3dQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LwV3vXk4WiZ97MbY8e2ffpKiKCdbmsGkoPg62p53/wo=;
 b=aSCH5NBsJtaH88L5Ji4ID5pc6mOwCiRpoPH5jUzdIABQoFw3gjfAF4QQ3qOHNY7yydNhsW0dWcv/eIR5JsqGDwRpEyOeVmS7JfBnNHiyIKjT4vj8+jYcWRtJl+teJWxwKYzMPemCiqw8u05wAjm7sy6XFeYkBeYX5pQWNTwYP68=
Received: from CH0PR03CA0412.namprd03.prod.outlook.com (2603:10b6:610:11b::24)
 by DM6PR12MB4401.namprd12.prod.outlook.com (2603:10b6:5:2a9::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 06:44:12 +0000
Received: from CH2PEPF000166BB.namprd04.prod.outlook.com
 (2603:10b6:610:11b:cafe::43) by CH0PR03CA0412.outlook.office365.com
 (2603:10b6:610:11b::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 06:44:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH2PEPF000166BB.mail.protection.outlook.com (10.167.252.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 06:44:11 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:44:10 -0600
Received: from xhdradheys41.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 00:44:08 -0600
From: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
To: <sboyd@kernel.org>, <bmasney+clk@redhat.com>, <jbrunet+clk@baylibre.com>,
	<michal.simek@amd.com>, <shubhrajyoti.datta@amd.com>
CC: <linux-clk@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>, "Radhey
 Shyam Pandey" <radhey.shyam.pandey@amd.com>
Subject: [PATCH 3/3] clk: zynqmp: Fix unchecked type index into clock topology tables
Date: Tue, 1 Dec 2026 12:13:53 +0530
Message-ID: <20261201064353.238312-4-radhey.shyam.pandey@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201064353.238312-1-radhey.shyam.pandey@amd.com>
References: <20261201064353.238312-1-radhey.shyam.pandey@amd.com>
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
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BB:EE_|DM6PR12MB4401:EE_
X-MS-Office365-Filtering-Correlation-Id: dc1347e0-9c75-4894-28f1-08df4f768247
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|82310400026|36860700016|1800799024|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021121427099003|261022105027099003|261028144727099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	VGd2XMXWj4BJn9EV35t7SYVeIKm81H/aQtKw3oGOXBL0YguWn+IC0AlmiX5kZ98HtSwHSVEmryxvSXN4dnH+WmImJX8A70TWM1p0CgfIbiLv4yhKQKxBcUDbZEhkWegExHDuYsciXg8OxeA4NfDZDWInKYaZ+yUyFJqsShwe6Y1SzafESDrrdhM327Tz/srJP258oNxOu4ib3haBsebuMY5DKEQ+xtlzFXAnndJzW+rZzHiIu2lUAPTHqHMo3d/E802jq9oLMg8TxYBZ5mTnOptRCN/d4kNjEcC1HHBDyc/sa1eqgp+JudLERloGQYMljWmbpuwLHzTfrvtKOmbjp9v36MzT9ePhie6R6DJEPTXfD029Ss7kWnWuE5hu4a5ls2BlFrLeNTD0zENl4rz9iMuTynB+YztENhwzIZ/l3d7TcSm/MCYWYdy0Ncf415W3dctyuKrL01Uw95fJdUlq5cRx/aieE5X3y+a/ZGCUJuydoVAsxIcwui2UGecxksdHWtBXB9ZzQPBI8nblGl8PuBV0Q3zzD1xLcQghZlfnGF2Y6sGLRi2CKK1Npfyjrtm2IZG63T4NJ4L2rYgmm5fCRyN9pUKKfJwMY14fkkXH7pKDJkYNlMJKRXQNiMYaReNvFKEr95jWScFYh2PGGcXG3vooZKIQrRWSMXZxbYJ4EfJe75jc3Is9l1CbsOU117RpoWzncV0mvy+6ZH0W1BjCZQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(82310400026)(36860700016)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261028144727099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	D6K5FMEkzwXLz3otOqwJrDfjrMdRenqXkb/XAUIUoccroHZqc+A4zm8UkOaEGVpCIRaG3rSRXkfWxndNWO63i8GuM68neGNOUY7JlYfreDGp4v/xyqAdOvxjWypkLCtxAijMqbBo+fCN8Hq1DYsdZCy/V6EE4ul7d5hHdl4A63a5bjc4KEKuZ1MAklsGjP2dcT28M+Xo1OXQsc6Xfp6NnpXfplo4w0Hb2owJEPIzV8dlTyXqlCWstVLzHNsNaYl5d5qQxTwqsFsm/GsdW3cDD4IKLMYZD8vXe5MUcjSobwR0sV7UUIHZSiJZxukIpLrPX1p9OPbiUoCohZ+iVrZYfuiHKmsBoQPMKQ1H93sU+Nr8wYs+oeh4GdgSJtNcto3IMKARD1JE9oVxh+0j8w+dPDVPAT8nsMlKO6/xBzxwUFCdI/5Stgx/SjYucteVwczE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:44:11.9794
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dc1347e0-9c75-4894-28f1-08df4f768247
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166BB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4401

From: Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>

The topology 'type' value received from firmware is stored without
validation and later used as an index into the clk_topology[]
function-pointer table and clk_type_postfix[] string table in
zynqmp_register_clk_topology().

CLK_TOPOLOGY_TYPE is a 4-bit field, allowing values in the range
0..15, while enum topology_type and the corresponding tables contain
only 7 entries. Values outside the valid range can therefore lead to
out-of-bounds accesses, including a function-pointer dereference.

Validate the topology type while parsing the firmware response and
return an error when an invalid value is detected.

Fixes: 3fde0e16d016 ("drivers: clk: Add ZynqMP clock driver")
Signed-off-by: Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
---
 drivers/clk/zynqmp/clkc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/clk/zynqmp/clkc.c b/drivers/clk/zynqmp/clkc.c
index 5d827b2bb0ad..4ce376023d7f 100644
--- a/drivers/clk/zynqmp/clkc.c
+++ b/drivers/clk/zynqmp/clkc.c
@@ -418,6 +418,8 @@ static int __zynqmp_clock_get_topology(struct clock_topology *topology,
 		type = FIELD_GET(CLK_TOPOLOGY_TYPE, response->topology[i]);
 		if (type == TYPE_INVALID)
 			return END_OF_TOPOLOGY_NODE;
+		if (type >= ARRAY_SIZE(clk_topology))
+			return -EINVAL;
 		topology[*nnodes].type = type;
 		topology[*nnodes].flag = FIELD_GET(CLK_TOPOLOGY_FLAGS,
 						   response->topology[i]);
@@ -459,6 +461,8 @@ static int zynqmp_clock_get_topology(u32 clk_id,
 						  num_nodes);
 		if (ret == END_OF_TOPOLOGY_NODE)
 			return 0;
+		if (ret < 0)
+			return ret;
 	}
 
 	return 0;
-- 
2.43.0


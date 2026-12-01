Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796107450;
	b=ay+5OyQe0aMKFbDZOmrHlf4kvIP5GqEM+OyhqlKjWzIG3ESzND5MkNvGk7W0faVyJho5
	 rdeZ8er1EkAhl1b86HxXr0YY9ADjNbsaEWv8jIyJtCUDErnT9gsoznNtmO75efthJyvtz
	 LByUelWFl9hTAuYKfYqbiBF3FiyJ7CdCL5sK5cp1y5c/p/OtyyTGhf8yAfvOXlA3jJ2hO
	 V4uMQXXj3+WMDVxRYvPA3hBnY3iY6iY7v4w/5nGQArPk+pnSnfoYhBvyG0Ir7kNVEdipW
	 6KLXCgVDLFZpD3N5JBIu97lD6f97uO1qUnWOMZRZMPaIuDhFazKaqfIMddjeliLAswQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107450;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=26mYNa+LPgtPf6y35JcmfglWnzOtBYIOLhWxuOxkGx4=;
	b=lhVavp8xzldrQiiR24gasWMzxtrRoTBalK3tkLQQcyCrGCbn1OODt12bTaYxdKyjrRZ/
	 Du7+vDd2V6EON2wn9y/dC9zlMo/YCOSyEQCMlwbyKRAWu5mXcPupvRllE8idbKl5z7BQi
	 4YvGpSni/eA1p7MayqvRVyBfC3OrCPYwKY2V6paBOgQq31yC21FDnnx5H7nLDnPqrdlY+
	 0S5/zejCCLjPYAMNa/wCDk+22b2INzqD5yV9A85lVZfitydD2PO1VoM0Abw4klFblx2WX
	 K3KzuKRoL9hXwyRzLoP7EiUn43tjaKePUEmUUTyyjC28FBRsreV2NX4K9qfw0Y8t/Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ezemOmG4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.65
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013065.outbound.protection.outlook.com [40.93.196.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1B9606A327
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 06:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF1B9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ezemOmG4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aprZZ2/XCDxi9G2FKuPLVs7d+t02QZDjI5kv5mfmNBh+OITcZp72Nd1WwUNhJ9mNuv8aDDFOFsMMVACR+1ivmsrrozoZD6oBYqOiUjKk/hAPQvHYCf99CZHCjyV57XggwSQQO8XQRKK9+s6d3IrZRb6tEHcwvDNXk06J59LmxEMBqAc+kq2mAPT2v+tzdihEilfkBkDIizUya8Q7qzmq8Gek8BynDox8TGdBWjH06F9hVZUloukdpm4r31ylkuJGpDZAWMFZantlERZDLIy6psnPvRTtt25LS+M3h36448+8eUJORdSZEBxMdJ6pY1vAPwa2qAoAAsot57ENAXQLOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=26mYNa+LPgtPf6y35JcmfglWnzOtBYIOLhWxuOxkGx4=;
 b=pAr7SYWl9vREjyuglyVVuJtaOY8BJ/Djdr5SudU/4uQHpvxgeqy1CPZkIvM2GDSKyERau0fBxHVkjFefUkh9DDZWabPeJINosUvdu67HJkOyjINrFlI4JntGZLA5Pojg6uVDSRtRtcBN55WdUjKz+OeQzii9mMoITPXAuWbEelqUvIN1LHXJCg8jtxZv3SOqWu0GMq7naMPDXApXvDbRe+Jj9nAwtNZiHNdjZsf0+W9rXpEsQ2dSlZczr4T7u89OBi/2E3qoUsJOoOqaoMhiRjSXZIWB/SwyLOUNuiLjQZ9S1Y6CjCc3xHBe4yhcr9XDTFy6E4F1k4sWnwSIAZVgrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=26mYNa+LPgtPf6y35JcmfglWnzOtBYIOLhWxuOxkGx4=;
 b=ezemOmG4h7rOB3IHN8vUI6VIPSmNdpfD4KzFcYsiW95iNKLQLCvX7uJcGzJNZHt0y0Ox8WC1NMlP+zzhYEYn6qq1NPWv35tBdqoBKwAHd94xYTL9JkjY1QJy7tg1HIoxx3nKJBWW2c4icpjNEjFOMCU/mM1idqx/cfNLHUO51a4=
Received: from CH2PR15CA0016.namprd15.prod.outlook.com (2603:10b6:610:51::26)
 by DS4PR12MB9745.namprd12.prod.outlook.com (2603:10b6:8:2a9::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 06:44:05 +0000
Received: from CH3PEPF0000000E.namprd04.prod.outlook.com
 (2603:10b6:610:51:cafe::67) by CH2PR15CA0016.outlook.office365.com
 (2603:10b6:610:51::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 06:44:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH3PEPF0000000E.mail.protection.outlook.com (10.167.244.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 06:44:05 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:44:05 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:44:04 -0600
Received: from xhdradheys41.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 00:44:01 -0600
From: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
To: <sboyd@kernel.org>, <bmasney+clk@redhat.com>, <jbrunet+clk@baylibre.com>,
	<michal.simek@amd.com>, <shubhrajyoti.datta@amd.com>
CC: <linux-clk@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>, "Radhey
 Shyam Pandey" <radhey.shyam.pandey@amd.com>
Subject: [PATCH 1/3] clk: zynqmp: Fix off-by-one loop bound in zynqmp_clock_get_topology()
Date: Tue, 1 Dec 2026 12:13:51 +0530
Message-ID: <20261201064353.238312-2-radhey.shyam.pandey@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH3PEPF0000000E:EE_|DS4PR12MB9745:EE_
X-MS-Office365-Filtering-Correlation-Id: 5abd86ef-4bf4-4a53-d2e1-08df4f767e8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	hHfSuC8WcHFcknP+0M/qVUtfbba2DVDP131OJPfbddTVfc35g1cenqPm4nS1rYK4fJmPitSiH+RwsuUcHLK7pOtok5FHMq8T25z7wA473sRP7BiNW2Xt+hcIE6tON/wUFzOZIMD1qbUDXpzY8puCqj4rfPmTxRsMRkdKWK5qg9bTmnuBMpwKE26tHSsRlcsPUsMbwu0j6p5yFkxAZcNntI39/k37aBle0r8l1jfRlXbTU80qAUbA0wJTz8+j9bYm6JQyECCSJCTCAS+zZZdXXaBuyZWtvGrIJbS3yproJo404eF4Me9MDRP25aRQ9t+uBHyr1y/iF+4L/yCCReMk1kfeCv6vERxnNyPA5TwC5uQMhbM7eN6mQYYMe2vaJ/3Ac81i2RrTH+wXyvjfot98nqhyzzSih33kcuvWp5nRsr+v8nU5pNQEmi+dLQEuvAhibHc6vgGSnOM0aZHAQ4t829kBqv4MsPF7GVcaDVTAsMLra1m/SN6qzdZYD+P34ooIXoP6gHlVh4Lb5SWtmWXfI6ZRb43dfFv0s4HW/ftKVjIYis0vd8OcFzwoFlnR0xyIB+mKqK2uxL4FGgHylwVYZj/3Eam39lSR3JN4E6bLuCI9WLTTg9wWfBsjTkvokcTQzZejLpsn4FhWVCv65lbTOVKfM+NucITvB2e199FvDC6WuonohoBh2f7KRQbQnFkHF5AX8J1BqpylPH4RC7zspQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	04IM1cFIGOsaNrDIoz3gagveaAyaAKTKlAcjy5WjFRxYArl5EaakGfB5FQZ7MERrwMEsKyaV7mnb/73NZ9WOQxvY1tIBjmPtwm3EANAwSPoRmtNjnHrzWmVDJeHXY+4yNNRewO7J9pbWbvLKoYBqj+X0/4c1AfGd2MoMxKha4U4jOZAEwXSYlJaixpEDWrQUCOhAfmPdVem8bKM380xmrqNJrxo2rlbRMr/8i9T6dEcPM7K7fJ032mDm50J0tl+toya9fvOvpQaIrKDZ17RVhCZFt62zAA2HZpHjZbCQcwTINKP3EmuEdzT9dehSPJ+ga0uqLO/hGvGAefBF4mh7Vp6IZIez5dE8gTPabgauu3ArAPKwV2HhMqjq0oFC7LoSTXbHaLCaFTJGGZYfK1cYkA8Or2dlsmcQaGOwGaCsQGZV4iLguUA+fm+rqwlSvt/q
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:44:05.7311
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5abd86ef-4bf4-4a53-d2e1-08df4f767e8d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF0000000E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9745

From: Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>

The topology fetch loop iterates while j <= MAX_NODES, allowing one
extra iteration that queries firmware with an offset of MAX_NODES and
writes into topology[] past its MAX_NODES-sized bounds via
__zynqmp_clock_get_topology(). Change the condition to j < MAX_NODES
so the loop never issues a request that can overflow the topology
array.

Fixes: 3fde0e16d016 ("drivers: clk: Add ZynqMP clock driver")
Signed-off-by: Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
---
 drivers/clk/zynqmp/clkc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/zynqmp/clkc.c b/drivers/clk/zynqmp/clkc.c
index d62f1901d0ab..9650c67336e6 100644
--- a/drivers/clk/zynqmp/clkc.c
+++ b/drivers/clk/zynqmp/clkc.c
@@ -450,7 +450,7 @@ static int zynqmp_clock_get_topology(u32 clk_id,
 	struct topology_resp response = { };
 
 	*num_nodes = 0;
-	for (j = 0; j <= MAX_NODES; j += ARRAY_SIZE(response.topology)) {
+	for (j = 0; j < MAX_NODES; j += ARRAY_SIZE(response.topology)) {
 		ret = zynqmp_pm_clock_get_topology(clock[clk_id].clk_id, j,
 						   &response);
 		if (ret)
-- 
2.43.0


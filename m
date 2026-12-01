Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796107455;
	b=pqXdjJD/cUDqanX/4ePLGSK+Y3oYjDKgxpzM7tZBD1v4ij5EdYfXecgwlqeq9rW40qDp
	 VpUIJAG4R8z2OfcSLPOND5idWWpyBIvr2eA7CoRMJoPN5pE/riw+Rk4EPTJZ0Bopjf+X0
	 qdalBDs4GaZYQB4EwmamhtqhImYYq0ZiXPWpGQyR7XMgELU1TwEvE3+UVZK6wGbxqPK7K
	 nr2j4gCax5Fjr+QhGmR1ZKfEqnPQHOjApy9QhUb65vjJU9JgQGX9rnXkBaf7vDG2g6TyT
	 rJdahtEUtPwqWOTirbqSV8Tr7Ijk4bovNcvuDP4SOIqRO4IMjo6Q0C+6DLtyV8FqiIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107455;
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
	bh=dSSsW/l452gwftOh5Mx1zn8T69+7CRz2oa1+rLSz/Yc=;
	b=Aaa/siWS8wpjDFZ0R/UoTczKvbTOdJd8d/znrv4mg/BwGd7mBR+x8l9zwsjWf44v+FZD
	 ZO5MF8a3AcgUX5wzhOwJd16T4rePKHLoV/PssqtYQjkby8rBmrszgUd5LUWQ4CyJEiIhn
	 9V/LxxF2TOiRfblFI2EcwfiBEg7ZMY3v0HWWN+oxUJsOogrblNJ565sW21tGdSLAy5g1h
	 L13h6RLxSmxTd/WA/5biAqdXGGyx0+h9zQAuc0mymSwkiwujL6xaM0IJwnRWpEqVC5WfM
	 XLJ3Gu++uLtvFcww7p5Kd1kxW3MNHy4MajSw2cBO3h6eMX+bL13y3dP5q1Raft/xp9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lLgI+wGa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.25
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012025.outbound.protection.outlook.com [40.93.195.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2AF606A31A
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 06:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E2AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lLgI+wGa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mjac32P3nI7wsRH4ctQCQUG7ybJDOEKvAWPBZpBef7YYA6lXgS8/+CmYTmnMqbdbz/O7rOPOT/+juf8Q18JL0WNGen5WfuT2e5NyL3qMt5arr8bXkaAO9xgP1Bp4zaLl0et+IEXj4FCCFEaTmALZW0F9UnsrjEB/rmj9NhPL5RZT0OPTolrqLTz2yPHLiNiKwT574PfWXT6rIhT3+2gA+RE77ULozQ2g+F8V4YmK1m4RUsMHjHPipXM7Zw4JYtKpEqzcUrnUbyWM5hJwDUF+U2B/VEVN2QADwNFwGtGzYeHW/BYY1U17zArVfRHgpev8ICBbNaWwwCRoEOHPs59pQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dSSsW/l452gwftOh5Mx1zn8T69+7CRz2oa1+rLSz/Yc=;
 b=EZsCDgX6ALHIXV//NPL6SpFNwXZMxyFdnkZzN5s9ksg2NQlroWa2xIm9ovGTL36PrCYokJwdfkJ9G2VkqBR7kijLphgczNLyacPITPWMKn1z11C5bG270qtLfcFX7IsPjMLHWLyZTkfb9mm/8IVas2raaiRJaT6d7FZxrMOZbEs2i9CPxzJlIUTilOtiMKhSdKNus/H8Afj+U8x+pLh4V6keMPJShDNolPEU+/Ya48ky4AJpPFaHEr22Biw285+PgO3H/c953n3eKMyb3EOdFECD/geCXljGBeQKK1uVgJw9hlruDaEBrlZWDuGBB8xyGTbeOtwvS9VN1lLMkBesmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dSSsW/l452gwftOh5Mx1zn8T69+7CRz2oa1+rLSz/Yc=;
 b=lLgI+wGaj83b/g0A8PbxPgaN627b8KpqRTMQLafaXRvHwGVaAHSy/dm5qDEyjRyh8WDzUesii9qlEltEFEn/cKpOaerlN9QQ6jAw7vAVHO5gJDTnrY8gfcr0eColBYm0geOQhamYqlQmYufBZRHg30o+DmoaIpptW6YeFa5EHKY=
Received: from CH0PR03CA0402.namprd03.prod.outlook.com (2603:10b6:610:11b::23)
 by PH7PR12MB7188.namprd12.prod.outlook.com (2603:10b6:510:204::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 06:44:09 +0000
Received: from CH2PEPF000166BB.namprd04.prod.outlook.com
 (2603:10b6:610:11b:cafe::29) by CH0PR03CA0402.outlook.office365.com
 (2603:10b6:610:11b::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 06:44:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH2PEPF000166BB.mail.protection.outlook.com (10.167.252.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 06:44:08 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:44:08 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:44:07 -0600
Received: from xhdradheys41.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 00:44:05 -0600
From: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
To: <sboyd@kernel.org>, <bmasney+clk@redhat.com>, <jbrunet+clk@baylibre.com>,
	<michal.simek@amd.com>, <shubhrajyoti.datta@amd.com>
CC: <linux-clk@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>, "Radhey
 Shyam Pandey" <radhey.shyam.pandey@amd.com>
Subject: [PATCH 2/3] clk: zynqmp: Fix unbounded parent array overflow in clock parent lookup
Date: Tue, 1 Dec 2026 12:13:52 +0530
Message-ID: <20261201064353.238312-3-radhey.shyam.pandey@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BB:EE_|PH7PR12MB7188:EE_
X-MS-Office365-Filtering-Correlation-Id: cfd4a85c-1b48-443a-2f39-08df4f76807f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|22082099003|18002099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	DjPR0z4ou52VevqAz+0ygpvejACSo2oae7dMOqIwbYdoaj456KVXyAVjEcgZdaoaexolQ2kqxo9YR++UWhJiJI970KR+dKE4i87rZb+Im0PR0OnGB0ggqErGNMijKwdPljMPutCpp4jN1i7shVdCGENN4ny9l6A4JhpchryNBfllLoWVFpwiFT3ib8L2kto9HEckHRCc41+545SLKZXozorFJc6oImDQoTJyyoAkiAand4kzykuHflcY+250qKgcgL9Q/viXd1EKwcDzBWtIk49o3Gi4QisaYCQ6fx8n1iFADcOezpNHeZ0ynckVHrCYSdzMaeDq4NO1+bdNpt5WuxSxBD+o4gOavJAvT170YNimhwTrGKnjSBqKt3cH3KVK7uaQtHR1B8whuLeWQDcd1oapkW2rx9aA+qdi29LOdQmbv6kHrNsr/Dy+mcE4q/wuOzppvy6JETXmv0Z+/01EmbS5j0+RTJc4NQ2EwJNkyAHekR3VzkwJNrjux5ell3mbCK+x17f1bCNMxIT2mXEtsT6m/vxgNrGrNWyEwwjUIX42XxZc63YC0bm8jRq8UrT6KPUukeVlblzL9w60fuLX6BGieTSfrqYPH0Ybz1HFB+kRaB2MXxVT6aWJCp3V3ZI8kSAg5O9I5reMReKhFvPMZhw8svKfkr2V6bosEnKTz/IB8EMnyT1pKvU8wpZEaKB5U8/eqDxdZs3AxKvif2KwdQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(22082099003)(18002099003)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KuL40sCVokziZUx2Z0aRSgSJF4Yv1cqYix0fWfR2p5rsLwClG88mVHuBMfW679zsG4P/wCnlT3Eg/a8hXxfXI748OL0TSlNS5A77TH+W4c1jWg138aY8rP5m8XavcyJkRxaNTUG3/0eyCguEdn0Qw81KT3F/hlc89B/9yOk1B8MoVyL0ikVZgYk2y3E3MTy/Si2fIwQFwp1pVnCXDYNlOge5kkZeJca/Sd+5iSE3RzPM6BZWp2uTgTBZ1ZxN6FIsJeaDsaRfNt3KfXXBkCLAc1grEEhEsKLK5j6rHwEl49Z5MoNNzQ9Hidt676O0VmCavD4YuWetPuo19lIkPSzxMhUTz+soxPOvvyzgjfYxGHKi5QpmiNO1RCu9PiLV6IhMQHeHHYkCdU3Waa8rHLM+6sJOiPqzee4OdXx9emcfxYfgcIM/3DfqkFca+0JKkHV1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:44:08.9885
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cfd4a85c-1b48-443a-2f39-08df4f76807f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166BB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7188

From: Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>

zynqmp_clock_get_parents() used a do/while loop keyed off *num_parents,
which counts only successfully resolved parents and can lag behind the
write index j. This allowed __zynqmp_clock_get_parents() to keep
writing into parents[] beyond MAX_PARENT entries. Bound the write
index directly against MAX_PARENT and pass the remaining capacity into
__zynqmp_clock_get_parents() so it never writes past the caller's
buffer.

Fixes: 3fde0e16d016 ("drivers: clk: Add ZynqMP clock driver")
Signed-off-by: Beesam Sridhar Sagar <sagar.beesamsridhar@amd.com>
Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
---
 drivers/clk/zynqmp/clkc.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/zynqmp/clkc.c b/drivers/clk/zynqmp/clkc.c
index 9650c67336e6..5d827b2bb0ad 100644
--- a/drivers/clk/zynqmp/clkc.c
+++ b/drivers/clk/zynqmp/clkc.c
@@ -469,18 +469,20 @@ static int zynqmp_clock_get_topology(u32 clk_id,
  *				   response data
  * @parents:		Clock parents
  * @response:		Clock parents data received from firmware
+ * @max_write:		Maximum number of entries that may be written to @parents
  * @nparent:		Number of parent
  *
  * Return: 0 on success else error+reason
  */
 static int __zynqmp_clock_get_parents(struct clock_parent *parents,
 				      struct parents_resp *response,
-				      u32 *nparent)
+				      u32 max_write, u32 *nparent)
 {
 	int i;
 	struct clock_parent *parent;
 
-	for (i = 0; i < ARRAY_SIZE(response->parents); i++) {
+	/* Never write past the caller-provided capacity of the parents[] array */
+	for (i = 0; i < ARRAY_SIZE(response->parents) && i < max_write; i++) {
 		if (response->parents[i] == NA_PARENT)
 			return END_OF_PARENTS;
 
@@ -512,11 +514,13 @@ static int __zynqmp_clock_get_parents(struct clock_parent *parents,
 static int zynqmp_clock_get_parents(u32 clk_id, struct clock_parent *parents,
 				    u32 *num_parents)
 {
-	int j = 0, ret;
 	struct parents_resp response = { };
+	u32 j = 0;
+	int ret;
 
 	*num_parents = 0;
-	do {
+	/* Bound the loop by the write index so parents[] is never overrun */
+	while (j < MAX_PARENT) {
 		/* Get parents from firmware */
 		ret = zynqmp_pm_clock_get_parents(clock[clk_id].clk_id, j,
 						  &response);
@@ -524,11 +528,11 @@ static int zynqmp_clock_get_parents(u32 clk_id, struct clock_parent *parents,
 			return ret;
 
 		ret = __zynqmp_clock_get_parents(&parents[j], &response,
-						 num_parents);
+						 MAX_PARENT - j, num_parents);
 		if (ret == END_OF_PARENTS)
 			return 0;
 		j += ARRAY_SIZE(response.parents);
-	} while (*num_parents <= MAX_PARENT);
+	}
 
 	return 0;
 }
-- 
2.43.0


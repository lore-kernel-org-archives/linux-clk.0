Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796107446;
	b=DHwzQ9VYsBTBwm+zzpMVJDEssfMUcWrchGDho6rFht9OPLXT84wumn/0AjYO9ybgMmcZ
	 MWwhN/KYDeTBPP3rjtPpiCb3KN3Ku1VBCC5+/RYUXny1odtZgApnvZu7D9RcauzLnSAnN
	 cQwnIReJJwcYGlWXRIj7snW0WbxoF44LwLHnwn0YyZBa0tNpFLF9ed+OQ2r2GzK60Brra
	 uuCzc7PzWMhPi20v4Q5aZE9OpUjJUTrKYKPTPQpUw8u8iXtf1L0e+8qf4wmex3oU1xhXh
	 PO214ullpjRbHBYhhCc1PLMasxns/D8BDWi9lFKQL14wfpHMHyMlBM9Ocx4F5rZTBqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107446;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1gwfOYjusgU818U0qw9rcCKIF/fxG6F+HMivs8B6Fbo=;
	b=MXWDRRamPyrZOh2oidnwgXu524xrskFNhYrqwsOvu2JkghUZ2g59e2rBF6D72evj3aTG
	 8kr7tu26EzqB73bgkgwFPYQ+ddhJJOLgvuloUgWKKxywRdutU3xS3jibw1MgHSPMWLdpo
	 CmiFN29Nu/1xpWNw/u21eL3FJBMqUX8p4t2KKrSauOVOPWqazios1FAkDX5OaCXaSuUu0
	 7w0RAMxkUgEJcWoLTJJwftbvQeGv2WBeEZea+LymLdliZgj6/tcfDb2GMaCMRp9oYMvhV
	 v86bWfuVJ9I78HCihXvlERO784hhlHJWZ5APO9Hs4k4HeIHLPv43asy3444YB4ocKFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1AjhWBf2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.71
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013071.outbound.protection.outlook.com [40.93.196.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DA4606A31A
	for <linux-clk@vger.kernel.org>; Tue,  1 Dec 2026 06:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07DA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1AjhWBf2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QZ93qmKv61Icd3Fg0+ILQRlsEm3dMqj4sExStjpw0SazcUQIB5dfWfkE87oNR1xNZl61+TOwyG9vIms8Rs7VPDDYnm5nUTQWk6vKkhz0pztmAcJDmjftkD06VTvC586HFRa6D5OPs5CipirTbuFoQaGfJbqxX3T5FVrSvrv9ns3z3FcZVnnW83I14fB8V3gtlmmKr31cmlW+4XSq+pAG0EZ2OdcxMnDFsJbxW8gIrOWTqNsrbZ/qlylUjMzWeYQVQ8GiXVfWoX5MOMgg7ZkSNWBPhG5fp8i0ZtgLUwuJplvaR8pHXRKVfBgtkss0gY8x9N8zHZQaaKAr2wKn9l9lEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1gwfOYjusgU818U0qw9rcCKIF/fxG6F+HMivs8B6Fbo=;
 b=Xngo4O7xn+SDZapZgnaZu9krpU6NUcDhyhKZRewk2tQZWyuQCiDN3ZggUqmYdFCTp7QHjGq3BST9lKCeknfTy9RDggKhQyjDdUjiA+akU1HklMxOgyxOsn2q/nff7C93D9DlcYL2TkyWSsY8kqFLUWIAff4/mOE0Jz4a9GNQaEQ7Wzr/iDyH9JCF2yg6p8ahPS6vL0tdZJAQTP2R0PnQqyFJ7n1Llrkyou5PjWY7wAotUvoqkdAcKIR/zowIjxOMrrAgPFCR1yzyohQ2ryBmCpVMza/XRXqH0aZFZTAmt/2pEF7LY0yWhl9Tg/JmIE9Qaf3YwPOa60tbiyapYCbzXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1gwfOYjusgU818U0qw9rcCKIF/fxG6F+HMivs8B6Fbo=;
 b=1AjhWBf2hTTH35+gD5TSk2F90Fyx1rn0MEkLuUSl8EpbBAiheC+V3ns4KdJMTfAGx0bmZO6/io87Hz7CJTVym/eTXW/tZhre6DQ5/zUJh/Us93af3k+OfYVythlUX4I84Po4P3DNzrlm6Ns32MQ0p2SS9KJiOgHRshectB5vu9E=
Received: from CH5P220CA0008.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:1ef::12)
 by LV8PR12MB9619.namprd12.prod.outlook.com (2603:10b6:408:2a1::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 06:44:03 +0000
Received: from CH2PEPF000166BA.namprd04.prod.outlook.com
 (2603:10b6:610:1ef:cafe::15) by CH5P220CA0008.outlook.office365.com
 (2603:10b6:610:1ef::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.12 via Frontend Transport; Tue, 1
 Dec 2026 06:44:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH2PEPF000166BA.mail.protection.outlook.com (10.167.252.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 06:44:02 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:44:01 -0600
Received: from xhdradheys41.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 00:43:58 -0600
From: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
To: <sboyd@kernel.org>, <bmasney+clk@redhat.com>, <jbrunet+clk@baylibre.com>,
	<michal.simek@amd.com>, <shubhrajyoti.datta@amd.com>
CC: <linux-clk@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Subject: [PATCH 0/3] clk: zynqmp: fix out-of-bounds accesses in firmware clock parsing
Date: Tue, 1 Dec 2026 12:13:50 +0530
Message-ID: <20261201064353.238312-1-radhey.shyam.pandey@amd.com>
X-Mailer: git-send-email 2.43.0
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
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BA:EE_|LV8PR12MB9619:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a9dd0bf-e851-4808-b8c4-08df4f767ce3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|18002099003|56012099006|11063799006|261009223027099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0EPeU8loxFhnZnY4XnwsAhNSHzvLo37mSaD6CXeNUAFpPhM9dZd4HDr0Oy6JAoaIg/Amfg/nmHssNTRjiojWgdTHhw5BBo0bVcZE5MtsRCecAlaaoKQtqJnkbSK3s4CjNOplWXXp7nhDBL96yKcgiucGrMEEzOWPZTyA3hlXtWWmnyX3kp3/3aa9qpOhPRd0YacdaZsRK3oarLdrMklco+2po3MwWi0pLESAZMv7GI/iIreWvn3Z++I++B5zTMWVVc0E/XqYWfCaEiUsduBAT6qXGIkP4dNZv9ksxqigu0pybEuSnCaY9HKR2b00e3fCOHlm1M2jSCasUQI8W9BboNwZSGMifnXfckNdM+r1FHER0zZYBEpoWLEC+l81SosPa/T6t7mST7v02/aNcZKClHqGl4uBrpGSZDeXuCosgPJtszmh4ao1LiyRGoLdsIlohPPN14QNJ0AuhIHrymKyaImstDpxB96cCSuqDJE5mvXB2Oamqo371V/gbe9zdC4Cmhbtei93p/83sMEDR0TeZuW9PY2zzc4KyLFoB9z28Qs36ypia1QPu6tcrVzfGOZhbOxpbkufq2V1GFjyzaz3+nhqZWNo/hUulg3iOIADoGm1p6kDkX6AGWEvtkDhWU2eHFrsgD3XwQeQKvkVQjKZSE2IMntYVC1YrV3ON+OI4oNWh62V+DRsnSYRa13SxRaiQsti+VTlxOq+ijXN2dsjTw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(18002099003)(56012099006)(11063799006)(261009223027099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	v5+X1ZwsNBbPtNkLO5w9UPH8iRWJl17xlZ40hEnszqgLApgkPxuOycsaEiwmeHR9VrBrZ84pZ4n/LbPH+z4pHTrufxBBkkt670CqOFL71kJPmIpUg+H1ybPZKb971fMDis9F6CPsU+YA4er7/JkG0ahRb77oJ9a/d0vqVEPAtMM6N8QpEjCce2X7dasfta2/MtyZScNZwPga2edvmv3qg7ZJoa7ZS5U1ZB3Kust25U6QWxoVOkKf0LnS5fXSjq6JmjHywBvbd1tqS9z6tVH29I2gkUYV33g+9gbmTqC1M+KNb79boUnYfftkKPJZulFgYQl0UG1EeufpIEhXVbpK5dZOiFvD8zikVBa3TB7Z3m0FGo935lMb/7ZBA81wK5rFLrfR1emAuVvSWyw+MoF/xga+5dBTLrUx5ja4YixOepd0mxlDKRfFNiruUhwy8Nyl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:44:02.9387
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a9dd0bf-e851-4808-b8c4-08df4f767ce3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166BA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9619

The ZynqMP clock driver builds its clock tree from PM firmware query
responses. The parsing helpers in clkc.c bound their writes by loop
arithmetic alone and never validate the values firmware returns, so a
response can be written past the end of the destination array or used
as an unchecked table index.

All three issues have been present since the driver was added:

  1/3  The topology fetch loop runs one iteration too many, writing up
       to three entries past the MAX_NODES topology array.

  2/3  The parent lookup is bounded by the count of resolved parents,
       which lags the write index, so parents[] can be overrun.

  3/3  The 4-bit topology type from firmware indexes clk_topology[] and
       clk_type_postfix[], which hold only seven entries; an
       out-of-range value can reach a function-pointer dereference.

Valid firmware responses are unaffected by this series.

Beesam Sridhar Sagar (3):
  clk: zynqmp: Fix off-by-one loop bound in zynqmp_clock_get_topology()
  clk: zynqmp: Fix unbounded parent array overflow in clock parent
    lookup
  clk: zynqmp: Fix unchecked type index into clock topology tables

 drivers/clk/zynqmp/clkc.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)


base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
-- 
2.43.0


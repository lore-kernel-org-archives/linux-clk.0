Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796338191;
	b=zNbOAf/UorL5uQ5YWSSRDS64aEHOULIQKjHK7quEcs0USPa/Gngxyrqk5QNU6R2uuS0B
	 xiLCACfvanA7wSuMAyXcUQXmigASqqS9t7yv2go29ko1Y/jYFeQvl1t2PU0PWbyvy9x/L
	 QzblFlWwTvABuMoigQcD0Vi60lzVpay4S6ANQQMk7jmMGUfmbEeyVT/hU3qtvdxw4dHfn
	 0at1Sxfe/1S5bpjkrDg4YK5wYEUkLQHAqJGclLrEFGp9w2INWLwEmiFiCAVrSxNeZS79B
	 jVwpUEmw0ex/hEJHc3vQEG2vy5AyjGgA2RcRC99BKd/pearclBkD+9pgRIQILSYoAFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338191;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FD03Jb6qCef9xaG0GUbs3Ef8PIIrbosW+BcwpPfjKmg=;
	b=sv3nc2G5+6LzyT3pnqcPGBGHwUKAR3R1ZWRMgtuIC7ZaM+7m1h3XDvMnbkUAsluvA9xE
	 IKbKVPRvLzsq+GaXV8AV4GHbzg9wnfGMcO8s6nsqQ5d0KgbcOE/EJ5e4M538L+WNISLDn
	 dxoSBomuW9mxxHSafTsiurucSHjY3F31ZFMBp04NQKfvn6E2cmdfuLnnpTlbJ6s4io5w0
	 GseoV1TjskfFvLyQyADTlv9wpWu0MFi+po/3Xi+qTziX6XHNT6H6zrvHcGyPicK/YnqGV
	 rbdRnzaBBLBLNBQWqt4MCKD2Wzj8P3V3VIL393w7I9R9IyVnmDR6IsHNwocCaDt7uqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=fD1ifXmJ;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Lm4R8Rwv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E36606A686;
	Thu,  3 Dec 2026 22:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E36606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=fD1ifXmJ;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Lm4R8Rwv
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B3LP85L2784498;
	Thu, 3 Dec 2026 16:49:38 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=FD03Jb6qCef9x
	aG0GUbs3Ef8PIIrbosW+BcwpPfjKmg=; b=fD1ifXmJfeqEherUom3YM+/MzpQBG
	ZZzIaxCVBoZJR2twHkehWsAujS4BpNQU/t4H1ErziHN8xEPxm8DSjQP349gUxzG0
	O/pcymm0m3xHZIMqNHBeWnr1vdRpUJQ2p5d3OOVuSiYm9gaymSValy/hel8bZ2AH
	Y0Z9I0gAXzBr4e1ZxGpXiqB49t9ozLDirkKZkVhDHkvDx5kwJRG8rcJF0Qf6dU7Y
	p1dAdvDSvYJB1clw8MwV9d2F8lHaymCDXTnrlyZdfdIuSOYjRSv05URNAoQQs7sS
	ipam+X2O8m8MGPDNEzoj2XX/nImbr2YuHxOeZpDduUk2HuHV8mwKJ6+Jw==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013045.outbound.protection.outlook.com [40.93.196.45])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jbg460bfw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:49:38 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E9vKprNKqI/852/b4pIEpnSoD6CA8pYLq4cFax7eDiaJBap6M80+yJnFHaliJgr2ZAhA64TNbG2i6WxSlHnp0YQxhHrJBBepUTMwv/W89ejv7uDfLxYdDjvTX3kPiKNZxSIR9lZiF353kplks1Ate9Aa2DSemB8jONWvnQJQAqIQIj2r/l9oZXKSJsjXGvMhi4qj27pchI6cn+075elftWvoQRWAXChn0ZkZ2E0dTnIyHugbohmhBh/J8FlONSSKYFtdnnlkEa2OpzuaeZJXDU518RJmKIa+IJf8rT5+ZcxLN4Zwp6i3rzeKVIY1YQxCjnMqYeUWXxzAKCWYF/T4sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FD03Jb6qCef9xaG0GUbs3Ef8PIIrbosW+BcwpPfjKmg=;
 b=mLeCIXMRKgUBfSLimUqLrGhd4OnSYCIoBJExP3ONXueQOakb/Lj704eOLB5JLZgDUkjrRhAGC/jNumYFEXmVNh5angVAqC8Kd7JD5vCrMYSzntMQVgq/PaLdKSpXLgvtqbl2uf14vtLdtEoAGzlAqfnjhsQWlwsfGRTcnlkW5/B0zflqPFKe3/F2dOt5iTdGwQSvug3I8ZATGMR0t3AY2Db8aKqKZbXpwT2gQwuJEti/Pcis+Z6WMLH0gH54HuFCZfWxmFaPShFwv2QRAy7ZRGyrA/bxGq38a6tTjfInMnBE4IlP9cIoa5vzOy+4mX+PZle7IIqSE/fzGyywzb8T6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FD03Jb6qCef9xaG0GUbs3Ef8PIIrbosW+BcwpPfjKmg=;
 b=Lm4R8Rwvp9ejRglmc2VIt46HUN2+Rr/2wy7qte5IN8+lb+QYc9Aa9T3OX6rJorKoMn9G5PzR3sgwZax0suPsPyQXlRVqYIQQNMk1E/H7bDxS+tz45Qpz/nbEJsISLTy0u0oRJ9I5LHJjBLMqDfDiOUEsUJSB01lWY1+17IrkTFE=
Received: from CY5P221CA0193.NAMP221.PROD.OUTLOOK.COM (2603:10b6:930:4::37) by
 PH3PPFAE1A1621A.namprd10.prod.outlook.com (2603:10b6:518:1::7bd) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 22:49:32 +0000
Received: from CY8PEPF0000004F.namprd05.prod.outlook.com
 (2603:10b6:930:4:cafe::51) by CY5P221CA0193.outlook.office365.com
 (2603:10b6:930:4::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 22:49:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CY8PEPF0000004F.mail.protection.outlook.com (10.167.247.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 22:49:31 +0000
Received: from DLEE210.ent.ti.com (157.170.170.112) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 16:49:11 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 16:49:11 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 16:49:11 -0600
Received: from ula0226330.lan ([10.249.32.128])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3MnA7l278131;
	Thu, 3 Dec 2026 16:49:11 -0600
From: Andrew Davis <afd@ti.com>
To: Santosh Shilimkar <ssantosh@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet
	<jbrunet+clk@baylibre.com>, Nishanth Menon <nm@ti.com>,
        Tero Kristo
	<kristo@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, Andrew Davis <afd@ti.com>
Subject: [PATCH] clk: keystone: sci-clk: Remove firmware based clock ID detection
Date: Thu, 3 Dec 2026 16:49:10 -0600
Message-ID: <20261203224910.861331-1-afd@ti.com>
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
X-MS-TrafficTypeDiagnostic: CY8PEPF0000004F:EE_|PH3PPFAE1A1621A:EE_
X-MS-Office365-Filtering-Correlation-Id: ccf3ab69-2e4f-4226-4183-08df518fb1d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|36860700016|82310400026|261026140227099003|261028144727099003|56012099006|261021121427099003|261021123027099003|261009223027099003|261026130827099003|261022075727099003|261021130227099003|261021135927099003|261022115727099003|261026121527099003|261026135527099003|261022105027099003|261021133027099003|261102123227099003|261022113327099003|10067099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	BVQ/GWWImuQdxeJtcAV8n4x2aSGCaPXxXtks9oBo+QAx4BFzeOCKYMb1WLYS2DELTA3tTL/Kzjz9nJAh3yR7KGSFNjBYhOrP1Ky3Ks09k89p1ApMdx2u6Ti2l01T/XKJThFWd/ZCp4pvhGZwsVkJmiJoQ2zOMwLrQMcmoyDrsGF/Z+JUkB60SCO9b9HhQ10h1pOOUS9R8xX0yEG0CitzvfczsD/zA7e8qUiMRsALXDNCcNPeoDD4TTbXZlrz8wQz0L6G8SGh8l8zITt59kVXdkN44EYHLCZMxgOUrGjK4IrNbHzaPDUjD5+ygrkL9sTbQWGvPIxkDhqdQWhNEMjbCn8JY4RyFZ/yf/6m9rSCkTjSQM/QoRQbdVD+YjQWfGwEywy24DN8WgGyhRSEg592QEIF6TNceABGaqyaQCspM1189bMwW1ySnU81uCGZXwfwwFmIEuKUH3YA8L3mDmP05vb5q67441hW5K47u/aVy1MX9xQagIaWanVq09pbutF20Z4tzJGl9PQ1peLtXhwxIGcgXjxHEzRGRBZilphETlCZoMEmHT25nB0qkbQx3naMcLDHQfgSLuFZLAa+hBOlis2fOYMol3S8RBpHJVac//m4OFNUEiofz9iNg1zLigyGyW4E+ci5Y0PnPHwADAhSceoLzK6M3UPlpa5PRmJnpCFcazeFM58Q8OOtSPlHFVqQyctfixENz77lLTVx7VDlhw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(36860700016)(82310400026)(261026140227099003)(261028144727099003)(56012099006)(261021121427099003)(261021123027099003)(261009223027099003)(261026130827099003)(261022075727099003)(261021130227099003)(261021135927099003)(261022115727099003)(261026121527099003)(261026135527099003)(261022105027099003)(261021133027099003)(261102123227099003)(261022113327099003)(10067099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kXyAer7gy4dZDk6ucPX+CO8v2IKBuv9Jilq5zY727lpUVpgASv0/xQG4CHoxrE8wsSK08/1XttNk2jAu3f8U3smAz7xNXJ8Yj3OEzpjJzOxugwKCFBbpeiAmVTgAFc4QlO0wKPIPoeYbnhcP6sBXa4lzEv5u6u/RGRbfM/xqJeIyETexn3jyxjBrm5WvkEFOerR7oc3Bef8GZMHFf09wQWyTFVoQlb3opxeqo341VWeHECsdC+K+T544z5lrEBQ5WKXkyJEIOEzNy/OeoRTQvbUp2599eDXvegJgXC5QXQIgEZrUX6FF+FhsoZ+buN/ogfxI9/aqbSq5bWN/AKVVUNMLfvF2bdbBzVvutwXxmc9CMy2TfRFfEsgKhzv8soGxq/utH0W0oS6N4NN9BlFbCPZW3v5xsPfLt4xDuu0sbZ9HsDXod+gJ6wsejMFR56Ht
X-Exchange-RoutingPolicyChecked:
	EHoyZSM1LPVUambQ9GIfaIx2B6fNrST34BmoM7zVoh6op4iN2lA+S5Uvjj0NHT7KP+CoVrrNmzBHI/HEHZkjPS55dH+0Byv7nk/zyvJzijscsrbIULrNUITgmTLTSbZicDN3rbuADql+m5TrC1ISSEMOwjpYqI12ffDwzAmT1XESQmaGW+RYeqJdPkT9jjwCwsgHFSPlJmKlG/IXkwQam4YNx9iNKAkNVovL9Uz1oVd5rgVtZRscLInGU6oPgSzRRAROzHrv9VUrzbpmTWHnwzLug2RfzqhGc4Yf1GBGwXDL7qqGXeaWrtQ8e7OUXN8FrgeCB4xxhttYMnek0REBbA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 22:49:31.4501
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ccf3ab69-2e4f-4226-4183-08df518fb1d2
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF0000004F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPFAE1A1621A
X-Proofpoint-ORIG-GUID: UGBPzzHq5Bk-p3bAKDy1bIm2zfFxGncJ
X-Authority-Analysis: v=2.4 cv=fZQ4WEQF c=1 sm=1 tr=0 ts=6b11f202 cx=c_pps
 a=9wPeeuiWglyMylSd9qupQA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=r3DCBslv7Kb4NlfWBOMA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5MCBTYWx0ZWRfXzYeMvKAkAel3
 6bJ9QrmXwLUlLbkTxiTwjyb3wzek9xXZ/YgsirzpA7ytByvINmqJnj28QzJBp2Ah2YocjALKQW4
 2vtO/Wiq/6oPjZuYDXxLY7li3O5EXmtwGUePBx9j4XcJAIyZYguU/RD4kPsVWfAqudcGE0HNVKq
 GxUyA6quMn761INeUzQY4FKQkeWka2+m+IdQ102g29Wr9G72GKdQFZ1RIAhAIYWuGiRpP02Aalm
 01ORWcb6rURuc2IKdt/dwT4swAjku419jZnFVJGv/mAKvYIIFMSN2grHs6NC/Ugc3ts/2WB9bsw
 oZMexdwqpaOkgTiKzf6aTScV5ZDLzM4O8Z/3ixstbP8IBEra1AFcR1Gq3xQXPqHbe1S3pykkdu5
 +kInRXeq0lhOi3wX6xdRPqqG9UeegJ5Ehk+BRAD82QlJ2WFIHoqWLXRT13o9yJmVYH/xEF04KPB
 JdFXZRrs8N4/TAYgThg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5MCBTYWx0ZWRfXwtVaXbveOrr2
 99BZfEL1d3+jWIY/Zp67gIDPMdg7S4y6QH+lWRo+cF773F9OkYyo+6yymZGkt1plFSSiweOI11N
 0XBeuO7oR4uBu2m7qlT1YKV1LMWXtbc=
X-Proofpoint-GUID: UGBPzzHq5Bk-p3bAKDy1bIm2zfFxGncJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 impostorscore=0 phishscore=0 adultscore=0
 bulkscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030090

For all drives using this driver clocks are probed from DT. The older
method of getting clock IDs from firmware was left in case it would
be useful for debugging purposes. The old code has bitrotted and most
likely doesn't work with new firmware. As AI is now finding bugs in it
and causing churn, easier to just delete this old function.

Signed-off-by: Andrew Davis <afd@ti.com>
---
 drivers/clk/keystone/Kconfig   | 11 -----
 drivers/clk/keystone/sci-clk.c | 85 ----------------------------------
 2 files changed, 96 deletions(-)

diff --git a/drivers/clk/keystone/Kconfig b/drivers/clk/keystone/Kconfig
index e64d6726048f6..9d019fc32fd64 100644
--- a/drivers/clk/keystone/Kconfig
+++ b/drivers/clk/keystone/Kconfig
@@ -16,17 +16,6 @@ config TI_SCI_CLK
 	  If you wish to use clock resources from the PMMC firmware, say Y.
 	  Otherwise, say N.
 
-config TI_SCI_CLK_PROBE_FROM_FW
-	bool "Probe available clocks from firmware"
-	depends on TI_SCI_CLK
-	default n
-	help
-	  Forces the TI SCI clock driver to probe available clocks from the
-	  firmware. By default, only the used clocks are probed from DT.
-	  This is mostly only useful for debugging purposes, and will
-	  increase the boot time of the device. If you want the clocks probed
-	  from firmware, say Y. Otherwise, say N.
-
 config TI_SYSCON_CLK
 	tristate "Syscon based clock driver for K2/K3 SoCs"
 	depends on ARCH_KEYSTONE || ARCH_K3 || COMPILE_TEST
diff --git a/drivers/clk/keystone/sci-clk.c b/drivers/clk/keystone/sci-clk.c
index 967f779003587..193b503ad29e1 100644
--- a/drivers/clk/keystone/sci-clk.c
+++ b/drivers/clk/keystone/sci-clk.c
@@ -453,82 +453,6 @@ static const struct of_device_id ti_sci_clk_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, ti_sci_clk_of_match);
 
-#ifdef CONFIG_TI_SCI_CLK_PROBE_FROM_FW
-static int ti_sci_scan_clocks_from_fw(struct sci_clk_provider *provider)
-{
-	int ret;
-	int num_clks = 0;
-	struct sci_clk **clks = NULL;
-	struct sci_clk **tmp_clks;
-	struct sci_clk *sci_clk;
-	int max_clks = 0;
-	int clk_id = 0;
-	int dev_id = 0;
-	u32 num_parents = 0;
-	int gap_size = 0;
-	struct device *dev = provider->dev;
-
-	while (1) {
-		ret = provider->ops->get_num_parents(provider->sci, dev_id,
-						     clk_id,
-						     (void *)&num_parents);
-		if (ret) {
-			gap_size++;
-			if (!clk_id) {
-				if (gap_size >= 5)
-					break;
-				dev_id++;
-			} else {
-				if (gap_size >= 2) {
-					dev_id++;
-					clk_id = 0;
-					gap_size = 0;
-				} else {
-					clk_id++;
-				}
-			}
-			continue;
-		}
-
-		gap_size = 0;
-
-		if (num_clks == max_clks) {
-			tmp_clks = devm_kmalloc_objs(dev, sci_clk,
-						     max_clks + 64);
-			memcpy(tmp_clks, clks, max_clks * sizeof(sci_clk));
-			if (max_clks)
-				devm_kfree(dev, clks);
-			max_clks += 64;
-			clks = tmp_clks;
-		}
-
-		sci_clk = devm_kzalloc_obj(dev, *sci_clk);
-		if (!sci_clk)
-			return -ENOMEM;
-		sci_clk->dev_id = dev_id;
-		sci_clk->clk_id = clk_id;
-		sci_clk->provider = provider;
-		sci_clk->num_parents = num_parents;
-
-		clks[num_clks] = sci_clk;
-
-		clk_id++;
-		num_clks++;
-	}
-
-	provider->clocks = devm_kmemdup_array(dev, clks, num_clks, sizeof(sci_clk), GFP_KERNEL);
-	if (!provider->clocks)
-		return -ENOMEM;
-
-	provider->num_clocks = num_clks;
-
-	devm_kfree(dev, clks);
-
-	return 0;
-}
-
-#else
-
 static int _cmp_sci_clk_list(void *priv, const struct list_head *a,
 			     const struct list_head *b)
 {
@@ -667,7 +591,6 @@ static int ti_sci_scan_clocks_from_dt(struct sci_clk_provider *provider)
 
 	return 0;
 }
-#endif
 
 /**
  * ti_sci_clk_probe - Probe function for the TI SCI clock driver
@@ -699,19 +622,11 @@ static int ti_sci_clk_probe(struct platform_device *pdev)
 	provider->ops = &handle->ops.clk_ops;
 	provider->dev = dev;
 
-#ifdef CONFIG_TI_SCI_CLK_PROBE_FROM_FW
-	ret = ti_sci_scan_clocks_from_fw(provider);
-	if (ret) {
-		dev_err(dev, "scan clocks from FW failed: %d\n", ret);
-		return ret;
-	}
-#else
 	ret = ti_sci_scan_clocks_from_dt(provider);
 	if (ret) {
 		dev_err(dev, "scan clocks from DT failed: %d\n", ret);
 		return ret;
 	}
-#endif
 
 	ret = ti_sci_init_clocks(provider);
 	if (ret) {
-- 
2.43.0


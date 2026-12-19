Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797691284;
	b=xdeJBnl6fDikjr5NLySYgHqrSLpi0NOpfCJDICushTY9zcfMn+PLRb3mruqT1pMYykE1
	 CjW6BXZ4KeI5UG0LZhoVsWA6Ra8J40BvudmnWkAu4WF799NbhZyZvap4vDeuVANLfsJPe
	 +k0aV73AD+35gRH1X9Q6o7zE49HHBFxu4RCSxZEORfcYLo3IPKR4ervgeqB/mrZsaBYDq
	 OxaHe0YmQ8PHUdHYK/XA4UIADi3MNqJNs6Grez6RHOpgzi3kIsAvthdMvWr4jZwjDohwz
	 gDPs5viRUfZhhA4XexDHFeX15wOTFk8St51d5YwvIyoAEC+nq7eXCA397jGOakQ70GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691284;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MvPXYfGQuHY0xw8aWAgSRNHrIGEY09jrZbxJX0LbVks=;
	b=UopZ864ZWC57gucpOUmsIj8mNjEYIqCpA5wb3HCG0O54qt248fqi+FRYqS5EXbZvIgvI
	 tmct4OGXLe9maXBUP6QKZI0b4ZkF7TR/2GburR5X697Cmv8++1hvaCvlOAVdUeRs4ovqb
	 lTuLyMQv7VqIJLxiK3i0PfV95dMVIoiteDqrE9lMlgXwhq8u3cITzIMOIguv63B8U3f2E
	 i6nQtWRK/2vCKa5+ZcDVmnGYI1iTsD673MmSe0ZoteS+XP9tkcIejH5hymhbanZs9VGtB
	 jFf/LPf3FwZulx5lOyHUK8R6l9ohuN+grpZyiycprKdq12/RDw6JVWaL4xz28snJmsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=FMStYoi+;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=CJNRPBTM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B12606A337;
	Sat, 19 Dec 2026 14:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B12606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=FMStYoi+;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=CJNRPBTM
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BJCFdoM2024729;
	Sat, 19 Dec 2026 08:40:59 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=MvPXYfGQuHY0xw8aWAgSRNHrIGEY09jrZbxJX0LbV
	ks=; b=FMStYoi+c+KdTxSosLDlQ7S6RuNo14kaRpS9PnAMFZrEjh7QHy3q0253d
	Cnh54bN71UnpVxZJUZ+ED1C2hfwSQKWTVqBXMrb9gh781iNU8LXfVxqLIR1N3lKj
	FzNwtSnOiUIWj0IofmpdI3Dh1CGXY4aYpZtxmUN3KvNlbpY64oAXa381H6H3Z2xw
	55onFAHofwrCVgxDzTTECVWw4Cv+ig0xRK0zEJKuwtQ9QEXK7wMNSFkL2S5/S5Ti
	di6x0t6rE88ihtC8ABm4JZF0UR/qpK3WepzFslidS5td06KfntovCgA5L+tBK6Zr
	3GxUvX6tuG9aKHhiQZ5FVqKkDaKXQ==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012061.outbound.protection.outlook.com [40.93.195.61])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jn26yx3d5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sat, 19 Dec 2026 08:40:59 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lqvm8Oq4ZmMKWwc9EVRJvZ3aI+fgSToXSa/oq5qeHtAlsziTfh0XWrve7g+6KOslo303z8Op82Z8ituE63Q1E95zjpOIpFpDH8DBmPUzRfzP2tOZcCQVXYtGM1+e0OMWRcqIP7gmNJPDvK51NAivbJ63JxvWOreZJ8ylinRsZx9925YQsZlSDVxTFkh90sFrhTr17i1jTVJtOPs0/E5JbX9r5xfLDnG6IKPwyx1Y4E3UoKZ+PUjriWzfpBb3t+wbuhIVM8kZ5cq2axu/nEeJGvsOzRdSb/AD+TZ34+pvrxVVIkiX9Y2ZAABStCmovkCzksVWVTj7Je1ZFf6R90DEQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MvPXYfGQuHY0xw8aWAgSRNHrIGEY09jrZbxJX0LbVks=;
 b=DnmFWLWgl8lI2Wm5Ho28sv/uennqHlrOy6ppnSWjse8AYJQnvSaGKB+o1+NLP2z7wSd+EWMzcSGeMDfVaY6sa0zipLh4qT7MZ46gG0lF15gyVZK/Ak5UCR5IP5Ntvw0lp5YgZczTReYMDoJQ5xedAbS9w5bJFrgX0v4vck2CGx9HLCfEcYBzvpowVSPWyyMl5ekDJLHQBxfDFUM9WVqwCwW9bK4wxdFv6s+h54lbMIeJMQ12cgY9os//IPNVLvhNsDolxACXt0cFBR2bWYL5y8IkVTKbW81kOu0YwoY/uNv9YDcmYmldA4UJ1g5nrDjkEk0iQLzns3w1TMC30Sf6Tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=redhat.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MvPXYfGQuHY0xw8aWAgSRNHrIGEY09jrZbxJX0LbVks=;
 b=CJNRPBTMaGyQ41YQlVqgF20WZ245DCnfcuX+vNG4pzJEo460n067imZNoc3PZiSLwO5rs6rK0w11bD3Ic6qrS2zFhjfJhMUl4V8DtstfUBP2Wat6hfcQ/7mfM8z/EXp4hFG57b5G5IcJoCOjdkAAlog7/S6hV3XJJvAqLDRA5cA=
Received: from IA1P220CA0018.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:464::9)
 by DS0PR10MB997624.namprd10.prod.outlook.com (2603:10b6:8:315::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Sat, 19 Dec
 2026 14:40:56 +0000
Received: from IA0PEPF00000043.namprd04.prod.outlook.com
 (2603:10b6:208:464:cafe::ae) by IA1P220CA0018.outlook.office365.com
 (2603:10b6:208:464::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sat,
 19 Dec 2026 14:40:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 IA0PEPF00000043.mail.protection.outlook.com (10.167.249.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sat, 19 Dec 2026 14:40:55 +0000
Received: from DLEE210.ent.ti.com (157.170.170.112) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 19 Dec
 2026 08:40:45 -0600
Received: from DLEE204.ent.ti.com (157.170.170.84) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 19 Dec
 2026 08:40:45 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sat, 19 Dec 2026 08:40:45 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BJEej8o1396754;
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
CC: Sascha Hauer <s.hauer@pengutronix.de>, Sen Wang <sen@ti.com>,
        =?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
        <mfd@lists.linux.dev>, <linux-clk@vger.kernel.org>,
        <linux-gpio@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Devarsh Thakkar <devarsht@ti.com>
Subject: [PATCH v10 4/4] pinctrl: Add TI CDCE6214 pin configuration driver
Date: Sat, 19 Dec 2026 08:40:23 -0600
Message-ID: <20261219144030.1613133-5-sen@ti.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000043:EE_|DS0PR10MB997624:EE_
X-MS-Office365-Filtering-Correlation-Id: 47937a2d-b679-4719-6215-08df5dde16db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|7416014|82310400026|23010399003|5023799004|56012099006|6133799003|3023799007|22082099003|18002099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	yMY3eNiVNQmZW8OoJwCUHsuOKK+C62EjabUtBUErXH8tz+320EaNVPL6JnoXMtUzBMYf8VuifWEmCFBh/C3oOdjH/L0Uaoap2nk4RUd9/wvahcnjNLO1HHQglJXlacOtK0qdZO6aW+mSYu5SAQpExKf/xXfJukg96DLyHZaCGscVYnx6x16Mq8vtXxD+15SaOp+/eWS/d12IBNupGJL3PJ095xrSqAp+TQubi7k2mG3tDRGLoiJ9C/LlywSWSlY0O43POi4gSIvIRtnArY7H+PEHoAMaMDuTaxWLgQKSyl0HbijsATZCznA48GZoTm/cN/O5Uem96Zi9O7Ug07cGbX3oGVHoSO8x+V5mUgjAI6HI0nR3XQ3h9ZhejiZpXSLXHNkwDsiaoVtpVxloBmrI2WiZKBq1K6iaVDNyP1gqytv12aH/OnmgPVlD1m31tNb17A18ZSRZLDmoWRHzErDFPlRsEZ5daRDQisv4ARlvFXLiiu3v6pr3NqTkiT45gHnMznAkZwU1yz+ED1TJdSpnOkHAzvjrmc0Dc3CDpLaV0IFY6q2mCbOwwV/9hfx6DVCCLZ6TvyLsG8MgcKZUwBTyCmf9pC+4cvYZRaeYHauUXxRGOYvf/xiHx9hQ6w5yrCLpBjCRpa/fvG0bMm4BJmytMxWl9OftxS8qqr+/1oND/PoZAq5VZj2VbBklf+eyZ91cNTf/AlyIv362IBtB/S2khQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(7416014)(82310400026)(23010399003)(5023799004)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Jn8V4wORkKnS6zLSKep9PNMH+drcx1BUemNnTxjj//w/fRmZ43gxVoJC8f+tjqMU2AujLd5UENaMGZN/5YfxdwbpErRKK/LflzxOTcth7NZMpyjcGgMGq2YGxz+SIkotavH32kxCZFdL7GJFoQwCb18fAf2/YyVoMHSyTZzU4CpQa8BWRaqbfN6vFnA4Rx1QPbPo67Ar3cByShzsLOHDzvWwD0t9I28Zfzg/lxPEawI/ICFyDuTGjTVLg2mRR+NqAnJEz+GqoDkRN6s+m+yVWI/4DS/FJwIwo6t07qWG5Ief8BkjWJGpXl1eoamGB9ueOZ1oUiDjRl9jh7G0m4h1DJkgT+y9XJmMG6n/ouUXAYkC4dp2iAD3Hm47R4dBKvIyEa3Tl/KcLj6ccNJ4JIbhzvL1SPDMKs9J3ar4ox5/txrp4rRsL/ZQN4KV6mZ9nl0t
X-Exchange-RoutingPolicyChecked:
	i00NV2aDOO7RIcZClVjCRsISRuDVJ+hKdCeoIxGvCciYuJu/3nLQVsXh/IbUU2FaSMudTwFcWm3EZSKiM3a84hB9GWUWh1EPnbZVTSc+tlVyf/M+Cuh80U+4pmVupiMu1SL2f79fzPQZLlmZd9Vv0i6SyCZDWa+Sbo6kBT4b7dItjYTjDqCDCELxyD3EZXjqqw/csSvRG+vE5ZAgjFTd9Fn62D9D+xDbEf4dOH55FZKwneVILbT0HHiQHFgMELoJ5ZA2qe6e3OtM+pXPO9zlnO3KYslYg2Uuxwe2JyU+UnthEl2LKBe53m6f8DsMz38Hrpyp2QuWyr8KUf5X9a200A==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 14:40:55.6291
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 47937a2d-b679-4719-6215-08df5dde16db
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000043.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB997624
X-Proofpoint-ORIG-GUID: Sh8U6PTuVjsZz5y7CQ0ZmZuA-a0xFyoK
X-Authority-Analysis: v=2.4 cv=OvfaWC/t c=1 sm=1 tr=0 ts=6b26977b cx=c_pps
 a=N7UEZcGu6nKKiVkixTDHSg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8
 a=K5XJqDNgLL0rH-AfnZoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=v8W73zfDbPEydSPVdVw7:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA1OCBTYWx0ZWRfX9Yu0xVhAYSKc
 oj8pMN8y84eWuxT0GQk3W8UegJc4oIm34am5ryMmwt2LNKXdYm1rePLqu7QFodXD9GrDngzouHf
 Ct1wkwi4RtrV7gFp4X0+S1G+I0t/Mi0dU4WSslNOyXPyCynxGUFUBJdkOAxnPVaIL6tS4//JnkD
 CrmDZX2tCGODUyEJCQ2mEKg3oLl545RwtI/FZ9trxuHPtB7gRut/YUqJ/rZHYgQxicGBDKZ237S
 4xOJir3n0dST+w1Txz9efcUX+i1IuD/rK9TJJF8Yc+wIxvAKvuVPH/LBFwrIZrWGGz1ZpJayigc
 eIQp0HeIGvYRbTZn0w/3miHgeFSTpgBAeLAW8Ctu6Wnv4x5KXIji+6N3KlhXv4gPda7yW7jRC0m
 xrlvGRpQDsfFhebW8TK6wU9QoE6WtE9qfQ2j+UsdLTSf/pmeP8PrHmsMdCMj4sW5JIy/8vpoyov
 CagtP6koW+ljCoOdlPQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA1OCBTYWx0ZWRfX7MaWOX22G/9O
 5YLluEUAyFbEu6Qd/LzU2PMIBHjxR6snBLNZQ4xTlv57kRN0z/P1MqLebQwyCI8sEylZ/t2oe7W
 jFVQBTIVz5KQnxQvfOSHHhj7l7HMyJY=
X-Proofpoint-GUID: Sh8U6PTuVjsZz5y7CQ0ZmZuA-a0xFyoK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 adultscore=0 clxscore=1011 lowpriorityscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190058

From: Sascha Hauer <s.hauer@pengutronix.de>

The CDCE6214 clock generator needs its pins configured for the selected
input and output modes:

- PRIREF can be configured as LVCMOS or differential input
- SECREF can be configured as LVCMOS, differential or oscillator input
- OUT0 is a LVCMOS output
- OUT1 and OUT4 can be configured as LVDS, LP-HCSL or LVCMOS outputs
- OUT2 and OUT3 can be configured as LVDS or LP-HCSL outputs

The oscillator load capacitance and bias current and the polarity of the
LVCMOS outputs are configurable as well.

Add a pinctrl driver for the pin configuration child of the CDCE6214 MFD
core. The configuration is applied as a hog from the pinctrl-0 property
of the CDCE6214 node.

Signed-off-by: Sascha Hauer <s.hauer@pengutronix.de>
[sen: split out of the clock driver into a platform driver below the MFD
 core, register with the fwnode of the MFD parent, depend on OF,
 disable the other buffers of an output before enabling the selected one,
 return -ENOTSUPP for parameters a pin does not have]
Co-developed-by: Sen Wang <sen@ti.com>
Signed-off-by: Sen Wang <sen@ti.com>
---
 drivers/pinctrl/Kconfig            |  10 +
 drivers/pinctrl/Makefile           |   1 +
 drivers/pinctrl/pinctrl-cdce6214.c | 599 +++++++++++++++++++++++++++++
 3 files changed, 610 insertions(+)
 create mode 100644 drivers/pinctrl/pinctrl-cdce6214.c

diff --git a/drivers/pinctrl/Kconfig b/drivers/pinctrl/Kconfig
index 93df68259ca7..8f5933e08400 100644
--- a/drivers/pinctrl/Kconfig
+++ b/drivers/pinctrl/Kconfig
@@ -188,6 +188,16 @@ config PINCTRL_BM1880
 	help
 	  Pinctrl driver for Bitmain BM1880 SoC.
 
+config PINCTRL_CDCE6214
+	tristate "TI CDCE6214 pin configuration support"
+	depends on MFD_CDCE6214 && OF
+	select GENERIC_PINCONF
+	help
+	  Pin configuration support for the TI CDCE6214 clock generator.
+	  It sets the signal type of the reference inputs and clock
+	  outputs, the crystal load capacitance and bias current, and the
+	  CMOS output mode.
+
 config PINCTRL_CY8C95X0
 	tristate "Cypress CY8C95X0 I2C pinctrl and GPIO driver"
 	depends on I2C
diff --git a/drivers/pinctrl/Makefile b/drivers/pinctrl/Makefile
index 0d8aad5ed129..32ba5eed9b29 100644
--- a/drivers/pinctrl/Makefile
+++ b/drivers/pinctrl/Makefile
@@ -22,6 +22,7 @@ obj-$(CONFIG_PINCTRL_AT91PIO4)	+= pinctrl-at91-pio4.o
 obj-$(CONFIG_PINCTRL_AW9523)	+= pinctrl-aw9523.o
 obj-$(CONFIG_PINCTRL_AXP209)	+= pinctrl-axp209.o
 obj-$(CONFIG_PINCTRL_BM1880)	+= pinctrl-bm1880.o
+obj-$(CONFIG_PINCTRL_CDCE6214)	+= pinctrl-cdce6214.o
 obj-$(CONFIG_PINCTRL_CY8C95X0)	+= pinctrl-cy8c95x0.o
 obj-$(CONFIG_PINCTRL_DA850_PUPD) += pinctrl-da850-pupd.o
 obj-$(CONFIG_PINCTRL_DA9062)	+= pinctrl-da9062.o
diff --git a/drivers/pinctrl/pinctrl-cdce6214.c b/drivers/pinctrl/pinctrl-cdce6214.c
new file mode 100644
index 000000000000..7f20f02bd7de
--- /dev/null
+++ b/drivers/pinctrl/pinctrl-cdce6214.c
@@ -0,0 +1,599 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Pin configuration driver for the TI CDCE6214 clock generator
+ *
+ * datasheet available at https://www.ti.com/lit/gpn/cdce6214
+ *
+ * Copyright (c) 2023 Alvin Šipraga <alsi@bang-olufsen.dk>
+ * Copyright (c) 2025 Sascha Hauer <s.hauer@pengutronix.de>
+ * Copyright (c) 2026 Sen Wang <sen@ti.com>
+ */
+
+#include <linux/of.h>
+#include <linux/mfd/cdce6214.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/regmap.h>
+#include <linux/bitfield.h>
+#include <linux/pinctrl/pinmux.h>
+#include <linux/pinctrl/pinctrl.h>
+#include <linux/pinctrl/pinconf.h>
+#include <linux/pinctrl/pinconf-generic.h>
+#include <dt-bindings/clock/ti,cdce6214.h>
+
+struct cdce6214 {
+	struct device *dev;
+	struct regmap *regmap;
+	struct pinctrl_desc pdesc;
+};
+
+enum cdce6214_pin_name {
+	NONE,
+	PRIREF,
+	SECREF,
+	OUT0,
+	OUT1,
+	OUT2,
+	OUT3,
+	OUT4,
+};
+
+static const struct pinctrl_pin_desc cdce6214_pinctrl_pins[] = {
+	PINCTRL_PIN(PRIREF, "priref"),
+	PINCTRL_PIN(SECREF, "secref"),
+	PINCTRL_PIN(OUT0, "out0"),
+	PINCTRL_PIN(OUT1, "out1"),
+	PINCTRL_PIN(OUT2, "out2"),
+	PINCTRL_PIN(OUT3, "out3"),
+	PINCTRL_PIN(OUT4, "out4"),
+};
+
+enum cdce6214_io_standards {
+	cdce6214_iostd_min,
+	cdce6214_iostd_cmos,
+	cdce6214_iostd_lvds,
+	cdce6214_iostd_lp_hcsl,
+	cdce6214_iostd_xtal,
+	cdce6214_iostd_diff,
+	cdce6214_iostd_max
+};
+
+#define PIN_CONFIG_IOSTANDARD		(PIN_CONFIG_END + 1)
+#define PIN_CONFIG_CMOSN_MODE		(PIN_CONFIG_END + 2)
+#define PIN_CONFIG_CMOSP_MODE		(PIN_CONFIG_END + 3)
+#define PIN_CONFIG_XO_CLOAD		(PIN_CONFIG_END + 4)
+#define PIN_CONFIG_XO_BIAS		(PIN_CONFIG_END + 5)
+
+static const struct pinconf_generic_params cdce6214_dt_params[] = {
+	{"ti,io-standard", PIN_CONFIG_IOSTANDARD, cdce6214_iostd_min},
+	{"ti,cmosn-mode", PIN_CONFIG_CMOSN_MODE, CDCE6214_CMOS_MODE_LOW},
+	{"ti,cmosp-mode", PIN_CONFIG_CMOSP_MODE, CDCE6214_CMOS_MODE_HIGH},
+	{"ti,xo-cload-femtofarads", PIN_CONFIG_XO_CLOAD, 0},
+	{"ti,xo-bias-microamp", PIN_CONFIG_XO_BIAS, 0},
+};
+
+static const struct pin_config_item cdce6214_conf_items[] = {
+	PCONFDUMP(PIN_CONFIG_IOSTANDARD, "IO-standard", NULL, true),
+	PCONFDUMP(PIN_CONFIG_CMOSN_MODE, "CMOS-N mode", NULL, true),
+	PCONFDUMP(PIN_CONFIG_CMOSP_MODE, "CMOS-P mode", NULL, true),
+	PCONFDUMP(PIN_CONFIG_XO_CLOAD, "XO cload", "fF", true),
+	PCONFDUMP(PIN_CONFIG_XO_BIAS, "XO bias", "uA", true),
+};
+
+static int cdce6214_pinconf_get_iostd(struct cdce6214 *priv, unsigned int pin)
+{
+	struct regmap *reg = priv->regmap;
+	unsigned int r24, r57, r59, r63, r65, r68, r70, r73, r75;
+
+	switch (pin) {
+	case OUT0:
+		return cdce6214_iostd_cmos;
+	case OUT1:
+		regmap_read(reg, R57, &r57);
+		regmap_read(reg, R59, &r59);
+		if (r59 & R59_CH1_LVDS_EN)
+			return cdce6214_iostd_lvds;
+		if (r57 & R57_CH1_LPHCSL_EN)
+			return cdce6214_iostd_lp_hcsl;
+		return cdce6214_iostd_cmos;
+	case OUT2:
+		regmap_read(reg, R63, &r63);
+		regmap_read(reg, R65, &r65);
+		if (r65 & R65_CH2_LVDS_EN)
+			return cdce6214_iostd_lvds;
+		if (r63 & R63_CH2_LPHCSL_EN)
+			return cdce6214_iostd_lp_hcsl;
+		return -EINVAL;
+	case OUT3:
+		regmap_read(reg, R68, &r68);
+		regmap_read(reg, R70, &r70);
+		if (r70 & R70_CH3_LVDS_EN)
+			return cdce6214_iostd_lvds;
+		if (r68 & R68_CH3_LPHCSL_EN)
+			return cdce6214_iostd_lp_hcsl;
+		return -EINVAL;
+	case OUT4:
+		regmap_read(reg, R73, &r73);
+		regmap_read(reg, R75, &r75);
+		if (r75 & R75_CH4_LVDS_EN)
+			return cdce6214_iostd_lvds;
+		if (r73 & R73_CH4_LPHCSL_EN)
+			return cdce6214_iostd_lp_hcsl;
+		return cdce6214_iostd_cmos;
+	case PRIREF:
+		regmap_read(reg, R24, &r24);
+		if (r24 & R24_IP_PRIREF_BUF_SEL)
+			return cdce6214_iostd_diff;
+		else
+			return cdce6214_iostd_cmos;
+	case SECREF:
+		regmap_read(reg, R24, &r24);
+		switch (FIELD_GET(R24_IP_SECREF_BUF_SEL, r24)) {
+		case R24_IP_SECREF_BUF_SEL_XTAL:
+			return cdce6214_iostd_xtal;
+		case R24_IP_SECREF_BUF_SEL_LVCMOS:
+			return cdce6214_iostd_cmos;
+		default:
+			return cdce6214_iostd_diff;
+		}
+	default:
+		return -EINVAL;
+	}
+}
+
+/*
+ * OUT1 and OUT4 have the CMOS enable and polarity bits at the same positions,
+ * but with N and P swapped.
+ */
+static int cdce6214_cmos_fields(unsigned int pin, bool p, unsigned int *reg,
+				unsigned int *en, unsigned int *pol)
+{
+	switch (pin) {
+	case OUT0:
+	case OUT2:
+	case OUT3:
+	case PRIREF:
+	case SECREF:
+		return -ENOTSUPP;
+	case OUT1:
+		*reg = R59;
+		*en = p ? R59_CH1_CMOSP_EN : R59_CH1_CMOSN_EN;
+		*pol = p ? R59_CH1_CMOSP_POL : R59_CH1_CMOSN_POL;
+		return 0;
+	case OUT4:
+		*reg = R75;
+		*en = p ? R75_CH4_CMOSP_EN : R75_CH4_CMOSN_EN;
+		*pol = p ? R75_CH4_CMOSP_POL : R75_CH4_CMOSN_POL;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int cdce6214_pinconf_get_cmos_mode(struct cdce6214 *priv, unsigned int pin,
+					  bool p)
+{
+	unsigned int reg, en, pol, val;
+	int ret;
+
+	ret = cdce6214_cmos_fields(pin, p, &reg, &en, &pol);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(priv->regmap, reg, &val);
+	if (ret)
+		return ret;
+
+	if (!(val & en))
+		return CDCE6214_CMOS_MODE_DISABLED;
+	if (val & pol)
+		return CDCE6214_CMOS_MODE_HIGH;
+	else
+		return CDCE6214_CMOS_MODE_LOW;
+}
+
+static const unsigned short ip_xo_cload[] = {
+	/* index is the register value */
+	3000, 3200, 3400, 3600, 3800, 4000, 4200, 4400,
+	4600, 4800, 5000, 5200, 5400, 5600, 5800, 6000,
+	6200, 6400, 6500, 6700, 6900, 7100, 7300, 7500,
+	7700, 7900, 8100, 8300, 8500, 8700, 8900, 9000
+};
+
+static int cdce6214_pinconf_get_xo_cload(struct cdce6214 *priv, unsigned int pin)
+{
+	unsigned int val;
+
+	if (pin != SECREF)
+		return -ENOTSUPP;
+
+	regmap_read(priv->regmap, R24, &val);
+
+	val = FIELD_GET(R24_IP_XO_CLOAD, val);
+
+	if (val >= ARRAY_SIZE(ip_xo_cload))
+		return -EINVAL;
+
+	return ip_xo_cload[val];
+}
+
+static const unsigned short ip_bias_sel_xo[] = {
+	/* index is the register value */
+	0, 14, 29, 44,
+	59, 148, 295, 443,
+	591, 884, 1177, 1468, 1758
+};
+
+static int cdce6214_pinconf_get_xo_bias(struct cdce6214 *priv, unsigned int pin)
+{
+	unsigned int val;
+
+	if (pin != SECREF)
+		return -ENOTSUPP;
+
+	regmap_read(priv->regmap, R24, &val);
+
+	val = FIELD_GET(R24_IP_BIAS_SEL_XO, val);
+
+	if (val >= ARRAY_SIZE(ip_bias_sel_xo))
+		return -EINVAL;
+
+	return ip_bias_sel_xo[val];
+}
+
+static int cdce6214_pinconf_get(struct pinctrl_dev *pctldev, unsigned int pin,
+				unsigned long *config)
+{
+	struct cdce6214 *priv = pinctrl_dev_get_drvdata(pctldev);
+	unsigned int param = pinconf_to_config_param(*config);
+	int arg = 0;
+
+	switch (param) {
+	case PIN_CONFIG_IOSTANDARD:
+		arg = cdce6214_pinconf_get_iostd(priv, pin);
+		break;
+	case PIN_CONFIG_CMOSN_MODE:
+		arg = cdce6214_pinconf_get_cmos_mode(priv, pin, false);
+		break;
+	case PIN_CONFIG_CMOSP_MODE:
+		arg = cdce6214_pinconf_get_cmos_mode(priv, pin, true);
+		break;
+	case PIN_CONFIG_XO_CLOAD:
+		arg = cdce6214_pinconf_get_xo_cload(priv, pin);
+		break;
+	case PIN_CONFIG_XO_BIAS:
+		arg = cdce6214_pinconf_get_xo_bias(priv, pin);
+		break;
+	default:
+		return -ENOTSUPP;
+	}
+
+	if (arg < 0)
+		return arg;
+
+	*config = pinconf_to_config_packed(param, arg);
+
+	return 0;
+}
+
+static int cdce6214_pinconf_set_iostd(struct cdce6214 *priv, unsigned int pin,
+				      unsigned int param)
+{
+	struct regmap *reg = priv->regmap;
+
+	switch (pin) {
+	case OUT0:
+		if (param == CDCE6214_IOSTD_CMOS)
+			break;
+		goto err_illegal_fmt;
+	case OUT1:
+		switch (param) {
+		case CDCE6214_IOSTD_CMOS:
+			regmap_clear_bits(reg, R59, R59_CH1_LVDS_EN);
+			regmap_clear_bits(reg, R57, R57_CH1_LPHCSL_EN);
+			break;
+		case CDCE6214_IOSTD_LVDS:
+			regmap_clear_bits(reg, R57, R57_CH1_LPHCSL_EN);
+			regmap_clear_bits(reg, R59, R59_CH1_CMOSN_EN | R59_CH1_CMOSP_EN);
+			regmap_set_bits(reg, R59, R59_CH1_LVDS_EN);
+			break;
+		case CDCE6214_IOSTD_LP_HCSL:
+			regmap_clear_bits(reg, R59, R59_CH1_LVDS_EN |
+					  R59_CH1_CMOSN_EN | R59_CH1_CMOSP_EN);
+			regmap_set_bits(reg, R57, R57_CH1_LPHCSL_EN);
+			break;
+		default:
+			goto err_illegal_fmt;
+		}
+		break;
+	case OUT2:
+		switch (param) {
+		case CDCE6214_IOSTD_LVDS:
+			regmap_clear_bits(reg, R63, R63_CH2_LPHCSL_EN);
+			regmap_set_bits(reg, R65, R65_CH2_LVDS_EN);
+			break;
+		case CDCE6214_IOSTD_LP_HCSL:
+			regmap_clear_bits(reg, R65, R65_CH2_LVDS_EN);
+			regmap_set_bits(reg, R63, R63_CH2_LPHCSL_EN);
+			break;
+		default:
+			goto err_illegal_fmt;
+		}
+		break;
+	case OUT3:
+		switch (param) {
+		case CDCE6214_IOSTD_LVDS:
+			regmap_clear_bits(reg, R68, R68_CH3_LPHCSL_EN);
+			regmap_set_bits(reg, R70, R70_CH3_LVDS_EN);
+			break;
+		case CDCE6214_IOSTD_LP_HCSL:
+			regmap_clear_bits(reg, R70, R70_CH3_LVDS_EN);
+			regmap_set_bits(reg, R68, R68_CH3_LPHCSL_EN);
+			break;
+		default:
+			goto err_illegal_fmt;
+		}
+		break;
+	case OUT4:
+		switch (param) {
+		case CDCE6214_IOSTD_CMOS:
+			regmap_clear_bits(reg, R75, R75_CH4_LVDS_EN);
+			regmap_clear_bits(reg, R73, R73_CH4_LPHCSL_EN);
+			break;
+		case CDCE6214_IOSTD_LVDS:
+			regmap_clear_bits(reg, R73, R73_CH4_LPHCSL_EN);
+			regmap_clear_bits(reg, R75, R75_CH4_CMOSP_EN | R75_CH4_CMOSN_EN);
+			regmap_set_bits(reg, R75, R75_CH4_LVDS_EN);
+			break;
+		case CDCE6214_IOSTD_LP_HCSL:
+			regmap_clear_bits(reg, R75, R75_CH4_LVDS_EN |
+					  R75_CH4_CMOSP_EN | R75_CH4_CMOSN_EN);
+			regmap_set_bits(reg, R73, R73_CH4_LPHCSL_EN);
+			break;
+		default:
+			goto err_illegal_fmt;
+		}
+		break;
+	case PRIREF:
+		switch (param) {
+		case CDCE6214_IOSTD_CMOS:
+			regmap_clear_bits(reg, R24, R24_IP_PRIREF_BUF_SEL);
+			break;
+		case CDCE6214_IOSTD_DIFF:
+			regmap_set_bits(reg, R24, R24_IP_PRIREF_BUF_SEL);
+			break;
+		default:
+			goto err_illegal_fmt;
+		}
+		break;
+	case SECREF:
+		switch (param) {
+		case CDCE6214_IOSTD_CMOS:
+			regmap_update_bits(reg, R24, R24_IP_SECREF_BUF_SEL,
+					   R24_IP_SECREF_BUF_SEL_LVCMOS);
+			break;
+		case CDCE6214_IOSTD_XTAL:
+			regmap_update_bits(reg, R24, R24_IP_SECREF_BUF_SEL,
+					   R24_IP_SECREF_BUF_SEL_XTAL);
+			break;
+		case CDCE6214_IOSTD_DIFF:
+			regmap_update_bits(reg, R24, R24_IP_SECREF_BUF_SEL,
+					   R24_IP_SECREF_BUF_SEL_DIFF);
+			break;
+		default:
+			goto err_illegal_fmt;
+		}
+
+		break;
+	}
+
+	return 0;
+
+err_illegal_fmt:
+
+	return -EINVAL;
+}
+
+static int cdce6214_pinconf_set_cmos_mode(struct cdce6214 *priv, unsigned int pin,
+					  bool p, unsigned int param)
+{
+	unsigned int reg, en, pol, val;
+	int ret;
+
+	ret = cdce6214_cmos_fields(pin, p, &reg, &en, &pol);
+	if (ret)
+		return -EINVAL;
+
+	switch (param) {
+	case CDCE6214_CMOS_MODE_LOW:
+		val = en;
+		break;
+	case CDCE6214_CMOS_MODE_HIGH:
+		val = pol | en;
+		break;
+	case CDCE6214_CMOS_MODE_DISABLED:
+		val = 0;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return regmap_update_bits(priv->regmap, reg, pol | en, val);
+}
+
+static int cdce6214_pinconf_set_xo_cload(struct cdce6214 *priv, unsigned int pin,
+					 unsigned int param)
+{
+	int i;
+
+	if (pin != SECREF)
+		return -EINVAL;
+
+	for (i = 0; i < ARRAY_SIZE(ip_xo_cload); i++)
+		if (param <= ip_xo_cload[i])
+			break;
+
+	if (i >= ARRAY_SIZE(ip_xo_cload))
+		i = ARRAY_SIZE(ip_xo_cload) - 1;
+
+	regmap_update_bits(priv->regmap, R24, R24_IP_XO_CLOAD,
+			   FIELD_PREP(R24_IP_XO_CLOAD, i));
+
+	return 0;
+}
+
+static int cdce6214_pinconf_set_xo_bias(struct cdce6214 *priv, unsigned int pin,
+					unsigned int param)
+{
+	int i;
+
+	if (pin != SECREF)
+		return -EINVAL;
+
+	for (i = 0; i < ARRAY_SIZE(ip_bias_sel_xo); i++)
+		if (param <= ip_bias_sel_xo[i])
+			break;
+
+	if (i >= ARRAY_SIZE(ip_bias_sel_xo))
+		i = ARRAY_SIZE(ip_bias_sel_xo) - 1;
+
+	regmap_update_bits(priv->regmap, R24, R24_IP_BIAS_SEL_XO,
+			   FIELD_PREP(R24_IP_BIAS_SEL_XO, i));
+
+	return 0;
+}
+
+static int cdce6214_pinconf_set_one(struct cdce6214 *priv,
+				    unsigned int pin, unsigned long config)
+{
+	unsigned int param;
+	u32 param_val;
+	int ret;
+
+	param = pinconf_to_config_param(config);
+	param_val = pinconf_to_config_argument(config);
+
+	switch (param) {
+	case PIN_CONFIG_IOSTANDARD:
+		ret = cdce6214_pinconf_set_iostd(priv, pin, param_val);
+		break;
+	case PIN_CONFIG_CMOSN_MODE:
+		ret = cdce6214_pinconf_set_cmos_mode(priv, pin, false, param_val);
+		break;
+	case PIN_CONFIG_CMOSP_MODE:
+		ret = cdce6214_pinconf_set_cmos_mode(priv, pin, true, param_val);
+		break;
+	case PIN_CONFIG_XO_CLOAD:
+		ret = cdce6214_pinconf_set_xo_cload(priv, pin, param_val);
+		break;
+	case PIN_CONFIG_XO_BIAS:
+		ret = cdce6214_pinconf_set_xo_bias(priv, pin, param_val);
+		break;
+	default:
+		dev_err(priv->dev, "Property %u not supported\n", param);
+		ret = -EOPNOTSUPP;
+	}
+
+	return ret;
+}
+
+static int cdce6214_pinconf_set(struct pinctrl_dev *pctldev,
+				unsigned int pin, unsigned long *configs,
+				unsigned int num_configs)
+{
+	struct cdce6214 *priv = pinctrl_dev_get_drvdata(pctldev);
+	int ret, i;
+
+	for (i = 0; i < num_configs; i++) {
+		ret = cdce6214_pinconf_set_one(priv, pin, configs[i]);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int cdce6214_pinctrl_get_groups_count(struct pinctrl_dev *pctldev)
+{
+	return 0;
+}
+
+static const char *cdce6214_pinctrl_get_group_name(struct pinctrl_dev *pctldev,
+						   unsigned int group)
+{
+	return NULL;
+}
+
+static const struct pinctrl_ops cdce6214_pinctrl_ops = {
+	.get_groups_count = cdce6214_pinctrl_get_groups_count,
+	.get_group_name = cdce6214_pinctrl_get_group_name,
+	.dt_node_to_map = pinconf_generic_dt_node_to_map_pin,
+	.dt_free_map = pinconf_generic_dt_free_map,
+};
+
+static const struct pinconf_ops cdce6214_pinconf_ops = {
+	.is_generic = true,
+	.pin_config_get = cdce6214_pinconf_get,
+	.pin_config_set = cdce6214_pinconf_set,
+};
+
+static struct pinctrl_desc cdce6214_pdesc = {
+	.name = "cdce6214-pinctrl",
+	.pins = cdce6214_pinctrl_pins,
+	.npins = ARRAY_SIZE(cdce6214_pinctrl_pins),
+	.pctlops = &cdce6214_pinctrl_ops,
+	.owner = THIS_MODULE,
+	.confops = &cdce6214_pinconf_ops,
+	.num_custom_params = ARRAY_SIZE(cdce6214_dt_params),
+	.custom_params = cdce6214_dt_params,
+	.custom_conf_items = cdce6214_conf_items,
+};
+
+static int cdce6214_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct cdce6214 *priv;
+	struct pinctrl_dev *pctl;
+	int ret;
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->dev = dev;
+	dev_set_drvdata(dev, priv);
+
+	priv->regmap = dev_get_regmap(dev->parent, NULL);
+	if (!priv->regmap)
+		return dev_err_probe(dev, -ENODEV, "failed to get regmap\n");
+
+	priv->pdesc = cdce6214_pdesc;
+	priv->pdesc.fwnode = dev_fwnode(dev->parent);
+
+	ret = devm_pinctrl_register_and_init(dev, &priv->pdesc, priv, &pctl);
+	if (ret)
+		return dev_err_probe(dev, ret, "pinctrl register failed");
+
+	ret = pinctrl_enable(pctl);
+	if (ret)
+		return dev_err_probe(dev, ret, "pinctrl enable failed");
+
+	return 0;
+}
+
+static struct platform_driver cdce6214_driver = {
+	.driver = {
+		.name = "cdce6214-pinctrl",
+		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
+	},
+	.probe = cdce6214_probe,
+};
+module_platform_driver(cdce6214_driver);
+
+MODULE_AUTHOR("Alvin Šipraga <alsi@bang-olufsen.dk>");
+MODULE_AUTHOR("Sascha Hauer <s.hauer@pengutronix.de>");
+MODULE_AUTHOR("Sen Wang <sen@ti.com>");
+MODULE_DESCRIPTION("TI CDCE6214 pin configuration driver");
+MODULE_LICENSE("GPL");
+MODULE_ALIAS("platform:cdce6214-pinctrl");
-- 
2.56.1


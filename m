Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797691285;
	b=DKLo0IHM1mmdaQbQamSCRBKOeGwEowVzIQodi6bOyT0/nZnUsNT0wkqHYC7j2dEBEucN
	 ib46nSjjsnWsh0MYZWEVll33WJzy8AF4GQcUseRLVmdoHwnUN9H8IciOYnSz5A/rQkk8A
	 jNg4HbvXq/qptuSTbagZb+wOgiH9xjJVRwW30zaSxqHukzR63BP04OI1QDb5icMT93v9p
	 Jqotvc0gJR4tjyH+mK7sCkVUPkrLRQzIoOE7HOxfQU62OzeaNAQMDxx05CjMyKt60Dobp
	 A2Z44fLA0PRhg2x36HguXfddYWU93kTiJ7jrzx6qlzrxpxKYGgfG5FIwD1Oe9LRWzGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	bh=P2XQqEtcgH/WzaTOwJC4MxxZJfONS8OrDqrPBSV9C5M=;
	b=nJVJ9dg3F5OnbDcBnkr591KpHlmry868qo8Xapcurw1eBczW/SmxU4jkE5SxuDRGzR9e
	 ayTJq0VL0XbvvUZQvAvuR2wFnf95/1jJr6on/WE3Ff4FOr7kfgcX9UPTaJU/B0eHktUU1
	 NGxJ7mrx9PcU7gIj8vy8nrnFfrN/x6XoTeyQKpqhbnEUoM9t2lNZ3qByH77YvXDjIRdK/
	 oUtkSMjMNhUTQOLfp0R414FdNdzmIh5hufG4CgGniWRpcyAjq+1O8zTSfb8UXxq45aV4o
	 X3CNtaNNq97YCoGd6MZwYPeULYRGrpfSc/81kb7x1rSrCtDrYDmzfAycCLeCmTU9H6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=WeP4Nf2Y;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="OC8CXib/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F748606A339;
	Sat, 19 Dec 2026 14:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F748606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=WeP4Nf2Y;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=OC8CXib/
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BJCGLat2025663;
	Sat, 19 Dec 2026 08:41:16 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=P2XQqEtcgH/WzaTOwJC4MxxZJfONS8OrDqrPBSV9C
	5M=; b=WeP4Nf2YtCQ8QKfrLBgqZ4W8htG0ONQURG3Gnk8AkdmVW4+uAwok4xQd/
	TWSq9yLFbrd1GoL5y6yJVfOHerKuEy6LKmk6kN4Y2cGIhW8GqqtGWN5H11LIBgpB
	KZuVPE6HkPyqWD9aKdTbwSUG20LANXnBw0tQjXlUHtwO75m2ZU7gh+/8hK3BFwNu
	YyHgpeOV3d9r20L+7JUcAtV8O6bZHZ+OKlcWirB5HeTZsJ2o6j6w9BDpm8qDQuUP
	WLBIYiuRcEIPgMx9uktH5iLx+JnTAoh9Jg0JDlkj/smbrsQqSi1j6BruKY7Jzgmn
	JJaZi0P0+Kl/PKZI97qdA3+uyd/+g==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010011.outbound.protection.outlook.com [52.101.201.11])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jn26yx3dw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 19 Dec 2026 08:41:15 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K6J1XEi++MxT0jQrgdLax6nSDQIIDFRHg3K6U/cEOiWkKXEbnGSQ2jUKh8MUmoud0VKlGcscMuxlg99SDBdc/RCXq7Fd+k087UhpmskAVud/TzCr4JJJaNtQZLX31BI0Q87PrHb9DIUqkcfytxwjWcygdvMdBJX2oiCIjNEaxn5DGjdDe6ajbEYpcrXE/v+1iNZaFmbezWtSUfa/JcYLjEH9SjyMcEe/zW4kqdxWJEW/vkXroOOFj9lumSKVDWSZSFURZXNHfD1NVXBBhzljPvXbDbQwr5MX1L0ZKT5P5qIgP5cQAoqHeKlWJ5tn+ktqO+WOub/cUYA6z9DBjvEapQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P2XQqEtcgH/WzaTOwJC4MxxZJfONS8OrDqrPBSV9C5M=;
 b=aaO2cbvjvDfYvM4RhmaMCu/nA5Ylr7mDyLRLYfrgW4wtBCJeyjBsLkaKAMi+T5HMThK6Mi0JRYJ6Wy8sMsPnuz+c9dqqhCNE5yWRW5ABADQP6hO6h0QggxaqviquxIYq8gFEwdhu7F55J3TqKGlhULFXToQp7DVW0l4zqZnPncmTLu9DoAN97BIOIvQ/brKmZ4AyhKiRVaIWMmZz+81MWA/xJC5Ayum/Ao5A3OsYtlOlPzsqAOp5BMv2UL/zEM0AAF7kL5pjEtbPRB3TgxMs5faVTpYRAofZg8EFP3f1eIbCJ+hxaYRS37FFOzq7UQsN/zUFPRTTq9L0Oov2+H3n5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=redhat.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P2XQqEtcgH/WzaTOwJC4MxxZJfONS8OrDqrPBSV9C5M=;
 b=OC8CXib/SQM7uAKpN21IIHuyY5FgNCwJfTtMnaZwC6GlMw4LK06Hf+cK4lnnpcTE3ZfuFNZ1ZciyIttX+3tBbQlFFQuoSAjjc57YncO0fVh3dUBF4HH/+7ekH4NDyTRoS1EV/73MRF59fP3wbZ8T28BFQm4Ie0orEZbO4hyggHQ=
Received: from CH0PR13CA0018.namprd13.prod.outlook.com (2603:10b6:610:b1::23)
 by BLAPR10MB5074.namprd10.prod.outlook.com (2603:10b6:208:30d::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Sat, 19 Dec
 2026 14:41:11 +0000
Received: from CH7PEPF00000015.namprd21.prod.outlook.com
 (2603:10b6:610:b1:cafe::3b) by CH0PR13CA0018.outlook.office365.com
 (2603:10b6:610:b1::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend
 Transport; Sat, 19 Dec 2026 14:41:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CH7PEPF00000015.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Sat, 19 Dec 2026 14:41:09 +0000
Received: from DFLE210.ent.ti.com (10.64.6.68) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 19 Dec
 2026 08:40:45 -0600
Received: from DFLE204.ent.ti.com (10.64.6.62) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 19 Dec
 2026 08:40:45 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sat, 19 Dec 2026 08:40:45 -0600
Received: from localhost (mz02jj9v.dhcp.ti.com [128.247.75.230])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BJEeihj1396743;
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
Subject: [PATCH v10 1/4] dt-bindings: clock: Add TI CDCE6214 binding
Date: Sat, 19 Dec 2026 08:40:20 -0600
Message-ID: <20261219144030.1613133-2-sen@ti.com>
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
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000015:EE_|BLAPR10MB5074:EE_
X-MS-Office365-Filtering-Correlation-Id: 22c66aaa-f6d2-4cb1-36d0-08df5dde1f0e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|7416014|376014|1800799024|56012099006|5023799004|6133799003|3023799007|13003099007|18002099003|22082099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261102123227099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7Gjp5gS2NJkSuHazT0EXHGhfFgJOARsY0bxH2FoOlzsPL8n9VpM+2Uzani9pm3AdCTQ/f30OjtdH0PWoofWGKy13uoDis/r8RlzAFcX7qdkD5oXixktHDuPOpuAdHdX/C4j/dOnvqIxpE4LgyV+wgAMoP+MqPDqxP01hXpTseFlxVoSJd86UsSxTL6AvuRqdYcwYxyh5YamqWQ1Ky2O9n15prlzcoT+TrMJbxaoP0RVAQ7B7wqSEqkUhurQ0mUfQtD4muGoromos0Yw42XwO6TOqER3VoPOzgdQ+4q4FMsZkRiStrBSOL387Aq5dX+F6CNFuf1U2RYHPiFpY2CJ5I7Ws5ASpnol4n+jr7Qbx4w5rLG3RA6rjreednGw5dtGaM4pi00wVv581VRvQW2mESlnECiygw0Q46Ex2zqs2otxxSfm/0qN4iRHEvj3l7CDP80HEPaWVlhdh75uZtW+QzpX1G2zxfpQ8mbgJuiDE6rogZwwXFF5ehfHilKaTQ/R7Rv4lXISbdbyHs+QzOX3sI18njy33oZDp8ocY72YzHH/ykVbWOHIneCq6gX+L4FNp8TrV5zAHPmEfXv3RfXvXh+IOfIOpShWyG18UfIODR+ME+wFgR3LhhDSyrdXeKIkDKvMW1GasylPnhLjkplTQzQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(7416014)(376014)(1800799024)(56012099006)(5023799004)(6133799003)(3023799007)(13003099007)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261102123227099003)(261021121427099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tvSULhDpKYnsXjs5NzMlhZnSqaC55GhVVlrD36S1TYPfSHvRKWTUtq6xIufcMT/Pwkm3Yy1LTY6cDcrUi8gVTpUtv2SkkLxGPj0b7Ep3E0mvBPvVWy46pI/08E5jx20cHNBbHp+qb1/bfWuO7vhAi4i2lbEgrhQoIZaer0uvFnF5jWYJ4A5R19LORcHd0bkHhAjlx/zumf4sYrDfmgqjokvPjZFhWLnhOEHaDD1KzMnRE8KzAwv+HVnFh5xAoezs9cZcRnL53HZD+YhZ+SoXrj420+2oDS/HhOYd0Mk98+Bi6MhpfEL8zNt5EX5nz7lZTmeox9AiPEjWIz+2hlwftqX5MR/3gWfpPuk4zGuS1v+qjwIDVlizllcGyqUQf4fmwWhirSLD/m7yJ+t5q6KGki4vlhDKWLOzmEe/cD8Otk7347UwmkPZJi0D/w/MKrpD
X-Exchange-RoutingPolicyChecked:
	QeC4FoOOwB0Sn8d6jB79Bmq3GNBCpLS6jgHlmma5Z68VmkQCMKyQTAZ8+5d725lu10JZSxoFztWGW3EjRwyolUk8apujKNuj6VSg6fEhuNOa892jOLPhU+PXq29QkEm3aQw7qGdiEOs0Txe/apcFlr6o0RSERcKNkOXjy/JmUdBA0mK3sX0qr9FngAHctWfwKxyoRMOOWwGMQvXuwGO151vaWa1Yvf73WmmdvC5eFaTPUyuLb/xQQKipEX4KCLzeNSQAREU55zgN1p8UKm62aO+VM6JNIYNYf3OibXwqJqKc15ouCViDEJO43fbNMprrSCRIqzfROPSk1bnEOHh6Zg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 14:41:09.4092
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 22c66aaa-f6d2-4cb1-36d0-08df5dde1f0e
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000015.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB5074
X-Proofpoint-ORIG-GUID: DMHWkYUTgm750G7oyAzxRmWK5ETQho72
X-Authority-Analysis: v=2.4 cv=OvfaWC/t c=1 sm=1 tr=0 ts=6b26978c cx=c_pps
 a=WfYMUjdTTdEkkNza/pHfSQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=gEfo2CItAAAA:8 a=sozttTNsAAAA:8 a=tscpssHj4mhgg2w14nsA:9
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA1OCBTYWx0ZWRfX8D0riEcdzSnN
 cCyxRoMlsBMW3ravBx/04PtcYqCS1Xj+3VeOhAUOBUredD1pyfnFcdp/OCX1NeJnKQK+VpyLYem
 SdOfTZdC4sgbjzH2nOmWuDnCi+a1K4WQiwn7LRtq6p9KW0bUhlM0W2hQW/wIHHjOgDMapw4MdcA
 5+d6j0aNue0NbvI7Zlwtz/RKWbcMwUMX8piZ6fQRi2ovqPAc4TF3cwgfsiB+UT1+TGdLk7BShUz
 z/haS6zhWWEmVOpUfYjO1DPIRaa3sJ1JVGFi2NqkSTbp5rzXT0X6YtOFDHTTCoTHvUMvk0OobjI
 qyxPmjUJuTvNAYbobL0C+yiOOrawTYmujCVmvoOKm4jV4BaqOrLJ0/gpUA6ZIXCYTKsC3NKoX61
 DLzQT+YCdrNXxo6MkIy+ErYme0vACfLjUzn3LQQVBYxrmYFOEkFIm7s9swa08iuTxoMFE8ElZMp
 YzYmxoQ9aKwjJfLyCwQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA1OCBTYWx0ZWRfX9mWn3XOx/pPu
 J3TXqUFjgZox4inQhzT4g16i3CD5+qbO+LStgnFz/39bxWAz8FKImTgc6nYizXdHXbCYjCuaxWu
 c+WmRnxpXP6L7eGZRtaXVnximbavvMI=
X-Proofpoint-GUID: DMHWkYUTgm750G7oyAzxRmWK5ETQho72
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 adultscore=0 clxscore=1011 lowpriorityscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190058

From: Sascha Hauer <s.hauer@pengutronix.de>

Add device tree binding for the CDCE6214, an Ultra-Low Power Clock
Generator With One PLL, Four Differential Outputs, Two Inputs, and
Internal EEPROM.

Signed-off-by: Sascha Hauer <s.hauer@pengutronix.de>
[Sen: clock-names, pin configuration node names and clock indices from 0,
 XO property descriptions state the supported range]
Signed-off-by: Sen Wang <sen@ti.com>
---
 .../bindings/clock/ti,cdce6214.yaml           | 200 ++++++++++++++++++
 include/dt-bindings/clock/ti,cdce6214.h       |  25 +++
 2 files changed, 225 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/ti,cdce6214.yaml
 create mode 100644 include/dt-bindings/clock/ti,cdce6214.h

diff --git a/Documentation/devicetree/bindings/clock/ti,cdce6214.yaml b/Documentation/devicetree/bindings/clock/ti,cdce6214.yaml
new file mode 100644
index 000000000000..395941964367
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/ti,cdce6214.yaml
@@ -0,0 +1,200 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/ti,cdce6214.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: TI CDCE6214 programmable clock generator with PLL
+
+maintainers:
+  - Sascha Hauer <s.hauer@pengutronix.de>
+
+description: >
+  Ultra-Low Power Clock Generator With One PLL, Four Differential Outputs,
+  Two Inputs, and Internal EEPROM
+
+  - CDCE6214: https://www.ti.com/product/CDCE6214
+
+properties:
+  compatible:
+    enum:
+      - ti,cdce6214
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    maxItems: 2
+
+  clock-names:
+    minItems: 1
+    items:
+      - enum: [ priref, secref ]
+      - const: secref
+
+  '#clock-cells':
+    const: 1
+
+patternProperties:
+  '-pins$':
+    type: object
+    additionalProperties: false
+
+    patternProperties:
+      '^conf-':
+        type: object
+        additionalProperties: false
+        $ref: /schemas/pinctrl/pincfg-node.yaml#
+
+        properties:
+          pins:
+            items:
+              enum: [ priref, secref, out0, out1, out2, out3, out4 ]
+
+          ti,io-standard:
+            description: |
+              1: CMOS
+              2: LVDS
+              3: Low-Power HCSL
+              4: XTAL mode
+              5: differential
+            enum: [ 1, 2, 3, 4, 5 ]
+            $ref: /schemas/types.yaml#/definitions/uint32
+
+          ti,xo-cload-femtofarads:
+            description: Load capacity for XO in Femtofarad. Rounded up to the
+              nearest supported setting between 3000 and 9000. Values above
+              9000 select 9000.
+
+          ti,xo-bias-microamp:
+            description: Bias current setting of the XO. Rounded up to the
+              nearest supported setting between 0 and 1758. Values above 1758
+              select 1758.
+
+          ti,cmosp-mode:
+            description: |
+              Driving mode for CMOSP output:
+              1: Low Polarity
+              2: High Polarity
+              3: Disable
+            $ref: /schemas/types.yaml#/definitions/uint32
+            minimum: 1
+            maximum: 3
+
+          ti,cmosn-mode:
+            description: |
+              Driving mode for CMOSN output:
+              1: Low Polarity
+              2: High Polarity
+              3: Disable
+            $ref: /schemas/types.yaml#/definitions/uint32
+            minimum: 1
+            maximum: 3
+
+        allOf:
+          - if:
+              properties:
+                pins:
+                  contains:
+                    const: priref
+            then:
+              properties:
+                ti,io-standard:
+                  enum: [ 1, 5 ]
+
+          - if:
+              properties:
+                pins:
+                  contains:
+                    const: secref
+            then:
+              properties:
+                ti,io-standard:
+                  enum: [ 1, 4, 5 ]
+
+          - if:
+              properties:
+                pins:
+                  contains:
+                    const: out0
+            then:
+              properties:
+                ti,io-standard:
+                  enum: [ 1 ]
+
+          - if:
+              properties:
+                pins:
+                  contains:
+                    enum:
+                      - out1
+                      - out4
+            then:
+              properties:
+                ti,io-standard:
+                  enum: [ 1, 2, 3 ]
+
+          - if:
+              properties:
+                pins:
+                  contains:
+                    enum:
+                      - out2
+                      - out3
+            then:
+              properties:
+                ti,io-standard:
+                  enum: [ 2, 3 ]
+
+        required:
+          - pins
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - '#clock-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/ti,cdce6214.h>
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        clock-generator@67 {
+            compatible = "ti,cdce6214";
+            reg = <0x67>;
+            #clock-cells = <1>;
+            clocks = <&clock_ref25m>;
+            clock-names = "priref";
+            pinctrl-0 = <&cdce6214_pins>;
+            pinctrl-names = "default";
+
+            cdce6214_pins: cdce6214-pins {
+                conf-1 {
+                    pins = "secref";
+                    ti,io-standard = <CDCE6214_IOSTD_XTAL>;
+                    ti,xo-bias-microamp = <100>;
+                    ti,xo-cload-femtofarads = <8100>;
+                };
+
+                conf-2 {
+                    pins = "out1";
+                    ti,cmosn-mode = <CDCE6214_CMOS_MODE_LOW>;
+                    ti,cmosp-mode = <CDCE6214_CMOS_MODE_HIGH>;
+                    ti,io-standard = <CDCE6214_IOSTD_CMOS>;
+                };
+
+                conf-3 {
+                    pins = "out4";
+                    ti,cmosn-mode = <CDCE6214_CMOS_MODE_LOW>;
+                    ti,cmosp-mode = <CDCE6214_CMOS_MODE_HIGH>;
+                    ti,io-standard = <CDCE6214_IOSTD_CMOS>;
+                };
+            };
+        };
+    };
diff --git a/include/dt-bindings/clock/ti,cdce6214.h b/include/dt-bindings/clock/ti,cdce6214.h
new file mode 100644
index 000000000000..53d1cb97b590
--- /dev/null
+++ b/include/dt-bindings/clock/ti,cdce6214.h
@@ -0,0 +1,25 @@
+/* SPDX-License-Identifier: (GPL-2.0 OR MIT) */
+#ifndef _DT_BINDINGS_CLK_TI_CDCE6214_H
+#define _DT_BINDINGS_CLK_TI_CDCE6214_H
+
+/* Clock indices for the clocks provided by the CDCE6214 */
+#define CDCE6214_CLK_OUT0	0
+#define CDCE6214_CLK_OUT1	1
+#define CDCE6214_CLK_OUT2	2
+#define CDCE6214_CLK_OUT3	3
+#define CDCE6214_CLK_OUT4	4
+#define CDCE6214_CLK_PLL	5
+#define CDCE6214_CLK_PSA	6
+#define CDCE6214_CLK_PSB	7
+
+#define CDCE6214_IOSTD_CMOS	1
+#define CDCE6214_IOSTD_LVDS	2
+#define CDCE6214_IOSTD_LP_HCSL	3
+#define CDCE6214_IOSTD_XTAL	4
+#define CDCE6214_IOSTD_DIFF	5
+
+#define CDCE6214_CMOS_MODE_LOW		1
+#define CDCE6214_CMOS_MODE_HIGH		2
+#define CDCE6214_CMOS_MODE_DISABLED	3
+
+#endif /* _DT_BINDINGS_CLK_TI_CDCE6214_H */
-- 
2.56.1

